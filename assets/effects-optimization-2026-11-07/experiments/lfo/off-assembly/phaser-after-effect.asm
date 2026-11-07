
0000000002f70a50 <<standard_phaser::phaser::Phaser>::process_sample>:
 2f70a50:	mov    %rdi,%rax
 2f70a53:	cmpb   $0x0,0xf8(%rsi)
 2f70a5a:	je     2f70a6f <<standard_phaser::phaser::Phaser>::process_sample+0x1f>
 2f70a5c:	cmpl   $0x0,0x100(%rsi)
 2f70a63:	je     2f70a76 <<standard_phaser::phaser::Phaser>::process_sample+0x26>
 2f70a65:	movupd 0x70(%rsi),%xmm3
 2f70a6a:	jmp    2f70b1f <<standard_phaser::phaser::Phaser>::process_sample+0xcf>
 2f70a6f:	movups (%rdx),%xmm0
 2f70a72:	movups %xmm0,(%rax)
 2f70a75:	ret
 2f70a76:	push   %r15
 2f70a78:	push   %r14
 2f70a7a:	push   %rbx
 2f70a7b:	movsd  0xd8(%rsi),%xmm0
 2f70a83:	mulsd  0xa0(%rsi),%xmm0
 2f70a8b:	divsd  -0x2f69b7b(%rip),%xmm0        # 6f18 <__abi_tag+0x6c1c>
 2f70a93:	mov    %rax,%rbx
 2f70a96:	mov    %rsi,%r14
 2f70a99:	mov    %rdx,%r15
 2f70a9c:	call   *0x4a8ee(%rip)        # 2fbb390 <exp2@GLIBC_2.29>
 2f70aa2:	mulsd  0xd0(%r14),%xmm0
 2f70aab:	mulsd  0xc0(%r14),%xmm0
 2f70ab4:	call   *0x4a8de(%rip)        # 2fbb398 <tan@GLIBC_2.2.5>
 2f70aba:	mov    %r15,%rdx
 2f70abd:	mov    %r14,%rsi
 2f70ac0:	mov    %rbx,%rax
 2f70ac3:	movsd  -0x2f69c73(%rip),%xmm1        # 6e58 <__abi_tag+0x6b5c>
 2f70acb:	addsd  %xmm0,%xmm1
 2f70acf:	sqrtsd %xmm0,%xmm2
 2f70ad3:	addsd  %xmm2,%xmm2
 2f70ad7:	addsd  -0x2f69d77(%rip),%xmm0        # 6d68 <__abi_tag+0x6a6c>
 2f70adf:	unpcklpd %xmm2,%xmm0
 2f70ae3:	unpcklpd %xmm1,%xmm1
 2f70ae7:	divpd  %xmm1,%xmm0
 2f70aeb:	movupd %xmm0,0x80(%r14)
 2f70af4:	movupd 0x70(%r14),%xmm3
 2f70afa:	subpd  %xmm3,%xmm0
 2f70afe:	mulpd  -0x2f6a166(%rip),%xmm0        # 69a0 <__abi_tag+0x66a4>
 2f70b06:	movupd %xmm0,0x90(%r14)
 2f70b0f:	movl   $0x40,0x100(%r14)
 2f70b1a:	pop    %rbx
 2f70b1b:	pop    %r14
 2f70b1d:	pop    %r15
 2f70b1f:	movupd 0xe8(%rsi),%xmm9
 2f70b28:	movapd %xmm3,%xmm0
 2f70b2c:	unpckhpd %xmm3,%xmm0
 2f70b30:	movupd (%rsi),%xmm6
 2f70b34:	movupd 0x10(%rsi),%xmm7
 2f70b39:	movupd 0x20(%rsi),%xmm5
 2f70b3e:	movupd 0x30(%rsi),%xmm2
 2f70b43:	movapd %xmm0,%xmm14
 2f70b48:	mulpd  %xmm6,%xmm14
 2f70b4d:	movapd %xmm3,%xmm8
 2f70b52:	mulsd  %xmm6,%xmm8
 2f70b57:	unpckhpd %xmm6,%xmm6
 2f70b5b:	mulsd  %xmm3,%xmm6
 2f70b5f:	movapd %xmm3,%xmm1
 2f70b63:	unpcklpd %xmm3,%xmm1
 2f70b67:	movupd 0x40(%rsi),%xmm4
 2f70b6c:	movapd %xmm0,%xmm13
 2f70b71:	mulpd  %xmm7,%xmm13
 2f70b76:	movapd %xmm3,%xmm12
 2f70b7b:	mulsd  %xmm7,%xmm12
 2f70b80:	unpckhpd %xmm7,%xmm7
 2f70b84:	mulsd  %xmm3,%xmm7
 2f70b88:	movapd %xmm0,%xmm11
 2f70b8d:	mulpd  %xmm5,%xmm11
 2f70b92:	movapd %xmm3,%xmm10
 2f70b97:	mulsd  %xmm5,%xmm10
 2f70b9c:	unpckhpd %xmm5,%xmm5
 2f70ba0:	mulsd  %xmm3,%xmm5
 2f70ba4:	movupd (%rdx),%xmm3
 2f70ba8:	movupd 0x60(%rsi),%xmm15
 2f70bae:	unpcklpd %xmm9,%xmm9
 2f70bb3:	mulpd  %xmm15,%xmm9
 2f70bb8:	addpd  %xmm3,%xmm9
 2f70bbd:	movapd %xmm1,%xmm15
 2f70bc2:	mulpd  %xmm9,%xmm15
 2f70bc7:	addpd  %xmm14,%xmm15
 2f70bcc:	movapd %xmm0,%xmm14
 2f70bd1:	mulsd  %xmm9,%xmm14
 2f70bd6:	subsd  %xmm8,%xmm14
 2f70bdb:	movupd 0x50(%rsi),%xmm8
 2f70be1:	unpckhpd %xmm9,%xmm9
 2f70be6:	mulsd  %xmm0,%xmm9
 2f70beb:	subsd  %xmm6,%xmm9
 2f70bf0:	movupd 0xf0(%rsi),%xmm6
 2f70bf8:	movsd  %xmm14,(%rsi)
 2f70bfd:	movsd  %xmm9,0x8(%rsi)
 2f70c03:	movapd %xmm1,%xmm9
 2f70c08:	mulpd  %xmm15,%xmm9
 2f70c0d:	addpd  %xmm13,%xmm9
 2f70c12:	movapd %xmm0,%xmm13
 2f70c17:	mulsd  %xmm15,%xmm13
 2f70c1c:	subsd  %xmm12,%xmm13
 2f70c21:	unpckhpd %xmm15,%xmm15
 2f70c26:	mulsd  %xmm0,%xmm15
 2f70c2b:	subsd  %xmm7,%xmm15
 2f70c30:	movsd  %xmm13,0x10(%rsi)
 2f70c36:	movsd  %xmm15,0x18(%rsi)
 2f70c3c:	movapd %xmm1,%xmm7
 2f70c40:	mulpd  %xmm9,%xmm7
 2f70c45:	addpd  %xmm11,%xmm7
 2f70c4a:	movapd %xmm0,%xmm11
 2f70c4f:	mulsd  %xmm9,%xmm11
 2f70c54:	subsd  %xmm10,%xmm11
 2f70c59:	unpckhpd %xmm9,%xmm9
 2f70c5e:	mulsd  %xmm0,%xmm9
 2f70c63:	subsd  %xmm5,%xmm9
 2f70c68:	movapd %xmm1,%xmm5
 2f70c6c:	mulpd  %xmm2,%xmm5
 2f70c70:	movsd  %xmm11,0x20(%rsi)
 2f70c76:	movapd %xmm1,%xmm10
 2f70c7b:	mulpd  %xmm4,%xmm10
 2f70c80:	mulpd  %xmm0,%xmm2
 2f70c84:	mulpd  %xmm0,%xmm4
 2f70c88:	movsd  %xmm9,0x28(%rsi)
 2f70c8e:	movapd %xmm1,%xmm9
 2f70c93:	mulpd  %xmm7,%xmm9
 2f70c98:	addpd  %xmm2,%xmm9
 2f70c9d:	movapd %xmm1,%xmm2
 2f70ca1:	mulpd  %xmm9,%xmm2
 2f70ca6:	addpd  %xmm4,%xmm2
 2f70caa:	mulpd  %xmm0,%xmm7
 2f70cae:	subpd  %xmm5,%xmm7
 2f70cb2:	mulpd  %xmm0,%xmm9
 2f70cb7:	subpd  %xmm10,%xmm9
 2f70cbc:	movupd %xmm7,0x30(%rsi)
 2f70cc1:	movupd %xmm9,0x40(%rsi)
 2f70cc7:	movapd %xmm0,%xmm4
 2f70ccb:	mulpd  %xmm8,%xmm4
 2f70cd0:	mulpd  %xmm1,%xmm8
 2f70cd5:	mulpd  %xmm2,%xmm1
 2f70cd9:	addpd  %xmm4,%xmm1
 2f70cdd:	mulpd  %xmm0,%xmm2
 2f70ce1:	subpd  %xmm8,%xmm2
 2f70ce6:	movupd %xmm2,0x50(%rsi)
 2f70ceb:	movupd %xmm1,0x60(%rsi)
 2f70cf0:	subpd  %xmm3,%xmm1
 2f70cf4:	unpcklpd %xmm6,%xmm6
 2f70cf8:	mulpd  %xmm1,%xmm6
 2f70cfc:	addpd  %xmm3,%xmm6
 2f70d00:	movsd  0xc8(%rsi),%xmm0
 2f70d08:	movsd  0xa8(%rsi),%xmm1
 2f70d10:	movapd %xmm0,%xmm2
 2f70d14:	mulsd  %xmm1,%xmm2
 2f70d18:	addsd  0xa0(%rsi),%xmm2
 2f70d20:	movupd %xmm6,(%rax)
 2f70d24:	movsd  %xmm2,0xa0(%rsi)
 2f70d2c:	mulsd  %xmm0,%xmm2
 2f70d30:	subsd  %xmm2,%xmm1
 2f70d34:	movsd  %xmm1,0xa8(%rsi)
 2f70d3c:	addl   $0xffffffff,0x100(%rsi)
 2f70d43:	je     2f70d5c <<standard_phaser::phaser::Phaser>::process_sample+0x30c>
 2f70d45:	movupd 0x70(%rsi),%xmm1
 2f70d4a:	movupd 0x90(%rsi),%xmm0
 2f70d52:	addpd  %xmm1,%xmm0
 2f70d56:	movupd %xmm0,0x70(%rsi)
 2f70d5b:	ret
 2f70d5c:	movups 0x80(%rsi),%xmm0
 2f70d63:	movups %xmm0,0x70(%rsi)
 2f70d67:	ret
 2f70d68:	int3
 2f70d69:	int3
 2f70d6a:	int3
 2f70d6b:	int3
 2f70d6c:	int3
 2f70d6d:	int3
 2f70d6e:	int3
 2f70d6f:	int3
