	.cfi_startproc
	movsd	(%rdx), %xmm3
	movsd	8(%rdx), %xmm2
	xorl	%eax, %eax
	ucomisd	%xmm2, %xmm3
	movsd	(%rsi), %xmm4
	jne	.LBB0_3
	jp	.LBB0_3
	ucomisd	8(%rsi), %xmm4
	jne	.LBB0_3
	jp	.LBB0_3
	movsd	24(%rsi), %xmm1
	cmpeqsd	16(%rsi), %xmm1
	movq	%xmm1, %rax
	andl	$1, %eax
.LBB0_3:
	mulsd	%xmm0, %xmm3
	movsd	16(%rsi), %xmm7
	movapd	%xmm4, %xmm6
	minsd	%xmm3, %xmm6
	movapd	%xmm3, %xmm5
	maxsd	%xmm4, %xmm5
	movapd	%xmm7, %xmm8
	minsd	%xmm5, %xmm8
	movapd	%xmm8, %xmm11
	minsd	%xmm6, %xmm11
	movsd	.LCPI0_0(%rip), %xmm1
	ucomisd	%xmm1, %xmm11
	jae	.LBB0_10
	maxsd	%xmm7, %xmm5
	movsd	.LCPI0_1(%rip), %xmm1
	ucomisd	%xmm5, %xmm1
	jae	.LBB0_10
	movsd	.LCPI0_0(%rip), %xmm7
	ucomisd	%xmm5, %xmm7
	jb	.LBB0_7
	ucomisd	.LCPI0_1(%rip), %xmm11
	jb	.LBB0_7
	addsd	%xmm8, %xmm6
	addsd	%xmm6, %xmm5
	mulsd	.LCPI0_3(%rip), %xmm5
	movapd	%xmm5, %xmm1
	jmp	.LBB0_10
.LBB0_7:
	maxsd	%xmm8, %xmm6
	movapd	%xmm11, %xmm1
	maxsd	.LCPI0_1(%rip), %xmm1
	movapd	%xmm5, %xmm9
	minsd	%xmm7, %xmm9
	movapd	%xmm6, %xmm13
	maxsd	%xmm1, %xmm13
	minsd	%xmm9, %xmm13
	movapd	%xmm5, %xmm12
	subsd	%xmm11, %xmm12
	movapd	%xmm7, %xmm15
	divsd	%xmm12, %xmm15
	movapd	%xmm13, %xmm8
	subsd	%xmm1, %xmm8
	xorpd	%xmm10, %xmm10
	ucomisd	%xmm10, %xmm8
	jbe	.LBB0_8
	movapd	%xmm6, %xmm14
	subsd	%xmm11, %xmm14
	movsd	%xmm15, -8(%rsp)
	movapd	%xmm7, %xmm15
	divsd	%xmm14, %xmm15
	movapd	%xmm1, %xmm12
	subsd	%xmm11, %xmm12
	mulsd	%xmm15, %xmm12
	movapd	%xmm13, %xmm10
	subsd	%xmm11, %xmm10
	mulsd	%xmm15, %xmm10
	movsd	-8(%rsp), %xmm15
	movapd	%xmm12, %xmm11
	mulsd	%xmm12, %xmm11
	mulsd	%xmm10, %xmm12
	addsd	%xmm11, %xmm12
	mulsd	%xmm10, %xmm10
	addsd	%xmm12, %xmm10
	mulsd	%xmm15, %xmm14
	mulsd	%xmm10, %xmm14
	xorpd	%xmm10, %xmm10
	mulsd	.LCPI0_2(%rip), %xmm14
	addsd	%xmm7, %xmm14
	mulsd	%xmm14, %xmm8
	addsd	%xmm8, %xmm1
.LBB0_8:
	movapd	%xmm9, %xmm11
	subsd	%xmm13, %xmm11
	ucomisd	%xmm10, %xmm11
	jbe	.LBB0_10
	movapd	%xmm5, %xmm8
	subsd	%xmm6, %xmm8
	divsd	%xmm8, %xmm7
	movapd	%xmm5, %xmm6
	subsd	%xmm13, %xmm6
	mulsd	%xmm7, %xmm6
	subsd	%xmm9, %xmm5
	mulsd	%xmm7, %xmm5
	movapd	%xmm5, %xmm7
	mulsd	%xmm6, %xmm7
	mulsd	%xmm6, %xmm6
	addsd	%xmm7, %xmm6
	mulsd	%xmm5, %xmm5
	addsd	%xmm6, %xmm5
	mulsd	%xmm5, %xmm11
	mulsd	%xmm15, %xmm8
	mulsd	%xmm11, %xmm8
	mulsd	.LCPI0_3(%rip), %xmm8
	addsd	%xmm8, %xmm1
