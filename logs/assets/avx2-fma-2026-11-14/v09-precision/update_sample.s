Envelope13update_sample:
	.cfi_startproc
	cmpb	$1, 160(%rdi)
	jne	.LBB2_22
	cmpq	$0, (%rdi)
	je	.LBB2_22
	movq	104(%rdi), %r8
	movq	152(%rdi), %rcx
	movq	%rcx, %rax
	incq	%rax
	movq	$-1, %rdx
	cmovneq	%rax, %rdx
	movq	%rdx, 152(%rdi)
	cmpq	$1, %r8
	jbe	.LBB2_23
	decq	%r8
	movq	%r8, 104(%rdi)
	movzbl	161(%rdi), %esi
	testl	%esi, %esi
	je	.LBB2_22
	movzbl	162(%rdi), %r9d
	cmpb	163(%rdi), %r9b
	jne	.LBB2_5
	vmovsd	8(%rdi), %xmm4
	vmovsd	16(%rdi), %xmm5
	vmovsd	24(%rdi), %xmm9
	vmovsd	32(%rdi), %xmm3
	vmovsd	40(%rdi), %xmm10
	vmovsd	48(%rdi), %xmm0
	vmovsd	56(%rdi), %xmm6
	vmovsd	144(%rdi), %xmm7
	vmovsd	88(%rdi), %xmm1
	vmovsd	96(%rdi), %xmm8
	cmpq	$4, %r8
	movl	$4, %eax
	cmovbq	%r8, %rax
	jb	.LBB2_8
	vmovq	%rdx, %xmm2
	vpunpckldq	.LCPI2_9(%rip), %xmm2, %xmm2
	vsubpd	.LCPI2_10(%rip), %xmm2, %xmm2
	vshufpd	$1, %xmm2, %xmm2, %xmm11
	vaddsd	%xmm2, %xmm11, %xmm2
	vdivsd	%xmm0, %xmm2, %xmm2
	vmulsd	.LCPI2_7(%rip), %xmm2, %xmm2
	cmpl	$1, %esi
	je	.LBB2_18
	cmpl	$2, %esi
	jne	.LBB2_15
	vandpd	.LCPI2_0(%rip), %xmm9, %xmm6
	vmovq	%rcx, %xmm7
	addq	$2, %rcx
	movq	$-1, %rdx
	cmovaeq	%rcx, %rdx
	vmovq	%rdx, %xmm8
	vpunpckldq	.LCPI2_9(%rip), %xmm8, %xmm8
	vsubpd	.LCPI2_10(%rip), %xmm8, %xmm8
	vpbroadcastq	%xmm7, %xmm7
	vmovdqa	.LCPI2_11(%rip), %xmm9
	vpxor	%xmm7, %xmm9, %xmm10
	vpaddq	.LCPI2_12(%rip), %xmm7, %xmm7
	vpxor	%xmm7, %xmm9, %xmm9
	vpcmpgtq	%xmm9, %xmm10, %xmm9
	vshufpd	$1, %xmm8, %xmm8, %xmm10
	vpor	%xmm7, %xmm9, %xmm7
	vpxor	%xmm9, %xmm9, %xmm9
	vpblendd	$10, %xmm9, %xmm7, %xmm9
	vpor	.LCPI2_13(%rip), %xmm9, %xmm9
	vaddpd	%xmm8, %xmm10, %xmm8
	vpsrlq	$32, %xmm7, %xmm7
	vpor	.LCPI2_14(%rip), %xmm7, %xmm7
	vsubpd	.LCPI2_15(%rip), %xmm7, %xmm7
	vaddpd	%xmm7, %xmm9, %xmm7
	vunpcklpd	%xmm8, %xmm2, %xmm2
	vinsertf128	$1, %xmm7, %ymm2, %ymm2
	vbroadcastsd	.LCPI2_8(%rip), %ymm7
	vunpcklpd	%xmm0, %xmm7, %xmm0
	vpermpd	$84, %ymm0, %ymm0
	vdivpd	%ymm0, %ymm2, %ymm0
	vmulpd	.LCPI2_16(%rip), %ymm0, %ymm0
	vbroadcastsd	%xmm4, %ymm2
	vsubpd	%ymm2, %ymm0, %ymm0
	vbroadcastsd	%xmm5, %ymm2
	vsubpd	%ymm2, %ymm0, %ymm0
	vbroadcastsd	%xmm6, %ymm2
	vdivpd	%ymm2, %ymm0, %ymm0
	vminpd	%ymm7, %ymm0, %ymm0
	vxorpd	%xmm2, %xmm2, %xmm2
	vmaxpd	%ymm2, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm7, %ymm2
	vbroadcastsd	%xmm3, %ymm3
	vmulpd	%ymm0, %ymm3, %ymm0
	vaddpd	%ymm0, %ymm2, %ymm0
	jmp	.LBB2_16
