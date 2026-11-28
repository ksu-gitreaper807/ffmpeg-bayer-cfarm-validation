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

#include "config.h"
#include "libswscale/bayer.h"
#if HAVE_INTRINSICS_NEON
#include <arm_neon.h>
static inline uint32x4_t nload(const uint8_t *p)
{
    uint8x8_t x = vld1_u8(p);
    uint8x8_t even = vuzp1_u8(x, x);
    return vmovl_u16(vget_low_u16(vmovl_u8(even)));
}
static inline uint32x4_t n2(uint32x4_t a, uint32x4_t b)
{
    return vshrq_n_u32(vaddq_u32(a, b), 1);
}
static inline uint32x4_t n4(uint32x4_t a, uint32x4_t b, uint32x4_t c, uint32x4_t d)
{
    return vshrq_n_u32(vaddq_u32(vaddq_u32(a, b), vaddq_u32(c, d)), 2);
}
static inline int32x4_t ng(uint32x4_t r, uint32x4_t g, uint32x4_t b)
{
    uint32x4_t v = vmlaq_n_u32(vmlaq_n_u32(vmulq_n_u32(r, 8414), g, 16519), b, 3208);
    v = vshrq_n_u32(vaddq_u32(v, vdupq_n_u32(524544)), 9);
    v = vminq_u32(vshlq_n_u32(v, 1), vdupq_n_u32(32767));
    int32x4_t z = vreinterpretq_s32_u32(v);
    z = vshrq_n_s32(vsubq_s32(vmulq_n_s32(z, 19078), vdupq_n_s32(39084288)), 14);
    z = vshrq_n_s32(vaddq_s32(z, vdupq_n_s32(64)), 7);
    return vmaxq_s32(vdupq_n_s32(0), vminq_s32(z, vdupq_n_s32(255)));
}
void ff_sws_bayer_gray_block_neon(const uint8_t *s, ptrdiff_t st, uint8_t *d, ptrdiff_t dt, int fmt)
{
    const uint8_t *a = s - st, *b = s, *c = s + st, *e = s + 2 * st;
    uint32x4_t am = nload(a - 1), a0 = nload(a), ap = nload(a + 1), bm = nload(b - 1),
               b0 = nload(b), bp = nload(b + 1), b2 = nload(b + 2), cm = nload(c - 1),
               c0 = nload(c), cp = nload(c + 1), c2 = nload(c + 2), e0 = nload(e),
               ep = nload(e + 1), e2 = nload(e + 2);
    uint32x4_t r0, r1, r2, r3, g0, g1, g2, g3, z0, z1, z2, z3;
    if (fmt < 2) {
        r0 = n4(am, ap, cm, cp);
        g0 = n4(a0, bm, bp, c0);
        z0 = b0;
        r1 = n2(ap, cp);
        g1 = bp;
        z1 = n2(b0, b2);
        r2 = n2(cm, cp);
        g2 = c0;
        z2 = n2(b0, e0);
        r3 = cp;
        g3 = n4(bp, c0, c2, ep);
        z3 = n4(b0, b2, e0, e2);
    } else {
        uint32x4_t a2 = nload(a + 2), em = nload(e - 1);
        r0 = n2(a0, c0);
        g0 = b0;
        z0 = n2(bm, bp);
        r1 = n4(a0, a2, c0, c2);
        g1 = n4(ap, b0, b2, cp);
        z1 = bp;
        r2 = c0;
        g2 = n4(b0, cm, cp, e0);
        z2 = n4(bm, bp, em, ep);
        r3 = n2(c0, c2);
        g3 = cp;
        z3 = n2(bp, ep);
    }
    int swap = fmt == 0 || fmt == 3;
    int32x4_t y0 = ng(swap ? z0 : r0, g0, swap ? r0 : z0),
              y1 = ng(swap ? z1 : r1, g1, swap ? r1 : z1),
              y2 = ng(swap ? z2 : r2, g2, swap ? r2 : z2),
              y3 = ng(swap ? z3 : r3, g3, swap ? r3 : z3);
    int t0[4], t1[4], t2[4], t3[4];
    vst1q_s32(t0, y0);
    vst1q_s32(t1, y1);
    vst1q_s32(t2, y2);
    vst1q_s32(t3, y3);
    for (int i = 0; i < 4; i++) {
        d[2 * i] = t0[i];
        d[2 * i + 1] = t1[i];
        d[dt + 2 * i] = t2[i];
        d[dt + 2 * i + 1] = t3[i];
    }
}
#endif
