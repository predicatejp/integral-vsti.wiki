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
	movsd	16(%rsi), %xmm8
	movapd	.LCPI0_0(%rip), %xmm5
	movapd	%xmm3, %xmm6
	andpd	%xmm5, %xmm6
	movsd	.LCPI0_1(%rip), %xmm1
	ucomisd	%xmm6, %xmm1
	jb	.LBB0_7
	movapd	%xmm4, %xmm7
	andpd	%xmm5, %xmm7
	movsd	.LCPI0_1(%rip), %xmm6
	ucomisd	%xmm7, %xmm6
	jb	.LBB0_7
	movapd	%xmm8, %xmm7
	andpd	%xmm5, %xmm7
	ucomisd	%xmm7, %xmm6
	jb	.LBB0_7
	movapd	%xmm3, %xmm1
	addsd	%xmm4, %xmm1
	addsd	%xmm8, %xmm1
	mulsd	.LCPI0_4(%rip), %xmm1
	jmp	.LBB0_14
.LBB0_7:
	movapd	%xmm4, %xmm7
	minsd	%xmm3, %xmm7
	movapd	%xmm3, %xmm6
	maxsd	%xmm4, %xmm6
	movapd	%xmm8, %xmm9
	minsd	%xmm6, %xmm9
	movapd	%xmm9, %xmm12
	minsd	%xmm7, %xmm12
	ucomisd	%xmm1, %xmm12
	jae	.LBB0_14
	maxsd	%xmm8, %xmm6
	movsd	.LCPI0_2(%rip), %xmm1
	ucomisd	%xmm6, %xmm1
	jae	.LBB0_14
	movsd	.LCPI0_1(%rip), %xmm8
	ucomisd	%xmm6, %xmm8
	jb	.LBB0_11
	ucomisd	.LCPI0_2(%rip), %xmm12
	jb	.LBB0_11
	addsd	%xmm9, %xmm7
	addsd	%xmm7, %xmm6
	mulsd	.LCPI0_4(%rip), %xmm6
	movapd	%xmm6, %xmm1
	jmp	.LBB0_14
.LBB0_11:
	maxsd	%xmm9, %xmm7
	movapd	%xmm12, %xmm1
	maxsd	.LCPI0_2(%rip), %xmm1
	movapd	%xmm6, %xmm11
	minsd	%xmm8, %xmm11
	movapd	%xmm7, %xmm14
	maxsd	%xmm1, %xmm14
	minsd	%xmm11, %xmm14
	movapd	%xmm6, %xmm13
	subsd	%xmm12, %xmm13
	movapd	%xmm8, %xmm9
	divsd	%xmm13, %xmm9
	movapd	%xmm14, %xmm10
	subsd	%xmm1, %xmm10
	xorpd	%xmm13, %xmm13
	ucomisd	%xmm13, %xmm10
	jbe	.LBB0_12
	movapd	%xmm7, %xmm15
	subsd	%xmm12, %xmm15
	movapd	%xmm8, %xmm13
	divsd	%xmm15, %xmm13
	movsd	%xmm9, -32(%rsp)
	movapd	%xmm1, %xmm9
	subsd	%xmm12, %xmm9
	mulsd	%xmm13, %xmm9
	movapd	%xmm11, -24(%rsp)
	movapd	%xmm14, %xmm11
	subsd	%xmm12, %xmm11
	mulsd	%xmm13, %xmm11
	xorpd	%xmm13, %xmm13
	movapd	%xmm9, %xmm12
	mulsd	%xmm9, %xmm12
	mulsd	%xmm11, %xmm9
	addsd	%xmm12, %xmm9
	mulsd	%xmm11, %xmm11
	addsd	%xmm9, %xmm11
	movsd	-32(%rsp), %xmm9
	mulsd	%xmm9, %xmm15
	mulsd	%xmm11, %xmm15
	movapd	-24(%rsp), %xmm11
	mulsd	.LCPI0_3(%rip), %xmm15
	addsd	%xmm8, %xmm15
	mulsd	%xmm15, %xmm10
	addsd	%xmm10, %xmm1
.LBB0_12:
	movapd	%xmm11, %xmm12
	subsd	%xmm14, %xmm12
	ucomisd	%xmm13, %xmm12
	jbe	.LBB0_14
	movapd	%xmm9, %xmm10
	movapd	%xmm6, %xmm9
	subsd	%xmm7, %xmm9
	divsd	%xmm9, %xmm8
	movapd	%xmm6, %xmm7
	subsd	%xmm14, %xmm7
	mulsd	%xmm8, %xmm7
	subsd	%xmm11, %xmm6
	mulsd	%xmm8, %xmm6
	movapd	%xmm6, %xmm8
	mulsd	%xmm7, %xmm8
	mulsd	%xmm7, %xmm7
	addsd	%xmm8, %xmm7
	mulsd	%xmm6, %xmm6
	addsd	%xmm7, %xmm6
	mulsd	%xmm6, %xmm12
	mulsd	%xmm10, %xmm9
	mulsd	%xmm12, %xmm9
	mulsd	.LCPI0_4(%rip), %xmm9
	addsd	%xmm9, %xmm1
