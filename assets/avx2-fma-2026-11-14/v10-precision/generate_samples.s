Envelope16generate_samples:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	testq	%rdx, %rdx
	je	.LBB3_1
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movabsq	$4611686018427387888, %rax
	xorl	%r13d, %r13d
	addq	$12, %rax
	movq	%rax, 8(%rsp)
	vmovq	.LCPI3_2(%rip), %xmm15
	vmovsd	.LCPI3_11(%rip), %xmm13
	vxorpd	%xmm14, %xmm14, %xmm14
	jmp	.LBB3_3
	.p2align	4
.LBB3_57:
	movq	16(%rsp), %r10
.LBB3_58:
	leaq	(%r15,%rax,8), %rbx
	subq	%rax, %r14
	addq	%rsi, %rdx
	movq	$-1, %rcx
	cmovbq	%rcx, %rdx
	movq	%rdx, 120(%r12)
	subq	%rsi, %r10
	movl	$0, %ecx
	cmovaeq	%r10, %rcx
	movq	%rcx, 104(%r12)
	addq	%rax, %r13
	vmovsd	(%r15,%rsi,8), %xmm0
	vmovsd	%xmm0, 80(%r12)
	movq	%r12, %rdi
	vzeroupper
	callq	*_RNvMs_NtCshdqI3XljXeF_19envelope_series_asm8envelopeNtB4_8Envelope13update_sample@GOTPCREL(%rip)
	movq	%rbx, %r15
	testq	%r14, %r14
	vmovq	.LCPI3_2(%rip), %xmm15
	vmovsd	.LCPI3_11(%rip), %xmm13
	vxorpd	%xmm14, %xmm14, %xmm14
	je	.LBB3_59
.LBB3_3:
	cmpb	$0, (%r12)
	je	.LBB3_4
	cmpb	$0, 130(%r12)
	jne	.LBB3_60
	cmpq	$0, 104(%r12)
	jne	.LBB3_9
	movq	%r12, %rdi
	callq	*_RNvMs_NtCshdqI3XljXeF_19envelope_series_asm8envelopeNtB4_8Envelope13refresh_value@GOTPCREL(%rip)
.LBB3_8:
	vxorpd	%xmm14, %xmm14, %xmm14
	vmovsd	.LCPI3_11(%rip), %xmm13
	vmovq	.LCPI3_2(%rip), %xmm15
.LBB3_9:
	vmovsd	80(%r12), %xmm0
	movzbl	128(%r12), %eax
	cmpb	$1, %al
	jne	.LBB3_11
	cmpq	$0, (%r12)
	je	.LBB3_11
	movq	104(%r12), %r10
	cmpq	%r10, %r14
	movq	%r10, %rax
	cmovbq	%r14, %rax
	cmpq	$1, %rax
	adcq	$0, %rax
	movq	120(%r12), %rdx
	vmovsd	%xmm0, (%r15)
	movzbl	129(%r12), %edi
	testl	%edi, %edi
	je	.LBB3_27
	leaq	-1(%rax), %rsi
	movq	%rsi, %r9
	movabsq	$1152921504606846972, %rcx
	andq	%rcx, %r9
	movq	%r10, 16(%rsp)
	je	.LBB3_26
	movq	%r13, 24(%rsp)
	leaq	8(%r15), %r10
	vmovsd	48(%r12), %xmm0
	vmovsd	24(%r12), %xmm2
	vmovsd	40(%r12), %xmm1
	vmovddup	.LCPI3_12(%rip), %xmm3
	vandpd	%xmm3, %xmm1, %xmm6
	vbroadcastsd	8(%r12), %ymm1
	vandpd	%xmm3, %xmm2, %xmm12
	vandpd	%xmm3, %xmm1, %xmm7
	vbroadcastsd	88(%r12), %ymm2
	vmovq	%rdx, %xmm3
	vpbroadcastq	%xmm3, %xmm3
	vmovddup	.LCPI3_11(%rip), %xmm4
	vunpcklpd	%xmm0, %xmm4, %xmm4
	vpermpd	$84, %ymm4, %ymm4
	vbroadcastsd	96(%r12), %ymm5
	vmovups	%ymm5, 64(%rsp)
	vbroadcastsd	%xmm6, %ymm5
	vmovupd	%ymm5, 32(%rsp)
	vbroadcastsd	%xmm7, %ymm7
	vbroadcastsd	56(%r12), %ymm8
	vbroadcastsd	112(%r12), %ymm9
	vbroadcastsd	16(%r12), %ymm10
	vbroadcastsd	32(%r12), %ymm11
	vbroadcastsd	%xmm12, %ymm12
	movq	$-3, %r13
	movq	$-2, %rcx
	xorl	%r8d, %r8d
	jmp	.LBB3_47
	.p2align	4
