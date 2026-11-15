	.att_syntax
	.file	"before.3197c5a168174d18-cgu.0"
	.section	.text._RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset,"ax",@progbits
	.globl	_RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset
	.prefalign	4, .Lfunc_end0, nop
	.type	_RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset,@function
_RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset:
	.cfi_startproc
	leaq	4272(%rdi), %rax
	xorl	%ecx, %ecx
	xorps	%xmm0, %xmm0
	.p2align	4
.LBB0_1:
	movups	%xmm0, -176(%rax,%rcx)
	movups	%xmm0, -160(%rax,%rcx)
	movups	%xmm0, -144(%rax,%rcx)
	movups	%xmm0, -128(%rax,%rcx)
	movups	%xmm0, -112(%rax,%rcx)
	movups	%xmm0, -96(%rax,%rcx)
	movups	%xmm0, -80(%rax,%rcx)
	movups	%xmm0, -64(%rax,%rcx)
	movups	%xmm0, -48(%rax,%rcx)
	movups	%xmm0, -32(%rax,%rcx)
	movups	%xmm0, -16(%rax,%rcx)
	movups	%xmm0, (%rax,%rcx)
	addq	$192, %rcx
	cmpq	$3840, %rcx
	jne	.LBB0_1
	leaq	8112(%rdi), %rax
	xorl	%ecx, %ecx
	xorps	%xmm0, %xmm0
	.p2align	4
.LBB0_3:
	movups	%xmm0, -176(%rax,%rcx)
	movups	%xmm0, -160(%rax,%rcx)
	movups	%xmm0, -144(%rax,%rcx)
	movups	%xmm0, -128(%rax,%rcx)
	movups	%xmm0, -112(%rax,%rcx)
	movups	%xmm0, -96(%rax,%rcx)
	movups	%xmm0, -80(%rax,%rcx)
	movups	%xmm0, -64(%rax,%rcx)
	movups	%xmm0, -48(%rax,%rcx)
	movups	%xmm0, -32(%rax,%rcx)
	movups	%xmm0, -16(%rax,%rcx)
	movups	%xmm0, (%rax,%rcx)
	addq	$192, %rcx
	cmpq	$3840, %rcx
	jne	.LBB0_3
	addq	$11784, %rdi
	movl	$1984, %edx
	xorl	%esi, %esi
	jmpq	*memset@GOTPCREL(%rip)
.Lfunc_end0:
	.size	_RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset, .Lfunc_end0-_RNvMCs4fYRn6YdsV0_6beforeNtB2_7Limiter5reset
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_0:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI1_1:
	.quad	0x3ff0000000000000
	.section	.text.process_sample,"ax",@progbits
	.globl	process_sample
	.prefalign	4, .Lfunc_end1, nop
	.type	process_sample,@function
process_sample:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movq	11784(%rsi), %rax
	cmpq	$239, %rax
	ja	.LBB1_14
	movsd	13776(%rsi), %xmm3
	movsd	(%rdx), %xmm2
	mulsd	%xmm3, %xmm2
	mulsd	8(%rdx), %xmm3
	shlq	$4, %rax
	movups	4096(%rsi,%rax), %xmm0
	movups	%xmm0, (%rdi)
	movups	(%rcx), %xmm0
	movups	%xmm0, 4096(%rsi,%rax)
	movq	11784(%rsi), %rax
	cmpq	$240, %rax
	jae	.LBB1_16
	shlq	$4, %rax
	movupd	7936(%rsi,%rax), %xmm0
	movsd	%xmm2, 7936(%rsi,%rax)
	movsd	%xmm3, 7944(%rsi,%rax)
	movq	11784(%rsi), %rax
	movq	11800(%rsi), %rcx
	incq	%rax
	xorl	%edx, %edx
	cmpq	$240, %rax
	cmovneq	%rax, %rdx
	movq	%rdx, 11784(%rsi)
	movapd	.LCPI1_0(%rip), %xmm1
	andpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm3
	movapd	%xmm3, %xmm1
	cmpunordsd	%xmm3, %xmm1
	movapd	%xmm1, %xmm4
	andpd	%xmm2, %xmm4
	maxsd	%xmm3, %xmm2
	andnpd	%xmm2, %xmm1
	orpd	%xmm4, %xmm1
	testq	%rcx, %rcx
	je	.LBB1_18
	movq	11792(%rsi), %rax
	cmpq	$256, %rax
	jae	.LBB1_19
	movq	11808(%rsi), %rdx
	subq	2048(%rsi,%rax,8), %rdx
	cmpq	$240, %rdx
	jbe	.LBB1_5
	incl	%eax
	movzbl	%al, %eax
	movq	%rax, 11792(%rsi)
	decq	%rcx
	je	.LBB1_18
.LBB1_5:
	movq	11792(%rsi), %rax
	.p2align	4
.LBB1_6:
	leal	(%rax,%rcx), %edx
	decl	%edx
	movzbl	%dl, %edx
	movsd	(%rsi,%rdx,8), %xmm2
	ucomisd	%xmm1, %xmm2
	ja	.LBB1_9
	decq	%rcx
	jne	.LBB1_6
	jmp	.LBB1_8
.LBB1_18:
	movq	11792(%rsi), %rax
.LBB1_8:
	xorl	%ecx, %ecx
