
0000000002f6a6c0 <<standard_flanger::synth::Synthesizer>::generate_samples>:
 2f6a6c0:	push   %rbp
 2f6a6c1:	push   %r15
 2f6a6c3:	push   %r14
 2f6a6c5:	push   %r13
 2f6a6c7:	push   %r12
 2f6a6c9:	push   %rbx
 2f6a6ca:	sub    $0x658,%rsp
 2f6a6d1:	mov    %rdx,%rbp
 2f6a6d4:	mov    %rsi,%r12
 2f6a6d7:	mov    %rdi,%r14
 2f6a6da:	cmp    $0x2,%rdx
 2f6a6de:	jae    2f6a6ee <<standard_flanger::synth::Synthesizer>::generate_samples+0x2e>
 2f6a6e0:	test   %rbp,%rbp
 2f6a6e3:	jne    2f6aafa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a6e9:	jmp    2f6ab30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a6ee:	mov    (%r14),%r15
 2f6a6f1:	cmpb   $0x0,0x1bfb3(%r15)
 2f6a6f9:	jne    2f6aafa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a6ff:	movzbl 0x1bfb2(%r15),%eax
 2f6a707:	mov    %al,0x18(%rsp)
 2f6a70b:	cmp    0x1bda8(%r15),%al
 2f6a712:	jne    2f6aafa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a718:	cmpb   $0x0,0x1bfb1(%r15)
 2f6a720:	jne    2f6ae6d <<standard_flanger::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a726:	movb   $0x1,0x1bfb0(%r15)
 2f6a72e:	mov    %rbp,%rsi
 2f6a731:	shl    $0x4,%rsi
 2f6a735:	lea    -0x10(%rsi),%rcx
 2f6a739:	mov    %ecx,%edx
 2f6a73b:	shr    $0x4,%edx
 2f6a73e:	inc    %edx
 2f6a740:	mov    %r12,%rax
 2f6a743:	and    $0x7,%edx
 2f6a746:	je     2f6a76e <<standard_flanger::synth::Synthesizer>::generate_samples+0xae>
 2f6a748:	shl    $0x4,%edx
 2f6a74b:	xorpd  %xmm0,%xmm0
 2f6a74f:	mov    %r12,%rax
 2f6a752:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a760:	movupd %xmm0,(%rax)
 2f6a764:	add    $0x10,%rax
 2f6a768:	add    $0xfffffffffffffff0,%rdx
 2f6a76c:	jne    2f6a760 <<standard_flanger::synth::Synthesizer>::generate_samples+0xa0>
 2f6a76e:	lea    (%r12,%rsi,1),%rdx
 2f6a772:	cmp    $0x70,%rcx
 2f6a776:	jb     2f6a7b0 <<standard_flanger::synth::Synthesizer>::generate_samples+0xf0>
 2f6a778:	xorpd  %xmm0,%xmm0
 2f6a77c:	nopl   0x0(%rax)
 2f6a780:	movupd %xmm0,(%rax)
 2f6a784:	movupd %xmm0,0x10(%rax)
 2f6a789:	movupd %xmm0,0x20(%rax)
 2f6a78e:	movupd %xmm0,0x30(%rax)
 2f6a793:	movupd %xmm0,0x40(%rax)
 2f6a798:	movupd %xmm0,0x50(%rax)
 2f6a79d:	movupd %xmm0,0x60(%rax)
 2f6a7a2:	movupd %xmm0,0x70(%rax)
 2f6a7a7:	sub    $0xffffffffffffff80,%rax
 2f6a7ab:	cmp    %rdx,%rax
 2f6a7ae:	jne    2f6a780 <<standard_flanger::synth::Synthesizer>::generate_samples+0xc0>
 2f6a7b0:	cmpb   $0x0,0x18(%rsp)
 2f6a7b5:	je     2f6ab42 <<standard_flanger::synth::Synthesizer>::generate_samples+0x482>
 2f6a7bb:	lea    0x250(%rsp),%rbx
 2f6a7c3:	jmp    2f6a7e4 <<standard_flanger::synth::Synthesizer>::generate_samples+0x124>
 2f6a7c5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a7d0:	mov    %r14,%r12
 2f6a7d3:	test   %rbp,%rbp
 2f6a7d6:	lea    0x250(%rsp),%rbx
 2f6a7de:	je     2f6ab30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a7e4:	mov    $0x200,%edx
 2f6a7e9:	lea    0x458(%rsp),%rdi
 2f6a7f1:	xor    %esi,%esi
 2f6a7f3:	mov    0x50afe(%rip),%r14        # 2fbb2f8 <memset@GLIBC_2.2.5>
 2f6a7fa:	call   *%r14
 2f6a7fd:	movsd  0x1bd98(%r15),%xmm0
 2f6a806:	movsd  %xmm0,0x10(%rsp)
 2f6a80c:	movsd  0x1bda0(%r15),%xmm0
 2f6a815:	movsd  %xmm0,0x20(%rsp)
 2f6a81b:	mov    $0x200,%edx
 2f6a820:	mov    %rbx,%rdi
 2f6a823:	xor    %esi,%esi
 2f6a825:	call   *%r14
 2f6a828:	cmp    $0x20,%rbp
 2f6a82c:	mov    $0x20,%ebx
 2f6a831:	cmovb  %rbp,%rbx
 2f6a835:	mov    $0x200,%edx
 2f6a83a:	lea    0x50(%rsp),%rdi
 2f6a83f:	xor    %esi,%esi
 2f6a841:	call   *%r14
 2f6a844:	mov    0x1bdc0(%r15),%rsi
 2f6a84b:	cmp    $0x21,%rsi
 2f6a84f:	jae    2f6ae45 <<standard_flanger::synth::Synthesizer>::generate_samples+0x785>
 2f6a855:	mov    %rbp,0x8(%rsp)
 2f6a85a:	test   %rsi,%rsi
 2f6a85d:	je     2f6a9c0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a863:	imul   $0xde8,%rsi,%rax
 2f6a86a:	add    %r15,%rax
 2f6a86d:	mov    %rax,0x28(%rsp)
 2f6a872:	mov    %rbx,%r13
 2f6a875:	shl    $0x4,%r13
 2f6a879:	mov    %r15,%r14
 2f6a87c:	jmp    2f6a892 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a87e:	xchg   %ax,%ax
 2f6a880:	add    $0xde8,%r14
 2f6a887:	cmp    0x28(%rsp),%r14
 2f6a88c:	je     2f6a9c0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a892:	movsd  0x1bdc8(%r15),%xmm0
 2f6a89b:	mov    %r14,%rdi
 2f6a89e:	lea    0x1bf18(%r15),%rsi
 2f6a8a5:	lea    0x1bf88(%r15),%rdx
 2f6a8ac:	lea    0x250(%rsp),%rbp
 2f6a8b4:	mov    %rbp,%rcx
 2f6a8b7:	mov    %rbx,%r8
 2f6a8ba:	call   2f61230 <<standard_flanger::voice::Voice>::generate_samples>
 2f6a8bf:	lea    0xd48(%r14),%rdi
 2f6a8c6:	cmpb   $0x2,0x18(%rsp)
 2f6a8cb:	jne    2f6a940 <<standard_flanger::synth::Synthesizer>::generate_samples+0x280>
 2f6a8cd:	mov    %rbp,%rsi
 2f6a8d0:	mov    %rbx,%rdx
 2f6a8d3:	lea    0x50(%rsp),%rcx
 2f6a8d8:	mov    %rbx,%r8
 2f6a8db:	movsd  0x10(%rsp),%xmm0
 2f6a8e1:	call   2f71560 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a8e6:	cmpq   $0x2,0x8(%rsp)
 2f6a8ec:	jb     2f6a961 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a8ee:	xor    %eax,%eax
 2f6a8f0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a8f9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a902:	addpd  %xmm0,%xmm1
 2f6a906:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a90c:	movupd (%r12,%rax,1),%xmm2
 2f6a912:	addpd  %xmm0,%xmm2
 2f6a916:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a91f:	movupd %xmm2,(%r12,%rax,1)
 2f6a925:	add    $0x10,%rax
 2f6a929:	cmp    %rax,%r13
 2f6a92c:	jne    2f6a8f0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x230>
 2f6a92e:	jmp    2f6a880 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a933:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a940:	mov    %rbp,%rsi
 2f6a943:	mov    %rbx,%rdx
 2f6a946:	lea    0x50(%rsp),%rcx
 2f6a94b:	mov    %rbx,%r8
 2f6a94e:	movsd  0x10(%rsp),%xmm0
 2f6a954:	call   2f71a00 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<true>>
 2f6a959:	cmpq   $0x2,0x8(%rsp)
 2f6a95f:	jae    2f6a8ee <<standard_flanger::synth::Synthesizer>::generate_samples+0x22e>
 2f6a961:	xor    %eax,%eax
 2f6a963:	mov    %rbx,%rcx
 2f6a966:	cs nopw 0x0(%rax,%rax,1)
 2f6a970:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a979:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a982:	addpd  %xmm0,%xmm1
 2f6a986:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a98f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a995:	movupd (%r12,%rax,1),%xmm1
 2f6a99b:	addpd  %xmm0,%xmm1
 2f6a99f:	movupd %xmm1,(%r12,%rax,1)
 2f6a9a5:	add    $0x10,%rax
 2f6a9a9:	dec    %rcx
 2f6a9ac:	jne    2f6a970 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2b0>
 2f6a9ae:	jmp    2f6a880 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a9b3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9c0:	mov    %ebx,%r14d
 2f6a9c3:	shl    $0x4,%r14d
 2f6a9c7:	add    %r12,%r14
 2f6a9ca:	mov    0x8(%rsp),%rbp
 2f6a9cf:	sub    %rbx,%rbp
 2f6a9d2:	movsd  -0x2f63bd2(%rip),%xmm6        # 6e08 <__abi_tag+0x6b0c>
 2f6a9da:	subsd  0x20(%rsp),%xmm6
 2f6a9e0:	xor    %r13d,%r13d
 2f6a9e3:	movsd  %xmm6,0x10(%rsp)
 2f6a9e9:	jmp    2f6aa6c <<standard_flanger::synth::Synthesizer>::generate_samples+0x3ac>
 2f6a9ee:	xchg   %ax,%ax
 2f6a9f0:	mulsd  %xmm6,%xmm3
 2f6a9f4:	movsd  0x20(%rsp),%xmm4
 2f6a9fa:	mulsd  %xmm4,%xmm0
 2f6a9fe:	addsd  %xmm3,%xmm0
 2f6aa02:	mulsd  %xmm6,%xmm2
 2f6aa06:	mulsd  %xmm4,%xmm1
 2f6aa0a:	addsd  %xmm2,%xmm1
 2f6aa0e:	movsd  %xmm0,0x30(%rsp)
 2f6aa14:	movsd  %xmm1,0x38(%rsp)
 2f6aa1a:	lea    0x40(%rsp),%rdi
 2f6aa1f:	lea    0x1bd00(%r15),%rsi
 2f6aa26:	lea    0x30(%rsp),%rdx
 2f6aa2b:	movsd  %xmm7,0x8(%rsp)
 2f6aa31:	call   2f708c0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6aa36:	movsd  0x10(%rsp),%xmm6
 2f6aa3c:	movsd  0x40(%rsp),%xmm0
 2f6aa42:	movsd  0x8(%rsp),%xmm1
 2f6aa48:	mulsd  %xmm1,%xmm0
 2f6aa4c:	mulsd  0x48(%rsp),%xmm1
 2f6aa52:	movsd  %xmm0,(%r12,%r13,1)
 2f6aa58:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6aa5f:	add    $0x10,%r13
 2f6aa63:	dec    %rbx
 2f6aa66:	je     2f6a7d0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x110>
 2f6aa6c:	movsd  (%r12,%r13,1),%xmm0
 2f6aa72:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6aa79:	movsd  0x1bf98(%r15),%xmm3
 2f6aa82:	movsd  0x1bfa0(%r15),%xmm2
 2f6aa8b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6aa94:	lea    0x1bf98(%r15),%rax
 2f6aa9b:	movups %xmm4,(%rax)
 2f6aa9e:	movsd  0x1bf10(%r15),%xmm7
 2f6aaa7:	movsd  0x1bfa8(%r15),%xmm4
 2f6aab0:	movsd  %xmm7,0x1bfa8(%r15)
 2f6aab9:	cmpb   $0x0,0x1bd40(%r15)
 2f6aac1:	jne    2f6a9f0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x330>
 2f6aac7:	mulsd  %xmm4,%xmm3
 2f6aacb:	mulsd  %xmm6,%xmm3
 2f6aacf:	mulsd  %xmm7,%xmm0
 2f6aad3:	movsd  0x20(%rsp),%xmm5
 2f6aad9:	mulsd  %xmm5,%xmm0
 2f6aadd:	addsd  %xmm3,%xmm0
 2f6aae1:	mulsd  %xmm4,%xmm2
 2f6aae5:	mulsd  %xmm6,%xmm2
 2f6aae9:	mulsd  %xmm7,%xmm1
 2f6aaed:	mulsd  %xmm5,%xmm1
 2f6aaf1:	addsd  %xmm2,%xmm1
 2f6aaf5:	jmp    2f6aa52 <<standard_flanger::synth::Synthesizer>::generate_samples+0x392>
 2f6aafa:	shl    $0x4,%rbp
 2f6aafe:	xor    %ebx,%ebx
 2f6ab00:	lea    0x50(%rsp),%r15
 2f6ab05:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ab10:	mov    %r15,%rdi
 2f6ab13:	mov    %r14,%rsi
 2f6ab16:	call   2f69f20 <<standard_flanger::synth::Synthesizer>::generate_sample>
 2f6ab1b:	movupd 0x50(%rsp),%xmm0
 2f6ab21:	movupd %xmm0,(%r12,%rbx,1)
 2f6ab27:	add    $0x10,%rbx
 2f6ab2b:	cmp    %rbx,%rbp
 2f6ab2e:	jne    2f6ab10 <<standard_flanger::synth::Synthesizer>::generate_samples+0x450>
 2f6ab30:	add    $0x658,%rsp
 2f6ab37:	pop    %rbx
 2f6ab38:	pop    %r12
 2f6ab3a:	pop    %r13
 2f6ab3c:	pop    %r14
 2f6ab3e:	pop    %r15
 2f6ab40:	pop    %rbp
 2f6ab41:	ret
 2f6ab42:	mov    %rdx,0x28(%rsp)
 2f6ab47:	mov    %rsi,0x18(%rsp)
 2f6ab4c:	mov    %r12,%rbx
 2f6ab4f:	jmp    2f6ab77 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4b7>
 2f6ab51:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ab60:	mov    %r14d,%eax
 2f6ab63:	shl    $0x4,%eax
 2f6ab66:	add    %rax,%rbx
 2f6ab69:	mov    0x8(%rsp),%rbp
 2f6ab6e:	sub    %r14,%rbp
 2f6ab71:	je     2f6acb2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ab77:	cmp    $0x20,%rbp
 2f6ab7b:	mov    $0x20,%r14d
 2f6ab81:	cmovb  %rbp,%r14
 2f6ab85:	mov    $0x200,%edx
 2f6ab8a:	lea    0x50(%rsp),%rdi
 2f6ab8f:	xor    %esi,%esi
 2f6ab91:	call   *0x50761(%rip)        # 2fbb2f8 <memset@GLIBC_2.2.5>
 2f6ab97:	mov    0x1bdc0(%r15),%rsi
 2f6ab9e:	cmp    $0x21,%rsi
 2f6aba2:	jae    2f6ae59 <<standard_flanger::synth::Synthesizer>::generate_samples+0x799>
 2f6aba8:	mov    %rbp,0x8(%rsp)
 2f6abad:	test   %rsi,%rsi
 2f6abb0:	je     2f6ab60 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6abb2:	imul   $0xde8,%rsi,%rax
 2f6abb9:	add    %r15,%rax
 2f6abbc:	mov    %rax,0x20(%rsp)
 2f6abc1:	mov    %r14d,%eax
 2f6abc4:	and    $0x3e,%eax
 2f6abc7:	mov    %rax,0x10(%rsp)
 2f6abcc:	mov    %r14,%r13
 2f6abcf:	shl    $0x4,%r13
 2f6abd3:	and    $0xffffffffffffffe0,%r13
 2f6abd7:	mov    %r15,%rbp
 2f6abda:	jmp    2f6abf2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x532>
 2f6abdc:	nopl   0x0(%rax)
 2f6abe0:	add    $0xde8,%rbp
 2f6abe7:	cmp    0x20(%rsp),%rbp
 2f6abec:	je     2f6ab60 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6abf2:	movsd  0x1bdc8(%r15),%xmm0
 2f6abfb:	mov    %rbp,%rdi
 2f6abfe:	lea    0x1bf18(%r15),%rsi
 2f6ac05:	lea    0x1bf88(%r15),%rdx
 2f6ac0c:	lea    0x50(%rsp),%rcx
 2f6ac11:	mov    %r14,%r8
 2f6ac14:	call   2f61230 <<standard_flanger::voice::Voice>::generate_samples>
 2f6ac19:	cmpq   $0x4,0x8(%rsp)
 2f6ac1f:	jae    2f6ac30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x570>
 2f6ac21:	xor    %eax,%eax
 2f6ac23:	jmp    2f6ac84 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5c4>
 2f6ac25:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac30:	xor    %eax,%eax
 2f6ac32:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac40:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ac46:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6ac4c:	movupd (%rbx,%rax,1),%xmm2
 2f6ac51:	addpd  %xmm0,%xmm2
 2f6ac55:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6ac5b:	addpd  %xmm1,%xmm0
 2f6ac5f:	movupd %xmm2,(%rbx,%rax,1)
 2f6ac64:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6ac6a:	add    $0x20,%rax
 2f6ac6e:	cmp    %rax,%r13
 2f6ac71:	jne    2f6ac40 <<standard_flanger::synth::Synthesizer>::generate_samples+0x580>
 2f6ac73:	mov    0x10(%rsp),%rcx
 2f6ac78:	mov    %rcx,%rax
 2f6ac7b:	cmp    %rcx,%r14
 2f6ac7e:	je     2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ac84:	mov    %r14,%rcx
 2f6ac87:	sub    %rax,%rcx
 2f6ac8a:	shl    $0x4,%eax
 2f6ac8d:	nopl   (%rax)
 2f6ac90:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ac96:	movupd (%rbx,%rax,1),%xmm1
 2f6ac9b:	addpd  %xmm0,%xmm1
 2f6ac9f:	movupd %xmm1,(%rbx,%rax,1)
 2f6aca4:	add    $0x10,%rax
 2f6aca8:	dec    %rcx
 2f6acab:	jne    2f6ac90 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5d0>
 2f6acad:	jmp    2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6acb2:	lea    0x1bf98(%r15),%rbp
 2f6acb9:	cmpb   $0x1,0x1bd40(%r15)
 2f6acc1:	jne    2f6adad <<standard_flanger::synth::Synthesizer>::generate_samples+0x6ed>
 2f6acc7:	lea    0x1bd00(%r15),%r14
 2f6acce:	lea    0x50(%rsp),%rbx
 2f6acd3:	lea    0x250(%rsp),%r13
 2f6acdb:	mov    0x28(%rsp),%rax
 2f6ace0:	jmp    2f6ad4a <<standard_flanger::synth::Synthesizer>::generate_samples+0x68a>
 2f6ace2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6acf0:	xorpd  %xmm1,%xmm1
 2f6acf4:	addpd  %xmm1,%xmm0
 2f6acf8:	movapd %xmm0,0x250(%rsp)
 2f6ad01:	mov    %rbx,%rdi
 2f6ad04:	mov    %r14,%rsi
 2f6ad07:	mov    %r13,%rdx
 2f6ad0a:	movsd  %xmm4,0x8(%rsp)
 2f6ad10:	call   2f708c0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6ad15:	mov    0x28(%rsp),%rax
 2f6ad1a:	movsd  0x50(%rsp),%xmm1
 2f6ad20:	movsd  0x8(%rsp),%xmm0
 2f6ad26:	mulsd  %xmm0,%xmm1
 2f6ad2a:	mulsd  0x58(%rsp),%xmm0
 2f6ad30:	movsd  %xmm1,(%r12)
 2f6ad36:	movsd  %xmm0,0x8(%r12)
 2f6ad3d:	add    $0x10,%r12
 2f6ad41:	cmp    %rax,%r12
 2f6ad44:	je     2f6ab30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6ad4a:	movupd 0x1bf98(%r15),%xmm0
 2f6ad53:	movupd (%r12),%xmm1
 2f6ad59:	movupd %xmm1,0x0(%rbp)
 2f6ad5e:	movsd  0x1bf10(%r15),%xmm4
 2f6ad67:	movsd  0x1bfa8(%r15),%xmm2
 2f6ad70:	movsd  %xmm4,0x1bfa8(%r15)
 2f6ad79:	cmpb   $0x0,0x1bd40(%r15)
 2f6ad81:	jne    2f6acf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x630>
 2f6ad87:	movapd %xmm0,%xmm1
 2f6ad8b:	mulsd  %xmm2,%xmm1
 2f6ad8f:	xorpd  %xmm3,%xmm3
 2f6ad93:	mulsd  %xmm3,%xmm4
 2f6ad97:	mulsd  %xmm3,%xmm4
 2f6ad9b:	addsd  %xmm4,%xmm1
 2f6ad9f:	unpckhpd %xmm0,%xmm0
 2f6ada3:	mulsd  %xmm2,%xmm0
 2f6ada7:	addsd  %xmm4,%xmm0
 2f6adab:	jmp    2f6ad30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x670>
 2f6adad:	movsd  0x1bf10(%r15),%xmm0
 2f6adb6:	xorpd  %xmm2,%xmm2
 2f6adba:	movapd %xmm0,%xmm1
 2f6adbe:	mulsd  %xmm2,%xmm1
 2f6adc2:	mulsd  %xmm2,%xmm1
 2f6adc6:	unpcklpd %xmm1,%xmm1
 2f6adca:	movupd 0x1bf98(%r15),%xmm2
 2f6add3:	movupd (%r12),%xmm3
 2f6add9:	movsd  0x1bfa8(%r15),%xmm4
 2f6ade2:	movupd %xmm3,0x0(%rbp)
 2f6ade7:	unpcklpd %xmm4,%xmm4
 2f6adeb:	mulpd  %xmm2,%xmm4
 2f6adef:	addpd  %xmm1,%xmm4
 2f6adf3:	movupd %xmm4,(%r12)
 2f6adf9:	movapd %xmm0,%xmm2
 2f6adfd:	unpcklpd %xmm0,%xmm2
 2f6ae01:	mov    $0x10,%eax
 2f6ae06:	mov    0x18(%rsp),%rcx
 2f6ae0b:	nopl   0x0(%rax,%rax,1)
 2f6ae10:	movupd 0x0(%rbp),%xmm3
 2f6ae15:	mulpd  %xmm2,%xmm3
 2f6ae19:	movupd (%r12,%rax,1),%xmm4
 2f6ae1f:	movupd %xmm4,0x0(%rbp)
 2f6ae24:	addpd  %xmm1,%xmm3
 2f6ae28:	movupd %xmm3,(%r12,%rax,1)
 2f6ae2e:	add    $0x10,%rax
 2f6ae32:	cmp    %rax,%rcx
 2f6ae35:	jne    2f6ae10 <<standard_flanger::synth::Synthesizer>::generate_samples+0x750>
 2f6ae37:	movsd  %xmm0,0x1bfa8(%r15)
 2f6ae40:	jmp    2f6ab30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6ae45:	lea    0x4db0c(%rip),%rcx        # 2fb8958 <__frame_dummy_init_array_entry+0x488>
 2f6ae4c:	mov    $0x20,%edx
 2f6ae51:	xor    %edi,%edi
 2f6ae53:	call   *0x5044f(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
 2f6ae59:	lea    0x4db10(%rip),%rcx        # 2fb8970 <__frame_dummy_init_array_entry+0x4a0>
 2f6ae60:	mov    $0x20,%edx
 2f6ae65:	xor    %edi,%edi
 2f6ae67:	call   *0x5043b(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
 2f6ae6d:	mov    %r15,%rdi
 2f6ae70:	call   2f6ae90 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6ae75:	movzbl 0x1bfb2(%r15),%eax
 2f6ae7d:	mov    %al,0x18(%rsp)
 2f6ae81:	jmp    2f6a726 <<standard_flanger::synth::Synthesizer>::generate_samples+0x66>
 2f6ae86:	int3
 2f6ae87:	int3
 2f6ae88:	int3
 2f6ae89:	int3
 2f6ae8a:	int3
 2f6ae8b:	int3
 2f6ae8c:	int3
 2f6ae8d:	int3
 2f6ae8e:	int3
 2f6ae8f:	int3
