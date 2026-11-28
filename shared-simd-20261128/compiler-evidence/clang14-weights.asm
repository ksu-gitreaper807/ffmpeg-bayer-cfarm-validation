
/job/outputs/bayer-gray/middle-ground/clang14-weights.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	48 83 ec 18          	sub    $0x18,%rsp
   4:	48 89 f0             	mov    %rsi,%rax
   7:	48 f7 d8             	neg    %rax
   a:	45 85 c0             	test   %r8d,%r8d
   d:	41 0f 94 c2          	sete   %r10b
  11:	41 83 f8 03          	cmp    $0x3,%r8d
  15:	41 0f 94 c1          	sete   %r9b
  19:	45 08 d1             	or     %r10b,%r9b
  1c:	41 83 f8 01          	cmp    $0x1,%r8d
  20:	0f 8f fb 00 00 00    	jg     121 <candidate_block+0x121>
  26:	c4 e2 79 79 3d 00 00 	vpbroadcastw 0x0(%rip),%xmm7        # 2f <candidate_block+0x2f>
  2d:	00 00 
  2f:	c5 c1 db 44 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm7,%xmm0
  35:	c5 c1 db 74 07 01    	vpand  0x1(%rdi,%rax,1),%xmm7,%xmm6
  3b:	c5 c1 db 54 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm7,%xmm2
  41:	c5 c1 db 4c 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm7,%xmm1
  47:	c5 f1 fd d2          	vpaddw %xmm2,%xmm1,%xmm2
  4b:	c5 f9 fd c6          	vpaddw %xmm6,%xmm0,%xmm0
  4f:	c5 e9 fd c0          	vpaddw %xmm0,%xmm2,%xmm0
  53:	c5 b9 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm8
  58:	c5 c1 db 04 07       	vpand  (%rdi,%rax,1),%xmm7,%xmm0
  5d:	c5 c1 db 5f ff       	vpand  -0x1(%rdi),%xmm7,%xmm3
  62:	c5 c1 db 67 01       	vpand  0x1(%rdi),%xmm7,%xmm4
  67:	c5 e1 fd c0          	vpaddw %xmm0,%xmm3,%xmm0
  6b:	c4 62 7d 33 dc       	vpmovzxwd %xmm4,%ymm11
  70:	c5 c1 db 1c 37       	vpand  (%rdi,%rsi,1),%xmm7,%xmm3
  75:	c4 62 7d 33 f3       	vpmovzxwd %xmm3,%ymm14
  7a:	c5 d9 fd db          	vpaddw %xmm3,%xmm4,%xmm3
  7e:	c5 f9 fd c3          	vpaddw %xmm3,%xmm0,%xmm0
  82:	c5 91 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm13
  87:	c5 c1 db 07          	vpand  (%rdi),%xmm7,%xmm0
  8b:	c4 62 7d 33 c8       	vpmovzxwd %xmm0,%ymm9
  90:	c5 f1 fd de          	vpaddw %xmm6,%xmm1,%xmm3
  94:	c5 99 71 d3 01       	vpsrlw $0x1,%xmm3,%xmm12
  99:	c5 c1 db 5f 02       	vpand  0x2(%rdi),%xmm7,%xmm3
  9e:	c5 e1 fd c0          	vpaddw %xmm0,%xmm3,%xmm0
  a2:	c4 e2 7d 33 d8       	vpmovzxwd %xmm0,%ymm3
  a7:	c5 ad 72 d3 01       	vpsrld $0x1,%ymm3,%ymm10
  ac:	c5 c1 db 04 77       	vpand  (%rdi,%rsi,2),%xmm7,%xmm0
  b1:	c5 e9 71 d2 01       	vpsrlw $0x1,%xmm2,%xmm2
  b6:	c5 f9 7f 54 24 80    	vmovdqa %xmm2,-0x80(%rsp)
  bc:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  c1:	c5 b5 fe d0          	vpaddd %ymm0,%ymm9,%ymm2
  c5:	c5 ed 72 d2 01       	vpsrld $0x1,%ymm2,%ymm2
  ca:	c5 fe 7f 54 24 b0    	vmovdqu %ymm2,-0x50(%rsp)
  d0:	c5 c1 db 54 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm7,%xmm2
  d6:	c5 c1 db 6c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm7,%xmm5
  dc:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
  e1:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  e6:	c5 ed fe d5          	vpaddd %ymm5,%ymm2,%ymm2
  ea:	c5 7e 7f 74 24 d0    	vmovdqu %ymm14,-0x30(%rsp)
  f0:	c4 c1 0d fe eb       	vpaddd %ymm11,%ymm14,%ymm5
  f5:	c5 d5 fe d2          	vpaddd %ymm2,%ymm5,%ymm2
  f9:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
  fe:	c5 fe 7f 54 24 f0    	vmovdqu %ymm2,-0x10(%rsp)
 104:	c5 c1 db 54 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm7,%xmm2
 10a:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
 10f:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 113:	c5 e5 fe c0          	vpaddd %ymm0,%ymm3,%ymm0
 117:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 11c:	e9 ec 00 00 00       	jmp    20d <candidate_block+0x20d>
 121:	c4 e2 79 79 0d 00 00 	vpbroadcastw 0x0(%rip),%xmm1        # 12a <candidate_block+0x12a>
 128:	00 00 
 12a:	c5 f1 db 04 07       	vpand  (%rdi,%rax,1),%xmm1,%xmm0
 12f:	c5 f1 db 24 37       	vpand  (%rdi,%rsi,1),%xmm1,%xmm4
 134:	c5 d9 fd c0          	vpaddw %xmm0,%xmm4,%xmm0
 138:	c5 b9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm8
 13d:	c5 71 db 2f          	vpand  (%rdi),%xmm1,%xmm13
 141:	c5 f1 db 57 ff       	vpand  -0x1(%rdi),%xmm1,%xmm2
 146:	c5 f1 db 7f 01       	vpand  0x1(%rdi),%xmm1,%xmm7
 14b:	c4 62 7d 33 d7       	vpmovzxwd %xmm7,%ymm10
 150:	c5 c1 fd d2          	vpaddw %xmm2,%xmm7,%xmm2
 154:	c5 e1 71 d2 01       	vpsrlw $0x1,%xmm2,%xmm3
 159:	c4 62 7d 33 cb       	vpmovzxwd %xmm3,%ymm9
 15e:	c5 f1 db 5c 07 02    	vpand  0x2(%rdi,%rax,1),%xmm1,%xmm3
 164:	c5 f1 db 6c 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm1,%xmm5
 16a:	c5 e1 fd dd          	vpaddw %xmm5,%xmm3,%xmm3
 16e:	c5 f9 fd c3          	vpaddw %xmm3,%xmm0,%xmm0
 172:	c5 f1 db 5c 07 01    	vpand  0x1(%rdi,%rax,1),%xmm1,%xmm3
 178:	c5 99 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm12
 17d:	c5 f1 db 47 02       	vpand  0x2(%rdi),%xmm1,%xmm0
 182:	c5 e1 fd c0          	vpaddw %xmm0,%xmm3,%xmm0
 186:	c5 f1 db 5c 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm1,%xmm3
 18c:	c4 e2 7d 33 f3       	vpmovzxwd %xmm3,%ymm6
 191:	c5 fe 7f 74 24 f0    	vmovdqu %ymm6,-0x10(%rsp)
 197:	c5 91 fd db          	vpaddw %xmm3,%xmm13,%xmm3
 19b:	c5 e1 fd c0          	vpaddw %xmm0,%xmm3,%xmm0
 19f:	c5 f9 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm0
 1a4:	c5 f1 db 74 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm1,%xmm6
 1aa:	c4 62 7d 33 d8       	vpmovzxwd %xmm0,%ymm11
 1af:	c5 f1 db 04 77       	vpand  (%rdi,%rsi,2),%xmm1,%xmm0
 1b4:	c5 c9 fd c0          	vpaddw %xmm0,%xmm6,%xmm0
 1b8:	c5 e1 fd c0          	vpaddw %xmm0,%xmm3,%xmm0
 1bc:	c5 f9 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm0
 1c1:	c5 f1 db 5c 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm1,%xmm3
 1c7:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 1cc:	c5 fe 7f 44 24 d0    	vmovdqu %ymm0,-0x30(%rsp)
 1d2:	c5 f1 db 44 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm1,%xmm0
 1d8:	c5 e1 fd c8          	vpaddw %xmm0,%xmm3,%xmm1
 1dc:	c5 e9 fd c9          	vpaddw %xmm1,%xmm2,%xmm1
 1e0:	c5 f1 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm1
 1e5:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 1ea:	c5 fe 7f 4c 24 b0    	vmovdqu %ymm1,-0x50(%rsp)
 1f0:	c5 f9 7f 64 24 80    	vmovdqa %xmm4,-0x80(%rsp)
 1f6:	c5 d1 fd cc          	vpaddw %xmm4,%xmm5,%xmm1
 1fa:	c5 f1 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm1
 1ff:	c5 f9 fd c7          	vpaddw %xmm7,%xmm0,%xmm0
 203:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 208:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 20d:	c5 fe 7f 44 24 90    	vmovdqu %ymm0,-0x70(%rsp)
 213:	c4 c2 7d 33 c5       	vpmovzxwd %xmm13,%ymm0
 218:	c4 c2 7d 33 d8       	vpmovzxwd %xmm8,%ymm3
 21d:	c4 42 7d 33 c4       	vpmovzxwd %xmm12,%ymm8
 222:	45 84 c9             	test   %r9b,%r9b
 225:	b8 de 20 00 00       	mov    $0x20de,%eax
 22a:	be 88 0c 00 00       	mov    $0xc88,%esi
 22f:	bf 88 0c 00 00       	mov    $0xc88,%edi
 234:	0f 45 f8             	cmovne %eax,%edi
 237:	0f 45 c6             	cmovne %esi,%eax
 23a:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 23e:	c4 e2 7d 58 e2       	vpbroadcastd %xmm2,%ymm4
 243:	c5 f9 6e d7          	vmovd  %edi,%xmm2
 247:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 24c:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 255 <candidate_block+0x255>
 253:	00 00 
 255:	c4 e2 5d 40 db       	vpmulld %ymm3,%ymm4,%ymm3
 25a:	c4 e2 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm0
 25f:	c5 e5 fe c0          	vpaddd %ymm0,%ymm3,%ymm0
 263:	c4 e2 35 40 da       	vpmulld %ymm2,%ymm9,%ymm3
 268:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 271 <candidate_block+0x271>
 26f:	00 00 
 271:	c5 b5 fe db          	vpaddd %ymm3,%ymm9,%ymm3
 275:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 279:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 27e:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 287 <candidate_block+0x287>
 285:	00 00 
 287:	c5 9d db c0          	vpand  %ymm0,%ymm12,%ymm0
 28b:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 294 <candidate_block+0x294>
 292:	00 00 
 294:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 299:	c4 c2 5d 40 d8       	vpmulld %ymm8,%ymm4,%ymm3
 29e:	c4 e2 25 40 ee       	vpmulld %ymm6,%ymm11,%ymm5
 2a3:	c5 e5 fe dd          	vpaddd %ymm5,%ymm3,%ymm3
 2a7:	c4 e2 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm5        # 2b0 <candidate_block+0x2b0>
 2ae:	00 00 
 2b0:	c4 e2 7d 40 c5       	vpmulld %ymm5,%ymm0,%ymm0
 2b5:	c4 62 2d 40 c2       	vpmulld %ymm2,%ymm10,%ymm8
 2ba:	c4 41 3d fe c1       	vpaddd %ymm9,%ymm8,%ymm8
 2bf:	c5 bd fe db          	vpaddd %ymm3,%ymm8,%ymm3
 2c3:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 2cc <candidate_block+0x2cc>
 2ca:	00 00 
 2cc:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 2d0:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 2d5:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 2de <candidate_block+0x2de>
 2dc:	00 00 
 2de:	c5 85 fe c0          	vpaddd %ymm0,%ymm15,%ymm0
 2e2:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 2e7:	c4 62 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm10        # 2f0 <candidate_block+0x2f0>
 2ee:	00 00 
 2f0:	c4 c2 7d 39 c2       	vpminsd %ymm10,%ymm0,%ymm0
 2f5:	c4 41 09 ef f6       	vpxor  %xmm14,%xmm14,%xmm14
 2fa:	c4 c2 7d 3d c6       	vpmaxsd %ymm14,%ymm0,%ymm0
 2ff:	c4 e3 7d 39 c7 01    	vextracti128 $0x1,%ymm0,%xmm7
 305:	c4 e2 79 2b c7       	vpackusdw %xmm7,%xmm0,%xmm0
 30a:	c5 e5 72 d3 08       	vpsrld $0x8,%ymm3,%ymm3
 30f:	c5 9d db db          	vpand  %ymm3,%ymm12,%ymm3
 313:	c4 c2 65 39 dd       	vpminsd %ymm13,%ymm3,%ymm3
 318:	c4 e2 65 40 dd       	vpmulld %ymm5,%ymm3,%ymm3
 31d:	c5 bd fe db          	vpaddd %ymm3,%ymm8,%ymm3
 321:	c5 e5 72 e3 0e       	vpsrad $0xe,%ymm3,%ymm3
 326:	c5 85 fe db          	vpaddd %ymm3,%ymm15,%ymm3
 32a:	c5 e5 72 e3 07       	vpsrad $0x7,%ymm3,%ymm3
 32f:	c4 c2 65 39 da       	vpminsd %ymm10,%ymm3,%ymm3
 334:	c4 c2 65 3d de       	vpmaxsd %ymm14,%ymm3,%ymm3
 339:	c4 e3 7d 39 df 01    	vextracti128 $0x1,%ymm3,%xmm7
 33f:	c4 e2 61 2b df       	vpackusdw %xmm7,%xmm3,%xmm3
 344:	c5 f9 67 c3          	vpackuswb %xmm3,%xmm0,%xmm0
 348:	c5 79 6f 1d 00 00 00 	vmovdqa 0x0(%rip),%xmm11        # 350 <candidate_block+0x350>
 34f:	00 
 350:	c4 c2 79 00 c3       	vpshufb %xmm11,%xmm0,%xmm0
 355:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 359:	c4 e2 7d 33 44 24 80 	vpmovzxwd -0x80(%rsp),%ymm0
 360:	c4 e2 5d 40 c0       	vpmulld %ymm0,%ymm4,%ymm0
 365:	c4 e2 4d 40 5c 24 d0 	vpmulld -0x30(%rsp),%ymm6,%ymm3
 36c:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 370:	c4 e2 6d 40 5c 24 b0 	vpmulld -0x50(%rsp),%ymm2,%ymm3
 377:	c5 b5 fe db          	vpaddd %ymm3,%ymm9,%ymm3
 37b:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 37f:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 384:	c4 e2 5d 40 c9       	vpmulld %ymm1,%ymm4,%ymm1
 389:	c4 e2 4d 40 5c 24 f0 	vpmulld -0x10(%rsp),%ymm6,%ymm3
 390:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 394:	c4 e2 6d 40 54 24 90 	vpmulld -0x70(%rsp),%ymm2,%ymm2
 39b:	c5 b5 fe d2          	vpaddd %ymm2,%ymm9,%ymm2
 39f:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 3a3:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 3a8:	c5 9d db c0          	vpand  %ymm0,%ymm12,%ymm0
 3ac:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 3b1:	c5 9d db c9          	vpand  %ymm1,%ymm12,%ymm1
 3b5:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 3ba:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 3bf:	c4 e2 7d 40 c5       	vpmulld %ymm5,%ymm0,%ymm0
 3c4:	c4 e2 75 40 cd       	vpmulld %ymm5,%ymm1,%ymm1
 3c9:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 3cd:	c5 bd fe c9          	vpaddd %ymm1,%ymm8,%ymm1
 3d1:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3d6:	c5 85 fe c0          	vpaddd %ymm0,%ymm15,%ymm0
 3da:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 3df:	c5 85 fe c9          	vpaddd %ymm1,%ymm15,%ymm1
 3e3:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 3e8:	c4 c2 7d 39 c2       	vpminsd %ymm10,%ymm0,%ymm0
 3ed:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 3f2:	c4 c2 75 39 ca       	vpminsd %ymm10,%ymm1,%ymm1
 3f7:	c4 c2 7d 3d c6       	vpmaxsd %ymm14,%ymm0,%ymm0
 3fc:	c4 c2 75 3d ce       	vpmaxsd %ymm14,%ymm1,%ymm1
 401:	c4 e3 7d 39 c2 01    	vextracti128 $0x1,%ymm0,%xmm2
 407:	c4 e2 79 2b c2       	vpackusdw %xmm2,%xmm0,%xmm0
 40c:	c4 e3 7d 39 ca 01    	vextracti128 $0x1,%ymm1,%xmm2
 412:	c4 e2 71 2b ca       	vpackusdw %xmm2,%xmm1,%xmm1
 417:	c5 f9 67 c1          	vpackuswb %xmm1,%xmm0,%xmm0
 41b:	c4 c2 79 00 c3       	vpshufb %xmm11,%xmm0,%xmm0
 420:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 425:	48 83 c4 18          	add    $0x18,%rsp
 429:	c5 f8 77             	vzeroupper
 42c:	c3                   	ret
