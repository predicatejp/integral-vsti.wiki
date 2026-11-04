0000000002f6c2d0 <<standard::envelope::Envelope>::update_sample>:
 2f6c2d0:	cmpb   $0x1,0x90(%rdi)
 2f6c2d7:	jne    2f6c414 <<standard::envelope::Envelope>::update_sample+0x144>
 2f6c2dd:	cmpq   $0x0,(%rdi)
 2f6c2e1:	je     2f6c414 <<standard::envelope::Envelope>::update_sample+0x144>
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
 2f6c31b:	je     2f6c414 <<standard::envelope::Envelope>::update_sample+0x144>
 2f6c321:	movq   %rcx,%xmm1
 2f6c326:	punpckldq -0x2f65eee(%rip),%xmm1        # 6440 <__abi_tag+0x6144>
 2f6c32e:	subpd  -0x2f66016(%rip),%xmm1        # 6320 <__abi_tag+0x6024>
 2f6c336:	movapd %xmm1,%xmm0
 2f6c33a:	unpckhpd %xmm1,%xmm0
 2f6c33e:	addsd  %xmm1,%xmm0
 2f6c342:	divsd  0x30(%rdi),%xmm0
 2f6c347:	movsd  0x8(%rdi),%xmm1
 2f6c34c:	mulsd  -0x2f657b4(%rip),%xmm0        # 6ba0 <__abi_tag+0x68a4>
 2f6c354:	cmp    $0x1,%eax
 2f6c357:	je     2f6c3a4 <<standard::envelope::Envelope>::update_sample+0xd4>
 2f6c359:	cmp    $0x2,%eax
 2f6c35c:	jne    2f6c3dc <<standard::envelope::Envelope>::update_sample+0x10c>
 2f6c35e:	subsd  %xmm1,%xmm0
 2f6c362:	subsd  0x10(%rdi),%xmm0
 2f6c367:	movsd  0x18(%rdi),%xmm1
 2f6c36c:	andpd  -0x2f66064(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f6c374:	divsd  %xmm1,%xmm0
 2f6c378:	movsd  -0x2f65968(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c380:	minsd  %xmm1,%xmm0
 2f6c384:	xorpd  %xmm2,%xmm2
 2f6c388:	maxsd  %xmm2,%xmm0
 2f6c38c:	subsd  %xmm0,%xmm1
 2f6c390:	mulsd  0x20(%rdi),%xmm0
 2f6c395:	addsd  %xmm1,%xmm0
 2f6c399:	mulsd  0x58(%rdi),%xmm0
 2f6c39e:	movsd  %xmm0,0x50(%rdi)
 2f6c3a3:	ret
 2f6c3a4:	andpd  -0x2f6609c(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f6c3ac:	divsd  %xmm1,%xmm0
 2f6c3b0:	movsd  -0x2f659a0(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c3b8:	minsd  %xmm1,%xmm0
 2f6c3bc:	xorpd  %xmm2,%xmm2
 2f6c3c0:	maxsd  %xmm2,%xmm0
 2f6c3c4:	subsd  %xmm0,%xmm1
 2f6c3c8:	mulsd  0x70(%rdi),%xmm1
 2f6c3cd:	mulsd  0x38(%rdi),%xmm0
 2f6c3d2:	addsd  %xmm1,%xmm0
 2f6c3d6:	movsd  %xmm0,0x50(%rdi)
 2f6c3db:	ret
 2f6c3dc:	subsd  0x60(%rdi),%xmm0
 2f6c3e1:	movsd  0x28(%rdi),%xmm1
 2f6c3e6:	andpd  -0x2f660de(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f6c3ee:	divsd  %xmm1,%xmm0
 2f6c3f2:	movsd  -0x2f659e2(%rip),%xmm1        # 6a18 <__abi_tag+0x671c>
 2f6c3fa:	minsd  %xmm1,%xmm0
 2f6c3fe:	xorpd  %xmm2,%xmm2
 2f6c402:	maxsd  %xmm0,%xmm2
 2f6c406:	subsd  %xmm2,%xmm1
 2f6c40a:	mulsd  0x58(%rdi),%xmm1
 2f6c40f:	movsd  %xmm1,0x50(%rdi)
 2f6c414:	ret
 2f6c415:	int3
 2f6c416:	int3
 2f6c417:	int3
 2f6c418:	int3
 2f6c419:	int3
 2f6c41a:	int3
 2f6c41b:	int3
 2f6c41c:	int3
 2f6c41d:	int3
 2f6c41e:	int3
 2f6c41f:	int3
