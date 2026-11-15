
0000000002f6a960 <<standard_phaser::synth::Synthesizer>::generate_samples>:
 2f6a960:	push   %rbp
 2f6a961:	push   %r15
 2f6a963:	push   %r14
 2f6a965:	push   %r13
 2f6a967:	push   %r12
 2f6a969:	push   %rbx
 2f6a96a:	sub    $0x658,%rsp
 2f6a971:	mov    %rdx,%rbp
 2f6a974:	mov    %rsi,%r12
 2f6a977:	mov    %rdi,%r14
 2f6a97a:	cmp    $0x2,%rdx
 2f6a97e:	jae    2f6a98e <<standard_phaser::synth::Synthesizer>::generate_samples+0x2e>
 2f6a980:	test   %rbp,%rbp
 2f6a983:	jne    2f6ad9a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a989:	jmp    2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6a98e:	mov    (%r14),%r15
 2f6a991:	cmpb   $0x0,0x1c023(%r15)
 2f6a999:	jne    2f6ad9a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a99f:	movzbl 0x1c022(%r15),%eax
 2f6a9a7:	mov    %al,0x18(%rsp)
 2f6a9ab:	cmp    0x1be18(%r15),%al
 2f6a9b2:	jne    2f6ad9a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a9b8:	cmpb   $0x0,0x1c021(%r15)
 2f6a9c0:	jne    2f6b10d <<standard_phaser::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a9c6:	movb   $0x1,0x1c020(%r15)
 2f6a9ce:	mov    %rbp,%rsi
 2f6a9d1:	shl    $0x4,%rsi
 2f6a9d5:	lea    -0x10(%rsi),%rcx
 2f6a9d9:	mov    %ecx,%edx
 2f6a9db:	shr    $0x4,%edx
 2f6a9de:	inc    %edx
 2f6a9e0:	mov    %r12,%rax
 2f6a9e3:	and    $0x7,%edx
 2f6a9e6:	je     2f6aa0e <<standard_phaser::synth::Synthesizer>::generate_samples+0xae>
 2f6a9e8:	shl    $0x4,%edx
 2f6a9eb:	xorpd  %xmm0,%xmm0
 2f6a9ef:	mov    %r12,%rax
 2f6a9f2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa00:	movupd %xmm0,(%rax)
 2f6aa04:	add    $0x10,%rax
 2f6aa08:	add    $0xfffffffffffffff0,%rdx
 2f6aa0c:	jne    2f6aa00 <<standard_phaser::synth::Synthesizer>::generate_samples+0xa0>
 2f6aa0e:	lea    (%r12,%rsi,1),%rdx
 2f6aa12:	cmp    $0x70,%rcx
 2f6aa16:	jb     2f6aa50 <<standard_phaser::synth::Synthesizer>::generate_samples+0xf0>
 2f6aa18:	xorpd  %xmm0,%xmm0
 2f6aa1c:	nopl   0x0(%rax)
 2f6aa20:	movupd %xmm0,(%rax)
 2f6aa24:	movupd %xmm0,0x10(%rax)
 2f6aa29:	movupd %xmm0,0x20(%rax)
 2f6aa2e:	movupd %xmm0,0x30(%rax)
 2f6aa33:	movupd %xmm0,0x40(%rax)
 2f6aa38:	movupd %xmm0,0x50(%rax)
 2f6aa3d:	movupd %xmm0,0x60(%rax)
 2f6aa42:	movupd %xmm0,0x70(%rax)
 2f6aa47:	sub    $0xffffffffffffff80,%rax
 2f6aa4b:	cmp    %rdx,%rax
 2f6aa4e:	jne    2f6aa20 <<standard_phaser::synth::Synthesizer>::generate_samples+0xc0>
 2f6aa50:	cmpb   $0x0,0x18(%rsp)
 2f6aa55:	je     2f6ade2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x482>
 2f6aa5b:	lea    0x250(%rsp),%rbx
 2f6aa63:	jmp    2f6aa84 <<standard_phaser::synth::Synthesizer>::generate_samples+0x124>
 2f6aa65:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa70:	mov    %r14,%r12
 2f6aa73:	test   %rbp,%rbp
 2f6aa76:	lea    0x250(%rsp),%rbx
 2f6aa7e:	je     2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6aa84:	mov    $0x200,%edx
 2f6aa89:	lea    0x458(%rsp),%rdi
 2f6aa91:	xor    %esi,%esi
 2f6aa93:	mov    0x509fe(%rip),%r14        # 2fbb498 <memset@GLIBC_2.2.5>
 2f6aa9a:	call   *%r14
 2f6aa9d:	movsd  0x1be08(%r15),%xmm0
 2f6aaa6:	movsd  %xmm0,0x10(%rsp)
 2f6aaac:	movsd  0x1be10(%r15),%xmm0
 2f6aab5:	movsd  %xmm0,0x20(%rsp)
 2f6aabb:	mov    $0x200,%edx
 2f6aac0:	mov    %rbx,%rdi
 2f6aac3:	xor    %esi,%esi
 2f6aac5:	call   *%r14
 2f6aac8:	cmp    $0x20,%rbp
 2f6aacc:	mov    $0x20,%ebx
 2f6aad1:	cmovb  %rbp,%rbx
 2f6aad5:	mov    $0x200,%edx
 2f6aada:	lea    0x50(%rsp),%rdi
 2f6aadf:	xor    %esi,%esi
 2f6aae1:	call   *%r14
 2f6aae4:	mov    0x1be30(%r15),%rsi
 2f6aaeb:	cmp    $0x21,%rsi
 2f6aaef:	jae    2f6b0e5 <<standard_phaser::synth::Synthesizer>::generate_samples+0x785>
 2f6aaf5:	mov    %rbp,0x8(%rsp)
 2f6aafa:	test   %rsi,%rsi
 2f6aafd:	je     2f6ac60 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6ab03:	imul   $0xde8,%rsi,%rax
 2f6ab0a:	add    %r15,%rax
 2f6ab0d:	mov    %rax,0x28(%rsp)
 2f6ab12:	mov    %rbx,%r13
 2f6ab15:	shl    $0x4,%r13
 2f6ab19:	mov    %r15,%r14
 2f6ab1c:	jmp    2f6ab32 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1d2>
 2f6ab1e:	xchg   %ax,%ax
 2f6ab20:	add    $0xde8,%r14
 2f6ab27:	cmp    0x28(%rsp),%r14
 2f6ab2c:	je     2f6ac60 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6ab32:	movsd  0x1be38(%r15),%xmm0
 2f6ab3b:	mov    %r14,%rdi
 2f6ab3e:	lea    0x1bf88(%r15),%rsi
 2f6ab45:	lea    0x1bff8(%r15),%rdx
 2f6ab4c:	lea    0x250(%rsp),%rbp
 2f6ab54:	mov    %rbp,%rcx
 2f6ab57:	mov    %rbx,%r8
 2f6ab5a:	call   2f61450 <<standard_phaser::voice::Voice>::generate_samples>
 2f6ab5f:	lea    0xd48(%r14),%rdi
 2f6ab66:	cmpb   $0x2,0x18(%rsp)
 2f6ab6b:	jne    2f6abe0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x280>
 2f6ab6d:	mov    %rbp,%rsi
 2f6ab70:	mov    %rbx,%rdx
 2f6ab73:	lea    0x50(%rsp),%rcx
 2f6ab78:	mov    %rbx,%r8
 2f6ab7b:	movsd  0x10(%rsp),%xmm0
 2f6ab81:	call   2f71640 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<false>>
 2f6ab86:	cmpq   $0x2,0x8(%rsp)
 2f6ab8c:	jb     2f6ac01 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2a1>
 2f6ab8e:	xor    %eax,%eax
 2f6ab90:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6ab99:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6aba2:	addpd  %xmm0,%xmm1
 2f6aba6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6abac:	movupd (%r12,%rax,1),%xmm2
 2f6abb2:	addpd  %xmm0,%xmm2
 2f6abb6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6abbf:	movupd %xmm2,(%r12,%rax,1)
 2f6abc5:	add    $0x10,%rax
 2f6abc9:	cmp    %rax,%r13
 2f6abcc:	jne    2f6ab90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x230>
 2f6abce:	jmp    2f6ab20 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6abd3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6abe0:	mov    %rbp,%rsi
 2f6abe3:	mov    %rbx,%rdx
 2f6abe6:	lea    0x50(%rsp),%rcx
 2f6abeb:	mov    %rbx,%r8
 2f6abee:	movsd  0x10(%rsp),%xmm0
 2f6abf4:	call   2f71ae0 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<true>>
 2f6abf9:	cmpq   $0x2,0x8(%rsp)
 2f6abff:	jae    2f6ab8e <<standard_phaser::synth::Synthesizer>::generate_samples+0x22e>
 2f6ac01:	xor    %eax,%eax
 2f6ac03:	mov    %rbx,%rcx
 2f6ac06:	cs nopw 0x0(%rax,%rax,1)
 2f6ac10:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6ac19:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6ac22:	addpd  %xmm0,%xmm1
 2f6ac26:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6ac2f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ac35:	movupd (%r12,%rax,1),%xmm1
 2f6ac3b:	addpd  %xmm0,%xmm1
 2f6ac3f:	movupd %xmm1,(%r12,%rax,1)
 2f6ac45:	add    $0x10,%rax
 2f6ac49:	dec    %rcx
 2f6ac4c:	jne    2f6ac10 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2b0>
 2f6ac4e:	jmp    2f6ab20 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6ac53:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac60:	mov    %ebx,%r14d
 2f6ac63:	shl    $0x4,%r14d
 2f6ac67:	add    %r12,%r14
 2f6ac6a:	mov    0x8(%rsp),%rbp
 2f6ac6f:	sub    %rbx,%rbp
 2f6ac72:	movsd  -0x2f63e12(%rip),%xmm6        # 6e68 <__abi_tag+0x6b6c>
 2f6ac7a:	subsd  0x20(%rsp),%xmm6
 2f6ac80:	xor    %r13d,%r13d
 2f6ac83:	movsd  %xmm6,0x10(%rsp)
 2f6ac89:	jmp    2f6ad0c <<standard_phaser::synth::Synthesizer>::generate_samples+0x3ac>
 2f6ac8e:	xchg   %ax,%ax
 2f6ac90:	mulsd  %xmm6,%xmm3
 2f6ac94:	movsd  0x20(%rsp),%xmm4
 2f6ac9a:	mulsd  %xmm4,%xmm0
 2f6ac9e:	addsd  %xmm3,%xmm0
 2f6aca2:	mulsd  %xmm6,%xmm2
 2f6aca6:	mulsd  %xmm4,%xmm1
 2f6acaa:	addsd  %xmm2,%xmm1
 2f6acae:	movsd  %xmm0,0x30(%rsp)
 2f6acb4:	movsd  %xmm1,0x38(%rsp)
 2f6acba:	lea    0x40(%rsp),%rdi
 2f6acbf:	lea    0x1bd00(%r15),%rsi
 2f6acc6:	lea    0x30(%rsp),%rdx
 2f6accb:	movsd  %xmm7,0x8(%rsp)
 2f6acd1:	call   2f70a90 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6acd6:	movsd  0x10(%rsp),%xmm6
 2f6acdc:	movsd  0x40(%rsp),%xmm0
 2f6ace2:	movsd  0x8(%rsp),%xmm1
 2f6ace8:	mulsd  %xmm1,%xmm0
 2f6acec:	mulsd  0x48(%rsp),%xmm1
 2f6acf2:	movsd  %xmm0,(%r12,%r13,1)
 2f6acf8:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6acff:	add    $0x10,%r13
 2f6ad03:	dec    %rbx
 2f6ad06:	je     2f6aa70 <<standard_phaser::synth::Synthesizer>::generate_samples+0x110>
 2f6ad0c:	movsd  (%r12,%r13,1),%xmm0
 2f6ad12:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6ad19:	movsd  0x1c008(%r15),%xmm3
 2f6ad22:	movsd  0x1c010(%r15),%xmm2
 2f6ad2b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6ad34:	lea    0x1c008(%r15),%rax
 2f6ad3b:	movups %xmm4,(%rax)
 2f6ad3e:	movsd  0x1bf80(%r15),%xmm7
 2f6ad47:	movsd  0x1c018(%r15),%xmm4
 2f6ad50:	movsd  %xmm7,0x1c018(%r15)
 2f6ad59:	cmpb   $0x0,0x1bdf8(%r15)
 2f6ad61:	jne    2f6ac90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x330>
 2f6ad67:	mulsd  %xmm4,%xmm3
 2f6ad6b:	mulsd  %xmm6,%xmm3
 2f6ad6f:	mulsd  %xmm7,%xmm0
 2f6ad73:	movsd  0x20(%rsp),%xmm5
 2f6ad79:	mulsd  %xmm5,%xmm0
 2f6ad7d:	addsd  %xmm3,%xmm0
 2f6ad81:	mulsd  %xmm4,%xmm2
 2f6ad85:	mulsd  %xmm6,%xmm2
 2f6ad89:	mulsd  %xmm7,%xmm1
 2f6ad8d:	mulsd  %xmm5,%xmm1
 2f6ad91:	addsd  %xmm2,%xmm1
 2f6ad95:	jmp    2f6acf2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x392>
 2f6ad9a:	shl    $0x4,%rbp
 2f6ad9e:	xor    %ebx,%ebx
 2f6ada0:	lea    0x50(%rsp),%r15
 2f6ada5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6adb0:	mov    %r15,%rdi
 2f6adb3:	mov    %r14,%rsi
 2f6adb6:	call   2f6a1c0 <<standard_phaser::synth::Synthesizer>::generate_sample>
 2f6adbb:	movupd 0x50(%rsp),%xmm0
 2f6adc1:	movupd %xmm0,(%r12,%rbx,1)
 2f6adc7:	add    $0x10,%rbx
 2f6adcb:	cmp    %rbx,%rbp
 2f6adce:	jne    2f6adb0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x450>
 2f6add0:	add    $0x658,%rsp
 2f6add7:	pop    %rbx
 2f6add8:	pop    %r12
 2f6adda:	pop    %r13
 2f6addc:	pop    %r14
 2f6adde:	pop    %r15
 2f6ade0:	pop    %rbp
 2f6ade1:	ret
 2f6ade2:	mov    %rdx,0x28(%rsp)
 2f6ade7:	mov    %rsi,0x18(%rsp)
 2f6adec:	mov    %r12,%rbx
 2f6adef:	jmp    2f6ae17 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4b7>
 2f6adf1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ae00:	mov    %r14d,%eax
 2f6ae03:	shl    $0x4,%eax
 2f6ae06:	add    %rax,%rbx
 2f6ae09:	mov    0x8(%rsp),%rbp
 2f6ae0e:	sub    %r14,%rbp
 2f6ae11:	je     2f6af52 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ae17:	cmp    $0x20,%rbp
 2f6ae1b:	mov    $0x20,%r14d
 2f6ae21:	cmovb  %rbp,%r14
 2f6ae25:	mov    $0x200,%edx
 2f6ae2a:	lea    0x50(%rsp),%rdi
 2f6ae2f:	xor    %esi,%esi
 2f6ae31:	call   *0x50661(%rip)        # 2fbb498 <memset@GLIBC_2.2.5>
 2f6ae37:	mov    0x1be30(%r15),%rsi
 2f6ae3e:	cmp    $0x21,%rsi
 2f6ae42:	jae    2f6b0f9 <<standard_phaser::synth::Synthesizer>::generate_samples+0x799>
 2f6ae48:	mov    %rbp,0x8(%rsp)
 2f6ae4d:	test   %rsi,%rsi
 2f6ae50:	je     2f6ae00 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae52:	imul   $0xde8,%rsi,%rax
 2f6ae59:	add    %r15,%rax
 2f6ae5c:	mov    %rax,0x20(%rsp)
 2f6ae61:	mov    %r14d,%eax
 2f6ae64:	and    $0x3e,%eax
 2f6ae67:	mov    %rax,0x10(%rsp)
 2f6ae6c:	mov    %r14,%r13
 2f6ae6f:	shl    $0x4,%r13
 2f6ae73:	and    $0xffffffffffffffe0,%r13
 2f6ae77:	mov    %r15,%rbp
 2f6ae7a:	jmp    2f6ae92 <<standard_phaser::synth::Synthesizer>::generate_samples+0x532>
 2f6ae7c:	nopl   0x0(%rax)
 2f6ae80:	add    $0xde8,%rbp
 2f6ae87:	cmp    0x20(%rsp),%rbp
 2f6ae8c:	je     2f6ae00 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae92:	movsd  0x1be38(%r15),%xmm0
 2f6ae9b:	mov    %rbp,%rdi
 2f6ae9e:	lea    0x1bf88(%r15),%rsi
 2f6aea5:	lea    0x1bff8(%r15),%rdx
 2f6aeac:	lea    0x50(%rsp),%rcx
 2f6aeb1:	mov    %r14,%r8
 2f6aeb4:	call   2f61450 <<standard_phaser::voice::Voice>::generate_samples>
 2f6aeb9:	cmpq   $0x4,0x8(%rsp)
 2f6aebf:	jae    2f6aed0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x570>
 2f6aec1:	xor    %eax,%eax
 2f6aec3:	jmp    2f6af24 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5c4>
 2f6aec5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aed0:	xor    %eax,%eax
 2f6aed2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aee0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aee6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6aeec:	movupd (%rbx,%rax,1),%xmm2
 2f6aef1:	addpd  %xmm0,%xmm2
 2f6aef5:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6aefb:	addpd  %xmm1,%xmm0
 2f6aeff:	movupd %xmm2,(%rbx,%rax,1)
 2f6af04:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6af0a:	add    $0x20,%rax
 2f6af0e:	cmp    %rax,%r13
 2f6af11:	jne    2f6aee0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x580>
 2f6af13:	mov    0x10(%rsp),%rcx
 2f6af18:	mov    %rcx,%rax
 2f6af1b:	cmp    %rcx,%r14
 2f6af1e:	je     2f6ae80 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6af24:	mov    %r14,%rcx
 2f6af27:	sub    %rax,%rcx
 2f6af2a:	shl    $0x4,%eax
 2f6af2d:	nopl   (%rax)
 2f6af30:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6af36:	movupd (%rbx,%rax,1),%xmm1
 2f6af3b:	addpd  %xmm0,%xmm1
 2f6af3f:	movupd %xmm1,(%rbx,%rax,1)
 2f6af44:	add    $0x10,%rax
 2f6af48:	dec    %rcx
 2f6af4b:	jne    2f6af30 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5d0>
 2f6af4d:	jmp    2f6ae80 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6af52:	lea    0x1c008(%r15),%rbp
 2f6af59:	cmpb   $0x1,0x1bdf8(%r15)
 2f6af61:	jne    2f6b04d <<standard_phaser::synth::Synthesizer>::generate_samples+0x6ed>
 2f6af67:	lea    0x1bd00(%r15),%r14
 2f6af6e:	lea    0x50(%rsp),%rbx
 2f6af73:	lea    0x250(%rsp),%r13
 2f6af7b:	mov    0x28(%rsp),%rax
 2f6af80:	jmp    2f6afea <<standard_phaser::synth::Synthesizer>::generate_samples+0x68a>
 2f6af82:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6af90:	xorpd  %xmm1,%xmm1
 2f6af94:	addpd  %xmm1,%xmm0
 2f6af98:	movapd %xmm0,0x250(%rsp)
 2f6afa1:	mov    %rbx,%rdi
 2f6afa4:	mov    %r14,%rsi
 2f6afa7:	mov    %r13,%rdx
 2f6afaa:	movsd  %xmm4,0x8(%rsp)
 2f6afb0:	call   2f70a90 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6afb5:	mov    0x28(%rsp),%rax
 2f6afba:	movsd  0x50(%rsp),%xmm1
 2f6afc0:	movsd  0x8(%rsp),%xmm0
 2f6afc6:	mulsd  %xmm0,%xmm1
 2f6afca:	mulsd  0x58(%rsp),%xmm0
 2f6afd0:	movsd  %xmm1,(%r12)
 2f6afd6:	movsd  %xmm0,0x8(%r12)
 2f6afdd:	add    $0x10,%r12
 2f6afe1:	cmp    %rax,%r12
 2f6afe4:	je     2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6afea:	movupd 0x1c008(%r15),%xmm0
 2f6aff3:	movupd (%r12),%xmm1
 2f6aff9:	movupd %xmm1,0x0(%rbp)
 2f6affe:	movsd  0x1bf80(%r15),%xmm4
 2f6b007:	movsd  0x1c018(%r15),%xmm2
 2f6b010:	movsd  %xmm4,0x1c018(%r15)
 2f6b019:	cmpb   $0x0,0x1bdf8(%r15)
 2f6b021:	jne    2f6af90 <<standard_phaser::synth::Synthesizer>::generate_samples+0x630>
 2f6b027:	movapd %xmm0,%xmm1
 2f6b02b:	mulsd  %xmm2,%xmm1
 2f6b02f:	xorpd  %xmm3,%xmm3
 2f6b033:	mulsd  %xmm3,%xmm4
 2f6b037:	mulsd  %xmm3,%xmm4
 2f6b03b:	addsd  %xmm4,%xmm1
 2f6b03f:	unpckhpd %xmm0,%xmm0
 2f6b043:	mulsd  %xmm2,%xmm0
 2f6b047:	addsd  %xmm4,%xmm0
 2f6b04b:	jmp    2f6afd0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x670>
 2f6b04d:	movsd  0x1bf80(%r15),%xmm0
 2f6b056:	xorpd  %xmm2,%xmm2
 2f6b05a:	movapd %xmm0,%xmm1
 2f6b05e:	mulsd  %xmm2,%xmm1
 2f6b062:	mulsd  %xmm2,%xmm1
 2f6b066:	unpcklpd %xmm1,%xmm1
 2f6b06a:	movupd 0x1c008(%r15),%xmm2
 2f6b073:	movupd (%r12),%xmm3
 2f6b079:	movsd  0x1c018(%r15),%xmm4
 2f6b082:	movupd %xmm3,0x0(%rbp)
 2f6b087:	unpcklpd %xmm4,%xmm4
 2f6b08b:	mulpd  %xmm2,%xmm4
 2f6b08f:	addpd  %xmm1,%xmm4
 2f6b093:	movupd %xmm4,(%r12)
 2f6b099:	movapd %xmm0,%xmm2
 2f6b09d:	unpcklpd %xmm0,%xmm2
 2f6b0a1:	mov    $0x10,%eax
 2f6b0a6:	mov    0x18(%rsp),%rcx
 2f6b0ab:	nopl   0x0(%rax,%rax,1)
 2f6b0b0:	movupd 0x0(%rbp),%xmm3
 2f6b0b5:	mulpd  %xmm2,%xmm3
 2f6b0b9:	movupd (%r12,%rax,1),%xmm4
 2f6b0bf:	movupd %xmm4,0x0(%rbp)
 2f6b0c4:	addpd  %xmm1,%xmm3
 2f6b0c8:	movupd %xmm3,(%r12,%rax,1)
 2f6b0ce:	add    $0x10,%rax
 2f6b0d2:	cmp    %rax,%rcx
 2f6b0d5:	jne    2f6b0b0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x750>
 2f6b0d7:	movsd  %xmm0,0x1c018(%r15)
 2f6b0e0:	jmp    2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6b0e5:	lea    0x4da1c(%rip),%rcx        # 2fb8b08 <__frame_dummy_init_array_entry+0x488>
 2f6b0ec:	mov    $0x20,%edx
 2f6b0f1:	xor    %edi,%edi
 2f6b0f3:	call   *0x50367(%rip)        # 2fbb460 <_DYNAMIC+0x350>
 2f6b0f9:	lea    0x4da20(%rip),%rcx        # 2fb8b20 <__frame_dummy_init_array_entry+0x4a0>
 2f6b100:	mov    $0x20,%edx
 2f6b105:	xor    %edi,%edi
 2f6b107:	call   *0x50353(%rip)        # 2fbb460 <_DYNAMIC+0x350>
 2f6b10d:	mov    %r15,%rdi
 2f6b110:	call   2f6b130 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6b115:	movzbl 0x1c022(%r15),%eax
 2f6b11d:	mov    %al,0x18(%rsp)
 2f6b121:	jmp    2f6a9c6 <<standard_phaser::synth::Synthesizer>::generate_samples+0x66>
 2f6b126:	int3
 2f6b127:	int3
 2f6b128:	int3
 2f6b129:	int3
 2f6b12a:	int3
 2f6b12b:	int3
 2f6b12c:	int3
 2f6b12d:	int3
 2f6b12e:	int3
 2f6b12f:	int3
