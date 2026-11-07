
@EXPERIMENT_ROOT@/experiments/layout/align64/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a770 <<standard_flanger::synth::Synthesizer>::generate_samples>:
 2f6a770:	push   %rbp
 2f6a771:	push   %r15
 2f6a773:	push   %r14
 2f6a775:	push   %r13
 2f6a777:	push   %r12
 2f6a779:	push   %rbx
 2f6a77a:	sub    $0x658,%rsp
 2f6a781:	mov    %rdx,%rbp
 2f6a784:	mov    %rsi,%r12
 2f6a787:	mov    %rdi,%r14
 2f6a78a:	cmp    $0x2,%rdx
 2f6a78e:	jae    2f6a79e <<standard_flanger::synth::Synthesizer>::generate_samples+0x2e>
 2f6a790:	test   %rbp,%rbp
 2f6a793:	jne    2f6abaa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a799:	jmp    2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a79e:	mov    (%r14),%r15
 2f6a7a1:	cmpb   $0x0,0x1bfbb(%r15)
 2f6a7a9:	jne    2f6abaa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7af:	movzbl 0x1bfba(%r15),%eax
 2f6a7b7:	mov    %al,0x18(%rsp)
 2f6a7bb:	cmp    0x1bdb0(%r15),%al
 2f6a7c2:	jne    2f6abaa <<standard_flanger::synth::Synthesizer>::generate_samples+0x43a>
 2f6a7c8:	cmpb   $0x0,0x1bfb9(%r15)
 2f6a7d0:	jne    2f6af1d <<standard_flanger::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a7d6:	movb   $0x1,0x1bfb8(%r15)
 2f6a7de:	mov    %rbp,%rsi
 2f6a7e1:	shl    $0x4,%rsi
 2f6a7e5:	lea    -0x10(%rsi),%rcx
 2f6a7e9:	mov    %ecx,%edx
 2f6a7eb:	shr    $0x4,%edx
 2f6a7ee:	inc    %edx
 2f6a7f0:	mov    %r12,%rax
 2f6a7f3:	and    $0x7,%edx
 2f6a7f6:	je     2f6a81e <<standard_flanger::synth::Synthesizer>::generate_samples+0xae>
 2f6a7f8:	shl    $0x4,%edx
 2f6a7fb:	xorpd  %xmm0,%xmm0
 2f6a7ff:	mov    %r12,%rax
 2f6a802:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a810:	movupd %xmm0,(%rax)
 2f6a814:	add    $0x10,%rax
 2f6a818:	add    $0xfffffffffffffff0,%rdx
 2f6a81c:	jne    2f6a810 <<standard_flanger::synth::Synthesizer>::generate_samples+0xa0>
 2f6a81e:	lea    (%r12,%rsi,1),%rdx
 2f6a822:	cmp    $0x70,%rcx
 2f6a826:	jb     2f6a860 <<standard_flanger::synth::Synthesizer>::generate_samples+0xf0>
 2f6a828:	xorpd  %xmm0,%xmm0
 2f6a82c:	nopl   0x0(%rax)
 2f6a830:	movupd %xmm0,(%rax)
 2f6a834:	movupd %xmm0,0x10(%rax)
 2f6a839:	movupd %xmm0,0x20(%rax)
 2f6a83e:	movupd %xmm0,0x30(%rax)
 2f6a843:	movupd %xmm0,0x40(%rax)
 2f6a848:	movupd %xmm0,0x50(%rax)
 2f6a84d:	movupd %xmm0,0x60(%rax)
 2f6a852:	movupd %xmm0,0x70(%rax)
 2f6a857:	sub    $0xffffffffffffff80,%rax
 2f6a85b:	cmp    %rdx,%rax
 2f6a85e:	jne    2f6a830 <<standard_flanger::synth::Synthesizer>::generate_samples+0xc0>
 2f6a860:	cmpb   $0x0,0x18(%rsp)
 2f6a865:	je     2f6abf2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x482>
 2f6a86b:	lea    0x250(%rsp),%rbx
 2f6a873:	jmp    2f6a894 <<standard_flanger::synth::Synthesizer>::generate_samples+0x124>
 2f6a875:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a880:	mov    %r14,%r12
 2f6a883:	test   %rbp,%rbp
 2f6a886:	lea    0x250(%rsp),%rbx
 2f6a88e:	je     2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6a894:	mov    $0x200,%edx
 2f6a899:	lea    0x458(%rsp),%rdi
 2f6a8a1:	xor    %esi,%esi
 2f6a8a3:	mov    0x50b0e(%rip),%r14        # 2fbb3b8 <memset@GLIBC_2.2.5>
 2f6a8aa:	call   *%r14
 2f6a8ad:	movsd  0x1bda0(%r15),%xmm0
 2f6a8b6:	movsd  %xmm0,0x10(%rsp)
 2f6a8bc:	movsd  0x1bda8(%r15),%xmm0
 2f6a8c5:	movsd  %xmm0,0x20(%rsp)
 2f6a8cb:	mov    $0x200,%edx
 2f6a8d0:	mov    %rbx,%rdi
 2f6a8d3:	xor    %esi,%esi
 2f6a8d5:	call   *%r14
 2f6a8d8:	cmp    $0x20,%rbp
 2f6a8dc:	mov    $0x20,%ebx
 2f6a8e1:	cmovb  %rbp,%rbx
 2f6a8e5:	mov    $0x200,%edx
 2f6a8ea:	lea    0x50(%rsp),%rdi
 2f6a8ef:	xor    %esi,%esi
 2f6a8f1:	call   *%r14
 2f6a8f4:	mov    0x1bdc8(%r15),%rsi
 2f6a8fb:	cmp    $0x21,%rsi
 2f6a8ff:	jae    2f6aef5 <<standard_flanger::synth::Synthesizer>::generate_samples+0x785>
 2f6a905:	mov    %rbp,0x8(%rsp)
 2f6a90a:	test   %rsi,%rsi
 2f6a90d:	je     2f6aa70 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a913:	imul   $0xde8,%rsi,%rax
 2f6a91a:	add    %r15,%rax
 2f6a91d:	mov    %rax,0x28(%rsp)
 2f6a922:	mov    %rbx,%r13
 2f6a925:	shl    $0x4,%r13
 2f6a929:	mov    %r15,%r14
 2f6a92c:	jmp    2f6a942 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a92e:	xchg   %ax,%ax
 2f6a930:	add    $0xde8,%r14
 2f6a937:	cmp    0x28(%rsp),%r14
 2f6a93c:	je     2f6aa70 <<standard_flanger::synth::Synthesizer>::generate_samples+0x300>
 2f6a942:	movsd  0x1bdd0(%r15),%xmm0
 2f6a94b:	mov    %r14,%rdi
 2f6a94e:	lea    0x1bf20(%r15),%rsi
 2f6a955:	lea    0x1bf90(%r15),%rdx
 2f6a95c:	lea    0x250(%rsp),%rbp
 2f6a964:	mov    %rbp,%rcx
 2f6a967:	mov    %rbx,%r8
 2f6a96a:	call   2f61280 <<standard_flanger::voice::Voice>::generate_samples>
 2f6a96f:	lea    0xd48(%r14),%rdi
 2f6a976:	cmpb   $0x2,0x18(%rsp)
 2f6a97b:	jne    2f6a9f0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x280>
 2f6a97d:	mov    %rbp,%rsi
 2f6a980:	mov    %rbx,%rdx
 2f6a983:	lea    0x50(%rsp),%rcx
 2f6a988:	mov    %rbx,%r8
 2f6a98b:	movsd  0x10(%rsp),%xmm0
 2f6a991:	call   2f71620 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a996:	cmpq   $0x2,0x8(%rsp)
 2f6a99c:	jb     2f6aa11 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a99e:	xor    %eax,%eax
 2f6a9a0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a9a9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a9b2:	addpd  %xmm0,%xmm1
 2f6a9b6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a9bc:	movupd (%r12,%rax,1),%xmm2
 2f6a9c2:	addpd  %xmm0,%xmm2
 2f6a9c6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a9cf:	movupd %xmm2,(%r12,%rax,1)
 2f6a9d5:	add    $0x10,%rax
 2f6a9d9:	cmp    %rax,%r13
 2f6a9dc:	jne    2f6a9a0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x230>
 2f6a9de:	jmp    2f6a930 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a9e3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9f0:	mov    %rbp,%rsi
 2f6a9f3:	mov    %rbx,%rdx
 2f6a9f6:	lea    0x50(%rsp),%rcx
 2f6a9fb:	mov    %rbx,%r8
 2f6a9fe:	movsd  0x10(%rsp),%xmm0
 2f6aa04:	call   2f71ac0 <<standard_flanger::distortion::Distortion>::process_adaa_samples::<true>>
 2f6aa09:	cmpq   $0x2,0x8(%rsp)
 2f6aa0f:	jae    2f6a99e <<standard_flanger::synth::Synthesizer>::generate_samples+0x22e>
 2f6aa11:	xor    %eax,%eax
 2f6aa13:	mov    %rbx,%rcx
 2f6aa16:	cs nopw 0x0(%rax,%rax,1)
 2f6aa20:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6aa29:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6aa32:	addpd  %xmm0,%xmm1
 2f6aa36:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6aa3f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa45:	movupd (%r12,%rax,1),%xmm1
 2f6aa4b:	addpd  %xmm0,%xmm1
 2f6aa4f:	movupd %xmm1,(%r12,%rax,1)
 2f6aa55:	add    $0x10,%rax
 2f6aa59:	dec    %rcx
 2f6aa5c:	jne    2f6aa20 <<standard_flanger::synth::Synthesizer>::generate_samples+0x2b0>
 2f6aa5e:	jmp    2f6a930 <<standard_flanger::synth::Synthesizer>::generate_samples+0x1c0>
 2f6aa63:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa70:	mov    %ebx,%r14d
 2f6aa73:	shl    $0x4,%r14d
 2f6aa77:	add    %r12,%r14
 2f6aa7a:	mov    0x8(%rsp),%rbp
 2f6aa7f:	sub    %rbx,%rbp
 2f6aa82:	movsd  -0x2f63c72(%rip),%xmm6        # 6e18 <__abi_tag+0x6b1c>
 2f6aa8a:	subsd  0x20(%rsp),%xmm6
 2f6aa90:	xor    %r13d,%r13d
 2f6aa93:	movsd  %xmm6,0x10(%rsp)
 2f6aa99:	jmp    2f6ab1c <<standard_flanger::synth::Synthesizer>::generate_samples+0x3ac>
 2f6aa9e:	xchg   %ax,%ax
 2f6aaa0:	mulsd  %xmm6,%xmm3
 2f6aaa4:	movsd  0x20(%rsp),%xmm4
 2f6aaaa:	mulsd  %xmm4,%xmm0
 2f6aaae:	addsd  %xmm3,%xmm0
 2f6aab2:	mulsd  %xmm6,%xmm2
 2f6aab6:	mulsd  %xmm4,%xmm1
 2f6aaba:	addsd  %xmm2,%xmm1
 2f6aabe:	movsd  %xmm0,0x30(%rsp)
 2f6aac4:	movsd  %xmm1,0x38(%rsp)
 2f6aaca:	lea    0x40(%rsp),%rdi
 2f6aacf:	lea    0x1bd00(%r15),%rsi
 2f6aad6:	lea    0x30(%rsp),%rdx
 2f6aadb:	movsd  %xmm7,0x8(%rsp)
 2f6aae1:	call   2f70980 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6aae6:	movsd  0x10(%rsp),%xmm6
 2f6aaec:	movsd  0x40(%rsp),%xmm0
 2f6aaf2:	movsd  0x8(%rsp),%xmm1
 2f6aaf8:	mulsd  %xmm1,%xmm0
 2f6aafc:	mulsd  0x48(%rsp),%xmm1
 2f6ab02:	movsd  %xmm0,(%r12,%r13,1)
 2f6ab08:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6ab0f:	add    $0x10,%r13
 2f6ab13:	dec    %rbx
 2f6ab16:	je     2f6a880 <<standard_flanger::synth::Synthesizer>::generate_samples+0x110>
 2f6ab1c:	movsd  (%r12,%r13,1),%xmm0
 2f6ab22:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6ab29:	movsd  0x1bfa0(%r15),%xmm3
 2f6ab32:	movsd  0x1bfa8(%r15),%xmm2
 2f6ab3b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6ab44:	lea    0x1bfa0(%r15),%rax
 2f6ab4b:	movaps %xmm4,(%rax)
 2f6ab4e:	movsd  0x1bf18(%r15),%xmm7
 2f6ab57:	movsd  0x1bfb0(%r15),%xmm4
 2f6ab60:	movsd  %xmm7,0x1bfb0(%r15)
 2f6ab69:	cmpb   $0x0,0x1bd40(%r15)
 2f6ab71:	jne    2f6aaa0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x330>
 2f6ab77:	mulsd  %xmm4,%xmm3
 2f6ab7b:	mulsd  %xmm6,%xmm3
 2f6ab7f:	mulsd  %xmm7,%xmm0
 2f6ab83:	movsd  0x20(%rsp),%xmm5
 2f6ab89:	mulsd  %xmm5,%xmm0
 2f6ab8d:	addsd  %xmm3,%xmm0
 2f6ab91:	mulsd  %xmm4,%xmm2
 2f6ab95:	mulsd  %xmm6,%xmm2
 2f6ab99:	mulsd  %xmm7,%xmm1
 2f6ab9d:	mulsd  %xmm5,%xmm1
 2f6aba1:	addsd  %xmm2,%xmm1
 2f6aba5:	jmp    2f6ab02 <<standard_flanger::synth::Synthesizer>::generate_samples+0x392>
 2f6abaa:	shl    $0x4,%rbp
 2f6abae:	xor    %ebx,%ebx
 2f6abb0:	lea    0x50(%rsp),%r15
 2f6abb5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6abc0:	mov    %r15,%rdi
 2f6abc3:	mov    %r14,%rsi
 2f6abc6:	call   2f69fd0 <<standard_flanger::synth::Synthesizer>::generate_sample>
 2f6abcb:	movupd 0x50(%rsp),%xmm0
 2f6abd1:	movupd %xmm0,(%r12,%rbx,1)
 2f6abd7:	add    $0x10,%rbx
 2f6abdb:	cmp    %rbx,%rbp
 2f6abde:	jne    2f6abc0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x450>
 2f6abe0:	add    $0x658,%rsp
 2f6abe7:	pop    %rbx
 2f6abe8:	pop    %r12
 2f6abea:	pop    %r13
 2f6abec:	pop    %r14
 2f6abee:	pop    %r15
 2f6abf0:	pop    %rbp
 2f6abf1:	ret
 2f6abf2:	mov    %rdx,0x28(%rsp)
 2f6abf7:	mov    %rsi,0x18(%rsp)
 2f6abfc:	mov    %r12,%rbx
 2f6abff:	jmp    2f6ac27 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4b7>
 2f6ac01:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac10:	mov    %r14d,%eax
 2f6ac13:	shl    $0x4,%eax
 2f6ac16:	add    %rax,%rbx
 2f6ac19:	mov    0x8(%rsp),%rbp
 2f6ac1e:	sub    %r14,%rbp
 2f6ac21:	je     2f6ad62 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ac27:	cmp    $0x20,%rbp
 2f6ac2b:	mov    $0x20,%r14d
 2f6ac31:	cmovb  %rbp,%r14
 2f6ac35:	mov    $0x200,%edx
 2f6ac3a:	lea    0x50(%rsp),%rdi
 2f6ac3f:	xor    %esi,%esi
 2f6ac41:	call   *0x50771(%rip)        # 2fbb3b8 <memset@GLIBC_2.2.5>
 2f6ac47:	mov    0x1bdc8(%r15),%rsi
 2f6ac4e:	cmp    $0x21,%rsi
 2f6ac52:	jae    2f6af09 <<standard_flanger::synth::Synthesizer>::generate_samples+0x799>
 2f6ac58:	mov    %rbp,0x8(%rsp)
 2f6ac5d:	test   %rsi,%rsi
 2f6ac60:	je     2f6ac10 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ac62:	imul   $0xde8,%rsi,%rax
 2f6ac69:	add    %r15,%rax
 2f6ac6c:	mov    %rax,0x20(%rsp)
 2f6ac71:	mov    %r14d,%eax
 2f6ac74:	and    $0x3e,%eax
 2f6ac77:	mov    %rax,0x10(%rsp)
 2f6ac7c:	mov    %r14,%r13
 2f6ac7f:	shl    $0x4,%r13
 2f6ac83:	and    $0xffffffffffffffe0,%r13
 2f6ac87:	mov    %r15,%rbp
 2f6ac8a:	jmp    2f6aca2 <<standard_flanger::synth::Synthesizer>::generate_samples+0x532>
 2f6ac8c:	nopl   0x0(%rax)
 2f6ac90:	add    $0xde8,%rbp
 2f6ac97:	cmp    0x20(%rsp),%rbp
 2f6ac9c:	je     2f6ac10 <<standard_flanger::synth::Synthesizer>::generate_samples+0x4a0>
 2f6aca2:	movsd  0x1bdd0(%r15),%xmm0
 2f6acab:	mov    %rbp,%rdi
 2f6acae:	lea    0x1bf20(%r15),%rsi
 2f6acb5:	lea    0x1bf90(%r15),%rdx
 2f6acbc:	lea    0x50(%rsp),%rcx
 2f6acc1:	mov    %r14,%r8
 2f6acc4:	call   2f61280 <<standard_flanger::voice::Voice>::generate_samples>
 2f6acc9:	cmpq   $0x4,0x8(%rsp)
 2f6accf:	jae    2f6ace0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x570>
 2f6acd1:	xor    %eax,%eax
 2f6acd3:	jmp    2f6ad34 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5c4>
 2f6acd5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ace0:	xor    %eax,%eax
 2f6ace2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6acf0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6acf6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6acfc:	movupd (%rbx,%rax,1),%xmm2
 2f6ad01:	addpd  %xmm0,%xmm2
 2f6ad05:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6ad0b:	addpd  %xmm1,%xmm0
 2f6ad0f:	movupd %xmm2,(%rbx,%rax,1)
 2f6ad14:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6ad1a:	add    $0x20,%rax
 2f6ad1e:	cmp    %rax,%r13
 2f6ad21:	jne    2f6acf0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x580>
 2f6ad23:	mov    0x10(%rsp),%rcx
 2f6ad28:	mov    %rcx,%rax
 2f6ad2b:	cmp    %rcx,%r14
 2f6ad2e:	je     2f6ac90 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad34:	mov    %r14,%rcx
 2f6ad37:	sub    %rax,%rcx
 2f6ad3a:	shl    $0x4,%eax
 2f6ad3d:	nopl   (%rax)
 2f6ad40:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ad46:	movupd (%rbx,%rax,1),%xmm1
 2f6ad4b:	addpd  %xmm0,%xmm1
 2f6ad4f:	movupd %xmm1,(%rbx,%rax,1)
 2f6ad54:	add    $0x10,%rax
 2f6ad58:	dec    %rcx
 2f6ad5b:	jne    2f6ad40 <<standard_flanger::synth::Synthesizer>::generate_samples+0x5d0>
 2f6ad5d:	jmp    2f6ac90 <<standard_flanger::synth::Synthesizer>::generate_samples+0x520>
 2f6ad62:	lea    0x1bfa0(%r15),%rbp
 2f6ad69:	cmpb   $0x1,0x1bd40(%r15)
 2f6ad71:	jne    2f6ae5d <<standard_flanger::synth::Synthesizer>::generate_samples+0x6ed>
 2f6ad77:	lea    0x1bd00(%r15),%r14
 2f6ad7e:	lea    0x50(%rsp),%rbx
 2f6ad83:	lea    0x250(%rsp),%r13
 2f6ad8b:	mov    0x28(%rsp),%rax
 2f6ad90:	jmp    2f6adfa <<standard_flanger::synth::Synthesizer>::generate_samples+0x68a>
 2f6ad92:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ada0:	xorpd  %xmm1,%xmm1
 2f6ada4:	addpd  %xmm1,%xmm0
 2f6ada8:	movapd %xmm0,0x250(%rsp)
 2f6adb1:	mov    %rbx,%rdi
 2f6adb4:	mov    %r14,%rsi
 2f6adb7:	mov    %r13,%rdx
 2f6adba:	movsd  %xmm4,0x8(%rsp)
 2f6adc0:	call   2f70980 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6adc5:	mov    0x28(%rsp),%rax
 2f6adca:	movsd  0x50(%rsp),%xmm1
 2f6add0:	movsd  0x8(%rsp),%xmm0
 2f6add6:	mulsd  %xmm0,%xmm1
 2f6adda:	mulsd  0x58(%rsp),%xmm0
 2f6ade0:	movsd  %xmm1,(%r12)
 2f6ade6:	movsd  %xmm0,0x8(%r12)
 2f6aded:	add    $0x10,%r12
 2f6adf1:	cmp    %rax,%r12
 2f6adf4:	je     2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6adfa:	movapd 0x1bfa0(%r15),%xmm0
 2f6ae03:	movupd (%r12),%xmm1
 2f6ae09:	movapd %xmm1,0x0(%rbp)
 2f6ae0e:	movsd  0x1bf18(%r15),%xmm4
 2f6ae17:	movsd  0x1bfb0(%r15),%xmm2
 2f6ae20:	movsd  %xmm4,0x1bfb0(%r15)
 2f6ae29:	cmpb   $0x0,0x1bd40(%r15)
 2f6ae31:	jne    2f6ada0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x630>
 2f6ae37:	movapd %xmm0,%xmm1
 2f6ae3b:	mulsd  %xmm2,%xmm1
 2f6ae3f:	xorpd  %xmm3,%xmm3
 2f6ae43:	mulsd  %xmm3,%xmm4
 2f6ae47:	mulsd  %xmm3,%xmm4
 2f6ae4b:	addsd  %xmm4,%xmm1
 2f6ae4f:	unpckhpd %xmm0,%xmm0
 2f6ae53:	mulsd  %xmm2,%xmm0
 2f6ae57:	addsd  %xmm4,%xmm0
 2f6ae5b:	jmp    2f6ade0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x670>
 2f6ae5d:	movsd  0x1bf18(%r15),%xmm0
 2f6ae66:	xorpd  %xmm2,%xmm2
 2f6ae6a:	movapd %xmm0,%xmm1
 2f6ae6e:	mulsd  %xmm2,%xmm1
 2f6ae72:	mulsd  %xmm2,%xmm1
 2f6ae76:	unpcklpd %xmm1,%xmm1
 2f6ae7a:	movups (%r12),%xmm2
 2f6ae7f:	movsd  0x1bfb0(%r15),%xmm3
 2f6ae88:	unpcklpd %xmm3,%xmm3
 2f6ae8c:	mulpd  0x1bfa0(%r15),%xmm3
 2f6ae95:	movaps %xmm2,0x0(%rbp)
 2f6ae99:	addpd  %xmm1,%xmm3
 2f6ae9d:	movupd %xmm3,(%r12)
 2f6aea3:	movapd %xmm0,%xmm2
 2f6aea7:	unpcklpd %xmm0,%xmm2
 2f6aeab:	mov    $0x10,%eax
 2f6aeb0:	mov    0x18(%rsp),%rcx
 2f6aeb5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aec0:	movupd (%r12,%rax,1),%xmm3
 2f6aec6:	movapd 0x0(%rbp),%xmm4
 2f6aecb:	mulpd  %xmm2,%xmm4
 2f6aecf:	movapd %xmm3,0x0(%rbp)
 2f6aed4:	addpd  %xmm1,%xmm4
 2f6aed8:	movupd %xmm4,(%r12,%rax,1)
 2f6aede:	add    $0x10,%rax
 2f6aee2:	cmp    %rax,%rcx
 2f6aee5:	jne    2f6aec0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x750>
 2f6aee7:	movsd  %xmm0,0x1bfb0(%r15)
 2f6aef0:	jmp    2f6abe0 <<standard_flanger::synth::Synthesizer>::generate_samples+0x470>
 2f6aef5:	lea    0x4db1c(%rip),%rcx        # 2fb8a18 <__frame_dummy_init_array_entry+0x488>
 2f6aefc:	mov    $0x20,%edx
 2f6af01:	xor    %edi,%edi
 2f6af03:	call   *0x5045f(%rip)        # 2fbb368 <_DYNAMIC+0x330>
 2f6af09:	lea    0x4db20(%rip),%rcx        # 2fb8a30 <__frame_dummy_init_array_entry+0x4a0>
 2f6af10:	mov    $0x20,%edx
 2f6af15:	xor    %edi,%edi
 2f6af17:	call   *0x5044b(%rip)        # 2fbb368 <_DYNAMIC+0x330>
 2f6af1d:	mov    %r15,%rdi
 2f6af20:	call   2f6af40 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6af25:	movzbl 0x1bfba(%r15),%eax
 2f6af2d:	mov    %al,0x18(%rsp)
 2f6af31:	jmp    2f6a7d6 <<standard_flanger::synth::Synthesizer>::generate_samples+0x66>
