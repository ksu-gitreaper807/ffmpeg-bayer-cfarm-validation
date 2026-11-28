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

int benchmark_main(int argc, char **argv);
#define main benchmark_main
#include "harness-arm.c"
#undef main
#include <sys/mman.h>
#include <unistd.h>
int main(void)
{
    int widths[]={4,6,18,20,22,34,36,38,64,66,130,514},heights[]={4,6,8,18};
    enum AVPixelFormat formats[]={AV_PIX_FMT_BAYER_RGGB8,AV_PIX_FMT_BAYER_BGGR8,AV_PIX_FMT_BAYER_GBRG8,AV_PIX_FMT_BAYER_GRBG8};
    long pg=sysconf(_SC_PAGESIZE);int count=0;
    for(int f=0;f<4;f++)for(int wi=0;wi<12;wi++)for(int hi=0;hi<4;hi++)for(int edge=0;edge<2;edge++)for(int flip=0;flip<4;flip++) {
        int w=widths[wi],h=heights[hi],st=3*pg;size_t len=(size_t)st*h;
        uint8_t *ms=mmap(NULL,len,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        uint8_t *md=mmap(NULL,len,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        if(ms==MAP_FAILED||md==MAP_FAILED)return 2;
        for(int y=0;y<h;y++)if(mprotect(ms+y*(ptrdiff_t)st+pg,pg,PROT_READ|PROT_WRITE)||mprotect(md+y*(ptrdiff_t)st+pg,pg,PROT_READ|PROT_WRITE))return 3;
        uint8_t *s=ms+pg+(edge?pg-w:0),*d=md+pg+(edge?pg-w:0);
        uint8_t *padded[4]={0},*ref[4]={0};int ps[4],rs[4];
        if(av_image_alloc(padded,ps,w,h,formats[f],64)<0||av_image_alloc(ref,rs,w+64,h,AV_PIX_FMT_GRAY8,64)<0)return 4;
        for(int y=0;y<h;y++)for(int x=0;x<w;x++)padded[0][y*(ptrdiff_t)ps[0]+x]=s[y*(ptrdiff_t)st+x]=(x*37+y*91)&255;
        SwsContext *c=sws_getContext(w,h,formats[f],w,h,AV_PIX_FMT_GRAY8,SWS_BILINEAR,NULL,NULL,NULL);
        if(!c)return 5;
        sws_internal(c)->bayer_gray_block=NULL;
        const uint8_t *in[4]={padded[0]+(flip&1?(ptrdiff_t)(h-1)*ps[0]:0)};
        uint8_t *out[4]={ref[0]+(flip&2?(ptrdiff_t)(h-1)*rs[0]:0)};
        int is[4]={flip&1?-ps[0]:ps[0]},os[4]={flip&2?-rs[0]:rs[0]};
        if(sws_scale(c,in,is,0,h,out,os)!=h)return 6;
        convert(s+(flip&1?(ptrdiff_t)(h-1)*st:0),flip&1?-st:st,d+(flip&2?(ptrdiff_t)(h-1)*st:0),flip&2?-st:st,w,h,f,0);
        for(int y=0;y<h;y++)if(memcmp(d+y*(ptrdiff_t)st,ref[0]+y*(ptrdiff_t)rs[0],w))return 7;
        sws_freeContext(c);av_freep(&padded[0]);av_freep(&ref[0]);munmap(ms,len);munmap(md,len);count++;
    }
    printf("PASS %d protected-row conversions; both edges, four patterns and stride signs\n",count);
    return 0;
}
