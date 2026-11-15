 2f5d7c3:      	movl	$0xd50, %eax            # imm = 0xD50
 2f5d7c8:      	xorl	%ecx, %ecx
 2f5d7ca:      	jmp	0x2f5d7d8 <<standard::voice::Voice>::generate_sample+0x3e8>
 2f5d7cc:      	nopl	(%rax)
 2f5d7d0:      	vmovsd	%xmm0, (%rcx)
 2f5d7d4:      	addq	$0x8, %rcx
 2f5d7d8:      	testq	%rcx, %rcx
 2f5d7db:      	je	0x2f5d7f0 <<standard::voice::Voice>::generate_sample+0x400>
 2f5d7dd:      	cmpq	%rdx, %rcx
 2f5d7e0:      	je	0x2f5d7f0 <<standard::voice::Voice>::generate_sample+0x400>
 2f5d7e2:      	vxorpd	%xmm0, %xmm0, %xmm0
 2f5d7e6:      	testb	$0x1, %r12b
 2f5d7ea:      	je	0x2f5d7d0 <<standard::voice::Voice>::generate_sample+0x3e0>
 2f5d7ec:      	jmp	0x2f5d812 <<standard::voice::Voice>::generate_sample+0x422>
 2f5d7ee:      	nop
 2f5d7f0:      	cmpq	$0xd70, %rax            # imm = 0xD70
 2f5d7f6:      	je	0x2f5d825 <<standard::voice::Voice>::generate_sample+0x435>
 2f5d7f8:      	leaq	(%r14,%rax), %rcx
 2f5d7fc:      	leaq	(%r14,%rax), %rdx
 2f5d800:      	addq	$0x10, %rdx
 2f5d804:      	addq	$0x10, %rax
 2f5d808:      	vxorpd	%xmm0, %xmm0, %xmm0
 2f5d80c:      	testb	$0x1, %r12b
 2f5d810:      	je	0x2f5d7d0 <<standard::voice::Voice>::generate_sample+0x3e0>
 2f5d812:      	vmovsd	(%rcx), %xmm0
 2f5d816:      	jmp	0x2f5d7d0 <<standard::voice::Voice>::generate_sample+0x3e0>
 2f5d818:      	vxorpd	%xmm0, %xmm0, %xmm0
 2f5d81c:      	vmovupd	%xmm0, (%rbx)
 2f5d820:      	jmp	0x2f5f354 <<standard::voice::Voice>::generate_sample+0x1f64>
