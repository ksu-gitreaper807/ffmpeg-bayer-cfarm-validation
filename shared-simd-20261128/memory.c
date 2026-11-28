#include <stdio.h>
#include <string.h>
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libswscale/swscale_internal.h"
int main(void)
{
    int sizes[][2] = {{640,480},{1920,1080},{3840,2160}};
    for (int i = 0; i < 3; i++) {
        int w=sizes[i][0], h=sizes[i][1];
        uint8_t *src[4]={0}, *dst[4]={0}; int ss[4], ds[4];
        if (av_image_alloc(src,ss,w,h,AV_PIX_FMT_BAYER_RGGB8,64)<0 ||
            av_image_alloc(dst,ds,w,h,AV_PIX_FMT_GRAY8,64)<0) return 2;
        memset(src[0],127,(size_t)ss[0]*h);
        for (int cascade=0; cascade<2; cascade++) {
            SwsContext *ctx=sws_getContext(w,h,AV_PIX_FMT_BAYER_RGGB8,w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
            if (!ctx) return 3;
            SwsInternal *c=sws_internal(ctx);
            if (!c->bayer_gray_block) return 77;
            if (cascade) c->bayer_gray_block=NULL;
            if (sws_scale(ctx,(const uint8_t *const *)src,ss,0,h,dst,ds)!=h) return 4;
            size_t rgb_bytes=c->cascaded_tmp[0][0] ? (size_t)c->cascaded_tmpStride[0][0]*h : 0;
            if (cascade ? rgb_bytes < (size_t)w*h*3 : rgb_bytes != 0) return 5;
            printf("%dx%d %s RGB temporary payload=%zu bytes\n",w,h,cascade?"cascade":"fused",rgb_bytes);
            sws_freeContext(ctx);
        }
        av_freep(&src[0]);av_freep(&dst[0]);
    }
    return 0;
}