.LBB2_23:
	jmpq	*_RNvMs_NtCsdKtDQreYKxR_17envelope_four_asm8envelopeNtB4_8Envelope13refresh_value@GOTPCREL(%rip)
.LBB2_5:
	movzbl	%r9b, %eax
	cmpb	$4, %r9b
	jb	.LBB2_21
	pushq	%rax
	.cfi_def_cfa_offset 16
	leaq	.Lanon.89576db459f3c0ddd48cc446ee3ec54c.1(%rip), %rdx
	movl	$4, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.LBB2_8:
	.cfi_def_cfa_offset 8
	leaq	112(%rdi), %rcx
	cmpl	$3, %esi
	je	.LBB2_11
	cmpl	$1, %esi
	jne	.LBB2_12
	vandpd	.LCPI2_0(%rip), %xmm4, %xmm3
	vbroadcastsd	%xmm6, %ymm1
	vbroadcastsd	%xmm7, %ymm2
	vbroadcastsd	%xmm3, %ymm3
	vbroadcastsd	%xmm0, %ymm0
	vmovq	%rdx, %xmm4
	vpbroadcastq	%xmm4, %ymm4
	leaq	-1(%rax), %rdx
	vmovq	%rdx, %xmm5
	vpbroadcastq	%xmm5, %ymm5
	vpbroadcastq	.LCPI2_1(%rip), %ymm6
	vpxor	%ymm6, %ymm5, %ymm5
	vmovdqa	.LCPI2_2(%rip), %ymm7
	vpcmpgtq	%ymm5, %ymm7, %ymm5
	vpaddq	.LCPI2_3(%rip), %ymm4, %ymm7
	vpxor	%ymm6, %ymm4, %ymm4
	vpxor	%ymm6, %ymm7, %ymm6
	vpcmpgtq	%ymm6, %ymm4, %ymm4
	vpor	%ymm4, %ymm7, %ymm4
	vpxor	%xmm6, %xmm6, %xmm6
	vpblendd	$170, %ymm6, %ymm4, %ymm7
	vpbroadcastq	.LCPI2_4(%rip), %ymm8
	vpor	%ymm7, %ymm8, %ymm7
	vpsrlq	$32, %ymm4, %ymm4
	vpbroadcastq	.LCPI2_5(%rip), %ymm8
	vpor	%ymm4, %ymm8, %ymm4
	vbroadcastsd	.LCPI2_6(%rip), %ymm8
	vsubpd	%ymm8, %ymm4, %ymm4
	vaddpd	%ymm4, %ymm7, %ymm4
	vdivpd	%ymm0, %ymm4, %ymm0
	vpcmpeqd	%ymm4, %ymm4, %ymm4
	vpxor	%ymm4, %ymm5, %ymm4
	vbroadcastsd	.LCPI2_7(%rip), %ymm5
	vmulpd	%ymm5, %ymm0, %ymm0
	vdivpd	%ymm3, %ymm0, %ymm0
	vbroadcastsd	.LCPI2_8(%rip), %ymm3
	vminpd	%ymm3, %ymm0, %ymm0
	vmaxpd	%ymm6, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm3, %ymm3
	vmulpd	%ymm3, %ymm2, %ymm2
	vmulpd	%ymm0, %ymm1, %ymm0
	vaddpd	%ymm2, %ymm0, %ymm0
	vmaskmovpd	%ymm0, %ymm4, (%rcx)
	jmp	.LBB2_20
