
./binaries/v10-envelope-series/standard:	file format elf64-x86-64

Disassembly of section .text:

0000000002f794a0 <<standard::envelope::Envelope>::generate_samples>:
 2f794a0:      	pushq	%rbp
 2f794a1:      	pushq	%r15
 2f794a3:      	pushq	%r14
 2f794a5:      	pushq	%r13
 2f794a7:      	pushq	%r12
 2f794a9:      	pushq	%rbx
 2f794aa:      	subq	$0xb8, %rsp
 2f794b1:      	testq	%rdx, %rdx
 2f794b4:      	je	0x2f79b0d <<standard::envelope::Envelope>::generate_samples+0x66d>
 2f794ba:      	movq	%rdx, %r14
 2f794bd:      	movq	%rsi, %rbp
 2f794c0:      	movq	%rdi, %r15
 2f794c3:      	movabsq	$0x3ffffffffffffff0, %rax # imm = 0x3FFFFFFFFFFFFFF0
 2f794cd:      	xorl	%r12d, %r12d
 2f794d0:      	addq	$0xc, %rax
 2f794d4:      	movq	%rax, 0x10(%rsp)
 2f794d9:      	vmovq	-0x2f725c1(%rip), %xmm15 # 0x6f20 <writev+0x6f20>
 2f794e1:      	leaq	-0x2f6e8b8(%rip), %rbx  # 0xac30 <anon.f07e8c53e8414abb7c22f043442778ce.0.llvm.1235041749258313924+0x157a>
 2f794e8:      	vxorpd	%xmm14, %xmm14, %xmm14
 2f794ed:      	jmp	0x2f79564 <<standard::envelope::Envelope>::generate_samples+0xc4>
 2f794ef:      	nop
 2f794f0:      	movq	0x68(%r15), %rcx
 2f794f4:      	movq	0x48(%rsp), %r14
 2f794f9:      	leaq	(,%r11,8), %rbx
 2f79501:      	addq	%rbp, %rbx
 2f79504:      	subq	%r11, %r14
 2f79507:      	addq	%r13, %rax
 2f7950a:      	movq	$-0x1, %rdx
 2f79511:      	cmovbq	%rdx, %rax
 2f79515:      	movq	%rax, 0x78(%r15)
 2f79519:      	subq	%r13, %rcx
 2f7951c:      	movl	$0x0, %eax
 2f79521:      	cmovaeq	%rcx, %rax
 2f79525:      	movq	%rax, 0x68(%r15)
 2f79529:      	addq	%r11, %r12
 2f7952c:      	vmovsd	(%rbp,%r13,8), %xmm0
 2f79533:      	vmovsd	%xmm0, 0x50(%r15)
 2f79539:      	movq	%r15, %rdi
 2f7953c:      	vzeroupper
 2f7953f:      	callq	0x2f79360 <<standard::envelope::Envelope>::update_sample>
 2f79544:      	movq	%rbx, %rbp
 2f79547:      	testq	%r14, %r14
 2f7954a:      	vxorpd	%xmm14, %xmm14, %xmm14
 2f7954f:      	vmovq	-0x2f72637(%rip), %xmm15 # 0x6f20 <writev+0x6f20>
 2f79557:      	leaq	-0x2f6e92e(%rip), %rbx  # 0xac30 <anon.f07e8c53e8414abb7c22f043442778ce.0.llvm.1235041749258313924+0x157a>
 2f7955e:      	je	0x2f79bec <<standard::envelope::Envelope>::generate_samples+0x74c>
 2f79564:      	cmpq	$0x0, (%r15)
 2f79568:      	je	0x2f79b19 <<standard::envelope::Envelope>::generate_samples+0x679>
 2f7956e:      	cmpb	$0x0, 0x82(%r15)
 2f79576:      	jne	0x2f79a02 <<standard::envelope::Envelope>::generate_samples+0x562>
 2f7957c:      	cmpq	$0x0, 0x68(%r15)
 2f79581:      	jne	0x2f79598 <<standard::envelope::Envelope>::generate_samples+0xf8>
 2f79583:      	movq	%r15, %rdi
 2f79586:      	callq	0x2f78f20 <<standard::envelope::Envelope>::refresh_value>
 2f7958b:      	vmovq	-0x2f72673(%rip), %xmm15 # 0x6f20 <writev+0x6f20>
 2f79593:      	vxorpd	%xmm14, %xmm14, %xmm14
 2f79598:      	vmovsd	0x50(%r15), %xmm0
 2f7959e:      	cmpb	$0x1, 0x80(%r15)
 2f795a6:      	jne	0x2f79b15 <<standard::envelope::Envelope>::generate_samples+0x675>
 2f795ac:      	cmpq	$0x0, (%r15)
 2f795b0:      	je	0x2f79b15 <<standard::envelope::Envelope>::generate_samples+0x675>
 2f795b6:      	movq	0x68(%r15), %rcx
 2f795ba:      	cmpq	%rcx, %r14
 2f795bd:      	movq	%rcx, %r11
 2f795c0:      	cmovbq	%r14, %r11
 2f795c4:      	cmpq	$0x1, %r11
 2f795c8:      	adcq	$0x0, %r11
 2f795cc:      	movq	0x78(%r15), %rax
 2f795d0:      	movq	%rax, 0x20(%rsp)
 2f795d5:      	vmovsd	%xmm0, (%rbp)
 2f795da:      	cmpb	$0x0, 0x81(%r15)
 2f795e2:      	je	0x2f79770 <<standard::envelope::Envelope>::generate_samples+0x2d0>
 2f795e8:      	movq	%r14, 0x48(%rsp)
 2f795ed:      	movq	$0x1, 0x18(%rsp)
 2f795f6:      	leaq	-0x1(%r11), %rdx
 2f795fa:      	movq	%rdx, %r14
 2f795fd:      	movabsq	$0xffffffffffffffc, %rcx # imm = 0xFFFFFFFFFFFFFFC
 2f79607:      	andq	%rcx, %r14
 2f7960a:      	je	0x2f797a0 <<standard::envelope::Envelope>::generate_samples+0x300>
 2f79610:      	movq	%rdx, 0x28(%rsp)
 2f79615:      	movq	%r11, 0x30(%rsp)
 2f7961a:      	movq	%r12, 0x40(%rsp)
 2f7961f:      	movq	%rbp, 0x38(%rsp)
 2f79624:      	leaq	0x8(%rbp), %rbx
 2f79628:      	xorl	%ebp, %ebp
 2f7962a:      	leaq	0x18(%rsp), %r12
 2f7962f:      	movq	%r15, %r13
 2f79632:      	leaq	0x20(%rsp), %r15
 2f79637:      	nopw	(%rax,%rax)
 2f79640:      	movq	%r13, 0x68(%rsp)
 2f79645:      	movq	%r15, 0x70(%rsp)
 2f7964a:      	movq	%r12, 0x78(%rsp)
 2f7964f:      	vmovapd	-0x2f71ef7(%rip), %ymm0 # 0x7760 <writev+0x7760>
 2f79657:      	vmovupd	%ymm0, 0x98(%rsp)
 2f79660:      	leaq	0x98(%rsp), %rax
 2f79668:      	movq	%rax, 0x80(%rsp)
 2f79670:      	leaq	0xb8(%rsp), %rax
 2f79678:      	movq	%rax, 0x90(%rsp)
 2f79680:      	leaq	0x68(%rsp), %rax
 2f79685:      	movq	%rax, 0x88(%rsp)
 2f7968d:      	leaq	0x80(%rsp), %rax
 2f79695:      	movq	%rax, 0x8(%rsp)
 2f7969a:      	leaq	0x8(%rsp), %rdi
 2f7969f:      	xorl	%esi, %esi
 2f796a1:      	vzeroupper
 2f796a4:      	callq	0x2f82e10 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::generate_samples::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f796a9:      	vmovsd	%xmm0, 0x60(%rsp)
 2f796af:      	movl	$0x1, %esi
 2f796b4:      	leaq	0x8(%rsp), %rdi
 2f796b9:      	callq	0x2f82e10 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::generate_samples::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f796be:      	vmovsd	%xmm0, 0x58(%rsp)
 2f796c4:      	movl	$0x2, %esi
 2f796c9:      	leaq	0x8(%rsp), %rdi
 2f796ce:      	callq	0x2f82e10 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::generate_samples::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f796d3:      	vmovsd	%xmm0, 0x50(%rsp)
 2f796d9:      	movl	$0x3, %esi
 2f796de:      	leaq	0x8(%rsp), %rdi
 2f796e3:      	callq	0x2f82e10 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::generate_samples::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f796e8:      	vmovsd	0x60(%rsp), %xmm1
 2f796ee:      	vmovsd	%xmm1, (%rbx,%rbp,8)
 2f796f3:      	vmovsd	0x58(%rsp), %xmm1
 2f796f9:      	vmovsd	%xmm1, 0x8(%rbx,%rbp,8)
 2f796ff:      	vmovsd	0x50(%rsp), %xmm1
 2f79705:      	vmovsd	%xmm1, 0x10(%rbx,%rbp,8)
 2f7970b:      	vmovsd	%xmm0, 0x18(%rbx,%rbp,8)
 2f79711:      	movq	0x18(%rsp), %rsi
 2f79716:      	addq	$0x4, %rsi
 2f7971a:      	movq	%rsi, 0x18(%rsp)
 2f7971f:      	addq	$0x4, %rbp
 2f79723:      	cmpq	%rbp, %r14
 2f79726:      	jne	0x2f79640 <<standard::envelope::Envelope>::generate_samples+0x1a0>
 2f7972c:      	movq	0x20(%rsp), %rax
 2f79731:      	movq	0x40(%rsp), %r12
 2f79736:      	vxorpd	%xmm14, %xmm14, %xmm14
 2f7973b:      	movq	0x38(%rsp), %rbp
 2f79740:      	vmovq	-0x2f72828(%rip), %xmm15 # 0x6f20 <writev+0x6f20>
 2f79748:      	leaq	-0x2f6eb1f(%rip), %rbx  # 0xac30 <anon.f07e8c53e8414abb7c22f043442778ce.0.llvm.1235041749258313924+0x157a>
 2f7974f:      	movq	%r13, %r15
 2f79752:      	movq	0x30(%rsp), %r11
 2f79757:      	movq	0x28(%rsp), %rdx
 2f7975c:      	movq	%rdx, %r13
 2f7975f:      	leal	(,%rdx,8), %edx
 2f79766:      	andl	$0x18, %edx
 2f79769:      	jne	0x2f797b8 <<standard::envelope::Envelope>::generate_samples+0x318>
 2f7976b:      	jmp	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f79770:      	leaq	-0x8(,%r11,8), %rdi
 2f79778:      	movq	%rbp, %rdx
 2f7977b:      	cmpq	$0x18, %rdi
 2f7977f:      	jb	0x2f79934 <<standard::envelope::Envelope>::generate_samples+0x494>
 2f79785:      	movq	%rdi, %rsi
 2f79788:      	shrq	$0x3, %rsi
 2f7978c:      	incq	%rsi
 2f7978f:      	cmpq	$0x78, %rdi
 2f79793:      	jae	0x2f798a9 <<standard::envelope::Envelope>::generate_samples+0x409>
 2f79799:      	xorl	%edi, %edi
 2f7979b:      	jmp	0x2f79900 <<standard::envelope::Envelope>::generate_samples+0x460>
 2f797a0:      	movl	$0x1, %esi
 2f797a5:      	movq	%rdx, %r13
 2f797a8:      	leal	(,%rdx,8), %edx
 2f797af:      	andl	$0x18, %edx
 2f797b2:      	je	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f797b8:      	leaq	0x8(,%r14,8), %rcx
 2f797c0:      	addq	%rbp, %rcx
 2f797c3:      	vmovsd	0x50(%r15), %xmm0
 2f797c9:      	cmpl	$0x1, (%r15)
 2f797cd:      	jne	0x2f7987c <<standard::envelope::Envelope>::generate_samples+0x3dc>
 2f797d3:      	vmovsd	0x8(%r15), %xmm1
 2f797d9:      	vmovsd	0x30(%r15), %xmm2
 2f797df:      	movzbl	0x81(%r15), %r8d
 2f797e7:      	vmovsd	0x58(%r15), %xmm3
 2f797ed:      	vmovsd	0x60(%r15), %xmm4
 2f797f3:      	vmovsd	0x28(%r15), %xmm5
 2f797f9:      	vmovddup	-0x2f72c99(%rip), %xmm10 # xmm10 = mem[0,0]
                                                # 0x6b68 <writev+0x6b68>
 2f79801:      	vandpd	%xmm5, %xmm10, %xmm5
 2f79805:      	vmovsd	0x20(%r15), %xmm6
 2f7980b:      	vmovsd	0x10(%r15), %xmm7
 2f79811:      	vmovsd	0x18(%r15), %xmm8
 2f79817:      	vandpd	%xmm10, %xmm8, %xmm8
 2f7981c:      	vmovsd	0x38(%r15), %xmm9
 2f79822:      	vandpd	%xmm1, %xmm10, %xmm10
 2f79826:      	vmovsd	0x70(%r15), %xmm11
 2f7982c:      	movq	%rsi, %rdi
 2f7982f:      	notq	%rdi
 2f79832:      	cmpq	%rdi, %rax
 2f79835:      	movq	%rdi, %r9
 2f79838:      	cmovbq	%rax, %r9
 2f7983c:      	addq	%rsi, %r9
 2f7983f:      	vmovq	%r9, %xmm12
 2f79844:      	vpunpckldq	%xmm15, %xmm12, %xmm12 # xmm12 = xmm12[0],xmm15[0],xmm12[1],xmm15[1]
 2f79849:      	vsubpd	-0x2f729c1(%rip), %xmm12, %xmm12 # 0x6e90 <writev+0x6e90>
 2f79851:      	vshufpd	$0x1, %xmm12, %xmm12, %xmm13 # xmm13 = xmm12[1,0]
 2f79857:      	vaddsd	%xmm12, %xmm13, %xmm12
 2f7985c:      	vdivsd	%xmm2, %xmm12, %xmm12
 2f79860:      	vmulsd	-0x2f72a88(%rip), %xmm12, %xmm12 # 0x6de0 <writev+0x6de0>
 2f79868:      	movl	%r8d, %r8d
 2f7986b:      	movslq	(%rbx,%r8,4), %r10
 2f7986f:      	addq	%rbx, %r10
 2f79872:      	xorl	%r9d, %r9d
 2f79875:      	vmovapd	%xmm0, %xmm13
 2f79879:      	jmpq	*%r10
 2f7987c:      	leaq	-0x8(%rdx), %r8
 2f79880:      	movq	%rcx, %rsi
 2f79883:      	cmpq	$0x18, %r8
 2f79887:      	jb	0x2f799e8 <<standard::envelope::Envelope>::generate_samples+0x548>
 2f7988d:      	movq	%r8, %rdi
 2f79890:      	shrq	$0x3, %rdi
 2f79894:      	incq	%rdi
 2f79897:      	cmpl	$0x78, %r8d
 2f7989b:      	jae	0x2f79956 <<standard::envelope::Envelope>::generate_samples+0x4b6>
 2f798a1:      	xorl	%r8d, %r8d
 2f798a4:      	jmp	0x2f799b3 <<standard::envelope::Envelope>::generate_samples+0x513>
 2f798a9:      	movq	%rsi, %rdi
 2f798ac:      	movabsq	$0x3ffffffffffffff0, %rdx # imm = 0x3FFFFFFFFFFFFFF0
 2f798b6:      	andq	%rdx, %rdi
 2f798b9:      	leaq	(,%rdi,8), %rdx
 2f798c1:      	addq	%rbp, %rdx
 2f798c4:      	vbroadcastsd	%xmm0, %ymm1
 2f798c9:      	xorl	%r8d, %r8d
 2f798cc:      	nopl	(%rax)
 2f798d0:      	vmovupd	%ymm1, (%rbp,%r8,8)
 2f798d7:      	vmovupd	%ymm1, 0x20(%rbp,%r8,8)
 2f798de:      	vmovupd	%ymm1, 0x40(%rbp,%r8,8)
 2f798e5:      	vmovupd	%ymm1, 0x60(%rbp,%r8,8)
 2f798ec:      	addq	$0x10, %r8
 2f798f0:      	cmpq	%r8, %rdi
 2f798f3:      	jne	0x2f798d0 <<standard::envelope::Envelope>::generate_samples+0x430>
 2f798f5:      	cmpq	%rdi, %rsi
 2f798f8:      	je	0x2f7994d <<standard::envelope::Envelope>::generate_samples+0x4ad>
 2f798fa:      	testb	$0xc, %sil
 2f798fe:      	je	0x2f79934 <<standard::envelope::Envelope>::generate_samples+0x494>
 2f79900:      	movq	%rsi, %r8
 2f79903:      	andq	0x10(%rsp), %r8
 2f79908:      	leaq	(,%r8,8), %rdx
 2f79910:      	addq	%rbp, %rdx
 2f79913:      	vbroadcastsd	%xmm0, %ymm1
 2f79918:      	nopl	(%rax,%rax)
 2f79920:      	vmovupd	%ymm1, (%rbp,%rdi,8)
 2f79926:      	addq	$0x4, %rdi
 2f7992a:      	cmpq	%rdi, %r8
 2f7992d:      	jne	0x2f79920 <<standard::envelope::Envelope>::generate_samples+0x480>
 2f7992f:      	cmpq	%r8, %rsi
 2f79932:      	je	0x2f7994d <<standard::envelope::Envelope>::generate_samples+0x4ad>
 2f79934:      	leaq	(,%r11,8), %rsi
 2f7993c:      	addq	%rbp, %rsi
 2f7993f:      	nop
 2f79940:      	vmovsd	%xmm0, (%rdx)
 2f79944:      	addq	$0x8, %rdx
 2f79948:      	cmpq	%rsi, %rdx
 2f7994b:      	jne	0x2f79940 <<standard::envelope::Envelope>::generate_samples+0x4a0>
 2f7994d:      	leaq	-0x1(%r11), %r13
 2f79951:      	jmp	0x2f794f9 <<standard::envelope::Envelope>::generate_samples+0x59>
 2f79956:      	movq	%rdi, %r8
 2f79959:      	movabsq	$0x3ffffffffffffff0, %rsi # imm = 0x3FFFFFFFFFFFFFF0
 2f79963:      	andq	%rsi, %r8
 2f79966:      	leaq	(%rcx,%r8,8), %rsi
 2f7996a:      	vbroadcastsd	%xmm0, %ymm1
 2f7996f:      	leaq	0x68(,%r14,8), %r9
 2f79977:      	addq	%rbp, %r9
 2f7997a:      	xorl	%r10d, %r10d
 2f7997d:      	nopl	(%rax)
 2f79980:      	vmovupd	%ymm1, -0x60(%r9,%r10,8)
 2f79987:      	vmovupd	%ymm1, -0x40(%r9,%r10,8)
 2f7998e:      	vmovupd	%ymm1, -0x20(%r9,%r10,8)
 2f79995:      	vmovupd	%ymm1, (%r9,%r10,8)
 2f7999b:      	addq	$0x10, %r10
 2f7999f:      	cmpq	%r10, %r8
 2f799a2:      	jne	0x2f79980 <<standard::envelope::Envelope>::generate_samples+0x4e0>
 2f799a4:      	cmpq	%r8, %rdi
 2f799a7:      	je	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f799ad:      	testb	$0xc, %dil
 2f799b1:      	je	0x2f799e8 <<standard::envelope::Envelope>::generate_samples+0x548>
 2f799b3:      	movq	%rdi, %r9
 2f799b6:      	andq	0x10(%rsp), %r9
 2f799bb:      	leaq	(%rcx,%r9,8), %rsi
 2f799bf:      	vbroadcastsd	%xmm0, %ymm1
 2f799c4:      	nopw	%cs:(%rax,%rax)
 2f799d0:      	vmovupd	%ymm1, (%rcx,%r8,8)
 2f799d6:      	addq	$0x4, %r8
 2f799da:      	cmpq	%r8, %r9
 2f799dd:      	jne	0x2f799d0 <<standard::envelope::Envelope>::generate_samples+0x530>
 2f799df:      	cmpq	%r9, %rdi
 2f799e2:      	je	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f799e8:      	addq	%rdx, %rcx
 2f799eb:      	nopl	(%rax,%rax)
 2f799f0:      	vmovsd	%xmm0, (%rsi)
 2f799f4:      	addq	$0x8, %rsi
 2f799f8:      	cmpq	%rcx, %rsi
 2f799fb:      	jne	0x2f799f0 <<standard::envelope::Envelope>::generate_samples+0x550>
 2f799fd:      	jmp	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f79a02:      	movq	%r15, %rdi
 2f79a05:      	callq	0x2f79c10 <<standard::envelope::Envelope>::apply_note_change>
 2f79a0a:      	jmp	0x2f7958b <<standard::envelope::Envelope>::generate_samples+0xeb>
 2f79a0f:      	nop
 2f79a10:      	vsubsd	%xmm4, %xmm12, %xmm12
 2f79a14:      	vdivsd	%xmm5, %xmm12, %xmm12
 2f79a18:      	vmovsd	-0x2f72ec8(%rip), %xmm13 # 0x6b58 <writev+0x6b58>
 2f79a20:      	vminsd	%xmm13, %xmm12, %xmm12
 2f79a25:      	vmaxsd	%xmm14, %xmm12, %xmm12
 2f79a2a:      	vsubsd	%xmm12, %xmm13, %xmm12
 2f79a2f:      	vmulsd	%xmm3, %xmm12, %xmm13
 2f79a33:      	jmp	0x2f79ab0 <<standard::envelope::Envelope>::generate_samples+0x610>
 2f79a35:      	nopw	%cs:(%rax,%rax)
 2f79a40:      	vsubsd	%xmm1, %xmm12, %xmm12
 2f79a44:      	vsubsd	%xmm7, %xmm12, %xmm12
 2f79a48:      	vdivsd	%xmm8, %xmm12, %xmm12
 2f79a4d:      	vmovsd	-0x2f72efd(%rip), %xmm13 # 0x6b58 <writev+0x6b58>
 2f79a55:      	vminsd	%xmm13, %xmm12, %xmm12
 2f79a5a:      	vmaxsd	%xmm14, %xmm12, %xmm12
 2f79a5f:      	vsubsd	%xmm12, %xmm13, %xmm13
 2f79a64:      	vmulsd	%xmm6, %xmm12, %xmm12
 2f79a68:      	vaddsd	%xmm12, %xmm13, %xmm12
 2f79a6d:      	vmulsd	%xmm3, %xmm12, %xmm13
 2f79a71:      	jmp	0x2f79ab0 <<standard::envelope::Envelope>::generate_samples+0x610>
 2f79a73:      	nopw	%cs:(%rax,%rax)
 2f79a80:      	vdivsd	%xmm10, %xmm12, %xmm12
 2f79a85:      	vmovsd	-0x2f72f35(%rip), %xmm13 # 0x6b58 <writev+0x6b58>
 2f79a8d:      	vminsd	%xmm13, %xmm12, %xmm12
 2f79a92:      	vmaxsd	%xmm14, %xmm12, %xmm12
 2f79a97:      	vsubsd	%xmm12, %xmm13, %xmm13
 2f79a9c:      	vmulsd	%xmm13, %xmm11, %xmm13
 2f79aa1:      	vmulsd	%xmm12, %xmm9, %xmm12
 2f79aa6:      	vaddsd	%xmm13, %xmm12, %xmm13
 2f79aab:      	nopl	(%rax,%rax)
 2f79ab0:      	vmovsd	%xmm13, (%rcx,%r9)
 2f79ab6:      	addq	$0x8, %r9
 2f79aba:      	cmpq	%r9, %rdx
 2f79abd:      	je	0x2f794f0 <<standard::envelope::Envelope>::generate_samples+0x50>
 2f79ac3:      	incq	%rsi
 2f79ac6:      	decq	%rdi
 2f79ac9:      	cmpq	%rdi, %rax
 2f79acc:      	movq	%rdi, %r10
 2f79acf:      	cmovbq	%rax, %r10
 2f79ad3:      	addq	%rsi, %r10
 2f79ad6:      	vmovq	%r10, %xmm12
 2f79adb:      	vpunpckldq	%xmm15, %xmm12, %xmm12 # xmm12 = xmm12[0],xmm15[0],xmm12[1],xmm15[1]
 2f79ae0:      	vsubpd	-0x2f72c58(%rip), %xmm12, %xmm12 # 0x6e90 <writev+0x6e90>
 2f79ae8:      	vshufpd	$0x1, %xmm12, %xmm12, %xmm13 # xmm13 = xmm12[1,0]
 2f79aee:      	vaddsd	%xmm12, %xmm13, %xmm12
 2f79af3:      	vdivsd	%xmm2, %xmm12, %xmm12
 2f79af7:      	vmulsd	-0x2f72d1f(%rip), %xmm12, %xmm12 # 0x6de0 <writev+0x6de0>
 2f79aff:      	movslq	(%rbx,%r8,4), %r10
 2f79b03:      	addq	%rbx, %r10
 2f79b06:      	vmovapd	%xmm0, %xmm13
 2f79b0a:      	jmpq	*%r10
 2f79b0d:      	xorl	%r12d, %r12d
 2f79b10:      	jmp	0x2f79bec <<standard::envelope::Envelope>::generate_samples+0x74c>
 2f79b15:      	vmovapd	%xmm0, %xmm14
 2f79b19:      	leaq	-0x8(,%r14,8), %rdx
 2f79b21:      	movq	%rbp, %rax
 2f79b24:      	cmpq	$0x18, %rdx
 2f79b28:      	movabsq	$0x3ffffffffffffff0, %rsi # imm = 0x3FFFFFFFFFFFFFF0
 2f79b32:      	movq	0x10(%rsp), %rdi
 2f79b37:      	jb	0x2f79bc4 <<standard::envelope::Envelope>::generate_samples+0x724>
 2f79b3d:      	movq	%rdx, %rcx
 2f79b40:      	shrq	$0x3, %rcx
 2f79b44:      	incq	%rcx
 2f79b47:      	cmpq	$0x78, %rdx
 2f79b4b:      	jae	0x2f79b51 <<standard::envelope::Envelope>::generate_samples+0x6b1>
 2f79b4d:      	xorl	%esi, %esi
 2f79b4f:      	jmp	0x2f79b9b <<standard::envelope::Envelope>::generate_samples+0x6fb>
 2f79b51:      	andq	%rcx, %rsi
 2f79b54:      	leaq	(,%rsi,8), %rax
 2f79b5c:      	addq	%rbp, %rax
 2f79b5f:      	vbroadcastsd	%xmm14, %ymm0
 2f79b64:      	xorl	%edx, %edx
 2f79b66:      	nopw	%cs:(%rax,%rax)
 2f79b70:      	vmovupd	%ymm0, (%rbp,%rdx,8)
 2f79b76:      	vmovupd	%ymm0, 0x20(%rbp,%rdx,8)
 2f79b7c:      	vmovupd	%ymm0, 0x40(%rbp,%rdx,8)
 2f79b82:      	vmovupd	%ymm0, 0x60(%rbp,%rdx,8)
 2f79b88:      	addq	$0x10, %rdx
 2f79b8c:      	cmpq	%rdx, %rsi
 2f79b8f:      	jne	0x2f79b70 <<standard::envelope::Envelope>::generate_samples+0x6d0>
 2f79b91:      	cmpq	%rsi, %rcx
 2f79b94:      	je	0x2f79bdd <<standard::envelope::Envelope>::generate_samples+0x73d>
 2f79b96:      	testb	$0xc, %cl
 2f79b99:      	je	0x2f79bc4 <<standard::envelope::Envelope>::generate_samples+0x724>
 2f79b9b:      	andq	%rcx, %rdi
 2f79b9e:      	leaq	(,%rdi,8), %rax
 2f79ba6:      	addq	%rbp, %rax
 2f79ba9:      	vbroadcastsd	%xmm14, %ymm0
 2f79bae:      	nop
 2f79bb0:      	vmovupd	%ymm0, (%rbp,%rsi,8)
 2f79bb6:      	addq	$0x4, %rsi
 2f79bba:      	cmpq	%rsi, %rdi
 2f79bbd:      	jne	0x2f79bb0 <<standard::envelope::Envelope>::generate_samples+0x710>
 2f79bbf:      	cmpq	%rdi, %rcx
 2f79bc2:      	je	0x2f79bdd <<standard::envelope::Envelope>::generate_samples+0x73d>
 2f79bc4:      	leaq	(,%r14,8), %rcx
 2f79bcc:      	addq	%rbp, %rcx
 2f79bcf:      	nop
 2f79bd0:      	vmovsd	%xmm14, (%rax)
 2f79bd4:      	addq	$0x8, %rax
 2f79bd8:      	cmpq	%rcx, %rax
 2f79bdb:      	jne	0x2f79bd0 <<standard::envelope::Envelope>::generate_samples+0x730>
 2f79bdd:      	movzbl	0x80(%r15), %eax
 2f79be5:      	imulq	%rax, %r14
 2f79be9:      	addq	%r14, %r12
 2f79bec:      	movq	%r12, %rax
 2f79bef:      	addq	$0xb8, %rsp
 2f79bf6:      	popq	%rbx
 2f79bf7:      	popq	%r12
 2f79bf9:      	popq	%r13
 2f79bfb:      	popq	%r14
 2f79bfd:      	popq	%r15
 2f79bff:      	popq	%rbp
 2f79c00:      	vzeroupper
 2f79c03:      	retq
