
@EXPERIMENT_ROOT@/experiments/layout/hot-order/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a930 <<standard_phaser::synth::Synthesizer>::generate_samples>:
 2f6a930:	push   %rbp
 2f6a931:	push   %r15
 2f6a933:	push   %r14
 2f6a935:	push   %r13
 2f6a937:	push   %r12
 2f6a939:	push   %rbx
 2f6a93a:	sub    $0x658,%rsp
 2f6a941:	mov    %rdx,%rbp
 2f6a944:	mov    %rsi,%r12
 2f6a947:	mov    %rdi,%r14
 2f6a94a:	cmp    $0x2,%rdx
 2f6a94e:	jae    2f6a95e <<standard_phaser::synth::Synthesizer>::generate_samples+0x2e>
 2f6a950:	test   %rbp,%rbp
 2f6a953:	jne    2f6ad6a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a959:	jmp    2f6ada0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6a95e:	mov    (%r14),%r15
 2f6a961:	cmpb   $0x0,0x1bee9(%r15)
 2f6a969:	jne    2f6ad6a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a96f:	movzbl 0x1bee8(%r15),%eax
 2f6a977:	mov    %al,0x18(%rsp)
 2f6a97b:	cmp    0x1bf18(%r15),%al
 2f6a982:	jne    2f6ad6a <<standard_phaser::synth::Synthesizer>::generate_samples+0x43a>
 2f6a988:	cmpb   $0x0,0x1beeb(%r15)
 2f6a990:	jne    2f6b0dd <<standard_phaser::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a996:	movb   $0x1,0x1beea(%r15)
 2f6a99e:	mov    %rbp,%rsi
 2f6a9a1:	shl    $0x4,%rsi
 2f6a9a5:	lea    -0x10(%rsi),%rcx
 2f6a9a9:	mov    %ecx,%edx
 2f6a9ab:	shr    $0x4,%edx
 2f6a9ae:	inc    %edx
 2f6a9b0:	mov    %r12,%rax
 2f6a9b3:	and    $0x7,%edx
 2f6a9b6:	je     2f6a9de <<standard_phaser::synth::Synthesizer>::generate_samples+0xae>
 2f6a9b8:	shl    $0x4,%edx
 2f6a9bb:	xorpd  %xmm0,%xmm0
 2f6a9bf:	mov    %r12,%rax
 2f6a9c2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a9d0:	movupd %xmm0,(%rax)
 2f6a9d4:	add    $0x10,%rax
 2f6a9d8:	add    $0xfffffffffffffff0,%rdx
 2f6a9dc:	jne    2f6a9d0 <<standard_phaser::synth::Synthesizer>::generate_samples+0xa0>
 2f6a9de:	lea    (%r12,%rsi,1),%rdx
 2f6a9e2:	cmp    $0x70,%rcx
 2f6a9e6:	jb     2f6aa20 <<standard_phaser::synth::Synthesizer>::generate_samples+0xf0>
 2f6a9e8:	xorpd  %xmm0,%xmm0
 2f6a9ec:	nopl   0x0(%rax)
 2f6a9f0:	movupd %xmm0,(%rax)
 2f6a9f4:	movupd %xmm0,0x10(%rax)
 2f6a9f9:	movupd %xmm0,0x20(%rax)
 2f6a9fe:	movupd %xmm0,0x30(%rax)
 2f6aa03:	movupd %xmm0,0x40(%rax)
 2f6aa08:	movupd %xmm0,0x50(%rax)
 2f6aa0d:	movupd %xmm0,0x60(%rax)
 2f6aa12:	movupd %xmm0,0x70(%rax)
 2f6aa17:	sub    $0xffffffffffffff80,%rax
 2f6aa1b:	cmp    %rdx,%rax
 2f6aa1e:	jne    2f6a9f0 <<standard_phaser::synth::Synthesizer>::generate_samples+0xc0>
 2f6aa20:	cmpb   $0x0,0x18(%rsp)
 2f6aa25:	je     2f6adb2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x482>
 2f6aa2b:	lea    0x250(%rsp),%rbx
 2f6aa33:	jmp    2f6aa54 <<standard_phaser::synth::Synthesizer>::generate_samples+0x124>
 2f6aa35:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa40:	mov    %r14,%r12
 2f6aa43:	test   %rbp,%rbp
 2f6aa46:	lea    0x250(%rsp),%rbx
 2f6aa4e:	je     2f6ada0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6aa54:	mov    $0x200,%edx
 2f6aa59:	lea    0x458(%rsp),%rdi
 2f6aa61:	xor    %esi,%esi
 2f6aa63:	mov    0x509de(%rip),%r14        # 2fbb448 <memset@GLIBC_2.2.5>
 2f6aa6a:	call   *%r14
 2f6aa6d:	movsd  0x1bf08(%r15),%xmm0
 2f6aa76:	movsd  %xmm0,0x10(%rsp)
 2f6aa7c:	movsd  0x1bf10(%r15),%xmm0
 2f6aa85:	movsd  %xmm0,0x20(%rsp)
 2f6aa8b:	mov    $0x200,%edx
 2f6aa90:	mov    %rbx,%rdi
 2f6aa93:	xor    %esi,%esi
 2f6aa95:	call   *%r14
 2f6aa98:	cmp    $0x20,%rbp
 2f6aa9c:	mov    $0x20,%ebx
 2f6aaa1:	cmovb  %rbp,%rbx
 2f6aaa5:	mov    $0x200,%edx
 2f6aaaa:	lea    0x50(%rsp),%rdi
 2f6aaaf:	xor    %esi,%esi
 2f6aab1:	call   *%r14
 2f6aab4:	mov    0x1bd10(%r15),%rsi
 2f6aabb:	cmp    $0x21,%rsi
 2f6aabf:	jae    2f6b0b5 <<standard_phaser::synth::Synthesizer>::generate_samples+0x785>
 2f6aac5:	mov    %rbp,0x8(%rsp)
 2f6aaca:	test   %rsi,%rsi
 2f6aacd:	je     2f6ac30 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6aad3:	imul   $0xde8,%rsi,%rax
 2f6aada:	add    %r15,%rax
 2f6aadd:	mov    %rax,0x28(%rsp)
 2f6aae2:	mov    %rbx,%r13
 2f6aae5:	shl    $0x4,%r13
 2f6aae9:	mov    %r15,%r14
 2f6aaec:	jmp    2f6ab02 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1d2>
 2f6aaee:	xchg   %ax,%ax
 2f6aaf0:	add    $0xde8,%r14
 2f6aaf7:	cmp    0x28(%rsp),%r14
 2f6aafc:	je     2f6ac30 <<standard_phaser::synth::Synthesizer>::generate_samples+0x300>
 2f6ab02:	movsd  0x1bd18(%r15),%xmm0
 2f6ab0b:	mov    %r14,%rdi
 2f6ab0e:	lea    0x1be68(%r15),%rsi
 2f6ab15:	lea    0x1bed8(%r15),%rdx
 2f6ab1c:	lea    0x250(%rsp),%rbp
 2f6ab24:	mov    %rbp,%rcx
 2f6ab27:	mov    %rbx,%r8
 2f6ab2a:	call   2f61430 <<standard_phaser::voice::Voice>::generate_samples>
 2f6ab2f:	lea    0xd48(%r14),%rdi
 2f6ab36:	cmpb   $0x2,0x18(%rsp)
 2f6ab3b:	jne    2f6abb0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x280>
 2f6ab3d:	mov    %rbp,%rsi
 2f6ab40:	mov    %rbx,%rdx
 2f6ab43:	lea    0x50(%rsp),%rcx
 2f6ab48:	mov    %rbx,%r8
 2f6ab4b:	movsd  0x10(%rsp),%xmm0
 2f6ab51:	call   2f715f0 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<false>>
 2f6ab56:	cmpq   $0x2,0x8(%rsp)
 2f6ab5c:	jb     2f6abd1 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2a1>
 2f6ab5e:	xor    %eax,%eax
 2f6ab60:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6ab69:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6ab72:	addpd  %xmm0,%xmm1
 2f6ab76:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ab7c:	movupd (%r12,%rax,1),%xmm2
 2f6ab82:	addpd  %xmm0,%xmm2
 2f6ab86:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6ab8f:	movupd %xmm2,(%r12,%rax,1)
 2f6ab95:	add    $0x10,%rax
 2f6ab99:	cmp    %rax,%r13
 2f6ab9c:	jne    2f6ab60 <<standard_phaser::synth::Synthesizer>::generate_samples+0x230>
 2f6ab9e:	jmp    2f6aaf0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6aba3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6abb0:	mov    %rbp,%rsi
 2f6abb3:	mov    %rbx,%rdx
 2f6abb6:	lea    0x50(%rsp),%rcx
 2f6abbb:	mov    %rbx,%r8
 2f6abbe:	movsd  0x10(%rsp),%xmm0
 2f6abc4:	call   2f71a90 <<standard_phaser::distortion::Distortion>::process_adaa_samples::<true>>
 2f6abc9:	cmpq   $0x2,0x8(%rsp)
 2f6abcf:	jae    2f6ab5e <<standard_phaser::synth::Synthesizer>::generate_samples+0x22e>
 2f6abd1:	xor    %eax,%eax
 2f6abd3:	mov    %rbx,%rcx
 2f6abd6:	cs nopw 0x0(%rax,%rax,1)
 2f6abe0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6abe9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6abf2:	addpd  %xmm0,%xmm1
 2f6abf6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6abff:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6ac05:	movupd (%r12,%rax,1),%xmm1
 2f6ac0b:	addpd  %xmm0,%xmm1
 2f6ac0f:	movupd %xmm1,(%r12,%rax,1)
 2f6ac15:	add    $0x10,%rax
 2f6ac19:	dec    %rcx
 2f6ac1c:	jne    2f6abe0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x2b0>
 2f6ac1e:	jmp    2f6aaf0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x1c0>
 2f6ac23:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6ac30:	mov    %ebx,%r14d
 2f6ac33:	shl    $0x4,%r14d
 2f6ac37:	add    %r12,%r14
 2f6ac3a:	mov    0x8(%rsp),%rbp
 2f6ac3f:	sub    %rbx,%rbp
 2f6ac42:	movsd  -0x2f63df2(%rip),%xmm6        # 6e58 <__abi_tag+0x6b5c>
 2f6ac4a:	subsd  0x20(%rsp),%xmm6
 2f6ac50:	xor    %r13d,%r13d
 2f6ac53:	movsd  %xmm6,0x10(%rsp)
 2f6ac59:	jmp    2f6acdc <<standard_phaser::synth::Synthesizer>::generate_samples+0x3ac>
 2f6ac5e:	xchg   %ax,%ax
 2f6ac60:	mulsd  %xmm6,%xmm3
 2f6ac64:	movsd  0x20(%rsp),%xmm4
 2f6ac6a:	mulsd  %xmm4,%xmm0
 2f6ac6e:	addsd  %xmm3,%xmm0
 2f6ac72:	mulsd  %xmm6,%xmm2
 2f6ac76:	mulsd  %xmm4,%xmm1
 2f6ac7a:	addsd  %xmm2,%xmm1
 2f6ac7e:	movsd  %xmm0,0x30(%rsp)
 2f6ac84:	movsd  %xmm1,0x38(%rsp)
 2f6ac8a:	lea    0x40(%rsp),%rdi
 2f6ac8f:	lea    0x1bf20(%r15),%rsi
 2f6ac96:	lea    0x30(%rsp),%rdx
 2f6ac9b:	movsd  %xmm7,0x8(%rsp)
 2f6aca1:	call   2f70a60 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6aca6:	movsd  0x10(%rsp),%xmm6
 2f6acac:	movsd  0x40(%rsp),%xmm0
 2f6acb2:	movsd  0x8(%rsp),%xmm1
 2f6acb8:	mulsd  %xmm1,%xmm0
 2f6acbc:	mulsd  0x48(%rsp),%xmm1
 2f6acc2:	movsd  %xmm0,(%r12,%r13,1)
 2f6acc8:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6accf:	add    $0x10,%r13
 2f6acd3:	dec    %rbx
 2f6acd6:	je     2f6aa40 <<standard_phaser::synth::Synthesizer>::generate_samples+0x110>
 2f6acdc:	movsd  (%r12,%r13,1),%xmm0
 2f6ace2:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6ace9:	movsd  0x1bef0(%r15),%xmm3
 2f6acf2:	movsd  0x1bef8(%r15),%xmm2
 2f6acfb:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6ad04:	lea    0x1bef0(%r15),%rax
 2f6ad0b:	movups %xmm4,(%rax)
 2f6ad0e:	movsd  0x1be60(%r15),%xmm7
 2f6ad17:	movsd  0x1bf00(%r15),%xmm4
 2f6ad20:	movsd  %xmm7,0x1bf00(%r15)
 2f6ad29:	cmpb   $0x0,0x1c018(%r15)
 2f6ad31:	jne    2f6ac60 <<standard_phaser::synth::Synthesizer>::generate_samples+0x330>
 2f6ad37:	mulsd  %xmm4,%xmm3
 2f6ad3b:	mulsd  %xmm6,%xmm3
 2f6ad3f:	mulsd  %xmm7,%xmm0
 2f6ad43:	movsd  0x20(%rsp),%xmm5
 2f6ad49:	mulsd  %xmm5,%xmm0
 2f6ad4d:	addsd  %xmm3,%xmm0
 2f6ad51:	mulsd  %xmm4,%xmm2
 2f6ad55:	mulsd  %xmm6,%xmm2
 2f6ad59:	mulsd  %xmm7,%xmm1
 2f6ad5d:	mulsd  %xmm5,%xmm1
 2f6ad61:	addsd  %xmm2,%xmm1
 2f6ad65:	jmp    2f6acc2 <<standard_phaser::synth::Synthesizer>::generate_samples+0x392>
 2f6ad6a:	shl    $0x4,%rbp
 2f6ad6e:	xor    %ebx,%ebx
 2f6ad70:	lea    0x50(%rsp),%r15
 2f6ad75:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6ad80:	mov    %r15,%rdi
 2f6ad83:	mov    %r14,%rsi
 2f6ad86:	call   2f6a190 <<standard_phaser::synth::Synthesizer>::generate_sample>
 2f6ad8b:	movupd 0x50(%rsp),%xmm0
 2f6ad91:	movupd %xmm0,(%r12,%rbx,1)
 2f6ad97:	add    $0x10,%rbx
 2f6ad9b:	cmp    %rbx,%rbp
 2f6ad9e:	jne    2f6ad80 <<standard_phaser::synth::Synthesizer>::generate_samples+0x450>
 2f6ada0:	add    $0x658,%rsp
 2f6ada7:	pop    %rbx
 2f6ada8:	pop    %r12
 2f6adaa:	pop    %r13
 2f6adac:	pop    %r14
 2f6adae:	pop    %r15
 2f6adb0:	pop    %rbp
 2f6adb1:	ret
 2f6adb2:	mov    %rdx,0x28(%rsp)
 2f6adb7:	mov    %rsi,0x18(%rsp)
 2f6adbc:	mov    %r12,%rbx
 2f6adbf:	jmp    2f6ade7 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4b7>
 2f6adc1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6add0:	mov    %r14d,%eax
 2f6add3:	shl    $0x4,%eax
 2f6add6:	add    %rax,%rbx
 2f6add9:	mov    0x8(%rsp),%rbp
 2f6adde:	sub    %r14,%rbp
 2f6ade1:	je     2f6af22 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5f2>
 2f6ade7:	cmp    $0x20,%rbp
 2f6adeb:	mov    $0x20,%r14d
 2f6adf1:	cmovb  %rbp,%r14
 2f6adf5:	mov    $0x200,%edx
 2f6adfa:	lea    0x50(%rsp),%rdi
 2f6adff:	xor    %esi,%esi
 2f6ae01:	call   *0x50641(%rip)        # 2fbb448 <memset@GLIBC_2.2.5>
 2f6ae07:	mov    0x1bd10(%r15),%rsi
 2f6ae0e:	cmp    $0x21,%rsi
 2f6ae12:	jae    2f6b0c9 <<standard_phaser::synth::Synthesizer>::generate_samples+0x799>
 2f6ae18:	mov    %rbp,0x8(%rsp)
 2f6ae1d:	test   %rsi,%rsi
 2f6ae20:	je     2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae22:	imul   $0xde8,%rsi,%rax
 2f6ae29:	add    %r15,%rax
 2f6ae2c:	mov    %rax,0x20(%rsp)
 2f6ae31:	mov    %r14d,%eax
 2f6ae34:	and    $0x3e,%eax
 2f6ae37:	mov    %rax,0x10(%rsp)
 2f6ae3c:	mov    %r14,%r13
 2f6ae3f:	shl    $0x4,%r13
 2f6ae43:	and    $0xffffffffffffffe0,%r13
 2f6ae47:	mov    %r15,%rbp
 2f6ae4a:	jmp    2f6ae62 <<standard_phaser::synth::Synthesizer>::generate_samples+0x532>
 2f6ae4c:	nopl   0x0(%rax)
 2f6ae50:	add    $0xde8,%rbp
 2f6ae57:	cmp    0x20(%rsp),%rbp
 2f6ae5c:	je     2f6add0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x4a0>
 2f6ae62:	movsd  0x1bd18(%r15),%xmm0
 2f6ae6b:	mov    %rbp,%rdi
 2f6ae6e:	lea    0x1be68(%r15),%rsi
 2f6ae75:	lea    0x1bed8(%r15),%rdx
 2f6ae7c:	lea    0x50(%rsp),%rcx
 2f6ae81:	mov    %r14,%r8
 2f6ae84:	call   2f61430 <<standard_phaser::voice::Voice>::generate_samples>
 2f6ae89:	cmpq   $0x4,0x8(%rsp)
 2f6ae8f:	jae    2f6aea0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x570>
 2f6ae91:	xor    %eax,%eax
 2f6ae93:	jmp    2f6aef4 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5c4>
 2f6ae95:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aea0:	xor    %eax,%eax
 2f6aea2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aeb0:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aeb6:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6aebc:	movupd (%rbx,%rax,1),%xmm2
 2f6aec1:	addpd  %xmm0,%xmm2
 2f6aec5:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6aecb:	addpd  %xmm1,%xmm0
 2f6aecf:	movupd %xmm2,(%rbx,%rax,1)
 2f6aed4:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6aeda:	add    $0x20,%rax
 2f6aede:	cmp    %rax,%r13
 2f6aee1:	jne    2f6aeb0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x580>
 2f6aee3:	mov    0x10(%rsp),%rcx
 2f6aee8:	mov    %rcx,%rax
 2f6aeeb:	cmp    %rcx,%r14
 2f6aeee:	je     2f6ae50 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6aef4:	mov    %r14,%rcx
 2f6aef7:	sub    %rax,%rcx
 2f6aefa:	shl    $0x4,%eax
 2f6aefd:	nopl   (%rax)
 2f6af00:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6af06:	movupd (%rbx,%rax,1),%xmm1
 2f6af0b:	addpd  %xmm0,%xmm1
 2f6af0f:	movupd %xmm1,(%rbx,%rax,1)
 2f6af14:	add    $0x10,%rax
 2f6af18:	dec    %rcx
 2f6af1b:	jne    2f6af00 <<standard_phaser::synth::Synthesizer>::generate_samples+0x5d0>
 2f6af1d:	jmp    2f6ae50 <<standard_phaser::synth::Synthesizer>::generate_samples+0x520>
 2f6af22:	lea    0x1bef0(%r15),%rbp
 2f6af29:	cmpb   $0x1,0x1c018(%r15)
 2f6af31:	jne    2f6b01d <<standard_phaser::synth::Synthesizer>::generate_samples+0x6ed>
 2f6af37:	lea    0x1bf20(%r15),%r14
 2f6af3e:	lea    0x50(%rsp),%rbx
 2f6af43:	lea    0x250(%rsp),%r13
 2f6af4b:	mov    0x28(%rsp),%rax
 2f6af50:	jmp    2f6afba <<standard_phaser::synth::Synthesizer>::generate_samples+0x68a>
 2f6af52:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6af60:	xorpd  %xmm1,%xmm1
 2f6af64:	addpd  %xmm1,%xmm0
 2f6af68:	movapd %xmm0,0x250(%rsp)
 2f6af71:	mov    %rbx,%rdi
 2f6af74:	mov    %r14,%rsi
 2f6af77:	mov    %r13,%rdx
 2f6af7a:	movsd  %xmm4,0x8(%rsp)
 2f6af80:	call   2f70a60 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6af85:	mov    0x28(%rsp),%rax
 2f6af8a:	movsd  0x50(%rsp),%xmm1
 2f6af90:	movsd  0x8(%rsp),%xmm0
 2f6af96:	mulsd  %xmm0,%xmm1
 2f6af9a:	mulsd  0x58(%rsp),%xmm0
 2f6afa0:	movsd  %xmm1,(%r12)
 2f6afa6:	movsd  %xmm0,0x8(%r12)
 2f6afad:	add    $0x10,%r12
 2f6afb1:	cmp    %rax,%r12
 2f6afb4:	je     2f6ada0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6afba:	movupd 0x1bef0(%r15),%xmm0
 2f6afc3:	movupd (%r12),%xmm1
 2f6afc9:	movupd %xmm1,0x0(%rbp)
 2f6afce:	movsd  0x1be60(%r15),%xmm4
 2f6afd7:	movsd  0x1bf00(%r15),%xmm2
 2f6afe0:	movsd  %xmm4,0x1bf00(%r15)
 2f6afe9:	cmpb   $0x0,0x1c018(%r15)
 2f6aff1:	jne    2f6af60 <<standard_phaser::synth::Synthesizer>::generate_samples+0x630>
 2f6aff7:	movapd %xmm0,%xmm1
 2f6affb:	mulsd  %xmm2,%xmm1
 2f6afff:	xorpd  %xmm3,%xmm3
 2f6b003:	mulsd  %xmm3,%xmm4
 2f6b007:	mulsd  %xmm3,%xmm4
 2f6b00b:	addsd  %xmm4,%xmm1
 2f6b00f:	unpckhpd %xmm0,%xmm0
 2f6b013:	mulsd  %xmm2,%xmm0
 2f6b017:	addsd  %xmm4,%xmm0
 2f6b01b:	jmp    2f6afa0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x670>
 2f6b01d:	movsd  0x1be60(%r15),%xmm0
 2f6b026:	xorpd  %xmm2,%xmm2
 2f6b02a:	movapd %xmm0,%xmm1
 2f6b02e:	mulsd  %xmm2,%xmm1
 2f6b032:	mulsd  %xmm2,%xmm1
 2f6b036:	unpcklpd %xmm1,%xmm1
 2f6b03a:	movupd 0x1bef0(%r15),%xmm2
 2f6b043:	movupd (%r12),%xmm3
 2f6b049:	movsd  0x1bf00(%r15),%xmm4
 2f6b052:	movupd %xmm3,0x0(%rbp)
 2f6b057:	unpcklpd %xmm4,%xmm4
 2f6b05b:	mulpd  %xmm2,%xmm4
 2f6b05f:	addpd  %xmm1,%xmm4
 2f6b063:	movupd %xmm4,(%r12)
 2f6b069:	movapd %xmm0,%xmm2
 2f6b06d:	unpcklpd %xmm0,%xmm2
 2f6b071:	mov    $0x10,%eax
 2f6b076:	mov    0x18(%rsp),%rcx
 2f6b07b:	nopl   0x0(%rax,%rax,1)
 2f6b080:	movupd 0x0(%rbp),%xmm3
 2f6b085:	mulpd  %xmm2,%xmm3
 2f6b089:	movupd (%r12,%rax,1),%xmm4
 2f6b08f:	movupd %xmm4,0x0(%rbp)
 2f6b094:	addpd  %xmm1,%xmm3
 2f6b098:	movupd %xmm3,(%r12,%rax,1)
 2f6b09e:	add    $0x10,%rax
 2f6b0a2:	cmp    %rax,%rcx
 2f6b0a5:	jne    2f6b080 <<standard_phaser::synth::Synthesizer>::generate_samples+0x750>
 2f6b0a7:	movsd  %xmm0,0x1bf00(%r15)
 2f6b0b0:	jmp    2f6ada0 <<standard_phaser::synth::Synthesizer>::generate_samples+0x470>
 2f6b0b5:	lea    0x4d9fc(%rip),%rcx        # 2fb8ab8 <__frame_dummy_init_array_entry+0x488>
 2f6b0bc:	mov    $0x20,%edx
 2f6b0c1:	xor    %edi,%edi
 2f6b0c3:	call   *0x50347(%rip)        # 2fbb410 <_DYNAMIC+0x350>
 2f6b0c9:	lea    0x4da00(%rip),%rcx        # 2fb8ad0 <__frame_dummy_init_array_entry+0x4a0>
 2f6b0d0:	mov    $0x20,%edx
 2f6b0d5:	xor    %edi,%edi
 2f6b0d7:	call   *0x50333(%rip)        # 2fbb410 <_DYNAMIC+0x350>
 2f6b0dd:	mov    %r15,%rdi
 2f6b0e0:	call   2f6b100 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6b0e5:	movzbl 0x1bee8(%r15),%eax
 2f6b0ed:	mov    %al,0x18(%rsp)
 2f6b0f1:	jmp    2f6a996 <<standard_phaser::synth::Synthesizer>::generate_samples+0x66>
