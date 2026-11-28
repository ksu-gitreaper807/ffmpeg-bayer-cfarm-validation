
/job/outputs/bayer-gray/middle-ground/arm-gcc12-weights.o:     file format elf64-littleaarch64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	8b010005 	add	x5, x0, x1
   4:	cb010006 	sub	x6, x0, x1
   8:	8b0100a7 	add	x7, x5, x1
   c:	fc5ff005 	ldur	d5, [x0, #-1]
  10:	fc616802 	ldr	d2, [x0, x1]
  14:	7100009f 	cmp	w4, #0x0
  18:	fc6168a4 	ldr	d4, [x5, x1]
  1c:	7a431884 	ccmp	w4, #0x3, #0x4, ne	// ne = any
  20:	fc5ff0a1 	ldur	d1, [x5, #-1]
  24:	0e0518a5 	uzp1	v5.8b, v5.8b, v5.8b
  28:	fd400003 	ldr	d3, [x0]
  2c:	0e021842 	uzp1	v2.8b, v2.8b, v2.8b
  30:	fd4000c0 	ldr	d0, [x6]
  34:	0e041896 	uzp1	v22.8b, v4.8b, v4.8b
  38:	fc4010b2 	ldur	d18, [x5, #1]
  3c:	0e011821 	uzp1	v1.8b, v1.8b, v1.8b
  40:	fc401004 	ldur	d4, [x0, #1]
  44:	0e031863 	uzp1	v3.8b, v3.8b, v3.8b
  48:	fc4010c7 	ldur	d7, [x6, #1]
  4c:	0e001800 	uzp1	v0.8b, v0.8b, v0.8b
  50:	fc4010f5 	ldur	d21, [x7, #1]
  54:	0e121a52 	uzp1	v18.8b, v18.8b, v18.8b
  58:	fc402006 	ldur	d6, [x0, #2]
  5c:	0e041884 	uzp1	v4.8b, v4.8b, v4.8b
  60:	fc4020b0 	ldur	d16, [x5, #2]
  64:	0e0718e7 	uzp1	v7.8b, v7.8b, v7.8b
  68:	0e151ab5 	uzp1	v21.8b, v21.8b, v21.8b
  6c:	1a9f17e0 	cset	w0, eq	// eq = none
  70:	0e0618c6 	uzp1	v6.8b, v6.8b, v6.8b
  74:	7100001f 	cmp	w0, #0x0
  78:	0e101a10 	uzp1	v16.8b, v16.8b, v16.8b
  7c:	52819101 	mov	w1, #0xc88                 	// #3208
  80:	2f08a4f3 	uxtl	v19.8h, v7.8b
  84:	52841bc0 	mov	w0, #0x20de                	// #8414
  88:	2f08a411 	uxtl	v17.8h, v0.8b
  8c:	1a810005 	csel	w5, w0, w1, eq	// eq = none
  90:	2f08a6d6 	uxtl	v22.8h, v22.8b
  94:	1a800020 	csel	w0, w1, w0, eq	// eq = none
  98:	2f08a614 	uxtl	v20.8h, v16.8b
  9c:	2f08a442 	uxtl	v2.8h, v2.8b
  a0:	2f08a4c6 	uxtl	v6.8h, v6.8b
  a4:	2f08a484 	uxtl	v4.8h, v4.8b
  a8:	2f08a4a5 	uxtl	v5.8h, v5.8b
  ac:	2f08a463 	uxtl	v3.8h, v3.8b
  b0:	2f08a421 	uxtl	v1.8h, v1.8b
  b4:	2f08a652 	uxtl	v18.8h, v18.8b
  b8:	2f08a6b5 	uxtl	v21.8h, v21.8b
  bc:	2f10a660 	uxtl	v0.4s, v19.4h
  c0:	2f10a6d6 	uxtl	v22.4s, v22.4h
  c4:	2f10a4c6 	uxtl	v6.4s, v6.4h
  c8:	2f10a484 	uxtl	v4.4s, v4.4h
  cc:	2f10a4a5 	uxtl	v5.4s, v5.4h
  d0:	2f10a463 	uxtl	v3.4s, v3.4h
  d4:	2f10a421 	uxtl	v1.4s, v1.4h
  d8:	2f10a652 	uxtl	v18.4s, v18.4h
  dc:	2f10a694 	uxtl	v20.4s, v20.4h
  e0:	2f10a631 	uxtl	v17.4s, v17.4h
  e4:	2f10a453 	uxtl	v19.4s, v2.4h
  e8:	2f10a6b5 	uxtl	v21.4s, v21.4h
  ec:	1e2700b0 	fmov	s16, w5
  f0:	1e270007 	fmov	s7, w0
  f4:	7100049f 	cmp	w4, #0x1
  f8:	54000d8d 	b.le	2a8 <candidate_block+0x2a8>
  fc:	fc5ff0e2 	ldur	d2, [x7, #-1]
 100:	4ea58498 	add	v24.4s, v4.4s, v5.4s
 104:	fc4020d7 	ldur	d23, [x6, #2]
 108:	4eb38694 	add	v20.4s, v20.4s, v19.4s
 10c:	0e021845 	uzp1	v5.8b, v2.8b, v2.8b
 110:	0e171af7 	uzp1	v23.8b, v23.8b, v23.8b
 114:	4ea68642 	add	v2.4s, v18.4s, v6.4s
 118:	4ea38400 	add	v0.4s, v0.4s, v3.4s
 11c:	2f08a4a5 	uxtl	v5.8h, v5.8b
 120:	2f08a6f7 	uxtl	v23.8h, v23.8b
 124:	4ea38421 	add	v1.4s, v1.4s, v3.4s
 128:	4eb286d6 	add	v22.4s, v22.4s, v18.4s
 12c:	2e6512a5 	uaddw	v5.4s, v21.4s, v5.4h
 130:	2e771226 	uaddw	v6.4s, v17.4s, v23.4h
 134:	4ea28400 	add	v0.4s, v0.4s, v2.4s
 138:	4eb68421 	add	v1.4s, v1.4s, v22.4s
 13c:	4eb884a5 	add	v5.4s, v5.4s, v24.4s
 140:	4eb484c6 	add	v6.4s, v6.4s, v20.4s
 144:	4eb18671 	add	v17.4s, v19.4s, v17.4s
 148:	4ea486b5 	add	v21.4s, v21.4s, v4.4s
 14c:	4f3e0421 	sshr	v1.4s, v1.4s, #2
 150:	4f3e0400 	sshr	v0.4s, v0.4s, #2
 154:	4f3e04c6 	sshr	v6.4s, v6.4s, #2
 158:	4f3f0694 	sshr	v20.4s, v20.4s, #1
 15c:	4f3f0631 	sshr	v17.4s, v17.4s, #1
 160:	4f3e04a5 	sshr	v5.4s, v5.4s, #2
 164:	4f3f0718 	sshr	v24.4s, v24.4s, #1
 168:	4f3f06b5 	sshr	v21.4s, v21.4s, #1
 16c:	90000000 	adrp	x0, 0 <candidate_block>
 170:	3dc00002 	ldr	q2, [x0]
 174:	90000000 	adrp	x0, 0 <candidate_block>
 178:	3dc00016 	ldr	q22, [x0]
 17c:	90000000 	adrp	x0, 0 <candidate_block>
 180:	4ea29c63 	mul	v3.4s, v3.4s, v2.4s
 184:	4ea29c21 	mul	v1.4s, v1.4s, v2.4s
 188:	4ea29c00 	mul	v0.4s, v0.4s, v2.4s
 18c:	4ea29e42 	mul	v2.4s, v18.4s, v2.4s
 190:	6f900223 	mla	v3.4s, v17.4s, v16.s[0]
 194:	6f900261 	mla	v1.4s, v19.4s, v16.s[0]
 198:	6f9000c0 	mla	v0.4s, v6.4s, v16.s[0]
 19c:	6f900282 	mla	v2.4s, v20.4s, v16.s[0]
 1a0:	6f870303 	mla	v3.4s, v24.4s, v7.s[0]
 1a4:	6f8700a1 	mla	v1.4s, v5.4s, v7.s[0]
 1a8:	6f870080 	mla	v0.4s, v4.4s, v7.s[0]
 1ac:	6f8702a2 	mla	v2.4s, v21.4s, v7.s[0]
 1b0:	4eb68463 	add	v3.4s, v3.4s, v22.4s
 1b4:	4eb68421 	add	v1.4s, v1.4s, v22.4s
 1b8:	4eb68400 	add	v0.4s, v0.4s, v22.4s
 1bc:	4eb68442 	add	v2.4s, v2.4s, v22.4s
 1c0:	4f370463 	sshr	v3.4s, v3.4s, #9
 1c4:	3dc00005 	ldr	q5, [x0]
 1c8:	90000000 	adrp	x0, 0 <candidate_block>
 1cc:	4f03c7e6 	movi	v6.4s, #0x7f, msl #8
 1d0:	3dc00004 	ldr	q4, [x0]
 1d4:	4f370421 	sshr	v1.4s, v1.4s, #9
 1d8:	4ea38463 	add	v3.4s, v3.4s, v3.4s
 1dc:	4f370400 	sshr	v0.4s, v0.4s, #9
 1e0:	4f370442 	sshr	v2.4s, v2.4s, #9
 1e4:	4ea41c90 	mov	v16.16b, v4.16b
 1e8:	4ea66c63 	smin	v3.4s, v3.4s, v6.4s
 1ec:	4ea18421 	add	v1.4s, v1.4s, v1.4s
 1f0:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 1f4:	4ea28442 	add	v2.4s, v2.4s, v2.4s
 1f8:	4ea59470 	mla	v16.4s, v3.4s, v5.4s
 1fc:	4ea66c21 	smin	v1.4s, v1.4s, v6.4s
 200:	4f020403 	movi	v3.4s, #0x40
 204:	4ea41c87 	mov	v7.16b, v4.16b
 208:	4ea66c00 	smin	v0.4s, v0.4s, v6.4s
 20c:	4ea66c42 	smin	v2.4s, v2.4s, v6.4s
 210:	4ea41c86 	mov	v6.16b, v4.16b
 214:	4ea59427 	mla	v7.4s, v1.4s, v5.4s
 218:	4ea31c61 	mov	v1.16b, v3.16b
 21c:	4ea59444 	mla	v4.4s, v2.4s, v5.4s
 220:	4ea59406 	mla	v6.4s, v0.4s, v5.4s
 224:	4ea31c60 	mov	v0.16b, v3.16b
 228:	4f321601 	ssra	v1.4s, v16.4s, #14
 22c:	4ea31c62 	mov	v2.16b, v3.16b
 230:	4f0707e5 	movi	v5.4s, #0xff
 234:	4f3214e0 	ssra	v0.4s, v7.4s, #14
 238:	4f390421 	sshr	v1.4s, v1.4s, #7
 23c:	4f3214c2 	ssra	v2.4s, v6.4s, #14
 240:	4f321483 	ssra	v3.4s, v4.4s, #14
 244:	4f390400 	sshr	v0.4s, v0.4s, #7
 248:	4f000404 	movi	v4.4s, #0x0
 24c:	4ea56c21 	smin	v1.4s, v1.4s, v5.4s
 250:	4f390442 	sshr	v2.4s, v2.4s, #7
 254:	4ea56c00 	smin	v0.4s, v0.4s, v5.4s
 258:	4f390463 	sshr	v3.4s, v3.4s, #7
 25c:	4ea16481 	smax	v1.4s, v4.4s, v1.4s
 260:	4ea56c42 	smin	v2.4s, v2.4s, v5.4s
 264:	4ea06480 	smax	v0.4s, v4.4s, v0.4s
 268:	4ea56c63 	smin	v3.4s, v3.4s, v5.4s
 26c:	2e612821 	sqxtun	v1.4h, v1.4s
 270:	4ea26482 	smax	v2.4s, v4.4s, v2.4s
 274:	2e612800 	sqxtun	v0.4h, v0.4s
 278:	4ea36484 	smax	v4.4s, v4.4s, v3.4s
 27c:	6e612841 	sqxtun2	v1.8h, v2.4s
 280:	6e612880 	sqxtun2	v0.8h, v4.4s
 284:	0e212821 	xtn	v1.8b, v1.8h
 288:	0e212800 	xtn	v0.8b, v0.8h
 28c:	2e012023 	ext	v3.8b, v1.8b, v1.8b, #4
 290:	2e002002 	ext	v2.8b, v0.8b, v0.8b, #4
 294:	0e033821 	zip1	v1.8b, v1.8b, v3.8b
 298:	0e023800 	zip1	v0.8b, v0.8b, v2.8b
 29c:	fd000041 	str	d1, [x2]
 2a0:	fc236840 	str	d0, [x2, x3]
 2a4:	d65f03c0 	ret
 2a8:	fc5ff0d7 	ldur	d23, [x6, #-1]
 2ac:	4eb28439 	add	v25.4s, v1.4s, v18.4s
 2b0:	fc4020e2 	ldur	d2, [x7, #2]
 2b4:	4eb184a1 	add	v1.4s, v5.4s, v17.4s
 2b8:	0e171af7 	uzp1	v23.8b, v23.8b, v23.8b
 2bc:	0e021842 	uzp1	v2.8b, v2.8b, v2.8b
 2c0:	4ea384da 	add	v26.4s, v6.4s, v3.4s
 2c4:	4eb486b4 	add	v20.4s, v21.4s, v20.4s
 2c8:	2f08a6f1 	uxtl	v17.8h, v23.8b
 2cc:	2f08a442 	uxtl	v2.8h, v2.8b
 2d0:	4eb38495 	add	v21.4s, v4.4s, v19.4s
 2d4:	4ea08646 	add	v6.4s, v18.4s, v0.4s
 2d8:	2e711011 	uaddw	v17.4s, v0.4s, v17.4h
 2dc:	2e6212c2 	uaddw	v2.4s, v22.4s, v2.4h
 2e0:	4eb58420 	add	v0.4s, v1.4s, v21.4s
 2e4:	4ea386c5 	add	v5.4s, v22.4s, v3.4s
 2e8:	4eb58681 	add	v1.4s, v20.4s, v21.4s
 2ec:	4eb98631 	add	v17.4s, v17.4s, v25.4s
 2f0:	4eba8442 	add	v2.4s, v2.4s, v26.4s
 2f4:	4ea31c78 	mov	v24.16b, v3.16b
 2f8:	4eb21e54 	mov	v20.16b, v18.16b
 2fc:	4f3e0403 	sshr	v3.4s, v0.4s, #2
 300:	4f3e0432 	sshr	v18.4s, v1.4s, #2
 304:	4ea41c80 	mov	v0.16b, v4.16b
 308:	4eb31e61 	mov	v1.16b, v19.16b
 30c:	4f3f04c6 	sshr	v6.4s, v6.4s, #1
 310:	4f3f04a5 	sshr	v5.4s, v5.4s, #1
 314:	4f3e0631 	sshr	v17.4s, v17.4s, #2
 318:	4f3f0733 	sshr	v19.4s, v25.4s, #1
 31c:	4f3f0744 	sshr	v4.4s, v26.4s, #1
 320:	4f3e0455 	sshr	v21.4s, v2.4s, #2
 324:	17ffff92 	b	16c <candidate_block+0x16c>
