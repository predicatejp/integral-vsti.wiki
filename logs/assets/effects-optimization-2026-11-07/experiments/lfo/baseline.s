	.att_syntax
	.file	"inspect.53fca042c8191db5-cgu.0"
	.section	.text.unlikely._RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect,"ax",@progbits
	.prefalign	4, .Lfunc_end0, nop
	.type	_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect,@function
_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	subq	$24, %rsp
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	addq	%rdx, %rsi
	jb	.LBB0_1
	movq	%rdi, %rbx
	movq	(%rdi), %rax
	leaq	(%rax,%rax), %rcx
	cmpq	%rcx, %rsi
	cmovaq	%rsi, %rcx
	cmpq	$5, %rcx
	movl	$4, %r14d
	cmovaeq	%rcx, %r14
	movq	8(%rdi), %rdx
	movq	%rsp, %rdi
	movq	%rax, %rsi
	movq	%r14, %rcx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect
	cmpl	$1, (%rsp)
	je	.LBB0_3
	movq	8(%rsp), %rax
	movq	%rax, 8(%rbx)
	movq	%r14, (%rbx)
	addq	$24, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB0_1:
	.cfi_def_cfa_offset 48
	xorl	%edi, %edi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.LBB0_3:
	movq	8(%rsp), %rdi
	movq	16(%rsp), %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end0:
	.size	_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect, .Lfunc_end0-_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI1_0:
	.quad	0x43e0000000000000
.LCPI1_1:
	.quad	0x43efffffffffffff
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_2:
	.long	1127219200
	.long	1160773632
	.long	0
	.long	0
.LCPI1_3:
	.quad	0x4330000000000000
	.quad	0x4530000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample
	.prefalign	4, .Lfunc_end1, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample,@function
_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	cmpb	$0, 56(%rsi)
	je	.LBB1_1
	movq	16(%rsi), %rcx
	movq	64(%rsi), %rax
	cmpq	%rcx, %rax
	jae	.LBB1_12
	movq	8(%rsi), %r8
	movq	%rax, %r9
	shlq	$4, %r9
	movups	(%rdx), %xmm0
	movups	%xmm0, (%r8,%r9)
	movq	72(%rsi), %r9
	incq	%r9
	cmpq	%r9, %rcx
	cmovbq	%rcx, %r9
	movq	%r9, 72(%rsi)
	movsd	96(%rsi), %xmm4
	movsd	88(%rsi), %xmm0
	movsd	104(%rsi), %xmm2
	movapd	%xmm4, %xmm3
	mulsd	%xmm2, %xmm3
	addsd	%xmm0, %xmm3
	xorpd	%xmm5, %xmm5
	maxsd	%xmm5, %xmm3
	cvttsd2si	%xmm3, %r10
	movq	%r10, %r11
	movapd	%xmm3, %xmm1
	subsd	.LCPI1_0(%rip), %xmm1
	cvttsd2si	%xmm1, %rbx
	sarq	$63, %r11
	andq	%r11, %rbx
	orq	%r10, %rbx
	xorl	%r11d, %r11d
	ucomisd	%xmm5, %xmm3
	cmovaeq	%rbx, %r11
	ucomisd	.LCPI1_1(%rip), %xmm3
	movq	$-1, %r10
	cmovbeq	%r11, %r10
	movq	%r10, %xmm1
	punpckldq	.LCPI1_2(%rip), %xmm1
	decq	%rcx
	subpd	.LCPI1_3(%rip), %xmm1
	movapd	%xmm1, %xmm7
	unpckhpd	%xmm1, %xmm7
	addsd	%xmm1, %xmm7
	xorpd	%xmm6, %xmm6
	cmpq	%r9, %r10
	jae	.LBB1_5
	movq	%rax, %r11
	subq	%r10, %r11
	andq	%rcx, %r11
	shlq	$4, %r11
	movsd	(%r8,%r11), %xmm6
.LBB1_5:
	movsd	48(%rsi), %xmm1
	subsd	%xmm7, %xmm3
	incq	%r10
	cmpq	%r9, %r10
	jae	.LBB1_7
	movq	%rax, %r11
	subq	%r10, %r11
	andq	%rcx, %r11
	shlq	$4, %r11
	movsd	(%r8,%r11), %xmm5
.LBB1_7:
	subsd	%xmm6, %xmm5
	mulsd	%xmm5, %xmm3
	addsd	%xmm6, %xmm3
	movsd	(%rdx), %xmm5
	subsd	%xmm5, %xmm3
	mulsd	%xmm1, %xmm3
	addsd	%xmm5, %xmm3
	movsd	%xmm3, (%rdi)
	movsd	136(%rsi), %xmm6
	movsd	112(%rsi), %xmm3
	movsd	120(%rsi), %xmm5
	movapd	%xmm6, %xmm7
	mulsd	%xmm5, %xmm7
	addsd	%xmm7, %xmm2
	movsd	%xmm2, 104(%rsi)
	mulsd	%xmm3, %xmm4
	addsd	%xmm4, %xmm0
	xorpd	%xmm4, %xmm4
	maxsd	%xmm4, %xmm0
	cvttsd2si	%xmm0, %r10
	movq	%r10, %r11
	movapd	%xmm0, %xmm7
	subsd	.LCPI1_0(%rip), %xmm7
	cvttsd2si	%xmm7, %rbx
	sarq	$63, %r11
	andq	%r11, %rbx
	orq	%r10, %rbx
	xorl	%r11d, %r11d
	ucomisd	%xmm4, %xmm0
	cmovaeq	%rbx, %r11
	mulsd	%xmm6, %xmm2
	ucomisd	.LCPI1_1(%rip), %xmm0
	movq	$-1, %r10
	cmovbeq	%r11, %r10
	subsd	%xmm2, %xmm5
	movq	%r10, %xmm2
	punpckldq	.LCPI1_2(%rip), %xmm2
	movsd	%xmm5, 120(%rsi)
	subpd	.LCPI1_3(%rip), %xmm2
	movapd	%xmm2, %xmm5
	unpckhpd	%xmm2, %xmm5
	addsd	%xmm2, %xmm5
	xorpd	%xmm2, %xmm2
	cmpq	%r9, %r10
	jae	.LBB1_9
	movq	%rax, %r11
	subq	%r10, %r11
	andq	%rcx, %r11
	shlq	$4, %r11
	movsd	8(%r8,%r11), %xmm2
.LBB1_9:
	subsd	%xmm5, %xmm0
	incq	%r10
	cmpq	%r9, %r10
	jae	.LBB1_11
	movq	%rax, %r9
	subq	%r10, %r9
	andq	%rcx, %r9
	shlq	$4, %r9
	movsd	8(%r8,%r9), %xmm4
.LBB1_11:
	subsd	%xmm2, %xmm4
	mulsd	%xmm4, %xmm0
	addsd	%xmm2, %xmm0
	movsd	8(%rdx), %xmm2
	subsd	%xmm2, %xmm0
	mulsd	%xmm0, %xmm1
	addsd	%xmm2, %xmm1
	movsd	%xmm1, 8(%rdi)
	movsd	128(%rsi), %xmm0
	movsd	144(%rsi), %xmm1
	movapd	%xmm1, %xmm2
	mulsd	%xmm0, %xmm2
	addsd	%xmm2, %xmm3
	movsd	%xmm3, 112(%rsi)
	mulsd	%xmm1, %xmm3
	subsd	%xmm3, %xmm0
	movsd	%xmm0, 128(%rsi)
	incq	%rax
	andq	%rcx, %rax
	movq	%rax, 64(%rsi)
	movq	%rdi, %rax
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.LBB1_1:
	.cfi_def_cfa_offset 16
	movups	(%rdx), %xmm0
	movups	%xmm0, (%rdi)
	movq	%rdi, %rax
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.LBB1_12:
	.cfi_def_cfa_offset 16
	leaq	.Lanon.351bb9f16bd07bb549c566c58ed1af93.2(%rip), %rdx
	movq	%rax, %rdi
	movq	%rcx, %rsi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Lfunc_end1:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample, .Lfunc_end1-_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI2_0:
	.quad	0x3f50624dd2f1a9fc
	.quad	0x3f50624dd2f1a9fc
