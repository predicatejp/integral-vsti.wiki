
0000000002f708c0 <<standard_flanger::flanger::Flanger>::process_sample>:
 2f708c0:	push   %r14
 2f708c2:	push   %rbx
 2f708c3:	push   %rax
 2f708c4:	cmpb   $0x0,0x40(%rsi)
 2f708c8:	je     2f70a3b <<standard_flanger::flanger::Flanger>::process_sample+0x17b>
 2f708ce:	mov    0x10(%rsi),%rcx
 2f708d2:	mov    0x48(%rsi),%rax
 2f708d6:	cmp    %rcx,%rax
 2f708d9:	jae    2f70a4e <<standard_flanger::flanger::Flanger>::process_sample+0x18e>
 2f708df:	mov    0x8(%rsi),%r9
 2f708e3:	mov    %rax,%r8
 2f708e6:	shl    $0x4,%r8
 2f708ea:	movups (%rdx),%xmm0
 2f708ed:	movups %xmm0,(%r9,%r8,1)
 2f708f2:	mov    0x50(%rsi),%r10
 2f708f6:	inc    %r10
 2f708f9:	cmp    %r10,%rcx
 2f708fc:	cmovb  %rcx,%r10
 2f70900:	mov    %r10,0x50(%rsi)
 2f70904:	movsd  0x70(%rsi),%xmm0
 2f70909:	movsd  0x68(%rsi),%xmm1
 2f7090e:	mulsd  %xmm0,%xmm1
 2f70912:	addsd  0x60(%rsi),%xmm1
 2f70917:	cvttsd2si %xmm1,%r11
 2f7091c:	mov    %r11,%rbx
 2f7091f:	sar    $0x3f,%rbx
 2f70923:	movapd %xmm1,%xmm2
 2f70927:	subsd  -0x2f69af7(%rip),%xmm2        # 6e38 <__abi_tag+0x6b3c>
 2f7092f:	cvttsd2si %xmm2,%r14
 2f70934:	and    %rbx,%r14
 2f70937:	or     %r11,%r14
 2f7093a:	xor    %ebx,%ebx
 2f7093c:	xorpd  %xmm2,%xmm2
 2f70940:	ucomisd %xmm2,%xmm1
 2f70944:	cmovae %r14,%rbx
 2f70948:	ucomisd -0x2f69c60(%rip),%xmm1        # 6cf0 <__abi_tag+0x69f4>
 2f70950:	mov    $0xffffffffffffffff,%r11
 2f70957:	cmovbe %rbx,%r11
 2f7095b:	dec    %rcx
 2f7095e:	movq   %r11,%xmm2
 2f70963:	punpckldq -0x2f6a27b(%rip),%xmm2        # 66f0 <__abi_tag+0x63f4>
 2f7096b:	subpd  -0x2f6a3d3(%rip),%xmm2        # 65a0 <__abi_tag+0x62a4>
 2f70973:	movapd %xmm2,%xmm4
 2f70977:	unpckhpd %xmm2,%xmm4
 2f7097b:	addsd  %xmm2,%xmm4
 2f7097f:	xorpd  %xmm3,%xmm3
 2f70983:	xorpd  %xmm2,%xmm2
 2f70987:	cmp    %r10,%r11
 2f7098a:	jae    2f7099f <<standard_flanger::flanger::Flanger>::process_sample+0xdf>
 2f7098c:	mov    %rax,%rbx
 2f7098f:	sub    %r11,%rbx
 2f70992:	and    %rcx,%rbx
 2f70995:	shl    $0x4,%rbx
 2f70999:	movupd (%r9,%rbx,1),%xmm2
 2f7099f:	add    %r9,%r8
 2f709a2:	subsd  %xmm4,%xmm1
 2f709a6:	inc    %r11
 2f709a9:	cmp    %r10,%r11
 2f709ac:	jae    2f709c1 <<standard_flanger::flanger::Flanger>::process_sample+0x101>
 2f709ae:	mov    %rax,%r10
 2f709b1:	sub    %r11,%r10
 2f709b4:	and    %rcx,%r10
 2f709b7:	shl    $0x4,%r10
 2f709bb:	movupd (%r9,%r10,1),%xmm3
 2f709c1:	subpd  %xmm2,%xmm3
 2f709c5:	movupd 0x30(%rsi),%xmm4
 2f709ca:	movupd 0x38(%rsi),%xmm5
 2f709cf:	movupd (%rdx),%xmm6
 2f709d3:	unpcklpd %xmm1,%xmm1
 2f709d7:	mulpd  %xmm3,%xmm1
 2f709db:	addpd  %xmm2,%xmm1
 2f709df:	unpcklpd %xmm4,%xmm4
 2f709e3:	mulpd  %xmm1,%xmm4
 2f709e7:	addpd  %xmm6,%xmm4
 2f709eb:	movupd %xmm4,(%r8)
 2f709f0:	subpd  %xmm6,%xmm1
 2f709f4:	unpcklpd %xmm5,%xmm5
 2f709f8:	mulpd  %xmm1,%xmm5
 2f709fc:	addpd  %xmm6,%xmm5
 2f70a00:	movupd %xmm5,(%rdi)
 2f70a04:	movsd  0x78(%rsi),%xmm1
 2f70a09:	movsd  0x80(%rsi),%xmm2
 2f70a11:	movapd %xmm2,%xmm3
 2f70a15:	mulsd  %xmm1,%xmm3
 2f70a19:	addsd  %xmm3,%xmm0
 2f70a1d:	movsd  %xmm0,0x70(%rsi)
 2f70a22:	mulsd  %xmm2,%xmm0
 2f70a26:	subsd  %xmm0,%xmm1
 2f70a2a:	movsd  %xmm1,0x78(%rsi)
 2f70a2f:	inc    %rax
 2f70a32:	and    %rcx,%rax
 2f70a35:	mov    %rax,0x48(%rsi)
 2f70a39:	jmp    2f70a43 <<standard_flanger::flanger::Flanger>::process_sample+0x183>
 2f70a3b:	movupd (%rdx),%xmm0
 2f70a3f:	movupd %xmm0,(%rdi)
 2f70a43:	mov    %rdi,%rax
 2f70a46:	add    $0x8,%rsp
 2f70a4a:	pop    %rbx
 2f70a4b:	pop    %r14
 2f70a4d:	ret
 2f70a4e:	lea    0x480bb(%rip),%rdx        # 2fb8b10 <anon.e7e8e0681e84e33e995c8622c207ac29.2.llvm.14217057717401298892+0x48>
 2f70a55:	mov    %rax,%rdi
 2f70a58:	mov    %rcx,%rsi
 2f70a5b:	call   *0x4a83f(%rip)        # 2fbb2a0 <_DYNAMIC+0x328>
 2f70a61:	int3
 2f70a62:	int3
 2f70a63:	int3
 2f70a64:	int3
 2f70a65:	int3
 2f70a66:	int3
 2f70a67:	int3
 2f70a68:	int3
 2f70a69:	int3
 2f70a6a:	int3
 2f70a6b:	int3
 2f70a6c:	int3
 2f70a6d:	int3
 2f70a6e:	int3
 2f70a6f:	int3
