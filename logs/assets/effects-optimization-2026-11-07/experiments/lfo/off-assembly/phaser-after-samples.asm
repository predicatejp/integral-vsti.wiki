
0000000002f6a920 <<standard_phaser::synth::Synthesizer>::generate_samples>:
 2f6a920:	push   %rbp
 2f6a921:	push   %r15
 2f6a923:	push   %r14
 2f6a925:	push   %r13
 2f6a927:	push   %r12
 2f6a929:	push   %rbx
 2f6a92a:	sub    $0x658,%rsp
 2f6a931:	mov    %rdx,%rbp
 2f6a934:	mov    %rsi,%r12
 2f6a937:	mov    %rdi,%r14
 2f6a93a:	cmp    $0x2,%rdx
 2f6a93e:	jae    2f6a94e <<standard_phaser::synth::Synthesizer>::generate_samples+0x2e>
 2f6a940:	test   %rbp,%rbp
 2f6a943:	jne    2f6ad5a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a949:	jmp    2f6ad90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6a94e:	mov    (%r14),%r15
 2f6a951:	cmpb   $0x0,0x1c023(%r15)
 2f6a959:	jne    2f6ad5a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a95f:	movzbl 0x1c022(%r15),%eax
 2f6a967:	mov    %al,0x18(%rsp)
 2f6a96b:	cmp    0x1be18(%r15),%al
 2f6a972:	jne    2f6ad5a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a978:	cmpb   $0x0,0x1c021(%r15)
 2f6a980:	jne    2f6b0cd <<standard_phaser::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a986:	movb   $0x1,0x1c020(%r15)
 2f6a98e:	mov    %rbp,%rsi
 2f6a991:	shl    $0x4,%rsi
 2f6a995:	lea    -0x10(%rsi),%rcx
 2f6a999:	mov    %ecx,%edx
 2f6a99b:	shr    $0x4,%edx
 2f6a99e:	inc    %edx
 2f6a9a0:	mov    %r12,%rax
 2f6a9a3:	and    $0x7,%edx
 2f6a9a6:	je     2f6a9ce <<standard_phaser::synth::Synthesizer>::generate_samples+0xae>
 2f6a9a8:	shl    $0x4,%edx
 2f6a9ab:	xorpd  %xmm0,%xmm0
 2f6a9af:	mov    %r12,%rax
 2f6a9b2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9c0:	movupd %xmm0,(%rax)
 2f6a9c4:	add    $0x10,%rax
 2f6a9c8:	add    $0xfffffffffffffff0,%rdx
 2f6a9cc:	jne    2f6a9c0 <<standard_phaser::synth::Synthesizer>::generate_samples+0xa0>
 2f6a9ce:	lea    (%r12,%rsi,1),%rdx
 2f6a9d2:	cmp    $0x70,%rcx
 2f6a9d6:	jb     2f6aa10 <<standard_phaser::synth::Synthesizer>::generate_samples+0xf0>
 2f6a9d8:	xorpd  %xmm0,%xmm0
 2f6a9dc:	nopl   0x0(%rax)
 2f6a9e0:	movupd %xmm0,(%rax)
 2f6a9e4:	movupd %xmm0,0x10(%rax)
 2f6a9e9:	movupd %xmm0,0x20(%rax)
 2f6a9ee:	movupd %xmm0,0x30(%rax)
 2f6a9f3:	movupd %xmm0,0x40(%rax)
 2f6a9f8:	movupd %xmm0,0x50(%rax)
 2f6a9fd:	movupd %xmm0,0x60(%rax)
 2f6aa02:	movupd %xmm0,0x70(%rax)
 2f6aa07:	sub    $0xffffffffffffff80,%rax
 2f6aa0b:	cmp    %rdx,%rax
 2f6aa0e:	jne    2f6a9e0 <<standard_phaser::synth::Synthesizer>::generate_samples+0xc0>
 2f6aa10:	cmpb   $0x0,0x18(%rsp)
 2f6aa15:	je     2f6ada2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x482>
 2f6aa1b:	lea    0x250(%rsp),%rbx
 2f6aa23:	jmp    2f6aa44 <<standard_phaser::synth::Synthesizer>::generate_samples+0x124>
 2f6aa25:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa30:	mov    %r14,%r12
 2f6aa33:	test   %rbp,%rbp
 2f6aa36:	lea    0x250(%rsp),%rbx
 2f6aa3e:	je     2f6ad90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6aa44:	mov    $0x200,%edx
 2f6aa49:	lea    0x458(%rsp),%rdi
 2f6aa51:	xor    %esi,%esi
 2f6aa53:	mov    0x509de(%rip),%r14        # 2fbb438 <memset@GLIBC_2.2.5>
 2f6aa5a:	call   *%r14
 2f6aa5d:	movsd  0x1be08(%r15),%xmm0
 2f6aa66:	movsd  %xmm0,0x10(%rsp)
 2f6aa6c:	movsd  0x1be10(%r15),%xmm0
 2f6aa75:	movsd  %xmm0,0x20(%rsp)
 2f6aa7b:	mov    $0x200,%edx
 2f6aa80:	mov    %rbx,%rdi
 2f6aa83:	xor    %esi,%esi
 2f6aa85:	call   *%r14
 2f6aa88:	cmp    $0x20,%rbp
 2f6aa8c:	mov    $0x20,%ebx
 2f6aa91:	cmovb  %rbp,%rbx
 2f6aa95:	mov    $0x200,%edx
 2f6aa9a:	lea    0x50(%rsp),%rdi
 2f6aa9f:	xor    %esi,%esi
 2f6aaa1:	call   *%r14
 2f6aaa4:	mov    0x1be30(%r15),%rsi
 2f6aaab:	cmp    $0x21,%rsi
 2f6aaaf:	jae    2f6b0a5 <<standard_phaser::synth::Synthesizer>::generate_samples+0x785>
 2f6aab5:	mov    %rbp,0x8(%rsp)
 2f6aaba:	test   %rsi,%rsi
 2f6aabd:	je     2f6ac20 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6aac3:	imul   $0xde8,%rsi,%rax
 2f6aaca:	add    %r15,%rax
 2f6aacd:	mov    %rax,0x28(%rsp)
 2f6aad2:	mov    %rbx,%r13
 2f6aad5:	shl    $0x4,%r13
 2f6aad9:	mov    %r15,%r14
 2f6aadc:	jmp    2f6aaf2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1d2>
 2f6aade:	xchg   %ax,%ax
 2f6aae0:	add    $0xde8,%r14
 2f6aae7:	cmp    0x28(%rsp),%r14
 2f6aaec:	je     2f6ac20 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6aaf2:	movsd  0x1be38(%r15),%xmm0
 2f6aafb:	mov    %r14,%rdi
 2f6aafe:	lea    0x1bf88(%r15),%rsi
 2f6ab05:	lea    0x1bff8(%r15),%rdx
 2f6ab0c:	lea    0x250(%rsp),%rbp
 2f6ab14:	mov    %rbp,%rcx
 2f6ab17:	mov    %rbx,%r8
 2f6ab1a:	call   2f61420 <<standard_phaser::voice::Voice>::generate_samples>
 2f6ab1f:	lea    0xd48(%r14),%rdi
 2f6ab26:	cmpb   $0x2,0x18(%rsp)
 2f6ab2b:	jne    2f6aba0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x280>
 2f6ab2d:	mov    %rbp,%rsi
 2f6ab30:	mov    %rbx,%rdx
 2f6ab33:	lea    0x50(%rsp),%rcx
 2f6ab38:	mov    %rbx,%r8
 2f6ab3b:	movsd  0x10(%rsp),%xmm0
 2f6ab41:	call   2f715e0 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<false>>
 2f6ab46:	cmpq   $0x2,0x8(%rsp)
 2f6ab4c:	jb     2f6abc1 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2a1>
 2f6ab4e:	xor    %eax,%eax
 2f6ab50:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6ab59:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6ab62:	addpd  %xmm0,%xmm1
 2f6ab66:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ab6c:	movupd (%r12,%rax,1),%xmm2
 2f6ab72:	addpd  %xmm0,%xmm2
 2f6ab76:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6ab7f:	movupd %xmm2,(%r12,%rax,1)
 2f6ab85:	add    $0x10,%rax
 2f6ab89:	cmp    %rax,%r13
 2f6ab8c:	jne    2f6ab50 <<standard_phaser::synth::Synthesizer>::generate_samples+0x230>
 2f6ab8e:	jmp    2f6aae0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6ab93:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aba0:	mov    %rbp,%rsi
 2f6aba3:	mov    %rbx,%rdx
 2f6aba6:	lea    0x50(%rsp),%rcx
 2f6abab:	mov    %rbx,%r8
 2f6abae:	movsd  0x10(%rsp),%xmm0
 2f6abb4:	call   2f71a80 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<true>>
 2f6abb9:	cmpq   $0x2,0x8(%rsp)
 2f6abbf:	jae    2f6ab4e <<standard_phaser::synth::Synthesizer>::generate_samples+0x22e>
 2f6abc1:	xor    %eax,%eax
 2f6abc3:	mov    %rbx,%rcx
 2f6abc6:	cs nopw 0x0(%rax,%rax,1)
 2f6abd0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6abd9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6abe2:	addpd  %xmm0,%xmm1
 2f6abe6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6abef:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6abf5:	movupd (%r12,%rax,1),%xmm1
 2f6abfb:	addpd  %xmm0,%xmm1
 2f6abff:	movupd %xmm1,(%r12,%rax,1)
 2f6ac05:	add    $0x10,%rax
 2f6ac09:	dec    %rcx
 2f6ac0c:	jne    2f6abd0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2b0>
 2f6ac0e:	jmp    2f6aae0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6ac13:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac20:	mov    %ebx,%r14d
 2f6ac23:	shl    $0x4,%r14d
 2f6ac27:	add    %r12,%r14
 2f6ac2a:	mov    0x8(%rsp),%rbp
 2f6ac2f:	sub    %rbx,%rbp
 2f6ac32:	movsd  -0x2f63de2(%rip),%xmm6        # 6e58 <__abi_tag+0x6b5c>
 2f6ac3a:	subsd  0x20(%rsp),%xmm6
 2f6ac40:	xor    %r13d,%r13d
 2f6ac43:	movsd  %xmm6,0x10(%rsp)
 2f6ac49:	jmp    2f6accc <<standard_phaser::synth::Synthesizer>::generate_samples+0x3ac>
 2f6ac4e:	xchg   %ax,%ax
 2f6ac50:	mulsd  %xmm6,%xmm3
 2f6ac54:	movsd  0x20(%rsp),%xmm4
 2f6ac5a:	mulsd  %xmm4,%xmm0
 2f6ac5e:	addsd  %xmm3,%xmm0
 2f6ac62:	mulsd  %xmm6,%xmm2
 2f6ac66:	mulsd  %xmm4,%xmm1
 2f6ac6a:	addsd  %xmm2,%xmm1
 2f6ac6e:	movsd  %xmm0,0x30(%rsp)
 2f6ac74:	movsd  %xmm1,0x38(%rsp)
 2f6ac7a:	lea    0x40(%rsp),%rdi
 2f6ac7f:	lea    0x1bd00(%r15),%rsi
 2f6ac86:	lea    0x30(%rsp),%rdx
 2f6ac8b:	movsd  %xmm7,0x8(%rsp)
 2f6ac91:	call   2f70a50 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6ac96:	movsd  0x10(%rsp),%xmm6
 2f6ac9c:	movsd  0x40(%rsp),%xmm0
 2f6aca2:	movsd  0x8(%rsp),%xmm1
 2f6aca8:	mulsd  %xmm1,%xmm0
 2f6acac:	mulsd  0x48(%rsp),%xmm1
 2f6acb2:	movsd  %xmm0,(%r12,%r13,1)
 2f6acb8:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6acbf:	add    $0x10,%r13
 2f6acc3:	dec    %rbx
 2f6acc6:	je     2f6aa30 <<standard_phaser::synth::Synthesizer>::generate_samples+0x110>
 2f6accc:	movsd  (%r12,%r13,1),%xmm0
 2f6acd2:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6acd9:	movsd  0x1c008(%r15),%xmm3
 2f6ace2:	movsd  0x1c010(%r15),%xmm2
 2f6aceb:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6acf4:	lea    0x1c008(%r15),%rax
 2f6acfb:	movups %xmm4,(%rax)
 2f6acfe:	movsd  0x1bf80(%r15),%xmm7
 2f6ad07:	movsd  0x1c018(%r15),%xmm4
 2f6ad10:	movsd  %xmm7,0x1c018(%r15)
 2f6ad19:	cmpb   $0x0,0x1bdf8(%r15)
 2f6ad21:	jne    2f6ac50 <<standard_phaser::synth::Synthesizer>::generate_samples+0x330>
 2f6ad27:	mulsd  %xmm4,%xmm3
 2f6ad2b:	mulsd  %xmm6,%xmm3
 2f6ad2f:	mulsd  %xmm7,%xmm0
 2f6ad33:	movsd  0x20(%rsp),%xmm5
 2f6ad39:	mulsd  %xmm5,%xmm0
 2f6ad3d:	addsd  %xmm3,%xmm0
 2f6ad41:	mulsd  %xmm4,%xmm2
 2f6ad45:	mulsd  %xmm6,%xmm2
 2f6ad49:	mulsd  %xmm7,%xmm1
 2f6ad4d:	mulsd  %xmm5,%xmm1
 2f6ad51:	addsd  %xmm2,%xmm1
 2f6ad55:	jmp    2f6acb2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x392>
 2f6ad5a:	shl    $0x4,%rbp
 2f6ad5e:	xor    %ebx,%ebx
 2f6ad60:	lea    0x50(%rsp),%r15
 2f6ad65:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ad70:	mov    %r15,%rdi
 2f6ad73:	mov    %r14,%rsi
 2f6ad76:	call   2f6a180 <<standard_phaser::synth::Synthesizer>::generate_sample>
 2f6ad7b:	movupd 0x50(%rsp),%xmm0
 2f6ad81:	movupd %xmm0,(%r12,%rbx,1)
 2f6ad87:	add    $0x10,%rbx
 2f6ad8b:	cmp    %rbx,%rbp
 2f6ad8e:	jne    2f6ad70 <<standard_phaser::synth::Synthesizer>::generate_samples+0x450>
 2f6ad90:	add    $0x658,%rsp
 2f6ad97:	pop    %rbx
 2f6ad98:	pop    %r12
 2f6ad9a:	pop    %r13
 2f6ad9c:	pop    %r14
 2f6ad9e:	pop    %r15
 2f6ada0:	pop    %rbp
 2f6ada1:	ret
 2f6ada2:	mov    %rdx,0x28(%rsp)
 2f6ada7:	mov    %rsi,0x18(%rsp)
 2f6adac:	mov    %r12,%rbx
 2f6adaf:	jmp    2f6add7 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4b7>
 2f6adb1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6adc0:	mov    %r14d,%eax
 2f6adc3:	shl    $0x4,%eax
 2f6adc6:	add    %rax,%rbx
 2f6adc9:	mov    0x8(%rsp),%rbp
 2f6adce:	sub    %r14,%rbp
 2f6add1:	je     2f6af12 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5f2>
 2f6add7:	cmp    $0x20,%rbp
 2f6addb:	mov    $0x20,%r14d
 2f6ade1:	cmovb  %rbp,%r14
 2f6ade5:	mov    $0x200,%edx
 2f6adea:	lea    0x50(%rsp),%rdi
 2f6adef:	xor    %esi,%esi
 2f6adf1:	call   *0x50641(%rip)        # 2fbb438 <memset@GLIBC_2.2.5>
 2f6adf7:	mov    0x1be30(%r15),%rsi
 2f6adfe:	cmp    $0x21,%rsi
 2f6ae02:	jae    2f6b0b9 <<standard_phaser::synth::Synthesizer>::generate_samples+0x799>
 2f6ae08:	mov    %rbp,0x8(%rsp)
 2f6ae0d:	test   %rsi,%rsi
 2f6ae10:	je     2f6adc0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae12:	imul   $0xde8,%rsi,%rax
 2f6ae19:	add    %r15,%rax
 2f6ae1c:	mov    %rax,0x20(%rsp)
 2f6ae21:	mov    %r14d,%eax
 2f6ae24:	and    $0x3e,%eax
 2f6ae27:	mov    %rax,0x10(%rsp)
 2f6ae2c:	mov    %r14,%r13
 2f6ae2f:	shl    $0x4,%r13
 2f6ae33:	and    $0xffffffffffffffe0,%r13
 2f6ae37:	mov    %r15,%rbp
 2f6ae3a:	jmp    2f6ae52 <<standard_phaser::synth::Synthesizer>::generate_samples+0x532>
 2f6ae3c:	nopl   0x0(%rax)
 2f6ae40:	add    $0xde8,%rbp
 2f6ae47:	cmp    0x20(%rsp),%rbp
 2f6ae4c:	je     2f6adc0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae52:	movsd  0x1be38(%r15),%xmm0
 2f6ae5b:	mov    %rbp,%rdi
 2f6ae5e:	lea    0x1bf88(%r15),%rsi
 2f6ae65:	lea    0x1bff8(%r15),%rdx
 2f6ae6c:	lea    0x50(%rsp),%rcx
 2f6ae71:	mov    %r14,%r8
 2f6ae74:	call   2f61420 <<standard_phaser::voice::Voice>::generate_samples>
 2f6ae79:	cmpq   $0x4,0x8(%rsp)
 2f6ae7f:	jae    2f6ae90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x570>
 2f6ae81:	xor    %eax,%eax
 2f6ae83:	jmp    2f6aee4 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5c4>
 2f6ae85:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ae90:	xor    %eax,%eax
 2f6ae92:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aea0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aea6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6aeac:	movupd (%rbx,%rax,1),%xmm2
 2f6aeb1:	addpd  %xmm0,%xmm2
 2f6aeb5:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6aebb:	addpd  %xmm1,%xmm0
 2f6aebf:	movupd %xmm2,(%rbx,%rax,1)
 2f6aec4:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6aeca:	add    $0x20,%rax
 2f6aece:	cmp    %rax,%r13
 2f6aed1:	jne    2f6aea0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x580>
 2f6aed3:	mov    0x10(%rsp),%rcx
 2f6aed8:	mov    %rcx,%rax
 2f6aedb:	cmp    %rcx,%r14
 2f6aede:	je     2f6ae40 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6aee4:	mov    %r14,%rcx
 2f6aee7:	sub    %rax,%rcx
 2f6aeea:	shl    $0x4,%eax
 2f6aeed:	nopl   (%rax)
 2f6aef0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aef6:	movupd (%rbx,%rax,1),%xmm1
 2f6aefb:	addpd  %xmm0,%xmm1
 2f6aeff:	movupd %xmm1,(%rbx,%rax,1)
 2f6af04:	add    $0x10,%rax
 2f6af08:	dec    %rcx
 2f6af0b:	jne    2f6aef0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5d0>
 2f6af0d:	jmp    2f6ae40 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6af12:	lea    0x1c008(%r15),%rbp
 2f6af19:	cmpb   $0x1,0x1bdf8(%r15)
 2f6af21:	jne    2f6b00d <<standard_phaser::synth::Synthesizer>::generate_samples+0x6ed>
 2f6af27:	lea    0x1bd00(%r15),%r14
 2f6af2e:	lea    0x50(%rsp),%rbx
 2f6af33:	lea    0x250(%rsp),%r13
 2f6af3b:	mov    0x28(%rsp),%rax
 2f6af40:	jmp    2f6afaa <<standard_phaser::synth::Synthesizer>::generate_samples+0x68a>
 2f6af42:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6af50:	xorpd  %xmm1,%xmm1
 2f6af54:	addpd  %xmm1,%xmm0
 2f6af58:	movapd %xmm0,0x250(%rsp)
 2f6af61:	mov    %rbx,%rdi
 2f6af64:	mov    %r14,%rsi
 2f6af67:	mov    %r13,%rdx
 2f6af6a:	movsd  %xmm4,0x8(%rsp)
 2f6af70:	call   2f70a50 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6af75:	mov    0x28(%rsp),%rax
 2f6af7a:	movsd  0x50(%rsp),%xmm1
 2f6af80:	movsd  0x8(%rsp),%xmm0
 2f6af86:	mulsd  %xmm0,%xmm1
 2f6af8a:	mulsd  0x58(%rsp),%xmm0
 2f6af90:	movsd  %xmm1,(%r12)
 2f6af96:	movsd  %xmm0,0x8(%r12)
 2f6af9d:	add    $0x10,%r12
 2f6afa1:	cmp    %rax,%r12
 2f6afa4:	je     2f6ad90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6afaa:	movupd 0x1c008(%r15),%xmm0
 2f6afb3:	movupd (%r12),%xmm1
 2f6afb9:	movupd %xmm1,0x0(%rbp)
 2f6afbe:	movsd  0x1bf80(%r15),%xmm4
 2f6afc7:	movsd  0x1c018(%r15),%xmm2
 2f6afd0:	movsd  %xmm4,0x1c018(%r15)
 2f6afd9:	cmpb   $0x0,0x1bdf8(%r15)
 2f6afe1:	jne    2f6af50 <<standard_phaser::synth::Synthesizer>::generate_samples+0x630>
 2f6afe7:	movapd %xmm0,%xmm1
 2f6afeb:	mulsd  %xmm2,%xmm1
 2f6afef:	xorpd  %xmm3,%xmm3
 2f6aff3:	mulsd  %xmm3,%xmm4
 2f6aff7:	mulsd  %xmm3,%xmm4
 2f6affb:	addsd  %xmm4,%xmm1
 2f6afff:	unpckhpd %xmm0,%xmm0
 2f6b003:	mulsd  %xmm2,%xmm0
 2f6b007:	addsd  %xmm4,%xmm0
 2f6b00b:	jmp    2f6af90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x670>
 2f6b00d:	movsd  0x1bf80(%r15),%xmm0
 2f6b016:	xorpd  %xmm2,%xmm2
 2f6b01a:	movapd %xmm0,%xmm1
 2f6b01e:	mulsd  %xmm2,%xmm1
 2f6b022:	mulsd  %xmm2,%xmm1
 2f6b026:	unpcklpd %xmm1,%xmm1
 2f6b02a:	movupd 0x1c008(%r15),%xmm2
 2f6b033:	movupd (%r12),%xmm3
 2f6b039:	movsd  0x1c018(%r15),%xmm4
 2f6b042:	movupd %xmm3,0x0(%rbp)
 2f6b047:	unpcklpd %xmm4,%xmm4
 2f6b04b:	mulpd  %xmm2,%xmm4
 2f6b04f:	addpd  %xmm1,%xmm4
 2f6b053:	movupd %xmm4,(%r12)
 2f6b059:	movapd %xmm0,%xmm2
 2f6b05d:	unpcklpd %xmm0,%xmm2
 2f6b061:	mov    $0x10,%eax
 2f6b066:	mov    0x18(%rsp),%rcx
 2f6b06b:	nopl   0x0(%rax,%rax,1)
 2f6b070:	movupd 0x0(%rbp),%xmm3
 2f6b075:	mulpd  %xmm2,%xmm3
 2f6b079:	movupd (%r12,%rax,1),%xmm4
 2f6b07f:	movupd %xmm4,0x0(%rbp)
 2f6b084:	addpd  %xmm1,%xmm3
 2f6b088:	movupd %xmm3,(%r12,%rax,1)
 2f6b08e:	add    $0x10,%rax
 2f6b092:	cmp    %rax,%rcx
 2f6b095:	jne    2f6b070 <<standard_phaser::synth::Synthesizer>::generate_samples+0x750>
 2f6b097:	movsd  %xmm0,0x1c018(%r15)
 2f6b0a0:	jmp    2f6ad90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6b0a5:	lea    0x4d9fc(%rip),%rcx        # 2fb8aa8 <__frame_dummy_init_array_entry+0x488>
 2f6b0ac:	mov    $0x20,%edx
 2f6b0b1:	xor    %edi,%edi
 2f6b0b3:	call   *0x50347(%rip)        # 2fbb400 <_DYNAMIC+0x350>
 2f6b0b9:	lea    0x4da00(%rip),%rcx        # 2fb8ac0 <__frame_dummy_init_array_entry+0x4a0>
 2f6b0c0:	mov    $0x20,%edx
 2f6b0c5:	xor    %edi,%edi
 2f6b0c7:	call   *0x50333(%rip)        # 2fbb400 <_DYNAMIC+0x350>
 2f6b0cd:	mov    %r15,%rdi
 2f6b0d0:	call   2f6b0f0 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6b0d5:	movzbl 0x1c022(%r15),%eax
 2f6b0dd:	mov    %al,0x18(%rsp)
 2f6b0e1:	jmp    2f6a986 <<standard_phaser::synth::Synthesizer>::generate_samples+0x66>
 2f6b0e6:	int3
 2f6b0e7:	int3
 2f6b0e8:	int3
 2f6b0e9:	int3
 2f6b0ea:	int3
 2f6b0eb:	int3
 2f6b0ec:	int3
 2f6b0ed:	int3
 2f6b0ee:	int3
 2f6b0ef:	int3