.LBB1_9:
	leal	(%rax,%rcx), %edx
	movzbl	%dl, %edx
	movsd	%xmm1, (%rsi,%rdx,8)
	movq	11808(%rsi), %r8
	movq	%r8, 2048(%rsi,%rdx,8)
	incq	%rcx
	movq	%rcx, 11800(%rsi)
	incq	%r8
	movq	%r8, 11808(%rsi)
	cmpq	$255, %rax
	ja	.LBB1_21
	movsd	(%rsi,%rax,8), %xmm2
	movsd	11816(%rsi), %xmm1
	subsd	%xmm2, %xmm1
	mulsd	13784(%rsi), %xmm1
	addsd	%xmm2, %xmm1
	movapd	%xmm2, %xmm3
	maxsd	%xmm1, %xmm3
	cmpunordsd	%xmm1, %xmm1
	movapd	%xmm1, %xmm4
	andnpd	%xmm3, %xmm4
	andpd	%xmm2, %xmm1
	orpd	%xmm4, %xmm1
	movlpd	%xmm1, 11816(%rsi)
	movq	13760(%rsi), %rax
	cmpq	$241, %rax
	jae	.LBB1_22
	movapd	%xmm1, %xmm2
	subsd	11824(%rsi,%rax,8), %xmm2
	movsd	%xmm1, 11824(%rsi,%rax,8)
	addsd	13752(%rsi), %xmm2
	movsd	%xmm2, 13752(%rsi)
	movq	13760(%rsi), %rax
	incq	%rax
	xorl	%ecx, %ecx
	cmpq	$241, %rax
	cmovneq	%rax, %rcx
	movq	%rcx, 13760(%rsi)
	cmpb	$0, 13816(%rsi)
	je	.LBB1_25
	movsd	13768(%rsi), %xmm1
	ucomisd	%xmm1, %xmm2
	jbe	.LBB1_13
	divsd	%xmm2, %xmm1
	jmp	.LBB1_24
.LBB1_13:
	movsd	.LCPI1_1(%rip), %xmm1
.LBB1_24:
	unpcklpd	%xmm1, %xmm1
	mulpd	%xmm1, %xmm0
	movupd	%xmm0, (%rdi)
.LBB1_25:
	movq	%rdi, %rax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB1_14:
	.cfi_def_cfa_offset 16
	leaq	.Lanon.f8917a55ac82bee6931ab83228df22fc.1(%rip), %rdx
	movl	$240, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.LBB1_16:
	leaq	.Lanon.f8917a55ac82bee6931ab83228df22fc.2(%rip), %rdx
	movl	$240, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.LBB1_21:
	leaq	.Lanon.f8917a55ac82bee6931ab83228df22fc.4(%rip), %rdx
	movl	$256, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.LBB1_22:
	leaq	.Lanon.f8917a55ac82bee6931ab83228df22fc.5(%rip), %rdx
	movl	$241, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.LBB1_19:
	leaq	.Lanon.f8917a55ac82bee6931ab83228df22fc.3(%rip), %rdx
	movl	$256, %esi
	movq	%rax, %rdi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Lfunc_end1:
	.size	process_sample, .Lfunc_end1-process_sample
	.cfi_endproc

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.0,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lanon.f8917a55ac82bee6931ab83228df22fc.0:
	.asciz	"@EXPERIMENT_ROOT@/experiments/dynamics/enabled-assembly/before.rs"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.0, 86

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.1,@object
	.section	.data.rel.ro..Lanon.f8917a55ac82bee6931ab83228df22fc.1,"aw",@progbits
	.p2align	3, 0x0
.Lanon.f8917a55ac82bee6931ab83228df22fc.1:
	.quad	.Lanon.f8917a55ac82bee6931ab83228df22fc.0
	.asciz	"U\000\000\000\000\000\000\000}\000\000\000*\000\000"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.1, 24

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.2,@object
	.section	.data.rel.ro..Lanon.f8917a55ac82bee6931ab83228df22fc.2,"aw",@progbits
	.p2align	3, 0x0
.Lanon.f8917a55ac82bee6931ab83228df22fc.2:
	.quad	.Lanon.f8917a55ac82bee6931ab83228df22fc.0
	.asciz	"U\000\000\000\000\000\000\000~\000\000\000*\000\000"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.2, 24

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.3,@object
	.section	.data.rel.ro..Lanon.f8917a55ac82bee6931ab83228df22fc.3,"aw",@progbits
	.p2align	3, 0x0
.Lanon.f8917a55ac82bee6931ab83228df22fc.3:
	.quad	.Lanon.f8917a55ac82bee6931ab83228df22fc.0
	.asciz	"U\000\000\000\000\000\000\000\211\000\000\000\037\000\000"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.3, 24

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.4,@object
	.section	.data.rel.ro..Lanon.f8917a55ac82bee6931ab83228df22fc.4,"aw",@progbits
	.p2align	3, 0x0
.Lanon.f8917a55ac82bee6931ab83228df22fc.4:
	.quad	.Lanon.f8917a55ac82bee6931ab83228df22fc.0
	.asciz	"U\000\000\000\000\000\000\000\233\000\000\000\027\000\000"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.4, 24

	.type	.Lanon.f8917a55ac82bee6931ab83228df22fc.5,@object
	.section	.data.rel.ro..Lanon.f8917a55ac82bee6931ab83228df22fc.5,"aw",@progbits
	.p2align	3, 0x0
.Lanon.f8917a55ac82bee6931ab83228df22fc.5:
	.quad	.Lanon.f8917a55ac82bee6931ab83228df22fc.0
	.asciz	"U\000\000\000\000\000\000\000\237\000\000\000\022\000\000"
	.size	.Lanon.f8917a55ac82bee6931ab83228df22fc.5, 24

	.ident	"rustc version 1.99.1 (58cf8f9c3 2026-10-13)"
	.section	".note.GNU-stack","",@progbits
