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
#include <immintrin.h>
#define BAYER_TARGET __attribute__((target("avx2")))
#define BAYER_FUNCTION candidate_block
typedef __m256i BayerVector;
#define VADD(a, b) _mm256_add_epi32(a, b)
#define VMUL(a, n) _mm256_mullo_epi32(a, _mm256_set1_epi32(n))
#define VSHR(a, n) _mm256_srli_epi32(a, n)
#define VSAR(a, n) _mm256_srai_epi32(a, n)
#define VMIN(a, b) _mm256_min_epi32(a, b)
#define VMAX(a, b) _mm256_max_epi32(a, b)
#define VCONST(n) _mm256_set1_epi32(n)
void candidate_block(const uint8_t *, ptrdiff_t, uint8_t *, ptrdiff_t, int);

static BAYER_TARGET inline BayerVector load_cells(const uint8_t *src)
{
    const __m128i bytes = _mm_loadu_si128((const __m128i *)src);
    return _mm256_cvtepu16_epi32(_mm_and_si128(bytes, _mm_set1_epi16(255)));
}

static BAYER_TARGET inline void store_cells(uint8_t *dst, BayerVector even, BayerVector odd)
{
#ifdef SCALAR_STORE
    int a[8], b[8];
    _mm256_storeu_si256((__m256i *)a, even);
    _mm256_storeu_si256((__m256i *)b, odd);
    for (int i = 0; i < 8; i++) {
        dst[2 * i] = a[i];
        dst[2 * i + 1] = b[i];
    }
#else
    /* Narrow each set of eight cells, then interleave adjacent pixels. */
    __m128i even16 = _mm_packus_epi32(_mm256_castsi256_si128(even),
                                     _mm256_extracti128_si256(even, 1));
    __m128i odd16 = _mm_packus_epi32(_mm256_castsi256_si128(odd),
                                    _mm256_extracti128_si256(odd, 1));
    __m128i bytes = _mm_packus_epi16(even16, odd16);
    _mm_storeu_si128((__m128i *)dst, _mm_unpacklo_epi8(bytes, _mm_srli_si128(bytes, 8)));
#endif
}
#include "grayscale_template.h"