.LBB0_14:
	movsd	%xmm4, 16(%rsi)
	movsd	%xmm3, (%rsi)
	movsd	32(%rsi), %xmm6
	movsd	%xmm6, 48(%rsi)
	movq	$0, 32(%rsi)
	testb	%al, %al
	je	.LBB0_15
	movsd	%xmm3, 8(%rsi)
	movsd	%xmm4, 24(%rsi)
	movq	$0, 40(%rsi)
	movsd	%xmm6, 56(%rsi)
	movapd	%xmm1, %xmm2
	movsd	%xmm1, (%rdi)
	movsd	%xmm2, 8(%rdi)
	retq
.LBB0_15:
	movsd	8(%rsi), %xmm3
	movsd	24(%rsi), %xmm6
	mulsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm4
	andpd	%xmm5, %xmm4
	movsd	.LCPI0_1(%rip), %xmm2
	ucomisd	%xmm4, %xmm2
	jb	.LBB0_18
	movapd	%xmm3, %xmm7
	andpd	%xmm5, %xmm7
	movsd	.LCPI0_1(%rip), %xmm4
	ucomisd	%xmm7, %xmm4
	jb	.LBB0_18
	andpd	%xmm6, %xmm5
	ucomisd	%xmm5, %xmm4
	jb	.LBB0_18
	movapd	%xmm0, %xmm2
	addsd	%xmm3, %xmm2
	addsd	%xmm6, %xmm2
	mulsd	.LCPI0_4(%rip), %xmm2
	jmp	.LBB0_28
.LBB0_18:
	movapd	%xmm3, %xmm5
	minsd	%xmm0, %xmm5
	movapd	%xmm0, %xmm4
	maxsd	%xmm3, %xmm4
	movapd	%xmm6, %xmm7
	minsd	%xmm4, %xmm7
	movapd	%xmm7, %xmm10
	minsd	%xmm5, %xmm10
	ucomisd	%xmm2, %xmm10
	jae	.LBB0_28
	maxsd	%xmm6, %xmm4
	movsd	.LCPI0_2(%rip), %xmm2
	ucomisd	%xmm4, %xmm2
	jae	.LBB0_28
	movsd	.LCPI0_1(%rip), %xmm6
	ucomisd	%xmm4, %xmm6
	jb	.LBB0_22
	ucomisd	.LCPI0_2(%rip), %xmm10
	jb	.LBB0_22
	addsd	%xmm7, %xmm5
	addsd	%xmm5, %xmm4
	mulsd	.LCPI0_4(%rip), %xmm4
	movapd	%xmm4, %xmm2
	jmp	.LBB0_28
.LBB0_22:
	maxsd	%xmm7, %xmm5
	movapd	%xmm10, %xmm2
	maxsd	.LCPI0_2(%rip), %xmm2
	movapd	%xmm4, %xmm8
	minsd	%xmm6, %xmm8
	movapd	%xmm5, %xmm12
	maxsd	%xmm2, %xmm12
	minsd	%xmm8, %xmm12
	movapd	%xmm4, %xmm11
	subsd	%xmm10, %xmm11
	movapd	%xmm6, %xmm7
	divsd	%xmm11, %xmm7
	movapd	%xmm12, %xmm11
	subsd	%xmm2, %xmm11
	xorpd	%xmm9, %xmm9
	ucomisd	%xmm9, %xmm11
	jbe	.LBB0_24
	movapd	%xmm5, %xmm13
	subsd	%xmm10, %xmm13
	movapd	%xmm6, %xmm14
	divsd	%xmm13, %xmm14
	movapd	%xmm2, %xmm15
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
	mulsd	.LCPI0_3(%rip), %xmm13
	addsd	%xmm6, %xmm13
	mulsd	%xmm13, %xmm11
	addsd	%xmm11, %xmm2
.LBB0_24:
	movapd	%xmm8, %xmm10
	subsd	%xmm12, %xmm10
	ucomisd	%xmm9, %xmm10
	jbe	.LBB0_28
	movapd	%xmm4, %xmm9
	subsd	%xmm5, %xmm9
	divsd	%xmm9, %xmm6
	movapd	%xmm4, %xmm5
	subsd	%xmm12, %xmm5
	mulsd	%xmm6, %xmm5
	subsd	%xmm8, %xmm4
	mulsd	%xmm6, %xmm4
	movapd	%xmm4, %xmm6
	mulsd	%xmm5, %xmm6
	mulsd	%xmm5, %xmm5
	addsd	%xmm6, %xmm5
	mulsd	%xmm4, %xmm4
	addsd	%xmm5, %xmm4
	mulsd	%xmm4, %xmm10
	mulsd	%xmm7, %xmm9
	mulsd	%xmm10, %xmm9
	mulsd	.LCPI0_4(%rip), %xmm9
	addsd	%xmm9, %xmm2
.LBB0_28:
	movsd	%xmm3, 24(%rsi)
	movsd	%xmm0, 8(%rsi)
	movsd	40(%rsi), %xmm0
	movsd	%xmm0, 56(%rsi)
	movq	$0, 40(%rsi)
	movsd	%xmm1, (%rdi)
	movsd	%xmm2, 8(%rdi)
	retq