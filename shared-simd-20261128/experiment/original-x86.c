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
#if HAVE_AVX2_INTRINSICS
#include <immintrin.h>
#define AVX __attribute__((target("avx2")))
static AVX inline __m256i load8(const uint8_t *p)
{
    __m128i x = _mm_loadu_si128((const __m128i *)p);
    return _mm256_cvtepu16_epi32(_mm_and_si128(x, _mm_set1_epi16(255)));
}
static AVX inline __m256i add2(__m256i a, __m256i b)
{
    return _mm256_add_epi32(a, b);
}
static AVX inline __m256i avg2(__m256i a, __m256i b)
{
    return _mm256_srli_epi32(add2(a, b), 1);
}
static AVX inline __m256i avg4(__m256i a, __m256i b, __m256i c, __m256i d)
{
    return _mm256_srli_epi32(add2(add2(a, b), add2(c, d)), 2);
}
static AVX inline __m256i vg(__m256i r, __m256i g, __m256i b)
{
    __m256i v = add2(add2(_mm256_mullo_epi32(r, _mm256_set1_epi32(8414)),
                          _mm256_mullo_epi32(g, _mm256_set1_epi32(16519))),
                     _mm256_mullo_epi32(b, _mm256_set1_epi32(3208)));
    v = _mm256_srli_epi32(add2(v, _mm256_set1_epi32(524544)), 9);
    v = _mm256_min_epi32(_mm256_slli_epi32(v, 1), _mm256_set1_epi32(32767));
    v = _mm256_srai_epi32(
        add2(_mm256_mullo_epi32(v, _mm256_set1_epi32(19078)), _mm256_set1_epi32(-39084288)), 14);
    v = _mm256_srai_epi32(add2(v, _mm256_set1_epi32(64)), 7);
    return _mm256_max_epi32(_mm256_setzero_si256(), _mm256_min_epi32(v, _mm256_set1_epi32(255)));
}
AVX void ff_sws_bayer_gray_block_avx2(const uint8_t *s, ptrdiff_t st, uint8_t *d, ptrdiff_t dt,
                                      int fmt)
{
    const uint8_t *a = s - st, *b = s, *c = s + st, *e = s + 2 * st;
    __m256i am = load8(a - 1), a0 = load8(a), ap = load8(a + 1), bm = load8(b - 1), b0 = load8(b),
            bp = load8(b + 1), b2 = load8(b + 2), cm = load8(c - 1), c0 = load8(c),
            cp = load8(c + 1), c2 = load8(c + 2), e0 = load8(e), ep = load8(e + 1),
            e2 = load8(e + 2);
    __m256i r0, r1, r2, r3, g0, g1, g2, g3, z0, z1, z2, z3;
    if (fmt < 2) {
        r0 = avg4(am, ap, cm, cp);
        g0 = avg4(a0, bm, bp, c0);
        z0 = b0;
        r1 = avg2(ap, cp);
        g1 = bp;
        z1 = avg2(b0, b2);
        r2 = avg2(cm, cp);
        g2 = c0;
        z2 = avg2(b0, e0);
        r3 = cp;
        g3 = avg4(bp, c0, c2, ep);
        z3 = avg4(b0, b2, e0, e2);
    } else {
        __m256i a2 = load8(a + 2), em = load8(e - 1);
        r0 = avg2(a0, c0);
        g0 = b0;
        z0 = avg2(bm, bp);
        r1 = avg4(a0, a2, c0, c2);
        g1 = avg4(ap, b0, b2, cp);
        z1 = bp;
        r2 = c0;
        g2 = avg4(b0, cm, cp, e0);
        z2 = avg4(bm, bp, em, ep);
        r3 = avg2(c0, c2);
        g3 = cp;
        z3 = avg2(bp, ep);
    }
    int swap = fmt == 0 || fmt == 3;
    __m256i y00 = vg(swap ? z0 : r0, g0, swap ? r0 : z0),
            y01 = vg(swap ? z1 : r1, g1, swap ? r1 : z1);
    __m256i y10 = vg(swap ? z2 : r2, g2, swap ? r2 : z2),
            y11 = vg(swap ? z3 : r3, g3, swap ? r3 : z3);
    int t0[8], t1[8], t2[8], t3[8];
    _mm256_storeu_si256((__m256i *)t0, y00);
    _mm256_storeu_si256((__m256i *)t1, y01);
    _mm256_storeu_si256((__m256i *)t2, y10);
    _mm256_storeu_si256((__m256i *)t3, y11);
    for (int i = 0; i < 8; i++) {
        d[2 * i] = t0[i];
        d[2 * i + 1] = t1[i];
        d[dt + 2 * i] = t2[i];
        d[dt + 2 * i + 1] = t3[i];
    }
}
#endif
