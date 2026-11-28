#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libswscale/swscale_internal.h"

static void *worker(void *opaque)
{
    intptr_t id = (intptr_t)opaque;
    enum AVPixelFormat formats[] = {AV_PIX_FMT_BAYER_RGGB8, AV_PIX_FMT_BAYER_BGGR8,
                                   AV_PIX_FMT_BAYER_GBRG8, AV_PIX_FMT_BAYER_GRBG8};
    int w = 130 + 2 * id, h = 50;
    uint8_t *src[4] = {0}, *dst[4] = {0}, *ref[4] = {0};
    int ss[4], ds[4], rs[4];
    SwsContext *actual = NULL, *reference = NULL;
    intptr_t failed = 1;
    if (av_image_alloc(src, ss, w, h, formats[id % 4], 64) < 0 ||
        av_image_alloc(dst, ds, w, h, AV_PIX_FMT_GRAY8, 64) < 0 ||
        av_image_alloc(ref, rs, w, h, AV_PIX_FMT_GRAY8, 64) < 0)
        goto done;
    actual = sws_getContext(w,h,formats[id%4],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
    reference = sws_getContext(w,h,formats[id%4],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
    if (!actual || !reference)
        goto done;
    sws_internal(reference)->bayer_gray_block = NULL;
    for (int frame = 0; frame < 100; frame++) {
        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x++)
                src[0][y*(ptrdiff_t)ss[0]+x] = (x*37 + y*91 + frame*17 + id) & 255;
        if (sws_scale(actual,(const uint8_t *const *)src,ss,0,h,dst,ds) != h ||
            sws_scale(reference,(const uint8_t *const *)src,ss,0,h,ref,rs) != h)
            goto done;
        for (int y = 0; y < h; y++)
            if (memcmp(dst[0]+y*(ptrdiff_t)ds[0], ref[0]+y*(ptrdiff_t)rs[0], w))
                goto done;
    }
    failed = 0;
done:
    sws_freeContext(actual); sws_freeContext(reference);
    av_freep(&src[0]); av_freep(&dst[0]); av_freep(&ref[0]);
    return (void *)failed;
}

int main(void)
{
    pthread_t threads[8];
    for (intptr_t i = 0; i < 8; i++)
        if (pthread_create(&threads[i], NULL, worker, (void *)i))
            return 2;
    for (int i = 0; i < 8; i++) {
        void *result;
        if (pthread_join(threads[i], &result) || result)
            return 1;
    }
    puts("PASS 8 concurrent independent contexts x 100 changing frames, byte-identical to cascade");
    return 0;
}
