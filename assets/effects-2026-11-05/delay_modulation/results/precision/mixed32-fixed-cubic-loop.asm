; Actual DM11 measured binary, loop addresses 28f10..29113
   28f10:	4d 39 de             	cmp    %r11,%r14
   28f13:	0f 83 12 02 00 00    	jae    2912b <<main::Effect<2>>::process_samples+0xa0b>
   28f19:	4c 89 f6             	mov    %r14,%rsi
   28f1c:	48 29 c6             	sub    %rax,%rsi
   28f1f:	49 89 f0             	mov    %rsi,%r8
   28f22:	49 8d 5b ff          	lea    -0x1(%r11),%rbx
   28f26:	49 21 d8             	and    %rbx,%r8
   28f29:	f3 47 0f 10 44 c5 04 	movss  0x4(%r13,%r8,8),%xmm8
   28f30:	49 8d 3c 0e          	lea    (%r14,%rcx,1),%rdi
   28f34:	48 21 df             	and    %rbx,%rdi
   28f37:	f3 41 0f 10 74 fd 04 	movss  0x4(%r13,%rdi,8),%xmm6
   28f3e:	4c 8d 4e 01          	lea    0x1(%rsi),%r9
   28f42:	49 21 d9             	and    %rbx,%r9
   28f45:	45 0f 28 d8          	movaps %xmm8,%xmm11
   28f49:	f3 44 0f 59 d9       	mulss  %xmm1,%xmm11
   28f4e:	48 83 c6 fe          	add    $0xfffffffffffffffe,%rsi
   28f52:	48 21 de             	and    %rbx,%rsi
   28f55:	f3 45 0f 10 54 f5 04 	movss  0x4(%r13,%rsi,8),%xmm10
   28f5c:	41 0f 28 f8          	movaps %xmm8,%xmm7
   28f60:	f3 0f 59 fa          	mulss  %xmm2,%xmm7
   28f64:	f3 47 0f 10 4c cd 04 	movss  0x4(%r13,%r9,8),%xmm9
   28f6b:	f3 41 0f 5c f9       	subss  %xmm9,%xmm7
   28f70:	44 0f 28 e6          	movaps %xmm6,%xmm12
   28f74:	f3 44 0f 59 e3       	mulss  %xmm3,%xmm12
   28f79:	f3 44 0f 58 e7       	addss  %xmm7,%xmm12
   28f7e:	f3 45 0f 58 e2       	addss  %xmm10,%xmm12
   28f83:	41 0f 28 f9          	movaps %xmm9,%xmm7
   28f87:	41 0f 14 fa          	unpcklps %xmm10,%xmm7
   28f8b:	f3 47 0f 10 54 cd 00 	movss  0x0(%r13,%r9,8),%xmm10
   28f92:	45 0f 14 e2          	unpcklps %xmm10,%xmm12
   28f96:	41 0f 16 fc          	movlhps %xmm12,%xmm7
   28f9a:	0f 5e fc             	divps  %xmm4,%xmm7
   28f9d:	44 0f 28 e7          	movaps %xmm7,%xmm12
   28fa1:	f3 45 0f 5c e3       	subss  %xmm11,%xmm12
   28fa6:	f3 44 0f 58 e6       	addss  %xmm6,%xmm12
   28fab:	44 0f 28 df          	movaps %xmm7,%xmm11
   28faf:	44 0f c6 df 55       	shufps $0x55,%xmm7,%xmm11
   28fb4:	f3 45 0f 5c e3       	subss  %xmm11,%xmm12
   28fb9:	45 0f 28 d8          	movaps %xmm8,%xmm11
   28fbd:	f3 45 0f 58 d8       	addss  %xmm8,%xmm11
   28fc2:	f3 45 0f 5c cb       	subss  %xmm11,%xmm9
   28fc7:	f3 44 0f 58 ce       	addss  %xmm6,%xmm9
   28fcc:	f3 44 0f 59 c9       	mulss  %xmm1,%xmm9
   28fd1:	0f 28 f7             	movaps %xmm7,%xmm6
   28fd4:	66 0f 15 f7          	unpckhpd %xmm7,%xmm6
   28fd8:	f3 0f 59 f0          	mulss  %xmm0,%xmm6
   28fdc:	f3 41 0f 58 f1       	addss  %xmm9,%xmm6
   28fe1:	f3 47 0f 10 4c c5 00 	movss  0x0(%r13,%r8,8),%xmm9
   28fe8:	f3 0f 59 f0          	mulss  %xmm0,%xmm6
   28fec:	f3 41 0f 58 f4       	addss  %xmm12,%xmm6
   28ff1:	f3 0f 59 f0          	mulss  %xmm0,%xmm6
   28ff5:	f3 41 0f 58 f0       	addss  %xmm8,%xmm6
   28ffa:	45 0f 28 c1          	movaps %xmm9,%xmm8
   28ffe:	f3 44 0f 59 c1       	mulss  %xmm1,%xmm8
   29003:	0f c6 ff ff          	shufps $0xff,%xmm7,%xmm7
   29007:	f3 41 0f 5c f8       	subss  %xmm8,%xmm7
   2900c:	45 0f 28 c1          	movaps %xmm9,%xmm8
   29010:	f3 45 0f 58 c1       	addss  %xmm9,%xmm8
   29015:	45 0f 28 d9          	movaps %xmm9,%xmm11
   29019:	f3 44 0f 59 da       	mulss  %xmm2,%xmm11
   2901e:	f3 45 0f 5c da       	subss  %xmm10,%xmm11
   29023:	f3 45 0f 5c d0       	subss  %xmm8,%xmm10
   29028:	f3 45 0f 10 64 fd 00 	movss  0x0(%r13,%rdi,8),%xmm12
   2902f:	f3 41 0f 58 fc       	addss  %xmm12,%xmm7
   29034:	f3 45 0f 58 d4       	addss  %xmm12,%xmm10
   29039:	f3 44 0f 59 e3       	mulss  %xmm3,%xmm12
   2903e:	f3 45 0f 58 e3       	addss  %xmm11,%xmm12
   29043:	f3 45 0f 10 44 f5 00 	movss  0x0(%r13,%rsi,8),%xmm8
   2904a:	f3 45 0f 58 e0       	addss  %xmm8,%xmm12
   2904f:	45 0f 14 c4          	unpcklps %xmm12,%xmm8
   29053:	48 8b 74 24 78       	mov    0x78(%rsp),%rsi
   29058:	48 8b 34 d6          	mov    (%rsi,%rdx,8),%rsi
   2905c:	f3 44 0f 59 d1       	mulss  %xmm1,%xmm10
   29061:	44 0f 5e c5          	divps  %xmm5,%xmm8
   29065:	f3 41 0f 5c f8       	subss  %xmm8,%xmm7
   2906a:	45 0f c6 c0 55       	shufps $0x55,%xmm8,%xmm8
   2906f:	f3 44 0f 59 c0       	mulss  %xmm0,%xmm8
   29074:	f3 45 0f 58 c2       	addss  %xmm10,%xmm8
   29079:	f3 44 0f 59 c0       	mulss  %xmm0,%xmm8
   2907e:	f3 44 0f 58 c7       	addss  %xmm7,%xmm8
   29083:	f3 44 0f 59 c0       	mulss  %xmm0,%xmm8
   29088:	f3 45 0f 58 c1       	addss  %xmm9,%xmm8
   2908d:	f3 44 0f 10 5c 24 04 	movss  0x4(%rsp),%xmm11
   29094:	41 0f 28 fb          	movaps %xmm11,%xmm7
   29098:	f3 0f 59 fe          	mulss  %xmm6,%xmm7
   2909c:	66 44 0f 6e ce       	movd   %esi,%xmm9
   290a1:	48 c1 ee 20          	shr    $0x20,%rsi
   290a5:	66 44 0f 6e d6       	movd   %esi,%xmm10
   290aa:	f3 41 0f 58 fa       	addss  %xmm10,%xmm7
   290af:	66 0f 7e fe          	movd   %xmm7,%esi
   290b3:	41 0f 28 fb          	movaps %xmm11,%xmm7
   290b7:	f3 41 0f 59 f8       	mulss  %xmm8,%xmm7
   290bc:	f3 41 0f 58 f9       	addss  %xmm9,%xmm7
   290c1:	66 0f 7e ff          	movd   %xmm7,%edi
   290c5:	f3 44 0f 59 c9       	mulss  %xmm1,%xmm9
   290ca:	f3 44 0f 59 c1       	mulss  %xmm1,%xmm8
   290cf:	f3 45 0f 58 c1       	addss  %xmm9,%xmm8
   290d4:	f3 44 0f 59 d1       	mulss  %xmm1,%xmm10
   290d9:	f3 0f 59 f1          	mulss  %xmm1,%xmm6
   290dd:	f3 41 0f 58 f2       	addss  %xmm10,%xmm6
   290e2:	66 45 0f 7e c0       	movd   %xmm8,%r8d
   290e7:	66 41 0f 7e f1       	movd   %xmm6,%r9d
   290ec:	48 c1 e6 20          	shl    $0x20,%rsi
   290f0:	48 09 f7             	or     %rsi,%rdi
   290f3:	4b 89 7c f5 00       	mov    %rdi,0x0(%r13,%r14,8)
   290f8:	49 c1 e1 20          	shl    $0x20,%r9
   290fc:	4d 09 c8             	or     %r9,%r8
   290ff:	4d 89 04 d4          	mov    %r8,(%r12,%rdx,8)
   29103:	48 ff c2             	inc    %rdx
   29106:	49 ff c6             	inc    %r14
   29109:	49 21 de             	and    %rbx,%r14
   2910c:	4d 89 72 18          	mov    %r14,0x18(%r10)
   29110:	49 39 d7             	cmp    %rdx,%r15
   29113:	0f 85 f7 fd ff ff    	jne    28f10 <<main::Effect<2>>::process_samples+0x7f0>
