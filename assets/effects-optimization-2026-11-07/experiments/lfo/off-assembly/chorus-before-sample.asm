
0000000002f69c90 <<standard_chorus::synth::Synthesizer>::generate_sample>:
 2f69c90:	push   %rbp
 2f69c91:	push   %r15
 2f69c93:	push   %r14
 2f69c95:	push   %r13
 2f69c97:	push   %r12
 2f69c99:	push   %rbx
 2f69c9a:	sub    $0x78,%rsp
 2f69c9e:	mov    %rdi,%r14
 2f69ca1:	mov    (%rsi),%rbx
 2f69ca4:	cmpb   $0x0,0x1bfc9(%rbx)
 2f69cab:	jne    2f6a0ed <<standard_chorus::synth::Synthesizer>::generate_sample+0x45d>
 2f69cb1:	movb   $0x1,0x1bfc8(%rbx)
 2f69cb8:	movzbl 0x1bfcb(%rbx),%eax
 2f69cbf:	test   %eax,%eax
 2f69cc1:	je     2f6a10b <<standard_chorus::synth::Synthesizer>::generate_sample+0x47b>
 2f69cc7:	cmp    $0x22,%eax
 2f69cca:	jne    2f6a0e4 <<standard_chorus::synth::Synthesizer>::generate_sample+0x454>
 2f69cd0:	movzbl 0x1bdc8(%rbx),%edi
 2f69cd7:	mov    %dil,0x1bfca(%rbx)
 2f69cde:	xorpd  %xmm0,%xmm0
 2f69ce2:	movupd %xmm0,0xd48(%rbx)
 2f69cea:	movupd %xmm0,0xd58(%rbx)
 2f69cf2:	movupd %xmm0,0xd68(%rbx)
 2f69cfa:	movupd %xmm0,0xd78(%rbx)
 2f69d02:	movupd %xmm0,0x1b30(%rbx)
 2f69d0a:	movupd %xmm0,0x1b40(%rbx)
 2f69d12:	movupd %xmm0,0x1b50(%rbx)
 2f69d1a:	movupd %xmm0,0x1b60(%rbx)
 2f69d22:	movupd %xmm0,0x2918(%rbx)
 2f69d2a:	movupd %xmm0,0x2928(%rbx)
 2f69d32:	movupd %xmm0,0x2938(%rbx)
 2f69d3a:	movupd %xmm0,0x2948(%rbx)
 2f69d42:	movupd %xmm0,0x3700(%rbx)
 2f69d4a:	movupd %xmm0,0x3710(%rbx)
 2f69d52:	movupd %xmm0,0x3720(%rbx)
 2f69d5a:	movupd %xmm0,0x3730(%rbx)
 2f69d62:	movupd %xmm0,0x4518(%rbx)
 2f69d6a:	movupd %xmm0,0x4508(%rbx)
 2f69d72:	movupd %xmm0,0x44f8(%rbx)
 2f69d7a:	movupd %xmm0,0x44e8(%rbx)
 2f69d82:	movupd %xmm0,0x5300(%rbx)
 2f69d8a:	movupd %xmm0,0x52f0(%rbx)
 2f69d92:	movupd %xmm0,0x52e0(%rbx)
 2f69d9a:	movupd %xmm0,0x52d0(%rbx)
 2f69da2:	movupd %xmm0,0x60e8(%rbx)
 2f69daa:	movupd %xmm0,0x60d8(%rbx)
 2f69db2:	movupd %xmm0,0x60c8(%rbx)
 2f69dba:	movupd %xmm0,0x60b8(%rbx)
 2f69dc2:	movupd %xmm0,0x6ed0(%rbx)
 2f69dca:	movupd %xmm0,0x6ec0(%rbx)
 2f69dd2:	movupd %xmm0,0x6eb0(%rbx)
 2f69dda:	movupd %xmm0,0x6ea0(%rbx)
 2f69de2:	movupd %xmm0,0x7cb8(%rbx)
 2f69dea:	movupd %xmm0,0x7ca8(%rbx)
 2f69df2:	movupd %xmm0,0x7c98(%rbx)
 2f69dfa:	movupd %xmm0,0x7c88(%rbx)
 2f69e02:	movupd %xmm0,0x8aa0(%rbx)
 2f69e0a:	movupd %xmm0,0x8a90(%rbx)
 2f69e12:	movupd %xmm0,0x8a80(%rbx)
 2f69e1a:	movupd %xmm0,0x8a70(%rbx)
 2f69e22:	movupd %xmm0,0x9888(%rbx)
 2f69e2a:	movupd %xmm0,0x9878(%rbx)
 2f69e32:	movupd %xmm0,0x9868(%rbx)
 2f69e3a:	movupd %xmm0,0x9858(%rbx)
 2f69e42:	movupd %xmm0,0xa670(%rbx)
 2f69e4a:	movupd %xmm0,0xa660(%rbx)
 2f69e52:	movupd %xmm0,0xa650(%rbx)
 2f69e5a:	movupd %xmm0,0xa640(%rbx)
 2f69e62:	movupd %xmm0,0xb458(%rbx)
 2f69e6a:	movupd %xmm0,0xb448(%rbx)
 2f69e72:	movupd %xmm0,0xb438(%rbx)
 2f69e7a:	movupd %xmm0,0xb428(%rbx)
 2f69e82:	movupd %xmm0,0xc240(%rbx)
 2f69e8a:	movupd %xmm0,0xc230(%rbx)
 2f69e92:	movupd %xmm0,0xc220(%rbx)
 2f69e9a:	movupd %xmm0,0xc210(%rbx)
 2f69ea2:	movupd %xmm0,0xd028(%rbx)
 2f69eaa:	movupd %xmm0,0xd018(%rbx)
 2f69eb2:	movupd %xmm0,0xd008(%rbx)
 2f69eba:	movupd %xmm0,0xcff8(%rbx)
 2f69ec2:	movupd %xmm0,0xde10(%rbx)
 2f69eca:	movupd %xmm0,0xde00(%rbx)
 2f69ed2:	movupd %xmm0,0xddf0(%rbx)
 2f69eda:	movupd %xmm0,0xdde0(%rbx)
 2f69ee2:	movupd %xmm0,0xebf8(%rbx)
 2f69eea:	movupd %xmm0,0xebe8(%rbx)
 2f69ef2:	movupd %xmm0,0xebd8(%rbx)
 2f69efa:	movupd %xmm0,0xebc8(%rbx)
 2f69f02:	movupd %xmm0,0xf9e0(%rbx)
 2f69f0a:	movupd %xmm0,0xf9d0(%rbx)
 2f69f12:	movupd %xmm0,0xf9c0(%rbx)
 2f69f1a:	movupd %xmm0,0xf9b0(%rbx)
 2f69f22:	movupd %xmm0,0x107c8(%rbx)
 2f69f2a:	movupd %xmm0,0x107b8(%rbx)
 2f69f32:	movupd %xmm0,0x107a8(%rbx)
 2f69f3a:	movupd %xmm0,0x10798(%rbx)
 2f69f42:	movupd %xmm0,0x115b0(%rbx)
 2f69f4a:	movupd %xmm0,0x115a0(%rbx)
 2f69f52:	movupd %xmm0,0x11590(%rbx)
 2f69f5a:	movupd %xmm0,0x11580(%rbx)
 2f69f62:	movupd %xmm0,0x12398(%rbx)
 2f69f6a:	movupd %xmm0,0x12388(%rbx)
 2f69f72:	movupd %xmm0,0x12378(%rbx)
 2f69f7a:	movupd %xmm0,0x12368(%rbx)
 2f69f82:	movupd %xmm0,0x13180(%rbx)
 2f69f8a:	movupd %xmm0,0x13170(%rbx)
 2f69f92:	movupd %xmm0,0x13160(%rbx)
 2f69f9a:	movupd %xmm0,0x13150(%rbx)
 2f69fa2:	movupd %xmm0,0x13f68(%rbx)
 2f69faa:	movupd %xmm0,0x13f58(%rbx)
 2f69fb2:	movupd %xmm0,0x13f48(%rbx)
 2f69fba:	movupd %xmm0,0x13f38(%rbx)
 2f69fc2:	movupd %xmm0,0x14d50(%rbx)
 2f69fca:	movupd %xmm0,0x14d40(%rbx)
 2f69fd2:	movupd %xmm0,0x14d30(%rbx)
 2f69fda:	movupd %xmm0,0x14d20(%rbx)
 2f69fe2:	movupd %xmm0,0x15b38(%rbx)
 2f69fea:	movupd %xmm0,0x15b28(%rbx)
 2f69ff2:	movupd %xmm0,0x15b18(%rbx)
 2f69ffa:	movupd %xmm0,0x15b08(%rbx)
 2f6a002:	movupd %xmm0,0x16920(%rbx)
 2f6a00a:	movupd %xmm0,0x16910(%rbx)
 2f6a012:	movupd %xmm0,0x16900(%rbx)
 2f6a01a:	movupd %xmm0,0x168f0(%rbx)
 2f6a022:	movupd %xmm0,0x17708(%rbx)
 2f6a02a:	movupd %xmm0,0x176f8(%rbx)
 2f6a032:	movupd %xmm0,0x176e8(%rbx)
 2f6a03a:	movupd %xmm0,0x176d8(%rbx)
 2f6a042:	movupd %xmm0,0x184f0(%rbx)
 2f6a04a:	movupd %xmm0,0x184e0(%rbx)
 2f6a052:	movupd %xmm0,0x184d0(%rbx)
 2f6a05a:	movupd %xmm0,0x184c0(%rbx)
 2f6a062:	movupd %xmm0,0x192d8(%rbx)
 2f6a06a:	movupd %xmm0,0x192c8(%rbx)
 2f6a072:	movupd %xmm0,0x192b8(%rbx)
 2f6a07a:	movupd %xmm0,0x192a8(%rbx)
 2f6a082:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a08a:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a092:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a09a:	movupd %xmm0,0x1a090(%rbx)
 2f6a0a2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a0aa:	movupd %xmm0,0x1ae98(%rbx)
 2f6a0b2:	movupd %xmm0,0x1ae88(%rbx)
 2f6a0ba:	movupd %xmm0,0x1ae78(%rbx)
 2f6a0c2:	movupd %xmm0,0x1bc90(%rbx)
 2f6a0ca:	movupd %xmm0,0x1bc80(%rbx)
 2f6a0d2:	movupd %xmm0,0x1bc70(%rbx)
 2f6a0da:	movupd %xmm0,0x1bc60(%rbx)
 2f6a0e2:	jmp    2f6a122 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a0e4:	movzbl 0x1bfca(%rbx),%edi
 2f6a0eb:	jmp    2f6a122 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a0ed:	mov    %rbx,%rdi
 2f6a0f0:	call   2f6ac00 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6a0f5:	movb   $0x1,0x1bfc8(%rbx)
 2f6a0fc:	movzbl 0x1bfcb(%rbx),%eax
 2f6a103:	test   %eax,%eax
 2f6a105:	jne    2f69cc7 <<standard_chorus::synth::Synthesizer>::generate_sample+0x37>
 2f6a10b:	movzbl 0x1bfca(%rbx),%edi
 2f6a112:	cmp    0x1bdc8(%rbx),%dil
 2f6a119:	je     2f6a122 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a11b:	movb   $0x42,0x1bfcb(%rbx)
 2f6a122:	test   %dil,%dil
 2f6a125:	je     2f6a206 <<standard_chorus::synth::Synthesizer>::generate_sample+0x576>
 2f6a12b:	mov    0x1bdc8(%rbx),%rax
 2f6a132:	mov    %rax,0x30(%rsp)
 2f6a137:	movupd 0x1bdb8(%rbx),%xmm0
 2f6a13f:	movapd %xmm0,0x20(%rsp)
 2f6a145:	mov    %dil,0x30(%rsp)
 2f6a14a:	mov    0x1bde0(%rbx),%rsi
 2f6a151:	cmp    $0x21,%rsi
 2f6a155:	jae    2f6a406 <<standard_chorus::synth::Synthesizer>::generate_sample+0x776>
 2f6a15b:	test   %rsi,%rsi
 2f6a15e:	je     2f6a2bf <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a164:	mov    %dil,0x7(%rsp)
 2f6a169:	mov    %r14,0x8(%rsp)
 2f6a16e:	imul   $0xde8,%rsi,%r15
 2f6a175:	lea    0x1bfa0(%rbx),%r12
 2f6a17c:	xorpd  %xmm5,%xmm5
 2f6a180:	lea    0x40(%rsp),%r13
 2f6a185:	lea    0x20(%rsp),%rbp
 2f6a18a:	mov    %rbx,%r14
 2f6a18d:	xorpd  %xmm3,%xmm3
 2f6a191:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a1a0:	movapd %xmm3,0x10(%rsp)
 2f6a1a6:	movapd %xmm5,0x60(%rsp)
 2f6a1ac:	movsd  0x1bde8(%rbx),%xmm0
 2f6a1b4:	mov    %r13,%rdi
 2f6a1b7:	mov    %r14,%rsi
 2f6a1ba:	lea    0x1bf30(%rbx),%rdx
 2f6a1c1:	mov    %r12,%rcx
 2f6a1c4:	mov    %rbp,%r8
 2f6a1c7:	call   2f63460 <<standard_chorus::voice::Voice>::generate_distorted_sample>
 2f6a1cc:	movapd 0x10(%rsp),%xmm3
 2f6a1d2:	movapd 0x60(%rsp),%xmm5
 2f6a1d8:	addpd  0x40(%rsp),%xmm3
 2f6a1de:	addpd  0x50(%rsp),%xmm5
 2f6a1e4:	add    $0xde8,%r14
 2f6a1eb:	add    $0xfffffffffffff218,%r15
 2f6a1f2:	jne    2f6a1a0 <<standard_chorus::synth::Synthesizer>::generate_sample+0x510>
 2f6a1f4:	movapd %xmm3,%xmm0
 2f6a1f8:	unpckhpd %xmm3,%xmm0
 2f6a1fc:	movq   %xmm0,%rax
 2f6a201:	jmp    2f6a29c <<standard_chorus::synth::Synthesizer>::generate_sample+0x60c>
 2f6a206:	mov    0x1bde0(%rbx),%rsi
 2f6a20d:	cmp    $0x21,%rsi
 2f6a211:	jae    2f6a41a <<standard_chorus::synth::Synthesizer>::generate_sample+0x78a>
 2f6a217:	test   %rsi,%rsi
 2f6a21a:	je     2f6a2bf <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a220:	mov    %dil,0x7(%rsp)
 2f6a225:	mov    %r14,0x8(%rsp)
 2f6a22a:	imul   $0xde8,%rsi,%r13
 2f6a231:	lea    0x1bf30(%rbx),%r14
 2f6a238:	lea    0x1bfa0(%rbx),%r15
 2f6a23f:	xorpd  %xmm3,%xmm3
 2f6a243:	lea    0x40(%rsp),%r12
 2f6a248:	mov    %rbx,%rsi
 2f6a24b:	nopl   0x0(%rax,%rax,1)
 2f6a250:	movapd %xmm3,0x10(%rsp)
 2f6a256:	lea    0xde8(%rsi),%rbp
 2f6a25d:	movsd  0x1bde8(%rbx),%xmm0
 2f6a265:	mov    %r12,%rdi
 2f6a268:	mov    %r14,%rdx
 2f6a26b:	mov    %r15,%rcx
 2f6a26e:	call   2f5ee30 <<standard_chorus::voice::Voice>::generate_sample>
 2f6a273:	movapd 0x10(%rsp),%xmm3
 2f6a279:	addpd  0x40(%rsp),%xmm3
 2f6a27f:	mov    %rbp,%rsi
 2f6a282:	add    $0xfffffffffffff218,%r13
 2f6a289:	jne    2f6a250 <<standard_chorus::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a28b:	movapd %xmm3,%xmm0
 2f6a28f:	unpckhpd %xmm3,%xmm0
 2f6a293:	movq   %xmm0,%rax
 2f6a298:	xorpd  %xmm5,%xmm5
 2f6a29c:	mov    0x8(%rsp),%r14
 2f6a2a1:	movzbl 0x7(%rsp),%edi
 2f6a2a6:	movzbl 0x1bfcb(%rbx),%ecx
 2f6a2ad:	test   %cl,%cl
 2f6a2af:	je     2f6a2d4 <<standard_chorus::synth::Synthesizer>::generate_sample+0x644>
 2f6a2b1:	cmp    $0x20,%cl
 2f6a2b4:	ja     2f6a2de <<standard_chorus::synth::Synthesizer>::generate_sample+0x64e>
 2f6a2b6:	mov    $0x20,%dl
 2f6a2b8:	sub    %cl,%dl
 2f6a2ba:	movzbl %dl,%edx
 2f6a2bd:	jmp    2f6a2ed <<standard_chorus::synth::Synthesizer>::generate_sample+0x65d>
 2f6a2bf:	xorpd  %xmm5,%xmm5
 2f6a2c3:	xorpd  %xmm3,%xmm3
 2f6a2c7:	xor    %eax,%eax
 2f6a2c9:	movzbl 0x1bfcb(%rbx),%ecx
 2f6a2d0:	test   %cl,%cl
 2f6a2d2:	jne    2f6a2b1 <<standard_chorus::synth::Synthesizer>::generate_sample+0x621>
 2f6a2d4:	movsd  -0x2f634f4(%rip),%xmm0        # 6de8 <__abi_tag+0x6aec>
 2f6a2dc:	jmp    2f6a2fc <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a2de:	xorpd  %xmm0,%xmm0
 2f6a2e2:	cmp    $0x23,%cl
 2f6a2e5:	jb     2f6a2fc <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a2e7:	lea    -0x23(%rcx),%edx
 2f6a2ea:	movzbl %dl,%edx
 2f6a2ed:	xorps  %xmm0,%xmm0
 2f6a2f0:	cvtsi2sd %edx,%xmm0
 2f6a2f4:	mulsd  -0x2f63314(%rip),%xmm0        # 6fe8 <__abi_tag+0x6cec>
 2f6a2fc:	xor    %edx,%edx
 2f6a2fe:	sub    $0x1,%cl
 2f6a301:	movzbl %cl,%ecx
 2f6a304:	cmovb  %edx,%ecx
 2f6a307:	mov    %cl,0x1bfcb(%rbx)
 2f6a30d:	test   %dil,%dil
 2f6a310:	je     2f6a31c <<standard_chorus::synth::Synthesizer>::generate_sample+0x68c>
 2f6a312:	movsd  0x1bdc0(%rbx),%xmm1
 2f6a31a:	jmp    2f6a320 <<standard_chorus::synth::Synthesizer>::generate_sample+0x690>
 2f6a31c:	xorpd  %xmm1,%xmm1
 2f6a320:	movupd 0x1bfb0(%rbx),%xmm2
 2f6a328:	movsd  %xmm3,0x1bfb0(%rbx)
 2f6a330:	mov    %rax,0x1bfb8(%rbx)
 2f6a337:	movsd  0x1bf28(%rbx),%xmm6
 2f6a33f:	movsd  0x1bfc0(%rbx),%xmm3
 2f6a347:	movsd  %xmm6,0x1bfc0(%rbx)
 2f6a34f:	cmpb   $0x0,0x1bd38(%rbx)
 2f6a356:	je     2f6a3b7 <<standard_chorus::synth::Synthesizer>::generate_sample+0x727>
 2f6a358:	movsd  -0x2f63578(%rip),%xmm3        # 6de8 <__abi_tag+0x6aec>
 2f6a360:	subsd  %xmm1,%xmm3
 2f6a364:	unpcklpd %xmm3,%xmm3
 2f6a368:	mulpd  %xmm2,%xmm3
 2f6a36c:	unpcklpd %xmm1,%xmm1
 2f6a370:	mulpd  %xmm1,%xmm5
 2f6a374:	unpcklpd %xmm0,%xmm0
 2f6a378:	mulpd  %xmm5,%xmm0
 2f6a37c:	addpd  %xmm3,%xmm0
 2f6a380:	movapd %xmm0,0x20(%rsp)
 2f6a386:	add    $0x1bd00,%rbx
 2f6a38d:	lea    0x40(%rsp),%rdi
 2f6a392:	lea    0x20(%rsp),%rdx
 2f6a397:	mov    %rbx,%rsi
 2f6a39a:	movapd %xmm6,0x10(%rsp)
 2f6a3a0:	call   2f74c30 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a3a5:	movapd 0x10(%rsp),%xmm0
 2f6a3ab:	unpcklpd %xmm0,%xmm0
 2f6a3af:	mulpd  0x40(%rsp),%xmm0
 2f6a3b5:	jmp    2f6a3ef <<standard_chorus::synth::Synthesizer>::generate_sample+0x75f>
 2f6a3b7:	movsd  -0x2f635d7(%rip),%xmm4        # 6de8 <__abi_tag+0x6aec>
 2f6a3bf:	subsd  %xmm1,%xmm4
 2f6a3c3:	unpcklpd %xmm3,%xmm3
 2f6a3c7:	mulpd  %xmm3,%xmm2
 2f6a3cb:	unpcklpd %xmm6,%xmm6
 2f6a3cf:	mulpd  %xmm6,%xmm5
 2f6a3d3:	unpcklpd %xmm4,%xmm4
 2f6a3d7:	mulpd  %xmm2,%xmm4
 2f6a3db:	unpcklpd %xmm1,%xmm1
 2f6a3df:	mulpd  %xmm5,%xmm1
 2f6a3e3:	unpcklpd %xmm0,%xmm0
 2f6a3e7:	mulpd  %xmm1,%xmm0
 2f6a3eb:	addpd  %xmm4,%xmm0
 2f6a3ef:	movupd %xmm0,(%r14)
 2f6a3f4:	mov    %r14,%rax
 2f6a3f7:	add    $0x78,%rsp
 2f6a3fb:	pop    %rbx
 2f6a3fc:	pop    %r12
 2f6a3fe:	pop    %r13
 2f6a400:	pop    %r14
 2f6a402:	pop    %r15
 2f6a404:	pop    %rbp
 2f6a405:	ret
 2f6a406:	lea    0x4e593(%rip),%rcx        # 2fb89a0 <__frame_dummy_init_array_entry+0x470>
 2f6a40d:	mov    $0x20,%edx
 2f6a412:	xor    %edi,%edi
 2f6a414:	call   *0x50eee(%rip)        # 2fbb308 <_DYNAMIC+0x330>
 2f6a41a:	lea    0x4e447(%rip),%rcx        # 2fb8868 <__frame_dummy_init_array_entry+0x338>
 2f6a421:	mov    $0x20,%edx
 2f6a426:	xor    %edi,%edi
 2f6a428:	call   *0x50eda(%rip)        # 2fbb308 <_DYNAMIC+0x330>
 2f6a42e:	int3
 2f6a42f:	int3
