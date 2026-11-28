
/job/outputs/bayer-gray/middle-ground/arm-gcc12-unroll.o:     file format elf64-littleaarch64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	8b010005 	add	x5, x0, x1
   4:	fc5ff000 	ldur	d0, [x0, #-1]
   8:	8b0100a7 	add	x7, x5, x1
   c:	cb010006 	sub	x6, x0, x1
  10:	fc616806 	ldr	d6, [x0, x1]
  14:	fc5ff0a3 	ldur	d3, [x5, #-1]
  18:	0e001801 	uzp1	v1.8b, v0.8b, v0.8b
  1c:	fc6168a4 	ldr	d4, [x5, x1]
  20:	fd400000 	ldr	d0, [x0]
  24:	0e0618c6 	uzp1	v6.8b, v6.8b, v6.8b
  28:	fc4010f0 	ldur	d16, [x7, #1]
  2c:	0e031871 	uzp1	v17.8b, v3.8b, v3.8b
  30:	fd4000c2 	ldr	d2, [x6]
  34:	0e041892 	uzp1	v18.8b, v4.8b, v4.8b
  38:	fc401005 	ldur	d5, [x0, #1]
  3c:	0e001803 	uzp1	v3.8b, v0.8b, v0.8b
  40:	fc4010a4 	ldur	d4, [x5, #1]
  44:	0e101a13 	uzp1	v19.8b, v16.8b, v16.8b
  48:	fc4010c7 	ldur	d7, [x6, #1]
  4c:	0e021842 	uzp1	v2.8b, v2.8b, v2.8b
  50:	fc402000 	ldur	d0, [x0, #2]
  54:	0e0518a5 	uzp1	v5.8b, v5.8b, v5.8b
  58:	fc4020b0 	ldur	d16, [x5, #2]
  5c:	0e041884 	uzp1	v4.8b, v4.8b, v4.8b
  60:	0e0718e7 	uzp1	v7.8b, v7.8b, v7.8b
  64:	0e001800 	uzp1	v0.8b, v0.8b, v0.8b
  68:	0e101a10 	uzp1	v16.8b, v16.8b, v16.8b
  6c:	2f08a652 	uxtl	v18.8h, v18.8b
  70:	2f08a4c6 	uxtl	v6.8h, v6.8b
  74:	2f08a4a5 	uxtl	v5.8h, v5.8b
  78:	2f08a421 	uxtl	v1.8h, v1.8b
  7c:	2f08a631 	uxtl	v17.8h, v17.8b
  80:	2f08a484 	uxtl	v4.8h, v4.8b
  84:	2f08a463 	uxtl	v3.8h, v3.8b
  88:	2f08a400 	uxtl	v0.8h, v0.8b
  8c:	2f08a4e7 	uxtl	v7.8h, v7.8b
  90:	2f08a442 	uxtl	v2.8h, v2.8b
  94:	2f08a673 	uxtl	v19.8h, v19.8b
  98:	2f08a610 	uxtl	v16.8h, v16.8b
  9c:	2f10a652 	uxtl	v18.4s, v18.4h
  a0:	2f10a4c6 	uxtl	v6.4s, v6.4h
  a4:	2f10a4a5 	uxtl	v5.4s, v5.4h
  a8:	2f10a421 	uxtl	v1.4s, v1.4h
  ac:	2f10a631 	uxtl	v17.4s, v17.4h
  b0:	2f10a484 	uxtl	v4.4s, v4.4h
  b4:	2f10a475 	uxtl	v21.4s, v3.4h
  b8:	2f10a400 	uxtl	v0.4s, v0.4h
  bc:	2f10a4e7 	uxtl	v7.4s, v7.4h
  c0:	2f10a442 	uxtl	v2.4s, v2.4h
  c4:	2f10a673 	uxtl	v19.4s, v19.4h
  c8:	2f10a610 	uxtl	v16.4s, v16.4h
  cc:	7100049f 	cmp	w4, #0x1
  d0:	540016ad 	b.le	3a4 <candidate_block+0x3a4>
  d4:	fc5ff0e3 	ldur	d3, [x7, #-1]
  d8:	4ea184b7 	add	v23.4s, v5.4s, v1.4s
  dc:	fc4020d4 	ldur	d20, [x6, #2]
  e0:	4eb584e7 	add	v7.4s, v7.4s, v21.4s
  e4:	0e031861 	uzp1	v1.8b, v3.8b, v3.8b
  e8:	0e141a96 	uzp1	v22.8b, v20.8b, v20.8b
  ec:	4ea68603 	add	v3.4s, v16.4s, v6.4s
  f0:	4ea48652 	add	v18.4s, v18.4s, v4.4s
  f4:	2f08a421 	uxtl	v1.8h, v1.8b
  f8:	2f08a6d6 	uxtl	v22.8h, v22.8b
  fc:	4ea08480 	add	v0.4s, v4.4s, v0.4s
 100:	4eb58631 	add	v17.4s, v17.4s, v21.4s
 104:	2e611261 	uaddw	v1.4s, v19.4s, v1.4h
 108:	2e761056 	uaddw	v22.4s, v2.4s, v22.4h
 10c:	4ea084e0 	add	v0.4s, v7.4s, v0.4s
 110:	4eb28631 	add	v17.4s, v17.4s, v18.4s
 114:	4ea284d4 	add	v20.4s, v6.4s, v2.4s
 118:	4ea386d6 	add	v22.4s, v22.4s, v3.4s
 11c:	4eb78427 	add	v7.4s, v1.4s, v23.4s
 120:	4ea58673 	add	v19.4s, v19.4s, v5.4s
 124:	4f3e0412 	sshr	v18.4s, v0.4s, #2
 128:	4f3f0694 	sshr	v20.4s, v20.4s, #1
 12c:	4f3e0630 	sshr	v16.4s, v17.4s, #2
 130:	4f3e06d6 	sshr	v22.4s, v22.4s, #2
 134:	4f3f0463 	sshr	v3.4s, v3.4s, #1
 138:	4f3e04e7 	sshr	v7.4s, v7.4s, #2
 13c:	4f3f06f7 	sshr	v23.4s, v23.4s, #1
 140:	4f3f0662 	sshr	v2.4s, v19.4s, #1
 144:	7100009f 	cmp	w4, #0x0
 148:	1a9f17e0 	cset	w0, eq	// eq = none
 14c:	71000c9f 	cmp	w4, #0x3
 150:	1a9f17e1 	cset	w1, eq	// eq = none
 154:	2a010000 	orr	w0, w0, w1
 158:	34000080 	cbz	w0, 168 <candidate_block+0x168>
 15c:	4eb71ee0 	mov	v0.16b, v23.16b
 160:	4eb41e97 	mov	v23.16b, v20.16b
 164:	4ea01c14 	mov	v20.16b, v0.16b
 168:	4f03c7f8 	movi	v24.4s, #0x7f, msl #8
 16c:	90000001 	adrp	x1, 0 <candidate_block>
 170:	3dc00020 	ldr	q0, [x1]
 174:	90000001 	adrp	x1, 0 <candidate_block>
 178:	3dc00033 	ldr	q19, [x1]
 17c:	90000001 	adrp	x1, 0 <candidate_block>
 180:	4ea09ea0 	mul	v0.4s, v21.4s, v0.4s
 184:	3dc00031 	ldr	q17, [x1]
 188:	90000001 	adrp	x1, 0 <candidate_block>
 18c:	4eb39680 	mla	v0.4s, v20.4s, v19.4s
 190:	3dc00021 	ldr	q1, [x1]
 194:	90000001 	adrp	x1, 0 <candidate_block>
 198:	4f0707f4 	movi	v20.4s, #0xff
 19c:	4eb196e0 	mla	v0.4s, v23.4s, v17.4s
 1a0:	3dc00035 	ldr	q21, [x1]
 1a4:	90000001 	adrp	x1, 0 <candidate_block>
 1a8:	4f020411 	movi	v17.4s, #0x40
 1ac:	4ea18400 	add	v0.4s, v0.4s, v1.4s
 1b0:	3dc00033 	ldr	q19, [x1]
 1b4:	4f000401 	movi	v1.4s, #0x0
 1b8:	4f370400 	sshr	v0.4s, v0.4s, #9
 1bc:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 1c0:	4eb86c00 	smin	v0.4s, v0.4s, v24.4s
 1c4:	4eb59413 	mla	v19.4s, v0.4s, v21.4s
 1c8:	4eb11e20 	mov	v0.16b, v17.16b
 1cc:	4f321660 	ssra	v0.4s, v19.4s, #14
 1d0:	4f390400 	sshr	v0.4s, v0.4s, #7
 1d4:	4eb46c00 	smin	v0.4s, v0.4s, v20.4s
 1d8:	4ea06421 	smax	v1.4s, v1.4s, v0.4s
 1dc:	34000080 	cbz	w0, 1ec <candidate_block+0x1ec>
 1e0:	4ea51ca0 	mov	v0.16b, v5.16b
 1e4:	4eb61ec5 	mov	v5.16b, v22.16b
 1e8:	4ea01c16 	mov	v22.16b, v0.16b
 1ec:	4f03c7f5 	movi	v21.4s, #0x7f, msl #8
 1f0:	90000001 	adrp	x1, 0 <candidate_block>
 1f4:	2e612821 	sqxtun	v1.4h, v1.4s
 1f8:	3dc00020 	ldr	q0, [x1]
 1fc:	90000001 	adrp	x1, 0 <candidate_block>
 200:	3dc00033 	ldr	q19, [x1]
 204:	90000001 	adrp	x1, 0 <candidate_block>
 208:	4ea09e40 	mul	v0.4s, v18.4s, v0.4s
 20c:	3dc00032 	ldr	q18, [x1]
 210:	90000001 	adrp	x1, 0 <candidate_block>
 214:	4eb396c0 	mla	v0.4s, v22.4s, v19.4s
 218:	3dc00031 	ldr	q17, [x1]
 21c:	90000001 	adrp	x1, 0 <candidate_block>
 220:	4f0707f3 	movi	v19.4s, #0xff
 224:	4eb294a0 	mla	v0.4s, v5.4s, v18.4s
 228:	3dc00034 	ldr	q20, [x1]
 22c:	90000001 	adrp	x1, 0 <candidate_block>
 230:	4f020405 	movi	v5.4s, #0x40
 234:	4eb18400 	add	v0.4s, v0.4s, v17.4s
 238:	3dc00032 	ldr	q18, [x1]
 23c:	4f000411 	movi	v17.4s, #0x0
 240:	4f370400 	sshr	v0.4s, v0.4s, #9
 244:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 248:	4eb56c00 	smin	v0.4s, v0.4s, v21.4s
 24c:	4eb49412 	mla	v18.4s, v0.4s, v20.4s
 250:	4ea51ca0 	mov	v0.16b, v5.16b
 254:	4f321640 	ssra	v0.4s, v18.4s, #14
 258:	4f390400 	sshr	v0.4s, v0.4s, #7
 25c:	4eb36c00 	smin	v0.4s, v0.4s, v19.4s
 260:	4ea06625 	smax	v5.4s, v17.4s, v0.4s
 264:	0ea11c20 	mov	v0.8b, v1.8b
 268:	6e6128a0 	sqxtun2	v0.8h, v5.4s
 26c:	0e212800 	xtn	v0.8b, v0.8h
 270:	2e002001 	ext	v1.8b, v0.8b, v0.8b, #4
 274:	0e013800 	zip1	v0.8b, v0.8b, v1.8b
 278:	fd000040 	str	d0, [x2]
 27c:	34000080 	cbz	w0, 28c <candidate_block+0x28c>
 280:	4ea71ce0 	mov	v0.16b, v7.16b
 284:	4ea61cc7 	mov	v7.16b, v6.16b
 288:	4ea01c06 	mov	v6.16b, v0.16b
 28c:	90000001 	adrp	x1, 0 <candidate_block>
 290:	3dc00020 	ldr	q0, [x1]
 294:	90000001 	adrp	x1, 0 <candidate_block>
 298:	3dc00031 	ldr	q17, [x1]
 29c:	90000001 	adrp	x1, 0 <candidate_block>
 2a0:	4ea09e00 	mul	v0.4s, v16.4s, v0.4s
 2a4:	3dc00025 	ldr	q5, [x1]
 2a8:	90000001 	adrp	x1, 0 <candidate_block>
 2ac:	4eb194c0 	mla	v0.4s, v6.4s, v17.4s
 2b0:	3dc00021 	ldr	q1, [x1]
 2b4:	90000001 	adrp	x1, 0 <candidate_block>
 2b8:	4f03c7f1 	movi	v17.4s, #0x7f, msl #8
 2bc:	4ea594e0 	mla	v0.4s, v7.4s, v5.4s
 2c0:	3dc00030 	ldr	q16, [x1]
 2c4:	90000001 	adrp	x1, 0 <candidate_block>
 2c8:	4f020405 	movi	v5.4s, #0x40
 2cc:	4ea18400 	add	v0.4s, v0.4s, v1.4s
 2d0:	3dc00026 	ldr	q6, [x1]
 2d4:	4f0707e7 	movi	v7.4s, #0xff
 2d8:	4f370400 	sshr	v0.4s, v0.4s, #9
 2dc:	4f000401 	movi	v1.4s, #0x0
 2e0:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 2e4:	4eb16c00 	smin	v0.4s, v0.4s, v17.4s
 2e8:	4eb09406 	mla	v6.4s, v0.4s, v16.4s
 2ec:	4ea51ca0 	mov	v0.16b, v5.16b
 2f0:	4f3214c0 	ssra	v0.4s, v6.4s, #14
 2f4:	4f390400 	sshr	v0.4s, v0.4s, #7
 2f8:	4ea76c00 	smin	v0.4s, v0.4s, v7.4s
 2fc:	4ea06421 	smax	v1.4s, v1.4s, v0.4s
 300:	34000080 	cbz	w0, 310 <candidate_block+0x310>
 304:	4ea21c40 	mov	v0.16b, v2.16b
 308:	4ea31c62 	mov	v2.16b, v3.16b
 30c:	4ea01c03 	mov	v3.16b, v0.16b
 310:	4f03c7e7 	movi	v7.4s, #0x7f, msl #8
 314:	90000000 	adrp	x0, 0 <candidate_block>
 318:	2e612821 	sqxtun	v1.4h, v1.4s
 31c:	3dc00000 	ldr	q0, [x0]
 320:	90000000 	adrp	x0, 0 <candidate_block>
 324:	3dc00006 	ldr	q6, [x0]
 328:	90000000 	adrp	x0, 0 <candidate_block>
 32c:	4ea09c80 	mul	v0.4s, v4.4s, v0.4s
 330:	3dc00004 	ldr	q4, [x0]
 334:	90000000 	adrp	x0, 0 <candidate_block>
 338:	4ea69460 	mla	v0.4s, v3.4s, v6.4s
 33c:	3dc00005 	ldr	q5, [x0]
 340:	90000000 	adrp	x0, 0 <candidate_block>
 344:	4f000403 	movi	v3.4s, #0x0
 348:	4ea49440 	mla	v0.4s, v2.4s, v4.4s
 34c:	3dc00006 	ldr	q6, [x0]
 350:	90000000 	adrp	x0, 0 <candidate_block>
 354:	4f020402 	movi	v2.4s, #0x40
 358:	4ea58400 	add	v0.4s, v0.4s, v5.4s
 35c:	3dc00004 	ldr	q4, [x0]
 360:	4f0707e5 	movi	v5.4s, #0xff
 364:	4f370400 	sshr	v0.4s, v0.4s, #9
 368:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 36c:	4ea76c00 	smin	v0.4s, v0.4s, v7.4s
 370:	4ea69404 	mla	v4.4s, v0.4s, v6.4s
 374:	4ea21c40 	mov	v0.16b, v2.16b
 378:	4f321480 	ssra	v0.4s, v4.4s, #14
 37c:	4f390400 	sshr	v0.4s, v0.4s, #7
 380:	4ea56c00 	smin	v0.4s, v0.4s, v5.4s
 384:	4ea06462 	smax	v2.4s, v3.4s, v0.4s
 388:	0ea11c20 	mov	v0.8b, v1.8b
 38c:	6e612840 	sqxtun2	v0.8h, v2.4s
 390:	0e212800 	xtn	v0.8b, v0.8h
 394:	2e002001 	ext	v1.8b, v0.8b, v0.8b, #4
 398:	0e013800 	zip1	v0.8b, v0.8b, v1.8b
 39c:	fc236840 	str	d0, [x2, x3]
 3a0:	d65f03c0 	ret
 3a4:	fc5ff0d4 	ldur	d20, [x6, #-1]
 3a8:	4ea28421 	add	v1.4s, v1.4s, v2.4s
 3ac:	fc4020e3 	ldur	d3, [x7, #2]
 3b0:	4ea48631 	add	v17.4s, v17.4s, v4.4s
 3b4:	0e141a94 	uzp1	v20.8b, v20.8b, v20.8b
 3b8:	0e031863 	uzp1	v3.8b, v3.8b, v3.8b
 3bc:	4eb58400 	add	v0.4s, v0.4s, v21.4s
 3c0:	4eb08670 	add	v16.4s, v19.4s, v16.4s
 3c4:	2f08a694 	uxtl	v20.8h, v20.8b
 3c8:	2f08a462 	uxtl	v2.8h, v3.8b
 3cc:	4ea684b3 	add	v19.4s, v5.4s, v6.4s
 3d0:	4eb51eb7 	mov	v23.16b, v21.16b
 3d4:	2e7410e3 	uaddw	v3.4s, v7.4s, v20.4h
 3d8:	2e621242 	uaddw	v2.4s, v18.4s, v2.4h
 3dc:	4ea78487 	add	v7.4s, v4.4s, v7.4s
 3e0:	4eb58652 	add	v18.4s, v18.4s, v21.4s
 3e4:	4eb38610 	add	v16.4s, v16.4s, v19.4s
 3e8:	4eb18463 	add	v3.4s, v3.4s, v17.4s
 3ec:	4eb38421 	add	v1.4s, v1.4s, v19.4s
 3f0:	4ea08442 	add	v2.4s, v2.4s, v0.4s
 3f4:	4f3f04f6 	sshr	v22.4s, v7.4s, #1
 3f8:	4f3e0474 	sshr	v20.4s, v3.4s, #2
 3fc:	4f3f0647 	sshr	v7.4s, v18.4s, #1
 400:	4ea41c83 	mov	v3.16b, v4.16b
 404:	4ea51cb2 	mov	v18.16b, v5.16b
 408:	4f3e0604 	sshr	v4.4s, v16.4s, #2
 40c:	4f3e0442 	sshr	v2.4s, v2.4s, #2
 410:	4ea61cd0 	mov	v16.16b, v6.16b
 414:	4f3e0435 	sshr	v21.4s, v1.4s, #2
 418:	4f3f0626 	sshr	v6.4s, v17.4s, #1
 41c:	4f3f0405 	sshr	v5.4s, v0.4s, #1
 420:	17ffff49 	b	144 <candidate_block+0x144>