.LBB2_18:
	vandpd	.LCPI2_0(%rip), %xmm4, %xmm1
	vmovq	%rcx, %xmm3
	addq	$2, %rcx
	movq	$-1, %rdx
	cmovaeq	%rcx, %rdx
	vmovq	%rdx, %xmm4
	vpunpckldq	.LCPI2_9(%rip), %xmm4, %xmm4
	vsubpd	.LCPI2_10(%rip), %xmm4, %xmm4
	vpbroadcastq	%xmm3, %xmm3
	vmovdqa	.LCPI2_11(%rip), %xmm5
	vpxor	%xmm5, %xmm3, %xmm8
	vpaddq	.LCPI2_12(%rip), %xmm3, %xmm3
	vpxor	%xmm5, %xmm3, %xmm5
	vpcmpgtq	%xmm5, %xmm8, %xmm5
	vshufpd	$1, %xmm4, %xmm4, %xmm8
	vpor	%xmm5, %xmm3, %xmm3
	vpxor	%xmm5, %xmm5, %xmm5
	vpblendd	$10, %xmm5, %xmm3, %xmm5
	vpor	.LCPI2_13(%rip), %xmm5, %xmm5
	vaddpd	%xmm4, %xmm8, %xmm4
	vpsrlq	$32, %xmm3, %xmm3
	vpor	.LCPI2_14(%rip), %xmm3, %xmm3
	vsubpd	.LCPI2_15(%rip), %xmm3, %xmm3
	vaddpd	%xmm3, %xmm5, %xmm3
	vunpcklpd	%xmm4, %xmm2, %xmm2
	vinsertf128	$1, %xmm3, %ymm2, %ymm2
	vbroadcastsd	.LCPI2_8(%rip), %ymm3
	vunpcklpd	%xmm0, %xmm3, %xmm0
	vpermpd	$84, %ymm0, %ymm0
	vdivpd	%ymm0, %ymm2, %ymm0
	vmulpd	.LCPI2_16(%rip), %ymm0, %ymm0
	vbroadcastsd	%xmm1, %ymm1
	vdivpd	%ymm1, %ymm0, %ymm0
	vminpd	%ymm3, %ymm0, %ymm0
	vxorpd	%xmm1, %xmm1, %xmm1
	vmaxpd	%ymm1, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm3, %ymm1
	vbroadcastsd	%xmm7, %ymm2
	vmulpd	%ymm1, %ymm2, %ymm1
	vbroadcastsd	%xmm6, %ymm2
	vmulpd	%ymm0, %ymm2, %ymm0
	vaddpd	%ymm1, %ymm0, %ymm0
	jmp	.LBB2_19
