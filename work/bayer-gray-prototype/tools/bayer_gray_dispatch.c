/* Standalone experiment: runtime dispatch with conservative libswscale fallback.
 * Not an FFmpeg patch; compile against the same FFmpeg build as the reference.
 */
#define main patterns_original_main
#include "bayer_gray_fused_patterns.c"
#undef main
#include "bayer_gray_avx512.h"
#include "bayer_gray_neon.h"
typedef enum { REF, X86_AVX2, X86_AVX512, ARM_NEON } Route;
typedef struct {SwsContext *reference;int w,h,dw,dh,fmt,allowed;Route route;} Dispatch;
static const char *route_name(Route r){switch(r){case X86_AVX2:return "avx2";case X86_AVX512:return "avx512";case ARM_NEON:return "neon";default:return "reference";}}
static int format_id(enum AVPixelFormat f){switch(f){case AV_PIX_FMT_BAYER_RGGB8:return 0;case AV_PIX_FMT_BAYER_BGGR8:return 1;case AV_PIX_FMT_BAYER_GBRG8:return 2;case AV_PIX_FMT_BAYER_GRBG8:return 3;default:return -1;}}
static Route select_cpu(int w,int h){int f=av_get_cpu_flags(); if(h<6)return REF;
#if HAS_AVX2_IMPL && defined(DISPATCH_TEST_HOOKS)
 if(getenv("DISPATCH_TEST_HOST_AVX2") && __builtin_cpu_supports("avx2"))f|=AV_CPU_FLAG_AVX2;
#endif
#if HAS_AVX2_IMPL
#if defined(DISPATCH_ENABLE_UNVERIFIED_AVX512)
 if(w>=36&&(f&AV_CPU_FLAG_AVX512))return X86_AVX512;
#endif
 if(w>=20&&(f&AV_CPU_FLAG_AVX2))return X86_AVX2;
#elif HAS_NEON_IMPL
 if(w>=12&&(f&AV_CPU_FLAG_NEON))return ARM_NEON;
#else
 (void)f;
#endif
 return REF;}
static int dispatch_init(Dispatch*p,int w,int h,int dw,int dh,enum AVPixelFormat sf,enum AVPixelFormat df,int flags,int nondefault){
 memset(p,0,sizeof(*p));p->w=w;p->h=h;p->dw=dw;p->dh=dh;p->fmt=format_id(sf);
 p->reference=sws_getContext(w,h,sf,dw,dh,df,flags,NULL,NULL,NULL);if(!p->reference)return -1;
 p->allowed=p->fmt>=0&&df==AV_PIX_FMT_GRAY8&&w==dw&&h==dh&&w>=4&&h>=4&&!(w&1)&&!(h&1)&&flags==SWS_BILINEAR&&!nondefault;
 p->route=p->allowed?select_cpu(w,h):REF;return 0;
}
/* Custom colorspace settings must go through this wrapper, invalidating fast path. */
static int dispatch_set_colorspace(Dispatch*p,const int inv[4],int src_range,const int out[4],int dst_range,int bright,int contrast,int saturation){p->allowed=0;p->route=REF;return sws_setColorspaceDetails(p->reference,inv,src_range,out,dst_range,bright,contrast,saturation);}
static int process(Dispatch*p,const uint8_t *src,ptrdiff_t ss,uint8_t *dst,ptrdiff_t ds){int count=0;
 for(int y=0;y<p->h;y+=2){int edge=y==0||y==p->h-2;for(int x=0;x<p->w;){
#if HAS_AVX2_IMPL
 if(p->route==X86_AVX512&&!edge&&x>=2&&x+34<=p->w){blocks16(src+(ptrdiff_t)y*ss+x,ss,dst+(ptrdiff_t)y*ds+x,ds,p->fmt);x+=32;count++;continue;}
 if(p->route==X86_AVX2&&!edge&&x>=2&&x+18<=p->w){blocks8(src+(ptrdiff_t)y*ss+x,ss,dst+(ptrdiff_t)y*ds+x,ds,p->fmt);x+=16;count++;continue;}
#endif
#if HAS_NEON_IMPL
 if(p->route==ARM_NEON&&!edge&&x>=2&&x+10<=p->w){blocks4_neon(src+(ptrdiff_t)y*ss+x,ss,dst+(ptrdiff_t)y*ds+x,ds,p->fmt);x+=8;count++;continue;}
#endif
 block(src+(ptrdiff_t)y*ss+x,ss,dst+(ptrdiff_t)y*ds+x,ds,edge||x==0||x==p->w-2,p->fmt);x+=2;}}
 return count;
}
static int dispatch_scale(Dispatch*p,const uint8_t*const src[4],const int ss[4],int y,int h,uint8_t*const dst[4],const int ds[4],int*vector_count){
 /* A non-full-frame submission permanently disables the optimization for this context. */
 if(y!=0||h!=p->h){p->allowed=0;p->route=REF;}
 if(!p->allowed||p->route==REF){if(vector_count)*vector_count=0;return sws_scale(p->reference,src,ss,y,h,dst,ds);}
 int n=process(p,src[0],ss[0],dst[0],ds[0]);if(vector_count)*vector_count=n;return p->h;
}
static void dispatch_free(Dispatch*p){sws_freeContext(p->reference);p->reference=NULL;}
#ifndef DISPATCH_NO_MAIN
int main(int argc,char**argv){
 if(argc!=8){fprintf(stderr,"usage: fmt width height iterations seed auto|reference normal|flip\n");return 2;}
 int fmt=atoi(argv[1]),w=atoi(argv[2]),h=atoi(argv[3]),n=atoi(argv[4]),seed=atoi(argv[5]),flip=!strcmp(argv[7],"flip");if(fmt<0||fmt>3||w<4||h<4||(w&1)||(h&1)||n<1)return 2;
 enum AVPixelFormat fmts[]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};
 uint8_t*s[4]={0},*a[4]={0},*b[4]={0};int ss[4],as[4],bs[4];if(av_image_alloc(s,ss,w,h,fmts[fmt],64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(b,bs,w,h,AV_PIX_FMT_GRAY8,64)<0)return 3;
 if(getenv("DISPATCH_FORCE_NO_SIMD"))av_force_cpu_flags(0);
 SwsContext*c=sws_getContext(w,h,fmts[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,0,0,0);Dispatch p;if(!c||dispatch_init(&p,w,h,w,h,fmts[fmt],AV_PIX_FMT_GRAY8,SWS_BILINEAR,0))return 4;
 if(!strcmp(argv[6],"reference"))p.route=REF;else if(strcmp(argv[6],"auto"))return 2;
 int stride=flip?-ss[0]:ss[0];const uint8_t*in[4]={s[0]+(flip?(ptrdiff_t)(h-1)*ss[0]:0),0,0,0};int is[4]={stride,0,0,0};uint32_t state=seed+1;int vectors=0;
 for(int frame=0;frame<5;frame++){for(int y=0;y<h;y++)for(int x=0;x<w;x++){state=state*1664525u+1013904223u;s[0][(ptrdiff_t)y*ss[0]+x]=state>>24;}
 memset(b[0],0xa5,(size_t)bs[0]*h);if(sws_scale(c,in,is,0,h,a,as)!=h||dispatch_scale(&p,in,is,0,h,b,bs,&vectors)!=h)return 5;
 for(int y=0;y<h;y++){for(int x=0;x<w;x++)if(a[0][(ptrdiff_t)y*as[0]+x]!=b[0][(ptrdiff_t)y*bs[0]+x]){fprintf(stderr,"MISMATCH fmt=%d w=%d h=%d frame=%d x=%d y=%d route=%s expected=%u got=%u\n",fmt,w,h,frame,x,y,route_name(p.route),a[0][(ptrdiff_t)y*as[0]+x],b[0][(ptrdiff_t)y*bs[0]+x]);return 6;}for(int x=w;x<bs[0]&&p.route!=REF;x++)if(b[0][(ptrdiff_t)y*bs[0]+x]!=0xa5)return 7;}}
 double base=0,fast=0;for(int pass=0;pass<2;pass++){double t=now();for(int i=0;i<n;i++)if(pass)dispatch_scale(&p,in,is,0,h,b,bs,NULL);else sws_scale(c,in,is,0,h,a,as);t=now()-t;if(pass)fast=t;else base=t;}
 printf("PASS fmt=%d size=%dx%d route=%s vectors=%d frames=5 baseline_ms=%.6f dispatch_ms=%.6f\n",fmt,w,h,route_name(p.route),vectors,1000*base/n,1000*fast/n);dispatch_free(&p);sws_freeContext(c);av_free(s[0]);av_free(a[0]);av_free(b[0]);return 0;
}
#endif
