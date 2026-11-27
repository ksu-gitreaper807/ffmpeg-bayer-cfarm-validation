#define DISPATCH_NO_MAIN
#include "../../../work/bayer-gray-prototype/tools/bayer_gray_dispatch.c"
#include <pthread.h>
struct worker{int id,failed;};
static void*run(void*arg){struct worker*t=arg;int w=130,h=98,ss[4],as[4],bs[4];uint8_t*s[4]={0},*a[4]={0},*b[4]={0};enum AVPixelFormat f[]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};int fmt=t->id%4;
 if(av_image_alloc(s,ss,w,h,f[fmt],64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(b,bs,w,h,AV_PIX_FMT_GRAY8,64)<0){t->failed=1;return NULL;}SwsContext*c=sws_getContext(w,h,f[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,0,0,0);Dispatch p;if(!c||dispatch_init(&p,w,h,w,h,f[fmt],AV_PIX_FMT_GRAY8,SWS_BILINEAR,0)){t->failed=1;return NULL;}if(t->id>=4)p.route=REF;uint32_t state=t->id+1;
 for(int frame=0;frame<100&&!t->failed;frame++){for(int y=0;y<h;y++)for(int x=0;x<w;x++){state=state*1664525u+1013904223u;s[0][y*ss[0]+x]=state>>24;}if(sws_scale(c,(const uint8_t*const*)s,ss,0,h,a,as)!=h||dispatch_scale(&p,(const uint8_t*const*)s,ss,0,h,b,bs,NULL)!=h){t->failed=1;break;}for(int y=0;y<h;y++)if(memcmp(a[0]+y*as[0],b[0]+y*bs[0],w)){t->failed=1;break;}}
 dispatch_free(&p);sws_freeContext(c);av_free(s[0]);av_free(a[0]);av_free(b[0]);return NULL;}
int main(void){pthread_t th[8];struct worker w[8]={0};av_get_cpu_flags();for(int i=0;i<8;i++){w[i].id=i;if(pthread_create(&th[i],0,run,&w[i]))return 2;}int fail=0;for(int i=0;i<8;i++){pthread_join(th[i],0);fail|=w[i].failed;}if(fail)return 1;puts("PASS 8 independent contexts x 100 frames across 4 Bayer formats");return 0;}
