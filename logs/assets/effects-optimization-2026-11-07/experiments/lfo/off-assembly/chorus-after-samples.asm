
0000000002f6a480 <<standard_chorus::synth::Synthesizer>::generate_samples>:
 2f6a480:	push   %rbp
 2f6a481:	push   %r15
 2f6a483:	push   %r14
 2f6a485:	push   %r13
 2f6a487:	push   %r12
 2f6a489:	push   %rbx
 2f6a48a:	sub    $0x658,%rsp
 2f6a491:	mov    %rdx,%rbp
 2f6a494:	mov    %rsi,%r12
 2f6a497:	mov    %rdi,%r14
 2f6a49a:	cmp    $0x2,%rdx
 2f6a49e:	jae    2f6a4ae <<standard_chorus::synth::Synthesizer>::generate_samples+0x2e>
 2f6a4a0:	test   %rbp,%rbp
 2f6a4a3:	jne    2f6a8ba <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4a9:	jmp    2f6a8f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a4ae:	mov    (%r14),%r15
 2f6a4b1:	cmpb   $0x0,0x1bfd3(%r15)
 2f6a4b9:	jne    2f6a8ba <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4bf:	movzbl 0x1bfd2(%r15),%eax
 2f6a4c7:	mov    %al,0x18(%rsp)
 2f6a4cb:	cmp    0x1bdd0(%r15),%al
 2f6a4d2:	jne    2f6a8ba <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4d8:	cmpb   $0x0,0x1bfd1(%r15)
 2f6a4e0:	jne    2f6ac2d <<standard_chorus::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a4e6:	movb   $0x1,0x1bfd0(%r15)
 2f6a4ee:	mov    %rbp,%rsi
 2f6a4f1:	shl    $0x4,%rsi
 2f6a4f5:	lea    -0x10(%rsi),%rcx
 2f6a4f9:	mov    %ecx,%edx
 2f6a4fb:	shr    $0x4,%edx
 2f6a4fe:	inc    %edx
 2f6a500:	mov    %r12,%rax
 2f6a503:	and    $0x7,%edx
 2f6a506:	je     2f6a52e <<standard_chorus::synth::Synthesizer>::generate_samples+0xae>
 2f6a508:	shl    $0x4,%edx
 2f6a50b:	xorpd  %xmm0,%xmm0
 2f6a50f:	mov    %r12,%rax
 2f6a512:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a520:	movupd %xmm0,(%rax)
 2f6a524:	add    $0x10,%rax
 2f6a528:	add    $0xfffffffffffffff0,%rdx
 2f6a52c:	jne    2f6a520 <<standard_chorus::synth::Synthesizer>::generate_samples+0xa0>
 2f6a52e:	lea    (%r12,%rsi,1),%rdx
 2f6a532:	cmp    $0x70,%rcx
 2f6a536:	jb     2f6a570 <<standard_chorus::synth::Synthesizer>::generate_samples+0xf0>
 2f6a538:	xorpd  %xmm0,%xmm0
 2f6a53c:	nopl   0x0(%rax)
 2f6a540:	movupd %xmm0,(%rax)
 2f6a544:	movupd %xmm0,0x10(%rax)
 2f6a549:	movupd %xmm0,0x20(%rax)
 2f6a54e:	movupd %xmm0,0x30(%rax)
 2f6a553:	movupd %xmm0,0x40(%rax)
 2f6a558:	movupd %xmm0,0x50(%rax)
 2f6a55d:	movupd %xmm0,0x60(%rax)
 2f6a562:	movupd %xmm0,0x70(%rax)
 2f6a567:	sub    $0xffffffffffffff80,%rax
 2f6a56b:	cmp    %rdx,%rax
 2f6a56e:	jne    2f6a540 <<standard_chorus::synth::Synthesizer>::generate_samples+0xc0>
 2f6a570:	cmpb   $0x0,0x18(%rsp)
 2f6a575:	je     2f6a902 <<standard_chorus::synth::Synthesizer>::generate_samples+0x482>
 2f6a57b:	lea    0x250(%rsp),%rbx
 2f6a583:	jmp    2f6a5a4 <<standard_chorus::synth::Synthesizer>::generate_samples+0x124>
 2f6a585:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a590:	mov    %r14,%r12
 2f6a593:	test   %rbp,%rbp
 2f6a596:	lea    0x250(%rsp),%rbx
 2f6a59e:	je     2f6a8f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a5a4:	mov    $0x200,%edx
 2f6a5a9:	lea    0x458(%rsp),%rdi
 2f6a5b1:	xor    %esi,%esi
 2f6a5b3:	mov    0x50d26(%rip),%r14        # 2fbb2e0 <memset@GLIBC_2.2.5>
 2f6a5ba:	call   *%r14
 2f6a5bd:	movsd  0x1bdc0(%r15),%xmm0
 2f6a5c6:	movsd  %xmm0,0x10(%rsp)
 2f6a5cc:	movsd  0x1bdc8(%r15),%xmm0
 2f6a5d5:	movsd  %xmm0,0x20(%rsp)
 2f6a5db:	mov    $0x200,%edx
 2f6a5e0:	mov    %rbx,%rdi
 2f6a5e3:	xor    %esi,%esi
 2f6a5e5:	call   *%r14
 2f6a5e8:	cmp    $0x20,%rbp
 2f6a5ec:	mov    $0x20,%ebx
 2f6a5f1:	cmovb  %rbp,%rbx
 2f6a5f5:	mov    $0x200,%edx
 2f6a5fa:	lea    0x50(%rsp),%rdi
 2f6a5ff:	xor    %esi,%esi
 2f6a601:	call   *%r14
 2f6a604:	mov    0x1bde8(%r15),%rsi
 2f6a60b:	cmp    $0x21,%rsi
 2f6a60f:	jae    2f6ac05 <<standard_chorus::synth::Synthesizer>::generate_samples+0x785>
 2f6a615:	mov    %rbp,0x8(%rsp)
 2f6a61a:	test   %rsi,%rsi
 2f6a61d:	je     2f6a780 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a623:	imul   $0xde8,%rsi,%rax
 2f6a62a:	add    %r15,%rax
 2f6a62d:	mov    %rax,0x28(%rsp)
 2f6a632:	mov    %rbx,%r13
 2f6a635:	shl    $0x4,%r13
 2f6a639:	mov    %r15,%r14
 2f6a63c:	jmp    2f6a652 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a63e:	xchg   %ax,%ax
 2f6a640:	add    $0xde8,%r14
 2f6a647:	cmp    0x28(%rsp),%r14
 2f6a64c:	je     2f6a780 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a652:	movsd  0x1bdf0(%r15),%xmm0
 2f6a65b:	mov    %r14,%rdi
 2f6a65e:	lea    0x1bf38(%r15),%rsi
 2f6a665:	lea    0x1bfa8(%r15),%rdx
 2f6a66c:	lea    0x250(%rsp),%rbp
 2f6a674:	mov    %rbp,%rcx
 2f6a677:	mov    %rbx,%r8
 2f6a67a:	call   2f61200 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a67f:	lea    0xd48(%r14),%rdi
 2f6a686:	cmpb   $0x2,0x18(%rsp)
 2f6a68b:	jne    2f6a700 <<standard_chorus::synth::Synthesizer>::generate_samples+0x280>
 2f6a68d:	mov    %rbp,%rsi
 2f6a690:	mov    %rbx,%rdx
 2f6a693:	lea    0x50(%rsp),%rcx
 2f6a698:	mov    %rbx,%r8
 2f6a69b:	movsd  0x10(%rsp),%xmm0
 2f6a6a1:	call   2f71590 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a6a6:	cmpq   $0x2,0x8(%rsp)
 2f6a6ac:	jb     2f6a721 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a6ae:	xor    %eax,%eax
 2f6a6b0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a6b9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a6c2:	addpd  %xmm0,%xmm1
 2f6a6c6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a6cc:	movupd (%r12,%rax,1),%xmm2
 2f6a6d2:	addpd  %xmm0,%xmm2
 2f6a6d6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a6df:	movupd %xmm2,(%r12,%rax,1)
 2f6a6e5:	add    $0x10,%rax
 2f6a6e9:	cmp    %rax,%r13
 2f6a6ec:	jne    2f6a6b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x230>
 2f6a6ee:	jmp    2f6a640 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a6f3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a700:	mov    %rbp,%rsi
 2f6a703:	mov    %rbx,%rdx
 2f6a706:	lea    0x50(%rsp),%rcx
 2f6a70b:	mov    %rbx,%r8
 2f6a70e:	movsd  0x10(%rsp),%xmm0
 2f6a714:	call   2f71a30 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<true>>
 2f6a719:	cmpq   $0x2,0x8(%rsp)
 2f6a71f:	jae    2f6a6ae <<standard_chorus::synth::Synthesizer>::generate_samples+0x22e>
 2f6a721:	xor    %eax,%eax
 2f6a723:	mov    %rbx,%rcx
 2f6a726:	cs nopw 0x0(%rax,%rax,1)
 2f6a730:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a739:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a742:	addpd  %xmm0,%xmm1
 2f6a746:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a74f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a755:	movupd (%r12,%rax,1),%xmm1
 2f6a75b:	addpd  %xmm0,%xmm1
 2f6a75f:	movupd %xmm1,(%r12,%rax,1)
 2f6a765:	add    $0x10,%rax
 2f6a769:	dec    %rcx
 2f6a76c:	jne    2f6a730 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2b0>
 2f6a76e:	jmp    2f6a640 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a773:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a780:	mov    %ebx,%r14d
 2f6a783:	shl    $0x4,%r14d
 2f6a787:	add    %r12,%r14
 2f6a78a:	mov    0x8(%rsp),%rbp
 2f6a78f:	sub    %rbx,%rbp
 2f6a792:	movsd  -0x2f6399a(%rip),%xmm6        # 6e00 <__abi_tag+0x6b04>
 2f6a79a:	subsd  0x20(%rsp),%xmm6
 2f6a7a0:	xor    %r13d,%r13d
 2f6a7a3:	movsd  %xmm6,0x10(%rsp)
 2f6a7a9:	jmp    2f6a82c <<standard_chorus::synth::Synthesizer>::generate_samples+0x3ac>
 2f6a7ae:	xchg   %ax,%ax
 2f6a7b0:	mulsd  %xmm6,%xmm3
 2f6a7b4:	movsd  0x20(%rsp),%xmm4
 2f6a7ba:	mulsd  %xmm4,%xmm0
 2f6a7be:	addsd  %xmm3,%xmm0
 2f6a7c2:	mulsd  %xmm6,%xmm2
 2f6a7c6:	mulsd  %xmm4,%xmm1
 2f6a7ca:	addsd  %xmm2,%xmm1
 2f6a7ce:	movsd  %xmm0,0x30(%rsp)
 2f6a7d4:	movsd  %xmm1,0x38(%rsp)
 2f6a7da:	lea    0x40(%rsp),%rdi
 2f6a7df:	lea    0x1bd00(%r15),%rsi
 2f6a7e6:	lea    0x30(%rsp),%rdx
 2f6a7eb:	movsd  %xmm7,0x8(%rsp)
 2f6a7f1:	call   2f6feb0 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a7f6:	movsd  0x10(%rsp),%xmm6
 2f6a7fc:	movsd  0x40(%rsp),%xmm0
 2f6a802:	movsd  0x8(%rsp),%xmm1
 2f6a808:	mulsd  %xmm1,%xmm0
 2f6a80c:	mulsd  0x48(%rsp),%xmm1
 2f6a812:	movsd  %xmm0,(%r12,%r13,1)
 2f6a818:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6a81f:	add    $0x10,%r13
 2f6a823:	dec    %rbx
 2f6a826:	je     2f6a590 <<standard_chorus::synth::Synthesizer>::generate_samples+0x110>
 2f6a82c:	movsd  (%r12,%r13,1),%xmm0
 2f6a832:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6a839:	movsd  0x1bfb8(%r15),%xmm3
 2f6a842:	movsd  0x1bfc0(%r15),%xmm2
 2f6a84b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6a854:	lea    0x1bfb8(%r15),%rax
 2f6a85b:	movups %xmm4,(%rax)
 2f6a85e:	movsd  0x1bf30(%r15),%xmm7
 2f6a867:	movsd  0x1bfc8(%r15),%xmm4
 2f6a870:	movsd  %xmm7,0x1bfc8(%r15)
 2f6a879:	cmpb   $0x0,0x1bd38(%r15)
 2f6a881:	jne    2f6a7b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x330>
 2f6a887:	mulsd  %xmm4,%xmm3
 2f6a88b:	mulsd  %xmm6,%xmm3
 2f6a88f:	mulsd  %xmm7,%xmm0
 2f6a893:	movsd  0x20(%rsp),%xmm5
 2f6a899:	mulsd  %xmm5,%xmm0
 2f6a89d:	addsd  %xmm3,%xmm0
 2f6a8a1:	mulsd  %xmm4,%xmm2
 2f6a8a5:	mulsd  %xmm6,%xmm2
 2f6a8a9:	mulsd  %xmm7,%xmm1
 2f6a8ad:	mulsd  %xmm5,%xmm1
 2f6a8b1:	addsd  %xmm2,%xmm1
 2f6a8b5:	jmp    2f6a812 <<standard_chorus::synth::Synthesizer>::generate_samples+0x392>
 2f6a8ba:	shl    $0x4,%rbp
 2f6a8be:	xor    %ebx,%ebx
 2f6a8c0:	lea    0x50(%rsp),%r15
 2f6a8c5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a8d0:	mov    %r15,%rdi
 2f6a8d3:	mov    %r14,%rsi
 2f6a8d6:	call   2f69ce0 <<standard_chorus::synth::Synthesizer>::generate_sample>
 2f6a8db:	movupd 0x50(%rsp),%xmm0
 2f6a8e1:	movupd %xmm0,(%r12,%rbx,1)
 2f6a8e7:	add    $0x10,%rbx
 2f6a8eb:	cmp    %rbx,%rbp
 2f6a8ee:	jne    2f6a8d0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x450>
 2f6a8f0:	add    $0x658,%rsp
 2f6a8f7:	pop    %rbx
 2f6a8f8:	pop    %r12
 2f6a8fa:	pop    %r13
 2f6a8fc:	pop    %r14
 2f6a8fe:	pop    %r15
 2f6a900:	pop    %rbp
 2f6a901:	ret
 2f6a902:	mov    %rdx,0x28(%rsp)
 2f6a907:	mov    %rsi,0x18(%rsp)
 2f6a90c:	mov    %r12,%rbx
 2f6a90f:	jmp    2f6a937 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4b7>
 2f6a911:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a920:	mov    %r14d,%eax
 2f6a923:	shl    $0x4,%eax
 2f6a926:	add    %rax,%rbx
 2f6a929:	mov    0x8(%rsp),%rbp
 2f6a92e:	sub    %r14,%rbp
 2f6a931:	je     2f6aa72 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5f2>
 2f6a937:	cmp    $0x20,%rbp
 2f6a93b:	mov    $0x20,%r14d
 2f6a941:	cmovb  %rbp,%r14
 2f6a945:	mov    $0x200,%edx
 2f6a94a:	lea    0x50(%rsp),%rdi
 2f6a94f:	xor    %esi,%esi
 2f6a951:	call   *0x50989(%rip)        # 2fbb2e0 <memset@GLIBC_2.2.5>
 2f6a957:	mov    0x1bde8(%r15),%rsi
 2f6a95e:	cmp    $0x21,%rsi
 2f6a962:	jae    2f6ac19 <<standard_chorus::synth::Synthesizer>::generate_samples+0x799>
 2f6a968:	mov    %rbp,0x8(%rsp)
 2f6a96d:	test   %rsi,%rsi
 2f6a970:	je     2f6a920 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a972:	imul   $0xde8,%rsi,%rax
 2f6a979:	add    %r15,%rax
 2f6a97c:	mov    %rax,0x20(%rsp)
 2f6a981:	mov    %r14d,%eax
 2f6a984:	and    $0x3e,%eax
 2f6a987:	mov    %rax,0x10(%rsp)
 2f6a98c:	mov    %r14,%r13
 2f6a98f:	shl    $0x4,%r13
 2f6a993:	and    $0xffffffffffffffe0,%r13
 2f6a997:	mov    %r15,%rbp
 2f6a99a:	jmp    2f6a9b2 <<standard_chorus::synth::Synthesizer>::generate_samples+0x532>
 2f6a99c:	nopl   0x0(%rax)
 2f6a9a0:	add    $0xde8,%rbp
 2f6a9a7:	cmp    0x20(%rsp),%rbp
 2f6a9ac:	je     2f6a920 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a9b2:	movsd  0x1bdf0(%r15),%xmm0
 2f6a9bb:	mov    %rbp,%rdi
 2f6a9be:	lea    0x1bf38(%r15),%rsi
 2f6a9c5:	lea    0x1bfa8(%r15),%rdx
 2f6a9cc:	lea    0x50(%rsp),%rcx
 2f6a9d1:	mov    %r14,%r8
 2f6a9d4:	call   2f61200 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a9d9:	cmpq   $0x4,0x8(%rsp)
 2f6a9df:	jae    2f6a9f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x570>
 2f6a9e1:	xor    %eax,%eax
 2f6a9e3:	jmp    2f6aa44 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5c4>
 2f6a9e5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9f0:	xor    %eax,%eax
 2f6a9f2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa00:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa06:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6aa0c:	movupd (%rbx,%rax,1),%xmm2
 2f6aa11:	addpd  %xmm0,%xmm2
 2f6aa15:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6aa1b:	addpd  %xmm1,%xmm0
 2f6aa1f:	movupd %xmm2,(%rbx,%rax,1)
 2f6aa24:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6aa2a:	add    $0x20,%rax
 2f6aa2e:	cmp    %rax,%r13
 2f6aa31:	jne    2f6aa00 <<standard_chorus::synth::Synthesizer>::generate_samples+0x580>
 2f6aa33:	mov    0x10(%rsp),%rcx
 2f6aa38:	mov    %rcx,%rax
 2f6aa3b:	cmp    %rcx,%r14
 2f6aa3e:	je     2f6a9a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6aa44:	mov    %r14,%rcx
 2f6aa47:	sub    %rax,%rcx
 2f6aa4a:	shl    $0x4,%eax
 2f6aa4d:	nopl   (%rax)
 2f6aa50:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa56:	movupd (%rbx,%rax,1),%xmm1
 2f6aa5b:	addpd  %xmm0,%xmm1
 2f6aa5f:	movupd %xmm1,(%rbx,%rax,1)
 2f6aa64:	add    $0x10,%rax
 2f6aa68:	dec    %rcx
 2f6aa6b:	jne    2f6aa50 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5d0>
 2f6aa6d:	jmp    2f6a9a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6aa72:	lea    0x1bfb8(%r15),%rbp
 2f6aa79:	cmpb   $0x1,0x1bd38(%r15)
 2f6aa81:	jne    2f6ab6d <<standard_chorus::synth::Synthesizer>::generate_samples+0x6ed>
 2f6aa87:	lea    0x1bd00(%r15),%r14
 2f6aa8e:	lea    0x50(%rsp),%rbx
 2f6aa93:	lea    0x250(%rsp),%r13
 2f6aa9b:	mov    0x28(%rsp),%rax
 2f6aaa0:	jmp    2f6ab0a <<standard_chorus::synth::Synthesizer>::generate_samples+0x68a>
 2f6aaa2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aab0:	xorpd  %xmm1,%xmm1
 2f6aab4:	addpd  %xmm1,%xmm0
 2f6aab8:	movapd %xmm0,0x250(%rsp)
 2f6aac1:	mov    %rbx,%rdi
 2f6aac4:	mov    %r14,%rsi
 2f6aac7:	mov    %r13,%rdx
 2f6aaca:	movsd  %xmm4,0x8(%rsp)
 2f6aad0:	call   2f6feb0 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6aad5:	mov    0x28(%rsp),%rax
 2f6aada:	movsd  0x50(%rsp),%xmm1
 2f6aae0:	movsd  0x8(%rsp),%xmm0
 2f6aae6:	mulsd  %xmm0,%xmm1
 2f6aaea:	mulsd  0x58(%rsp),%xmm0
 2f6aaf0:	movsd  %xmm1,(%r12)
 2f6aaf6:	movsd  %xmm0,0x8(%r12)
 2f6aafd:	add    $0x10,%r12
 2f6ab01:	cmp    %rax,%r12
 2f6ab04:	je     2f6a8f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6ab0a:	movupd 0x1bfb8(%r15),%xmm0
 2f6ab13:	movupd (%r12),%xmm1
 2f6ab19:	movupd %xmm1,0x0(%rbp)
 2f6ab1e:	movsd  0x1bf30(%r15),%xmm4
 2f6ab27:	movsd  0x1bfc8(%r15),%xmm2
 2f6ab30:	movsd  %xmm4,0x1bfc8(%r15)
 2f6ab39:	cmpb   $0x0,0x1bd38(%r15)
 2f6ab41:	jne    2f6aab0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x630>
 2f6ab47:	movapd %xmm0,%xmm1
 2f6ab4b:	mulsd  %xmm2,%xmm1
 2f6ab4f:	xorpd  %xmm3,%xmm3
 2f6ab53:	mulsd  %xmm3,%xmm4
 2f6ab57:	mulsd  %xmm3,%xmm4
 2f6ab5b:	addsd  %xmm4,%xmm1
 2f6ab5f:	unpckhpd %xmm0,%xmm0
 2f6ab63:	mulsd  %xmm2,%xmm0
 2f6ab67:	addsd  %xmm4,%xmm0
 2f6ab6b:	jmp    2f6aaf0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x670>
 2f6ab6d:	movsd  0x1bf30(%r15),%xmm0
 2f6ab76:	xorpd  %xmm2,%xmm2
 2f6ab7a:	movapd %xmm0,%xmm1
 2f6ab7e:	mulsd  %xmm2,%xmm1
 2f6ab82:	mulsd  %xmm2,%xmm1
 2f6ab86:	unpcklpd %xmm1,%xmm1
 2f6ab8a:	movupd 0x1bfb8(%r15),%xmm2
 2f6ab93:	movupd (%r12),%xmm3
 2f6ab99:	movsd  0x1bfc8(%r15),%xmm4
 2f6aba2:	movupd %xmm3,0x0(%rbp)
 2f6aba7:	unpcklpd %xmm4,%xmm4
 2f6abab:	mulpd  %xmm2,%xmm4
 2f6abaf:	addpd  %xmm1,%xmm4
 2f6abb3:	movupd %xmm4,(%r12)
 2f6abb9:	movapd %xmm0,%xmm2
 2f6abbd:	unpcklpd %xmm0,%xmm2
 2f6abc1:	mov    $0x10,%eax
 2f6abc6:	mov    0x18(%rsp),%rcx
 2f6abcb:	nopl   0x0(%rax,%rax,1)
 2f6abd0:	movupd 0x0(%rbp),%xmm3
 2f6abd5:	mulpd  %xmm2,%xmm3
 2f6abd9:	movupd (%r12,%rax,1),%xmm4
 2f6abdf:	movupd %xmm4,0x0(%rbp)
 2f6abe4:	addpd  %xmm1,%xmm3
 2f6abe8:	movupd %xmm3,(%r12,%rax,1)
 2f6abee:	add    $0x10,%rax
 2f6abf2:	cmp    %rax,%rcx
 2f6abf5:	jne    2f6abd0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x750>
 2f6abf7:	movsd  %xmm0,0x1bfc8(%r15)
 2f6ac00:	jmp    2f6a8f0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6ac05:	lea    0x4dd3c(%rip),%rcx        # 2fb8948 <__frame_dummy_init_array_entry+0x488>
 2f6ac0c:	mov    $0x20,%edx
 2f6ac11:	xor    %edi,%edi
 2f6ac13:	call   *0x5067f(%rip)        # 2fbb298 <_DYNAMIC+0x330>
 2f6ac19:	lea    0x4dd40(%rip),%rcx        # 2fb8960 <__frame_dummy_init_array_entry+0x4a0>
 2f6ac20:	mov    $0x20,%edx
 2f6ac25:	xor    %edi,%edi
 2f6ac27:	call   *0x5066b(%rip)        # 2fbb298 <_DYNAMIC+0x330>
 2f6ac2d:	mov    %r15,%rdi
 2f6ac30:	call   2f6ac50 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6ac35:	movzbl 0x1bfd2(%r15),%eax
 2f6ac3d:	mov    %al,0x18(%rsp)
 2f6ac41:	jmp    2f6a4e6 <<standard_chorus::synth::Synthesizer>::generate_samples+0x66>
 2f6ac46:	int3
 2f6ac47:	int3
 2f6ac48:	int3
 2f6ac49:	int3
 2f6ac4a:	int3
 2f6ac4b:	int3
 2f6ac4c:	int3
 2f6ac4d:	int3
 2f6ac4e:	int3
 2f6ac4f:	int3
