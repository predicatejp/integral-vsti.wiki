
0000000002f70a90 <<standard_phaser::phaser::Phaser>::process_sample>:
 2f70a90:	mov    %rdi,%rax
 2f70a93:	cmpb   $0x0,0xf8(%rsi)
 2f70a9a:	je     2f70ab9 <<standard_phaser::phaser::Phaser>::process_sample+0x29>
 2f70a9c:	push   %r15
 2f70a9e:	push   %r14
 2f70aa0:	push   %rbx
 2f70aa1:	sub    $0x10,%rsp
 2f70aa5:	cmpl   $0x0,0x100(%rsi)
 2f70aac:	je     2f70ac0 <<standard_phaser::phaser::Phaser>::process_sample+0x30>
 2f70aae:	movupd 0x70(%rsi),%xmm8
 2f70ab4:	jmp    2f70b68 <<standard_phaser::phaser::Phaser>::process_sample+0xd8>
 2f70ab9:	movups (%rdx),%xmm0
 2f70abc:	movups %xmm0,(%rax)
 2f70abf:	ret
 2f70ac0:	movsd  0xd8(%rsi),%xmm0
 2f70ac8:	mulsd  0xa0(%rsi),%xmm0
 2f70ad0:	divsd  -0x2f69bb0(%rip),%xmm0        # 6f28 <__abi_tag+0x6c2c>
 2f70ad8:	mov    %rax,%rbx
 2f70adb:	mov    %rsi,%r14
 2f70ade:	mov    %rdx,%r15
 2f70ae1:	call   *0x4a909(%rip)        # 2fbb3f0 <exp2@GLIBC_2.29>
 2f70ae7:	mulsd  0xd0(%r14),%xmm0
 2f70af0:	mulsd  -0x2f69a90(%rip),%xmm0        # 7068 <__abi_tag+0x6d6c>
 2f70af8:	divsd  0xc0(%r14),%xmm0
 2f70b01:	call   *0x4a8f1(%rip)        # 2fbb3f8 <tan@GLIBC_2.2.5>
 2f70b07:	mov    %r15,%rdx
 2f70b0a:	mov    %r14,%rsi
 2f70b0d:	mov    %rbx,%rax
 2f70b10:	movsd  -0x2f69cb0(%rip),%xmm1        # 6e68 <__abi_tag+0x6b6c>
 2f70b18:	addsd  %xmm0,%xmm1
 2f70b1c:	sqrtsd %xmm0,%xmm2
 2f70b20:	addsd  %xmm2,%xmm2
 2f70b24:	addsd  -0x2f69db4(%rip),%xmm0        # 6d78 <__abi_tag+0x6a7c>
 2f70b2c:	unpcklpd %xmm2,%xmm0
 2f70b30:	unpcklpd %xmm1,%xmm1
 2f70b34:	divpd  %xmm1,%xmm0
 2f70b38:	movupd %xmm0,0x80(%r14)
 2f70b41:	movupd 0x70(%r14),%xmm8
 2f70b47:	subpd  %xmm8,%xmm0
 2f70b4c:	mulpd  -0x2f6a1a4(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f70b54:	movupd %xmm0,0x90(%r14)
 2f70b5d:	movl   $0x40,0x100(%r14)
 2f70b68:	movupd 0xe8(%rsi),%xmm9
 2f70b71:	movapd %xmm8,%xmm13
 2f70b76:	unpckhpd %xmm8,%xmm13
 2f70b7b:	movupd (%rsi),%xmm10
 2f70b80:	movupd 0x10(%rsi),%xmm7
 2f70b85:	movupd 0x20(%rsi),%xmm3
 2f70b8a:	movupd 0x30(%rsi),%xmm2
 2f70b8f:	movapd %xmm8,%xmm6
 2f70b94:	mulsd  %xmm10,%xmm6
 2f70b99:	movapd %xmm13,%xmm1
 2f70b9e:	mulpd  %xmm10,%xmm1
 2f70ba3:	unpckhpd %xmm10,%xmm10
 2f70ba8:	mulsd  %xmm8,%xmm10
 2f70bad:	movupd 0x40(%rsi),%xmm4
 2f70bb2:	movapd %xmm8,%xmm14
 2f70bb7:	mulsd  %xmm7,%xmm14
 2f70bbc:	movapd %xmm13,%xmm12
 2f70bc1:	mulpd  %xmm7,%xmm12
 2f70bc6:	unpckhpd %xmm7,%xmm7
 2f70bca:	mulsd  %xmm8,%xmm7
 2f70bcf:	movapd %xmm8,%xmm11
 2f70bd4:	mulsd  %xmm3,%xmm11
 2f70bd9:	movupd 0x50(%rsi),%xmm5
 2f70bde:	movupd (%rdx),%xmm0
 2f70be2:	movapd %xmm0,(%rsp)
 2f70be7:	movupd 0x60(%rsi),%xmm15
 2f70bed:	unpcklpd %xmm9,%xmm9
 2f70bf2:	mulpd  %xmm15,%xmm9
 2f70bf7:	addpd  %xmm0,%xmm9
 2f70bfc:	movapd %xmm13,%xmm15
 2f70c01:	mulsd  %xmm9,%xmm15
 2f70c06:	subsd  %xmm6,%xmm15
 2f70c0b:	movupd 0xf0(%rsi),%xmm6
 2f70c13:	movsd  %xmm15,(%rsi)
 2f70c18:	movapd %xmm13,%xmm15
 2f70c1d:	mulpd  %xmm3,%xmm15
 2f70c22:	unpckhpd %xmm3,%xmm3
 2f70c26:	mulsd  %xmm8,%xmm3
 2f70c2b:	movapd %xmm8,%xmm0
 2f70c30:	unpcklpd %xmm8,%xmm0
 2f70c35:	movapd %xmm0,%xmm8
 2f70c3a:	mulpd  %xmm9,%xmm8
 2f70c3f:	addpd  %xmm1,%xmm8
 2f70c44:	unpckhpd %xmm9,%xmm9
 2f70c49:	mulsd  %xmm13,%xmm9
 2f70c4e:	subsd  %xmm10,%xmm9
 2f70c53:	movsd  %xmm9,0x8(%rsi)
 2f70c59:	movapd %xmm13,%xmm1
 2f70c5e:	mulsd  %xmm8,%xmm1
 2f70c63:	subsd  %xmm14,%xmm1
 2f70c68:	movsd  %xmm1,0x10(%rsi)
 2f70c6d:	movapd %xmm0,%xmm1
 2f70c71:	mulpd  %xmm8,%xmm1
 2f70c76:	addpd  %xmm12,%xmm1
 2f70c7b:	unpckhpd %xmm8,%xmm8
 2f70c80:	mulsd  %xmm13,%xmm8
 2f70c85:	subsd  %xmm7,%xmm8
 2f70c8a:	movsd  %xmm8,0x18(%rsi)
 2f70c90:	movapd %xmm13,%xmm7
 2f70c95:	mulsd  %xmm1,%xmm7
 2f70c99:	subsd  %xmm11,%xmm7
 2f70c9e:	movsd  %xmm7,0x20(%rsi)
 2f70ca3:	movapd %xmm0,%xmm7
 2f70ca7:	mulpd  %xmm1,%xmm7
 2f70cab:	addpd  %xmm15,%xmm7
 2f70cb0:	movapd %xmm0,%xmm8
 2f70cb5:	mulpd  %xmm2,%xmm8
 2f70cba:	unpckhpd %xmm1,%xmm1
 2f70cbe:	mulsd  %xmm13,%xmm1
 2f70cc3:	subsd  %xmm3,%xmm1
 2f70cc7:	movapd %xmm0,%xmm3
 2f70ccb:	mulpd  %xmm4,%xmm3
 2f70ccf:	mulpd  %xmm13,%xmm2
 2f70cd4:	mulpd  %xmm13,%xmm4
 2f70cd9:	movsd  %xmm1,0x28(%rsi)
 2f70cde:	movapd %xmm0,%xmm1
 2f70ce2:	mulpd  %xmm7,%xmm1
 2f70ce6:	addpd  %xmm2,%xmm1
 2f70cea:	movapd %xmm0,%xmm2
 2f70cee:	mulpd  %xmm1,%xmm2
 2f70cf2:	addpd  %xmm4,%xmm2
 2f70cf6:	mulpd  %xmm13,%xmm7
 2f70cfb:	subpd  %xmm8,%xmm7
 2f70d00:	mulpd  %xmm13,%xmm1
 2f70d05:	subpd  %xmm3,%xmm1
 2f70d09:	movupd %xmm7,0x30(%rsi)
 2f70d0e:	movupd %xmm1,0x40(%rsi)
 2f70d13:	movapd %xmm13,%xmm1
 2f70d18:	mulpd  %xmm5,%xmm1
 2f70d1c:	mulpd  %xmm0,%xmm5
 2f70d20:	mulpd  %xmm2,%xmm0
 2f70d24:	addpd  %xmm1,%xmm0
 2f70d28:	mulpd  %xmm13,%xmm2
 2f70d2d:	subpd  %xmm5,%xmm2
 2f70d31:	movupd %xmm2,0x50(%rsi)
 2f70d36:	movupd %xmm0,0x60(%rsi)
 2f70d3b:	movapd (%rsp),%xmm1
 2f70d40:	subpd  %xmm1,%xmm0
 2f70d44:	unpcklpd %xmm6,%xmm6
 2f70d48:	mulpd  %xmm0,%xmm6
 2f70d4c:	addpd  %xmm1,%xmm6
 2f70d50:	movsd  0xc8(%rsi),%xmm0
 2f70d58:	movsd  0xa8(%rsi),%xmm1
 2f70d60:	movapd %xmm0,%xmm2
 2f70d64:	mulsd  %xmm1,%xmm2
 2f70d68:	addsd  0xa0(%rsi),%xmm2
 2f70d70:	movupd %xmm6,(%rax)
 2f70d74:	movsd  %xmm2,0xa0(%rsi)
 2f70d7c:	mulsd  %xmm0,%xmm2
 2f70d80:	subsd  %xmm2,%xmm1
 2f70d84:	movsd  %xmm1,0xa8(%rsi)
 2f70d8c:	addl   $0xffffffff,0x100(%rsi)
 2f70d93:	lea    0x10(%rsp),%rsp
 2f70d98:	pop    %rbx
 2f70d99:	pop    %r14
 2f70d9b:	pop    %r15
 2f70d9d:	je     2f70db6 <<standard_phaser::phaser::Phaser>::process_sample+0x326>
 2f70d9f:	movupd 0x70(%rsi),%xmm1
 2f70da4:	movupd 0x90(%rsi),%xmm0
 2f70dac:	addpd  %xmm1,%xmm0
 2f70db0:	movupd %xmm0,0x70(%rsi)
 2f70db5:	ret
 2f70db6:	movups 0x80(%rsi),%xmm0
 2f70dbd:	movups %xmm0,0x70(%rsi)
 2f70dc1:	ret
 2f70dc2:	int3
 2f70dc3:	int3
 2f70dc4:	int3
 2f70dc5:	int3
 2f70dc6:	int3
 2f70dc7:	int3
 2f70dc8:	int3
 2f70dc9:	int3
 2f70dca:	int3
 2f70dcb:	int3
 2f70dcc:	int3
 2f70dcd:	int3
 2f70dce:	int3
 2f70dcf:	int3