.LBB2_11:
	vandpd	.LCPI2_0(%rip), %xmm10, %xmm2
	vbroadcastsd	%xmm1, %ymm1
	vbroadcastsd	%xmm2, %ymm2
	vbroadcastsd	%xmm8, %ymm3
	vbroadcastsd	%xmm0, %ymm0
	vmovq	%rdx, %xmm4
	vpbroadcastq	%xmm4, %ymm4
	leaq	-1(%rax), %rdx
	vmovq	%rdx, %xmm5
	vpbroadcastq	%xmm5, %ymm5
	vpbroadcastq	.LCPI2_1(%rip), %ymm6
	vpxor	%ymm6, %ymm5, %ymm5
	vpxor	%ymm6, %ymm4, %ymm7
	vpaddq	.LCPI2_3(%rip), %ymm4, %ymm4
	vpxor	%ymm6, %ymm4, %ymm6
	vpcmpgtq	%ymm6, %ymm7, %ymm6
	vpor	%ymm6, %ymm4, %ymm4
	vpxor	%xmm6, %xmm6, %xmm6
	vpblendd	$170, %ymm6, %ymm4, %ymm7
	vpbroadcastq	.LCPI2_4(%rip), %ymm8
	vpor	%ymm7, %ymm8, %ymm7
	vpsrlq	$32, %ymm4, %ymm4
	vpbroadcastq	.LCPI2_5(%rip), %ymm8
	vpor	%ymm4, %ymm8, %ymm4
	vbroadcastsd	.LCPI2_6(%rip), %ymm8
	vsubpd	%ymm8, %ymm4, %ymm4
	vmovdqa	.LCPI2_2(%rip), %ymm8
	vaddpd	%ymm4, %ymm7, %ymm4
	vdivpd	%ymm0, %ymm4, %ymm0
	vpcmpgtq	%ymm5, %ymm8, %ymm4
	vbroadcastsd	.LCPI2_7(%rip), %ymm5
	vmulpd	%ymm5, %ymm0, %ymm0
	vsubpd	%ymm3, %ymm0, %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vpcmpeqd	%ymm2, %ymm2, %ymm2
	vpxor	%ymm2, %ymm4, %ymm2
	vbroadcastsd	.LCPI2_8(%rip), %ymm3
	vminpd	%ymm3, %ymm0, %ymm0
	vmaxpd	%ymm6, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm3, %ymm0
	vmulpd	%ymm0, %ymm1, %ymm0
	vmaskmovpd	%ymm0, %ymm2, (%rcx)
	jmp	.LBB2_20
.LBB2_15:
	vandpd	.LCPI2_0(%rip), %xmm10, %xmm3
	vmovq	%rcx, %xmm4
	addq	$2, %rcx
	movq	$-1, %rdx
	cmovaeq	%rcx, %rdx
	vmovq	%rdx, %xmm5
	vpunpckldq	.LCPI2_9(%rip), %xmm5, %xmm5
	vsubpd	.LCPI2_10(%rip), %xmm5, %xmm5
	vpbroadcastq	%xmm4, %xmm4
	vmovdqa	.LCPI2_11(%rip), %xmm6
	vpxor	%xmm6, %xmm4, %xmm7
	vpaddq	.LCPI2_12(%rip), %xmm4, %xmm4
	vpxor	%xmm6, %xmm4, %xmm6
	vpcmpgtq	%xmm6, %xmm7, %xmm6
	vshufpd	$1, %xmm5, %xmm5, %xmm7
	vpor	%xmm6, %xmm4, %xmm4
	vpxor	%xmm6, %xmm6, %xmm6
	vpblendd	$10, %xmm6, %xmm4, %xmm6
	vpor	.LCPI2_13(%rip), %xmm6, %xmm6
	vaddpd	%xmm5, %xmm7, %xmm5
	vpsrlq	$32, %xmm4, %xmm4
	vpor	.LCPI2_14(%rip), %xmm4, %xmm4
	vsubpd	.LCPI2_15(%rip), %xmm4, %xmm4
	vaddpd	%xmm4, %xmm6, %xmm4
	vunpcklpd	%xmm5, %xmm2, %xmm2
	vinsertf128	$1, %xmm4, %ymm2, %ymm2
	vbroadcastsd	.LCPI2_8(%rip), %ymm4
	vunpcklpd	%xmm0, %xmm4, %xmm0
	vpermpd	$84, %ymm0, %ymm0
	vdivpd	%ymm0, %ymm2, %ymm0
	vmulpd	.LCPI2_16(%rip), %ymm0, %ymm0
	vbroadcastsd	%xmm8, %ymm2
	vsubpd	%ymm2, %ymm0, %ymm0
	vbroadcastsd	%xmm3, %ymm2
	vdivpd	%ymm2, %ymm0, %ymm0
	vminpd	%ymm4, %ymm0, %ymm0
	vxorpd	%xmm2, %xmm2, %xmm2
	vmaxpd	%ymm2, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm4, %ymm0
