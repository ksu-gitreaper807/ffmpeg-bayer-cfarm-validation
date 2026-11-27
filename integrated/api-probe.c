#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "libavutil/frame.h"
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libavutil/time.h"
#include "libswscale/swscale.h"

int main(int argc, char **argv)
{
    enum AVPixelFormat formats[] = { AV_PIX_FMT_BAYER_RGGB8, AV_PIX_FMT_BAYER_BGGR8,
                                     AV_PIX_FMT_BAYER_GBRG8, AV_PIX_FMT_BAYER_GRBG8 };
    int sizes[][2] = { {20, 6}, {66, 50}, {640, 480}, {1920, 1080} };
    int flags[] = {SWS_BILINEAR, SWS_BILINEAR | SWS_ACCURATE_RND | SWS_BITEXACT,
                   SWS_BICUBIC, SWS_POINT};
    int bench = argc > 1 ? atoi(argv[1]) : 0;
    for (int api = 0; api < 3; api++) for (int fmt = 0; fmt < 4; fmt++)
    for (int sz = bench ? 2 : 0; sz < 4; sz++) for (int fl = 0; fl < (bench ? 1 : 4); fl++) {
        int w = sizes[sz][0], h = sizes[sz][1];
        AVFrame *src = av_frame_alloc(), *dst = av_frame_alloc();
        if (!src || !dst) return 1;
        src->format = formats[fmt]; dst->format = AV_PIX_FMT_GRAY8;
        src->width = dst->width = w; src->height = dst->height = h;
        if (av_frame_get_buffer(src, 64) < 0 || av_frame_get_buffer(dst, 64) < 0) return 2;
        SwsContext *c = api == 2 ? sws_alloc_context() :
            sws_getContext(w, h, src->format, w, h, dst->format, flags[fl], NULL, NULL, NULL);
        if (!c) return 3;
        if (api == 2) {c->flags = flags[fl]; c->threads = 1;}
        uint32_t seed = 1;
        for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
            seed = seed * 1664525U + 1013904223U;
            src->data[0][(ptrdiff_t)y * src->linesize[0] + x] = seed >> 24;
        }
        for (int frame = 0; frame < 3; frame++) {
            int ret = api ? sws_scale_frame(c, dst, src) : sws_scale(c,
                (const uint8_t *const *)src->data, src->linesize, 0, h, dst->data, dst->linesize);
            if (ret < 0) {fprintf(stderr, "failed api=%d fmt=%d %dx%d flags=%d ret=%d\n",api,fmt,w,h,flags[fl],ret); return 4;}
            if (!bench) for (int y = 0; y < h; y++)
                if (fwrite(dst->data[0] + (ptrdiff_t)y * dst->linesize[0], 1, w, stdout) != w) return 5;
        }
        if (bench) {
            int64_t start = av_gettime_relative();
            for (int i = 0; i < bench; i++) {
                int ret = api ? sws_scale_frame(c, dst, src) : sws_scale(c,
                    (const uint8_t *const *)src->data, src->linesize, 0, h, dst->data, dst->linesize);
                if (ret < 0) return 6;
            }
            printf("api=%d fmt=%d size=%dx%d ms=%.6f\n", api, fmt, w, h,
                   (av_gettime_relative() - start) / (1000.0 * bench));
        }
        sws_freeContext(c); av_frame_free(&src); av_frame_free(&dst);
    }
    return 0;
}
