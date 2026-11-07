
@EXPERIMENT_ROOT@/experiments/layout/align64/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f69ce0 <<standard_chorus::synth::Synthesizer>::generate_sample>:
 2f69ce0:	push   %rbp
 2f69ce1:	push   %r15
 2f69ce3:	push   %r14
 2f69ce5:	push   %r13
 2f69ce7:	push   %r12
 2f69ce9:	push   %rbx
 2f69cea:	sub    $0x78,%rsp
 2f69cee:	mov    %rdi,%r14
 2f69cf1:	mov    (%rsi),%rbx
 2f69cf4:	cmpb   $0x0,0x1bfd1(%rbx)
 2f69cfb:	jne    2f6a13d <<standard_chorus::synth::Synthesizer>::generate_sample+0x45d>
 2f69d01:	movb   $0x1,0x1bfd0(%rbx)
 2f69d08:	movzbl 0x1bfd3(%rbx),%eax
 2f69d0f:	test   %eax,%eax
 2f69d11:	je     2f6a15b <<standard_chorus::synth::Synthesizer>::generate_sample+0x47b>
 2f69d17:	cmp    $0x22,%eax
 2f69d1a:	jne    2f6a134 <<standard_chorus::synth::Synthesizer>::generate_sample+0x454>
 2f69d20:	movzbl 0x1bdd0(%rbx),%edi
 2f69d27:	mov    %dil,0x1bfd2(%rbx)
 2f69d2e:	xorpd  %xmm0,%xmm0
 2f69d32:	movupd %xmm0,0xd48(%rbx)
 2f69d3a:	movupd %xmm0,0xd58(%rbx)
 2f69d42:	movupd %xmm0,0xd68(%rbx)
 2f69d4a:	movupd %xmm0,0xd78(%rbx)
 2f69d52:	movupd %xmm0,0x1b30(%rbx)
 2f69d5a:	movupd %xmm0,0x1b40(%rbx)
 2f69d62:	movupd %xmm0,0x1b50(%rbx)
 2f69d6a:	movupd %xmm0,0x1b60(%rbx)
 2f69d72:	movupd %xmm0,0x2918(%rbx)
 2f69d7a:	movupd %xmm0,0x2928(%rbx)
 2f69d82:	movupd %xmm0,0x2938(%rbx)
 2f69d8a:	movupd %xmm0,0x2948(%rbx)
 2f69d92:	movupd %xmm0,0x3700(%rbx)
 2f69d9a:	movupd %xmm0,0x3710(%rbx)
 2f69da2:	movupd %xmm0,0x3720(%rbx)
 2f69daa:	movupd %xmm0,0x3730(%rbx)
 2f69db2:	movupd %xmm0,0x4518(%rbx)
 2f69dba:	movupd %xmm0,0x4508(%rbx)
 2f69dc2:	movupd %xmm0,0x44f8(%rbx)
 2f69dca:	movupd %xmm0,0x44e8(%rbx)
 2f69dd2:	movupd %xmm0,0x5300(%rbx)
 2f69dda:	movupd %xmm0,0x52f0(%rbx)
 2f69de2:	movupd %xmm0,0x52e0(%rbx)
 2f69dea:	movupd %xmm0,0x52d0(%rbx)
 2f69df2:	movupd %xmm0,0x60e8(%rbx)
 2f69dfa:	movupd %xmm0,0x60d8(%rbx)
 2f69e02:	movupd %xmm0,0x60c8(%rbx)
 2f69e0a:	movupd %xmm0,0x60b8(%rbx)
 2f69e12:	movupd %xmm0,0x6ed0(%rbx)
 2f69e1a:	movupd %xmm0,0x6ec0(%rbx)
 2f69e22:	movupd %xmm0,0x6eb0(%rbx)
 2f69e2a:	movupd %xmm0,0x6ea0(%rbx)
 2f69e32:	movupd %xmm0,0x7cb8(%rbx)
 2f69e3a:	movupd %xmm0,0x7ca8(%rbx)
 2f69e42:	movupd %xmm0,0x7c98(%rbx)
 2f69e4a:	movupd %xmm0,0x7c88(%rbx)
 2f69e52:	movupd %xmm0,0x8aa0(%rbx)
 2f69e5a:	movupd %xmm0,0x8a90(%rbx)
 2f69e62:	movupd %xmm0,0x8a80(%rbx)
 2f69e6a:	movupd %xmm0,0x8a70(%rbx)
 2f69e72:	movupd %xmm0,0x9888(%rbx)
 2f69e7a:	movupd %xmm0,0x9878(%rbx)
 2f69e82:	movupd %xmm0,0x9868(%rbx)
 2f69e8a:	movupd %xmm0,0x9858(%rbx)
 2f69e92:	movupd %xmm0,0xa670(%rbx)
 2f69e9a:	movupd %xmm0,0xa660(%rbx)
 2f69ea2:	movupd %xmm0,0xa650(%rbx)
 2f69eaa:	movupd %xmm0,0xa640(%rbx)
 2f69eb2:	movupd %xmm0,0xb458(%rbx)
 2f69eba:	movupd %xmm0,0xb448(%rbx)
 2f69ec2:	movupd %xmm0,0xb438(%rbx)
 2f69eca:	movupd %xmm0,0xb428(%rbx)
 2f69ed2:	movupd %xmm0,0xc240(%rbx)
 2f69eda:	movupd %xmm0,0xc230(%rbx)
 2f69ee2:	movupd %xmm0,0xc220(%rbx)
 2f69eea:	movupd %xmm0,0xc210(%rbx)
 2f69ef2:	movupd %xmm0,0xd028(%rbx)
 2f69efa:	movupd %xmm0,0xd018(%rbx)
 2f69f02:	movupd %xmm0,0xd008(%rbx)
 2f69f0a:	movupd %xmm0,0xcff8(%rbx)
 2f69f12:	movupd %xmm0,0xde10(%rbx)
 2f69f1a:	movupd %xmm0,0xde00(%rbx)
 2f69f22:	movupd %xmm0,0xddf0(%rbx)
 2f69f2a:	movupd %xmm0,0xdde0(%rbx)
 2f69f32:	movupd %xmm0,0xebf8(%rbx)
 2f69f3a:	movupd %xmm0,0xebe8(%rbx)
 2f69f42:	movupd %xmm0,0xebd8(%rbx)
 2f69f4a:	movupd %xmm0,0xebc8(%rbx)
 2f69f52:	movupd %xmm0,0xf9e0(%rbx)
 2f69f5a:	movupd %xmm0,0xf9d0(%rbx)
 2f69f62:	movupd %xmm0,0xf9c0(%rbx)
 2f69f6a:	movupd %xmm0,0xf9b0(%rbx)
 2f69f72:	movupd %xmm0,0x107c8(%rbx)
 2f69f7a:	movupd %xmm0,0x107b8(%rbx)
 2f69f82:	movupd %xmm0,0x107a8(%rbx)
 2f69f8a:	movupd %xmm0,0x10798(%rbx)
 2f69f92:	movupd %xmm0,0x115b0(%rbx)
 2f69f9a:	movupd %xmm0,0x115a0(%rbx)
 2f69fa2:	movupd %xmm0,0x11590(%rbx)
 2f69faa:	movupd %xmm0,0x11580(%rbx)
 2f69fb2:	movupd %xmm0,0x12398(%rbx)
 2f69fba:	movupd %xmm0,0x12388(%rbx)
 2f69fc2:	movupd %xmm0,0x12378(%rbx)
 2f69fca:	movupd %xmm0,0x12368(%rbx)
 2f69fd2:	movupd %xmm0,0x13180(%rbx)
 2f69fda:	movupd %xmm0,0x13170(%rbx)
 2f69fe2:	movupd %xmm0,0x13160(%rbx)
 2f69fea:	movupd %xmm0,0x13150(%rbx)
 2f69ff2:	movupd %xmm0,0x13f68(%rbx)
 2f69ffa:	movupd %xmm0,0x13f58(%rbx)
 2f6a002:	movupd %xmm0,0x13f48(%rbx)
 2f6a00a:	movupd %xmm0,0x13f38(%rbx)
 2f6a012:	movupd %xmm0,0x14d50(%rbx)
 2f6a01a:	movupd %xmm0,0x14d40(%rbx)
 2f6a022:	movupd %xmm0,0x14d30(%rbx)
 2f6a02a:	movupd %xmm0,0x14d20(%rbx)
 2f6a032:	movupd %xmm0,0x15b38(%rbx)
 2f6a03a:	movupd %xmm0,0x15b28(%rbx)
 2f6a042:	movupd %xmm0,0x15b18(%rbx)
 2f6a04a:	movupd %xmm0,0x15b08(%rbx)
 2f6a052:	movupd %xmm0,0x16920(%rbx)
 2f6a05a:	movupd %xmm0,0x16910(%rbx)
 2f6a062:	movupd %xmm0,0x16900(%rbx)
 2f6a06a:	movupd %xmm0,0x168f0(%rbx)
 2f6a072:	movupd %xmm0,0x17708(%rbx)
 2f6a07a:	movupd %xmm0,0x176f8(%rbx)
 2f6a082:	movupd %xmm0,0x176e8(%rbx)
 2f6a08a:	movupd %xmm0,0x176d8(%rbx)
 2f6a092:	movupd %xmm0,0x184f0(%rbx)
 2f6a09a:	movupd %xmm0,0x184e0(%rbx)
 2f6a0a2:	movupd %xmm0,0x184d0(%rbx)
 2f6a0aa:	movupd %xmm0,0x184c0(%rbx)
 2f6a0b2:	movupd %xmm0,0x192d8(%rbx)
 2f6a0ba:	movupd %xmm0,0x192c8(%rbx)
 2f6a0c2:	movupd %xmm0,0x192b8(%rbx)
 2f6a0ca:	movupd %xmm0,0x192a8(%rbx)
 2f6a0d2:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a0da:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a0e2:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a0ea:	movupd %xmm0,0x1a090(%rbx)
 2f6a0f2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a0fa:	movupd %xmm0,0x1ae98(%rbx)
 2f6a102:	movupd %xmm0,0x1ae88(%rbx)
 2f6a10a:	movupd %xmm0,0x1ae78(%rbx)
 2f6a112:	movupd %xmm0,0x1bc90(%rbx)
 2f6a11a:	movupd %xmm0,0x1bc80(%rbx)
 2f6a122:	movupd %xmm0,0x1bc70(%rbx)
 2f6a12a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a132:	jmp    2f6a172 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a134:	movzbl 0x1bfd2(%rbx),%edi
 2f6a13b:	jmp    2f6a172 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a13d:	mov    %rbx,%rdi
 2f6a140:	call   2f6ac50 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6a145:	movb   $0x1,0x1bfd0(%rbx)
 2f6a14c:	movzbl 0x1bfd3(%rbx),%eax
 2f6a153:	test   %eax,%eax
 2f6a155:	jne    2f69d17 <<standard_chorus::synth::Synthesizer>::generate_sample+0x37>
 2f6a15b:	movzbl 0x1bfd2(%rbx),%edi
 2f6a162:	cmp    0x1bdd0(%rbx),%dil
 2f6a169:	je     2f6a172 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a16b:	movb   $0x42,0x1bfd3(%rbx)
 2f6a172:	test   %dil,%dil
 2f6a175:	je     2f6a256 <<standard_chorus::synth::Synthesizer>::generate_sample+0x576>
 2f6a17b:	mov    0x1bdd0(%rbx),%rax
 2f6a182:	mov    %rax,0x30(%rsp)
 2f6a187:	movapd 0x1bdc0(%rbx),%xmm0
 2f6a18f:	movapd %xmm0,0x20(%rsp)
 2f6a195:	mov    %dil,0x30(%rsp)
 2f6a19a:	mov    0x1bde8(%rbx),%rsi
 2f6a1a1:	cmp    $0x21,%rsi
 2f6a1a5:	jae    2f6a456 <<standard_chorus::synth::Synthesizer>::generate_sample+0x776>
 2f6a1ab:	test   %rsi,%rsi
 2f6a1ae:	je     2f6a30f <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a1b4:	mov    %dil,0x7(%rsp)
 2f6a1b9:	mov    %r14,0x8(%rsp)
 2f6a1be:	imul   $0xde8,%rsi,%r15
 2f6a1c5:	lea    0x1bfa8(%rbx),%r12
 2f6a1cc:	xorpd  %xmm5,%xmm5
 2f6a1d0:	lea    0x40(%rsp),%r13
 2f6a1d5:	lea    0x20(%rsp),%rbp
 2f6a1da:	mov    %rbx,%r14
 2f6a1dd:	xorpd  %xmm3,%xmm3
 2f6a1e1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a1f0:	movapd %xmm3,0x10(%rsp)
 2f6a1f6:	movapd %xmm5,0x60(%rsp)
 2f6a1fc:	movsd  0x1bdf0(%rbx),%xmm0
 2f6a204:	mov    %r13,%rdi
 2f6a207:	mov    %r14,%rsi
 2f6a20a:	lea    0x1bf38(%rbx),%rdx
 2f6a211:	mov    %r12,%rcx
 2f6a214:	mov    %rbp,%r8
 2f6a217:	call   2f634b0 <<standard_chorus::voice::Voice>::generate_distorted_sample>
 2f6a21c:	movapd 0x10(%rsp),%xmm3
 2f6a222:	movapd 0x60(%rsp),%xmm5
 2f6a228:	addpd  0x40(%rsp),%xmm3
 2f6a22e:	addpd  0x50(%rsp),%xmm5
 2f6a234:	add    $0xde8,%r14
 2f6a23b:	add    $0xfffffffffffff218,%r15
 2f6a242:	jne    2f6a1f0 <<standard_chorus::synth::Synthesizer>::generate_sample+0x510>
 2f6a244:	movapd %xmm3,%xmm0
 2f6a248:	unpckhpd %xmm3,%xmm0
 2f6a24c:	movq   %xmm0,%rax
 2f6a251:	jmp    2f6a2ec <<standard_chorus::synth::Synthesizer>::generate_sample+0x60c>
 2f6a256:	mov    0x1bde8(%rbx),%rsi
 2f6a25d:	cmp    $0x21,%rsi
 2f6a261:	jae    2f6a46a <<standard_chorus::synth::Synthesizer>::generate_sample+0x78a>
 2f6a267:	test   %rsi,%rsi
 2f6a26a:	je     2f6a30f <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a270:	mov    %dil,0x7(%rsp)
 2f6a275:	mov    %r14,0x8(%rsp)
 2f6a27a:	imul   $0xde8,%rsi,%r13
 2f6a281:	lea    0x1bf38(%rbx),%r14
 2f6a288:	lea    0x1bfa8(%rbx),%r15
 2f6a28f:	xorpd  %xmm3,%xmm3
 2f6a293:	lea    0x40(%rsp),%r12
 2f6a298:	mov    %rbx,%rsi
 2f6a29b:	nopl   0x0(%rax,%rax,1)
 2f6a2a0:	movapd %xmm3,0x10(%rsp)
 2f6a2a6:	lea    0xde8(%rsi),%rbp
 2f6a2ad:	movsd  0x1bdf0(%rbx),%xmm0
 2f6a2b5:	mov    %r12,%rdi
 2f6a2b8:	mov    %r14,%rdx
 2f6a2bb:	mov    %r15,%rcx
 2f6a2be:	call   2f5ee80 <<standard_chorus::voice::Voice>::generate_sample>
 2f6a2c3:	movapd 0x10(%rsp),%xmm3
 2f6a2c9:	addpd  0x40(%rsp),%xmm3
 2f6a2cf:	mov    %rbp,%rsi
 2f6a2d2:	add    $0xfffffffffffff218,%r13
 2f6a2d9:	jne    2f6a2a0 <<standard_chorus::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a2db:	movapd %xmm3,%xmm0
 2f6a2df:	unpckhpd %xmm3,%xmm0
 2f6a2e3:	movq   %xmm0,%rax
 2f6a2e8:	xorpd  %xmm5,%xmm5
 2f6a2ec:	mov    0x8(%rsp),%r14
 2f6a2f1:	movzbl 0x7(%rsp),%edi
 2f6a2f6:	movzbl 0x1bfd3(%rbx),%ecx
 2f6a2fd:	test   %cl,%cl
 2f6a2ff:	je     2f6a324 <<standard_chorus::synth::Synthesizer>::generate_sample+0x644>
 2f6a301:	cmp    $0x20,%cl
 2f6a304:	ja     2f6a32e <<standard_chorus::synth::Synthesizer>::generate_sample+0x64e>
 2f6a306:	mov    $0x20,%dl
 2f6a308:	sub    %cl,%dl
 2f6a30a:	movzbl %dl,%edx
 2f6a30d:	jmp    2f6a33d <<standard_chorus::synth::Synthesizer>::generate_sample+0x65d>
 2f6a30f:	xorpd  %xmm5,%xmm5
 2f6a313:	xorpd  %xmm3,%xmm3
 2f6a317:	xor    %eax,%eax
 2f6a319:	movzbl 0x1bfd3(%rbx),%ecx
 2f6a320:	test   %cl,%cl
 2f6a322:	jne    2f6a301 <<standard_chorus::synth::Synthesizer>::generate_sample+0x621>
 2f6a324:	movsd  -0x2f6352c(%rip),%xmm0        # 6e00 <__abi_tag+0x6b04>
 2f6a32c:	jmp    2f6a34c <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a32e:	xorpd  %xmm0,%xmm0
 2f6a332:	cmp    $0x23,%cl
 2f6a335:	jb     2f6a34c <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a337:	lea    -0x23(%rcx),%edx
 2f6a33a:	movzbl %dl,%edx
 2f6a33d:	xorps  %xmm0,%xmm0
 2f6a340:	cvtsi2sd %edx,%xmm0
 2f6a344:	mulsd  -0x2f6333c(%rip),%xmm0        # 7010 <__abi_tag+0x6d14>
 2f6a34c:	xor    %edx,%edx
 2f6a34e:	sub    $0x1,%cl
 2f6a351:	movzbl %cl,%ecx
 2f6a354:	cmovb  %edx,%ecx
 2f6a357:	mov    %cl,0x1bfd3(%rbx)
 2f6a35d:	test   %dil,%dil
 2f6a360:	je     2f6a36c <<standard_chorus::synth::Synthesizer>::generate_sample+0x68c>
 2f6a362:	movsd  0x1bdc8(%rbx),%xmm1
 2f6a36a:	jmp    2f6a370 <<standard_chorus::synth::Synthesizer>::generate_sample+0x690>
 2f6a36c:	xorpd  %xmm1,%xmm1
 2f6a370:	movupd 0x1bfb8(%rbx),%xmm2
 2f6a378:	movsd  %xmm3,0x1bfb8(%rbx)
 2f6a380:	mov    %rax,0x1bfc0(%rbx)
 2f6a387:	movsd  0x1bf30(%rbx),%xmm6
 2f6a38f:	movsd  0x1bfc8(%rbx),%xmm3
 2f6a397:	movsd  %xmm6,0x1bfc8(%rbx)
 2f6a39f:	cmpb   $0x0,0x1bd38(%rbx)
 2f6a3a6:	je     2f6a407 <<standard_chorus::synth::Synthesizer>::generate_sample+0x727>
 2f6a3a8:	movsd  -0x2f635b0(%rip),%xmm3        # 6e00 <__abi_tag+0x6b04>
 2f6a3b0:	subsd  %xmm1,%xmm3
 2f6a3b4:	unpcklpd %xmm3,%xmm3
 2f6a3b8:	mulpd  %xmm2,%xmm3
 2f6a3bc:	unpcklpd %xmm1,%xmm1
 2f6a3c0:	mulpd  %xmm1,%xmm5
 2f6a3c4:	unpcklpd %xmm0,%xmm0
 2f6a3c8:	mulpd  %xmm5,%xmm0
 2f6a3cc:	addpd  %xmm3,%xmm0
 2f6a3d0:	movapd %xmm0,0x20(%rsp)
 2f6a3d6:	add    $0x1bd00,%rbx
 2f6a3dd:	lea    0x40(%rsp),%rdi
 2f6a3e2:	lea    0x20(%rsp),%rdx
 2f6a3e7:	mov    %rbx,%rsi
 2f6a3ea:	movapd %xmm6,0x10(%rsp)
 2f6a3f0:	call   2f6fec0 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a3f5:	movapd 0x10(%rsp),%xmm0
 2f6a3fb:	unpcklpd %xmm0,%xmm0
 2f6a3ff:	mulpd  0x40(%rsp),%xmm0
 2f6a405:	jmp    2f6a43f <<standard_chorus::synth::Synthesizer>::generate_sample+0x75f>
 2f6a407:	movsd  -0x2f6360f(%rip),%xmm4        # 6e00 <__abi_tag+0x6b04>
 2f6a40f:	subsd  %xmm1,%xmm4
 2f6a413:	unpcklpd %xmm3,%xmm3
 2f6a417:	mulpd  %xmm3,%xmm2
 2f6a41b:	unpcklpd %xmm6,%xmm6
 2f6a41f:	mulpd  %xmm6,%xmm5
 2f6a423:	unpcklpd %xmm4,%xmm4
 2f6a427:	mulpd  %xmm2,%xmm4
 2f6a42b:	unpcklpd %xmm1,%xmm1
 2f6a42f:	mulpd  %xmm5,%xmm1
 2f6a433:	unpcklpd %xmm0,%xmm0
 2f6a437:	mulpd  %xmm1,%xmm0
 2f6a43b:	addpd  %xmm4,%xmm0
 2f6a43f:	movupd %xmm0,(%r14)
 2f6a444:	mov    %r14,%rax
 2f6a447:	add    $0x78,%rsp
 2f6a44b:	pop    %rbx
 2f6a44c:	pop    %r12
 2f6a44e:	pop    %r13
 2f6a450:	pop    %r14
 2f6a452:	pop    %r15
 2f6a454:	pop    %rbp
 2f6a455:	ret
 2f6a456:	lea    0x4e4e3(%rip),%rcx        # 2fb8940 <__frame_dummy_init_array_entry+0x470>
 2f6a45d:	mov    $0x20,%edx
 2f6a462:	xor    %edi,%edi
 2f6a464:	call   *0x50e3e(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
 2f6a46a:	lea    0x4e397(%rip),%rcx        # 2fb8808 <__frame_dummy_init_array_entry+0x338>
 2f6a471:	mov    $0x20,%edx
 2f6a476:	xor    %edi,%edi
 2f6a478:	call   *0x50e2a(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
