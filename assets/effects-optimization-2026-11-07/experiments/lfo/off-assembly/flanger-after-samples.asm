
0000000002f6a760 <<standard_flanger::synth::Synthesizer>::generate_samples>:
 2f6a760:	push   %rbp
 2f6a761:	push   %r15
 2f6a763:	push   %r14
 2f6a765:	push   %r13
 2f6a767:	push   %r12
 2f6a769:	push   %rbx
 2f6a76a:	sub    $0x658,%rsp
 2f6a771:	mov    %rdx,%rbp
 2f6a774:	mov    %rsi,%r12
 2f6a777:	mov    %rdi,%r14
 2f6a77a:	cmp    $0x2,%rdx
 2f6a77e:	jae    2f6a78e <<standard_flanger::synth::Synthesizer>::generate_samples+0x2e>
 2f6a780:	test   %rbp,%rbp
 2f6a783:	jne    2f6ab9a <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a789:	jmp    2f6abd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a78e:	mov    (%r14),%r15
 2f6a791:	cmpb   $0x0,0x1bfbb(%r15)
 2f6a799:	jne    2f6ab9a <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a79f:	movzbl 0x1bfba(%r15),%eax
 2f6a7a7:	mov    %al,0x18(%rsp)
 2f6a7ab:	cmp    0x1bdb0(%r15),%al
 2f6a7b2:	jne    2f6ab9a <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7b8:	cmpb   $0x0,0x1bfb9(%r15)
 2f6a7c0:	jne    2f6af0d <<standard_flanger::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a7c6:	movb   $0x1,0x1bfb8(%r15)
 2f6a7ce:	mov    %rbp,%rsi
 2f6a7d1:	shl    $0x4,%rsi
 2f6a7d5:	lea    -0x10(%rsi),%rcx
 2f6a7d9:	mov    %ecx,%edx
 2f6a7db:	shr    $0x4,%edx
 2f6a7de:	inc    %edx
 2f6a7e0:	mov    %r12,%rax
 2f6a7e3:	and    $0x7,%edx
 2f6a7e6:	je     2f6a80e <<standard_flanger::synth::Synthesizer>::generate_samples+0xae>
 2f6a7e8:	shl    $0x4,%edx
 2f6a7eb:	xorpd  %xmm0,%xmm0
 2f6a7ef:	mov    %r12,%rax
 2f6a7f2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a800:	movupd %xmm0,(%rax)
 2f6a804:	add    $0x10,%rax
 2f6a808:	add    $0xfffffffffffffff0,%rdx
 2f6a80c:	jne    2f6a800 <<standard_flanger::synth::Synthesizer>::generate_samples+0xa0>
 2f6a80e:	lea    (%r12,%rsi,1),%rdx
 2f6a812:	cmp    $0x70,%rcx
 2f6a816:	jb     2f6a850 <<standard_flanger::synth::Synthesizer>::generate_samples+0xf0>
 2f6a818:	xorpd  %xmm0,%xmm0
 2f6a81c:	nopl   0x0(%rax)
 2f6a820:	movupd %xmm0,(%rax)
 2f6a824:	movupd %xmm0,0x10(%rax)
 2f6a829:	movupd %xmm0,0x20(%rax)
 2f6a82e:	movupd %xmm0,0x30(%rax)
 2f6a833:	movupd %xmm0,0x40(%rax)
 2f6a838:	movupd %xmm0,0x50(%rax)
 2f6a83d:	movupd %xmm0,0x60(%rax)
 2f6a842:	movupd %xmm0,0x70(%rax)
 2f6a847:	sub    $0xffffffffffffff80,%rax
 2f6a84b:	cmp    %rdx,%rax
 2f6a84e:	jne    2f6a820 <<standard_flanger::synth::Synthesizer>::generate_samples+0xc0>
 2f6a850:	cmpb   $0x0,0x18(%rsp)
 2f6a855:	je     2f6abe2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x482>
 2f6a85b:	lea    0x250(%rsp),%rbx
 2f6a863:	jmp    2f6a884 <<standard_flanger::synth::Synthesizer>::generate_samples+0x124>
 2f6a865:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a870:	mov    %r14,%r12
 2f6a873:	test   %rbp,%rbp
 2f6a876:	lea    0x250(%rsp),%rbx
 2f6a87e:	je     2f6abd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a884:	mov    $0x200,%edx
 2f6a889:	lea    0x458(%rsp),%rdi
 2f6a891:	xor    %esi,%esi
 2f6a893:	mov    0x50afe(%rip),%r14        # 2fbb398 <memset@GLIBC_2.2.5>
 2f6a89a:	call   *%r14
 2f6a89d:	movsd  0x1bda0(%r15),%xmm0
 2f6a8a6:	movsd  %xmm0,0x10(%rsp)
 2f6a8ac:	movsd  0x1bda8(%r15),%xmm0
 2f6a8b5:	movsd  %xmm0,0x20(%rsp)
 2f6a8bb:	mov    $0x200,%edx
 2f6a8c0:	mov    %rbx,%rdi
 2f6a8c3:	xor    %esi,%esi
 2f6a8c5:	call   *%r14
 2f6a8c8:	cmp    $0x20,%rbp
 2f6a8cc:	mov    $0x20,%ebx
 2f6a8d1:	cmovb  %rbp,%rbx
 2f6a8d5:	mov    $0x200,%edx
 2f6a8da:	lea    0x50(%rsp),%rdi
 2f6a8df:	xor    %esi,%esi
 2f6a8e1:	call   *%r14
 2f6a8e4:	mov    0x1bdc8(%r15),%rsi
 2f6a8eb:	cmp    $0x21,%rsi
 2f6a8ef:	jae    2f6aee5 <<standard_flanger::synth::Synthesizer>::generate_samples+0x785>
 2f6a8f5:	mov    %rbp,0x8(%rsp)
 2f6a8fa:	test   %rsi,%rsi
 2f6a8fd:	je     2f6aa60 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a903:	imul   $0xde8,%rsi,%rax
 2f6a90a:	add    %r15,%rax
 2f6a90d:	mov    %rax,0x28(%rsp)
 2f6a912:	mov    %rbx,%r13
 2f6a915:	shl    $0x4,%r13
 2f6a919:	mov    %r15,%r14
 2f6a91c:	jmp    2f6a932 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a91e:	xchg   %ax,%ax
 2f6a920:	add    $0xde8,%r14
 2f6a927:	cmp    0x28(%rsp),%r14
 2f6a92c:	je     2f6aa60 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a932:	movsd  0x1bdd0(%r15),%xmm0
 2f6a93b:	mov    %r14,%rdi
 2f6a93e:	lea    0x1bf20(%r15),%rsi
 2f6a945:	lea    0x1bf90(%r15),%rdx
 2f6a94c:	lea    0x250(%rsp),%rbp
 2f6a954:	mov    %rbp,%rcx
 2f6a957:	mov    %rbx,%r8
 2f6a95a:	call   2f61270 <<standard_flanger::voice::Voice>::generate_samples>
 2f6a95f:	lea    0xd48(%r14),%rdi
 2f6a966:	cmpb   $0x2,0x18(%rsp)
 2f6a96b:	jne    2f6a9e0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x280>
 2f6a96d:	mov    %rbp,%rsi
 2f6a970:	mov    %rbx,%rdx
 2f6a973:	lea    0x50(%rsp),%rcx
 2f6a978:	mov    %rbx,%r8
 2f6a97b:	movsd  0x10(%rsp),%xmm0
 2f6a981:	call   2f71600 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a986:	cmpq   $0x2,0x8(%rsp)
 2f6a98c:	jb     2f6aa01 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a98e:	xor    %eax,%eax
 2f6a990:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a999:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a9a2:	addpd  %xmm0,%xmm1
 2f6a9a6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a9ac:	movupd (%r12,%rax,1),%xmm2
 2f6a9b2:	addpd  %xmm0,%xmm2
 2f6a9b6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a9bf:	movupd %xmm2,(%r12,%rax,1)
 2f6a9c5:	add    $0x10,%rax
 2f6a9c9:	cmp    %rax,%r13
 2f6a9cc:	jne    2f6a990 <<standard_flanger::synth::Synthesizer>::generate_samples+0x230>
 2f6a9ce:	jmp    2f6a920 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a9d3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9e0:	mov    %rbp,%rsi
 2f6a9e3:	mov    %rbx,%rdx
 2f6a9e6:	lea    0x50(%rsp),%rcx
 2f6a9eb:	mov    %rbx,%r8
 2f6a9ee:	movsd  0x10(%rsp),%xmm0
 2f6a9f4:	call   2f71aa0 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<true>>
 2f6a9f9:	cmpq   $0x2,0x8(%rsp)
 2f6a9ff:	jae    2f6a98e <<standard_flanger::synth::Synthesizer>::generate_samples+0x22e>
 2f6aa01:	xor    %eax,%eax
 2f6aa03:	mov    %rbx,%rcx
 2f6aa06:	cs nopw 0x0(%rax,%rax,1)
 2f6aa10:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6aa19:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6aa22:	addpd  %xmm0,%xmm1
 2f6aa26:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6aa2f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa35:	movupd (%r12,%rax,1),%xmm1
 2f6aa3b:	addpd  %xmm0,%xmm1
 2f6aa3f:	movupd %xmm1,(%r12,%rax,1)
 2f6aa45:	add    $0x10,%rax
 2f6aa49:	dec    %rcx
 2f6aa4c:	jne    2f6aa10 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2b0>
 2f6aa4e:	jmp    2f6a920 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6aa53:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa60:	mov    %ebx,%r14d
 2f6aa63:	shl    $0x4,%r14d
 2f6aa67:	add    %r12,%r14
 2f6aa6a:	mov    0x8(%rsp),%rbp
 2f6aa6f:	sub    %rbx,%rbp
 2f6aa72:	movsd  -0x2f63c62(%rip),%xmm6        # 6e18 <__abi_tag+0x6b1c>
 2f6aa7a:	subsd  0x20(%rsp),%xmm6
 2f6aa80:	xor    %r13d,%r13d
 2f6aa83:	movsd  %xmm6,0x10(%rsp)
 2f6aa89:	jmp    2f6ab0c <<standard_flanger::synth::Synthesizer>::generate_samples+0x3ac>
 2f6aa8e:	xchg   %ax,%ax
 2f6aa90:	mulsd  %xmm6,%xmm3
 2f6aa94:	movsd  0x20(%rsp),%xmm4
 2f6aa9a:	mulsd  %xmm4,%xmm0
 2f6aa9e:	addsd  %xmm3,%xmm0
 2f6aaa2:	mulsd  %xmm6,%xmm2
 2f6aaa6:	mulsd  %xmm4,%xmm1
 2f6aaaa:	addsd  %xmm2,%xmm1
 2f6aaae:	movsd  %xmm0,0x30(%rsp)
 2f6aab4:	movsd  %xmm1,0x38(%rsp)
 2f6aaba:	lea    0x40(%rsp),%rdi
 2f6aabf:	lea    0x1bd00(%r15),%rsi
 2f6aac6:	lea    0x30(%rsp),%rdx
 2f6aacb:	movsd  %xmm7,0x8(%rsp)
 2f6aad1:	call   2f70960 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6aad6:	movsd  0x10(%rsp),%xmm6
 2f6aadc:	movsd  0x40(%rsp),%xmm0
 2f6aae2:	movsd  0x8(%rsp),%xmm1
 2f6aae8:	mulsd  %xmm1,%xmm0
 2f6aaec:	mulsd  0x48(%rsp),%xmm1
 2f6aaf2:	movsd  %xmm0,(%r12,%r13,1)
 2f6aaf8:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6aaff:	add    $0x10,%r13
 2f6ab03:	dec    %rbx
 2f6ab06:	je     2f6a870 <<standard_flanger::synth::Synthesizer>::generate_samples+0x110>
 2f6ab0c:	movsd  (%r12,%r13,1),%xmm0
 2f6ab12:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6ab19:	movsd  0x1bfa0(%r15),%xmm3
 2f6ab22:	movsd  0x1bfa8(%r15),%xmm2
 2f6ab2b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6ab34:	lea    0x1bfa0(%r15),%rax
 2f6ab3b:	movups %xmm4,(%rax)
 2f6ab3e:	movsd  0x1bf18(%r15),%xmm7
 2f6ab47:	movsd  0x1bfb0(%r15),%xmm4
 2f6ab50:	movsd  %xmm7,0x1bfb0(%r15)
 2f6ab59:	cmpb   $0x0,0x1bd40(%r15)
 2f6ab61:	jne    2f6aa90 <<standard_flanger::synth::Synthesizer>::generate_samples+0x330>
 2f6ab67:	mulsd  %xmm4,%xmm3
 2f6ab6b:	mulsd  %xmm6,%xmm3
 2f6ab6f:	mulsd  %xmm7,%xmm0
 2f6ab73:	movsd  0x20(%rsp),%xmm5
 2f6ab79:	mulsd  %xmm5,%xmm0
 2f6ab7d:	addsd  %xmm3,%xmm0
 2f6ab81:	mulsd  %xmm4,%xmm2
 2f6ab85:	mulsd  %xmm6,%xmm2
 2f6ab89:	mulsd  %xmm7,%xmm1
 2f6ab8d:	mulsd  %xmm5,%xmm1
 2f6ab91:	addsd  %xmm2,%xmm1
 2f6ab95:	jmp    2f6aaf2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x392>
 2f6ab9a:	shl    $0x4,%rbp
 2f6ab9e:	xor    %ebx,%ebx
 2f6aba0:	lea    0x50(%rsp),%r15
 2f6aba5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6abb0:	mov    %r15,%rdi
 2f6abb3:	mov    %r14,%rsi
 2f6abb6:	call   2f69fc0 <<standard_flanger::synth::Synthesizer>::generate_sample>
 2f6abbb:	movupd 0x50(%rsp),%xmm0
 2f6abc1:	movupd %xmm0,(%r12,%rbx,1)
 2f6abc7:	add    $0x10,%rbx
 2f6abcb:	cmp    %rbx,%rbp
 2f6abce:	jne    2f6abb0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x450>
 2f6abd0:	add    $0x658,%rsp
 2f6abd7:	pop    %rbx
 2f6abd8:	pop    %r12
 2f6abda:	pop    %r13
 2f6abdc:	pop    %r14
 2f6abde:	pop    %r15
 2f6abe0:	pop    %rbp
 2f6abe1:	ret
 2f6abe2:	mov    %rdx,0x28(%rsp)
 2f6abe7:	mov    %rsi,0x18(%rsp)
 2f6abec:	mov    %r12,%rbx
 2f6abef:	jmp    2f6ac17 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4b7>
 2f6abf1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac00:	mov    %r14d,%eax
 2f6ac03:	shl    $0x4,%eax
 2f6ac06:	add    %rax,%rbx
 2f6ac09:	mov    0x8(%rsp),%rbp
 2f6ac0e:	sub    %r14,%rbp
 2f6ac11:	je     2f6ad52 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ac17:	cmp    $0x20,%rbp
 2f6ac1b:	mov    $0x20,%r14d
 2f6ac21:	cmovb  %rbp,%r14
 2f6ac25:	mov    $0x200,%edx
 2f6ac2a:	lea    0x50(%rsp),%rdi
 2f6ac2f:	xor    %esi,%esi
 2f6ac31:	call   *0x50761(%rip)        # 2fbb398 <memset@GLIBC_2.2.5>
 2f6ac37:	mov    0x1bdc8(%r15),%rsi
 2f6ac3e:	cmp    $0x21,%rsi
 2f6ac42:	jae    2f6aef9 <<standard_flanger::synth::Synthesizer>::generate_samples+0x799>
 2f6ac48:	mov    %rbp,0x8(%rsp)
 2f6ac4d:	test   %rsi,%rsi
 2f6ac50:	je     2f6ac00 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ac52:	imul   $0xde8,%rsi,%rax
 2f6ac59:	add    %r15,%rax
 2f6ac5c:	mov    %rax,0x20(%rsp)
 2f6ac61:	mov    %r14d,%eax
 2f6ac64:	and    $0x3e,%eax
 2f6ac67:	mov    %rax,0x10(%rsp)
 2f6ac6c:	mov    %r14,%r13
 2f6ac6f:	shl    $0x4,%r13
 2f6ac73:	and    $0xffffffffffffffe0,%r13
 2f6ac77:	mov    %r15,%rbp
 2f6ac7a:	jmp    2f6ac92 <<standard_flanger::synth::Synthesizer>::generate_samples+0x532>
 2f6ac7c:	nopl   0x0(%rax)
 2f6ac80:	add    $0xde8,%rbp
 2f6ac87:	cmp    0x20(%rsp),%rbp
 2f6ac8c:	je     2f6ac00 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ac92:	movsd  0x1bdd0(%r15),%xmm0
 2f6ac9b:	mov    %rbp,%rdi
 2f6ac9e:	lea    0x1bf20(%r15),%rsi
 2f6aca5:	lea    0x1bf90(%r15),%rdx
 2f6acac:	lea    0x50(%rsp),%rcx
 2f6acb1:	mov    %r14,%r8
 2f6acb4:	call   2f61270 <<standard_flanger::voice::Voice>::generate_samples>
 2f6acb9:	cmpq   $0x4,0x8(%rsp)
 2f6acbf:	jae    2f6acd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x570>
 2f6acc1:	xor    %eax,%eax
 2f6acc3:	jmp    2f6ad24 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5c4>
 2f6acc5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6acd0:	xor    %eax,%eax
 2f6acd2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ace0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ace6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6acec:	movupd (%rbx,%rax,1),%xmm2
 2f6acf1:	addpd  %xmm0,%xmm2
 2f6acf5:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6acfb:	addpd  %xmm1,%xmm0
 2f6acff:	movupd %xmm2,(%rbx,%rax,1)
 2f6ad04:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6ad0a:	add    $0x20,%rax
 2f6ad0e:	cmp    %rax,%r13
 2f6ad11:	jne    2f6ace0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x580>
 2f6ad13:	mov    0x10(%rsp),%rcx
 2f6ad18:	mov    %rcx,%rax
 2f6ad1b:	cmp    %rcx,%r14
 2f6ad1e:	je     2f6ac80 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad24:	mov    %r14,%rcx
 2f6ad27:	sub    %rax,%rcx
 2f6ad2a:	shl    $0x4,%eax
 2f6ad2d:	nopl   (%rax)
 2f6ad30:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ad36:	movupd (%rbx,%rax,1),%xmm1
 2f6ad3b:	addpd  %xmm0,%xmm1
 2f6ad3f:	movupd %xmm1,(%rbx,%rax,1)
 2f6ad44:	add    $0x10,%rax
 2f6ad48:	dec    %rcx
 2f6ad4b:	jne    2f6ad30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5d0>
 2f6ad4d:	jmp    2f6ac80 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad52:	lea    0x1bfa0(%r15),%rbp
 2f6ad59:	cmpb   $0x1,0x1bd40(%r15)
 2f6ad61:	jne    2f6ae4d <<standard_flanger::synth::Synthesizer>::generate_samples+0x6ed>
 2f6ad67:	lea    0x1bd00(%r15),%r14
 2f6ad6e:	lea    0x50(%rsp),%rbx
 2f6ad73:	lea    0x250(%rsp),%r13
 2f6ad7b:	mov    0x28(%rsp),%rax
 2f6ad80:	jmp    2f6adea <<standard_flanger::synth::Synthesizer>::generate_samples+0x68a>
 2f6ad82:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ad90:	xorpd  %xmm1,%xmm1
 2f6ad94:	addpd  %xmm1,%xmm0
 2f6ad98:	movapd %xmm0,0x250(%rsp)
 2f6ada1:	mov    %rbx,%rdi
 2f6ada4:	mov    %r14,%rsi
 2f6ada7:	mov    %r13,%rdx
 2f6adaa:	movsd  %xmm4,0x8(%rsp)
 2f6adb0:	call   2f70960 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6adb5:	mov    0x28(%rsp),%rax
 2f6adba:	movsd  0x50(%rsp),%xmm1
 2f6adc0:	movsd  0x8(%rsp),%xmm0
 2f6adc6:	mulsd  %xmm0,%xmm1
 2f6adca:	mulsd  0x58(%rsp),%xmm0
 2f6add0:	movsd  %xmm1,(%r12)
 2f6add6:	movsd  %xmm0,0x8(%r12)
 2f6addd:	add    $0x10,%r12
 2f6ade1:	cmp    %rax,%r12
 2f6ade4:	je     2f6abd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6adea:	movupd 0x1bfa0(%r15),%xmm0
 2f6adf3:	movupd (%r12),%xmm1
 2f6adf9:	movupd %xmm1,0x0(%rbp)
 2f6adfe:	movsd  0x1bf18(%r15),%xmm4
 2f6ae07:	movsd  0x1bfb0(%r15),%xmm2
 2f6ae10:	movsd  %xmm4,0x1bfb0(%r15)
 2f6ae19:	cmpb   $0x0,0x1bd40(%r15)
 2f6ae21:	jne    2f6ad90 <<standard_flanger::synth::Synthesizer>::generate_samples+0x630>
 2f6ae27:	movapd %xmm0,%xmm1
 2f6ae2b:	mulsd  %xmm2,%xmm1
 2f6ae2f:	xorpd  %xmm3,%xmm3
 2f6ae33:	mulsd  %xmm3,%xmm4
 2f6ae37:	mulsd  %xmm3,%xmm4
 2f6ae3b:	addsd  %xmm4,%xmm1
 2f6ae3f:	unpckhpd %xmm0,%xmm0
 2f6ae43:	mulsd  %xmm2,%xmm0
 2f6ae47:	addsd  %xmm4,%xmm0
 2f6ae4b:	jmp    2f6add0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x670>
 2f6ae4d:	movsd  0x1bf18(%r15),%xmm0
 2f6ae56:	xorpd  %xmm2,%xmm2
 2f6ae5a:	movapd %xmm0,%xmm1
 2f6ae5e:	mulsd  %xmm2,%xmm1
 2f6ae62:	mulsd  %xmm2,%xmm1
 2f6ae66:	unpcklpd %xmm1,%xmm1
 2f6ae6a:	movupd 0x1bfa0(%r15),%xmm2
 2f6ae73:	movupd (%r12),%xmm3
 2f6ae79:	movsd  0x1bfb0(%r15),%xmm4
 2f6ae82:	movupd %xmm3,0x0(%rbp)
 2f6ae87:	unpcklpd %xmm4,%xmm4
 2f6ae8b:	mulpd  %xmm2,%xmm4
 2f6ae8f:	addpd  %xmm1,%xmm4
 2f6ae93:	movupd %xmm4,(%r12)
 2f6ae99:	movapd %xmm0,%xmm2
 2f6ae9d:	unpcklpd %xmm0,%xmm2
 2f6aea1:	mov    $0x10,%eax
 2f6aea6:	mov    0x18(%rsp),%rcx
 2f6aeab:	nopl   0x0(%rax,%rax,1)
 2f6aeb0:	movupd 0x0(%rbp),%xmm3
 2f6aeb5:	mulpd  %xmm2,%xmm3
 2f6aeb9:	movupd (%r12,%rax,1),%xmm4
 2f6aebf:	movupd %xmm4,0x0(%rbp)
 2f6aec4:	addpd  %xmm1,%xmm3
 2f6aec8:	movupd %xmm3,(%r12,%rax,1)
 2f6aece:	add    $0x10,%rax
 2f6aed2:	cmp    %rax,%rcx
 2f6aed5:	jne    2f6aeb0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x750>
 2f6aed7:	movsd  %xmm0,0x1bfb0(%r15)
 2f6aee0:	jmp    2f6abd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6aee5:	lea    0x4db0c(%rip),%rcx        # 2fb89f8 <__frame_dummy_init_array_entry+0x488>
 2f6aeec:	mov    $0x20,%edx
 2f6aef1:	xor    %edi,%edi
 2f6aef3:	call   *0x5044f(%rip)        # 2fbb348 <_DYNAMIC+0x330>
 2f6aef9:	lea    0x4db10(%rip),%rcx        # 2fb8a10 <__frame_dummy_init_array_entry+0x4a0>
 2f6af00:	mov    $0x20,%edx
 2f6af05:	xor    %edi,%edi
 2f6af07:	call   *0x5043b(%rip)        # 2fbb348 <_DYNAMIC+0x330>
 2f6af0d:	mov    %r15,%rdi
 2f6af10:	call   2f6af30 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6af15:	movzbl 0x1bfba(%r15),%eax
 2f6af1d:	mov    %al,0x18(%rsp)
 2f6af21:	jmp    2f6a7c6 <<standard_flanger::synth::Synthesizer>::generate_samples+0x66>
 2f6af26:	int3
 2f6af27:	int3
 2f6af28:	int3
 2f6af29:	int3
 2f6af2a:	int3
 2f6af2b:	int3
 2f6af2c:	int3
 2f6af2d:	int3
 2f6af2e:	int3
 2f6af2f:	int3
