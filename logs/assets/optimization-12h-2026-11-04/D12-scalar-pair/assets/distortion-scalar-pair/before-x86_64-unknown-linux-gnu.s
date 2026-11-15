call_hard:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rsi
	movsd	%xmm0, 24(%rsp)
	movsd	%xmm1, 32(%rsp)
	leaq	8(%rsp), %rdi
	leaq	24(%rsp), %rdx
	movaps	%xmm2, %xmm0
	callq	*_RINvMNtCs6NZMDu48c3j_32scalar_pair_current_probe_before10distortionNtB3_10Distortion19process_adaa_sampleKb0_EB5_@GOTPCREL(%rip)
	movsd	8(%rsp), %xmm0
	addsd	16(%rsp), %xmm0
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq

call_soft:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rsi
	movsd	%xmm0, 24(%rsp)
	movsd	%xmm1, 32(%rsp)
	leaq	8(%rsp), %rdi
	leaq	24(%rsp), %rdx
	movaps	%xmm2, %xmm0
	callq	*_RINvMNtCs6NZMDu48c3j_32scalar_pair_current_probe_before10distortionNtB3_10Distortion19process_adaa_sampleKb1_EB5_@GOTPCREL(%rip)
	movsd	8(%rsp), %xmm0
	addsd	16(%rsp), %xmm0
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