.LCPI2_3:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI2_1:
	.quad	0x400921fb54442d18
.LCPI2_2:
	.quad	0x3fea8f5c28f5c28f
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters
	.prefalign	4, .Lfunc_end2, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters,@function
_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	subq	$40, %rsp
	.cfi_def_cfa_offset 80
	.cfi_offset %rbx, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdi, %rbx
	movzbl	32(%rsi), %ebp
	movzbl	56(%rdi), %r14d
	movsd	24(%rdi), %xmm0
	movsd	(%rsi), %xmm1
	cmpb	%r14b, %bpl
	jne	.LBB2_5
	ucomisd	%xmm0, %xmm1
	jne	.LBB2_5
	jp	.LBB2_5
	movsd	8(%rsi), %xmm2
	ucomisd	32(%rbx), %xmm2
	jne	.LBB2_5
	jp	.LBB2_5
	movsd	16(%rsi), %xmm2
	ucomisd	40(%rbx), %xmm2
	jne	.LBB2_5
	jp	.LBB2_5
	movsd	24(%rsi), %xmm2
	ucomisd	48(%rbx), %xmm2
	jne	.LBB2_5
	jnp	.LBB2_11
.LBB2_5:
	leaq	24(%rbx), %rax
	movsd	32(%rbx), %xmm3
	movsd	40(%rbx), %xmm2
	movq	32(%rsi), %rcx
	movq	%rcx, 32(%rax)
	movupd	(%rsi), %xmm4
	movupd	16(%rsi), %xmm5
	movupd	%xmm5, 16(%rax)
	movupd	%xmm4, (%rax)
	ucomisd	%xmm0, %xmm1
	jne	.LBB2_12
	jp	.LBB2_12
	movsd	8(%rsi), %xmm0
	ucomisd	%xmm3, %xmm0
	jne	.LBB2_12
	jnp	.LBB2_7
.LBB2_12:
	movupd	24(%rbx), %xmm0
	movupd	80(%rbx), %xmm1
	unpcklpd	%xmm1, %xmm1
	mulpd	%xmm0, %xmm1
	mulpd	.LCPI2_0(%rip), %xmm1
	movupd	%xmm1, 88(%rbx)
.LBB2_7:
	movsd	16(%rsi), %xmm0
	ucomisd	%xmm2, %xmm0
	jne	.LBB2_8
	jnp	.LBB2_9