.LBB3_51:
	vmovq	%r11, %xmm5
	vpunpckldq	%xmm15, %xmm5, %xmm5
	vsubpd	.LCPI3_3(%rip), %xmm5, %xmm5
	vshufpd	$1, %xmm5, %xmm5, %xmm6
	vaddpd	%xmm5, %xmm6, %xmm5
	vmovq	%rbx, %xmm6
	vpbroadcastq	%xmm6, %xmm6
	vpaddq	%xmm3, %xmm6, %xmm6
	vmovdqa	.LCPI3_5(%rip), %xmm15
	vpxor	%xmm3, %xmm15, %xmm14
	vpaddq	.LCPI3_6(%rip), %xmm6, %xmm6
	vpxor	%xmm6, %xmm15, %xmm15
	vpcmpgtq	%xmm15, %xmm14, %xmm14
	vpor	%xmm6, %xmm14, %xmm6
	vpxor	%xmm14, %xmm14, %xmm14
	vpblendd	$10, %xmm14, %xmm6, %xmm14
	vpor	.LCPI3_7(%rip), %xmm14, %xmm14
	vpsrlq	$32, %xmm6, %xmm6
	vpor	.LCPI3_8(%rip), %xmm6, %xmm6
	vsubpd	.LCPI3_9(%rip), %xmm6, %xmm6
	vaddpd	%xmm6, %xmm14, %xmm6
	vunpcklpd	%xmm5, %xmm13, %xmm5
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vdivpd	%ymm4, %ymm5, %ymm5
	vmulpd	.LCPI3_10(%rip), %ymm5, %ymm5
	vdivpd	%ymm7, %ymm5, %ymm5
	vbroadcastsd	.LCPI3_11(%rip), %ymm6
	vminpd	%ymm6, %ymm5, %ymm5
	vxorpd	%xmm13, %xmm13, %xmm13
	vmaxpd	%ymm13, %ymm5, %ymm5
	vsubpd	%ymm5, %ymm6, %ymm6
	vmulpd	%ymm6, %ymm9, %ymm6
	vmulpd	%ymm5, %ymm8, %ymm5
	vaddpd	%ymm6, %ymm5, %ymm13
.LBB3_52:
	vmovupd	%ymm13, (%r10,%r8,8)
	addq	$4, %r8
	addq	$-4, %r13
	addq	$-4, %rcx
	cmpq	%r8, %r9
	vmovq	.LCPI3_2(%rip), %xmm15
	je	.LBB3_40
