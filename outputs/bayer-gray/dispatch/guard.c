#define _GNU_SOURCE
#define DISPATCH_NO_MAIN
#include "../../../work/bayer-gray-prototype/tools/bayer_gray_dispatch.c"
#include <sys/mman.h>
#include <unistd.h>
int main(void){int sizes[]={4,6,18,20,22,34,36,64,66,130,514};long pg=sysconf(_SC_PAGESIZE);if(pg<1024)return 2;int count=0;
 for(int fmt=0;fmt<4;fmt++)for(int wi=0;wi<11;wi++)for(int h=4;h<=18;h+=2)for(int mode=0;mode<2;mode++)for(int flip=0;flip<2;flip++){
 enum AVPixelFormat formats[4]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};
 int w=sizes[wi];size_t total=(size_t)pg*2*h;uint8_t*ms=mmap(0,total,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0),*md=mmap(0,total,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(ms==MAP_FAILED||md==MAP_FAILED)return 3;
 uint8_t *src=ms+pg-w,*dst=md+pg-w;int st=2*pg;for(int y=0;y<h;y++){if(mprotect(ms+(2*y+1)*pg,pg,PROT_NONE)||mprotect(md+(2*y+1)*pg,pg,PROT_NONE))return 4;for(int x=0;x<w;x++)src[(ptrdiff_t)y*st+x]=(x*37+y*91)&255;}
 uint8_t*s[4]={0},*a[4]={0};int ss[4],as[4];if(av_image_alloc(s,ss,w,h,formats[fmt],64)<0||av_image_alloc(a,as,w,h,AV_PIX_FMT_GRAY8,64)<0)return 5;for(int y=0;y<h;y++)memcpy(s[0]+y*ss[0],src+(ptrdiff_t)y*st,w);
 const uint8_t*in[4]={s[0]+(flip?(h-1)*ss[0]:0),0,0,0};int is[4]={flip?-ss[0]:ss[0],0,0,0};SwsContext*c=sws_getContext(w,h,formats[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,0,0,0);if(!c||sws_scale(c,in,is,0,h,a,as)!=h)return 6;
 Dispatch p={.w=w,.h=h,.fmt=fmt,.route=mode?select_cpu(w,h):REF};process(&p,src+(flip?(ptrdiff_t)(h-1)*st:0),flip?-st:st,dst,st);for(int y=0;y<h;y++)if(memcmp(a[0]+y*as[0],dst+(ptrdiff_t)y*st,w)){fprintf(stderr,"FAIL w=%d h=%d mode=%d flip=%d\n",w,h,mode,flip);return 7;}
 sws_freeContext(c);av_free(s[0]);av_free(a[0]);munmap(ms,total);munmap(md,total);count++;}
 printf("PASS %d protected-row cases; input and output guard pages; scalar and selected SIMD\n",count);return 0;}
