#define DISPATCH_NO_MAIN
#include "../../../work/bayer-gray-prototype/tools/bayer_gray_dispatch.c"
#define main tile_original_main
#define now tile_now
#include "../../../work/bayer-gray-prototype/tools/bayer_gray_tiled_prototype.c"
#undef now
#undef main
int main(void){enum AVPixelFormat f[]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};int sizes[][2]={{20,8},{66,64},{130,98},{640,480},{1920,1080}};int cases=0;
 for(int fmt=0;fmt<4;fmt++)for(int sz=0;sz<5;sz++){int w=sizes[sz][0],h=sizes[sz][1],ss[4],as[4],bs[4],cs[4],ds[4];uint8_t*s[4]={0},*a[4]={0},*b[4]={0},*c[4]={0},*d[4]={0};if(av_image_alloc(s,ss,w,h,f[fmt],64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(b,bs,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(c,cs,w,h,AV_PIX_FMT_GRAY8,64)<0||av_image_alloc(d,ds,w,h,AV_PIX_FMT_GRAY8,64)<0)return 2;
 SwsContext*ref=sws_getContext(w,h,f[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,0,0,0);Dispatch disp;Prototype strip={0};if(!ref||dispatch_init(&disp,w,h,w,h,f[fmt],AV_PIX_FMT_GRAY8,SWS_BILINEAR,0)||setup(&strip,w,h,f[fmt],SWS_BILINEAR))return 3;
 uint32_t state=fmt+111;for(int frame=0;frame<3;frame++){for(int y=0;y<h;y++)for(int x=0;x<w;x++){state=state*1664525u+1013904223u;s[0][y*ss[0]+x]=state>>24;}
 if(sws_scale(ref,(const uint8_t*const*)s,ss,0,h,a,as)!=h||dispatch_scale(&disp,(const uint8_t*const*)s,ss,0,h,b,bs,0)!=h||convert(&strip,s[0],ss[0],c,cs)!=h)return 4;
 fused_fmt(s[0],ss[0],d[0],ds[0],w,h,0,fmt);
 for(int y=0;y<h;y++)if(memcmp(a[0]+y*as[0],b[0]+y*bs[0],w)||memcmp(a[0]+y*as[0],c[0]+y*cs[0],w)||memcmp(a[0]+y*as[0],d[0]+y*ds[0],w)){fprintf(stderr,"FAIL fmt=%d %dx%d frame=%d row=%d\n",fmt,w,h,frame,y);return 5;}cases++;}
 dispatch_free(&disp);sws_freeContext(ref);sws_freeContext(strip.gray);av_free(strip.tile);av_free(s[0]);av_free(a[0]);av_free(b[0]);av_free(c[0]);av_free(d[0]);}
 printf("PASS %d frames byte-identical: original FFmpeg, dispatcher, previous strip, previous scalar fused; 4 Bayer formats\n",cases);return 0;}