.LBB0_10:
	movsd	%xmm4, 16(%rsi)
	movsd	%xmm3, (%rsi)
	movsd	32(%rsi), %xmm5
	movsd	%xmm5, 48(%rsi)
	movq	$0, 32(%rsi)
	testb	%al, %al
	je	.LBB0_11
	movsd	%xmm3, 8(%rsi)
	movsd	%xmm4, 24(%rsi)
	movq	$0, 40(%rsi)
	movsd	%xmm5, 56(%rsi)
	movapd	%xmm1, %xmm4
	movsd	%xmm1, (%rdi)
	movsd	%xmm4, 8(%rdi)
	retq
.LBB0_11:
	movsd	8(%rsi), %xmm3
	movsd	24(%rsi), %xmm6
	mulsd	%xmm2, %xmm0
	movapd	%xmm3, %xmm5
	minsd	%xmm0, %xmm5
	movapd	%xmm0, %xmm2
	maxsd	%xmm3, %xmm2
	movapd	%xmm6, %xmm7
	minsd	%xmm2, %xmm7
	movapd	%xmm7, %xmm10
	minsd	%xmm5, %xmm10
	movsd	.LCPI0_0(%rip), %xmm4
	ucomisd	%xmm4, %xmm10
	jae	.LBB0_20
	maxsd	%xmm6, %xmm2
	movsd	.LCPI0_1(%rip), %xmm4
	ucomisd	%xmm2, %xmm4
	jae	.LBB0_20
	movsd	.LCPI0_0(%rip), %xmm6
	ucomisd	%xmm2, %xmm6
	jb	.LBB0_15
	ucomisd	.LCPI0_1(%rip), %xmm10
	jb	.LBB0_15
	addsd	%xmm7, %xmm5
	addsd	%xmm5, %xmm2
	mulsd	.LCPI0_3(%rip), %xmm2
	movapd	%xmm2, %xmm4
	jmp	.LBB0_20
.LBB0_15:
	maxsd	%xmm7, %xmm5
	movapd	%xmm10, %xmm4
	maxsd	.LCPI0_1(%rip), %xmm4
	movapd	%xmm2, %xmm8
	minsd	%xmm6, %xmm8
	movapd	%xmm5, %xmm12
	maxsd	%xmm4, %xmm12
	minsd	%xmm8, %xmm12
	movapd	%xmm2, %xmm11
	subsd	%xmm10, %xmm11
	movapd	%xmm6, %xmm7
	divsd	%xmm11, %xmm7
	movapd	%xmm12, %xmm11
	subsd	%xmm4, %xmm11
	xorpd	%xmm9, %xmm9
	ucomisd	%xmm9, %xmm11
	jbe	.LBB0_17
	movapd	%xmm5, %xmm13
	subsd	%xmm10, %xmm13
	movapd	%xmm6, %xmm14
	divsd	%xmm13, %xmm14
	movapd	%xmm4, %xmm15
	subsd	%xmm10, %xmm15
	mulsd	%xmm14, %xmm15
	movapd	%xmm12, %xmm9
	subsd	%xmm10, %xmm9
	mulsd	%xmm14, %xmm9
	movapd	%xmm15, %xmm10
	mulsd	%xmm15, %xmm10
	mulsd	%xmm9, %xmm15
	addsd	%xmm10, %xmm15
	mulsd	%xmm9, %xmm9
	addsd	%xmm15, %xmm9
	mulsd	%xmm7, %xmm13
	mulsd	%xmm9, %xmm13
	xorpd	%xmm9, %xmm9
	mulsd	.LCPI0_2(%rip), %xmm13
	addsd	%xmm6, %xmm13
	mulsd	%xmm13, %xmm11
	addsd	%xmm11, %xmm4
.LBB0_17:
	movapd	%xmm8, %xmm10
	subsd	%xmm12, %xmm10
	ucomisd	%xmm9, %xmm10
	jbe	.LBB0_20
	movapd	%xmm2, %xmm9
	subsd	%xmm5, %xmm9
	divsd	%xmm9, %xmm6
	movapd	%xmm2, %xmm5
	subsd	%xmm12, %xmm5
	mulsd	%xmm6, %xmm5
	subsd	%xmm8, %xmm2
	mulsd	%xmm6, %xmm2
	movapd	%xmm2, %xmm6
	mulsd	%xmm5, %xmm6
	mulsd	%xmm5, %xmm5
	addsd	%xmm6, %xmm5
	mulsd	%xmm2, %xmm2
	addsd	%xmm5, %xmm2
	mulsd	%xmm2, %xmm10
	mulsd	%xmm7, %xmm9
	mulsd	%xmm10, %xmm9
	mulsd	.LCPI0_3(%rip), %xmm9
	addsd	%xmm9, %xmm4
.LBB0_20:
	movsd	%xmm3, 24(%rsi)
	movsd	%xmm0, 8(%rsi)
	movsd	40(%rsi), %xmm0
	movsd	%xmm0, 56(%rsi)
	movq	$0, 40(%rsi)
	movsd	%xmm1, (%rdi)
	movsd	%xmm4, 8(%rdi)
	retq