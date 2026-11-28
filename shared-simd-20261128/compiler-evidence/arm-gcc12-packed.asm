
/job/outputs/bayer-gray/middle-ground/arm-gcc12-packed.o:     file format elf64-littleaarch64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	8b010005 	add	x5, x0, x1
   4:	cb010006 	sub	x6, x0, x1
   8:	8b0100a7 	add	x7, x5, x1
   c:	fc5ff000 	ldur	d0, [x0, #-1]
  10:	fc616806 	ldr	d6, [x0, x1]
  14:	d10303ff 	sub	sp, sp, #0xc0
  18:	fc5ff0a2 	ldur	d2, [x5, #-1]
  1c:	fc6168a3 	ldr	d3, [x5, x1]
  20:	0e001805 	uzp1	v5.8b, v0.8b, v0.8b
  24:	fd4000c1 	ldr	d1, [x6]
  28:	0e0618c6 	uzp1	v6.8b, v6.8b, v6.8b
  2c:	fc4010f0 	ldur	d16, [x7, #1]
  30:	0e021851 	uzp1	v17.8b, v2.8b, v2.8b
  34:	fc4010a2 	ldur	d2, [x5, #1]
  38:	0e031872 	uzp1	v18.8b, v3.8b, v3.8b
  3c:	fd400000 	ldr	d0, [x0]
  40:	0e011827 	uzp1	v7.8b, v1.8b, v1.8b
  44:	fc401004 	ldur	d4, [x0, #1]
  48:	0e101a13 	uzp1	v19.8b, v16.8b, v16.8b
  4c:	fc4010c3 	ldur	d3, [x6, #1]
  50:	0e021850 	uzp1	v16.8b, v2.8b, v2.8b
  54:	fc4020a1 	ldur	d1, [x5, #2]
  58:	0e001800 	uzp1	v0.8b, v0.8b, v0.8b
  5c:	fc402002 	ldur	d2, [x0, #2]
  60:	0e041884 	uzp1	v4.8b, v4.8b, v4.8b
  64:	0e031863 	uzp1	v3.8b, v3.8b, v3.8b
  68:	0e011821 	uzp1	v1.8b, v1.8b, v1.8b
  6c:	0e021842 	uzp1	v2.8b, v2.8b, v2.8b
  70:	2f08a652 	uxtl	v18.8h, v18.8b
  74:	2f08a4c6 	uxtl	v6.8h, v6.8b
  78:	2f08a484 	uxtl	v4.8h, v4.8b
  7c:	2f08a4a5 	uxtl	v5.8h, v5.8b
  80:	2f08a400 	uxtl	v0.8h, v0.8b
  84:	2f08a631 	uxtl	v17.8h, v17.8b
  88:	2f08a463 	uxtl	v3.8h, v3.8b
  8c:	2f08a4e7 	uxtl	v7.8h, v7.8b
  90:	2f08a421 	uxtl	v1.8h, v1.8b
  94:	2f08a673 	uxtl	v19.8h, v19.8b
  98:	2f08a610 	uxtl	v16.8h, v16.8b
  9c:	2f08a442 	uxtl	v2.8h, v2.8b
  a0:	2f10a652 	uxtl	v18.4s, v18.4h
  a4:	2f10a4c6 	uxtl	v6.4s, v6.4h
  a8:	2f10a484 	uxtl	v4.4s, v4.4h
  ac:	2f10a4a5 	uxtl	v5.4s, v5.4h
  b0:	2f10a400 	uxtl	v0.4s, v0.4h
  b4:	2f10a631 	uxtl	v17.4s, v17.4h
  b8:	2f10a463 	uxtl	v3.4s, v3.4h
  bc:	2f10a4e7 	uxtl	v7.4s, v7.4h
  c0:	2f10a421 	uxtl	v1.4s, v1.4h
  c4:	2f10a673 	uxtl	v19.4s, v19.4h
  c8:	2f10a610 	uxtl	v16.4s, v16.4h
  cc:	2f10a455 	uxtl	v21.4s, v2.4h
  d0:	7100049f 	cmp	w4, #0x1
  d4:	5400178d 	b.le	3c4 <candidate_block+0x3c4>
  d8:	4eb08652 	add	v18.4s, v18.4s, v16.4s
  dc:	fc4020d4 	ldur	d20, [x6, #2]
  e0:	4ea08631 	add	v17.4s, v17.4s, v0.4s
  e4:	fc5ff0e2 	ldur	d2, [x7, #-1]
  e8:	4ea58496 	add	v22.4s, v4.4s, v5.4s
  ec:	0e141a94 	uzp1	v20.8b, v20.8b, v20.8b
  f0:	0e021845 	uzp1	v5.8b, v2.8b, v2.8b
  f4:	4eb28631 	add	v17.4s, v17.4s, v18.4s
  f8:	4ea68422 	add	v2.4s, v1.4s, v6.4s
  fc:	2f08a694 	uxtl	v20.8h, v20.8b
 100:	2f08a4a5 	uxtl	v5.8h, v5.8b
 104:	4f3e0631 	sshr	v17.4s, v17.4s, #2
 108:	4ea08463 	add	v3.4s, v3.4s, v0.4s
 10c:	2e7410e1 	uaddw	v1.4s, v7.4s, v20.4h
 110:	2e651265 	uaddw	v5.4s, v19.4s, v5.4h
 114:	4ea48673 	add	v19.4s, v19.4s, v4.4s
 118:	ad0343f1 	stp	q17, q16, [sp, #96]
 11c:	4ea28421 	add	v1.4s, v1.4s, v2.4s
 120:	4eb58610 	add	v16.4s, v16.4s, v21.4s
 124:	4f3f0442 	sshr	v2.4s, v2.4s, #1
 128:	4eb684a5 	add	v5.4s, v5.4s, v22.4s
 12c:	4f3e0421 	sshr	v1.4s, v1.4s, #2
 130:	4eb08472 	add	v18.4s, v3.4s, v16.4s
 134:	4f3f06d6 	sshr	v22.4s, v22.4s, #1
 138:	ad010be6 	stp	q6, q2, [sp, #32]
 13c:	4ea784c6 	add	v6.4s, v6.4s, v7.4s
 140:	4f3e04a5 	sshr	v5.4s, v5.4s, #2
 144:	4f3e0647 	sshr	v7.4s, v18.4s, #2
 148:	4f3f0663 	sshr	v3.4s, v19.4s, #1
 14c:	4f3f04c6 	sshr	v6.4s, v6.4s, #1
 150:	3d802be5 	str	q5, [sp, #160]
 154:	7100009f 	cmp	w4, #0x0
 158:	1a9f17e0 	cset	w0, eq	// eq = none
 15c:	71000c9f 	cmp	w4, #0x3
 160:	1a9f17e1 	cset	w1, eq	// eq = none
 164:	2a010000 	orr	w0, w0, w1
 168:	34000080 	cbz	w0, 178 <candidate_block+0x178>
 16c:	4eb61ec2 	mov	v2.16b, v22.16b
 170:	4ea61cd6 	mov	v22.16b, v6.16b
 174:	4ea21c46 	mov	v6.16b, v2.16b
 178:	4f03c7f2 	movi	v18.4s, #0x7f, msl #8
 17c:	90000001 	adrp	x1, 0 <candidate_block>
 180:	3dc00022 	ldr	q2, [x1]
 184:	90000001 	adrp	x1, 0 <candidate_block>
 188:	3dc00030 	ldr	q16, [x1]
 18c:	90000001 	adrp	x1, 0 <candidate_block>
 190:	4ea29c00 	mul	v0.4s, v0.4s, v2.4s
 194:	3dc00025 	ldr	q5, [x1]
 198:	90000001 	adrp	x1, 0 <candidate_block>
 19c:	4eb094c0 	mla	v0.4s, v6.4s, v16.4s
 1a0:	3dc00022 	ldr	q2, [x1]
 1a4:	90000001 	adrp	x1, 0 <candidate_block>
 1a8:	4f0707f0 	movi	v16.4s, #0xff
 1ac:	4ea596c0 	mla	v0.4s, v22.4s, v5.4s
 1b0:	3dc00031 	ldr	q17, [x1]
 1b4:	90000001 	adrp	x1, 0 <candidate_block>
 1b8:	4f020405 	movi	v5.4s, #0x40
 1bc:	4ea28400 	add	v0.4s, v0.4s, v2.4s
 1c0:	3dc00026 	ldr	q6, [x1]
 1c4:	4f000402 	movi	v2.4s, #0x0
 1c8:	4f370400 	sshr	v0.4s, v0.4s, #9
 1cc:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 1d0:	4eb26c00 	smin	v0.4s, v0.4s, v18.4s
 1d4:	4eb19406 	mla	v6.4s, v0.4s, v17.4s
 1d8:	4ea51ca0 	mov	v0.16b, v5.16b
 1dc:	4f3214c0 	ssra	v0.4s, v6.4s, #14
 1e0:	4f390400 	sshr	v0.4s, v0.4s, #7
 1e4:	4eb06c00 	smin	v0.4s, v0.4s, v16.4s
 1e8:	4ea06442 	smax	v2.4s, v2.4s, v0.4s
 1ec:	34000080 	cbz	w0, 1fc <candidate_block+0x1fc>
 1f0:	4ea41c80 	mov	v0.16b, v4.16b
 1f4:	4ea11c24 	mov	v4.16b, v1.16b
 1f8:	4ea01c01 	mov	v1.16b, v0.16b
 1fc:	4f03c7f1 	movi	v17.4s, #0x7f, msl #8
 200:	90000001 	adrp	x1, 0 <candidate_block>
 204:	4f0707f3 	movi	v19.4s, #0xff
 208:	3dc00020 	ldr	q0, [x1]
 20c:	90000001 	adrp	x1, 0 <candidate_block>
 210:	3dc00026 	ldr	q6, [x1]
 214:	90000001 	adrp	x1, 0 <candidate_block>
 218:	4ea09c20 	mul	v0.4s, v1.4s, v0.4s
 21c:	3dc00025 	ldr	q5, [x1]
 220:	90000001 	adrp	x1, 0 <candidate_block>
 224:	4ea694e0 	mla	v0.4s, v7.4s, v6.4s
 228:	3dc00021 	ldr	q1, [x1]
 22c:	90000001 	adrp	x1, 0 <candidate_block>
 230:	4f000407 	movi	v7.4s, #0x0
 234:	4ea59480 	mla	v0.4s, v4.4s, v5.4s
 238:	3dc00034 	ldr	q20, [x1]
 23c:	90000001 	adrp	x1, 0 <candidate_block>
 240:	4f020405 	movi	v5.4s, #0x40
 244:	4ea18400 	add	v0.4s, v0.4s, v1.4s
 248:	3dc00030 	ldr	q16, [x1]
 24c:	2e612844 	sqxtun	v4.4h, v2.4s
 250:	4f370400 	sshr	v0.4s, v0.4s, #9
 254:	ad411bf2 	ldp	q18, q6, [sp, #32]
 258:	4ea08401 	add	v1.4s, v0.4s, v0.4s
 25c:	ad4303e2 	ldp	q2, q0, [sp, #96]
 260:	4eb16c21 	smin	v1.4s, v1.4s, v17.4s
 264:	3dc02bf1 	ldr	q17, [sp, #160]
 268:	4eb49430 	mla	v16.4s, v1.4s, v20.4s
 26c:	4ea51ca1 	mov	v1.16b, v5.16b
 270:	4f321601 	ssra	v1.4s, v16.4s, #14
 274:	4f390421 	sshr	v1.4s, v1.4s, #7
 278:	4eb36c21 	smin	v1.4s, v1.4s, v19.4s
 27c:	4ea164e5 	smax	v5.4s, v7.4s, v1.4s
 280:	0ea41c81 	mov	v1.8b, v4.8b
 284:	6e6128a1 	sqxtun2	v1.8h, v5.4s
 288:	0e212821 	xtn	v1.8b, v1.8h
 28c:	2e012024 	ext	v4.8b, v1.8b, v1.8b, #4
 290:	0e043821 	zip1	v1.8b, v1.8b, v4.8b
 294:	fd000041 	str	d1, [x2]
 298:	34000080 	cbz	w0, 2a8 <candidate_block+0x2a8>
 29c:	4eb11e21 	mov	v1.16b, v17.16b
 2a0:	4eb21e51 	mov	v17.16b, v18.16b
 2a4:	4ea11c32 	mov	v18.16b, v1.16b
 2a8:	4f0707e7 	movi	v7.4s, #0xff
 2ac:	90000001 	adrp	x1, 0 <candidate_block>
 2b0:	3dc00021 	ldr	q1, [x1]
 2b4:	90000001 	adrp	x1, 0 <candidate_block>
 2b8:	3dc00025 	ldr	q5, [x1]
 2bc:	90000001 	adrp	x1, 0 <candidate_block>
 2c0:	4ea19c42 	mul	v2.4s, v2.4s, v1.4s
 2c4:	3dc00024 	ldr	q4, [x1]
 2c8:	90000001 	adrp	x1, 0 <candidate_block>
 2cc:	4ea59642 	mla	v2.4s, v18.4s, v5.4s
 2d0:	3dc00021 	ldr	q1, [x1]
 2d4:	90000001 	adrp	x1, 0 <candidate_block>
 2d8:	4f03c7f2 	movi	v18.4s, #0x7f, msl #8
 2dc:	4ea49622 	mla	v2.4s, v17.4s, v4.4s
 2e0:	3dc00030 	ldr	q16, [x1]
 2e4:	90000001 	adrp	x1, 0 <candidate_block>
 2e8:	4f020404 	movi	v4.4s, #0x40
 2ec:	4ea18442 	add	v2.4s, v2.4s, v1.4s
 2f0:	3dc00025 	ldr	q5, [x1]
 2f4:	4f000401 	movi	v1.4s, #0x0
 2f8:	4f370442 	sshr	v2.4s, v2.4s, #9
 2fc:	4ea28442 	add	v2.4s, v2.4s, v2.4s
 300:	4eb26c42 	smin	v2.4s, v2.4s, v18.4s
 304:	4eb09445 	mla	v5.4s, v2.4s, v16.4s
 308:	4ea41c82 	mov	v2.16b, v4.16b
 30c:	4f3214a2 	ssra	v2.4s, v5.4s, #14
 310:	4f390442 	sshr	v2.4s, v2.4s, #7
 314:	4ea76c42 	smin	v2.4s, v2.4s, v7.4s
 318:	4ea26421 	smax	v1.4s, v1.4s, v2.4s
 31c:	34000080 	cbz	w0, 32c <candidate_block+0x32c>
 320:	4ea31c62 	mov	v2.16b, v3.16b
 324:	4ea61cc3 	mov	v3.16b, v6.16b
 328:	4ea21c46 	mov	v6.16b, v2.16b
 32c:	4f03c7e7 	movi	v7.4s, #0x7f, msl #8
 330:	90000000 	adrp	x0, 0 <candidate_block>
 334:	2e612821 	sqxtun	v1.4h, v1.4s
 338:	3dc00002 	ldr	q2, [x0]
 33c:	90000000 	adrp	x0, 0 <candidate_block>
 340:	3dc00004 	ldr	q4, [x0]
 344:	90000000 	adrp	x0, 0 <candidate_block>
 348:	4ea29c00 	mul	v0.4s, v0.4s, v2.4s
 34c:	3dc00002 	ldr	q2, [x0]
 350:	90000000 	adrp	x0, 0 <candidate_block>
 354:	4ea494c0 	mla	v0.4s, v6.4s, v4.4s
 358:	3dc00005 	ldr	q5, [x0]
 35c:	90000000 	adrp	x0, 0 <candidate_block>
 360:	4ea29460 	mla	v0.4s, v3.4s, v2.4s
 364:	3dc00006 	ldr	q6, [x0]
 368:	90000000 	adrp	x0, 0 <candidate_block>
 36c:	4f020402 	movi	v2.4s, #0x40
 370:	4ea58400 	add	v0.4s, v0.4s, v5.4s
 374:	3dc00004 	ldr	q4, [x0]
 378:	4f0707e5 	movi	v5.4s, #0xff
 37c:	4f370400 	sshr	v0.4s, v0.4s, #9
 380:	4f000403 	movi	v3.4s, #0x0
 384:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 388:	4ea76c00 	smin	v0.4s, v0.4s, v7.4s
 38c:	4ea69404 	mla	v4.4s, v0.4s, v6.4s
 390:	4ea21c40 	mov	v0.16b, v2.16b
 394:	4f321480 	ssra	v0.4s, v4.4s, #14
 398:	4f390400 	sshr	v0.4s, v0.4s, #7
 39c:	4ea56c00 	smin	v0.4s, v0.4s, v5.4s
 3a0:	4ea06462 	smax	v2.4s, v3.4s, v0.4s
 3a4:	0ea11c20 	mov	v0.8b, v1.8b
 3a8:	6e612840 	sqxtun2	v0.8h, v2.4s
 3ac:	0e212800 	xtn	v0.8b, v0.8h
 3b0:	2e002001 	ext	v1.8b, v0.8b, v0.8b, #4
 3b4:	0e013800 	zip1	v0.8b, v0.8b, v1.8b
 3b8:	fc236840 	str	d0, [x2, x3]
 3bc:	910303ff 	add	sp, sp, #0xc0
 3c0:	d65f03c0 	ret
 3c4:	fc5ff0d6 	ldur	d22, [x6, #-1]
 3c8:	4ea18662 	add	v2.4s, v19.4s, v1.4s
 3cc:	fc4020f4 	ldur	d20, [x7, #2]
 3d0:	4eb08631 	add	v17.4s, v17.4s, v16.4s
 3d4:	3d801be6 	str	q6, [sp, #96]
 3d8:	0e161ad6 	uzp1	v22.8b, v22.8b, v22.8b
 3dc:	0e141a94 	uzp1	v20.8b, v20.8b, v20.8b
 3e0:	3d800ff0 	str	q16, [sp, #48]
 3e4:	4ea68486 	add	v6.4s, v4.4s, v6.4s
 3e8:	2f08a6d6 	uxtl	v22.8h, v22.8b
 3ec:	2f08a694 	uxtl	v20.8h, v20.8b
 3f0:	4ea086b5 	add	v21.4s, v21.4s, v0.4s
 3f4:	4ea784a5 	add	v5.4s, v5.4s, v7.4s
 3f8:	2e761076 	uaddw	v22.4s, v3.4s, v22.4h
 3fc:	2e741254 	uaddw	v20.4s, v18.4s, v20.4h
 400:	4ea68442 	add	v2.4s, v2.4s, v6.4s
 404:	4ea08652 	add	v18.4s, v18.4s, v0.4s
 408:	4ea38601 	add	v1.4s, v16.4s, v3.4s
 40c:	4ea684a5 	add	v5.4s, v5.4s, v6.4s
 410:	4f3e0442 	sshr	v2.4s, v2.4s, #2
 414:	4eb186c6 	add	v6.4s, v22.4s, v17.4s
 418:	4f3f0652 	sshr	v18.4s, v18.4s, #1
 41c:	4f3f0631 	sshr	v17.4s, v17.4s, #1
 420:	4eb58690 	add	v16.4s, v20.4s, v21.4s
 424:	3d801fe2 	str	q2, [sp, #112]
 428:	4ea41c87 	mov	v7.16b, v4.16b
 42c:	3d802bf2 	str	q18, [sp, #160]
 430:	4ea01c16 	mov	v22.16b, v0.16b
 434:	3d800bf1 	str	q17, [sp, #32]
 438:	4f3f0421 	sshr	v1.4s, v1.4s, #1
 43c:	4f3e04c6 	sshr	v6.4s, v6.4s, #2
 440:	4f3e0603 	sshr	v3.4s, v16.4s, #2
 444:	4f3f06a4 	sshr	v4.4s, v21.4s, #1
 448:	4f3e04a0 	sshr	v0.4s, v5.4s, #2
 44c:	17ffff42 	b	154 <candidate_block+0x154>
