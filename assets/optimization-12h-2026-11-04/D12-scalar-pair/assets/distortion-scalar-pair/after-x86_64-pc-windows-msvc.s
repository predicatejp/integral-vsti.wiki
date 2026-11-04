call_hard:
.seh_proc call_hard
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	_RINvMNtCs63WM30UpndT_31scalar_pair_current_probe_after10distortionNtB3_10Distortion19process_adaa_sampleKb0_EB5_
	addsd	%xmm1, %xmm0
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq

call_soft:
.seh_proc call_soft
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	_RINvMNtCs63WM30UpndT_31scalar_pair_current_probe_after10distortionNtB3_10Distortion19process_adaa_sampleKb1_EB5_
	addsd	%xmm1, %xmm0
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
