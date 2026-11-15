
0000000002f6feb0 <<standard_chorus::chorus::Chorus>::process_sample>:
 2f6feb0:	cmpb   $0x0,0x38(%rsi)
 2f6feb4:	je     2f70089 <<standard_chorus::chorus::Chorus>::process_sample+0x1d9>
 2f6feba:	mov    0x10(%rsi),%rcx
 2f6febe:	mov    0x40(%rsi),%rax
 2f6fec2:	cmp    %rcx,%rax
 2f6fec5:	jae    2f70093 <<standard_chorus::chorus::Chorus>::process_sample+0x1e3>
 2f6fecb:	mov    0x8(%rsi),%r8
 2f6fecf:	mov    %rax,%r9
 2f6fed2:	shl    $0x4,%r9
 2f6fed6:	movups (%rdx),%xmm0
 2f6fed9:	movups %xmm0,(%r8,%r9,1)
 2f6fede:	mov    0x48(%rsi),%r9
 2f6fee2:	inc    %r9
 2f6fee5:	cmp    %r9,%rcx
 2f6fee8:	cmovb  %rcx,%r9
 2f6feec:	mov    %r9,0x48(%rsi)
 2f6fef0:	movsd  0x68(%rsi),%xmm5
 2f6fef5:	movsd  0x60(%rsi),%xmm1
 2f6fefa:	movsd  0x70(%rsi),%xmm0
 2f6feff:	movapd %xmm5,%xmm3
 2f6ff03:	mulsd  %xmm0,%xmm3
 2f6ff07:	addsd  %xmm1,%xmm3
 2f6ff0b:	xorpd  %xmm4,%xmm4
 2f6ff0f:	maxsd  %xmm4,%xmm3
 2f6ff13:	movapd %xmm3,%xmm2
 2f6ff17:	maxsd  -0x2f68f5f(%rip),%xmm2        # 6fc0 <__abi_tag+0x6cc4>
 2f6ff1f:	minsd  -0x2f6905f(%rip),%xmm2        # 6ec8 <__abi_tag+0x6bcc>
 2f6ff27:	cvttsd2si %xmm2,%r10d
 2f6ff2c:	xor    %r11d,%r11d
 2f6ff2f:	ucomisd %xmm3,%xmm3
 2f6ff33:	lea    -0x1(%rcx),%rcx
 2f6ff37:	cmovnp %r10d,%r11d
 2f6ff3b:	movslq %r11d,%r10
 2f6ff3e:	cvtsi2sd %r10d,%xmm7
 2f6ff43:	xorpd  %xmm6,%xmm6
 2f6ff47:	cmp    %r10,%r9
 2f6ff4a:	jbe    2f6ff5f <<standard_chorus::chorus::Chorus>::process_sample+0xaf>
 2f6ff4c:	mov    %rax,%r11
 2f6ff4f:	sub    %r10,%r11
 2f6ff52:	and    %rcx,%r11
 2f6ff55:	shl    $0x4,%r11
 2f6ff59:	movsd  (%r8,%r11,1),%xmm6
 2f6ff5f:	movsd  0x30(%rsi),%xmm2
 2f6ff64:	subsd  %xmm7,%xmm3
 2f6ff68:	inc    %r10
 2f6ff6b:	cmp    %r9,%r10
 2f6ff6e:	jae    2f6ff83 <<standard_chorus::chorus::Chorus>::process_sample+0xd3>
 2f6ff70:	mov    %rax,%r11
 2f6ff73:	sub    %r10,%r11
 2f6ff76:	and    %rcx,%r11
 2f6ff79:	shl    $0x4,%r11
 2f6ff7d:	movsd  (%r8,%r11,1),%xmm4
 2f6ff83:	subsd  %xmm6,%xmm4
 2f6ff87:	mulsd  %xmm4,%xmm3
 2f6ff8b:	movsd  0x78(%rsi),%xmm4
 2f6ff90:	mulsd  %xmm4,%xmm5
 2f6ff94:	addsd  %xmm5,%xmm1
 2f6ff98:	xorpd  %xmm5,%xmm5
 2f6ff9c:	maxsd  %xmm5,%xmm1
 2f6ffa0:	movapd %xmm1,%xmm7
 2f6ffa4:	maxsd  -0x2f68fec(%rip),%xmm7        # 6fc0 <__abi_tag+0x6cc4>
 2f6ffac:	minsd  -0x2f690ec(%rip),%xmm7        # 6ec8 <__abi_tag+0x6bcc>
 2f6ffb4:	cvttsd2si %xmm7,%r10d
 2f6ffb9:	addsd  %xmm6,%xmm3
 2f6ffbd:	movsd  (%rdx),%xmm6
 2f6ffc1:	subsd  %xmm6,%xmm3
 2f6ffc5:	mulsd  %xmm2,%xmm3
 2f6ffc9:	addsd  %xmm6,%xmm3
 2f6ffcd:	xor    %r11d,%r11d
 2f6ffd0:	ucomisd %xmm1,%xmm1
 2f6ffd4:	movsd  %xmm3,(%rdi)
 2f6ffd8:	cmovnp %r10d,%r11d
 2f6ffdc:	movslq %r11d,%r10
 2f6ffdf:	xorps  %xmm6,%xmm6
 2f6ffe2:	cvtsi2sd %r10d,%xmm6
 2f6ffe7:	xorpd  %xmm3,%xmm3
 2f6ffeb:	cmp    %r10,%r9
 2f6ffee:	jbe    2f70004 <<standard_chorus::chorus::Chorus>::process_sample+0x154>
 2f6fff0:	mov    %rax,%r11
 2f6fff3:	sub    %r10,%r11
 2f6fff6:	and    %rcx,%r11
 2f6fff9:	shl    $0x4,%r11
 2f6fffd:	movsd  0x8(%r8,%r11,1),%xmm3
 2f70004:	subsd  %xmm6,%xmm1
 2f70008:	inc    %r10
 2f7000b:	cmp    %r9,%r10
 2f7000e:	jae    2f70024 <<standard_chorus::chorus::Chorus>::process_sample+0x174>
 2f70010:	mov    %rax,%r9
 2f70013:	sub    %r10,%r9
 2f70016:	and    %rcx,%r9
 2f70019:	shl    $0x4,%r9
 2f7001d:	movsd  0x8(%r8,%r9,1),%xmm5
 2f70024:	subsd  %xmm3,%xmm5
 2f70028:	mulsd  %xmm5,%xmm1
 2f7002c:	addsd  %xmm3,%xmm1
 2f70030:	movsd  0x8(%rdx),%xmm3
 2f70035:	subsd  %xmm3,%xmm1
 2f70039:	mulsd  %xmm1,%xmm2
 2f7003d:	addsd  %xmm3,%xmm2
 2f70041:	movsd  %xmm2,0x8(%rdi)
 2f70046:	movupd 0x80(%rsi),%xmm1
 2f7004e:	movupd 0x90(%rsi),%xmm2
 2f70056:	movapd %xmm2,%xmm3
 2f7005a:	mulpd  %xmm1,%xmm3
 2f7005e:	unpcklpd %xmm4,%xmm0
 2f70062:	addpd  %xmm3,%xmm0
 2f70066:	movupd %xmm0,0x70(%rsi)
 2f7006b:	mulpd  %xmm2,%xmm0
 2f7006f:	subpd  %xmm0,%xmm1
 2f70073:	movupd %xmm1,0x80(%rsi)
 2f7007b:	inc    %rax
 2f7007e:	and    %rcx,%rax
 2f70081:	mov    %rax,0x40(%rsi)
 2f70085:	mov    %rdi,%rax
 2f70088:	ret
 2f70089:	movups (%rdx),%xmm0
 2f7008c:	movups %xmm0,(%rdi)
 2f7008f:	mov    %rdi,%rax
 2f70092:	ret
 2f70093:	push   %rax
 2f70094:	lea    0x48a35(%rip),%rdx        # 2fb8ad0 <anon.15bf8b64d0139c3906952a4713fdd0cb.2.llvm.17521378513528829036+0x18>
 2f7009b:	mov    %rax,%rdi
 2f7009e:	mov    %rcx,%rsi
 2f700a1:	call   *0x4b1e9(%rip)        # 2fbb290 <_DYNAMIC+0x328>
 2f700a7:	int3
 2f700a8:	int3
 2f700a9:	int3
 2f700aa:	int3
 2f700ab:	int3
 2f700ac:	int3
 2f700ad:	int3
 2f700ae:	int3
 2f700af:	int3
