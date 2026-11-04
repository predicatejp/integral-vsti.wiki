0000000002f687d0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>:
 2f687d0:	cmpb   $0x0,0x26(%rdx)
 2f687d4:	je     2f687e4 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>+0x14>
 2f687d6:	push   %rbx
 2f687d7:	mov    %rdi,%rbx
 2f687da:	call   2f676f0 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f687df:	mov    %rbx,%rax
 2f687e2:	pop    %rbx
 2f687e3:	ret
 2f687e4:	mov    0x3e8(%rsi),%rax
 2f687eb:	movb   $0x0,0x4a8(%rsi)
 2f687f2:	xorps  %xmm0,%xmm0
 2f687f5:	movups %xmm0,0x20(%rdi)
 2f687f9:	movups %xmm0,0x10(%rdi)
 2f687fd:	movups %xmm0,(%rdi)
 2f68800:	movq   $0x0,0x30(%rdi)
 2f68808:	mov    %rax,0x38(%rdi)
 2f6880c:	mov    %rdi,%rax
 2f6880f:	ret

0000000002f68810 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>:
 2f68810:	push   %rbx
 2f68811:	sub    $0x40,%rsp
 2f68815:	mov    %rsi,%rax
 2f68818:	mov    0x3e8(%rsi),%rsi
 2f6881f:	xorps  %xmm0,%xmm0
 2f68822:	movaps %xmm0,0x20(%rsp)
 2f68827:	movaps %xmm0,0x10(%rsp)
 2f6882c:	movaps %xmm0,(%rsp)
 2f68830:	movq   $0x0,0x30(%rsp)
 2f68839:	cmpb   $0x0,0x26(%rdx)
 2f6883d:	je     2f68853 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x43>
 2f6883f:	mov    %rdi,%rbx
 2f68842:	mov    %rax,%rsi
 2f68845:	call   2f67a00 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f6884a:	mov    %rbx,%rax
 2f6884d:	add    $0x40,%rsp
 2f68851:	pop    %rbx
 2f68852:	ret
 2f68853:	movb   $0x0,0x4a8(%rax)
 2f6885a:	movsd  0x10(%rdx),%xmm0
 2f6885f:	cvttpd2dq %xmm0,%xmm1
 2f68863:	cvtdq2pd %xmm1,%xmm1
 2f68867:	subsd  %xmm1,%xmm0
 2f6886b:	xorpd  %xmm1,%xmm1
 2f6886f:	ucomisd %xmm1,%xmm0
 2f68873:	jne    2f68a86 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x276>
 2f68879:	jp     2f68a86 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x276>
 2f6887f:	cmp    $0x8,%rsi
 2f68883:	jae    2f68cfb <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4eb>
 2f68889:	test   %rsi,%rsi
 2f6888c:	je     2f68cb3 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4a3>
 2f68892:	movzbl 0x24(%rdx),%ecx
 2f68896:	xor    %edx,%edx
 2f68898:	movsd  -0x2f61e70(%rip),%xmm0        # 6a30 <__abi_tag+0x6734>
 2f688a0:	movapd -0x2f62598(%rip),%xmm1        # 6310 <__abi_tag+0x6014>
 2f688a8:	movsd  -0x2f61e68(%rip),%xmm2        # 6a48 <__abi_tag+0x674c>
 2f688b0:	movsd  -0x2f61d98(%rip),%xmm3        # 6b20 <__abi_tag+0x6824>
 2f688b8:	lea    -0x7cca27(%rip),%r9        # 279be98 <anon.57df560c19fcc94268adeca22d944200.3.llvm.13160182261026097852>
 2f688bf:	xorpd  %xmm5,%xmm5
 2f688c3:	movapd -0x2f625bb(%rip),%xmm6        # 6310 <__abi_tag+0x6014>
 2f688cb:	movapd -0x2f620c3(%rip),%xmm7        # 6810 <__abi_tag+0x6514>
 2f688d3:	mov    %rsi,%r10
 2f688d6:	jmp    2f68916 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x106>
 2f688d8:	nopl   0x0(%rax,%rax,1)
 2f688e0:	movapd %xmm2,%xmm4
 2f688e4:	subsd  %xmm8,%xmm4
 2f688e9:	andpd  %xmm7,%xmm4
 2f688ed:	movsd  0x48(%rax,%rdx,4),%xmm8
 2f688f4:	andpd  %xmm6,%xmm8
 2f688f9:	orpd   %xmm4,%xmm8
 2f688fe:	mulsd  %xmm10,%xmm8
 2f68903:	movsd  %xmm8,(%rsp,%rdx,1)
 2f68909:	add    $0x8,%rdx
 2f6890d:	dec    %r10
 2f68910:	je     2f68cb3 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4a3>
 2f68916:	movsd  0x110(%rax,%rdx,1),%xmm8
 2f68920:	movapd %xmm8,%xmm10
 2f68925:	addsd  %xmm0,%xmm10
 2f6892a:	andpd  %xmm1,%xmm10
 2f6892f:	movapd %xmm2,%xmm9
 2f68934:	subsd  %xmm10,%xmm9
 2f68939:	movapd %xmm9,%xmm10
 2f6893e:	addsd  %xmm3,%xmm10
 2f68943:	cmp    $0x3,%cl
 2f68946:	je     2f6895b <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x14b>
 2f68948:	andpd  %xmm1,%xmm10
 2f6894d:	movsd  -0x2f61ee6(%rip),%xmm9        # 6a70 <__abi_tag+0x6774>
 2f68956:	subsd  %xmm10,%xmm9
 2f6895b:	mov    0x30(%rax,%rdx,4),%rbx
 2f68960:	movsd  0x8(%rbx),%xmm11
 2f68966:	mulsd  %xmm9,%xmm11
 2f6896b:	cvttsd2si %xmm11,%r11d
 2f68970:	movslq %r11d,%r8
 2f68973:	shl    $0x4,%r8
 2f68977:	add    (%rbx),%r8
 2f6897a:	cmp    $0x7adb81,%r8
 2f68981:	jae    2f68ce2 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d2>
 2f68987:	movss  0x8(%r8,%r9,1),%xmm10
 2f6898e:	movss  0xc(%r8,%r9,1),%xmm12
 2f68995:	xorps  %xmm13,%xmm13
 2f68999:	cvtss2sd %xmm10,%xmm13
 2f6899e:	cvtps2pd (%r8,%r9,1),%xmm14
 2f689a3:	movapd %xmm14,%xmm15
 2f689a8:	unpckhpd %xmm14,%xmm15
 2f689ad:	xorps  %xmm10,%xmm10
 2f689b1:	cvtsi2sd %r11d,%xmm10
 2f689b6:	subsd  %xmm10,%xmm11
 2f689bb:	xorps  %xmm10,%xmm10
 2f689bf:	cvtss2sd %xmm12,%xmm10
 2f689c4:	mulsd  %xmm11,%xmm10
 2f689c9:	addsd  %xmm13,%xmm10
 2f689ce:	mulsd  %xmm11,%xmm10
 2f689d3:	addsd  %xmm15,%xmm10
 2f689d8:	mulsd  %xmm11,%xmm10
 2f689dd:	addsd  %xmm14,%xmm10
 2f689e2:	movsd  0x40(%rax,%rdx,4),%xmm11
 2f689e9:	ucomisd %xmm5,%xmm11
 2f689ee:	jne    2f689f6 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x1e6>
 2f689f0:	jnp    2f688e0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f689f6:	mov    0x38(%rax,%rdx,4),%rbx
 2f689fb:	mulsd  0x8(%rbx),%xmm9
 2f68a01:	cvttsd2si %xmm9,%r11d
 2f68a06:	movslq %r11d,%r8
 2f68a09:	shl    $0x4,%r8
 2f68a0d:	add    (%rbx),%r8
 2f68a10:	cmp    $0x7adb81,%r8
 2f68a17:	jae    2f68ce2 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d2>
 2f68a1d:	movss  0x8(%r8,%r9,1),%xmm12
 2f68a24:	movss  0xc(%r8,%r9,1),%xmm13
 2f68a2b:	cvtss2sd %xmm12,%xmm12
 2f68a30:	cvtps2pd (%r8,%r9,1),%xmm14
 2f68a35:	movapd %xmm14,%xmm15
 2f68a3a:	unpckhpd %xmm14,%xmm15
 2f68a3f:	xorps  %xmm4,%xmm4
 2f68a42:	cvtsi2sd %r11d,%xmm4
 2f68a47:	subsd  %xmm4,%xmm9
 2f68a4c:	xorps  %xmm4,%xmm4
 2f68a4f:	cvtss2sd %xmm13,%xmm4
 2f68a54:	mulsd  %xmm9,%xmm4
 2f68a59:	addsd  %xmm12,%xmm4
 2f68a5e:	mulsd  %xmm9,%xmm4
 2f68a63:	addsd  %xmm15,%xmm4
 2f68a68:	mulsd  %xmm9,%xmm4
 2f68a6d:	addsd  %xmm14,%xmm4
 2f68a72:	subsd  %xmm10,%xmm4
 2f68a77:	mulsd  %xmm4,%xmm11
 2f68a7c:	addsd  %xmm11,%xmm10
 2f68a81:	jmp    2f688e0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f68a86:	cmp    $0x8,%rsi
 2f68a8a:	jae    2f68d0f <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4ff>
 2f68a90:	test   %rsi,%rsi
 2f68a93:	je     2f68cb3 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4a3>
 2f68a99:	movzbl 0x24(%rdx),%ecx
 2f68a9d:	xor    %edx,%edx
 2f68a9f:	movsd  -0x2f620bf(%rip),%xmm2        # 69e8 <__abi_tag+0x66ec>
 2f68aa7:	movapd -0x2f6279f(%rip),%xmm4        # 6310 <__abi_tag+0x6014>
 2f68aaf:	movsd  -0x2f6206f(%rip),%xmm5        # 6a48 <__abi_tag+0x674c>
 2f68ab7:	lea    -0x7ccc26(%rip),%r9        # 279be98 <anon.57df560c19fcc94268adeca22d944200.3.llvm.13160182261026097852>
 2f68abe:	movapd -0x2f627b7(%rip),%xmm8        # 6310 <__abi_tag+0x6014>
 2f68ac7:	movapd -0x2f622c0(%rip),%xmm9        # 6810 <__abi_tag+0x6514>
 2f68ad0:	mov    %rsi,%r10
 2f68ad3:	jmp    2f68b14 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x304>
 2f68ad5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f68ae0:	movapd %xmm5,%xmm3
 2f68ae4:	subsd  %xmm10,%xmm3
 2f68ae9:	andpd  %xmm9,%xmm3
 2f68aee:	movsd  0x48(%rax,%rdx,4),%xmm6
 2f68af4:	andpd  %xmm8,%xmm6
 2f68af9:	orpd   %xmm3,%xmm6
 2f68afd:	mulsd  %xmm12,%xmm6
 2f68b02:	movsd  %xmm6,(%rsp,%rdx,1)
 2f68b07:	add    $0x8,%rdx
 2f68b0b:	dec    %r10
 2f68b0e:	je     2f68cb3 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4a3>
 2f68b14:	movsd  0x110(%rax,%rdx,1),%xmm11
 2f68b1e:	addsd  %xmm0,%xmm11
 2f68b23:	movapd %xmm11,%xmm10
 2f68b28:	cmpltsd %xmm1,%xmm10
 2f68b2e:	andpd  %xmm2,%xmm10
 2f68b33:	addsd  %xmm11,%xmm10
 2f68b38:	movapd %xmm2,%xmm12
 2f68b3d:	cmplesd %xmm11,%xmm12
 2f68b43:	andpd  %xmm2,%xmm12
 2f68b48:	subsd  %xmm12,%xmm10
 2f68b4d:	movapd %xmm10,%xmm12
 2f68b52:	addsd  -0x2f6212b(%rip),%xmm12        # 6a30 <__abi_tag+0x6734>
 2f68b5b:	andpd  %xmm4,%xmm12
 2f68b60:	movapd %xmm5,%xmm11
 2f68b65:	subsd  %xmm12,%xmm11
 2f68b6a:	movapd %xmm11,%xmm12
 2f68b6f:	addsd  -0x2f62058(%rip),%xmm12        # 6b20 <__abi_tag+0x6824>
 2f68b78:	cmp    $0x3,%cl
 2f68b7b:	je     2f68b90 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x380>
 2f68b7d:	andpd  %xmm4,%xmm12
 2f68b82:	movsd  -0x2f6211b(%rip),%xmm11        # 6a70 <__abi_tag+0x6774>
 2f68b8b:	subsd  %xmm12,%xmm11
 2f68b90:	mov    0x30(%rax,%rdx,4),%rbx
 2f68b95:	movsd  0x8(%rbx),%xmm13
 2f68b9b:	mulsd  %xmm11,%xmm13
 2f68ba0:	cvttsd2si %xmm13,%r11d
 2f68ba5:	movslq %r11d,%r8
 2f68ba8:	shl    $0x4,%r8
 2f68bac:	add    (%rbx),%r8
 2f68baf:	cmp    $0x7adb81,%r8
 2f68bb6:	jae    2f68ce2 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d2>
 2f68bbc:	movss  0x8(%r8,%r9,1),%xmm12
 2f68bc3:	movss  0xc(%r8,%r9,1),%xmm14
 2f68bca:	xorps  %xmm15,%xmm15
 2f68bce:	cvtss2sd %xmm12,%xmm15
 2f68bd3:	cvtps2pd (%r8,%r9,1),%xmm3
 2f68bd8:	movapd %xmm3,%xmm7
 2f68bdc:	unpckhpd %xmm3,%xmm7
 2f68be0:	xorps  %xmm12,%xmm12
 2f68be4:	cvtsi2sd %r11d,%xmm12
 2f68be9:	subsd  %xmm12,%xmm13
 2f68bee:	xorps  %xmm12,%xmm12
 2f68bf2:	cvtss2sd %xmm14,%xmm12
 2f68bf7:	mulsd  %xmm13,%xmm12
 2f68bfc:	addsd  %xmm15,%xmm12
 2f68c01:	mulsd  %xmm13,%xmm12
 2f68c06:	addsd  %xmm7,%xmm12
 2f68c0b:	mulsd  %xmm13,%xmm12
 2f68c10:	addsd  %xmm3,%xmm12
 2f68c15:	movsd  0x40(%rax,%rdx,4),%xmm13
 2f68c1c:	ucomisd %xmm1,%xmm13
 2f68c21:	jne    2f68c29 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x419>
 2f68c23:	jnp    2f68ae0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2d0>
 2f68c29:	mov    0x38(%rax,%rdx,4),%rbx
 2f68c2e:	mulsd  0x8(%rbx),%xmm11
 2f68c34:	cvttsd2si %xmm11,%r11d
 2f68c39:	movslq %r11d,%r8
 2f68c3c:	shl    $0x4,%r8
 2f68c40:	add    (%rbx),%r8
 2f68c43:	cmp    $0x7adb81,%r8
 2f68c4a:	jae    2f68ce2 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d2>
 2f68c50:	movss  0x8(%r8,%r9,1),%xmm3
 2f68c57:	movss  0xc(%r8,%r9,1),%xmm7
 2f68c5e:	cvtss2sd %xmm3,%xmm3
 2f68c62:	cvtps2pd (%r8,%r9,1),%xmm14
 2f68c67:	movapd %xmm14,%xmm15
 2f68c6c:	unpckhpd %xmm14,%xmm15
 2f68c71:	cvtsi2sd %r11d,%xmm6
 2f68c76:	subsd  %xmm6,%xmm11
 2f68c7b:	xorps  %xmm6,%xmm6
 2f68c7e:	cvtss2sd %xmm7,%xmm6
 2f68c82:	mulsd  %xmm11,%xmm6
 2f68c87:	addsd  %xmm3,%xmm6
 2f68c8b:	mulsd  %xmm11,%xmm6
 2f68c90:	addsd  %xmm15,%xmm6
 2f68c95:	mulsd  %xmm11,%xmm6
 2f68c9a:	addsd  %xmm14,%xmm6
 2f68c9f:	subsd  %xmm12,%xmm6
 2f68ca4:	mulsd  %xmm6,%xmm13
 2f68ca9:	addsd  %xmm13,%xmm12
 2f68cae:	jmp    2f68ae0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2d0>
 2f68cb3:	mov    0x30(%rsp),%rax
 2f68cb8:	mov    %rax,0x30(%rdi)
 2f68cbc:	movaps (%rsp),%xmm0
 2f68cc0:	movaps 0x10(%rsp),%xmm1
 2f68cc5:	movaps 0x20(%rsp),%xmm2
 2f68cca:	movups %xmm2,0x20(%rdi)
 2f68cce:	movups %xmm1,0x10(%rdi)
 2f68cd2:	movups %xmm0,(%rdi)
 2f68cd5:	mov    %rsi,0x38(%rdi)
 2f68cd9:	mov    %rdi,%rax
 2f68cdc:	add    $0x40,%rsp
 2f68ce0:	pop    %rbx
 2f68ce1:	ret
 2f68ce2:	lea    0x10(%r8),%rsi
 2f68ce6:	lea    0x484b3(%rip),%rcx        # 2fb11a0 <anon.4349ac0489dce014b20a6dfc4a980b75.2.llvm.973187900479968444+0x60>
 2f68ced:	mov    $0x7adb90,%edx
 2f68cf2:	mov    %r8,%rdi
 2f68cf5:	call   *0x4ac15(%rip)        # 2fb3910 <_DYNAMIC+0x308>
 2f68cfb:	lea    0x4846e(%rip),%rcx        # 2fb1170 <anon.4349ac0489dce014b20a6dfc4a980b75.2.llvm.973187900479968444+0x30>
 2f68d02:	mov    $0x7,%edx
 2f68d07:	xor    %edi,%edi
 2f68d09:	call   *0x4ac01(%rip)        # 2fb3910 <_DYNAMIC+0x308>
 2f68d0f:	lea    0x48442(%rip),%rcx        # 2fb1158 <anon.4349ac0489dce014b20a6dfc4a980b75.2.llvm.973187900479968444+0x18>
 2f68d16:	mov    $0x7,%edx
 2f68d1b:	xor    %edi,%edi
 2f68d1d:	call   *0x4abed(%rip)        # 2fb3910 <_DYNAMIC+0x308>
 2f68d23:	int3
 2f68d24:	int3
 2f68d25:	int3
 2f68d26:	int3
 2f68d27:	int3
 2f68d28:	int3
 2f68d29:	int3
 2f68d2a:	int3
 2f68d2b:	int3
 2f68d2c:	int3
 2f68d2d:	int3
 2f68d2e:	int3
 2f68d2f:	int3
