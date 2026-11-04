call_hard:
.seh_proc call_hard
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, %rdx
	movsd	%xmm1, 56(%rsp)
	movsd	%xmm2, 64(%rsp)
	leaq	40(%rsp), %rcx
	leaq	56(%rsp), %r8
	callq	_RINvMNtCs6NZMDu48c3j_32scalar_pair_current_probe_before10distortionNtB3_10Distortion19process_adaa_sampleKb0_EB5_
	movsd	40(%rsp), %xmm0
	addsd	48(%rsp), %xmm0
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq

call_soft:
.seh_proc call_soft
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, %rdx
	movsd	%xmm1, 56(%rsp)
	movsd	%xmm2, 64(%rsp)
	leaq	40(%rsp), %rcx
	leaq	56(%rsp), %r8
	callq	_RINvMNtCs6NZMDu48c3j_32scalar_pair_current_probe_before10distortionNtB3_10Distortion19process_adaa_sampleKb1_EB5_
	movsd	40(%rsp), %xmm0
	addsd	48(%rsp), %xmm0
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
