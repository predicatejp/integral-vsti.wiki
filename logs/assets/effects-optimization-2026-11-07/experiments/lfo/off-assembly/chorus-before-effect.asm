
0000000002f74c30 <<standard_chorus::chorus::Chorus>::process_sample>:
 2f74c30:	push   %rbx
 2f74c31:	cmpb   $0x0,0x38(%rsi)
 2f74c35:	je     2f74e9a <<standard_chorus::chorus::Chorus>::process_sample+0x26a>
 2f74c3b:	mov    0x10(%rsi),%rcx
 2f74c3f:	mov    0x40(%rsi),%rax
 2f74c43:	cmp    %rcx,%rax
 2f74c46:	jae    2f74ea5 <<standard_chorus::chorus::Chorus>::process_sample+0x275>
 2f74c4c:	mov    0x8(%rsi),%r8
 2f74c50:	mov    %rax,%r9
 2f74c53:	shl    $0x4,%r9
 2f74c57:	movups (%rdx),%xmm0
 2f74c5a:	movups %xmm0,(%r8,%r9,1)
 2f74c5f:	mov    0x48(%rsi),%r9
 2f74c63:	inc    %r9
 2f74c66:	cmp    %r9,%rcx
 2f74c69:	cmovb  %rcx,%r9
 2f74c6d:	mov    %r9,0x48(%rsi)
 2f74c71:	movsd  0x60(%rsi),%xmm4
 2f74c76:	movsd  0x58(%rsi),%xmm0
 2f74c7b:	movsd  0x68(%rsi),%xmm2
 2f74c80:	movapd %xmm4,%xmm3
 2f74c84:	mulsd  %xmm2,%xmm3
 2f74c88:	addsd  %xmm0,%xmm3
 2f74c8c:	xorpd  %xmm5,%xmm5
 2f74c90:	maxsd  %xmm5,%xmm3
 2f74c94:	cvttsd2si %xmm3,%r10
 2f74c99:	mov    %r10,%r11
 2f74c9c:	movapd %xmm3,%xmm1
 2f74ca0:	subsd  -0x2f6de98(%rip),%xmm1        # 6e10 <__abi_tag+0x6b14>
 2f74ca8:	cvttsd2si %xmm1,%rbx
 2f74cad:	sar    $0x3f,%r11
 2f74cb1:	and    %r11,%rbx
 2f74cb4:	or     %r10,%rbx
 2f74cb7:	xor    %r11d,%r11d
 2f74cba:	ucomisd %xmm5,%xmm3
 2f74cbe:	cmovae %rbx,%r11
 2f74cc2:	ucomisd -0x2f6dfea(%rip),%xmm3        # 6ce0 <__abi_tag+0x69e4>
 2f74cca:	mov    $0xffffffffffffffff,%r10
 2f74cd1:	cmovbe %r11,%r10
 2f74cd5:	movq   %r10,%xmm1
 2f74cda:	punpckldq -0x2f6e602(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f74ce2:	dec    %rcx
 2f74ce5:	subpd  -0x2f6e73d(%rip),%xmm1        # 65b0 <__abi_tag+0x62b4>
 2f74ced:	movapd %xmm1,%xmm7
 2f74cf1:	unpckhpd %xmm1,%xmm7
 2f74cf5:	addsd  %xmm1,%xmm7
 2f74cf9:	xorpd  %xmm6,%xmm6
 2f74cfd:	cmp    %r9,%r10
 2f74d00:	jae    2f74d15 <<standard_chorus::chorus::Chorus>::process_sample+0xe5>
 2f74d02:	mov    %rax,%r11
 2f74d05:	sub    %r10,%r11
 2f74d08:	and    %rcx,%r11
 2f74d0b:	shl    $0x4,%r11
 2f74d0f:	movsd  (%r8,%r11,1),%xmm6
 2f74d15:	movsd  0x30(%rsi),%xmm1
 2f74d1a:	subsd  %xmm7,%xmm3
 2f74d1e:	inc    %r10
 2f74d21:	cmp    %r9,%r10
 2f74d24:	jae    2f74d39 <<standard_chorus::chorus::Chorus>::process_sample+0x109>
 2f74d26:	mov    %rax,%r11
 2f74d29:	sub    %r10,%r11
 2f74d2c:	and    %rcx,%r11
 2f74d2f:	shl    $0x4,%r11
 2f74d33:	movsd  (%r8,%r11,1),%xmm5
 2f74d39:	subsd  %xmm6,%xmm5
 2f74d3d:	mulsd  %xmm5,%xmm3
 2f74d41:	addsd  %xmm6,%xmm3
 2f74d45:	movsd  (%rdx),%xmm5
 2f74d49:	subsd  %xmm5,%xmm3
 2f74d4d:	mulsd  %xmm1,%xmm3
 2f74d51:	addsd  %xmm5,%xmm3
 2f74d55:	movsd  %xmm3,(%rdi)
 2f74d59:	movsd  0x88(%rsi),%xmm6
 2f74d61:	movsd  0x70(%rsi),%xmm3
 2f74d66:	movsd  0x78(%rsi),%xmm5
 2f74d6b:	movapd %xmm6,%xmm7
 2f74d6f:	mulsd  %xmm5,%xmm7
 2f74d73:	addsd  %xmm7,%xmm2
 2f74d77:	movsd  %xmm2,0x68(%rsi)
 2f74d7c:	mulsd  %xmm3,%xmm4
 2f74d80:	addsd  %xmm4,%xmm0
 2f74d84:	xorpd  %xmm4,%xmm4
 2f74d88:	maxsd  %xmm4,%xmm0
 2f74d8c:	cvttsd2si %xmm0,%r10
 2f74d91:	mov    %r10,%r11
 2f74d94:	movapd %xmm0,%xmm7
 2f74d98:	subsd  -0x2f6df90(%rip),%xmm7        # 6e10 <__abi_tag+0x6b14>
 2f74da0:	cvttsd2si %xmm7,%rbx
 2f74da5:	sar    $0x3f,%r11
 2f74da9:	and    %r11,%rbx
 2f74dac:	or     %r10,%rbx
 2f74daf:	xor    %r11d,%r11d
 2f74db2:	ucomisd %xmm4,%xmm0
 2f74db6:	cmovae %rbx,%r11
 2f74dba:	mulsd  %xmm6,%xmm2
 2f74dbe:	ucomisd -0x2f6e0e6(%rip),%xmm0        # 6ce0 <__abi_tag+0x69e4>
 2f74dc6:	mov    $0xffffffffffffffff,%r10
 2f74dcd:	cmovbe %r11,%r10
 2f74dd1:	subsd  %xmm2,%xmm5
 2f74dd5:	movq   %r10,%xmm2
 2f74dda:	punpckldq -0x2f6e702(%rip),%xmm2        # 66e0 <__abi_tag+0x63e4>
 2f74de2:	movsd  %xmm5,0x78(%rsi)
 2f74de7:	subpd  -0x2f6e83f(%rip),%xmm2        # 65b0 <__abi_tag+0x62b4>
 2f74def:	movapd %xmm2,%xmm5
 2f74df3:	unpckhpd %xmm2,%xmm5
 2f74df7:	addsd  %xmm2,%xmm5
 2f74dfb:	xorpd  %xmm2,%xmm2
 2f74dff:	cmp    %r9,%r10
 2f74e02:	jae    2f74e18 <<standard_chorus::chorus::Chorus>::process_sample+0x1e8>
 2f74e04:	mov    %rax,%r11
 2f74e07:	sub    %r10,%r11
 2f74e0a:	and    %rcx,%r11
 2f74e0d:	shl    $0x4,%r11
 2f74e11:	movsd  0x8(%r8,%r11,1),%xmm2
 2f74e18:	subsd  %xmm5,%xmm0
 2f74e1c:	inc    %r10
 2f74e1f:	cmp    %r9,%r10
 2f74e22:	jae    2f74e38 <<standard_chorus::chorus::Chorus>::process_sample+0x208>
 2f74e24:	mov    %rax,%r9
 2f74e27:	sub    %r10,%r9
 2f74e2a:	and    %rcx,%r9
 2f74e2d:	shl    $0x4,%r9
 2f74e31:	movsd  0x8(%r8,%r9,1),%xmm4
 2f74e38:	subsd  %xmm2,%xmm4
 2f74e3c:	mulsd  %xmm4,%xmm0
 2f74e40:	addsd  %xmm2,%xmm0
 2f74e44:	movsd  0x8(%rdx),%xmm2
 2f74e49:	subsd  %xmm2,%xmm0
 2f74e4d:	mulsd  %xmm0,%xmm1
 2f74e51:	addsd  %xmm2,%xmm1
 2f74e55:	movsd  %xmm1,0x8(%rdi)
 2f74e5a:	movsd  0x80(%rsi),%xmm0
 2f74e62:	movsd  0x90(%rsi),%xmm1
 2f74e6a:	movapd %xmm1,%xmm2
 2f74e6e:	mulsd  %xmm0,%xmm2
 2f74e72:	addsd  %xmm2,%xmm3
 2f74e76:	movsd  %xmm3,0x70(%rsi)
 2f74e7b:	mulsd  %xmm1,%xmm3
 2f74e7f:	subsd  %xmm3,%xmm0
 2f74e83:	movsd  %xmm0,0x80(%rsi)
 2f74e8b:	inc    %rax
 2f74e8e:	and    %rcx,%rax
 2f74e91:	mov    %rax,0x40(%rsi)
 2f74e95:	mov    %rdi,%rax
 2f74e98:	pop    %rbx
 2f74e99:	ret
 2f74e9a:	movups (%rdx),%xmm0
 2f74e9d:	movups %xmm0,(%rdi)
 2f74ea0:	mov    %rdi,%rax
 2f74ea3:	pop    %rbx
 2f74ea4:	ret
 2f74ea5:	lea    0x43d74(%rip),%rdx        # 2fb8c20 <anon.fabc6d93f1e6095cccd7c2b1f99b6e53.6.llvm.17078301206150204941+0x68>
 2f74eac:	mov    %rax,%rdi
 2f74eaf:	mov    %rcx,%rsi
 2f74eb2:	call   *0x46448(%rip)        # 2fbb300 <_DYNAMIC+0x328>
 2f74eb8:	int3
 2f74eb9:	int3
 2f74eba:	int3
 2f74ebb:	int3
 2f74ebc:	int3
 2f74ebd:	int3
 2f74ebe:	int3
 2f74ebf:	int3
