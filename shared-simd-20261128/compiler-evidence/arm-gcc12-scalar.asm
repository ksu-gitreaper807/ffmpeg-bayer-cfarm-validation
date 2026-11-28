
/job/outputs/bayer-gray/middle-ground/arm-gcc12-scalar.o:     file format elf64-littleaarch64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	8b010005 	add	x5, x0, x1
   4:	cb010006 	sub	x6, x0, x1
   8:	8b0100a7 	add	x7, x5, x1
   c:	fc5ff000 	ldur	d0, [x0, #-1]
  10:	fc401006 	ldur	d6, [x0, #1]
  14:	d10303ff 	sub	sp, sp, #0xc0
  18:	fc5ff0a1 	ldur	d1, [x5, #-1]
  1c:	fd4000c2 	ldr	d2, [x6]
  20:	0e001804 	uzp1	v4.8b, v0.8b, v0.8b
  24:	fc6168a3 	ldr	d3, [x5, x1]
  28:	0e0618c6 	uzp1	v6.8b, v6.8b, v6.8b
  2c:	fc4010f0 	ldur	d16, [x7, #1]
  30:	0e011831 	uzp1	v17.8b, v1.8b, v1.8b
  34:	fc616801 	ldr	d1, [x0, x1]
  38:	0e021847 	uzp1	v7.8b, v2.8b, v2.8b
  3c:	fc4010a2 	ldur	d2, [x5, #1]
  40:	0e031872 	uzp1	v18.8b, v3.8b, v3.8b
  44:	fd400000 	ldr	d0, [x0]
  48:	0e101a13 	uzp1	v19.8b, v16.8b, v16.8b
  4c:	fc4010c3 	ldur	d3, [x6, #1]
  50:	0e011825 	uzp1	v5.8b, v1.8b, v1.8b
  54:	fc4020a1 	ldur	d1, [x5, #2]
  58:	0e021850 	uzp1	v16.8b, v2.8b, v2.8b
  5c:	fc402002 	ldur	d2, [x0, #2]
  60:	0e001800 	uzp1	v0.8b, v0.8b, v0.8b
  64:	0e031863 	uzp1	v3.8b, v3.8b, v3.8b
  68:	0e011821 	uzp1	v1.8b, v1.8b, v1.8b
  6c:	0e021842 	uzp1	v2.8b, v2.8b, v2.8b
  70:	2f08a652 	uxtl	v18.8h, v18.8b
  74:	2f08a4c6 	uxtl	v6.8h, v6.8b
  78:	2f08a484 	uxtl	v4.8h, v4.8b
  7c:	2f08a400 	uxtl	v0.8h, v0.8b
  80:	2f08a631 	uxtl	v17.8h, v17.8b
  84:	2f08a4a5 	uxtl	v5.8h, v5.8b
  88:	2f08a421 	uxtl	v1.8h, v1.8b
  8c:	2f08a463 	uxtl	v3.8h, v3.8b
  90:	2f08a4e7 	uxtl	v7.8h, v7.8b
  94:	2f08a673 	uxtl	v19.8h, v19.8b
  98:	2f08a610 	uxtl	v16.8h, v16.8b
  9c:	2f08a442 	uxtl	v2.8h, v2.8b
  a0:	2f10a652 	uxtl	v18.4s, v18.4h
  a4:	2f10a4c6 	uxtl	v6.4s, v6.4h
  a8:	2f10a484 	uxtl	v4.4s, v4.4h
  ac:	2f10a400 	uxtl	v0.4s, v0.4h
  b0:	2f10a631 	uxtl	v17.4s, v17.4h
  b4:	2f10a4a5 	uxtl	v5.4s, v5.4h
  b8:	2f10a421 	uxtl	v1.4s, v1.4h
  bc:	2f10a463 	uxtl	v3.4s, v3.4h
  c0:	2f10a4e7 	uxtl	v7.4s, v7.4h
  c4:	2f10a673 	uxtl	v19.4s, v19.4h
  c8:	2f10a610 	uxtl	v16.4s, v16.4h
  cc:	2f10a455 	uxtl	v21.4s, v2.4h
  d0:	7100049f 	cmp	w4, #0x1
  d4:	5400198d 	b.le	404 <candidate_block+0x404>
  d8:	fc4020d4 	ldur	d20, [x6, #2]
  dc:	4ea484d6 	add	v22.4s, v6.4s, v4.4s
  e0:	fc5ff0e2 	ldur	d2, [x7, #-1]
  e4:	4eb08652 	add	v18.4s, v18.4s, v16.4s
  e8:	3d801ff0 	str	q16, [sp, #112]
  ec:	0e141a94 	uzp1	v20.8b, v20.8b, v20.8b
  f0:	0e021844 	uzp1	v4.8b, v2.8b, v2.8b
  f4:	4ea58422 	add	v2.4s, v1.4s, v5.4s
  f8:	4ea08463 	add	v3.4s, v3.4s, v0.4s
  fc:	2f08a694 	uxtl	v20.8h, v20.8b
 100:	2f08a484 	uxtl	v4.8h, v4.8b
 104:	4eb58610 	add	v16.4s, v16.4s, v21.4s
 108:	4ea08631 	add	v17.4s, v17.4s, v0.4s
 10c:	2e7410e1 	uaddw	v1.4s, v7.4s, v20.4h
 110:	2e641264 	uaddw	v4.4s, v19.4s, v4.4h
 114:	4ea68673 	add	v19.4s, v19.4s, v6.4s
 118:	4eb28631 	add	v17.4s, v17.4s, v18.4s
 11c:	4ea28421 	add	v1.4s, v1.4s, v2.4s
 120:	4f3f0442 	sshr	v2.4s, v2.4s, #1
 124:	4eb08472 	add	v18.4s, v3.4s, v16.4s
 128:	4eb68484 	add	v4.4s, v4.4s, v22.4s
 12c:	4f3e0630 	sshr	v16.4s, v17.4s, #2
 130:	4f3f06d6 	sshr	v22.4s, v22.4s, #1
 134:	ad010be5 	stp	q5, q2, [sp, #32]
 138:	4ea784a5 	add	v5.4s, v5.4s, v7.4s
 13c:	4f3e0484 	sshr	v4.4s, v4.4s, #2
 140:	3d801bf0 	str	q16, [sp, #96]
 144:	4f3e0421 	sshr	v1.4s, v1.4s, #2
 148:	4f3e0647 	sshr	v7.4s, v18.4s, #2
 14c:	4f3f04a5 	sshr	v5.4s, v5.4s, #1
 150:	3d802be4 	str	q4, [sp, #160]
 154:	4f3f0663 	sshr	v3.4s, v19.4s, #1
 158:	7100009f 	cmp	w4, #0x0
 15c:	1a9f17e0 	cset	w0, eq	// eq = none
 160:	71000c9f 	cmp	w4, #0x3
 164:	1a9f17e1 	cset	w1, eq	// eq = none
 168:	2a010000 	orr	w0, w0, w1
 16c:	34000080 	cbz	w0, 17c <candidate_block+0x17c>
 170:	4eb61ec2 	mov	v2.16b, v22.16b
 174:	4ea51cb6 	mov	v22.16b, v5.16b
 178:	4ea21c45 	mov	v5.16b, v2.16b
 17c:	4f03c7f2 	movi	v18.4s, #0x7f, msl #8
 180:	90000001 	adrp	x1, 0 <candidate_block>
 184:	3dc00022 	ldr	q2, [x1]
 188:	90000001 	adrp	x1, 0 <candidate_block>
 18c:	3dc00030 	ldr	q16, [x1]
 190:	90000001 	adrp	x1, 0 <candidate_block>
 194:	4ea29c00 	mul	v0.4s, v0.4s, v2.4s
 198:	3dc00022 	ldr	q2, [x1]
 19c:	90000001 	adrp	x1, 0 <candidate_block>
 1a0:	4eb094a0 	mla	v0.4s, v5.4s, v16.4s
 1a4:	3dc00024 	ldr	q4, [x1]
 1a8:	90000001 	adrp	x1, 0 <candidate_block>
 1ac:	4f0707f0 	movi	v16.4s, #0xff
 1b0:	4ea296c0 	mla	v0.4s, v22.4s, v2.4s
 1b4:	3dc00031 	ldr	q17, [x1]
 1b8:	90000001 	adrp	x1, 0 <candidate_block>
 1bc:	4f020402 	movi	v2.4s, #0x40
 1c0:	4ea48400 	add	v0.4s, v0.4s, v4.4s
 1c4:	3dc00025 	ldr	q5, [x1]
 1c8:	4f000404 	movi	v4.4s, #0x0
 1cc:	4f370400 	sshr	v0.4s, v0.4s, #9
 1d0:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 1d4:	4eb26c00 	smin	v0.4s, v0.4s, v18.4s
 1d8:	4eb19405 	mla	v5.4s, v0.4s, v17.4s
 1dc:	4ea21c40 	mov	v0.16b, v2.16b
 1e0:	4f3214a0 	ssra	v0.4s, v5.4s, #14
 1e4:	4f390400 	sshr	v0.4s, v0.4s, #7
 1e8:	4eb06c00 	smin	v0.4s, v0.4s, v16.4s
 1ec:	4ea06482 	smax	v2.4s, v4.4s, v0.4s
 1f0:	34000080 	cbz	w0, 200 <candidate_block+0x200>
 1f4:	4ea61cc0 	mov	v0.16b, v6.16b
 1f8:	4ea11c26 	mov	v6.16b, v1.16b
 1fc:	4ea01c01 	mov	v1.16b, v0.16b
 200:	90000001 	adrp	x1, 0 <candidate_block>
 204:	3d000042 	str	b2, [x2]
 208:	4f03c7f4 	movi	v20.4s, #0x7f, msl #8
 20c:	3dc00020 	ldr	q0, [x1]
 210:	90000001 	adrp	x1, 0 <candidate_block>
 214:	5e0c0452 	mov	s18, v2.s[1]
 218:	3dc00031 	ldr	q17, [x1]
 21c:	90000001 	adrp	x1, 0 <candidate_block>
 220:	4ea09c20 	mul	v0.4s, v1.4s, v0.4s
 224:	3dc00024 	ldr	q4, [x1]
 228:	90000001 	adrp	x1, 0 <candidate_block>
 22c:	5e1c0445 	mov	s5, v2.s[3]
 230:	3d000852 	str	b18, [x2, #2]
 234:	4eb194e0 	mla	v0.4s, v7.4s, v17.4s
 238:	3dc00021 	ldr	q1, [x1]
 23c:	90000001 	adrp	x1, 0 <candidate_block>
 240:	4f0707f2 	movi	v18.4s, #0xff
 244:	3d001845 	str	b5, [x2, #6]
 248:	4ea494c0 	mla	v0.4s, v6.4s, v4.4s
 24c:	3dc00033 	ldr	q19, [x1]
 250:	90000001 	adrp	x1, 0 <candidate_block>
 254:	4f020404 	movi	v4.4s, #0x40
 258:	4ea18400 	add	v0.4s, v0.4s, v1.4s
 25c:	3dc00026 	ldr	q6, [x1]
 260:	4f000405 	movi	v5.4s, #0x0
 264:	4f370400 	sshr	v0.4s, v0.4s, #9
 268:	5e140450 	mov	s16, v2.s[2]
 26c:	ad411ff1 	ldp	q17, q7, [sp, #32]
 270:	4ea08401 	add	v1.4s, v0.4s, v0.4s
 274:	3d001050 	str	b16, [x2, #4]
 278:	ad4303e2 	ldp	q2, q0, [sp, #96]
 27c:	4eb46c21 	smin	v1.4s, v1.4s, v20.4s
 280:	3dc02bf0 	ldr	q16, [sp, #160]
 284:	4eb39426 	mla	v6.4s, v1.4s, v19.4s
 288:	4ea41c81 	mov	v1.16b, v4.16b
 28c:	4f3214c1 	ssra	v1.4s, v6.4s, #14
 290:	4f390421 	sshr	v1.4s, v1.4s, #7
 294:	4eb26c21 	smin	v1.4s, v1.4s, v18.4s
 298:	4ea164a1 	smax	v1.4s, v5.4s, v1.4s
 29c:	5e0c0426 	mov	s6, v1.s[1]
 2a0:	3d000441 	str	b1, [x2, #1]
 2a4:	5e140425 	mov	s5, v1.s[2]
 2a8:	5e1c0424 	mov	s4, v1.s[3]
 2ac:	3d000c46 	str	b6, [x2, #3]
 2b0:	3d001445 	str	b5, [x2, #5]
 2b4:	3d001c44 	str	b4, [x2, #7]
 2b8:	34000080 	cbz	w0, 2c8 <candidate_block+0x2c8>
 2bc:	4eb01e01 	mov	v1.16b, v16.16b
 2c0:	4eb11e30 	mov	v16.16b, v17.16b
 2c4:	4ea11c31 	mov	v17.16b, v1.16b
 2c8:	4f03c7f2 	movi	v18.4s, #0x7f, msl #8
 2cc:	90000001 	adrp	x1, 0 <candidate_block>
 2d0:	4f0707e6 	movi	v6.4s, #0xff
 2d4:	3dc00021 	ldr	q1, [x1]
 2d8:	90000001 	adrp	x1, 0 <candidate_block>
 2dc:	3dc00025 	ldr	q5, [x1]
 2e0:	90000001 	adrp	x1, 0 <candidate_block>
 2e4:	4ea19c41 	mul	v1.4s, v2.4s, v1.4s
 2e8:	3dc00024 	ldr	q4, [x1]
 2ec:	90000001 	adrp	x1, 0 <candidate_block>
 2f0:	4ea59621 	mla	v1.4s, v17.4s, v5.4s
 2f4:	3dc00022 	ldr	q2, [x1]
 2f8:	90000001 	adrp	x1, 0 <candidate_block>
 2fc:	4ea49601 	mla	v1.4s, v16.4s, v4.4s
 300:	3dc00031 	ldr	q17, [x1]
 304:	90000001 	adrp	x1, 0 <candidate_block>
 308:	4f020404 	movi	v4.4s, #0x40
 30c:	4ea28421 	add	v1.4s, v1.4s, v2.4s
 310:	3dc00025 	ldr	q5, [x1]
 314:	4f000402 	movi	v2.4s, #0x0
 318:	4f370421 	sshr	v1.4s, v1.4s, #9
 31c:	4ea18421 	add	v1.4s, v1.4s, v1.4s
 320:	4eb26c21 	smin	v1.4s, v1.4s, v18.4s
 324:	4eb19425 	mla	v5.4s, v1.4s, v17.4s
 328:	4ea41c81 	mov	v1.16b, v4.16b
 32c:	4f3214a1 	ssra	v1.4s, v5.4s, #14
 330:	4f390421 	sshr	v1.4s, v1.4s, #7
 334:	4ea66c21 	smin	v1.4s, v1.4s, v6.4s
 338:	4ea16441 	smax	v1.4s, v2.4s, v1.4s
 33c:	34000080 	cbz	w0, 34c <candidate_block+0x34c>
 340:	4ea31c62 	mov	v2.16b, v3.16b
 344:	4ea71ce3 	mov	v3.16b, v7.16b
 348:	4ea21c47 	mov	v7.16b, v2.16b
 34c:	90000000 	adrp	x0, 0 <candidate_block>
 350:	90000001 	adrp	x1, 0 <candidate_block>
 354:	5e0c0426 	mov	s6, v1.s[1]
 358:	3c236841 	str	b1, [x2, x3]
 35c:	3dc00002 	ldr	q2, [x0]
 360:	90000000 	adrp	x0, 0 <candidate_block>
 364:	5e140425 	mov	s5, v1.s[2]
 368:	3dc00011 	ldr	q17, [x0]
 36c:	90000000 	adrp	x0, 0 <candidate_block>
 370:	4ea29c00 	mul	v0.4s, v0.4s, v2.4s
 374:	3dc00004 	ldr	q4, [x0]
 378:	8b030040 	add	x0, x2, x3
 37c:	3dc00022 	ldr	q2, [x1]
 380:	90000001 	adrp	x1, 0 <candidate_block>
 384:	4eb194e0 	mla	v0.4s, v7.4s, v17.4s
 388:	3d000806 	str	b6, [x0, #2]
 38c:	4f03c7e6 	movi	v6.4s, #0x7f, msl #8
 390:	3d001005 	str	b5, [x0, #4]
 394:	3dc00025 	ldr	q5, [x1]
 398:	90000001 	adrp	x1, 0 <candidate_block>
 39c:	4ea49460 	mla	v0.4s, v3.4s, v4.4s
 3a0:	5e1c0430 	mov	s16, v1.s[3]
 3a4:	3dc00023 	ldr	q3, [x1]
 3a8:	4ea28400 	add	v0.4s, v0.4s, v2.4s
 3ac:	4f020401 	movi	v1.4s, #0x40
 3b0:	3d001810 	str	b16, [x0, #6]
 3b4:	4f0707e4 	movi	v4.4s, #0xff
 3b8:	4f000402 	movi	v2.4s, #0x0
 3bc:	4f370400 	sshr	v0.4s, v0.4s, #9
 3c0:	4ea08400 	add	v0.4s, v0.4s, v0.4s
 3c4:	4ea66c00 	smin	v0.4s, v0.4s, v6.4s
 3c8:	4ea59403 	mla	v3.4s, v0.4s, v5.4s
 3cc:	4ea11c20 	mov	v0.16b, v1.16b
 3d0:	4f321460 	ssra	v0.4s, v3.4s, #14
 3d4:	4f390400 	sshr	v0.4s, v0.4s, #7
 3d8:	4ea46c00 	smin	v0.4s, v0.4s, v4.4s
 3dc:	4ea06440 	smax	v0.4s, v2.4s, v0.4s
 3e0:	5e0c0403 	mov	s3, v0.s[1]
 3e4:	3d000400 	str	b0, [x0, #1]
 3e8:	5e140402 	mov	s2, v0.s[2]
 3ec:	5e1c0401 	mov	s1, v0.s[3]
 3f0:	3d000c03 	str	b3, [x0, #3]
 3f4:	3d001402 	str	b2, [x0, #5]
 3f8:	3d001c01 	str	b1, [x0, #7]
 3fc:	910303ff 	add	sp, sp, #0xc0
 400:	d65f03c0 	ret
 404:	fc5ff0d6 	ldur	d22, [x6, #-1]
 408:	4ea18662 	add	v2.4s, v19.4s, v1.4s
 40c:	fc4020f4 	ldur	d20, [x7, #2]
 410:	4ea086b5 	add	v21.4s, v21.4s, v0.4s
 414:	3d801be5 	str	q5, [sp, #96]
 418:	0e161ad3 	uzp1	v19.8b, v22.8b, v22.8b
 41c:	0e141a94 	uzp1	v20.8b, v20.8b, v20.8b
 420:	3d800ff0 	str	q16, [sp, #48]
 424:	4ea584c5 	add	v5.4s, v6.4s, v5.4s
 428:	2f08a673 	uxtl	v19.8h, v19.8b
 42c:	2f08a694 	uxtl	v20.8h, v20.8b
 430:	4eb08631 	add	v17.4s, v17.4s, v16.4s
 434:	4ea78484 	add	v4.4s, v4.4s, v7.4s
 438:	2e731073 	uaddw	v19.4s, v3.4s, v19.4h
 43c:	2e741247 	uaddw	v7.4s, v18.4s, v20.4h
 440:	4ea58442 	add	v2.4s, v2.4s, v5.4s
 444:	4ea08652 	add	v18.4s, v18.4s, v0.4s
 448:	4ea38601 	add	v1.4s, v16.4s, v3.4s
 44c:	4ea58484 	add	v4.4s, v4.4s, v5.4s
 450:	4eb584e3 	add	v3.4s, v7.4s, v21.4s
 454:	4eb18665 	add	v5.4s, v19.4s, v17.4s
 458:	4f3f0652 	sshr	v18.4s, v18.4s, #1
 45c:	4f3e0442 	sshr	v2.4s, v2.4s, #2
 460:	4f3f0631 	sshr	v17.4s, v17.4s, #1
 464:	4ea01c16 	mov	v22.16b, v0.16b
 468:	4ea61cc7 	mov	v7.16b, v6.16b
 46c:	3d802bf2 	str	q18, [sp, #160]
 470:	4f3f0421 	sshr	v1.4s, v1.4s, #1
 474:	3d800bf1 	str	q17, [sp, #32]
 478:	4f3e0463 	sshr	v3.4s, v3.4s, #2
 47c:	3d801fe2 	str	q2, [sp, #112]
 480:	4f3e04a5 	sshr	v5.4s, v5.4s, #2
 484:	4f3f06a6 	sshr	v6.4s, v21.4s, #1
 488:	4f3e0480 	sshr	v0.4s, v4.4s, #2
 48c:	17ffff33 	b	158 <candidate_block+0x158>