.LBB2_8:
	movsd	40(%rbx), %xmm0
	movupd	80(%rbx), %xmm2
	mulsd	.LCPI2_1(%rip), %xmm0
	movsd	.LCPI2_2(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm2
	divpd	%xmm2, %xmm0
	movapd	%xmm0, (%rsp)
	movq	sin@GOTPCREL(%rip), %r15
	callq	*%r15
	movapd	%xmm0, 16(%rsp)
	movapd	(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	*%r15
	movapd	16(%rsp), %xmm4
	unpcklpd	%xmm0, %xmm4
	movupd	152(%rbx), %xmm1
	movupd	168(%rbx), %xmm2
	movlpd	%xmm4, 152(%rbx)
	movapd	%xmm4, %xmm3
	movapd	%xmm4, %xmm7
	mulpd	%xmm4, %xmm3
	movapd	.LCPI2_3(%rip), %xmm4
	subpd	%xmm3, %xmm4
	sqrtpd	%xmm4, %xmm3
	movupd	120(%rbx), %xmm4
	movupd	104(%rbx), %xmm5
	movapd	%xmm1, %xmm6
	unpcklpd	%xmm2, %xmm6
	mulpd	%xmm5, %xmm6
	addpd	%xmm4, %xmm6
	unpckhpd	%xmm2, %xmm1
	divpd	%xmm1, %xmm6
	movapd	%xmm7, %xmm1
	addpd	%xmm7, %xmm1
	movupd	%xmm1, 136(%rbx)
	movapd	%xmm3, %xmm1
	unpcklpd	%xmm0, %xmm1
	movupd	%xmm1, 160(%rbx)
	movhpd	%xmm3, 176(%rbx)
	mulpd	%xmm3, %xmm6
	mulpd	%xmm5, %xmm7
	subpd	%xmm7, %xmm6
	movupd	%xmm6, 120(%rbx)
.LBB2_9:
	cmpb	%r14b, %bpl
	je	.LBB2_11
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 104(%rbx)
	movupd	%xmm0, 64(%rbx)
	movsd	160(%rbx), %xmm0
	movsd	%xmm0, 120(%rbx)
	movabsq	$-9223372036854775808, %rax
	xorq	176(%rbx), %rax
	movq	%rax, 128(%rbx)
.LBB2_11:
	addq	$40, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters, .Lfunc_end2-_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14set_parameters
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI3_0:
	.quad	0x40e5888000000000
	.quad	0x40e5888000000000
.LCPI3_1:
	.quad	0x3f50624dd2f1a9fc
	.quad	0x3f50624dd2f1a9fc
.LCPI3_4:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI3_5:
	.quad	0x8000000000000000
	.quad	0x8000000000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI3_2:
	.quad	0x400921fb54442d18
.LCPI3_3:
	.quad	0x3fea8f5c28f5c28f
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new
	.prefalign	4, .Lfunc_end3, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new,@function
_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rsi, %r14
	movq	%rdi, %rbx
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$32768, %edi
	movl	$8, %esi
	callq	*_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB3_2
	movsd	16(%r14), %xmm3
	movups	24(%r14), %xmm0
	movups	%xmm0, 48(%rbx)
	movq	$2048, (%rbx)
	movq	%rax, 8(%rbx)
	movq	$2048, 16(%rbx)
	movsd	%xmm3, 40(%rbx)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rbx)
	movabsq	$4676293871431319552, %rax
	movq	%rax, 80(%rbx)
	movupd	(%r14), %xmm1
	movapd	.LCPI3_0(%rip), %xmm2
	movupd	%xmm1, 24(%rbx)
	mulpd	%xmm2, %xmm1
	mulpd	.LCPI3_1(%rip), %xmm1
	movupd	%xmm1, 88(%rbx)
	movups	%xmm0, 104(%rbx)
	movapd	%xmm3, %xmm0
	mulsd	.LCPI3_2(%rip), %xmm0
	movsd	.LCPI3_3(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	unpcklpd	%xmm1, %xmm0
	divpd	%xmm2, %xmm0
	movapd	%xmm0, (%rsp)
	movq	sin@GOTPCREL(%rip), %r14
	callq	*%r14
	movapd	%xmm0, 16(%rsp)
	movapd	(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	*%r14
	movapd	16(%rsp), %xmm5
	movapd	%xmm5, %xmm1
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, %xmm2
	mulpd	%xmm1, %xmm2
	movapd	.LCPI3_4(%rip), %xmm3
	subpd	%xmm2, %xmm3
	sqrtpd	%xmm3, %xmm2
	movapd	.LCPI3_5(%rip), %xmm3
	movapd	%xmm1, %xmm4
	mulpd	%xmm3, %xmm4
	xorpd	%xmm2, %xmm3
	movsd	%xmm2, %xmm3
	addpd	%xmm4, %xmm3
	movupd	%xmm3, 120(%rbx)
	addpd	%xmm1, %xmm1
	movupd	%xmm1, 136(%rbx)
	movapd	%xmm5, %xmm1
	unpcklpd	%xmm2, %xmm1
	movupd	%xmm1, 152(%rbx)
	movsd	%xmm0, %xmm2
	movupd	%xmm2, 168(%rbx)
	movq	%rbx, %rax
	addq	$40, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB3_2:
	.cfi_def_cfa_offset 64
	movl	$8, %edi
	movl	$32768, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end3:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new, .Lfunc_end3-_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus3new
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI4_0:
	.quad	0x3fa70a3d70a3d70a
.LCPI4_1:
	.quad	0x4000000000000000
.LCPI4_2:
	.quad	0x40e5888000000000
.LCPI4_3:
	.quad	0x4130000000000000
.LCPI4_4:
	.quad	0x43e0000000000000
.LCPI4_5:
	.quad	0x43efffffffffffff
.LCPI4_7:
	.quad	0x400921fb54442d18
.LCPI4_8:
	.quad	0x3fea8f5c28f5c28f
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI4_6:
	.quad	0x3f50624dd2f1a9fc
	.quad	0x3f50624dd2f1a9fc
.LCPI4_9:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI4_10:
	.quad	0x8000000000000000
	.quad	0x8000000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare
	.prefalign	4, .Lfunc_end4, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare,@function
_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r13
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	subq	$80, %rsp
	.cfi_def_cfa_offset 128
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r13, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movdqa	%xmm0, %xmm1
	movdqa	%xmm0, (%rsp)
	movq	%rdi, %rbx
	movq	%xmm0, %r14
	movsd	.LCPI4_0(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	callq	*ceil@GOTPCREL(%rip)
	movapd	(%rsp), %xmm2
	shrq	$52, %r14
	andl	$2047, %r14d
	cmpl	$2047, %r14d
	setae	%cl
	xorl	%eax, %eax
	movsd	.LCPI4_2(%rip), %xmm1
	ucomisd	%xmm2, %xmm1
	ja	.LBB4_21
	testb	%cl, %cl
	jne	.LBB4_21
	addsd	.LCPI4_1(%rip), %xmm0
	ucomisd	.LCPI4_3(%rip), %xmm0
	ja	.LBB4_21
	cvttsd2si	%xmm0, %rax
	movq	%rax, %rcx
	sarq	$63, %rcx
	movapd	%xmm0, %xmm1
	subsd	.LCPI4_4(%rip), %xmm1
	cvttsd2si	%xmm1, %rdx
	andq	%rcx, %rdx
	orq	%rax, %rdx
	xorl	%eax, %eax
	xorpd	%xmm1, %xmm1
	ucomisd	%xmm1, %xmm0
	cmovbq	%rax, %rdx
	ucomisd	.LCPI4_5(%rip), %xmm0
	movq	$-1, %r13
	cmovaq	%r13, %rdx
	leaq	-1(%rdx), %rcx
	bsrq	%rcx, %rcx
	notl	%ecx
	shrq	%cl, %r13
	cmpq	$2, %rdx
	cmovbq	%rax, %r13
	cmpq	$1048575, %r13
	ja	.LBB4_21
	leaq	1(%r13), %r14
	movq	16(%rbx), %r12
	movq	%r14, %r15
	subq	%r12, %r15
	jbe	.LBB4_19
	movq	(%rbx), %rsi
	movq	%rsi, %rax
	subq	%r12, %rax
	cmpq	%rax, %r15
	ja	.LBB4_6
.LBB4_8:
	xorpd	%xmm0, %xmm0
	movapd	%xmm0, 16(%rsp)
	movq	(%rbx), %rax
	subq	%r12, %rax
	movq	%r12, %r14
	cmpq	%rax, %r15
	ja	.LBB4_9
.LBB4_10:
	movq	%r14, %rax
	shlq	$4, %rax
	addq	8(%rbx), %rax
	cmpq	$2, %r15
	jb	.LBB4_18
	movq	%r13, %rdx
	subq	%r12, %rdx
	movl	%edx, %ecx
	andl	$7, %ecx
	subq	%r13, %r12
	cmpq	$-8, %r12
	ja	.LBB4_15
	andq	$-8, %rdx
	xorpd	%xmm0, %xmm0
	.p2align	4
.LBB4_13:
	movupd	%xmm0, (%rax)
	movupd	%xmm0, 16(%rax)
	movupd	%xmm0, 32(%rax)
	movupd	%xmm0, 48(%rax)
	movupd	%xmm0, 64(%rax)
	movupd	%xmm0, 80(%rax)
	movupd	%xmm0, 96(%rax)
	movupd	%xmm0, 112(%rax)
	subq	$-128, %rax
	addq	$-8, %rdx
	jne	.LBB4_13
	testq	%rcx, %rcx
	je	.LBB4_17
.LBB4_15:
	xorpd	%xmm0, %xmm0
	.p2align	4
.LBB4_16:
	movupd	%xmm0, (%rax)
	addq	$16, %rax
	decq	%rcx
	jne	.LBB4_16
.LBB4_17:
	addq	%r15, %r14
	decq	%r14
.LBB4_18:
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, (%rax)
	incq	%r14
	jmp	.LBB4_20
.LBB4_19:
	xorpd	%xmm0, %xmm0
	movapd	%xmm0, 16(%rsp)
.LBB4_20:
	movq	%r14, 16(%rbx)
	movsd	%xmm2, 80(%rbx)
	movupd	24(%rbx), %xmm0
	unpcklpd	%xmm2, %xmm2
	mulpd	%xmm2, %xmm0
	mulpd	.LCPI4_6(%rip), %xmm0
	movupd	%xmm0, 88(%rbx)
	movsd	40(%rbx), %xmm0
	mulsd	.LCPI4_7(%rip), %xmm0
	movsd	.LCPI4_8(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	unpcklpd	%xmm1, %xmm0
	divpd	%xmm2, %xmm0
	movapd	%xmm0, 32(%rsp)
	movq	sin@GOTPCREL(%rip), %r14
	callq	*%r14
	movapd	%xmm0, (%rsp)
	movapd	32(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	*%r14
	movapd	(%rsp), %xmm4
	movapd	%xmm4, %xmm1
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, %xmm2
	mulpd	%xmm1, %xmm2
	movapd	.LCPI4_9(%rip), %xmm3
	subpd	%xmm2, %xmm3
	sqrtpd	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm4
	movupd	%xmm4, 152(%rbx)
	addpd	%xmm1, %xmm1
	movupd	%xmm1, 136(%rbx)
	shufpd	$2, %xmm2, %xmm0
	movupd	%xmm0, 168(%rbx)
	movapd	%xmm2, %xmm0
	unpckhpd	%xmm2, %xmm0
	xorpd	%xmm1, %xmm1
	movupd	%xmm1, 64(%rbx)
	movapd	16(%rsp), %xmm1
	xorpd	.LCPI4_10(%rip), %xmm0
	movupd	%xmm1, 104(%rbx)
	unpcklpd	%xmm0, %xmm2
	movupd	%xmm2, 120(%rbx)
	movb	$1, %al
.LBB4_21:
	addq	$80, %rsp
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.LBB4_6:
	.cfi_def_cfa_offset 128
	movq	8(%rbx), %rdx
	leaq	56(%rsp), %rdi
	movq	%r14, %rcx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect
	cmpb	$0, 56(%rsp)
	je	.LBB4_7
	xorl	%eax, %eax
	jmp	.LBB4_21
.LBB4_7:
	movq	64(%rsp), %rax
	movq	%rax, 8(%rbx)
	movq	%r14, (%rbx)
	movapd	(%rsp), %xmm2
	jmp	.LBB4_8
.LBB4_9:
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	%r15, %rdx
	callq	_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect
	movapd	(%rsp), %xmm2
	movq	16(%rbx), %r14
	jmp	.LBB4_10
.Lfunc_end4:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare, .Lfunc_end4-_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus7prepare
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI5_0:
	.quad	0x4092c00000000000
.LCPI5_1:
	.quad	0x400921fb54442d18
.LCPI5_2:
	.quad	0x3ff0000000000000
.LCPI5_3:
	.quad	0xbff0000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI5_4:
	.quad	0x3f90000000000000
	.quad	0x3f90000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample
	.prefalign	4, .Lfunc_end5, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample,@function
_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample:
	.cfi_startproc
	movq	%rdi, %rax
	cmpb	$0, 248(%rsi)
	je	.LBB5_8
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	cmpl	$0, 256(%rsi)
	je	.LBB5_3
	movupd	112(%rsi), %xmm8
	jmp	.LBB5_4
.LBB5_8:
	.cfi_def_cfa_offset 8
	.cfi_restore %rbx
	.cfi_restore %r14
	.cfi_restore %r15
	movups	(%rdx), %xmm0
	movups	%xmm0, (%rax)
	retq
.LBB5_3:
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movsd	216(%rsi), %xmm0
	mulsd	160(%rsi), %xmm0
	divsd	.LCPI5_0(%rip), %xmm0
	movq	%rax, %rbx
	movq	%rsi, %r14
	movq	%rdx, %r15
	callq	*exp2@GOTPCREL(%rip)
	mulsd	208(%r14), %xmm0
	mulsd	.LCPI5_1(%rip), %xmm0
	divsd	192(%r14), %xmm0
	callq	*tan@GOTPCREL(%rip)
	movq	%r15, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rax
	movsd	.LCPI5_2(%rip), %xmm1
	addsd	%xmm0, %xmm1
	sqrtsd	%xmm0, %xmm2
	addsd	%xmm2, %xmm2
	addsd	.LCPI5_3(%rip), %xmm0
	unpcklpd	%xmm2, %xmm0
	unpcklpd	%xmm1, %xmm1
	divpd	%xmm1, %xmm0
	movupd	%xmm0, 128(%r14)
	movupd	112(%r14), %xmm8
	subpd	%xmm8, %xmm0
	mulpd	.LCPI5_4(%rip), %xmm0
	movupd	%xmm0, 144(%r14)
	movl	$64, 256(%r14)
.LBB5_4:
	movupd	232(%rsi), %xmm9
	movapd	%xmm8, %xmm13
	unpckhpd	%xmm8, %xmm13
	movupd	(%rsi), %xmm10
	movupd	16(%rsi), %xmm7
	movupd	32(%rsi), %xmm3
	movupd	48(%rsi), %xmm2
	movapd	%xmm8, %xmm6
	mulsd	%xmm10, %xmm6
	movapd	%xmm13, %xmm1
	mulpd	%xmm10, %xmm1
	unpckhpd	%xmm10, %xmm10
	mulsd	%xmm8, %xmm10
	movupd	64(%rsi), %xmm4
	movapd	%xmm8, %xmm14
	mulsd	%xmm7, %xmm14
	movapd	%xmm13, %xmm12
	mulpd	%xmm7, %xmm12
	unpckhpd	%xmm7, %xmm7
	mulsd	%xmm8, %xmm7
	movapd	%xmm8, %xmm11
	mulsd	%xmm3, %xmm11
	movupd	80(%rsi), %xmm5
	movupd	(%rdx), %xmm0
	movapd	%xmm0, (%rsp)
	movupd	96(%rsi), %xmm15
	unpcklpd	%xmm9, %xmm9
	mulpd	%xmm15, %xmm9
	addpd	%xmm0, %xmm9
	movapd	%xmm13, %xmm15
	mulsd	%xmm9, %xmm15
	subsd	%xmm6, %xmm15
	movupd	240(%rsi), %xmm6
	movsd	%xmm15, (%rsi)
	movapd	%xmm13, %xmm15
	mulpd	%xmm3, %xmm15
	unpckhpd	%xmm3, %xmm3
	mulsd	%xmm8, %xmm3
	movapd	%xmm8, %xmm0
	unpcklpd	%xmm8, %xmm0
	movapd	%xmm0, %xmm8
	mulpd	%xmm9, %xmm8
	addpd	%xmm1, %xmm8
	unpckhpd	%xmm9, %xmm9
	mulsd	%xmm13, %xmm9
	subsd	%xmm10, %xmm9
	movsd	%xmm9, 8(%rsi)
	movapd	%xmm13, %xmm1
	mulsd	%xmm8, %xmm1
	subsd	%xmm14, %xmm1
	movsd	%xmm1, 16(%rsi)
	movapd	%xmm0, %xmm1
	mulpd	%xmm8, %xmm1
	addpd	%xmm12, %xmm1
	unpckhpd	%xmm8, %xmm8
	mulsd	%xmm13, %xmm8
	subsd	%xmm7, %xmm8
	movsd	%xmm8, 24(%rsi)
	movapd	%xmm13, %xmm7
	mulsd	%xmm1, %xmm7
	subsd	%xmm11, %xmm7
	movsd	%xmm7, 32(%rsi)
	movapd	%xmm0, %xmm7
	mulpd	%xmm1, %xmm7
	addpd	%xmm15, %xmm7
	movapd	%xmm0, %xmm8
	mulpd	%xmm2, %xmm8
	unpckhpd	%xmm1, %xmm1
	mulsd	%xmm13, %xmm1
	subsd	%xmm3, %xmm1
	movapd	%xmm0, %xmm3
	mulpd	%xmm4, %xmm3
	mulpd	%xmm13, %xmm2
	mulpd	%xmm13, %xmm4
	movsd	%xmm1, 40(%rsi)
	movapd	%xmm0, %xmm1
	mulpd	%xmm7, %xmm1
	addpd	%xmm2, %xmm1
	movapd	%xmm0, %xmm2
	mulpd	%xmm1, %xmm2
	addpd	%xmm4, %xmm2
	mulpd	%xmm13, %xmm7
	subpd	%xmm8, %xmm7
	mulpd	%xmm13, %xmm1
	subpd	%xmm3, %xmm1
	movupd	%xmm7, 48(%rsi)
	movupd	%xmm1, 64(%rsi)
	movapd	%xmm13, %xmm1
	mulpd	%xmm5, %xmm1
	mulpd	%xmm0, %xmm5
	mulpd	%xmm2, %xmm0
	addpd	%xmm1, %xmm0
	mulpd	%xmm13, %xmm2
	subpd	%xmm5, %xmm2
	movupd	%xmm2, 80(%rsi)
	movupd	%xmm0, 96(%rsi)
	movapd	(%rsp), %xmm1
	subpd	%xmm1, %xmm0
	unpcklpd	%xmm6, %xmm6
	mulpd	%xmm0, %xmm6
	addpd	%xmm1, %xmm6
	movsd	200(%rsi), %xmm0
	movsd	168(%rsi), %xmm1
	movapd	%xmm0, %xmm2
	mulsd	%xmm1, %xmm2
	addsd	160(%rsi), %xmm2
	movupd	%xmm6, (%rax)
	movsd	%xmm2, 160(%rsi)
	mulsd	%xmm0, %xmm2
	subsd	%xmm2, %xmm1
	movsd	%xmm1, 168(%rsi)
	addl	$-1, 256(%rsi)
	leaq	16(%rsp), %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	.cfi_restore %rbx
	.cfi_restore %r14
	.cfi_restore %r15
	je	.LBB5_5
	movupd	112(%rsi), %xmm1
	movupd	144(%rsi), %xmm0
	addpd	%xmm1, %xmm0
	movupd	%xmm0, 112(%rsi)
	retq
.LBB5_5:
	movups	128(%rsi), %xmm0
	movups	%xmm0, 112(%rsi)
	retq
.Lfunc_end5:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample, .Lfunc_end5-_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI6_0:
	.quad	0x400921fb54442d18
.LCPI6_1:
	.quad	0x3ff0000000000000
.LCPI6_2:
	.quad	0x4092c00000000000
.LCPI6_3:
	.quad	0xbff0000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters
	.prefalign	4, .Lfunc_end6, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters,@function
_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %rbp, -16
	movq	%rsi, %r14
	movq	%rdi, %rbx
	movzbl	248(%rdi), %ebp
	movsd	224(%rdi), %xmm0
	movups	(%rsi), %xmm1
	movupd	16(%rsi), %xmm2
	movups	32(%rsi), %xmm3
	movups	%xmm3, 240(%rdi)
	movupd	%xmm2, 224(%rdi)
	movups	%xmm1, 208(%rdi)
	movsd	16(%rsi), %xmm1
	ucomisd	%xmm0, %xmm1
	jne	.LBB6_1
	jnp	.LBB6_2
.LBB6_1:
	movsd	160(%rbx), %xmm2
	movsd	%xmm2, 8(%rsp)
	movsd	176(%rbx), %xmm1
	movsd	224(%rbx), %xmm0
	mulsd	.LCPI6_0(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	addsd	168(%rbx), %xmm1
	unpcklpd	%xmm0, %xmm1
	movupd	184(%rbx), %xmm0
	divpd	%xmm0, %xmm1
	movapd	%xmm1, 16(%rsp)
	movapd	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	callq	*sin@GOTPCREL(%rip)
	movapd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	movsd	%xmm1, 200(%rbx)
	movsd	%xmm0, 176(%rbx)
	movsd	8(%rsp), %xmm2
	mulsd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm0
	movsd	.LCPI6_1(%rip), %xmm1
	subsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm1, %xmm0
	movsd	%xmm0, 184(%rbx)
	movapd	16(%rsp), %xmm1
	mulsd	%xmm0, %xmm1
	subsd	%xmm2, %xmm1
	movsd	%xmm1, 168(%rbx)
.LBB6_2:
	cmpb	%bpl, 40(%r14)
	je	.LBB6_4
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 96(%rbx)
	movupd	%xmm0, 80(%rbx)
	movupd	%xmm0, 64(%rbx)
	movupd	%xmm0, 48(%rbx)
	movupd	%xmm0, 32(%rbx)
	movupd	%xmm0, 16(%rbx)
	movupd	%xmm0, (%rbx)
	movhpd	184(%rbx), %xmm0
	movupd	%xmm0, 160(%rbx)
	xorpd	%xmm0, %xmm0
	mulsd	216(%rbx), %xmm0
	divsd	.LCPI6_2(%rip), %xmm0
	callq	*exp2@GOTPCREL(%rip)
	mulsd	208(%rbx), %xmm0
	mulsd	.LCPI6_0(%rip), %xmm0
	divsd	192(%rbx), %xmm0
	callq	*tan@GOTPCREL(%rip)
	movsd	.LCPI6_1(%rip), %xmm1
	addsd	%xmm0, %xmm1
	xorps	%xmm2, %xmm2
	sqrtsd	%xmm0, %xmm2
	addsd	.LCPI6_3(%rip), %xmm0
	addsd	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm0
	unpcklpd	%xmm1, %xmm1
	divpd	%xmm1, %xmm0
	movupd	%xmm0, 112(%rbx)
	movupd	%xmm0, 128(%rbx)
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 144(%rbx)
	movl	$0, 256(%rbx)
.LBB6_4:
	addq	$32, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end6:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters, .Lfunc_end6-_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14set_parameters
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI7_0:
	.quad	0x400921fb54442d18
.LCPI7_2:
	.quad	0x3ff0000000000000
.LCPI7_3:
	.quad	0x40e5888000000000
.LCPI7_4:
	.quad	0xbff0000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI7_1:
	.quad	0x40e5888000000000
	.quad	0x4092c00000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new
	.prefalign	4, .Lfunc_end7, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new,@function
_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$80, %rsp
	.cfi_def_cfa_offset 96
	.cfi_offset %rbx, -16
	movq	%rdi, %rbx
	movsd	16(%rsi), %xmm1
	movapd	%xmm1, 64(%rsp)
	movq	40(%rsi), %rax
	movq	%rax, 248(%rdi)
	movups	24(%rsi), %xmm0
	movups	%xmm0, 232(%rdi)
	movupd	(%rsi), %xmm2
	movapd	%xmm2, 32(%rsp)
	movsd	%xmm1, %xmm2
	movsd	.LCPI7_0(%rip), %xmm0
	mulpd	%xmm2, %xmm0
	divpd	.LCPI7_1(%rip), %xmm0
	movapd	%xmm0, 48(%rsp)
	callq	*sin@GOTPCREL(%rip)
	movsd	%xmm0, 16(%rsp)
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	movsd	.LCPI7_2(%rip), %xmm1
	subsd	%xmm2, %xmm1
	sqrtsd	%xmm1, %xmm1
	movsd	%xmm1, 8(%rsp)
	movapd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	movsd	%xmm1, 24(%rsp)
	movapd	48(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	*exp2@GOTPCREL(%rip)
	mulsd	32(%rsp), %xmm0
	mulsd	.LCPI7_0(%rip), %xmm0
	divsd	.LCPI7_3(%rip), %xmm0
	callq	*tan@GOTPCREL(%rip)
	movsd	.LCPI7_2(%rip), %xmm3
	addsd	%xmm0, %xmm3
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm0, %xmm1
	xorpd	%xmm2, %xmm2
	movupd	%xmm2, (%rbx)
	movupd	%xmm2, 16(%rbx)
	movupd	%xmm2, 32(%rbx)
	movupd	%xmm2, 48(%rbx)
	movupd	%xmm2, 64(%rbx)
	movupd	%xmm2, 80(%rbx)
	movupd	%xmm2, 96(%rbx)
	addsd	%xmm1, %xmm1
	addsd	.LCPI7_4(%rip), %xmm0
	unpcklpd	%xmm1, %xmm0
	movapd	%xmm3, %xmm1
	unpcklpd	%xmm3, %xmm1
	divpd	%xmm1, %xmm0
	movupd	%xmm0, 112(%rbx)
	movupd	%xmm0, 128(%rbx)
	movupd	%xmm2, 144(%rbx)
	movq	$0, 160(%rbx)
	movsd	8(%rsp), %xmm0
	movsd	%xmm0, 168(%rbx)
	movsd	16(%rsp), %xmm1
	movsd	%xmm1, 176(%rbx)
	movsd	%xmm0, 184(%rbx)
	movabsq	$4676293871431319552, %rax
	movq	%rax, 192(%rbx)
	movsd	24(%rsp), %xmm0
	movsd	%xmm0, 200(%rbx)
	movaps	32(%rsp), %xmm0
	movups	%xmm0, 208(%rbx)
	movaps	64(%rsp), %xmm0
	movsd	%xmm0, 224(%rbx)
	movl	$0, 256(%rbx)
	movq	%rbx, %rax
	addq	$80, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end7:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new, .Lfunc_end7-_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser3new
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI8_0:
	.quad	0x4092c00000000000
.LCPI8_1:
	.quad	0x400921fb54442d18
.LCPI8_2:
	.quad	0x3ff0000000000000
.LCPI8_3:
	.quad	0xbff0000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset
	.prefalign	4, .Lfunc_end8, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset,@function
_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	movq	%rdi, %rbx
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 96(%rdi)
	movupd	%xmm0, 80(%rdi)
	movupd	%xmm0, 64(%rdi)
	movupd	%xmm0, 48(%rdi)
	movupd	%xmm0, 32(%rdi)
	movupd	%xmm0, 16(%rdi)
	movupd	%xmm0, (%rdi)
	movhpd	184(%rdi), %xmm0
	movupd	%xmm0, 160(%rdi)
	xorpd	%xmm0, %xmm0
	mulsd	216(%rdi), %xmm0
	divsd	.LCPI8_0(%rip), %xmm0
	callq	*exp2@GOTPCREL(%rip)
	mulsd	208(%rbx), %xmm0
	mulsd	.LCPI8_1(%rip), %xmm0
	divsd	192(%rbx), %xmm0
	callq	*tan@GOTPCREL(%rip)
	movsd	.LCPI8_2(%rip), %xmm1
	addsd	%xmm0, %xmm1
	sqrtsd	%xmm0, %xmm2
	addsd	.LCPI8_3(%rip), %xmm0
	addsd	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm0
	unpcklpd	%xmm1, %xmm1
	divpd	%xmm1, %xmm0
	movupd	%xmm0, 112(%rbx)
	movupd	%xmm0, 128(%rbx)
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 144(%rbx)
	movl	$0, 256(%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end8:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset, .Lfunc_end8-_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser5reset
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI9_0:
	.quad	0x40e5888000000000
.LCPI9_1:
	.quad	0x400921fb54442d18
.LCPI9_3:
	.quad	0x3ff0000000000000
.LCPI9_4:
	.quad	0xbff0000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI9_2:
	.quad	0x4092c00000000000
	.zero	8
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare
	.prefalign	4, .Lfunc_end9, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare,@function
_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movdqa	%xmm0, %xmm1
	movq	%xmm0, %rax
	shrq	$52, %rax
	andl	$2047, %eax
	cmpl	$2047, %eax
	setb	%al
	movsd	.LCPI9_0(%rip), %xmm0
	ucomisd	%xmm1, %xmm0
	setbe	%bl
	andb	%al, %bl
	cmpb	$1, %bl
	jne	.LBB9_2
	movsd	%xmm1, 192(%rdi)
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, (%rdi)
	movupd	%xmm0, 16(%rdi)
	movupd	%xmm0, 32(%rdi)
	movupd	%xmm0, 48(%rdi)
	movupd	%xmm0, 64(%rdi)
	movupd	%xmm0, 80(%rdi)
	movupd	%xmm0, 96(%rdi)
	movq	$0, 160(%rdi)
	movupd	216(%rdi), %xmm0
	movsd	.LCPI9_1(%rip), %xmm2
	xorpd	%xmm3, %xmm3
	unpcklpd	%xmm2, %xmm3
	mulpd	%xmm0, %xmm3
	movapd	.LCPI9_2(%rip), %xmm0
	unpcklpd	%xmm1, %xmm0
	divpd	%xmm0, %xmm3
	movapd	%xmm3, (%rsp)
	movapd	%xmm3, %xmm0
	unpckhpd	%xmm3, %xmm0
	movq	%rdi, %r14
	movaps	%xmm1, 16(%rsp)
	callq	*sin@GOTPCREL(%rip)
	movapd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	movsd	%xmm1, 200(%r14)
	movsd	%xmm0, 176(%r14)
	mulsd	%xmm0, %xmm0
	movsd	.LCPI9_3(%rip), %xmm1
	subsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm1, %xmm0
	movsd	%xmm0, 184(%r14)
	movsd	%xmm0, 168(%r14)
	movapd	(%rsp), %xmm0
	callq	*exp2@GOTPCREL(%rip)
	mulsd	208(%r14), %xmm0
	movsd	.LCPI9_1(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	divsd	16(%rsp), %xmm0
	callq	*tan@GOTPCREL(%rip)
	movsd	.LCPI9_3(%rip), %xmm2
	addsd	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm0, %xmm1
	addsd	.LCPI9_4(%rip), %xmm0
	addsd	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm2
	divpd	%xmm2, %xmm0
	movupd	%xmm0, 112(%r14)
	movupd	%xmm0, 128(%r14)
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, 144(%r14)
	movl	$0, 256(%r14)
.LBB9_2:
	movl	%ebx, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end9:
	.size	_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare, .Lfunc_end9-_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser7prepare
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI10_0:
	.quad	0x43e0000000000000
.LCPI10_1:
	.quad	0x43efffffffffffff
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI10_2:
	.long	1127219200
	.long	1160773632
	.long	0
	.long	0
.LCPI10_3:
	.quad	0x4330000000000000
	.quad	0x4530000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample
	.prefalign	4, .Lfunc_end10, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample,@function
_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	cmpb	$0, 64(%rsi)
	je	.LBB10_1
	movq	16(%rsi), %rcx
	movq	72(%rsi), %rax
	cmpq	%rcx, %rax
	jae	.LBB10_8
	movq	8(%rsi), %r9
	movq	%rax, %r8
	shlq	$4, %r8
	movups	(%rdx), %xmm0
	movups	%xmm0, (%r9,%r8)
	movq	80(%rsi), %r10
	incq	%r10
	cmpq	%r10, %rcx
	cmovbq	%rcx, %r10
	movq	%r10, 80(%rsi)
	movsd	112(%rsi), %xmm0
	movsd	104(%rsi), %xmm1
	mulsd	%xmm0, %xmm1
	addsd	96(%rsi), %xmm1
	cvttsd2si	%xmm1, %r11
	movq	%r11, %rbx
	sarq	$63, %rbx
	movapd	%xmm1, %xmm2
	subsd	.LCPI10_0(%rip), %xmm2
	cvttsd2si	%xmm2, %r14
	andq	%rbx, %r14
	orq	%r11, %r14
	xorl	%ebx, %ebx
	xorpd	%xmm2, %xmm2
	ucomisd	%xmm2, %xmm1
	cmovaeq	%r14, %rbx
	ucomisd	.LCPI10_1(%rip), %xmm1
	movq	$-1, %r11
	cmovbeq	%rbx, %r11
	decq	%rcx
	movq	%r11, %xmm2
	punpckldq	.LCPI10_2(%rip), %xmm2
	subpd	.LCPI10_3(%rip), %xmm2
	movapd	%xmm2, %xmm4
	unpckhpd	%xmm2, %xmm4
	addsd	%xmm2, %xmm4
	xorpd	%xmm3, %xmm3
	xorpd	%xmm2, %xmm2
	cmpq	%r10, %r11
	jae	.LBB10_5
	movq	%rax, %rbx
	subq	%r11, %rbx
	andq	%rcx, %rbx
	shlq	$4, %rbx
	movupd	(%r9,%rbx), %xmm2
.LBB10_5:
	addq	%r9, %r8
	subsd	%xmm4, %xmm1
	incq	%r11
	cmpq	%r10, %r11
	jae	.LBB10_6
	movq	%rax, %r10
	subq	%r11, %r10
	andq	%rcx, %r10
	shlq	$4, %r10
	movupd	(%r9,%r10), %xmm3
.LBB10_6:
	subpd	%xmm2, %xmm3
	movupd	48(%rsi), %xmm4
	movupd	56(%rsi), %xmm5
	movupd	(%rdx), %xmm6
	unpcklpd	%xmm1, %xmm1
	mulpd	%xmm3, %xmm1
	addpd	%xmm2, %xmm1
	unpcklpd	%xmm4, %xmm4
	mulpd	%xmm1, %xmm4
	addpd	%xmm6, %xmm4
	movupd	%xmm4, (%r8)
	subpd	%xmm6, %xmm1
	unpcklpd	%xmm5, %xmm5
	mulpd	%xmm1, %xmm5
	addpd	%xmm6, %xmm5
	movupd	%xmm5, (%rdi)
	movsd	120(%rsi), %xmm1
	movsd	128(%rsi), %xmm2
	movapd	%xmm2, %xmm3
	mulsd	%xmm1, %xmm3
	addsd	%xmm3, %xmm0
	movsd	%xmm0, 112(%rsi)
	mulsd	%xmm2, %xmm0
	subsd	%xmm0, %xmm1
	movsd	%xmm1, 120(%rsi)
	incq	%rax
	andq	%rcx, %rax
	movq	%rax, 72(%rsi)
	jmp	.LBB10_2
.LBB10_1:
	movupd	(%rdx), %xmm0
	movupd	%xmm0, (%rdi)
.LBB10_2:
	movq	%rdi, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB10_8:
	.cfi_def_cfa_offset 32
	leaq	.Lanon.351bb9f16bd07bb549c566c58ed1af93.3(%rip), %rdx
	movq	%rax, %rdi
	movq	%rcx, %rsi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Lfunc_end10:
	.size	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample, .Lfunc_end10-_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI11_0:
	.quad	0x40e5888000000000
	.quad	0x40e5888000000000
.LCPI11_1:
	.quad	0x3f50624dd2f1a9fc
	.quad	0x3f50624dd2f1a9fc
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI11_2:
	.quad	0x400921fb54442d18
.LCPI11_3:
	.quad	0x40e5888000000000
.LCPI11_4:
	.quad	0x3ff0000000000000
.LCPI11_5:
	.quad	0x8000000000000000
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new
	.prefalign	4, .Lfunc_end11, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new,@function
_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rsi, %r14
	movq	%rdi, %rbx
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$8192, %edi
	movl	$8, %esi
	callq	*_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB11_2
	movq	$512, (%rbx)
	movq	%rax, 8(%rbx)
	movq	$512, 16(%rbx)
	movupd	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	32(%r14), %xmm2
	movups	%xmm1, 40(%rbx)
	movupd	%xmm0, 24(%rbx)
	movups	%xmm2, 56(%rbx)
	xorps	%xmm1, %xmm1
	movups	%xmm1, 72(%rbx)
	movabsq	$4676293871431319552, %rax
	movq	%rax, 88(%rbx)
	movq	$0, 112(%rbx)
	mulpd	.LCPI11_0(%rip), %xmm0
	mulpd	.LCPI11_1(%rip), %xmm0
	movupd	%xmm0, 96(%rbx)
	movsd	40(%rbx), %xmm0
	mulsd	.LCPI11_2(%rip), %xmm0
	divsd	.LCPI11_3(%rip), %xmm0
	callq	*sin@GOTPCREL(%rip)
	movapd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm1
	movsd	.LCPI11_4(%rip), %xmm2
	subsd	%xmm1, %xmm2
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm2, %xmm1
	movapd	%xmm0, %xmm2
	addsd	%xmm0, %xmm2
	movsd	%xmm2, 128(%rbx)
	movsd	%xmm0, 136(%rbx)
	mulsd	.LCPI11_5(%rip), %xmm0
	movsd	%xmm1, 144(%rbx)
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 120(%rbx)
	movq	%rbx, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB11_2:
	.cfi_def_cfa_offset 32
	movl	$8, %edi
	movl	$8192, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end11:
	.size	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new, .Lfunc_end11-_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger3new
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI12_0:
	.quad	0x3f866cf41f212d77
.LCPI12_1:
	.quad	0x4000000000000000
.LCPI12_2:
	.quad	0x40e5888000000000
.LCPI12_3:
	.quad	0x4130000000000000
.LCPI12_4:
	.quad	0x43e0000000000000
.LCPI12_5:
	.quad	0x43efffffffffffff
.LCPI12_7:
	.quad	0x400921fb54442d18
.LCPI12_8:
	.quad	0x3ff0000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI12_6:
	.quad	0x3f50624dd2f1a9fc
	.quad	0x3f50624dd2f1a9fc
	.section	.text._RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare,"ax",@progbits
	.globl	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare
	.prefalign	4, .Lfunc_end12, nop
	.type	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare,@function
_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r13
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	subq	$48, %rsp
	.cfi_def_cfa_offset 96
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r13, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movdqa	%xmm0, %xmm1
	movdqa	%xmm0, (%rsp)
	movq	%rdi, %rbx
	movq	%xmm0, %r14
	movsd	.LCPI12_0(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	callq	*ceil@GOTPCREL(%rip)
	movapd	(%rsp), %xmm2
	shrq	$52, %r14
	andl	$2047, %r14d
	cmpl	$2047, %r14d
	setae	%cl
	xorl	%eax, %eax
	movsd	.LCPI12_2(%rip), %xmm1
	ucomisd	%xmm2, %xmm1
	ja	.LBB12_20
	testb	%cl, %cl
	jne	.LBB12_20
	addsd	.LCPI12_1(%rip), %xmm0
	ucomisd	.LCPI12_3(%rip), %xmm0
	ja	.LBB12_20
	cvttsd2si	%xmm0, %rax
	movq	%rax, %rcx
	sarq	$63, %rcx
	movapd	%xmm0, %xmm1
	subsd	.LCPI12_4(%rip), %xmm1
	cvttsd2si	%xmm1, %rdx
	andq	%rcx, %rdx
	orq	%rax, %rdx
	xorl	%eax, %eax
	xorpd	%xmm1, %xmm1
	ucomisd	%xmm1, %xmm0
	cmovbq	%rax, %rdx
	ucomisd	.LCPI12_5(%rip), %xmm0
	movq	$-1, %r13
	cmovaq	%r13, %rdx
	leaq	-1(%rdx), %rcx
	bsrq	%rcx, %rcx
	notl	%ecx
	shrq	%cl, %r13
	cmpq	$2, %rdx
	cmovbq	%rax, %r13
	cmpq	$1048575, %r13
	ja	.LBB12_20
	leaq	1(%r13), %r14
	movq	16(%rbx), %r12
	movq	%r14, %r15
	subq	%r12, %r15
	jbe	.LBB12_19
	movq	(%rbx), %rsi
	movq	%rsi, %rax
	subq	%r12, %rax
	cmpq	%rax, %r15
	ja	.LBB12_6
.LBB12_8:
	movq	(%rbx), %rax
	subq	%r12, %rax
	movq	%r12, %r14
	cmpq	%rax, %r15
	ja	.LBB12_9
.LBB12_10:
	movq	%r14, %rax
	shlq	$4, %rax
	addq	8(%rbx), %rax
	cmpq	$2, %r15
	jb	.LBB12_18
	movq	%r13, %rdx
	subq	%r12, %rdx
	movl	%edx, %ecx
	andl	$7, %ecx
	subq	%r13, %r12
	cmpq	$-8, %r12
	ja	.LBB12_15
	andq	$-8, %rdx
	xorpd	%xmm0, %xmm0
	.p2align	4
.LBB12_13:
	movupd	%xmm0, (%rax)
	movupd	%xmm0, 16(%rax)
	movupd	%xmm0, 32(%rax)
	movupd	%xmm0, 48(%rax)
	movupd	%xmm0, 64(%rax)
	movupd	%xmm0, 80(%rax)
	movupd	%xmm0, 96(%rax)
	movupd	%xmm0, 112(%rax)
	subq	$-128, %rax
	addq	$-8, %rdx
	jne	.LBB12_13
	testq	%rcx, %rcx
	je	.LBB12_17
.LBB12_15:
	xorpd	%xmm0, %xmm0
	.p2align	4
.LBB12_16:
	movupd	%xmm0, (%rax)
	addq	$16, %rax
	decq	%rcx
	jne	.LBB12_16
.LBB12_17:
	addq	%r15, %r14
	decq	%r14
.LBB12_18:
	xorpd	%xmm0, %xmm0
	movupd	%xmm0, (%rax)
	incq	%r14
.LBB12_19:
	movq	%r14, 16(%rbx)
	movsd	%xmm2, 88(%rbx)
	movupd	24(%rbx), %xmm0
	movapd	%xmm2, %xmm1
	unpcklpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm1
	mulpd	.LCPI12_6(%rip), %xmm1
	movupd	%xmm1, 96(%rbx)
	movsd	40(%rbx), %xmm0
	mulsd	.LCPI12_7(%rip), %xmm0
	divsd	%xmm2, %xmm0
	callq	*sin@GOTPCREL(%rip)
	movapd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	movsd	%xmm1, 128(%rbx)
	movsd	%xmm0, 136(%rbx)
	mulsd	%xmm0, %xmm0
	movsd	.LCPI12_8(%rip), %xmm1
	subsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm1, %xmm0
	movsd	%xmm0, 144(%rbx)
	movq	$0, 112(%rbx)
	xorpd	%xmm1, %xmm1
	movupd	%xmm1, 72(%rbx)
	movsd	%xmm0, 120(%rbx)
	movb	$1, %al
.LBB12_20:
	addq	$48, %rsp
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.LBB12_6:
	.cfi_def_cfa_offset 96
	movq	8(%rbx), %rdx
	leaq	24(%rsp), %rdi
	movq	%r14, %rcx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect
	cmpb	$0, 24(%rsp)
	je	.LBB12_7
	xorl	%eax, %eax
	jmp	.LBB12_20
.LBB12_7:
	movq	32(%rsp), %rax
	movq	%rax, 8(%rbx)
	movq	%r14, (%rbx)
	movapd	(%rsp), %xmm2
	jmp	.LBB12_8
.LBB12_9:
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	%r15, %rdx
	callq	_RINvNvMs2_NtCsgFX3jaOk65H_5alloc7raw_vecINtB8_11RawVecInnerpE7reserve21do_reserve_and_handleNtNtBa_5alloc6GlobalECs7d3I9GOse55_7inspect
	movapd	(%rsp), %xmm2
	movq	16(%rbx), %r14
	jmp	.LBB12_10
.Lfunc_end12:
	.size	_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare, .Lfunc_end12-_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger7prepare
	.cfi_endproc

	.section	.text.unlikely._RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect,"ax",@progbits
	.prefalign	4, .Lfunc_end13, nop
	.type	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect,@function
_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%rdi, %rbx
	movq	%rcx, %r14
	shlq	$4, %r14
	shrq	$60, %rcx
	setne	%al
	movabsq	$9223372036854775800, %rcx
	cmpq	%rcx, %r14
	seta	%cl
	movl	$1, %r15d
	orb	%al, %cl
	je	.LBB13_2
	movl	$8, %eax
	xorl	%r14d, %r14d
	jmp	.LBB13_10
.LBB13_2:
	testq	%rsi, %rsi
	je	.LBB13_4
	shlq	$4, %rsi
	movq	%rdx, %rdi
	movl	$8, %edx
	movq	%r14, %rcx
	callq	*_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB13_6
	jmp	.LBB13_9
.LBB13_4:
	testq	%r14, %r14
	je	.LBB13_5
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$8, %esi
	movq	%r14, %rdi
	callq	*_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB13_6
.LBB13_9:
	movq	$8, 8(%rbx)
	movl	$16, %eax
	jmp	.LBB13_10
.LBB13_5:
	movl	$8, %eax
.LBB13_6:
	movq	%rax, 8(%rbx)
	movl	$16, %eax
	xorl	%r15d, %r15d
.LBB13_10:
	movq	%r14, (%rbx,%rax)
	movq	%r15, (%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end13:
	.size	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect, .Lfunc_end13-_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCs7d3I9GOse55_7inspect
	.cfi_endproc

	.section	.text.chorus_sample,"ax",@progbits
	.globl	chorus_sample
	.prefalign	4, .Lfunc_end14, nop
	.type	chorus_sample,@function
chorus_sample:
	.cfi_startproc
	jmpq	*_RNvMNtCs7d3I9GOse55_7inspect6chorusNtB2_6Chorus14process_sample@GOTPCREL(%rip)
.Lfunc_end14:
	.size	chorus_sample, .Lfunc_end14-chorus_sample
	.cfi_endproc

	.section	.text.flanger_sample,"ax",@progbits
	.globl	flanger_sample
	.prefalign	4, .Lfunc_end15, nop
	.type	flanger_sample,@function
flanger_sample:
	.cfi_startproc
	jmpq	*_RNvMNtCs7d3I9GOse55_7inspect7flangerNtB2_7Flanger14process_sample@GOTPCREL(%rip)
.Lfunc_end15:
	.size	flanger_sample, .Lfunc_end15-flanger_sample
	.cfi_endproc

	.section	.text.phaser_sample,"ax",@progbits
	.globl	phaser_sample
	.prefalign	4, .Lfunc_end16, nop
	.type	phaser_sample,@function
phaser_sample:
	.cfi_startproc
	jmpq	*_RNvMNtCs7d3I9GOse55_7inspect6phaserNtB2_6Phaser14process_sample@GOTPCREL(%rip)
.Lfunc_end16:
	.size	phaser_sample, .Lfunc_end16-phaser_sample
	.cfi_endproc

	.type	.Lanon.351bb9f16bd07bb549c566c58ed1af93.0,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lanon.351bb9f16bd07bb549c566c58ed1af93.0:
	.asciz	"experiments/lfo/../../before/flanger/src/flanger.rs"
	.size	.Lanon.351bb9f16bd07bb549c566c58ed1af93.0, 52

	.type	.Lanon.351bb9f16bd07bb549c566c58ed1af93.1,@object
.Lanon.351bb9f16bd07bb549c566c58ed1af93.1:
	.asciz	"experiments/lfo/../../before/chorus/src/chorus.rs"
	.size	.Lanon.351bb9f16bd07bb549c566c58ed1af93.1, 50

	.type	.Lanon.351bb9f16bd07bb549c566c58ed1af93.2,@object
	.section	.data.rel.ro..Lanon.351bb9f16bd07bb549c566c58ed1af93.2,"aw",@progbits
	.p2align	3, 0x0
.Lanon.351bb9f16bd07bb549c566c58ed1af93.2:
	.quad	.Lanon.351bb9f16bd07bb549c566c58ed1af93.1
	.asciz	"1\000\000\000\000\000\000\000\242\000\000\000\025\000\000"
	.size	.Lanon.351bb9f16bd07bb549c566c58ed1af93.2, 24

	.type	.Lanon.351bb9f16bd07bb549c566c58ed1af93.3,@object
	.section	.data.rel.ro..Lanon.351bb9f16bd07bb549c566c58ed1af93.3,"aw",@progbits
	.p2align	3, 0x0
.Lanon.351bb9f16bd07bb549c566c58ed1af93.3:
	.quad	.Lanon.351bb9f16bd07bb549c566c58ed1af93.0
	.asciz	"3\000\000\000\000\000\000\000\220\000\000\000\021\000\000"
	.size	.Lanon.351bb9f16bd07bb549c566c58ed1af93.3, 24

	.ident	"rustc version 1.99.1 (58cf8f9c3 2026-10-13)"
	.section	".note.GNU-stack","",@progbits
