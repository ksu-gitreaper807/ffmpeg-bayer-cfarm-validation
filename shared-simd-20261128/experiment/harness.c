/*
 * Fused Bayer-to-grayscale conversion
 * Bayer interpolation derived from bayer_template.c
 * Copyright (c) 2011-2014 Peter Ross <pross@xvid.org>
 * This file is part of FFmpeg.
 *
 * FFmpeg is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * FFmpeg is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with FFmpeg; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
 */

#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "libavutil/imgutils.h"
#include "libavutil/mem.h"
#include "libswscale/swscale_internal.h"
#include "libswscale/bayer.h"

void candidate_block(const uint8_t *, ptrdiff_t, uint8_t *, ptrdiff_t, int);
static void convert(const uint8_t *s, int ss, uint8_t *d, int ds, int w, int h, int fmt, int simd)
{
    for (int y=0;y<h;y+=2) {
        if (y && y<h-2) {
            ff_sws_bayer_gray_block_c(s+y*(ptrdiff_t)ss,ss,d+y*(ptrdiff_t)ds,ds,1,fmt);
            for (int x=2;x<w-2;) {
                if (x+18<=w) {
                    if (simd) ff_sws_bayer_gray_block_avx2(s+y*(ptrdiff_t)ss+x,ss,d+y*(ptrdiff_t)ds+x,ds,fmt);
                    else candidate_block(s+y*(ptrdiff_t)ss+x,ss,d+y*(ptrdiff_t)ds+x,ds,fmt);
                    x+=16;
                } else {
                    ff_sws_bayer_gray_block_c(s+y*(ptrdiff_t)ss+x,ss,d+y*(ptrdiff_t)ds+x,ds,0,fmt);
                    x+=2;
                }
            }
            ff_sws_bayer_gray_block_c(s+y*(ptrdiff_t)ss+w-2,ss,d+y*(ptrdiff_t)ds+w-2,ds,1,fmt);
        } else for (int x=0;x<w;x+=2)
            ff_sws_bayer_gray_block_c(s+y*(ptrdiff_t)ss+x,ss,d+y*(ptrdiff_t)ds+x,ds,1,fmt);
    }
}
static double now(void) { struct timespec t;clock_gettime(CLOCK_THREAD_CPUTIME_ID,&t);return t.tv_sec+t.tv_nsec*1e-9; }
static int test(int w,int h,int fmt,int flip,int timed,int loops)
{
    enum AVPixelFormat formats[]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};
    uint8_t *s[4]={0},*d[4]={0},*r[4]={0};int ss[4],ds[4],rs[4];
    if(av_image_alloc(s,ss,w,h,formats[fmt],64)<0 || av_image_alloc(d,ds,w+64,h,AV_PIX_FMT_GRAY8,64)<0 || av_image_alloc(r,rs,w+64,h,AV_PIX_FMT_GRAY8,64)<0)return 2;
    SwsContext *c=sws_getContext(w,h,formats[fmt],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
    if(!c)return 3;
    sws_internal(c)->bayer_gray_block=NULL;
    const uint8_t *in[4]={s[0]+(flip&1?(ptrdiff_t)(h-1)*ss[0]:0)};
    uint8_t *out[4]={d[0]+(flip&2?(ptrdiff_t)(h-1)*ds[0]:0)};
    uint8_t *ref[4]={r[0]+(flip&2?(ptrdiff_t)(h-1)*rs[0]:0)};
    int is[4]={flip&1?-ss[0]:ss[0]},os[4]={flip&2?-ds[0]:ds[0]},es[4]={flip&2?-rs[0]:rs[0]};
    uint32_t state=1;
    for(int frame=0;frame<3;frame++) {
        for(int y=0;y<h;y++)for(int x=0;x<w;x++) {
            state=state*1664525U+1013904223U;
            s[0][y*(ptrdiff_t)ss[0]+x]=frame==0?state>>24:frame==1?((x+y)&1)*255:255;
        }
        if(sws_scale(c,in,is,0,h,ref,es)!=h)return 4;
        for(int mode=0;mode<2;mode++) {
            memset(d[0],0xa5,(size_t)ds[0]*h);
            convert(in[0],is[0],out[0],os[0],w,h,fmt,mode);
            for(int y=0;y<h;y++) {
                if(memcmp(d[0]+y*(ptrdiff_t)ds[0],r[0]+y*(ptrdiff_t)rs[0],w)) {
                    fprintf(stderr,"MISMATCH %dx%d fmt=%d flip=%d frame=%d mode=%d row=%d\n",w,h,fmt,flip,frame,mode,y);return 5;
                }
                for(int x=w;x<ds[0];x++)if(d[0][y*(ptrdiff_t)ds[0]+x]!=0xa5)return 6;
            }
        }
    }
    if(timed) {
        for(int y=0;y<h;y++)for(int x=0;x<w;x++) {
            state=state*1664525U+1013904223U;
            s[0][y*(ptrdiff_t)ss[0]+x]=state>>24;
        }
        for(int mode=0;mode<3;mode++) {
            for(int i=0;i<3;i++) {
                if(mode==2)sws_scale(c,in,is,0,h,out,os);
                else convert(in[0],is[0],out[0],os[0],w,h,fmt,mode);
            }
            double t=now();
            for(int i=0;i<loops;i++) {
                if(mode==2)sws_scale(c,in,is,0,h,out,os);
                else convert(in[0],is[0],out[0],os[0],w,h,fmt,mode);
            }
            printf("fmt=%d size=%dx%d mode=%d ms=%.6f\n",fmt,w,h,mode,(now()-t)*1000/loops);
        }
    }
    sws_freeContext(c);av_freep(&s[0]);av_freep(&d[0]);av_freep(&r[0]);return 0;
}
int main(int argc,char **argv)
{
    int widths[]={4,6,10,12,18,20,22,34,36,38,66,130},heights[]={4,6,8,18,50};
    if(argc==1) {
        for(int f=0;f<4;f++)for(int w=0;w<12;w++)for(int h=0;h<5;h++)for(int flip=0;flip<4;flip++)
            if(test(widths[w],heights[h],f,flip,0,0))return 1;
        puts("PASS 960 cases / 2880 frames, C and AVX2, original-cascade reference, four patterns and stride signs");
    } else {
        int n=atoi(argv[1]);
        for(int f=0;f<4;f++)if(test(argc>2?atoi(argv[2]):1920,argc>3?atoi(argv[3]):1080,f,0,1,n))return 1;
    }
    return 0;
}
