#define _GNU_SOURCE
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libswscale/swscale_internal.h"
int main(void)
{
    int widths[] = {20,22,34,36,38,64,66,130,514};
    enum AVPixelFormat formats[] = {AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};
    long pg = sysconf(_SC_PAGESIZE); int cases=0;
    for(int f=0; f<4;f++) for(int wi=0;wi<9;wi++) for(int h=6;h<=18;h+=2)
    for(int edge=0;edge<2;edge++) for(int flip=0;flip<4;flip++) {
        int w=widths[wi], stride=3*pg; size_t size=(size_t)stride*h;
        uint8_t *ms=mmap(NULL,size,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        uint8_t *md=mmap(NULL,size,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        if(ms==MAP_FAILED || md==MAP_FAILED) return 2;
        for(int y=0;y<h;y++) if(mprotect(ms+(ptrdiff_t)y*stride+pg,pg,PROT_READ|PROT_WRITE) || mprotect(md+(ptrdiff_t)y*stride+pg,pg,PROT_READ|PROT_WRITE)) return 3;
        uint8_t *s=ms+pg+(edge?pg-w:0),*d=md+pg+(edge?pg-w:0);
        uint8_t *padded[4]={0},*ref[4]={0};int ps[4],rs[4];
        if(av_image_alloc(padded,ps,w,h,formats[f],64)<0 || av_image_alloc(ref,rs,w+64,h,AV_PIX_FMT_GRAY8,64)<0) return 4;
        for(int y=0;y<h;y++) for(int x=0;x<w;x++) padded[0][(ptrdiff_t)y*ps[0]+x]=s[(ptrdiff_t)y*stride+x]=(x*37+y*91)&255;
        SwsContext *a=sws_getContext(w,h,formats[f],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
        SwsContext *b=sws_getContext(w,h,formats[f],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
        if(!a || !b) return 5;
        if(!sws_internal(a)->bayer_gray_block) return 77;
        sws_internal(b)->bayer_gray_block=NULL;
        const uint8_t *in[4]={s+(flip&1?(ptrdiff_t)(h-1)*stride:0),0,0,0};
        const uint8_t *pin[4]={padded[0]+(flip&1?(ptrdiff_t)(h-1)*ps[0]:0),0,0,0};
        int ss[4]={flip&1?-stride:stride,0,0,0},pis[4]={flip&1?-ps[0]:ps[0],0,0,0};
        uint8_t *out[4]={d+(flip&2?(ptrdiff_t)(h-1)*stride:0),0,0,0};
        uint8_t *rout[4]={ref[0]+(flip&2?(ptrdiff_t)(h-1)*rs[0]:0),0,0,0};
        int ds[4]={flip&2?-stride:stride,0,0,0},ros[4]={flip&2?-rs[0]:rs[0],0,0,0};
        if(sws_scale(a,in,ss,0,h,out,ds)!=h || sws_scale(b,pin,pis,0,h,rout,ros)!=h) return 6;
        for(int y=0;y<h;y++) if(memcmp(d+(ptrdiff_t)y*stride,ref[0]+(ptrdiff_t)y*rs[0],w)) return 7;
        if(sws_internal(a)->cascaded_tmp[0][0]) return 8;
        sws_freeContext(a);sws_freeContext(b);av_free(padded[0]);av_free(ref[0]);munmap(ms,size);munmap(md,size);cases++;
    }
    printf("PASS %d protected-row API conversions, both row edges, four stride signs, four Bayer patterns\n",cases);
    return 0;
}
