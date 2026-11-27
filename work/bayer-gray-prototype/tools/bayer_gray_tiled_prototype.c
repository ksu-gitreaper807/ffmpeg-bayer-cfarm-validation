#define _POSIX_C_SOURCE 200809L
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "libavutil/imgutils.h"
#include "libavutil/cpu.h"
#include "libavutil/intreadwrite.h"
#include "libavutil/pixdesc.h"
#include "libavutil/mem.h"
#include "libswscale/rgb2rgb.h"
#include "libswscale/swscale.h"
#define BAYER_RGGB
#define BAYER_8
#define BAYER_RENAME(x) proto_rggb8_to_##x
#include "libswscale/bayer_template.c"
#define BAYER_BGGR
#define BAYER_8
#define BAYER_RENAME(x) proto_bggr8_to_##x
#include "libswscale/bayer_template.c"
#define BAYER_GBRG
#define BAYER_8
#define BAYER_RENAME(x) proto_gbrg8_to_##x
#include "libswscale/bayer_template.c"
#define BAYER_GRBG
#define BAYER_8
#define BAYER_RENAME(x) proto_grbg8_to_##x
#include "libswscale/bayer_template.c"
typedef void (*RowFn)(const uint8_t*,int,uint8_t*,int,int);
typedef struct {SwsContext *gray;uint8_t*tile;int stride,w,h,tile_rows;RowFn copy,interp;} Prototype;
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+1e-9*t.tv_nsec;}
static int setup(Prototype*p,int w,int h,enum AVPixelFormat fmt,int flags){
 memset(p,0,sizeof(*p));if(w<4||h<4||(w&1)||(h&1))return -1;p->w=w;p->h=h;p->stride=FFALIGN(w*3+64,64);const char*rows=getenv("BAYER_TILE_ROWS");p->tile_rows=rows?atoi(rows):2;if(p->tile_rows<2||p->tile_rows>256||(p->tile_rows&1))return -1;
 switch(fmt){case AV_PIX_FMT_BAYER_RGGB8:p->copy=proto_rggb8_to_rgb24_copy;p->interp=proto_rggb8_to_rgb24_interpolate;break;case AV_PIX_FMT_BAYER_BGGR8:p->copy=proto_bggr8_to_rgb24_copy;p->interp=proto_bggr8_to_rgb24_interpolate;break;case AV_PIX_FMT_BAYER_GBRG8:p->copy=proto_gbrg8_to_rgb24_copy;p->interp=proto_gbrg8_to_rgb24_interpolate;break;case AV_PIX_FMT_BAYER_GRBG8:p->copy=proto_grbg8_to_rgb24_copy;p->interp=proto_grbg8_to_rgb24_interpolate;break;default:return -1;}
 p->tile=av_mallocz((size_t)p->stride*p->tile_rows+64);p->gray=sws_getContext(w,h,AV_PIX_FMT_RGB24,w,h,AV_PIX_FMT_GRAY8,flags,NULL,NULL,NULL);return p->tile&&p->gray?0:-1;
}
static int convert(Prototype*p,const uint8_t*src,int src_stride,uint8_t *dst[4],int ds[4]){
 int lines=0;const uint8_t *rgb[4]={p->tile,0,0,0};int strides[4]={p->stride,0,0,0};
 for(int block=0;block<p->h;block+=p->tile_rows){int rows=FFMIN(p->tile_rows,p->h-block);for(int y=block;y<block+rows;y+=2){RowFn f=(y==0||y==p->h-2)?p->copy:p->interp;f(src+(ptrdiff_t)y*src_stride,src_stride,p->tile+(ptrdiff_t)(y-block)*p->stride,p->stride,p->w);}int n=sws_scale(p->gray,rgb,strides,block,rows,dst,ds);if(n<0)return n;lines+=n;}
 return lines;
}
int main(int argc,char**argv){
 int rc=0,ss[4],as[4],bs[4];uint8_t *src[4]={0},*a[4]={0},*b[4]={0};
 SwsContext *baseline=NULL;Prototype p={0};FILE *f=NULL;
 if(argc<6){fprintf(stderr,"fmt width height iterations seed [native|scalar [flags [normal|flip [raw-bayer-file]]]]\n");return 2;}
 enum AVPixelFormat fmt=av_get_pix_fmt(argv[1]);int w=atoi(argv[2]),h=atoi(argv[3]),iters=atoi(argv[4]),seed=atoi(argv[5]);
 const char *rows=getenv("BAYER_TILE_ROWS");char *end=NULL;long tile_rows=rows?strtol(rows,&end,10):2;
 if((fmt!=AV_PIX_FMT_BAYER_RGGB8&&fmt!=AV_PIX_FMT_BAYER_BGGR8&&fmt!=AV_PIX_FMT_BAYER_GBRG8&&fmt!=AV_PIX_FMT_BAYER_GRBG8)||w<4||h<4||(w&1)||(h&1)||w>(INT_MAX-127)/3||iters<1||tile_rows<2||tile_rows>256||(tile_rows&1)||(rows&&(!*rows||*end))){fprintf(stderr,"Unsupported prototype format, dimensions, iterations, or tile rows\n");return 4;}
 if(argc>6&&!strcmp(argv[6],"scalar"))av_force_cpu_flags(0);
 if(av_image_alloc(src,ss,w,h,fmt,64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(b,bs,w,h,AV_PIX_FMT_GRAY8,64)<0){rc=3;goto cleanup;}
 uint32_t state=(unsigned)seed+1;
 const uint8_t *input[4]={src[0],src[1],src[2],src[3]};int input_stride[4]={ss[0],ss[1],ss[2],ss[3]};if(argc>8&&!strcmp(argv[8],"flip")){input[0]=src[0]+(ptrdiff_t)(h-1)*ss[0];input_stride[0]=-ss[0];}
 int flags=SWS_BILINEAR|(argc>7?(int)strtol(argv[7],NULL,0):0);baseline=sws_getContext(w,h,fmt,w,h,AV_PIX_FMT_GRAY8,flags,NULL,NULL,NULL);if(!baseline||setup(&p,w,h,fmt,flags)<0){rc=4;goto cleanup;}
 if(argc>9){f=fopen(argv[9],"rb");if(!f){rc=9;goto cleanup;}for(int y=0;y<h;y++)if(fread(src[0]+y*ss[0],1,w,f)!=(size_t)w){rc=10;goto cleanup;}if(fgetc(f)!=EOF){rc=11;goto cleanup;}fclose(f);f=NULL;}
 for(int frame=0;frame<5;frame++){if(argc<=9)for(int y=0;y<h;y++)for(int x=0;x<w;x++){state=1664525u*state+1013904223u;src[0][y*ss[0]+x]=state>>24;}
 if(sws_scale(baseline,input,input_stride,0,h,a,as)!=h||convert(&p,input[0],input_stride[0],b,bs)!=h){rc=5;goto cleanup;}
 int mismatch=0,maxdiff=0;for(int y=0;y<h;y++)for(int x=0;x<w;x++){int d=abs((int)a[0][y*as[0]+x]-(int)b[0][y*bs[0]+x]);if(d){mismatch++;if(d>maxdiff)maxdiff=d;}}
 if(mismatch){fprintf(stderr,"MISMATCH frame=%d fmt=%s size=%dx%d mismatch=%d max=%d\n",frame,argv[1],w,h,mismatch,maxdiff);rc=6;goto cleanup;}}
 double base=0,tiled=0,t;for(int pass=0;pass<2;pass++){int which=(pass+(seed&1))&1;t=now();if(which==0){for(int i=0;i<iters;i++)if(sws_scale(baseline,input,input_stride,0,h,a,as)!=h){rc=7;goto cleanup;}base=now()-t;}else{for(int i=0;i<iters;i++)if(convert(&p,input[0],input_stride[0],b,bs)!=h){rc=8;goto cleanup;}tiled=now()-t;}}
 printf("%s %dx%d iterations=%d matches=yes baseline_ms=%.6f tiled_ms=%.6f delta_pct=%.2f tile_bytes=%zu rgb_frame_bytes=%zu\n",argv[1],w,h,iters,1000*base/iters,1000*tiled/iters,100*(tiled/base-1),(size_t)p.stride*p.tile_rows+64,(size_t)FFALIGN(w*3,64)*h+64);
cleanup:
 if(f)fclose(f);
 sws_freeContext(baseline);sws_freeContext(p.gray);av_free(p.tile);av_free(src[0]);av_free(a[0]);av_free(b[0]);return rc;
}
