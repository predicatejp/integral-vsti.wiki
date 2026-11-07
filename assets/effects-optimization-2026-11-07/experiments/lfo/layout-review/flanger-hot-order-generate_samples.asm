
@EXPERIMENT_ROOT@/experiments/layout/hot-order/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a780 <<standard_flanger::synth::Synthesizer>::generate_samples>:
 2f6a780:	push   %rbp
 2f6a781:	push   %r15
 2f6a783:	push   %r14
 2f6a785:	push   %r13
 2f6a787:	push   %r12
 2f6a789:	push   %rbx
 2f6a78a:	sub    $0x658,%rsp
 2f6a791:	mov    %rdx,%rbp
 2f6a794:	mov    %rsi,%r12
 2f6a797:	mov    %rdi,%r14
 2f6a79a:	cmp    $0x2,%rdx
 2f6a79e:	jae    2f6a7ae <<standard_flanger::synth::Synthesizer>::generate_samples+0x2e>
 2f6a7a0:	test   %rbp,%rbp
 2f6a7a3:	jne    2f6abba <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7a9:	jmp    2f6abf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a7ae:	mov    (%r14),%r15
 2f6a7b1:	cmpb   $0x0,0x1bee9(%r15)
 2f6a7b9:	jne    2f6abba <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7bf:	movzbl 0x1bee8(%r15),%eax
 2f6a7c7:	mov    %al,0x18(%rsp)
 2f6a7cb:	cmp    0x1bf18(%r15),%al
 2f6a7d2:	jne    2f6abba <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7d8:	cmpb   $0x0,0x1beeb(%r15)
 2f6a7e0:	jne    2f6af2d <<standard_flanger::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a7e6:	movb   $0x1,0x1beea(%r15)
 2f6a7ee:	mov    %rbp,%rsi
 2f6a7f1:	shl    $0x4,%rsi
 2f6a7f5:	lea    -0x10(%rsi),%rcx
 2f6a7f9:	mov    %ecx,%edx
 2f6a7fb:	shr    $0x4,%edx
 2f6a7fe:	inc    %edx
 2f6a800:	mov    %r12,%rax
 2f6a803:	and    $0x7,%edx
 2f6a806:	je     2f6a82e <<standard_flanger::synth::Synthesizer>::generate_samples+0xae>
 2f6a808:	shl    $0x4,%edx
 2f6a80b:	xorpd  %xmm0,%xmm0
 2f6a80f:	mov    %r12,%rax
 2f6a812:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a820:	movupd %xmm0,(%rax)
 2f6a824:	add    $0x10,%rax
 2f6a828:	add    $0xfffffffffffffff0,%rdx
 2f6a82c:	jne    2f6a820 <<standard_flanger::synth::Synthesizer>::generate_samples+0xa0>
 2f6a82e:	lea    (%r12,%rsi,1),%rdx
 2f6a832:	cmp    $0x70,%rcx
 2f6a836:	jb     2f6a870 <<standard_flanger::synth::Synthesizer>::generate_samples+0xf0>
 2f6a838:	xorpd  %xmm0,%xmm0
 2f6a83c:	nopl   0x0(%rax)
 2f6a840:	movupd %xmm0,(%rax)
 2f6a844:	movupd %xmm0,0x10(%rax)
 2f6a849:	movupd %xmm0,0x20(%rax)
 2f6a84e:	movupd %xmm0,0x30(%rax)
 2f6a853:	movupd %xmm0,0x40(%rax)
 2f6a858:	movupd %xmm0,0x50(%rax)
 2f6a85d:	movupd %xmm0,0x60(%rax)
 2f6a862:	movupd %xmm0,0x70(%rax)
 2f6a867:	sub    $0xffffffffffffff80,%rax
 2f6a86b:	cmp    %rdx,%rax
 2f6a86e:	jne    2f6a840 <<standard_flanger::synth::Synthesizer>::generate_samples+0xc0>
 2f6a870:	cmpb   $0x0,0x18(%rsp)
 2f6a875:	je     2f6ac02 <<standard_flanger::synth::Synthesizer>::generate_samples+0x482>
 2f6a87b:	lea    0x250(%rsp),%rbx
 2f6a883:	jmp    2f6a8a4 <<standard_flanger::synth::Synthesizer>::generate_samples+0x124>
 2f6a885:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a890:	mov    %r14,%r12
 2f6a893:	test   %rbp,%rbp
 2f6a896:	lea    0x250(%rsp),%rbx
 2f6a89e:	je     2f6abf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a8a4:	mov    $0x200,%edx
 2f6a8a9:	lea    0x458(%rsp),%rdi
 2f6a8b1:	xor    %esi,%esi
 2f6a8b3:	mov    0x50b3e(%rip),%r14        # 2fbb3f8 <memset@GLIBC_2.2.5>
 2f6a8ba:	call   *%r14
 2f6a8bd:	movsd  0x1bf08(%r15),%xmm0
 2f6a8c6:	movsd  %xmm0,0x10(%rsp)
 2f6a8cc:	movsd  0x1bf10(%r15),%xmm0
 2f6a8d5:	movsd  %xmm0,0x20(%rsp)
 2f6a8db:	mov    $0x200,%edx
 2f6a8e0:	mov    %rbx,%rdi
 2f6a8e3:	xor    %esi,%esi
 2f6a8e5:	call   *%r14
 2f6a8e8:	cmp    $0x20,%rbp
 2f6a8ec:	mov    $0x20,%ebx
 2f6a8f1:	cmovb  %rbp,%rbx
 2f6a8f5:	mov    $0x200,%edx
 2f6a8fa:	lea    0x50(%rsp),%rdi
 2f6a8ff:	xor    %esi,%esi
 2f6a901:	call   *%r14
 2f6a904:	mov    0x1bd10(%r15),%rsi
 2f6a90b:	cmp    $0x21,%rsi
 2f6a90f:	jae    2f6af05 <<standard_flanger::synth::Synthesizer>::generate_samples+0x785>
 2f6a915:	mov    %rbp,0x8(%rsp)
 2f6a91a:	test   %rsi,%rsi
 2f6a91d:	je     2f6aa80 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a923:	imul   $0xde8,%rsi,%rax
 2f6a92a:	add    %r15,%rax
 2f6a92d:	mov    %rax,0x28(%rsp)
 2f6a932:	mov    %rbx,%r13
 2f6a935:	shl    $0x4,%r13
 2f6a939:	mov    %r15,%r14
 2f6a93c:	jmp    2f6a952 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a93e:	xchg   %ax,%ax
 2f6a940:	add    $0xde8,%r14
 2f6a947:	cmp    0x28(%rsp),%r14
 2f6a94c:	je     2f6aa80 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a952:	movsd  0x1bd18(%r15),%xmm0
 2f6a95b:	mov    %r14,%rdi
 2f6a95e:	lea    0x1be68(%r15),%rsi
 2f6a965:	lea    0x1bed8(%r15),%rdx
 2f6a96c:	lea    0x250(%rsp),%rbp
 2f6a974:	mov    %rbp,%rcx
 2f6a977:	mov    %rbx,%r8
 2f6a97a:	call   2f61290 <<standard_flanger::voice::Voice>::generate_samples>
 2f6a97f:	lea    0xd48(%r14),%rdi
 2f6a986:	cmpb   $0x2,0x18(%rsp)
 2f6a98b:	jne    2f6aa00 <<standard_flanger::synth::Synthesizer>::generate_samples+0x280>
 2f6a98d:	mov    %rbp,%rsi
 2f6a990:	mov    %rbx,%rdx
 2f6a993:	lea    0x50(%rsp),%rcx
 2f6a998:	mov    %rbx,%r8
 2f6a99b:	movsd  0x10(%rsp),%xmm0
 2f6a9a1:	call   2f71660 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a9a6:	cmpq   $0x2,0x8(%rsp)
 2f6a9ac:	jb     2f6aa21 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a9ae:	xor    %eax,%eax
 2f6a9b0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a9b9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a9c2:	addpd  %xmm0,%xmm1
 2f6a9c6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a9cc:	movupd (%r12,%rax,1),%xmm2
 2f6a9d2:	addpd  %xmm0,%xmm2
 2f6a9d6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a9df:	movupd %xmm2,(%r12,%rax,1)
 2f6a9e5:	add    $0x10,%rax
 2f6a9e9:	cmp    %rax,%r13
 2f6a9ec:	jne    2f6a9b0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x230>
 2f6a9ee:	jmp    2f6a940 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a9f3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa00:	mov    %rbp,%rsi
 2f6aa03:	mov    %rbx,%rdx
 2f6aa06:	lea    0x50(%rsp),%rcx
 2f6aa0b:	mov    %rbx,%r8
 2f6aa0e:	movsd  0x10(%rsp),%xmm0
 2f6aa14:	call   2f71b00 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<true>>
 2f6aa19:	cmpq   $0x2,0x8(%rsp)
 2f6aa1f:	jae    2f6a9ae <<standard_flanger::synth::Synthesizer>::generate_samples+0x22e>
 2f6aa21:	xor    %eax,%eax
 2f6aa23:	mov    %rbx,%rcx
 2f6aa26:	cs nopw 0x0(%rax,%rax,1)
 2f6aa30:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6aa39:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6aa42:	addpd  %xmm0,%xmm1
 2f6aa46:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6aa4f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa55:	movupd (%r12,%rax,1),%xmm1
 2f6aa5b:	addpd  %xmm0,%xmm1
 2f6aa5f:	movupd %xmm1,(%r12,%rax,1)
 2f6aa65:	add    $0x10,%rax
 2f6aa69:	dec    %rcx
 2f6aa6c:	jne    2f6aa30 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2b0>
 2f6aa6e:	jmp    2f6a940 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6aa73:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa80:	mov    %ebx,%r14d
 2f6aa83:	shl    $0x4,%r14d
 2f6aa87:	add    %r12,%r14
 2f6aa8a:	mov    0x8(%rsp),%rbp
 2f6aa8f:	sub    %rbx,%rbp
 2f6aa92:	movsd  -0x2f63c82(%rip),%xmm6        # 6e18 <__abi_tag+0x6b1c>
 2f6aa9a:	subsd  0x20(%rsp),%xmm6
 2f6aaa0:	xor    %r13d,%r13d
 2f6aaa3:	movsd  %xmm6,0x10(%rsp)
 2f6aaa9:	jmp    2f6ab2c <<standard_flanger::synth::Synthesizer>::generate_samples+0x3ac>
 2f6aaae:	xchg   %ax,%ax
 2f6aab0:	mulsd  %xmm6,%xmm3
 2f6aab4:	movsd  0x20(%rsp),%xmm4
 2f6aaba:	mulsd  %xmm4,%xmm0
 2f6aabe:	addsd  %xmm3,%xmm0
 2f6aac2:	mulsd  %xmm6,%xmm2
 2f6aac6:	mulsd  %xmm4,%xmm1
 2f6aaca:	addsd  %xmm2,%xmm1
 2f6aace:	movsd  %xmm0,0x30(%rsp)
 2f6aad4:	movsd  %xmm1,0x38(%rsp)
 2f6aada:	lea    0x40(%rsp),%rdi
 2f6aadf:	lea    0x1bf20(%r15),%rsi
 2f6aae6:	lea    0x30(%rsp),%rdx
 2f6aaeb:	movsd  %xmm7,0x8(%rsp)
 2f6aaf1:	call   2f709c0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6aaf6:	movsd  0x10(%rsp),%xmm6
 2f6aafc:	movsd  0x40(%rsp),%xmm0
 2f6ab02:	movsd  0x8(%rsp),%xmm1
 2f6ab08:	mulsd  %xmm1,%xmm0
 2f6ab0c:	mulsd  0x48(%rsp),%xmm1
 2f6ab12:	movsd  %xmm0,(%r12,%r13,1)
 2f6ab18:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6ab1f:	add    $0x10,%r13
 2f6ab23:	dec    %rbx
 2f6ab26:	je     2f6a890 <<standard_flanger::synth::Synthesizer>::generate_samples+0x110>
 2f6ab2c:	movsd  (%r12,%r13,1),%xmm0
 2f6ab32:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6ab39:	movsd  0x1bef0(%r15),%xmm3
 2f6ab42:	movsd  0x1bef8(%r15),%xmm2
 2f6ab4b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6ab54:	lea    0x1bef0(%r15),%rax
 2f6ab5b:	movups %xmm4,(%rax)
 2f6ab5e:	movsd  0x1be60(%r15),%xmm7
 2f6ab67:	movsd  0x1bf00(%r15),%xmm4
 2f6ab70:	movsd  %xmm7,0x1bf00(%r15)
 2f6ab79:	cmpb   $0x0,0x1bf60(%r15)
 2f6ab81:	jne    2f6aab0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x330>
 2f6ab87:	mulsd  %xmm4,%xmm3
 2f6ab8b:	mulsd  %xmm6,%xmm3
 2f6ab8f:	mulsd  %xmm7,%xmm0
 2f6ab93:	movsd  0x20(%rsp),%xmm5
 2f6ab99:	mulsd  %xmm5,%xmm0
 2f6ab9d:	addsd  %xmm3,%xmm0
 2f6aba1:	mulsd  %xmm4,%xmm2
 2f6aba5:	mulsd  %xmm6,%xmm2
 2f6aba9:	mulsd  %xmm7,%xmm1
 2f6abad:	mulsd  %xmm5,%xmm1
 2f6abb1:	addsd  %xmm2,%xmm1
 2f6abb5:	jmp    2f6ab12 <<standard_flanger::synth::Synthesizer>::generate_samples+0x392>
 2f6abba:	shl    $0x4,%rbp
 2f6abbe:	xor    %ebx,%ebx
 2f6abc0:	lea    0x50(%rsp),%r15
 2f6abc5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6abd0:	mov    %r15,%rdi
 2f6abd3:	mov    %r14,%rsi
 2f6abd6:	call   2f69fe0 <<standard_flanger::synth::Synthesizer>::generate_sample>
 2f6abdb:	movupd 0x50(%rsp),%xmm0
 2f6abe1:	movupd %xmm0,(%r12,%rbx,1)
 2f6abe7:	add    $0x10,%rbx
 2f6abeb:	cmp    %rbx,%rbp
 2f6abee:	jne    2f6abd0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x450>
 2f6abf0:	add    $0x658,%rsp
 2f6abf7:	pop    %rbx
 2f6abf8:	pop    %r12
 2f6abfa:	pop    %r13
 2f6abfc:	pop    %r14
 2f6abfe:	pop    %r15
 2f6ac00:	pop    %rbp
 2f6ac01:	ret
 2f6ac02:	mov    %rdx,0x28(%rsp)
 2f6ac07:	mov    %rsi,0x18(%rsp)
 2f6ac0c:	mov    %r12,%rbx
 2f6ac0f:	jmp    2f6ac37 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4b7>
 2f6ac11:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac20:	mov    %r14d,%eax
 2f6ac23:	shl    $0x4,%eax
 2f6ac26:	add    %rax,%rbx
 2f6ac29:	mov    0x8(%rsp),%rbp
 2f6ac2e:	sub    %r14,%rbp
 2f6ac31:	je     2f6ad72 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ac37:	cmp    $0x20,%rbp
 2f6ac3b:	mov    $0x20,%r14d
 2f6ac41:	cmovb  %rbp,%r14
 2f6ac45:	mov    $0x200,%edx
 2f6ac4a:	lea    0x50(%rsp),%rdi
 2f6ac4f:	xor    %esi,%esi
 2f6ac51:	call   *0x507a1(%rip)        # 2fbb3f8 <memset@GLIBC_2.2.5>
 2f6ac57:	mov    0x1bd10(%r15),%rsi
 2f6ac5e:	cmp    $0x21,%rsi
 2f6ac62:	jae    2f6af19 <<standard_flanger::synth::Synthesizer>::generate_samples+0x799>
 2f6ac68:	mov    %rbp,0x8(%rsp)
 2f6ac6d:	test   %rsi,%rsi
 2f6ac70:	je     2f6ac20 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ac72:	imul   $0xde8,%rsi,%rax
 2f6ac79:	add    %r15,%rax
 2f6ac7c:	mov    %rax,0x20(%rsp)
 2f6ac81:	mov    %r14d,%eax
 2f6ac84:	and    $0x3e,%eax
 2f6ac87:	mov    %rax,0x10(%rsp)
 2f6ac8c:	mov    %r14,%r13
 2f6ac8f:	shl    $0x4,%r13
 2f6ac93:	and    $0xffffffffffffffe0,%r13
 2f6ac97:	mov    %r15,%rbp
 2f6ac9a:	jmp    2f6acb2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x532>
 2f6ac9c:	nopl   0x0(%rax)
 2f6aca0:	add    $0xde8,%rbp
 2f6aca7:	cmp    0x20(%rsp),%rbp
 2f6acac:	je     2f6ac20 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6acb2:	movsd  0x1bd18(%r15),%xmm0
 2f6acbb:	mov    %rbp,%rdi
 2f6acbe:	lea    0x1be68(%r15),%rsi
 2f6acc5:	lea    0x1bed8(%r15),%rdx
 2f6accc:	lea    0x50(%rsp),%rcx
 2f6acd1:	mov    %r14,%r8
 2f6acd4:	call   2f61290 <<standard_flanger::voice::Voice>::generate_samples>
 2f6acd9:	cmpq   $0x4,0x8(%rsp)
 2f6acdf:	jae    2f6acf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x570>
 2f6ace1:	xor    %eax,%eax
 2f6ace3:	jmp    2f6ad44 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5c4>
 2f6ace5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6acf0:	xor    %eax,%eax
 2f6acf2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ad00:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ad06:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6ad0c:	movupd (%rbx,%rax,1),%xmm2
 2f6ad11:	addpd  %xmm0,%xmm2
 2f6ad15:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6ad1b:	addpd  %xmm1,%xmm0
 2f6ad1f:	movupd %xmm2,(%rbx,%rax,1)
 2f6ad24:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6ad2a:	add    $0x20,%rax
 2f6ad2e:	cmp    %rax,%r13
 2f6ad31:	jne    2f6ad00 <<standard_flanger::synth::Synthesizer>::generate_samples+0x580>
 2f6ad33:	mov    0x10(%rsp),%rcx
 2f6ad38:	mov    %rcx,%rax
 2f6ad3b:	cmp    %rcx,%r14
 2f6ad3e:	je     2f6aca0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad44:	mov    %r14,%rcx
 2f6ad47:	sub    %rax,%rcx
 2f6ad4a:	shl    $0x4,%eax
 2f6ad4d:	nopl   (%rax)
 2f6ad50:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ad56:	movupd (%rbx,%rax,1),%xmm1
 2f6ad5b:	addpd  %xmm0,%xmm1
 2f6ad5f:	movupd %xmm1,(%rbx,%rax,1)
 2f6ad64:	add    $0x10,%rax
 2f6ad68:	dec    %rcx
 2f6ad6b:	jne    2f6ad50 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5d0>
 2f6ad6d:	jmp    2f6aca0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad72:	lea    0x1bef0(%r15),%rbp
 2f6ad79:	cmpb   $0x1,0x1bf60(%r15)
 2f6ad81:	jne    2f6ae6d <<standard_flanger::synth::Synthesizer>::generate_samples+0x6ed>
 2f6ad87:	lea    0x1bf20(%r15),%r14
 2f6ad8e:	lea    0x50(%rsp),%rbx
 2f6ad93:	lea    0x250(%rsp),%r13
 2f6ad9b:	mov    0x28(%rsp),%rax
 2f6ada0:	jmp    2f6ae0a <<standard_flanger::synth::Synthesizer>::generate_samples+0x68a>
 2f6ada2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6adb0:	xorpd  %xmm1,%xmm1
 2f6adb4:	addpd  %xmm1,%xmm0
 2f6adb8:	movapd %xmm0,0x250(%rsp)
 2f6adc1:	mov    %rbx,%rdi
 2f6adc4:	mov    %r14,%rsi
 2f6adc7:	mov    %r13,%rdx
 2f6adca:	movsd  %xmm4,0x8(%rsp)
 2f6add0:	call   2f709c0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6add5:	mov    0x28(%rsp),%rax
 2f6adda:	movsd  0x50(%rsp),%xmm1
 2f6ade0:	movsd  0x8(%rsp),%xmm0
 2f6ade6:	mulsd  %xmm0,%xmm1
 2f6adea:	mulsd  0x58(%rsp),%xmm0
 2f6adf0:	movsd  %xmm1,(%r12)
 2f6adf6:	movsd  %xmm0,0x8(%r12)
 2f6adfd:	add    $0x10,%r12
 2f6ae01:	cmp    %rax,%r12
 2f6ae04:	je     2f6abf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6ae0a:	movupd 0x1bef0(%r15),%xmm0
 2f6ae13:	movupd (%r12),%xmm1
 2f6ae19:	movupd %xmm1,0x0(%rbp)
 2f6ae1e:	movsd  0x1be60(%r15),%xmm4
 2f6ae27:	movsd  0x1bf00(%r15),%xmm2
 2f6ae30:	movsd  %xmm4,0x1bf00(%r15)
 2f6ae39:	cmpb   $0x0,0x1bf60(%r15)
 2f6ae41:	jne    2f6adb0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x630>
 2f6ae47:	movapd %xmm0,%xmm1
 2f6ae4b:	mulsd  %xmm2,%xmm1
 2f6ae4f:	xorpd  %xmm3,%xmm3
 2f6ae53:	mulsd  %xmm3,%xmm4
 2f6ae57:	mulsd  %xmm3,%xmm4
 2f6ae5b:	addsd  %xmm4,%xmm1
 2f6ae5f:	unpckhpd %xmm0,%xmm0
 2f6ae63:	mulsd  %xmm2,%xmm0
 2f6ae67:	addsd  %xmm4,%xmm0
 2f6ae6b:	jmp    2f6adf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x670>
 2f6ae6d:	movsd  0x1be60(%r15),%xmm0
 2f6ae76:	xorpd  %xmm2,%xmm2
 2f6ae7a:	movapd %xmm0,%xmm1
 2f6ae7e:	mulsd  %xmm2,%xmm1
 2f6ae82:	mulsd  %xmm2,%xmm1
 2f6ae86:	unpcklpd %xmm1,%xmm1
 2f6ae8a:	movupd 0x1bef0(%r15),%xmm2
 2f6ae93:	movupd (%r12),%xmm3
 2f6ae99:	movsd  0x1bf00(%r15),%xmm4
 2f6aea2:	movupd %xmm3,0x0(%rbp)
 2f6aea7:	unpcklpd %xmm4,%xmm4
 2f6aeab:	mulpd  %xmm2,%xmm4
 2f6aeaf:	addpd  %xmm1,%xmm4
 2f6aeb3:	movupd %xmm4,(%r12)
 2f6aeb9:	movapd %xmm0,%xmm2
 2f6aebd:	unpcklpd %xmm0,%xmm2
 2f6aec1:	mov    $0x10,%eax
 2f6aec6:	mov    0x18(%rsp),%rcx
 2f6aecb:	nopl   0x0(%rax,%rax,1)
 2f6aed0:	movupd 0x0(%rbp),%xmm3
 2f6aed5:	mulpd  %xmm2,%xmm3
 2f6aed9:	movupd (%r12,%rax,1),%xmm4
 2f6aedf:	movupd %xmm4,0x0(%rbp)
 2f6aee4:	addpd  %xmm1,%xmm3
 2f6aee8:	movupd %xmm3,(%r12,%rax,1)
 2f6aeee:	add    $0x10,%rax
 2f6aef2:	cmp    %rax,%rcx
 2f6aef5:	jne    2f6aed0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x750>
 2f6aef7:	movsd  %xmm0,0x1bf00(%r15)
 2f6af00:	jmp    2f6abf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6af05:	lea    0x4db4c(%rip),%rcx        # 2fb8a58 <__frame_dummy_init_array_entry+0x488>
 2f6af0c:	mov    $0x20,%edx
 2f6af11:	xor    %edi,%edi
 2f6af13:	call   *0x5048f(%rip)        # 2fbb3a8 <_DYNAMIC+0x330>
 2f6af19:	lea    0x4db50(%rip),%rcx        # 2fb8a70 <__frame_dummy_init_array_entry+0x4a0>
 2f6af20:	mov    $0x20,%edx
 2f6af25:	xor    %edi,%edi
 2f6af27:	call   *0x5047b(%rip)        # 2fbb3a8 <_DYNAMIC+0x330>
 2f6af2d:	mov    %r15,%rdi
 2f6af30:	call   2f6af50 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6af35:	movzbl 0x1bee8(%r15),%eax
 2f6af3d:	mov    %al,0x18(%rsp)
 2f6af41:	jmp    2f6a7e6 <<standard_flanger::synth::Synthesizer>::generate_samples+0x66>
