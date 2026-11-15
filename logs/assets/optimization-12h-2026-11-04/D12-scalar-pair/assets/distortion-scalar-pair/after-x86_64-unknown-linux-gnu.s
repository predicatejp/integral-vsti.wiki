call_hard:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	*_RINvMNtCs63WM30UpndT_31scalar_pair_current_probe_after10distortionNtB3_10Distortion19process_adaa_sampleKb0_EB5_@GOTPCREL(%rip)
	addsd	%xmm1, %xmm0
	popq	%rax
	.cfi_def_cfa_offset 8
	retq

call_soft:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	*_RINvMNtCs63WM30UpndT_31scalar_pair_current_probe_after10distortionNtB3_10Distortion19process_adaa_sampleKb1_EB5_@GOTPCREL(%rip)
	addsd	%xmm1, %xmm0
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