.LBB3_47:
	leaq	1(%r8), %rbx
	cmpq	%r13, %rdx
	movq	%r13, %r11
	cmovbq	%rdx, %r11
	addq	$2, %r11
	cmpq	%rcx, %rdx
	movq	%rcx, %rbp
	cmovbq	%rdx, %rbp
	leaq	1(%r8,%rbp), %rbp
	vmovq	%rbp, %xmm13
	vpunpckldq	%xmm15, %xmm13, %xmm13
	vsubpd	.LCPI3_3(%rip), %xmm13, %xmm13
	vshufpd	$1, %xmm13, %xmm13, %xmm14
	vaddsd	%xmm13, %xmm14, %xmm13
	vdivsd	%xmm0, %xmm13, %xmm13
	vmulsd	.LCPI3_4(%rip), %xmm13, %xmm13
	addq	%r8, %r11
	cmpl	$1, %edi
	je	.LBB3_51
	cmpl	$2, %edi
	jne	.LBB3_49
	vmovq	%r11, %xmm5
	vpunpckldq	%xmm15, %xmm5, %xmm5
	vsubpd	.LCPI3_3(%rip), %xmm5, %xmm5
	vshufpd	$1, %xmm5, %xmm5, %xmm6
	vaddpd	%xmm5, %xmm6, %xmm5
	vmovq	%rbx, %xmm6
	vpbroadcastq	%xmm6, %xmm6
	vpaddq	%xmm3, %xmm6, %xmm6
	vmovdqa	.LCPI3_5(%rip), %xmm15
	vpxor	%xmm3, %xmm15, %xmm14
	vpaddq	.LCPI3_6(%rip), %xmm6, %xmm6
	vpxor	%xmm6, %xmm15, %xmm15
	vpcmpgtq	%xmm15, %xmm14, %xmm14
	vpor	%xmm6, %xmm14, %xmm6
	vpxor	%xmm14, %xmm14, %xmm14
	vpblendd	$10, %xmm14, %xmm6, %xmm14
	vpor	.LCPI3_7(%rip), %xmm14, %xmm14
	vpsrlq	$32, %xmm6, %xmm6
	vpor	.LCPI3_8(%rip), %xmm6, %xmm6
	vsubpd	.LCPI3_9(%rip), %xmm6, %xmm6
	vaddpd	%xmm6, %xmm14, %xmm6
	vunpcklpd	%xmm5, %xmm13, %xmm5
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vdivpd	%ymm4, %ymm5, %ymm5
	vmulpd	.LCPI3_10(%rip), %ymm5, %ymm5
	vsubpd	%ymm1, %ymm5, %ymm5
	vsubpd	%ymm10, %ymm5, %ymm5
	vdivpd	%ymm12, %ymm5, %ymm5
	vbroadcastsd	.LCPI3_11(%rip), %ymm6
	vminpd	%ymm6, %ymm5, %ymm5
	vxorpd	%xmm13, %xmm13, %xmm13
	vmaxpd	%ymm13, %ymm5, %ymm5
	vsubpd	%ymm5, %ymm6, %ymm6
	vmulpd	%ymm5, %ymm11, %ymm5
	vaddpd	%ymm5, %ymm6, %ymm5
	vmulpd	%ymm5, %ymm2, %ymm13
	jmp	.LBB3_52
	.p2align	4
.LBB3_49:
	vmovq	%r11, %xmm14
	vpunpckldq	%xmm15, %xmm14, %xmm14
	vsubpd	.LCPI3_3(%rip), %xmm14, %xmm14
	vshufpd	$1, %xmm14, %xmm14, %xmm15
	vaddpd	%xmm14, %xmm15, %xmm14
	vmovq	%rbx, %xmm15
	vpbroadcastq	%xmm15, %xmm15
	vpaddq	%xmm3, %xmm15, %xmm15
	vmovdqa	.LCPI3_5(%rip), %xmm6
	vpxor	%xmm6, %xmm3, %xmm5
	vpaddq	.LCPI3_6(%rip), %xmm15, %xmm15
	vpxor	%xmm6, %xmm15, %xmm6
	vpcmpgtq	%xmm6, %xmm5, %xmm5
	vpor	%xmm5, %xmm15, %xmm5
	vpxor	%xmm6, %xmm6, %xmm6
	vpblendd	$10, %xmm6, %xmm5, %xmm6
	vpor	.LCPI3_7(%rip), %xmm6, %xmm6
	vpsrlq	$32, %xmm5, %xmm5
	vpor	.LCPI3_8(%rip), %xmm5, %xmm5
	vsubpd	.LCPI3_9(%rip), %xmm5, %xmm5
	vaddpd	%xmm5, %xmm6, %xmm5
	vunpcklpd	%xmm14, %xmm13, %xmm6
	vinsertf128	$1, %xmm5, %ymm6, %ymm5
	vdivpd	%ymm4, %ymm5, %ymm5
	vmulpd	.LCPI3_10(%rip), %ymm5, %ymm5
	vsubpd	64(%rsp), %ymm5, %ymm5
	vdivpd	32(%rsp), %ymm5, %ymm5
	vbroadcastsd	.LCPI3_11(%rip), %ymm6
	vminpd	%ymm6, %ymm5, %ymm5
	vxorpd	%xmm13, %xmm13, %xmm13
	vmaxpd	%ymm5, %ymm13, %ymm5
	vsubpd	%ymm5, %ymm6, %ymm5
	vmulpd	%ymm5, %ymm2, %ymm13
	jmp	.LBB3_52
	.p2align	4
