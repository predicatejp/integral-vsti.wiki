
0000000002f69f20 <<standard_flanger::synth::Synthesizer>::generate_sample>:
 2f69f20:	push   %rbp
 2f69f21:	push   %r15
 2f69f23:	push   %r14
 2f69f25:	push   %r13
 2f69f27:	push   %r12
 2f69f29:	push   %rbx
 2f69f2a:	sub    $0x78,%rsp
 2f69f2e:	mov    %rdi,%r14
 2f69f31:	mov    (%rsi),%rbx
 2f69f34:	cmpb   $0x0,0x1bfb1(%rbx)
 2f69f3b:	jne    2f6a37d <<standard_flanger::synth::Synthesizer>::generate_sample+0x45d>
 2f69f41:	movb   $0x1,0x1bfb0(%rbx)
 2f69f48:	movzbl 0x1bfb3(%rbx),%eax
 2f69f4f:	test   %eax,%eax
 2f69f51:	je     2f6a39b <<standard_flanger::synth::Synthesizer>::generate_sample+0x47b>
 2f69f57:	cmp    $0x22,%eax
 2f69f5a:	jne    2f6a374 <<standard_flanger::synth::Synthesizer>::generate_sample+0x454>
 2f69f60:	movzbl 0x1bda8(%rbx),%edi
 2f69f67:	mov    %dil,0x1bfb2(%rbx)
 2f69f6e:	xorpd  %xmm0,%xmm0
 2f69f72:	movupd %xmm0,0xd48(%rbx)
 2f69f7a:	movupd %xmm0,0xd58(%rbx)
 2f69f82:	movupd %xmm0,0xd68(%rbx)
 2f69f8a:	movupd %xmm0,0xd78(%rbx)
 2f69f92:	movupd %xmm0,0x1b30(%rbx)
 2f69f9a:	movupd %xmm0,0x1b40(%rbx)
 2f69fa2:	movupd %xmm0,0x1b50(%rbx)
 2f69faa:	movupd %xmm0,0x1b60(%rbx)
 2f69fb2:	movupd %xmm0,0x2918(%rbx)
 2f69fba:	movupd %xmm0,0x2928(%rbx)
 2f69fc2:	movupd %xmm0,0x2938(%rbx)
 2f69fca:	movupd %xmm0,0x2948(%rbx)
 2f69fd2:	movupd %xmm0,0x3700(%rbx)
 2f69fda:	movupd %xmm0,0x3710(%rbx)
 2f69fe2:	movupd %xmm0,0x3720(%rbx)
 2f69fea:	movupd %xmm0,0x3730(%rbx)
 2f69ff2:	movupd %xmm0,0x4518(%rbx)
 2f69ffa:	movupd %xmm0,0x4508(%rbx)
 2f6a002:	movupd %xmm0,0x44f8(%rbx)
 2f6a00a:	movupd %xmm0,0x44e8(%rbx)
 2f6a012:	movupd %xmm0,0x5300(%rbx)
 2f6a01a:	movupd %xmm0,0x52f0(%rbx)
 2f6a022:	movupd %xmm0,0x52e0(%rbx)
 2f6a02a:	movupd %xmm0,0x52d0(%rbx)
 2f6a032:	movupd %xmm0,0x60e8(%rbx)
 2f6a03a:	movupd %xmm0,0x60d8(%rbx)
 2f6a042:	movupd %xmm0,0x60c8(%rbx)
 2f6a04a:	movupd %xmm0,0x60b8(%rbx)
 2f6a052:	movupd %xmm0,0x6ed0(%rbx)
 2f6a05a:	movupd %xmm0,0x6ec0(%rbx)
 2f6a062:	movupd %xmm0,0x6eb0(%rbx)
 2f6a06a:	movupd %xmm0,0x6ea0(%rbx)
 2f6a072:	movupd %xmm0,0x7cb8(%rbx)
 2f6a07a:	movupd %xmm0,0x7ca8(%rbx)
 2f6a082:	movupd %xmm0,0x7c98(%rbx)
 2f6a08a:	movupd %xmm0,0x7c88(%rbx)
 2f6a092:	movupd %xmm0,0x8aa0(%rbx)
 2f6a09a:	movupd %xmm0,0x8a90(%rbx)
 2f6a0a2:	movupd %xmm0,0x8a80(%rbx)
 2f6a0aa:	movupd %xmm0,0x8a70(%rbx)
 2f6a0b2:	movupd %xmm0,0x9888(%rbx)
 2f6a0ba:	movupd %xmm0,0x9878(%rbx)
 2f6a0c2:	movupd %xmm0,0x9868(%rbx)
 2f6a0ca:	movupd %xmm0,0x9858(%rbx)
 2f6a0d2:	movupd %xmm0,0xa670(%rbx)
 2f6a0da:	movupd %xmm0,0xa660(%rbx)
 2f6a0e2:	movupd %xmm0,0xa650(%rbx)
 2f6a0ea:	movupd %xmm0,0xa640(%rbx)
 2f6a0f2:	movupd %xmm0,0xb458(%rbx)
 2f6a0fa:	movupd %xmm0,0xb448(%rbx)
 2f6a102:	movupd %xmm0,0xb438(%rbx)
 2f6a10a:	movupd %xmm0,0xb428(%rbx)
 2f6a112:	movupd %xmm0,0xc240(%rbx)
 2f6a11a:	movupd %xmm0,0xc230(%rbx)
 2f6a122:	movupd %xmm0,0xc220(%rbx)
 2f6a12a:	movupd %xmm0,0xc210(%rbx)
 2f6a132:	movupd %xmm0,0xd028(%rbx)
 2f6a13a:	movupd %xmm0,0xd018(%rbx)
 2f6a142:	movupd %xmm0,0xd008(%rbx)
 2f6a14a:	movupd %xmm0,0xcff8(%rbx)
 2f6a152:	movupd %xmm0,0xde10(%rbx)
 2f6a15a:	movupd %xmm0,0xde00(%rbx)
 2f6a162:	movupd %xmm0,0xddf0(%rbx)
 2f6a16a:	movupd %xmm0,0xdde0(%rbx)
 2f6a172:	movupd %xmm0,0xebf8(%rbx)
 2f6a17a:	movupd %xmm0,0xebe8(%rbx)
 2f6a182:	movupd %xmm0,0xebd8(%rbx)
 2f6a18a:	movupd %xmm0,0xebc8(%rbx)
 2f6a192:	movupd %xmm0,0xf9e0(%rbx)
 2f6a19a:	movupd %xmm0,0xf9d0(%rbx)
 2f6a1a2:	movupd %xmm0,0xf9c0(%rbx)
 2f6a1aa:	movupd %xmm0,0xf9b0(%rbx)
 2f6a1b2:	movupd %xmm0,0x107c8(%rbx)
 2f6a1ba:	movupd %xmm0,0x107b8(%rbx)
 2f6a1c2:	movupd %xmm0,0x107a8(%rbx)
 2f6a1ca:	movupd %xmm0,0x10798(%rbx)
 2f6a1d2:	movupd %xmm0,0x115b0(%rbx)
 2f6a1da:	movupd %xmm0,0x115a0(%rbx)
 2f6a1e2:	movupd %xmm0,0x11590(%rbx)
 2f6a1ea:	movupd %xmm0,0x11580(%rbx)
 2f6a1f2:	movupd %xmm0,0x12398(%rbx)
 2f6a1fa:	movupd %xmm0,0x12388(%rbx)
 2f6a202:	movupd %xmm0,0x12378(%rbx)
 2f6a20a:	movupd %xmm0,0x12368(%rbx)
 2f6a212:	movupd %xmm0,0x13180(%rbx)
 2f6a21a:	movupd %xmm0,0x13170(%rbx)
 2f6a222:	movupd %xmm0,0x13160(%rbx)
 2f6a22a:	movupd %xmm0,0x13150(%rbx)
 2f6a232:	movupd %xmm0,0x13f68(%rbx)
 2f6a23a:	movupd %xmm0,0x13f58(%rbx)
 2f6a242:	movupd %xmm0,0x13f48(%rbx)
 2f6a24a:	movupd %xmm0,0x13f38(%rbx)
 2f6a252:	movupd %xmm0,0x14d50(%rbx)
 2f6a25a:	movupd %xmm0,0x14d40(%rbx)
 2f6a262:	movupd %xmm0,0x14d30(%rbx)
 2f6a26a:	movupd %xmm0,0x14d20(%rbx)
 2f6a272:	movupd %xmm0,0x15b38(%rbx)
 2f6a27a:	movupd %xmm0,0x15b28(%rbx)
 2f6a282:	movupd %xmm0,0x15b18(%rbx)
 2f6a28a:	movupd %xmm0,0x15b08(%rbx)
 2f6a292:	movupd %xmm0,0x16920(%rbx)
 2f6a29a:	movupd %xmm0,0x16910(%rbx)
 2f6a2a2:	movupd %xmm0,0x16900(%rbx)
 2f6a2aa:	movupd %xmm0,0x168f0(%rbx)
 2f6a2b2:	movupd %xmm0,0x17708(%rbx)
 2f6a2ba:	movupd %xmm0,0x176f8(%rbx)
 2f6a2c2:	movupd %xmm0,0x176e8(%rbx)
 2f6a2ca:	movupd %xmm0,0x176d8(%rbx)
 2f6a2d2:	movupd %xmm0,0x184f0(%rbx)
 2f6a2da:	movupd %xmm0,0x184e0(%rbx)
 2f6a2e2:	movupd %xmm0,0x184d0(%rbx)
 2f6a2ea:	movupd %xmm0,0x184c0(%rbx)
 2f6a2f2:	movupd %xmm0,0x192d8(%rbx)
 2f6a2fa:	movupd %xmm0,0x192c8(%rbx)
 2f6a302:	movupd %xmm0,0x192b8(%rbx)
 2f6a30a:	movupd %xmm0,0x192a8(%rbx)
 2f6a312:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a31a:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a322:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a32a:	movupd %xmm0,0x1a090(%rbx)
 2f6a332:	movupd %xmm0,0x1aea8(%rbx)
 2f6a33a:	movupd %xmm0,0x1ae98(%rbx)
 2f6a342:	movupd %xmm0,0x1ae88(%rbx)
 2f6a34a:	movupd %xmm0,0x1ae78(%rbx)
 2f6a352:	movupd %xmm0,0x1bc90(%rbx)
 2f6a35a:	movupd %xmm0,0x1bc80(%rbx)
 2f6a362:	movupd %xmm0,0x1bc70(%rbx)
 2f6a36a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a372:	jmp    2f6a3b2 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a374:	movzbl 0x1bfb2(%rbx),%edi
 2f6a37b:	jmp    2f6a3b2 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a37d:	mov    %rbx,%rdi
 2f6a380:	call   2f6ae90 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6a385:	movb   $0x1,0x1bfb0(%rbx)
 2f6a38c:	movzbl 0x1bfb3(%rbx),%eax
 2f6a393:	test   %eax,%eax
 2f6a395:	jne    2f69f57 <<standard_flanger::synth::Synthesizer>::generate_sample+0x37>
 2f6a39b:	movzbl 0x1bfb2(%rbx),%edi
 2f6a3a2:	cmp    0x1bda8(%rbx),%dil
 2f6a3a9:	je     2f6a3b2 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a3ab:	movb   $0x42,0x1bfb3(%rbx)
 2f6a3b2:	test   %dil,%dil
 2f6a3b5:	je     2f6a496 <<standard_flanger::synth::Synthesizer>::generate_sample+0x576>
 2f6a3bb:	mov    0x1bda8(%rbx),%rax
 2f6a3c2:	mov    %rax,0x30(%rsp)
 2f6a3c7:	movupd 0x1bd98(%rbx),%xmm0
 2f6a3cf:	movapd %xmm0,0x20(%rsp)
 2f6a3d5:	mov    %dil,0x30(%rsp)
 2f6a3da:	mov    0x1bdc0(%rbx),%rsi
 2f6a3e1:	cmp    $0x21,%rsi
 2f6a3e5:	jae    2f6a696 <<standard_flanger::synth::Synthesizer>::generate_sample+0x776>
 2f6a3eb:	test   %rsi,%rsi
 2f6a3ee:	je     2f6a54f <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a3f4:	mov    %dil,0x7(%rsp)
 2f6a3f9:	mov    %r14,0x8(%rsp)
 2f6a3fe:	imul   $0xde8,%rsi,%r15
 2f6a405:	lea    0x1bf88(%rbx),%r12
 2f6a40c:	xorpd  %xmm5,%xmm5
 2f6a410:	lea    0x40(%rsp),%r13
 2f6a415:	lea    0x20(%rsp),%rbp
 2f6a41a:	mov    %rbx,%r14
 2f6a41d:	xorpd  %xmm3,%xmm3
 2f6a421:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a430:	movapd %xmm3,0x10(%rsp)
 2f6a436:	movapd %xmm5,0x60(%rsp)
 2f6a43c:	movsd  0x1bdc8(%rbx),%xmm0
 2f6a444:	mov    %r13,%rdi
 2f6a447:	mov    %r14,%rsi
 2f6a44a:	lea    0x1bf18(%rbx),%rdx
 2f6a451:	mov    %r12,%rcx
 2f6a454:	mov    %rbp,%r8
 2f6a457:	call   2f634e0 <<standard_flanger::voice::Voice>::generate_distorted_sample>
 2f6a45c:	movapd 0x10(%rsp),%xmm3
 2f6a462:	movapd 0x60(%rsp),%xmm5
 2f6a468:	addpd  0x40(%rsp),%xmm3
 2f6a46e:	addpd  0x50(%rsp),%xmm5
 2f6a474:	add    $0xde8,%r14
 2f6a47b:	add    $0xfffffffffffff218,%r15
 2f6a482:	jne    2f6a430 <<standard_flanger::synth::Synthesizer>::generate_sample+0x510>
 2f6a484:	movapd %xmm3,%xmm0
 2f6a488:	unpckhpd %xmm3,%xmm0
 2f6a48c:	movq   %xmm0,%rax
 2f6a491:	jmp    2f6a52c <<standard_flanger::synth::Synthesizer>::generate_sample+0x60c>
 2f6a496:	mov    0x1bdc0(%rbx),%rsi
 2f6a49d:	cmp    $0x21,%rsi
 2f6a4a1:	jae    2f6a6aa <<standard_flanger::synth::Synthesizer>::generate_sample+0x78a>
 2f6a4a7:	test   %rsi,%rsi
 2f6a4aa:	je     2f6a54f <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a4b0:	mov    %dil,0x7(%rsp)
 2f6a4b5:	mov    %r14,0x8(%rsp)
 2f6a4ba:	imul   $0xde8,%rsi,%r13
 2f6a4c1:	lea    0x1bf18(%rbx),%r14
 2f6a4c8:	lea    0x1bf88(%rbx),%r15
 2f6a4cf:	xorpd  %xmm3,%xmm3
 2f6a4d3:	lea    0x40(%rsp),%r12
 2f6a4d8:	mov    %rbx,%rsi
 2f6a4db:	nopl   0x0(%rax,%rax,1)
 2f6a4e0:	movapd %xmm3,0x10(%rsp)
 2f6a4e6:	lea    0xde8(%rsi),%rbp
 2f6a4ed:	movsd  0x1bdc8(%rbx),%xmm0
 2f6a4f5:	mov    %r12,%rdi
 2f6a4f8:	mov    %r14,%rdx
 2f6a4fb:	mov    %r15,%rcx
 2f6a4fe:	call   2f5eeb0 <<standard_flanger::voice::Voice>::generate_sample>
 2f6a503:	movapd 0x10(%rsp),%xmm3
 2f6a509:	addpd  0x40(%rsp),%xmm3
 2f6a50f:	mov    %rbp,%rsi
 2f6a512:	add    $0xfffffffffffff218,%r13
 2f6a519:	jne    2f6a4e0 <<standard_flanger::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a51b:	movapd %xmm3,%xmm0
 2f6a51f:	unpckhpd %xmm3,%xmm0
 2f6a523:	movq   %xmm0,%rax
 2f6a528:	xorpd  %xmm5,%xmm5
 2f6a52c:	mov    0x8(%rsp),%r14
 2f6a531:	movzbl 0x7(%rsp),%edi
 2f6a536:	movzbl 0x1bfb3(%rbx),%ecx
 2f6a53d:	test   %cl,%cl
 2f6a53f:	je     2f6a564 <<standard_flanger::synth::Synthesizer>::generate_sample+0x644>
 2f6a541:	cmp    $0x20,%cl
 2f6a544:	ja     2f6a56e <<standard_flanger::synth::Synthesizer>::generate_sample+0x64e>
 2f6a546:	mov    $0x20,%dl
 2f6a548:	sub    %cl,%dl
 2f6a54a:	movzbl %dl,%edx
 2f6a54d:	jmp    2f6a57d <<standard_flanger::synth::Synthesizer>::generate_sample+0x65d>
 2f6a54f:	xorpd  %xmm5,%xmm5
 2f6a553:	xorpd  %xmm3,%xmm3
 2f6a557:	xor    %eax,%eax
 2f6a559:	movzbl 0x1bfb3(%rbx),%ecx
 2f6a560:	test   %cl,%cl
 2f6a562:	jne    2f6a541 <<standard_flanger::synth::Synthesizer>::generate_sample+0x621>
 2f6a564:	movsd  -0x2f63764(%rip),%xmm0        # 6e08 <__abi_tag+0x6b0c>
 2f6a56c:	jmp    2f6a58c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a56e:	xorpd  %xmm0,%xmm0
 2f6a572:	cmp    $0x23,%cl
 2f6a575:	jb     2f6a58c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a577:	lea    -0x23(%rcx),%edx
 2f6a57a:	movzbl %dl,%edx
 2f6a57d:	xorps  %xmm0,%xmm0
 2f6a580:	cvtsi2sd %edx,%xmm0
 2f6a584:	mulsd  -0x2f6358c(%rip),%xmm0        # 7000 <__abi_tag+0x6d04>
 2f6a58c:	xor    %edx,%edx
 2f6a58e:	sub    $0x1,%cl
 2f6a591:	movzbl %cl,%ecx
 2f6a594:	cmovb  %edx,%ecx
 2f6a597:	mov    %cl,0x1bfb3(%rbx)
 2f6a59d:	test   %dil,%dil
 2f6a5a0:	je     2f6a5ac <<standard_flanger::synth::Synthesizer>::generate_sample+0x68c>
 2f6a5a2:	movsd  0x1bda0(%rbx),%xmm1
 2f6a5aa:	jmp    2f6a5b0 <<standard_flanger::synth::Synthesizer>::generate_sample+0x690>
 2f6a5ac:	xorpd  %xmm1,%xmm1
 2f6a5b0:	movupd 0x1bf98(%rbx),%xmm2
 2f6a5b8:	movsd  %xmm3,0x1bf98(%rbx)
 2f6a5c0:	mov    %rax,0x1bfa0(%rbx)
 2f6a5c7:	movsd  0x1bf10(%rbx),%xmm6
 2f6a5cf:	movsd  0x1bfa8(%rbx),%xmm3
 2f6a5d7:	movsd  %xmm6,0x1bfa8(%rbx)
 2f6a5df:	cmpb   $0x0,0x1bd40(%rbx)
 2f6a5e6:	je     2f6a647 <<standard_flanger::synth::Synthesizer>::generate_sample+0x727>
 2f6a5e8:	movsd  -0x2f637e8(%rip),%xmm3        # 6e08 <__abi_tag+0x6b0c>
 2f6a5f0:	subsd  %xmm1,%xmm3
 2f6a5f4:	unpcklpd %xmm3,%xmm3
 2f6a5f8:	mulpd  %xmm2,%xmm3
 2f6a5fc:	unpcklpd %xmm1,%xmm1
 2f6a600:	mulpd  %xmm1,%xmm5
 2f6a604:	unpcklpd %xmm0,%xmm0
 2f6a608:	mulpd  %xmm5,%xmm0
 2f6a60c:	addpd  %xmm3,%xmm0
 2f6a610:	movapd %xmm0,0x20(%rsp)
 2f6a616:	add    $0x1bd00,%rbx
 2f6a61d:	lea    0x40(%rsp),%rdi
 2f6a622:	lea    0x20(%rsp),%rdx
 2f6a627:	mov    %rbx,%rsi
 2f6a62a:	movapd %xmm6,0x10(%rsp)
 2f6a630:	call   2f708c0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6a635:	movapd 0x10(%rsp),%xmm0
 2f6a63b:	unpcklpd %xmm0,%xmm0
 2f6a63f:	mulpd  0x40(%rsp),%xmm0
 2f6a645:	jmp    2f6a67f <<standard_flanger::synth::Synthesizer>::generate_sample+0x75f>
 2f6a647:	movsd  -0x2f63847(%rip),%xmm4        # 6e08 <__abi_tag+0x6b0c>
 2f6a64f:	subsd  %xmm1,%xmm4
 2f6a653:	unpcklpd %xmm3,%xmm3
 2f6a657:	mulpd  %xmm3,%xmm2
 2f6a65b:	unpcklpd %xmm6,%xmm6
 2f6a65f:	mulpd  %xmm6,%xmm5
 2f6a663:	unpcklpd %xmm4,%xmm4
 2f6a667:	mulpd  %xmm2,%xmm4
 2f6a66b:	unpcklpd %xmm1,%xmm1
 2f6a66f:	mulpd  %xmm5,%xmm1
 2f6a673:	unpcklpd %xmm0,%xmm0
 2f6a677:	mulpd  %xmm1,%xmm0
 2f6a67b:	addpd  %xmm4,%xmm0
 2f6a67f:	movupd %xmm0,(%r14)
 2f6a684:	mov    %r14,%rax
 2f6a687:	add    $0x78,%rsp
 2f6a68b:	pop    %rbx
 2f6a68c:	pop    %r12
 2f6a68e:	pop    %r13
 2f6a690:	pop    %r14
 2f6a692:	pop    %r15
 2f6a694:	pop    %rbp
 2f6a695:	ret
 2f6a696:	lea    0x4e2a3(%rip),%rcx        # 2fb8940 <__frame_dummy_init_array_entry+0x470>
 2f6a69d:	mov    $0x20,%edx
 2f6a6a2:	xor    %edi,%edi
 2f6a6a4:	call   *0x50bfe(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
 2f6a6aa:	lea    0x4e157(%rip),%rcx        # 2fb8808 <__frame_dummy_init_array_entry+0x338>
 2f6a6b1:	mov    $0x20,%edx
 2f6a6b6:	xor    %edi,%edi
 2f6a6b8:	call   *0x50bea(%rip)        # 2fbb2a8 <_DYNAMIC+0x330>
 2f6a6be:	int3
 2f6a6bf:	int3
