
0000000002f70960 <<standard_flanger::flanger::Flanger>::process_sample>:
 2f70960:	push   %r14
 2f70962:	push   %rbx
 2f70963:	push   %rax
 2f70964:	cmpb   $0x0,0x40(%rsi)
 2f70968:	je     2f70ae1 <<standard_flanger::flanger::Flanger>::process_sample+0x181>
 2f7096e:	mov    0x10(%rsi),%rcx
 2f70972:	mov    0x48(%rsi),%rax
 2f70976:	cmp    %rcx,%rax
 2f70979:	jae    2f70af4 <<standard_flanger::flanger::Flanger>::process_sample+0x194>
 2f7097f:	mov    0x8(%rsi),%r9
 2f70983:	mov    %rax,%r8
 2f70986:	shl    $0x4,%r8
 2f7098a:	movups (%rdx),%xmm0
 2f7098d:	movups %xmm0,(%r9,%r8,1)
 2f70992:	mov    0x50(%rsi),%r10
 2f70996:	inc    %r10
 2f70999:	cmp    %r10,%rcx
 2f7099c:	cmovb  %rcx,%r10
 2f709a0:	mov    %r10,0x50(%rsi)
 2f709a4:	movsd  0x78(%rsi),%xmm0
 2f709a9:	movsd  0x70(%rsi),%xmm1
 2f709ae:	mulsd  %xmm0,%xmm1
 2f709b2:	addsd  0x68(%rsi),%xmm1
 2f709b7:	cvttsd2si %xmm1,%r11
 2f709bc:	mov    %r11,%rbx
 2f709bf:	sar    $0x3f,%rbx
 2f709c3:	movapd %xmm1,%xmm2
 2f709c7:	subsd  -0x2f69b87(%rip),%xmm2        # 6e48 <__abi_tag+0x6b4c>
 2f709cf:	cvttsd2si %xmm2,%r14
 2f709d4:	and    %rbx,%r14
 2f709d7:	or     %r11,%r14
 2f709da:	xor    %ebx,%ebx
 2f709dc:	xorpd  %xmm2,%xmm2
 2f709e0:	ucomisd %xmm2,%xmm1
 2f709e4:	cmovae %r14,%rbx
 2f709e8:	ucomisd -0x2f69cf0(%rip),%xmm1        # 6d00 <__abi_tag+0x6a04>
 2f709f0:	mov    $0xffffffffffffffff,%r11
 2f709f7:	cmovbe %rbx,%r11
 2f709fb:	dec    %rcx
 2f709fe:	movq   %r11,%xmm2
 2f70a03:	punpckldq -0x2f6a31b(%rip),%xmm2        # 66f0 <__abi_tag+0x63f4>
 2f70a0b:	subpd  -0x2f6a473(%rip),%xmm2        # 65a0 <__abi_tag+0x62a4>
 2f70a13:	movapd %xmm2,%xmm4
 2f70a17:	unpckhpd %xmm2,%xmm4
 2f70a1b:	addsd  %xmm2,%xmm4
 2f70a1f:	xorpd  %xmm3,%xmm3
 2f70a23:	xorpd  %xmm2,%xmm2
 2f70a27:	cmp    %r10,%r11
 2f70a2a:	jae    2f70a3f <<standard_flanger::flanger::Flanger>::process_sample+0xdf>
 2f70a2c:	mov    %rax,%rbx
 2f70a2f:	sub    %r11,%rbx
 2f70a32:	and    %rcx,%rbx
 2f70a35:	shl    $0x4,%rbx
 2f70a39:	movupd (%r9,%rbx,1),%xmm2
 2f70a3f:	add    %r9,%r8
 2f70a42:	subsd  %xmm4,%xmm1
 2f70a46:	inc    %r11
 2f70a49:	cmp    %r10,%r11
 2f70a4c:	jae    2f70a61 <<standard_flanger::flanger::Flanger>::process_sample+0x101>
 2f70a4e:	mov    %rax,%r10
 2f70a51:	sub    %r11,%r10
 2f70a54:	and    %rcx,%r10
 2f70a57:	shl    $0x4,%r10
 2f70a5b:	movupd (%r9,%r10,1),%xmm3
 2f70a61:	subpd  %xmm2,%xmm3
 2f70a65:	movupd 0x30(%rsi),%xmm4
 2f70a6a:	movupd 0x38(%rsi),%xmm5
 2f70a6f:	movupd (%rdx),%xmm6
 2f70a73:	unpcklpd %xmm1,%xmm1
 2f70a77:	mulpd  %xmm3,%xmm1
 2f70a7b:	addpd  %xmm2,%xmm1
 2f70a7f:	unpcklpd %xmm4,%xmm4
 2f70a83:	mulpd  %xmm1,%xmm4
 2f70a87:	addpd  %xmm6,%xmm4
 2f70a8b:	movupd %xmm4,(%r8)
 2f70a90:	subpd  %xmm6,%xmm1
 2f70a94:	unpcklpd %xmm5,%xmm5
 2f70a98:	mulpd  %xmm1,%xmm5
 2f70a9c:	addpd  %xmm6,%xmm5
 2f70aa0:	movupd %xmm5,(%rdi)
 2f70aa4:	movsd  0x80(%rsi),%xmm1
 2f70aac:	movsd  0x88(%rsi),%xmm2
 2f70ab4:	movapd %xmm2,%xmm3
 2f70ab8:	mulsd  %xmm1,%xmm3
 2f70abc:	addsd  %xmm3,%xmm0
 2f70ac0:	movsd  %xmm0,0x78(%rsi)
 2f70ac5:	mulsd  %xmm2,%xmm0
 2f70ac9:	subsd  %xmm0,%xmm1
 2f70acd:	movsd  %xmm1,0x80(%rsi)
 2f70ad5:	inc    %rax
 2f70ad8:	and    %rcx,%rax
 2f70adb:	mov    %rax,0x48(%rsi)
 2f70adf:	jmp    2f70ae9 <<standard_flanger::flanger::Flanger>::process_sample+0x189>
 2f70ae1:	movupd (%rdx),%xmm0
 2f70ae5:	movupd %xmm0,(%rdi)
 2f70ae9:	mov    %rdi,%rax
 2f70aec:	add    $0x8,%rsp
 2f70af0:	pop    %rbx
 2f70af1:	pop    %r14
 2f70af3:	ret
 2f70af4:	lea    0x480b5(%rip),%rdx        # 2fb8bb0 <anon.e7e8e0681e84e33e995c8622c207ac29.2.llvm.16350130479732253952+0x48>
 2f70afb:	mov    %rax,%rdi
 2f70afe:	mov    %rcx,%rsi
 2f70b01:	call   *0x4a839(%rip)        # 2fbb340 <_DYNAMIC+0x328>
 2f70b07:	int3
 2f70b08:	int3
 2f70b09:	int3
 2f70b0a:	int3
 2f70b0b:	int3
 2f70b0c:	int3
 2f70b0d:	int3
 2f70b0e:	int3
 2f70b0f:	int3