.LBB3_40:
	incq	%r8
	movq	24(%rsp), %r13
	vmovsd	.LCPI3_11(%rip), %xmm13
	vxorpd	%xmm14, %xmm14, %xmm14
	leal	(,%rsi,8), %r10d
	andl	$24, %r10d
	jne	.LBB3_42
	jmp	.LBB3_57
	.p2align	4
.LBB3_27:
	leaq	-8(,%rax,8), %r8
	movq	%r15, %rsi
	cmpq	$24, %r8
	jb	.LBB3_37
	movq	%r8, %rdi
	shrq	$3, %rdi
	incq	%rdi
	cmpq	$120, %r8
	jae	.LBB3_30
	xorl	%r8d, %r8d
	jmp	.LBB3_34
	.p2align	4
.LBB3_26:
	movl	$1, %r8d
	leal	(,%rsi,8), %r10d
	andl	$24, %r10d
	je	.LBB3_57
.LBB3_42:
	leaq	(%r15,%r9,8), %r9
	addq	$8, %r9
	vmovsd	8(%r12), %xmm0
	vmovsd	16(%r12), %xmm1
	vmovsd	48(%r12), %xmm2
	vmovsd	88(%r12), %xmm3
	vmovsd	96(%r12), %xmm4
	vmovsd	40(%r12), %xmm5
	vmovddup	.LCPI3_12(%rip), %xmm9
	vandpd	%xmm5, %xmm9, %xmm5
	vmovsd	32(%r12), %xmm6
	vmovsd	24(%r12), %xmm7
	vandpd	%xmm7, %xmm9, %xmm7
	vmovsd	56(%r12), %xmm8
	vandpd	%xmm0, %xmm9, %xmm9
	vmovsd	112(%r12), %xmm10
	movq	%r8, %r11
	notq	%r11
	xorl	%ebp, %ebp
	jmp	.LBB3_43
	.p2align	4
.LBB3_54:
	vsubsd	%xmm4, %xmm11, %xmm11
	vdivsd	%xmm5, %xmm11, %xmm11
	vminsd	%xmm13, %xmm11, %xmm11
	vmaxsd	%xmm14, %xmm11, %xmm11
	vsubsd	%xmm11, %xmm13, %xmm11
.LBB3_55:
	vmulsd	%xmm3, %xmm11, %xmm11
.LBB3_56:
	vmovsd	%xmm11, (%r9,%rbp)
	incq	%r8
	addq	$8, %rbp
	decq	%r11
	cmpq	%rbp, %r10
	je	.LBB3_57
.LBB3_43:
	cmpq	%r11, %rdx
	movq	%r11, %rcx
	cmovbq	%rdx, %rcx
	addq	%r8, %rcx
	vmovq	%rcx, %xmm11
	vpunpckldq	%xmm15, %xmm11, %xmm11
	vsubpd	.LCPI3_3(%rip), %xmm11, %xmm11
	vshufpd	$1, %xmm11, %xmm11, %xmm12
	vaddsd	%xmm11, %xmm12, %xmm11
	vdivsd	%xmm2, %xmm11, %xmm11
	vmulsd	.LCPI3_4(%rip), %xmm11, %xmm11
	cmpl	$3, %edi
	je	.LBB3_54
	cmpl	$2, %edi
	jne	.LBB3_45
	vsubsd	%xmm0, %xmm11, %xmm11
	vsubsd	%xmm1, %xmm11, %xmm11
	vdivsd	%xmm7, %xmm11, %xmm11
	vminsd	%xmm13, %xmm11, %xmm11
	vmaxsd	%xmm14, %xmm11, %xmm11
	vsubsd	%xmm11, %xmm13, %xmm12
	vmulsd	%xmm6, %xmm11, %xmm11
	vaddsd	%xmm11, %xmm12, %xmm11
	jmp	.LBB3_55
	.p2align	4
.LBB3_45:
	vdivsd	%xmm9, %xmm11, %xmm11
	vminsd	%xmm13, %xmm11, %xmm11
	vmaxsd	%xmm14, %xmm11, %xmm11
	vsubsd	%xmm11, %xmm13, %xmm12
	vmulsd	%xmm10, %xmm12, %xmm12
	vmulsd	%xmm8, %xmm11, %xmm11
	vaddsd	%xmm12, %xmm11, %xmm11
	jmp	.LBB3_56