.LBB2_16:
	vbroadcastsd	%xmm1, %ymm1
	vmulpd	%ymm0, %ymm1, %ymm0
.LBB2_19:
	vmovupd	%ymm0, 112(%rdi)
	jmp	.LBB2_20
.LBB2_12:
	vandpd	.LCPI2_0(%rip), %xmm9, %xmm6
	vbroadcastsd	%xmm1, %ymm1
	vbroadcastsd	%xmm3, %ymm2
	vbroadcastsd	%xmm6, %ymm3
	vbroadcastsd	%xmm5, %ymm5
	vbroadcastsd	%xmm4, %ymm4
	vbroadcastsd	%xmm0, %ymm0
	vmovq	%rdx, %xmm6
	vpbroadcastq	%xmm6, %ymm6
	leaq	-1(%rax), %rdx
	vmovq	%rdx, %xmm7
	vpbroadcastq	.LCPI2_1(%rip), %ymm8
	vpbroadcastq	%xmm7, %ymm7
	vpxor	%ymm7, %ymm8, %ymm7
	vmovdqa	.LCPI2_2(%rip), %ymm9
	vpcmpgtq	%ymm7, %ymm9, %ymm7
	vpcmpeqd	%ymm9, %ymm9, %ymm9
	vpxor	%ymm7, %ymm9, %ymm7
	vpaddq	.LCPI2_3(%rip), %ymm6, %ymm9
	vpxor	%ymm6, %ymm8, %ymm6
	vpxor	%ymm8, %ymm9, %ymm8
	vpcmpgtq	%ymm8, %ymm6, %ymm6
	vpor	%ymm6, %ymm9, %ymm6
	vpxor	%xmm8, %xmm8, %xmm8
	vpblendd	$170, %ymm8, %ymm6, %ymm9
	vpbroadcastq	.LCPI2_4(%rip), %ymm10
	vpor	%ymm10, %ymm9, %ymm9
	vpsrlq	$32, %ymm6, %ymm6
	vpbroadcastq	.LCPI2_5(%rip), %ymm10
	vpor	%ymm6, %ymm10, %ymm6
	vbroadcastsd	.LCPI2_6(%rip), %ymm10
	vsubpd	%ymm10, %ymm6, %ymm6
	vaddpd	%ymm6, %ymm9, %ymm6
	vdivpd	%ymm0, %ymm6, %ymm0
	vbroadcastsd	.LCPI2_7(%rip), %ymm6
	vmulpd	%ymm6, %ymm0, %ymm0
	vsubpd	%ymm4, %ymm0, %ymm0
	vsubpd	%ymm5, %ymm0, %ymm0
	vdivpd	%ymm3, %ymm0, %ymm0
	vbroadcastsd	.LCPI2_8(%rip), %ymm3
	vminpd	%ymm3, %ymm0, %ymm0
	vmaxpd	%ymm8, %ymm0, %ymm0
	vsubpd	%ymm0, %ymm3, %ymm3
	vmulpd	%ymm0, %ymm2, %ymm0
	vaddpd	%ymm0, %ymm3, %ymm0
	vmulpd	%ymm0, %ymm1, %ymm0
	vmaskmovpd	%ymm0, %ymm7, (%rcx)
.LBB2_20:
	movb	$0, 162(%rdi)
	movb	%al, 163(%rdi)
	xorl	%eax, %eax
	xorl	%r9d, %r9d
.LBB2_21:
	vmovsd	112(%rdi,%rax,8), %xmm0
	vmovsd	%xmm0, 80(%rdi)
	incb	%r9b
	movb	%r9b, 162(%rdi)
.LBB2_22:
	vzeroupper
	retq
.Lfunc_end2:
