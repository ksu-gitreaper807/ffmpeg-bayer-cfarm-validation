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

/* Shared SIMD arithmetic. The including file supplies vector operations,
 * an even-byte load, an interleaved byte store and a public function name.
 * Each vector lane represents one Bayer 2x2 cell; no lane count is assumed. */
static BAYER_TARGET inline BayerVector average2(BayerVector a, BayerVector b)
{
    return VSHR(VADD(a, b), 1);
}

static BAYER_TARGET inline BayerVector average4(BayerVector a, BayerVector b,
                                               BayerVector c, BayerVector d)
{
    return VSHR(VADD(VADD(a, b), VADD(c, d)), 2);
}

static BAYER_TARGET inline BayerVector grayscale(BayerVector red, BayerVector green,
                                                BayerVector blue, int red_weight,
                                                int blue_weight)
{
    /* Keep the existing RGB24 -> luma -> full-range GRAY8 rounding stages. */
    BayerVector y = VADD(VADD(VMUL(red, red_weight), VMUL(green, 16519)), VMUL(blue, blue_weight));
    y = VSHR(VADD(y, VCONST(524544)), 9);
    y = VMIN(VADD(y, y), VCONST(32767));
    y = VSAR(VADD(VMUL(y, 19078), VCONST(-39084288)), 14);
    y = VSAR(VADD(y, VCONST(64)), 7);
    return VMAX(VCONST(0), VMIN(y, VCONST(255)));
}

BAYER_TARGET void BAYER_FUNCTION(const uint8_t *src, ptrdiff_t src_stride,
                                 uint8_t *dst, ptrdiff_t dst_stride, int pattern)
{
    const uint8_t *above = src - src_stride, *top = src;
    const uint8_t *bottom = src + src_stride, *below = src + 2 * src_stride;
    BayerVector red[2][2], green[2][2], blue[2][2];
    const int swap = pattern == 0 || pattern == 3;
    const int red_weight = swap ? 3208 : 8414, blue_weight = swap ? 8414 : 3208;
    /* "red" and "blue" name the BGGR/GBRG template channels here.
     * RGGB/GRBG exchange their weights when forming grayscale below. */
    if (pattern < 2) {
        red[0][0] = average4(load_cells(above - 1), load_cells(above + 1),
                             load_cells(bottom - 1), load_cells(bottom + 1));
        green[0][0] = average4(load_cells(above), load_cells(top - 1),
                               load_cells(top + 1), load_cells(bottom));
        blue[0][0] = load_cells(top);
        red[0][1] = average2(load_cells(above + 1), load_cells(bottom + 1));
        green[0][1] = load_cells(top + 1);
        blue[0][1] = average2(load_cells(top), load_cells(top + 2));
        red[1][0] = average2(load_cells(bottom - 1), load_cells(bottom + 1));
        green[1][0] = load_cells(bottom);
        blue[1][0] = average2(load_cells(top), load_cells(below));
        red[1][1] = load_cells(bottom + 1);
        green[1][1] = average4(load_cells(top + 1), load_cells(bottom),
                               load_cells(bottom + 2), load_cells(below + 1));
        blue[1][1] = average4(load_cells(top), load_cells(top + 2),
                              load_cells(below), load_cells(below + 2));
    } else {
        red[0][0] = average2(load_cells(above), load_cells(bottom));
        green[0][0] = load_cells(top);
        blue[0][0] = average2(load_cells(top - 1), load_cells(top + 1));
        red[0][1] = average4(load_cells(above), load_cells(above + 2),
                             load_cells(bottom), load_cells(bottom + 2));
        green[0][1] = average4(load_cells(above + 1), load_cells(top),
                               load_cells(top + 2), load_cells(bottom + 1));
        blue[0][1] = load_cells(top + 1);
        red[1][0] = load_cells(bottom);
        green[1][0] = average4(load_cells(top), load_cells(bottom - 1),
                               load_cells(bottom + 1), load_cells(below));
        blue[1][0] = average4(load_cells(top - 1), load_cells(top + 1),
                              load_cells(below - 1), load_cells(below + 1));
        red[1][1] = average2(load_cells(bottom), load_cells(bottom + 2));
        green[1][1] = load_cells(bottom + 1);
        blue[1][1] = average2(load_cells(top + 1), load_cells(below + 1));
    }
#ifdef BAYER_UNROLL
#pragma GCC unroll 2
#endif
    for (int row = 0; row < 2; row++) {
        BayerVector gray[2];
#ifdef BAYER_UNROLL
#pragma GCC unroll 2
#endif
        for (int column = 0; column < 2; column++) {
            gray[column] = grayscale(red[row][column], green[row][column],
                                      blue[row][column], red_weight, blue_weight);
        }
        store_cells(dst + row * dst_stride, gray[0], gray[1]);
    }
}