.LBB3_30:
	movq	%rdi, %r8
	movabsq	$4611686018427387888, %rcx
	andq	%rcx, %r8
	leaq	(%r15,%r8,8), %rsi
	vbroadcastsd	%xmm0, %ymm1
	xorl	%r9d, %r9d
	.p2align	4
.LBB3_31:
	vmovupd	%ymm1, (%r15,%r9,8)
	vmovupd	%ymm1, 32(%r15,%r9,8)
	vmovupd	%ymm1, 64(%r15,%r9,8)
	vmovupd	%ymm1, 96(%r15,%r9,8)
	addq	$16, %r9
	cmpq	%r9, %r8
	jne	.LBB3_31
	cmpq	%r8, %rdi
	je	.LBB3_39
	testb	$12, %dil
	je	.LBB3_37
.LBB3_34:
	movq	%rdi, %r9
	andq	8(%rsp), %r9
	leaq	(%r15,%r9,8), %rsi
	vbroadcastsd	%xmm0, %ymm1
	.p2align	4
.LBB3_35:
	vmovupd	%ymm1, (%r15,%r8,8)
	addq	$4, %r8
	cmpq	%r8, %r9
	jne	.LBB3_35
	cmpq	%r9, %rdi
	je	.LBB3_39
.LBB3_37:
	leaq	(%r15,%rax,8), %rdi
	.p2align	4
.LBB3_38:
	vmovsd	%xmm0, (%rsi)
	addq	$8, %rsi
	cmpq	%rdi, %rsi
	jne	.LBB3_38
.LBB3_39:
	leaq	-1(%rax), %rsi
	jmp	.LBB3_58
.LBB3_60:
	movq	%r12, %rdi
	callq	*_RNvMs_NtCshdqI3XljXeF_19envelope_series_asm8envelopeNtB4_8Envelope17apply_note_change@GOTPCREL(%rip)
	jmp	.LBB3_8
.LBB3_1:
	xorl	%r13d, %r13d
	jmp	.LBB3_59
.LBB3_4:
	movzbl	128(%r12), %eax
	vxorpd	%xmm0, %xmm0, %xmm0
.LBB3_11:
	leaq	-8(,%r14,8), %rsi
	movq	%r15, %rcx
	cmpq	$24, %rsi
	movabsq	$4611686018427387888, %rdi
	movq	8(%rsp), %r8
	jb	.LBB3_21
	movq	%rsi, %rdx
	shrq	$3, %rdx
	incq	%rdx
	cmpq	$120, %rsi
	jae	.LBB3_14
	xorl	%edi, %edi
	jmp	.LBB3_18
.LBB3_14:
	andq	%rdx, %rdi
	leaq	(%r15,%rdi,8), %rcx
	vbroadcastsd	%xmm0, %ymm1
	xorl	%esi, %esi
	.p2align	4
.LBB3_15:
	vmovupd	%ymm1, (%r15,%rsi,8)
	vmovupd	%ymm1, 32(%r15,%rsi,8)
	vmovupd	%ymm1, 64(%r15,%rsi,8)
	vmovupd	%ymm1, 96(%r15,%rsi,8)
	addq	$16, %rsi
	cmpq	%rsi, %rdi
	jne	.LBB3_15
	cmpq	%rdi, %rdx
	je	.LBB3_23
	testb	$12, %dl
	je	.LBB3_21
.LBB3_18:
	andq	%rdx, %r8
	leaq	(%r15,%r8,8), %rcx
	vbroadcastsd	%xmm0, %ymm1
	.p2align	4
.LBB3_19:
	vmovupd	%ymm1, (%r15,%rdi,8)
	addq	$4, %rdi
	cmpq	%rdi, %r8
	jne	.LBB3_19
	cmpq	%r8, %rdx
	je	.LBB3_23
.LBB3_21:
	leaq	(%r15,%r14,8), %rdx
	.p2align	4
.LBB3_22:
	vmovsd	%xmm0, (%rcx)
	addq	$8, %rcx
	cmpq	%rdx, %rcx
	jne	.LBB3_22
.LBB3_23:
	movzbl	%al, %eax
	imulq	%rax, %r14
	addq	%r14, %r13
.LBB3_59:
	movq	%r13, %rax
	addq	$104, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	vzeroupper
	retq
.Lfunc_end3:
