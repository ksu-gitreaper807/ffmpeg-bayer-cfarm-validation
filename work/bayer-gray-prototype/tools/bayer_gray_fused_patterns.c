/* Research prototype: default-range, unscaled 8-bit Bayer -> GRAY8, even dimensions.
 * Independent from FFmpeg dispatch; compare against a real sws_scale context.
 * Bayer interpolation follows libswscale/bayer_template.c (LGPL 2.1+).
 */
#define _POSIX_C_SOURCE 200809L
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include "libavutil/cpu.h"
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libswscale/swscale.h"
#if (defined(__x86_64__) || defined(__i386__)) && (defined(__GNUC__) || defined(__clang__))
#include <immintrin.h>
#define HAS_AVX2_IMPL 1
#else
#define HAS_AVX2_IMPL 0
#endif
static inline uint8_t gray(int r,int g,int b) {
 int y=(8414*r+16519*g+3208*b+524544)>>9;
 y*=2; if(y>32767)y=32767;
 int scaled=y*19078-39084288;
 y=scaled>=0?scaled>>14:-(((-scaled)+16383)>>14);
 y=(y+64)>>7;return y<0?0:y>255?255:y;
}
/* Channel ordering follows the corresponding FFmpeg Bayer template. */
static void block(const uint8_t*s,ptrdiff_t st,uint8_t*d,ptrdiff_t dt,int copy,int fmt) {
 const uint8_t *a=copy?s:s-st,*b=s,*c=s+st,*e=copy?s:s+2*st;
 int r[4],g[4],z[4];
 if(fmt<2) {
  if(copy){for(int i=0;i<4;i++)r[i]=c[1],z[i]=b[0];g[0]=g[3]=(b[1]+c[0])>>1;g[1]=b[1];g[2]=c[0];}
  else {r[0]=(a[-1]+a[1]+c[-1]+c[1])>>2;g[0]=(a[0]+b[-1]+b[1]+c[0])>>2;z[0]=b[0];
   r[1]=(a[1]+c[1])>>1;g[1]=b[1];z[1]=(b[0]+b[2])>>1;
   r[2]=(c[-1]+c[1])>>1;g[2]=c[0];z[2]=(b[0]+e[0])>>1;
   r[3]=c[1];g[3]=(b[1]+c[0]+c[2]+e[1])>>2;z[3]=(b[0]+b[2]+e[0]+e[2])>>2;}
 } else {
  if(copy){for(int i=0;i<4;i++)r[i]=c[0],z[i]=b[1];g[0]=b[0];g[3]=c[1];g[1]=g[2]=(b[0]+c[1])>>1;}
  else {r[0]=(a[0]+c[0])>>1;g[0]=b[0];z[0]=(b[-1]+b[1])>>1;
   r[1]=(a[0]+a[2]+c[0]+c[2])>>2;g[1]=(a[1]+b[0]+b[2]+c[1])>>2;z[1]=b[1];
   r[2]=c[0];g[2]=(b[0]+c[-1]+c[1]+e[0])>>2;z[2]=(b[-1]+b[1]+e[-1]+e[1])>>2;
   r[3]=(c[0]+c[2])>>1;g[3]=c[1];z[3]=(b[1]+e[1])>>1;}
 }
 for(int i=0;i<4;i++){int swap=fmt==0||fmt==3;d[(i/2)*dt+i%2]=swap?gray(z[i],g[i],r[i]):gray(r[i],g[i],z[i]);}
}
#if HAS_AVX2_IMPL
#define AVX __attribute__((target("avx2")))
static AVX inline __m256i load8(const uint8_t *p){__m128i x=_mm_loadu_si128((const __m128i*)p);return _mm256_cvtepu16_epi32(_mm_and_si128(x,_mm_set1_epi16(255)));}
static AVX inline __m256i add2(__m256i a,__m256i b){return _mm256_add_epi32(a,b);}
static AVX inline __m256i avg2(__m256i a,__m256i b){return _mm256_srli_epi32(add2(a,b),1);}
static AVX inline __m256i avg4(__m256i a,__m256i b,__m256i c,__m256i d){return _mm256_srli_epi32(add2(add2(a,b),add2(c,d)),2);}
static AVX inline __m256i vg(__m256i r,__m256i g,__m256i b){
 __m256i v=add2(add2(_mm256_mullo_epi32(r,_mm256_set1_epi32(8414)),_mm256_mullo_epi32(g,_mm256_set1_epi32(16519))),_mm256_mullo_epi32(b,_mm256_set1_epi32(3208)));
 v=_mm256_srli_epi32(add2(v,_mm256_set1_epi32(524544)),9);v=_mm256_min_epi32(_mm256_slli_epi32(v,1),_mm256_set1_epi32(32767));
 v=_mm256_srai_epi32(add2(_mm256_mullo_epi32(v,_mm256_set1_epi32(19078)),_mm256_set1_epi32(-39084288)),14);
 v=_mm256_srai_epi32(add2(v,_mm256_set1_epi32(64)),7);return _mm256_max_epi32(_mm256_setzero_si256(),_mm256_min_epi32(v,_mm256_set1_epi32(255)));
}
static AVX void blocks8(const uint8_t*s,ptrdiff_t st,uint8_t*d,ptrdiff_t dt,int fmt){
 const uint8_t *a=s-st,*b=s,*c=s+st,*e=s+2*st;
 __m256i am=load8(a-1),a0=load8(a),ap=load8(a+1),bm=load8(b-1),b0=load8(b),bp=load8(b+1),b2=load8(b+2),cm=load8(c-1),c0=load8(c),cp=load8(c+1),c2=load8(c+2),e0=load8(e),ep=load8(e+1),e2=load8(e+2);
 __m256i r0,r1,r2,r3,g0,g1,g2,g3,z0,z1,z2,z3;
 if(fmt<2){r0=avg4(am,ap,cm,cp);g0=avg4(a0,bm,bp,c0);z0=b0;
 r1=avg2(ap,cp);g1=bp;z1=avg2(b0,b2);r2=avg2(cm,cp);g2=c0;z2=avg2(b0,e0);
 r3=cp;g3=avg4(bp,c0,c2,ep);z3=avg4(b0,b2,e0,e2);}
 else {__m256i a2=load8(a+2),em=load8(e-1);
 r0=avg2(a0,c0);g0=b0;z0=avg2(bm,bp);
 r1=avg4(a0,a2,c0,c2);g1=avg4(ap,b0,b2,cp);z1=bp;
 r2=c0;g2=avg4(b0,cm,cp,e0);z2=avg4(bm,bp,em,ep);
 r3=avg2(c0,c2);g3=cp;z3=avg2(bp,ep);}
 int swap=fmt==0||fmt==3;
 __m256i y00=vg(swap?z0:r0,g0,swap?r0:z0),y01=vg(swap?z1:r1,g1,swap?r1:z1);
 __m256i y10=vg(swap?z2:r2,g2,swap?r2:z2),y11=vg(swap?z3:r3,g3,swap?r3:z3);
 int t0[8],t1[8],t2[8],t3[8];_mm256_storeu_si256((__m256i*)t0,y00);_mm256_storeu_si256((__m256i*)t1,y01);_mm256_storeu_si256((__m256i*)t2,y10);_mm256_storeu_si256((__m256i*)t3,y11);
 for(int i=0;i<8;i++){d[2*i]=t0[i];d[2*i+1]=t1[i];d[dt+2*i]=t2[i];d[dt+2*i+1]=t3[i];}
}
#endif
static int fused_fmt(const uint8_t*s,ptrdiff_t ss,uint8_t*d,ptrdiff_t ds,int w,int h,int simd,int fmt){
 int vectors=0;for(int y=0;y<h;y+=2){int border=y==0||y==h-2;int x=0;for(;x<w;){
#if HAS_AVX2_IMPL
 if(simd&&!border&&x>=2&&x+18<=w){blocks8(s+(ptrdiff_t)y*ss+x,ss,d+(ptrdiff_t)y*ds+x,ds,fmt);x+=16;vectors++;continue;}
#endif
 block(s+(ptrdiff_t)y*ss+x,ss,d+(ptrdiff_t)y*ds+x,ds,border||x==0||x==w-2,fmt);x+=2;}}
 return vectors;
}
static int fused(const uint8_t*s,ptrdiff_t ss,uint8_t*d,ptrdiff_t ds,int w,int h,int simd){return fused_fmt(s,ss,d,ds,w,h,simd,0);}
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
int main(int argc,char**argv){
 if(argc!=8){fprintf(stderr,"usage: width height iterations seed scalar|simd normal|flip flags\n");return 2;}
 int w=atoi(argv[1]),h=atoi(argv[2]),n=atoi(argv[3]),seed=atoi(argv[4]),simd=!strcmp(argv[5],"simd"),flip=!strcmp(argv[6],"flip"),flags=strtol(argv[7],0,0);
 if(w<4||h<4||(w&1)||(h&1)||w>32768||h>32768||n<1||(!simd&&strcmp(argv[5],"scalar")))return 2;
 int supported=!!(av_get_cpu_flags()&AV_CPU_FLAG_AVX2);
#if HAS_AVX2_IMPL
 if(getenv("FUSED_TEST_HOST_AVX2"))supported=!!__builtin_cpu_supports("avx2");
#endif
 if(simd&&(!HAS_AVX2_IMPL||!supported)){fprintf(stderr,"AVX2 unavailable\n");return 77;}
 const char *fmt_env=getenv("FUSED_BAYER_FORMAT"); int fmt=fmt_env?atoi(fmt_env):0;
 const enum AVPixelFormat formats[4]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};if(fmt<0||fmt>3)return 2;
 uint8_t *s[4]={0},*a[4]={0},*b[4]={0};int ss[4],as[4],bs[4];if(av_image_alloc(s,ss,w,h,formats[fmt],64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(b,bs,w,h,AV_PIX_FMT_GRAY8,64)<0)return 3;
 if(getenv("FUSED_BASE_CPU_SCALAR"))av_force_cpu_flags(0);
 SwsContext*c=sws_getContext(w,h,formats[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR|flags,0,0,0);if(!c)return 4;
 uint32_t state=(uint32_t)seed+1;const uint8_t *sp=s[0]+(flip?(ptrdiff_t)(h-1)*ss[0]:0);int stride=flip?-ss[0]:ss[0],vec=0;
 int pattern=getenv("FUSED_PATTERN")?atoi(getenv("FUSED_PATTERN")):0;
 for(int frame=0;frame<5;frame++){for(int y=0;y<h;y++)for(int x=0;x<w;x++){state=state*1664525u+1013904223u;s[0][(ptrdiff_t)y*ss[0]+x]=pattern==1?0:pattern==2?255:pattern==3?((x+y)&1?255:0):pattern==4?(x&1?255:0):pattern==5?(y&1?255:0):pattern==6?(x+y+frame)&255:state>>24;}
 memset(a[0],0xa5,(size_t)as[0]*h);memset(b[0],0xa5,(size_t)bs[0]*h);const uint8_t*in[4]={sp,0,0,0};int is[4]={stride,0,0,0};if(sws_scale(c,in,is,0,h,a,as)!=h)return 5;
 vec=fused_fmt(sp,stride,b[0],bs[0],w,h,simd,fmt);for(int y=0;y<h;y++)for(int x=0;x<w;x++)if(a[0][(ptrdiff_t)y*as[0]+x]!=b[0][(ptrdiff_t)y*bs[0]+x]){fprintf(stderr,"mismatch frame=%d x=%d y=%d baseline=%u fused=%u vectors=%d\n",frame,x,y,a[0][(ptrdiff_t)y*as[0]+x],b[0][(ptrdiff_t)y*bs[0]+x],vec);return 6;}
 for(int y=0;y<h;y++)for(int x=w;x<bs[0];x++)if(b[0][(ptrdiff_t)y*bs[0]+x]!=0xa5){fprintf(stderr,"padding modified\n");return 7;}}
 double base=0,fast=0;const uint8_t*in[4]={sp,0,0,0};int is[4]={stride,0,0,0};for(int pass=0;pass<2;pass++){int which=(pass+(seed&1))&1;double t=now();for(int i=0;i<n;i++){if(which)fused_fmt(sp,stride,b[0],bs[0],w,h,simd,fmt);else if(sws_scale(c,in,is,0,h,a,as)!=h)return 8;}t=now()-t;if(which)fast=t;else base=t;}
 printf("%dx%d %s flip=%d flags=%d frames=5 match=yes vectors=%d baseline_ms=%.6f fused_ms=%.6f delta_pct=%.2f\n",w,h,argv[5],flip,flags,vec,1000*base/n,1000*fast/n,100*(fast/base-1));sws_freeContext(c);av_free(s[0]);av_free(a[0]);av_free(b[0]);return 0;
}
