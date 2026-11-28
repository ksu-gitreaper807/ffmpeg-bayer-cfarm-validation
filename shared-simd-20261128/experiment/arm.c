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
#include <arm_neon.h>
#define BAYER_TARGET
#define BAYER_FUNCTION candidate_block
typedef int32x4_t BayerVector;
#define VADD(a, b) vaddq_s32(a, b)
#define VMUL(a, n) vmulq_n_s32(a, n)
#define VSHR(a, n) vshrq_n_s32(a, n)
#define VSAR(a, n) vshrq_n_s32(a, n)
#define VMIN(a, b) vminq_s32(a, b)
#define VMAX(a, b) vmaxq_s32(a, b)
#define VCONST(n) vdupq_n_s32(n)
void candidate_block(const uint8_t *, ptrdiff_t, uint8_t *, ptrdiff_t, int);

static inline BayerVector load_cells(const uint8_t *src)
{
    uint8x8_t bytes = vld1_u8(src);
    uint8x8_t even = vuzp1_u8(bytes, bytes);
    return vreinterpretq_s32_u32(vmovl_u16(vget_low_u16(vmovl_u8(even))));
}

static inline void store_cells(uint8_t *dst, BayerVector even, BayerVector odd)
{
#ifdef SCALAR_STORE
    int a[4], b[4];
    vst1q_s32(a, even);
    vst1q_s32(b, odd);
    for (int i = 0; i < 4; i++) {
        dst[2 * i] = a[i];
        dst[2 * i + 1] = b[i];
    }
#else
    uint16x8_t halves = vcombine_u16(vqmovun_s32(even), vqmovun_s32(odd));
    uint8x8_t bytes = vmovn_u16(halves);
    vst1_u8(dst, vzip1_u8(bytes, vext_u8(bytes, bytes, 4)));
#endif
}
#include "grayscale_template.h"
