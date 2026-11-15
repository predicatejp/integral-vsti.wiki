0000000002f6c2d0 <<standard::envelope::Envelope>::update_sample>:
 2f6c2d0:	cmpb   $0x1,0x90(%rdi)
 2f6c2d7:	jne    2f6c418 <<standard::envelope::Envelope>::update_sample+0x148>
 2f6c2dd:	cmpq   $0x0,(%rdi)
 2f6c2e1:	je     2f6c418 <<standard::envelope::Envelope>::update_sample+0x148>
 2f6c2e7:	mov    0x68(%rdi),%rax
 2f6c2eb:	mov    0x78(%rdi),%rdx
 2f6c2ef:	inc    %rdx
 2f6c2f2:	mov    $0xffffffffffffffff,%rcx
 2f6c2f9:	cmovne %rdx,%rcx
 2f6c2fd:	mov    %rcx,0x78(%rdi)
 2f6c301:	cmp    $0x1,%rax
 2f6c305:	jbe    2f6bd80 <<standard::envelope::Envelope>::refresh_value>
 2f6c30b:	dec    %rax
 2f6c30e:	mov    %rax,0x68(%rdi)
 2f6c312:	movzbl 0x91(%rdi),%eax
 2f6c319:	test   %eax,%eax
 2f6c31b:	je     2f6c418 <<standard::envelope::Envelope>::update_sample+0x148>
 2f6c321:	movsd  0x30(%rdi),%xmm1
 2f6c326:	test   %rcx,%rcx
 2f6c329:	js     2f6c332 <<standard::envelope::Envelope>::update_sample+0x62>
 2f6c32b:	cvtsi2sd %rcx,%xmm0
 2f6c330:	jmp    2f6c347 <<standard::envelope::Envelope>::update_sample+0x77>
 2f6c332:	mov    %rcx,%rdx
 2f6c335:	shr    %rdx
 2f6c338:	and    $0x1,%ecx
 2f6c33b:	or     %rdx,%rcx
 2f6c33e:	cvtsi2sd %rcx,%xmm0
 2f6c343:	addsd  %xmm0,%xmm0
 2f6c347:	divsd  %xmm1,%xmm0
 2f6c34b:	movsd  0x8(%rdi),%xmm1
 2f6c350:	mulsd  -0x2f657b8(%rip),%xmm0        # 6ba0 <__abi_tag+0x68a4>
 2f6c358:	cmp    $0x1,%eax
 2f6c35b:	je     2f6c3a8 <<standard::envelope::Envelope>::update_sample+0xd8>
 2f6c35d:	cmp    $0x2,%eax
 2f6c360:	jne    2f6c3e0 <<standard::envelope::Envelope>::update_sample+0x110>
 2f6c362:	movsd  0x18(%rdi),%xmm2
 2f6c367:	subsd  %xmm1,%xmm0
 2f6c36b:	subsd  0x10(%rdi),%xmm0
 2f6c370:	andpd  -0x2f66068(%rip),%xmm2        # 6310 <__abi_tag+0x6014>
 2f6c378:	divsd  %xmm2,%xmm0
 2f6c37c:	movsd  -0x2f6596c(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c384:	minsd  %xmm1,%xmm0
 2f6c388:	xorpd  %xmm2,%xmm2
 2f6c38c:	maxsd  %xmm2,%xmm0
 2f6c390:	subsd  %xmm0,%xmm1
 2f6c394:	mulsd  0x20(%rdi),%xmm0
 2f6c399:	addsd  %xmm1,%xmm0
 2f6c39d:	mulsd  0x58(%rdi),%xmm0
 2f6c3a2:	movsd  %xmm0,0x50(%rdi)
 2f6c3a7:	ret
 2f6c3a8:	andpd  -0x2f660a0(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f6c3b0:	divsd  %xmm1,%xmm0
 2f6c3b4:	movsd  -0x2f659a4(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c3bc:	minsd  %xmm1,%xmm0
 2f6c3c0:	xorpd  %xmm2,%xmm2
 2f6c3c4:	maxsd  %xmm2,%xmm0
 2f6c3c8:	subsd  %xmm0,%xmm1
 2f6c3cc:	mulsd  0x70(%rdi),%xmm1
 2f6c3d1:	mulsd  0x38(%rdi),%xmm0
 2f6c3d6:	addsd  %xmm1,%xmm0
 2f6c3da:	movsd  %xmm0,0x50(%rdi)
 2f6c3df:	ret
 2f6c3e0:	subsd  0x60(%rdi),%xmm0
 2f6c3e5:	movsd  0x28(%rdi),%xmm1
 2f6c3ea:	andpd  -0x2f660e2(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f6c3f2:	divsd  %xmm1,%xmm0
 2f6c3f6:	movsd  -0x2f659e6(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c3fe:	minsd  %xmm1,%xmm0
 2f6c402:	xorpd  %xmm2,%xmm2
 2f6c406:	maxsd  %xmm0,%xmm2
 2f6c40a:	subsd  %xmm2,%xmm1
 2f6c40e:	mulsd  0x58(%rdi),%xmm1
 2f6c413:	movsd  %xmm1,0x50(%rdi)
 2f6c418:	ret
 2f6c419:	int3
 2f6c41a:	int3
 2f6c41b:	int3
 2f6c41c:	int3
 2f6c41d:	int3
 2f6c41e:	int3
 2f6c41f:	int3
