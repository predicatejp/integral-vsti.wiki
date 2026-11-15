
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f69cf0 <<standard_chorus::synth::Synthesizer>::generate_sample>:
 2f69cf0:	push   %rbp
 2f69cf1:	push   %r15
 2f69cf3:	push   %r14
 2f69cf5:	push   %r13
 2f69cf7:	push   %r12
 2f69cf9:	push   %rbx
 2f69cfa:	sub    $0x78,%rsp
 2f69cfe:	mov    %rdi,%r14
 2f69d01:	mov    (%rsi),%rbx
 2f69d04:	cmpb   $0x0,0x1bee3(%rbx)
 2f69d0b:	jne    2f6a14d <<standard_chorus::synth::Synthesizer>::generate_sample+0x45d>
 2f69d11:	movb   $0x1,0x1bee2(%rbx)
 2f69d18:	movzbl 0x1bee1(%rbx),%eax
 2f69d1f:	test   %eax,%eax
 2f69d21:	je     2f6a16b <<standard_chorus::synth::Synthesizer>::generate_sample+0x47b>
 2f69d27:	cmp    $0x22,%eax
 2f69d2a:	jne    2f6a144 <<standard_chorus::synth::Synthesizer>::generate_sample+0x454>
 2f69d30:	movzbl 0x1bf10(%rbx),%edi
 2f69d37:	mov    %dil,0x1bee0(%rbx)
 2f69d3e:	xorpd  %xmm0,%xmm0
 2f69d42:	movupd %xmm0,0xd48(%rbx)
 2f69d4a:	movupd %xmm0,0xd58(%rbx)
 2f69d52:	movupd %xmm0,0xd68(%rbx)
 2f69d5a:	movupd %xmm0,0xd78(%rbx)
 2f69d62:	movupd %xmm0,0x1b30(%rbx)
 2f69d6a:	movupd %xmm0,0x1b40(%rbx)
 2f69d72:	movupd %xmm0,0x1b50(%rbx)
 2f69d7a:	movupd %xmm0,0x1b60(%rbx)
 2f69d82:	movupd %xmm0,0x2918(%rbx)
 2f69d8a:	movupd %xmm0,0x2928(%rbx)
 2f69d92:	movupd %xmm0,0x2938(%rbx)
 2f69d9a:	movupd %xmm0,0x2948(%rbx)
 2f69da2:	movupd %xmm0,0x3700(%rbx)
 2f69daa:	movupd %xmm0,0x3710(%rbx)
 2f69db2:	movupd %xmm0,0x3720(%rbx)
 2f69dba:	movupd %xmm0,0x3730(%rbx)
 2f69dc2:	movupd %xmm0,0x4518(%rbx)
 2f69dca:	movupd %xmm0,0x4508(%rbx)
 2f69dd2:	movupd %xmm0,0x44f8(%rbx)
 2f69dda:	movupd %xmm0,0x44e8(%rbx)
 2f69de2:	movupd %xmm0,0x5300(%rbx)
 2f69dea:	movupd %xmm0,0x52f0(%rbx)
 2f69df2:	movupd %xmm0,0x52e0(%rbx)
 2f69dfa:	movupd %xmm0,0x52d0(%rbx)
 2f69e02:	movupd %xmm0,0x60e8(%rbx)
 2f69e0a:	movupd %xmm0,0x60d8(%rbx)
 2f69e12:	movupd %xmm0,0x60c8(%rbx)
 2f69e1a:	movupd %xmm0,0x60b8(%rbx)
 2f69e22:	movupd %xmm0,0x6ed0(%rbx)
 2f69e2a:	movupd %xmm0,0x6ec0(%rbx)
 2f69e32:	movupd %xmm0,0x6eb0(%rbx)
 2f69e3a:	movupd %xmm0,0x6ea0(%rbx)
 2f69e42:	movupd %xmm0,0x7cb8(%rbx)
 2f69e4a:	movupd %xmm0,0x7ca8(%rbx)
 2f69e52:	movupd %xmm0,0x7c98(%rbx)
 2f69e5a:	movupd %xmm0,0x7c88(%rbx)
 2f69e62:	movupd %xmm0,0x8aa0(%rbx)
 2f69e6a:	movupd %xmm0,0x8a90(%rbx)
 2f69e72:	movupd %xmm0,0x8a80(%rbx)
 2f69e7a:	movupd %xmm0,0x8a70(%rbx)
 2f69e82:	movupd %xmm0,0x9888(%rbx)
 2f69e8a:	movupd %xmm0,0x9878(%rbx)
 2f69e92:	movupd %xmm0,0x9868(%rbx)
 2f69e9a:	movupd %xmm0,0x9858(%rbx)
 2f69ea2:	movupd %xmm0,0xa670(%rbx)
 2f69eaa:	movupd %xmm0,0xa660(%rbx)
 2f69eb2:	movupd %xmm0,0xa650(%rbx)
 2f69eba:	movupd %xmm0,0xa640(%rbx)
 2f69ec2:	movupd %xmm0,0xb458(%rbx)
 2f69eca:	movupd %xmm0,0xb448(%rbx)
 2f69ed2:	movupd %xmm0,0xb438(%rbx)
 2f69eda:	movupd %xmm0,0xb428(%rbx)
 2f69ee2:	movupd %xmm0,0xc240(%rbx)
 2f69eea:	movupd %xmm0,0xc230(%rbx)
 2f69ef2:	movupd %xmm0,0xc220(%rbx)
 2f69efa:	movupd %xmm0,0xc210(%rbx)
 2f69f02:	movupd %xmm0,0xd028(%rbx)
 2f69f0a:	movupd %xmm0,0xd018(%rbx)
 2f69f12:	movupd %xmm0,0xd008(%rbx)
 2f69f1a:	movupd %xmm0,0xcff8(%rbx)
 2f69f22:	movupd %xmm0,0xde10(%rbx)
 2f69f2a:	movupd %xmm0,0xde00(%rbx)
 2f69f32:	movupd %xmm0,0xddf0(%rbx)
 2f69f3a:	movupd %xmm0,0xdde0(%rbx)
 2f69f42:	movupd %xmm0,0xebf8(%rbx)
 2f69f4a:	movupd %xmm0,0xebe8(%rbx)
 2f69f52:	movupd %xmm0,0xebd8(%rbx)
 2f69f5a:	movupd %xmm0,0xebc8(%rbx)
 2f69f62:	movupd %xmm0,0xf9e0(%rbx)
 2f69f6a:	movupd %xmm0,0xf9d0(%rbx)
 2f69f72:	movupd %xmm0,0xf9c0(%rbx)
 2f69f7a:	movupd %xmm0,0xf9b0(%rbx)
 2f69f82:	movupd %xmm0,0x107c8(%rbx)
 2f69f8a:	movupd %xmm0,0x107b8(%rbx)
 2f69f92:	movupd %xmm0,0x107a8(%rbx)
 2f69f9a:	movupd %xmm0,0x10798(%rbx)
 2f69fa2:	movupd %xmm0,0x115b0(%rbx)
 2f69faa:	movupd %xmm0,0x115a0(%rbx)
 2f69fb2:	movupd %xmm0,0x11590(%rbx)
 2f69fba:	movupd %xmm0,0x11580(%rbx)
 2f69fc2:	movupd %xmm0,0x12398(%rbx)
 2f69fca:	movupd %xmm0,0x12388(%rbx)
 2f69fd2:	movupd %xmm0,0x12378(%rbx)
 2f69fda:	movupd %xmm0,0x12368(%rbx)
 2f69fe2:	movupd %xmm0,0x13180(%rbx)
 2f69fea:	movupd %xmm0,0x13170(%rbx)
 2f69ff2:	movupd %xmm0,0x13160(%rbx)
 2f69ffa:	movupd %xmm0,0x13150(%rbx)
 2f6a002:	movupd %xmm0,0x13f68(%rbx)
 2f6a00a:	movupd %xmm0,0x13f58(%rbx)
 2f6a012:	movupd %xmm0,0x13f48(%rbx)
 2f6a01a:	movupd %xmm0,0x13f38(%rbx)
 2f6a022:	movupd %xmm0,0x14d50(%rbx)
 2f6a02a:	movupd %xmm0,0x14d40(%rbx)
 2f6a032:	movupd %xmm0,0x14d30(%rbx)
 2f6a03a:	movupd %xmm0,0x14d20(%rbx)
 2f6a042:	movupd %xmm0,0x15b38(%rbx)
 2f6a04a:	movupd %xmm0,0x15b28(%rbx)
 2f6a052:	movupd %xmm0,0x15b18(%rbx)
 2f6a05a:	movupd %xmm0,0x15b08(%rbx)
 2f6a062:	movupd %xmm0,0x16920(%rbx)
 2f6a06a:	movupd %xmm0,0x16910(%rbx)
 2f6a072:	movupd %xmm0,0x16900(%rbx)
 2f6a07a:	movupd %xmm0,0x168f0(%rbx)
 2f6a082:	movupd %xmm0,0x17708(%rbx)
 2f6a08a:	movupd %xmm0,0x176f8(%rbx)
 2f6a092:	movupd %xmm0,0x176e8(%rbx)
 2f6a09a:	movupd %xmm0,0x176d8(%rbx)
 2f6a0a2:	movupd %xmm0,0x184f0(%rbx)
 2f6a0aa:	movupd %xmm0,0x184e0(%rbx)
 2f6a0b2:	movupd %xmm0,0x184d0(%rbx)
 2f6a0ba:	movupd %xmm0,0x184c0(%rbx)
 2f6a0c2:	movupd %xmm0,0x192d8(%rbx)
 2f6a0ca:	movupd %xmm0,0x192c8(%rbx)
 2f6a0d2:	movupd %xmm0,0x192b8(%rbx)
 2f6a0da:	movupd %xmm0,0x192a8(%rbx)
 2f6a0e2:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a0ea:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a0f2:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a0fa:	movupd %xmm0,0x1a090(%rbx)
 2f6a102:	movupd %xmm0,0x1aea8(%rbx)
 2f6a10a:	movupd %xmm0,0x1ae98(%rbx)
 2f6a112:	movupd %xmm0,0x1ae88(%rbx)
 2f6a11a:	movupd %xmm0,0x1ae78(%rbx)
 2f6a122:	movupd %xmm0,0x1bc90(%rbx)
 2f6a12a:	movupd %xmm0,0x1bc80(%rbx)
 2f6a132:	movupd %xmm0,0x1bc70(%rbx)
 2f6a13a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a142:	jmp    2f6a182 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a144:	movzbl 0x1bee0(%rbx),%edi
 2f6a14b:	jmp    2f6a182 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a14d:	mov    %rbx,%rdi
 2f6a150:	call   2f6ac60 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6a155:	movb   $0x1,0x1bee2(%rbx)
 2f6a15c:	movzbl 0x1bee1(%rbx),%eax
 2f6a163:	test   %eax,%eax
 2f6a165:	jne    2f69d27 <<standard_chorus::synth::Synthesizer>::generate_sample+0x37>
 2f6a16b:	movzbl 0x1bee0(%rbx),%edi
 2f6a172:	cmp    0x1bf10(%rbx),%dil
 2f6a179:	je     2f6a182 <<standard_chorus::synth::Synthesizer>::generate_sample+0x492>
 2f6a17b:	movb   $0x42,0x1bee1(%rbx)
 2f6a182:	test   %dil,%dil
 2f6a185:	je     2f6a266 <<standard_chorus::synth::Synthesizer>::generate_sample+0x576>
 2f6a18b:	mov    0x1bf10(%rbx),%rax
 2f6a192:	mov    %rax,0x30(%rsp)
 2f6a197:	movapd 0x1bf00(%rbx),%xmm0
 2f6a19f:	movapd %xmm0,0x20(%rsp)
 2f6a1a5:	mov    %dil,0x30(%rsp)
 2f6a1aa:	mov    0x1bd10(%rbx),%rsi
 2f6a1b1:	cmp    $0x21,%rsi
 2f6a1b5:	jae    2f6a466 <<standard_chorus::synth::Synthesizer>::generate_sample+0x776>
 2f6a1bb:	test   %rsi,%rsi
 2f6a1be:	je     2f6a31f <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a1c4:	mov    %dil,0x7(%rsp)
 2f6a1c9:	mov    %r14,0x8(%rsp)
 2f6a1ce:	imul   $0xde8,%rsi,%r15
 2f6a1d5:	lea    0x1bed0(%rbx),%r12
 2f6a1dc:	xorpd  %xmm5,%xmm5
 2f6a1e0:	lea    0x40(%rsp),%r13
 2f6a1e5:	lea    0x20(%rsp),%rbp
 2f6a1ea:	mov    %rbx,%r14
 2f6a1ed:	xorpd  %xmm3,%xmm3
 2f6a1f1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a200:	movapd %xmm3,0x10(%rsp)
 2f6a206:	movapd %xmm5,0x60(%rsp)
 2f6a20c:	movsd  0x1bd18(%rbx),%xmm0
 2f6a214:	mov    %r13,%rdi
 2f6a217:	mov    %r14,%rsi
 2f6a21a:	lea    0x1be60(%rbx),%rdx
 2f6a221:	mov    %r12,%rcx
 2f6a224:	mov    %rbp,%r8
 2f6a227:	call   2f634c0 <<standard_chorus::voice::Voice>::generate_distorted_sample>
 2f6a22c:	movapd 0x10(%rsp),%xmm3
 2f6a232:	movapd 0x60(%rsp),%xmm5
 2f6a238:	addpd  0x40(%rsp),%xmm3
 2f6a23e:	addpd  0x50(%rsp),%xmm5
 2f6a244:	add    $0xde8,%r14
 2f6a24b:	add    $0xfffffffffffff218,%r15
 2f6a252:	jne    2f6a200 <<standard_chorus::synth::Synthesizer>::generate_sample+0x510>
 2f6a254:	movapd %xmm3,%xmm0
 2f6a258:	unpckhpd %xmm3,%xmm0
 2f6a25c:	movq   %xmm0,%rax
 2f6a261:	jmp    2f6a2fc <<standard_chorus::synth::Synthesizer>::generate_sample+0x60c>
 2f6a266:	mov    0x1bd10(%rbx),%rsi
 2f6a26d:	cmp    $0x21,%rsi
 2f6a271:	jae    2f6a47a <<standard_chorus::synth::Synthesizer>::generate_sample+0x78a>
 2f6a277:	test   %rsi,%rsi
 2f6a27a:	je     2f6a31f <<standard_chorus::synth::Synthesizer>::generate_sample+0x62f>
 2f6a280:	mov    %dil,0x7(%rsp)
 2f6a285:	mov    %r14,0x8(%rsp)
 2f6a28a:	imul   $0xde8,%rsi,%r13
 2f6a291:	lea    0x1be60(%rbx),%r14
 2f6a298:	lea    0x1bed0(%rbx),%r15
 2f6a29f:	xorpd  %xmm3,%xmm3
 2f6a2a3:	lea    0x40(%rsp),%r12
 2f6a2a8:	mov    %rbx,%rsi
 2f6a2ab:	nopl   0x0(%rax,%rax,1)
 2f6a2b0:	movapd %xmm3,0x10(%rsp)
 2f6a2b6:	lea    0xde8(%rsi),%rbp
 2f6a2bd:	movsd  0x1bd18(%rbx),%xmm0
 2f6a2c5:	mov    %r12,%rdi
 2f6a2c8:	mov    %r14,%rdx
 2f6a2cb:	mov    %r15,%rcx
 2f6a2ce:	call   2f5ee90 <<standard_chorus::voice::Voice>::generate_sample>
 2f6a2d3:	movapd 0x10(%rsp),%xmm3
 2f6a2d9:	addpd  0x40(%rsp),%xmm3
 2f6a2df:	mov    %rbp,%rsi
 2f6a2e2:	add    $0xfffffffffffff218,%r13
 2f6a2e9:	jne    2f6a2b0 <<standard_chorus::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a2eb:	movapd %xmm3,%xmm0
 2f6a2ef:	unpckhpd %xmm3,%xmm0
 2f6a2f3:	movq   %xmm0,%rax
 2f6a2f8:	xorpd  %xmm5,%xmm5
 2f6a2fc:	mov    0x8(%rsp),%r14
 2f6a301:	movzbl 0x7(%rsp),%edi
 2f6a306:	movzbl 0x1bee1(%rbx),%ecx
 2f6a30d:	test   %cl,%cl
 2f6a30f:	je     2f6a334 <<standard_chorus::synth::Synthesizer>::generate_sample+0x644>
 2f6a311:	cmp    $0x20,%cl
 2f6a314:	ja     2f6a33e <<standard_chorus::synth::Synthesizer>::generate_sample+0x64e>
 2f6a316:	mov    $0x20,%dl
 2f6a318:	sub    %cl,%dl
 2f6a31a:	movzbl %dl,%edx
 2f6a31d:	jmp    2f6a34d <<standard_chorus::synth::Synthesizer>::generate_sample+0x65d>
 2f6a31f:	xorpd  %xmm5,%xmm5
 2f6a323:	xorpd  %xmm3,%xmm3
 2f6a327:	xor    %eax,%eax
 2f6a329:	movzbl 0x1bee1(%rbx),%ecx
 2f6a330:	test   %cl,%cl
 2f6a332:	jne    2f6a311 <<standard_chorus::synth::Synthesizer>::generate_sample+0x621>
 2f6a334:	movsd  -0x2f6353c(%rip),%xmm0        # 6e00 <__abi_tag+0x6b04>
 2f6a33c:	jmp    2f6a35c <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a33e:	xorpd  %xmm0,%xmm0
 2f6a342:	cmp    $0x23,%cl
 2f6a345:	jb     2f6a35c <<standard_chorus::synth::Synthesizer>::generate_sample+0x66c>
 2f6a347:	lea    -0x23(%rcx),%edx
 2f6a34a:	movzbl %dl,%edx
 2f6a34d:	xorps  %xmm0,%xmm0
 2f6a350:	cvtsi2sd %edx,%xmm0
 2f6a354:	mulsd  -0x2f6334c(%rip),%xmm0        # 7010 <__abi_tag+0x6d14>
 2f6a35c:	xor    %edx,%edx
 2f6a35e:	sub    $0x1,%cl
 2f6a361:	movzbl %cl,%ecx
 2f6a364:	cmovb  %edx,%ecx
 2f6a367:	mov    %cl,0x1bee1(%rbx)
 2f6a36d:	test   %dil,%dil
 2f6a370:	je     2f6a37c <<standard_chorus::synth::Synthesizer>::generate_sample+0x68c>
 2f6a372:	movsd  0x1bf08(%rbx),%xmm1
 2f6a37a:	jmp    2f6a380 <<standard_chorus::synth::Synthesizer>::generate_sample+0x690>
 2f6a37c:	xorpd  %xmm1,%xmm1
 2f6a380:	movupd 0x1bee8(%rbx),%xmm2
 2f6a388:	movsd  %xmm3,0x1bee8(%rbx)
 2f6a390:	mov    %rax,0x1bef0(%rbx)
 2f6a397:	movsd  0x1be58(%rbx),%xmm6
 2f6a39f:	movsd  0x1bef8(%rbx),%xmm3
 2f6a3a7:	movsd  %xmm6,0x1bef8(%rbx)
 2f6a3af:	cmpb   $0x0,0x1bf50(%rbx)
 2f6a3b6:	je     2f6a417 <<standard_chorus::synth::Synthesizer>::generate_sample+0x727>
 2f6a3b8:	movsd  -0x2f635c0(%rip),%xmm3        # 6e00 <__abi_tag+0x6b04>
 2f6a3c0:	subsd  %xmm1,%xmm3
 2f6a3c4:	unpcklpd %xmm3,%xmm3
 2f6a3c8:	mulpd  %xmm2,%xmm3
 2f6a3cc:	unpcklpd %xmm1,%xmm1
 2f6a3d0:	mulpd  %xmm1,%xmm5
 2f6a3d4:	unpcklpd %xmm0,%xmm0
 2f6a3d8:	mulpd  %xmm5,%xmm0
 2f6a3dc:	addpd  %xmm3,%xmm0
 2f6a3e0:	movapd %xmm0,0x20(%rsp)
 2f6a3e6:	add    $0x1bf18,%rbx
 2f6a3ed:	lea    0x40(%rsp),%rdi
 2f6a3f2:	lea    0x20(%rsp),%rdx
 2f6a3f7:	mov    %rbx,%rsi
 2f6a3fa:	movapd %xmm6,0x10(%rsp)
 2f6a400:	call   2f6ff10 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a405:	movapd 0x10(%rsp),%xmm0
 2f6a40b:	unpcklpd %xmm0,%xmm0
 2f6a40f:	mulpd  0x40(%rsp),%xmm0
 2f6a415:	jmp    2f6a44f <<standard_chorus::synth::Synthesizer>::generate_sample+0x75f>
 2f6a417:	movsd  -0x2f6361f(%rip),%xmm4        # 6e00 <__abi_tag+0x6b04>
 2f6a41f:	subsd  %xmm1,%xmm4
 2f6a423:	unpcklpd %xmm3,%xmm3
 2f6a427:	mulpd  %xmm3,%xmm2
 2f6a42b:	unpcklpd %xmm6,%xmm6
 2f6a42f:	mulpd  %xmm6,%xmm5
 2f6a433:	unpcklpd %xmm4,%xmm4
 2f6a437:	mulpd  %xmm2,%xmm4
 2f6a43b:	unpcklpd %xmm1,%xmm1
 2f6a43f:	mulpd  %xmm5,%xmm1
 2f6a443:	unpcklpd %xmm0,%xmm0
 2f6a447:	mulpd  %xmm1,%xmm0
 2f6a44b:	addpd  %xmm4,%xmm0
 2f6a44f:	movupd %xmm0,(%r14)
 2f6a454:	mov    %r14,%rax
 2f6a457:	add    $0x78,%rsp
 2f6a45b:	pop    %rbx
 2f6a45c:	pop    %r12
 2f6a45e:	pop    %r13
 2f6a460:	pop    %r14
 2f6a462:	pop    %r15
 2f6a464:	pop    %rbp
 2f6a465:	ret
 2f6a466:	lea    0x4e523(%rip),%rcx        # 2fb8990 <__frame_dummy_init_array_entry+0x470>
 2f6a46d:	mov    $0x20,%edx
 2f6a472:	xor    %edi,%edi
 2f6a474:	call   *0x50e7e(%rip)        # 2fbb2f8 <_DYNAMIC+0x330>
 2f6a47a:	lea    0x4e3d7(%rip),%rcx        # 2fb8858 <__frame_dummy_init_array_entry+0x338>
 2f6a481:	mov    $0x20,%edx
 2f6a486:	xor    %edi,%edi
 2f6a488:	call   *0x50e6a(%rip)        # 2fbb2f8 <_DYNAMIC+0x330>
