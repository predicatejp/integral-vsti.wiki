
0000000002f6a430 <<standard_chorus::synth::Synthesizer>::generate_samples>:
 2f6a430:	push   %rbp
 2f6a431:	push   %r15
 2f6a433:	push   %r14
 2f6a435:	push   %r13
 2f6a437:	push   %r12
 2f6a439:	push   %rbx
 2f6a43a:	sub    $0x658,%rsp
 2f6a441:	mov    %rdx,%rbp
 2f6a444:	mov    %rsi,%r12
 2f6a447:	mov    %rdi,%r14
 2f6a44a:	cmp    $0x2,%rdx
 2f6a44e:	jae    2f6a45e <<standard_chorus::synth::Synthesizer>::generate_samples+0x2e>
 2f6a450:	test   %rbp,%rbp
 2f6a453:	jne    2f6a86a <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a459:	jmp    2f6a8a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a45e:	mov    (%r14),%r15
 2f6a461:	cmpb   $0x0,0x1bfcb(%r15)
 2f6a469:	jne    2f6a86a <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a46f:	movzbl 0x1bfca(%r15),%eax
 2f6a477:	mov    %al,0x18(%rsp)
 2f6a47b:	cmp    0x1bdc8(%r15),%al
 2f6a482:	jne    2f6a86a <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a488:	cmpb   $0x0,0x1bfc9(%r15)
 2f6a490:	jne    2f6abdd <<standard_chorus::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a496:	movb   $0x1,0x1bfc8(%r15)
 2f6a49e:	mov    %rbp,%rsi
 2f6a4a1:	shl    $0x4,%rsi
 2f6a4a5:	lea    -0x10(%rsi),%rcx
 2f6a4a9:	mov    %ecx,%edx
 2f6a4ab:	shr    $0x4,%edx
 2f6a4ae:	inc    %edx
 2f6a4b0:	mov    %r12,%rax
 2f6a4b3:	and    $0x7,%edx
 2f6a4b6:	je     2f6a4de <<standard_chorus::synth::Synthesizer>::generate_samples+0xae>
 2f6a4b8:	shl    $0x4,%edx
 2f6a4bb:	xorpd  %xmm0,%xmm0
 2f6a4bf:	mov    %r12,%rax
 2f6a4c2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a4d0:	movupd %xmm0,(%rax)
 2f6a4d4:	add    $0x10,%rax
 2f6a4d8:	add    $0xfffffffffffffff0,%rdx
 2f6a4dc:	jne    2f6a4d0 <<standard_chorus::synth::Synthesizer>::generate_samples+0xa0>
 2f6a4de:	lea    (%r12,%rsi,1),%rdx
 2f6a4e2:	cmp    $0x70,%rcx
 2f6a4e6:	jb     2f6a520 <<standard_chorus::synth::Synthesizer>::generate_samples+0xf0>
 2f6a4e8:	xorpd  %xmm0,%xmm0
 2f6a4ec:	nopl   0x0(%rax)
 2f6a4f0:	movupd %xmm0,(%rax)
 2f6a4f4:	movupd %xmm0,0x10(%rax)
 2f6a4f9:	movupd %xmm0,0x20(%rax)
 2f6a4fe:	movupd %xmm0,0x30(%rax)
 2f6a503:	movupd %xmm0,0x40(%rax)
 2f6a508:	movupd %xmm0,0x50(%rax)
 2f6a50d:	movupd %xmm0,0x60(%rax)
 2f6a512:	movupd %xmm0,0x70(%rax)
 2f6a517:	sub    $0xffffffffffffff80,%rax
 2f6a51b:	cmp    %rdx,%rax
 2f6a51e:	jne    2f6a4f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0xc0>
 2f6a520:	cmpb   $0x0,0x18(%rsp)
 2f6a525:	je     2f6a8b2 <<standard_chorus::synth::Synthesizer>::generate_samples+0x482>
 2f6a52b:	lea    0x250(%rsp),%rbx
 2f6a533:	jmp    2f6a554 <<standard_chorus::synth::Synthesizer>::generate_samples+0x124>
 2f6a535:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a540:	mov    %r14,%r12
 2f6a543:	test   %rbp,%rbp
 2f6a546:	lea    0x250(%rsp),%rbx
 2f6a54e:	je     2f6a8a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a554:	mov    $0x200,%edx
 2f6a559:	lea    0x458(%rsp),%rdi
 2f6a561:	xor    %esi,%esi
 2f6a563:	mov    0x50de6(%rip),%r14        # 2fbb350 <memset@GLIBC_2.2.5>
 2f6a56a:	call   *%r14
 2f6a56d:	movsd  0x1bdb8(%r15),%xmm0
 2f6a576:	movsd  %xmm0,0x10(%rsp)
 2f6a57c:	movsd  0x1bdc0(%r15),%xmm0
 2f6a585:	movsd  %xmm0,0x20(%rsp)
 2f6a58b:	mov    $0x200,%edx
 2f6a590:	mov    %rbx,%rdi
 2f6a593:	xor    %esi,%esi
 2f6a595:	call   *%r14
 2f6a598:	cmp    $0x20,%rbp
 2f6a59c:	mov    $0x20,%ebx
 2f6a5a1:	cmovb  %rbp,%rbx
 2f6a5a5:	mov    $0x200,%edx
 2f6a5aa:	lea    0x50(%rsp),%rdi
 2f6a5af:	xor    %esi,%esi
 2f6a5b1:	call   *%r14
 2f6a5b4:	mov    0x1bde0(%r15),%rsi
 2f6a5bb:	cmp    $0x21,%rsi
 2f6a5bf:	jae    2f6abb5 <<standard_chorus::synth::Synthesizer>::generate_samples+0x785>
 2f6a5c5:	mov    %rbp,0x8(%rsp)
 2f6a5ca:	test   %rsi,%rsi
 2f6a5cd:	je     2f6a730 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a5d3:	imul   $0xde8,%rsi,%rax
 2f6a5da:	add    %r15,%rax
 2f6a5dd:	mov    %rax,0x28(%rsp)
 2f6a5e2:	mov    %rbx,%r13
 2f6a5e5:	shl    $0x4,%r13
 2f6a5e9:	mov    %r15,%r14
 2f6a5ec:	jmp    2f6a602 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a5ee:	xchg   %ax,%ax
 2f6a5f0:	add    $0xde8,%r14
 2f6a5f7:	cmp    0x28(%rsp),%r14
 2f6a5fc:	je     2f6a730 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a602:	movsd  0x1bde8(%r15),%xmm0
 2f6a60b:	mov    %r14,%rdi
 2f6a60e:	lea    0x1bf30(%r15),%rsi
 2f6a615:	lea    0x1bfa0(%r15),%rdx
 2f6a61c:	lea    0x250(%rsp),%rbp
 2f6a624:	mov    %rbp,%rcx
 2f6a627:	mov    %rbx,%r8
 2f6a62a:	call   2f611b0 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a62f:	lea    0xd48(%r14),%rdi
 2f6a636:	cmpb   $0x2,0x18(%rsp)
 2f6a63b:	jne    2f6a6b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x280>
 2f6a63d:	mov    %rbp,%rsi
 2f6a640:	mov    %rbx,%rdx
 2f6a643:	lea    0x50(%rsp),%rcx
 2f6a648:	mov    %rbx,%r8
 2f6a64b:	movsd  0x10(%rsp),%xmm0
 2f6a651:	call   2f715b0 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a656:	cmpq   $0x2,0x8(%rsp)
 2f6a65c:	jb     2f6a6d1 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a65e:	xor    %eax,%eax
 2f6a660:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a669:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a672:	addpd  %xmm0,%xmm1
 2f6a676:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a67c:	movupd (%r12,%rax,1),%xmm2
 2f6a682:	addpd  %xmm0,%xmm2
 2f6a686:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a68f:	movupd %xmm2,(%r12,%rax,1)
 2f6a695:	add    $0x10,%rax
 2f6a699:	cmp    %rax,%r13
 2f6a69c:	jne    2f6a660 <<standard_chorus::synth::Synthesizer>::generate_samples+0x230>
 2f6a69e:	jmp    2f6a5f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a6a3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a6b0:	mov    %rbp,%rsi
 2f6a6b3:	mov    %rbx,%rdx
 2f6a6b6:	lea    0x50(%rsp),%rcx
 2f6a6bb:	mov    %rbx,%r8
 2f6a6be:	movsd  0x10(%rsp),%xmm0
 2f6a6c4:	call   2f71a50 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<true>>
 2f6a6c9:	cmpq   $0x2,0x8(%rsp)
 2f6a6cf:	jae    2f6a65e <<standard_chorus::synth::Synthesizer>::generate_samples+0x22e>
 2f6a6d1:	xor    %eax,%eax
 2f6a6d3:	mov    %rbx,%rcx
 2f6a6d6:	cs nopw 0x0(%rax,%rax,1)
 2f6a6e0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a6e9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a6f2:	addpd  %xmm0,%xmm1
 2f6a6f6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a6ff:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a705:	movupd (%r12,%rax,1),%xmm1
 2f6a70b:	addpd  %xmm0,%xmm1
 2f6a70f:	movupd %xmm1,(%r12,%rax,1)
 2f6a715:	add    $0x10,%rax
 2f6a719:	dec    %rcx
 2f6a71c:	jne    2f6a6e0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2b0>
 2f6a71e:	jmp    2f6a5f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a723:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a730:	mov    %ebx,%r14d
 2f6a733:	shl    $0x4,%r14d
 2f6a737:	add    %r12,%r14
 2f6a73a:	mov    0x8(%rsp),%rbp
 2f6a73f:	sub    %rbx,%rbp
 2f6a742:	movsd  -0x2f63962(%rip),%xmm6        # 6de8 <__abi_tag+0x6aec>
 2f6a74a:	subsd  0x20(%rsp),%xmm6
 2f6a750:	xor    %r13d,%r13d
 2f6a753:	movsd  %xmm6,0x10(%rsp)
 2f6a759:	jmp    2f6a7dc <<standard_chorus::synth::Synthesizer>::generate_samples+0x3ac>
 2f6a75e:	xchg   %ax,%ax
 2f6a760:	mulsd  %xmm6,%xmm3
 2f6a764:	movsd  0x20(%rsp),%xmm4
 2f6a76a:	mulsd  %xmm4,%xmm0
 2f6a76e:	addsd  %xmm3,%xmm0
 2f6a772:	mulsd  %xmm6,%xmm2
 2f6a776:	mulsd  %xmm4,%xmm1
 2f6a77a:	addsd  %xmm2,%xmm1
 2f6a77e:	movsd  %xmm0,0x30(%rsp)
 2f6a784:	movsd  %xmm1,0x38(%rsp)
 2f6a78a:	lea    0x40(%rsp),%rdi
 2f6a78f:	lea    0x1bd00(%r15),%rsi
 2f6a796:	lea    0x30(%rsp),%rdx
 2f6a79b:	movsd  %xmm7,0x8(%rsp)
 2f6a7a1:	call   2f74c30 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a7a6:	movsd  0x10(%rsp),%xmm6
 2f6a7ac:	movsd  0x40(%rsp),%xmm0
 2f6a7b2:	movsd  0x8(%rsp),%xmm1
 2f6a7b8:	mulsd  %xmm1,%xmm0
 2f6a7bc:	mulsd  0x48(%rsp),%xmm1
 2f6a7c2:	movsd  %xmm0,(%r12,%r13,1)
 2f6a7c8:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6a7cf:	add    $0x10,%r13
 2f6a7d3:	dec    %rbx
 2f6a7d6:	je     2f6a540 <<standard_chorus::synth::Synthesizer>::generate_samples+0x110>
 2f6a7dc:	movsd  (%r12,%r13,1),%xmm0
 2f6a7e2:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6a7e9:	movsd  0x1bfb0(%r15),%xmm3
 2f6a7f2:	movsd  0x1bfb8(%r15),%xmm2
 2f6a7fb:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6a804:	lea    0x1bfb0(%r15),%rax
 2f6a80b:	movups %xmm4,(%rax)
 2f6a80e:	movsd  0x1bf28(%r15),%xmm7
 2f6a817:	movsd  0x1bfc0(%r15),%xmm4
 2f6a820:	movsd  %xmm7,0x1bfc0(%r15)
 2f6a829:	cmpb   $0x0,0x1bd38(%r15)
 2f6a831:	jne    2f6a760 <<standard_chorus::synth::Synthesizer>::generate_samples+0x330>
 2f6a837:	mulsd  %xmm4,%xmm3
 2f6a83b:	mulsd  %xmm6,%xmm3
 2f6a83f:	mulsd  %xmm7,%xmm0
 2f6a843:	movsd  0x20(%rsp),%xmm5
 2f6a849:	mulsd  %xmm5,%xmm0
 2f6a84d:	addsd  %xmm3,%xmm0
 2f6a851:	mulsd  %xmm4,%xmm2
 2f6a855:	mulsd  %xmm6,%xmm2
 2f6a859:	mulsd  %xmm7,%xmm1
 2f6a85d:	mulsd  %xmm5,%xmm1
 2f6a861:	addsd  %xmm2,%xmm1
 2f6a865:	jmp    2f6a7c2 <<standard_chorus::synth::Synthesizer>::generate_samples+0x392>
 2f6a86a:	shl    $0x4,%rbp
 2f6a86e:	xor    %ebx,%ebx
 2f6a870:	lea    0x50(%rsp),%r15
 2f6a875:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a880:	mov    %r15,%rdi
 2f6a883:	mov    %r14,%rsi
 2f6a886:	call   2f69c90 <<standard_chorus::synth::Synthesizer>::generate_sample>
 2f6a88b:	movupd 0x50(%rsp),%xmm0
 2f6a891:	movupd %xmm0,(%r12,%rbx,1)
 2f6a897:	add    $0x10,%rbx
 2f6a89b:	cmp    %rbx,%rbp
 2f6a89e:	jne    2f6a880 <<standard_chorus::synth::Synthesizer>::generate_samples+0x450>
 2f6a8a0:	add    $0x658,%rsp
 2f6a8a7:	pop    %rbx
 2f6a8a8:	pop    %r12
 2f6a8aa:	pop    %r13
 2f6a8ac:	pop    %r14
 2f6a8ae:	pop    %r15
 2f6a8b0:	pop    %rbp
 2f6a8b1:	ret
 2f6a8b2:	mov    %rdx,0x28(%rsp)
 2f6a8b7:	mov    %rsi,0x18(%rsp)
 2f6a8bc:	mov    %r12,%rbx
 2f6a8bf:	jmp    2f6a8e7 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4b7>
 2f6a8c1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a8d0:	mov    %r14d,%eax
 2f6a8d3:	shl    $0x4,%eax
 2f6a8d6:	add    %rax,%rbx
 2f6a8d9:	mov    0x8(%rsp),%rbp
 2f6a8de:	sub    %r14,%rbp
 2f6a8e1:	je     2f6aa22 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5f2>
 2f6a8e7:	cmp    $0x20,%rbp
 2f6a8eb:	mov    $0x20,%r14d
 2f6a8f1:	cmovb  %rbp,%r14
 2f6a8f5:	mov    $0x200,%edx
 2f6a8fa:	lea    0x50(%rsp),%rdi
 2f6a8ff:	xor    %esi,%esi
 2f6a901:	call   *0x50a49(%rip)        # 2fbb350 <memset@GLIBC_2.2.5>
 2f6a907:	mov    0x1bde0(%r15),%rsi
 2f6a90e:	cmp    $0x21,%rsi
 2f6a912:	jae    2f6abc9 <<standard_chorus::synth::Synthesizer>::generate_samples+0x799>
 2f6a918:	mov    %rbp,0x8(%rsp)
 2f6a91d:	test   %rsi,%rsi
 2f6a920:	je     2f6a8d0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a922:	imul   $0xde8,%rsi,%rax
 2f6a929:	add    %r15,%rax
 2f6a92c:	mov    %rax,0x20(%rsp)
 2f6a931:	mov    %r14d,%eax
 2f6a934:	and    $0x3e,%eax
 2f6a937:	mov    %rax,0x10(%rsp)
 2f6a93c:	mov    %r14,%r13
 2f6a93f:	shl    $0x4,%r13
 2f6a943:	and    $0xffffffffffffffe0,%r13
 2f6a947:	mov    %r15,%rbp
 2f6a94a:	jmp    2f6a962 <<standard_chorus::synth::Synthesizer>::generate_samples+0x532>
 2f6a94c:	nopl   0x0(%rax)
 2f6a950:	add    $0xde8,%rbp
 2f6a957:	cmp    0x20(%rsp),%rbp
 2f6a95c:	je     2f6a8d0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a962:	movsd  0x1bde8(%r15),%xmm0
 2f6a96b:	mov    %rbp,%rdi
 2f6a96e:	lea    0x1bf30(%r15),%rsi
 2f6a975:	lea    0x1bfa0(%r15),%rdx
 2f6a97c:	lea    0x50(%rsp),%rcx
 2f6a981:	mov    %r14,%r8
 2f6a984:	call   2f611b0 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a989:	cmpq   $0x4,0x8(%rsp)
 2f6a98f:	jae    2f6a9a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x570>
 2f6a991:	xor    %eax,%eax
 2f6a993:	jmp    2f6a9f4 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5c4>
 2f6a995:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9a0:	xor    %eax,%eax
 2f6a9a2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9b0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a9b6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6a9bc:	movupd (%rbx,%rax,1),%xmm2
 2f6a9c1:	addpd  %xmm0,%xmm2
 2f6a9c5:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6a9cb:	addpd  %xmm1,%xmm0
 2f6a9cf:	movupd %xmm2,(%rbx,%rax,1)
 2f6a9d4:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6a9da:	add    $0x20,%rax
 2f6a9de:	cmp    %rax,%r13
 2f6a9e1:	jne    2f6a9b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x580>
 2f6a9e3:	mov    0x10(%rsp),%rcx
 2f6a9e8:	mov    %rcx,%rax
 2f6a9eb:	cmp    %rcx,%r14
 2f6a9ee:	je     2f6a950 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6a9f4:	mov    %r14,%rcx
 2f6a9f7:	sub    %rax,%rcx
 2f6a9fa:	shl    $0x4,%eax
 2f6a9fd:	nopl   (%rax)
 2f6aa00:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa06:	movupd (%rbx,%rax,1),%xmm1
 2f6aa0b:	addpd  %xmm0,%xmm1
 2f6aa0f:	movupd %xmm1,(%rbx,%rax,1)
 2f6aa14:	add    $0x10,%rax
 2f6aa18:	dec    %rcx
 2f6aa1b:	jne    2f6aa00 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5d0>
 2f6aa1d:	jmp    2f6a950 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6aa22:	lea    0x1bfb0(%r15),%rbp
 2f6aa29:	cmpb   $0x1,0x1bd38(%r15)
 2f6aa31:	jne    2f6ab1d <<standard_chorus::synth::Synthesizer>::generate_samples+0x6ed>
 2f6aa37:	lea    0x1bd00(%r15),%r14
 2f6aa3e:	lea    0x50(%rsp),%rbx
 2f6aa43:	lea    0x250(%rsp),%r13
 2f6aa4b:	mov    0x28(%rsp),%rax
 2f6aa50:	jmp    2f6aaba <<standard_chorus::synth::Synthesizer>::generate_samples+0x68a>
 2f6aa52:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa60:	xorpd  %xmm1,%xmm1
 2f6aa64:	addpd  %xmm1,%xmm0
 2f6aa68:	movapd %xmm0,0x250(%rsp)
 2f6aa71:	mov    %rbx,%rdi
 2f6aa74:	mov    %r14,%rsi
 2f6aa77:	mov    %r13,%rdx
 2f6aa7a:	movsd  %xmm4,0x8(%rsp)
 2f6aa80:	call   2f74c30 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6aa85:	mov    0x28(%rsp),%rax
 2f6aa8a:	movsd  0x50(%rsp),%xmm1
 2f6aa90:	movsd  0x8(%rsp),%xmm0
 2f6aa96:	mulsd  %xmm0,%xmm1
 2f6aa9a:	mulsd  0x58(%rsp),%xmm0
 2f6aaa0:	movsd  %xmm1,(%r12)
 2f6aaa6:	movsd  %xmm0,0x8(%r12)
 2f6aaad:	add    $0x10,%r12
 2f6aab1:	cmp    %rax,%r12
 2f6aab4:	je     2f6a8a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6aaba:	movupd 0x1bfb0(%r15),%xmm0
 2f6aac3:	movupd (%r12),%xmm1
 2f6aac9:	movupd %xmm1,0x0(%rbp)
 2f6aace:	movsd  0x1bf28(%r15),%xmm4
 2f6aad7:	movsd  0x1bfc0(%r15),%xmm2
 2f6aae0:	movsd  %xmm4,0x1bfc0(%r15)
 2f6aae9:	cmpb   $0x0,0x1bd38(%r15)
 2f6aaf1:	jne    2f6aa60 <<standard_chorus::synth::Synthesizer>::generate_samples+0x630>
 2f6aaf7:	movapd %xmm0,%xmm1
 2f6aafb:	mulsd  %xmm2,%xmm1
 2f6aaff:	xorpd  %xmm3,%xmm3
 2f6ab03:	mulsd  %xmm3,%xmm4
 2f6ab07:	mulsd  %xmm3,%xmm4
 2f6ab0b:	addsd  %xmm4,%xmm1
 2f6ab0f:	unpckhpd %xmm0,%xmm0
 2f6ab13:	mulsd  %xmm2,%xmm0
 2f6ab17:	addsd  %xmm4,%xmm0
 2f6ab1b:	jmp    2f6aaa0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x670>
 2f6ab1d:	movsd  0x1bf28(%r15),%xmm0
 2f6ab26:	xorpd  %xmm2,%xmm2
 2f6ab2a:	movapd %xmm0,%xmm1
 2f6ab2e:	mulsd  %xmm2,%xmm1
 2f6ab32:	mulsd  %xmm2,%xmm1
 2f6ab36:	unpcklpd %xmm1,%xmm1
 2f6ab3a:	movupd 0x1bfb0(%r15),%xmm2
 2f6ab43:	movupd (%r12),%xmm3
 2f6ab49:	movsd  0x1bfc0(%r15),%xmm4
 2f6ab52:	movupd %xmm3,0x0(%rbp)
 2f6ab57:	unpcklpd %xmm4,%xmm4
 2f6ab5b:	mulpd  %xmm2,%xmm4
 2f6ab5f:	addpd  %xmm1,%xmm4
 2f6ab63:	movupd %xmm4,(%r12)
 2f6ab69:	movapd %xmm0,%xmm2
 2f6ab6d:	unpcklpd %xmm0,%xmm2
 2f6ab71:	mov    $0x10,%eax
 2f6ab76:	mov    0x18(%rsp),%rcx
 2f6ab7b:	nopl   0x0(%rax,%rax,1)
 2f6ab80:	movupd 0x0(%rbp),%xmm3
 2f6ab85:	mulpd  %xmm2,%xmm3
 2f6ab89:	movupd (%r12,%rax,1),%xmm4
 2f6ab8f:	movupd %xmm4,0x0(%rbp)
 2f6ab94:	addpd  %xmm1,%xmm3
 2f6ab98:	movupd %xmm3,(%r12,%rax,1)
 2f6ab9e:	add    $0x10,%rax
 2f6aba2:	cmp    %rax,%rcx
 2f6aba5:	jne    2f6ab80 <<standard_chorus::synth::Synthesizer>::generate_samples+0x750>
 2f6aba7:	movsd  %xmm0,0x1bfc0(%r15)
 2f6abb0:	jmp    2f6a8a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6abb5:	lea    0x4ddfc(%rip),%rcx        # 2fb89b8 <__frame_dummy_init_array_entry+0x488>
 2f6abbc:	mov    $0x20,%edx
 2f6abc1:	xor    %edi,%edi
 2f6abc3:	call   *0x5073f(%rip)        # 2fbb308 <_DYNAMIC+0x330>
 2f6abc9:	lea    0x4de00(%rip),%rcx        # 2fb89d0 <__frame_dummy_init_array_entry+0x4a0>
 2f6abd0:	mov    $0x20,%edx
 2f6abd5:	xor    %edi,%edi
 2f6abd7:	call   *0x5072b(%rip)        # 2fbb308 <_DYNAMIC+0x330>
 2f6abdd:	mov    %r15,%rdi
 2f6abe0:	call   2f6ac00 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6abe5:	movzbl 0x1bfca(%r15),%eax
 2f6abed:	mov    %al,0x18(%rsp)
 2f6abf1:	jmp    2f6a496 <<standard_chorus::synth::Synthesizer>::generate_samples+0x66>
 2f6abf6:	int3
 2f6abf7:	int3
 2f6abf8:	int3
 2f6abf9:	int3
 2f6abfa:	int3
 2f6abfb:	int3
 2f6abfc:	int3
 2f6abfd:	int3
 2f6abfe:	int3
 2f6abff:	int3
