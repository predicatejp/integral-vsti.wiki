
@EXPERIMENT_ROOT@/round1/standard-after/standard-flanger:     file format elf64-x86-64


Disassembly of section .text:

0000000002f69fc0 <<standard_flanger::synth::Synthesizer>::generate_sample>:
 2f69fc0:	push   %rbp
 2f69fc1:	push   %r15
 2f69fc3:	push   %r14
 2f69fc5:	push   %r13
 2f69fc7:	push   %r12
 2f69fc9:	push   %rbx
 2f69fca:	sub    $0x78,%rsp
 2f69fce:	mov    %rdi,%r14
 2f69fd1:	mov    (%rsi),%rbx
 2f69fd4:	cmpb   $0x0,0x1bfb9(%rbx)
 2f69fdb:	jne    2f6a41d <<standard_flanger::synth::Synthesizer>::generate_sample+0x45d>
 2f69fe1:	movb   $0x1,0x1bfb8(%rbx)
 2f69fe8:	movzbl 0x1bfbb(%rbx),%eax
 2f69fef:	test   %eax,%eax
 2f69ff1:	je     2f6a43b <<standard_flanger::synth::Synthesizer>::generate_sample+0x47b>
 2f69ff7:	cmp    $0x22,%eax
 2f69ffa:	jne    2f6a414 <<standard_flanger::synth::Synthesizer>::generate_sample+0x454>
 2f6a000:	movzbl 0x1bdb0(%rbx),%edi
 2f6a007:	mov    %dil,0x1bfba(%rbx)
 2f6a00e:	xorpd  %xmm0,%xmm0
 2f6a012:	movupd %xmm0,0xd48(%rbx)
 2f6a01a:	movupd %xmm0,0xd58(%rbx)
 2f6a022:	movupd %xmm0,0xd68(%rbx)
 2f6a02a:	movupd %xmm0,0xd78(%rbx)
 2f6a032:	movupd %xmm0,0x1b30(%rbx)
 2f6a03a:	movupd %xmm0,0x1b40(%rbx)
 2f6a042:	movupd %xmm0,0x1b50(%rbx)
 2f6a04a:	movupd %xmm0,0x1b60(%rbx)
 2f6a052:	movupd %xmm0,0x2918(%rbx)
 2f6a05a:	movupd %xmm0,0x2928(%rbx)
 2f6a062:	movupd %xmm0,0x2938(%rbx)
 2f6a06a:	movupd %xmm0,0x2948(%rbx)
 2f6a072:	movupd %xmm0,0x3700(%rbx)
 2f6a07a:	movupd %xmm0,0x3710(%rbx)
 2f6a082:	movupd %xmm0,0x3720(%rbx)
 2f6a08a:	movupd %xmm0,0x3730(%rbx)
 2f6a092:	movupd %xmm0,0x4518(%rbx)
 2f6a09a:	movupd %xmm0,0x4508(%rbx)
 2f6a0a2:	movupd %xmm0,0x44f8(%rbx)
 2f6a0aa:	movupd %xmm0,0x44e8(%rbx)
 2f6a0b2:	movupd %xmm0,0x5300(%rbx)
 2f6a0ba:	movupd %xmm0,0x52f0(%rbx)
 2f6a0c2:	movupd %xmm0,0x52e0(%rbx)
 2f6a0ca:	movupd %xmm0,0x52d0(%rbx)
 2f6a0d2:	movupd %xmm0,0x60e8(%rbx)
 2f6a0da:	movupd %xmm0,0x60d8(%rbx)
 2f6a0e2:	movupd %xmm0,0x60c8(%rbx)
 2f6a0ea:	movupd %xmm0,0x60b8(%rbx)
 2f6a0f2:	movupd %xmm0,0x6ed0(%rbx)
 2f6a0fa:	movupd %xmm0,0x6ec0(%rbx)
 2f6a102:	movupd %xmm0,0x6eb0(%rbx)
 2f6a10a:	movupd %xmm0,0x6ea0(%rbx)
 2f6a112:	movupd %xmm0,0x7cb8(%rbx)
 2f6a11a:	movupd %xmm0,0x7ca8(%rbx)
 2f6a122:	movupd %xmm0,0x7c98(%rbx)
 2f6a12a:	movupd %xmm0,0x7c88(%rbx)
 2f6a132:	movupd %xmm0,0x8aa0(%rbx)
 2f6a13a:	movupd %xmm0,0x8a90(%rbx)
 2f6a142:	movupd %xmm0,0x8a80(%rbx)
 2f6a14a:	movupd %xmm0,0x8a70(%rbx)
 2f6a152:	movupd %xmm0,0x9888(%rbx)
 2f6a15a:	movupd %xmm0,0x9878(%rbx)
 2f6a162:	movupd %xmm0,0x9868(%rbx)
 2f6a16a:	movupd %xmm0,0x9858(%rbx)
 2f6a172:	movupd %xmm0,0xa670(%rbx)
 2f6a17a:	movupd %xmm0,0xa660(%rbx)
 2f6a182:	movupd %xmm0,0xa650(%rbx)
 2f6a18a:	movupd %xmm0,0xa640(%rbx)
 2f6a192:	movupd %xmm0,0xb458(%rbx)
 2f6a19a:	movupd %xmm0,0xb448(%rbx)
 2f6a1a2:	movupd %xmm0,0xb438(%rbx)
 2f6a1aa:	movupd %xmm0,0xb428(%rbx)
 2f6a1b2:	movupd %xmm0,0xc240(%rbx)
 2f6a1ba:	movupd %xmm0,0xc230(%rbx)
 2f6a1c2:	movupd %xmm0,0xc220(%rbx)
 2f6a1ca:	movupd %xmm0,0xc210(%rbx)
 2f6a1d2:	movupd %xmm0,0xd028(%rbx)
 2f6a1da:	movupd %xmm0,0xd018(%rbx)
 2f6a1e2:	movupd %xmm0,0xd008(%rbx)
 2f6a1ea:	movupd %xmm0,0xcff8(%rbx)
 2f6a1f2:	movupd %xmm0,0xde10(%rbx)
 2f6a1fa:	movupd %xmm0,0xde00(%rbx)
 2f6a202:	movupd %xmm0,0xddf0(%rbx)
 2f6a20a:	movupd %xmm0,0xdde0(%rbx)
 2f6a212:	movupd %xmm0,0xebf8(%rbx)
 2f6a21a:	movupd %xmm0,0xebe8(%rbx)
 2f6a222:	movupd %xmm0,0xebd8(%rbx)
 2f6a22a:	movupd %xmm0,0xebc8(%rbx)
 2f6a232:	movupd %xmm0,0xf9e0(%rbx)
 2f6a23a:	movupd %xmm0,0xf9d0(%rbx)
 2f6a242:	movupd %xmm0,0xf9c0(%rbx)
 2f6a24a:	movupd %xmm0,0xf9b0(%rbx)
 2f6a252:	movupd %xmm0,0x107c8(%rbx)
 2f6a25a:	movupd %xmm0,0x107b8(%rbx)
 2f6a262:	movupd %xmm0,0x107a8(%rbx)
 2f6a26a:	movupd %xmm0,0x10798(%rbx)
 2f6a272:	movupd %xmm0,0x115b0(%rbx)
 2f6a27a:	movupd %xmm0,0x115a0(%rbx)
 2f6a282:	movupd %xmm0,0x11590(%rbx)
 2f6a28a:	movupd %xmm0,0x11580(%rbx)
 2f6a292:	movupd %xmm0,0x12398(%rbx)
 2f6a29a:	movupd %xmm0,0x12388(%rbx)
 2f6a2a2:	movupd %xmm0,0x12378(%rbx)
 2f6a2aa:	movupd %xmm0,0x12368(%rbx)
 2f6a2b2:	movupd %xmm0,0x13180(%rbx)
 2f6a2ba:	movupd %xmm0,0x13170(%rbx)
 2f6a2c2:	movupd %xmm0,0x13160(%rbx)
 2f6a2ca:	movupd %xmm0,0x13150(%rbx)
 2f6a2d2:	movupd %xmm0,0x13f68(%rbx)
 2f6a2da:	movupd %xmm0,0x13f58(%rbx)
 2f6a2e2:	movupd %xmm0,0x13f48(%rbx)
 2f6a2ea:	movupd %xmm0,0x13f38(%rbx)
 2f6a2f2:	movupd %xmm0,0x14d50(%rbx)
 2f6a2fa:	movupd %xmm0,0x14d40(%rbx)
 2f6a302:	movupd %xmm0,0x14d30(%rbx)
 2f6a30a:	movupd %xmm0,0x14d20(%rbx)
 2f6a312:	movupd %xmm0,0x15b38(%rbx)
 2f6a31a:	movupd %xmm0,0x15b28(%rbx)
 2f6a322:	movupd %xmm0,0x15b18(%rbx)
 2f6a32a:	movupd %xmm0,0x15b08(%rbx)
 2f6a332:	movupd %xmm0,0x16920(%rbx)
 2f6a33a:	movupd %xmm0,0x16910(%rbx)
 2f6a342:	movupd %xmm0,0x16900(%rbx)
 2f6a34a:	movupd %xmm0,0x168f0(%rbx)
 2f6a352:	movupd %xmm0,0x17708(%rbx)
 2f6a35a:	movupd %xmm0,0x176f8(%rbx)
 2f6a362:	movupd %xmm0,0x176e8(%rbx)
 2f6a36a:	movupd %xmm0,0x176d8(%rbx)
 2f6a372:	movupd %xmm0,0x184f0(%rbx)
 2f6a37a:	movupd %xmm0,0x184e0(%rbx)
 2f6a382:	movupd %xmm0,0x184d0(%rbx)
 2f6a38a:	movupd %xmm0,0x184c0(%rbx)
 2f6a392:	movupd %xmm0,0x192d8(%rbx)
 2f6a39a:	movupd %xmm0,0x192c8(%rbx)
 2f6a3a2:	movupd %xmm0,0x192b8(%rbx)
 2f6a3aa:	movupd %xmm0,0x192a8(%rbx)
 2f6a3b2:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a3ba:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a3c2:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a3ca:	movupd %xmm0,0x1a090(%rbx)
 2f6a3d2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a3da:	movupd %xmm0,0x1ae98(%rbx)
 2f6a3e2:	movupd %xmm0,0x1ae88(%rbx)
 2f6a3ea:	movupd %xmm0,0x1ae78(%rbx)
 2f6a3f2:	movupd %xmm0,0x1bc90(%rbx)
 2f6a3fa:	movupd %xmm0,0x1bc80(%rbx)
 2f6a402:	movupd %xmm0,0x1bc70(%rbx)
 2f6a40a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a412:	jmp    2f6a452 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a414:	movzbl 0x1bfba(%rbx),%edi
 2f6a41b:	jmp    2f6a452 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a41d:	mov    %rbx,%rdi
 2f6a420:	call   2f6af30 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6a425:	movb   $0x1,0x1bfb8(%rbx)
 2f6a42c:	movzbl 0x1bfbb(%rbx),%eax
 2f6a433:	test   %eax,%eax
 2f6a435:	jne    2f69ff7 <<standard_flanger::synth::Synthesizer>::generate_sample+0x37>
 2f6a43b:	movzbl 0x1bfba(%rbx),%edi
 2f6a442:	cmp    0x1bdb0(%rbx),%dil
 2f6a449:	je     2f6a452 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a44b:	movb   $0x42,0x1bfbb(%rbx)
 2f6a452:	test   %dil,%dil
 2f6a455:	je     2f6a536 <<standard_flanger::synth::Synthesizer>::generate_sample+0x576>
 2f6a45b:	mov    0x1bdb0(%rbx),%rax
 2f6a462:	mov    %rax,0x30(%rsp)
 2f6a467:	movupd 0x1bda0(%rbx),%xmm0
 2f6a46f:	movapd %xmm0,0x20(%rsp)
 2f6a475:	mov    %dil,0x30(%rsp)
 2f6a47a:	mov    0x1bdc8(%rbx),%rsi
 2f6a481:	cmp    $0x21,%rsi
 2f6a485:	jae    2f6a736 <<standard_flanger::synth::Synthesizer>::generate_sample+0x776>
 2f6a48b:	test   %rsi,%rsi
 2f6a48e:	je     2f6a5ef <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a494:	mov    %dil,0x7(%rsp)
 2f6a499:	mov    %r14,0x8(%rsp)
 2f6a49e:	imul   $0xde8,%rsi,%r15
 2f6a4a5:	lea    0x1bf90(%rbx),%r12
 2f6a4ac:	xorpd  %xmm5,%xmm5
 2f6a4b0:	lea    0x40(%rsp),%r13
 2f6a4b5:	lea    0x20(%rsp),%rbp
 2f6a4ba:	mov    %rbx,%r14
 2f6a4bd:	xorpd  %xmm3,%xmm3
 2f6a4c1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a4d0:	movapd %xmm3,0x10(%rsp)
 2f6a4d6:	movapd %xmm5,0x60(%rsp)
 2f6a4dc:	movsd  0x1bdd0(%rbx),%xmm0
 2f6a4e4:	mov    %r13,%rdi
 2f6a4e7:	mov    %r14,%rsi
 2f6a4ea:	lea    0x1bf20(%rbx),%rdx
 2f6a4f1:	mov    %r12,%rcx
 2f6a4f4:	mov    %rbp,%r8
 2f6a4f7:	call   2f63520 <<standard_flanger::voice::Voice>::generate_distorted_sample>
 2f6a4fc:	movapd 0x10(%rsp),%xmm3
 2f6a502:	movapd 0x60(%rsp),%xmm5
 2f6a508:	addpd  0x40(%rsp),%xmm3
 2f6a50e:	addpd  0x50(%rsp),%xmm5
 2f6a514:	add    $0xde8,%r14
 2f6a51b:	add    $0xfffffffffffff218,%r15
 2f6a522:	jne    2f6a4d0 <<standard_flanger::synth::Synthesizer>::generate_sample+0x510>
 2f6a524:	movapd %xmm3,%xmm0
 2f6a528:	unpckhpd %xmm3,%xmm0
 2f6a52c:	movq   %xmm0,%rax
 2f6a531:	jmp    2f6a5cc <<standard_flanger::synth::Synthesizer>::generate_sample+0x60c>
 2f6a536:	mov    0x1bdc8(%rbx),%rsi
 2f6a53d:	cmp    $0x21,%rsi
 2f6a541:	jae    2f6a74a <<standard_flanger::synth::Synthesizer>::generate_sample+0x78a>
 2f6a547:	test   %rsi,%rsi
 2f6a54a:	je     2f6a5ef <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a550:	mov    %dil,0x7(%rsp)
 2f6a555:	mov    %r14,0x8(%rsp)
 2f6a55a:	imul   $0xde8,%rsi,%r13
 2f6a561:	lea    0x1bf20(%rbx),%r14
 2f6a568:	lea    0x1bf90(%rbx),%r15
 2f6a56f:	xorpd  %xmm3,%xmm3
 2f6a573:	lea    0x40(%rsp),%r12
 2f6a578:	mov    %rbx,%rsi
 2f6a57b:	nopl   0x0(%rax,%rax,1)
 2f6a580:	movapd %xmm3,0x10(%rsp)
 2f6a586:	lea    0xde8(%rsi),%rbp
 2f6a58d:	movsd  0x1bdd0(%rbx),%xmm0
 2f6a595:	mov    %r12,%rdi
 2f6a598:	mov    %r14,%rdx
 2f6a59b:	mov    %r15,%rcx
 2f6a59e:	call   2f5eef0 <<standard_flanger::voice::Voice>::generate_sample>
 2f6a5a3:	movapd 0x10(%rsp),%xmm3
 2f6a5a9:	addpd  0x40(%rsp),%xmm3
 2f6a5af:	mov    %rbp,%rsi
 2f6a5b2:	add    $0xfffffffffffff218,%r13
 2f6a5b9:	jne    2f6a580 <<standard_flanger::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a5bb:	movapd %xmm3,%xmm0
 2f6a5bf:	unpckhpd %xmm3,%xmm0
 2f6a5c3:	movq   %xmm0,%rax
 2f6a5c8:	xorpd  %xmm5,%xmm5
 2f6a5cc:	mov    0x8(%rsp),%r14
 2f6a5d1:	movzbl 0x7(%rsp),%edi
 2f6a5d6:	movzbl 0x1bfbb(%rbx),%ecx
 2f6a5dd:	test   %cl,%cl
 2f6a5df:	je     2f6a604 <<standard_flanger::synth::Synthesizer>::generate_sample+0x644>
 2f6a5e1:	cmp    $0x20,%cl
 2f6a5e4:	ja     2f6a60e <<standard_flanger::synth::Synthesizer>::generate_sample+0x64e>
 2f6a5e6:	mov    $0x20,%dl
 2f6a5e8:	sub    %cl,%dl
 2f6a5ea:	movzbl %dl,%edx
 2f6a5ed:	jmp    2f6a61d <<standard_flanger::synth::Synthesizer>::generate_sample+0x65d>
 2f6a5ef:	xorpd  %xmm5,%xmm5
 2f6a5f3:	xorpd  %xmm3,%xmm3
 2f6a5f7:	xor    %eax,%eax
 2f6a5f9:	movzbl 0x1bfbb(%rbx),%ecx
 2f6a600:	test   %cl,%cl
 2f6a602:	jne    2f6a5e1 <<standard_flanger::synth::Synthesizer>::generate_sample+0x621>
 2f6a604:	movsd  -0x2f637f4(%rip),%xmm0        # 6e18 <__abi_tag+0x6b1c>
 2f6a60c:	jmp    2f6a62c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a60e:	xorpd  %xmm0,%xmm0
 2f6a612:	cmp    $0x23,%cl
 2f6a615:	jb     2f6a62c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a617:	lea    -0x23(%rcx),%edx
 2f6a61a:	movzbl %dl,%edx
 2f6a61d:	xorps  %xmm0,%xmm0
 2f6a620:	cvtsi2sd %edx,%xmm0
 2f6a624:	mulsd  -0x2f6361c(%rip),%xmm0        # 7010 <__abi_tag+0x6d14>
 2f6a62c:	xor    %edx,%edx
 2f6a62e:	sub    $0x1,%cl
 2f6a631:	movzbl %cl,%ecx
 2f6a634:	cmovb  %edx,%ecx
 2f6a637:	mov    %cl,0x1bfbb(%rbx)
 2f6a63d:	test   %dil,%dil
 2f6a640:	je     2f6a64c <<standard_flanger::synth::Synthesizer>::generate_sample+0x68c>
 2f6a642:	movsd  0x1bda8(%rbx),%xmm1
 2f6a64a:	jmp    2f6a650 <<standard_flanger::synth::Synthesizer>::generate_sample+0x690>
 2f6a64c:	xorpd  %xmm1,%xmm1
 2f6a650:	movupd 0x1bfa0(%rbx),%xmm2
 2f6a658:	movsd  %xmm3,0x1bfa0(%rbx)
 2f6a660:	mov    %rax,0x1bfa8(%rbx)
 2f6a667:	movsd  0x1bf18(%rbx),%xmm6
 2f6a66f:	movsd  0x1bfb0(%rbx),%xmm3
 2f6a677:	movsd  %xmm6,0x1bfb0(%rbx)
 2f6a67f:	cmpb   $0x0,0x1bd40(%rbx)
 2f6a686:	je     2f6a6e7 <<standard_flanger::synth::Synthesizer>::generate_sample+0x727>
 2f6a688:	movsd  -0x2f63878(%rip),%xmm3        # 6e18 <__abi_tag+0x6b1c>
 2f6a690:	subsd  %xmm1,%xmm3
 2f6a694:	unpcklpd %xmm3,%xmm3
 2f6a698:	mulpd  %xmm2,%xmm3
 2f6a69c:	unpcklpd %xmm1,%xmm1
 2f6a6a0:	mulpd  %xmm1,%xmm5
 2f6a6a4:	unpcklpd %xmm0,%xmm0
 2f6a6a8:	mulpd  %xmm5,%xmm0
 2f6a6ac:	addpd  %xmm3,%xmm0
 2f6a6b0:	movapd %xmm0,0x20(%rsp)
 2f6a6b6:	add    $0x1bd00,%rbx
 2f6a6bd:	lea    0x40(%rsp),%rdi
 2f6a6c2:	lea    0x20(%rsp),%rdx
 2f6a6c7:	mov    %rbx,%rsi
 2f6a6ca:	movapd %xmm6,0x10(%rsp)
 2f6a6d0:	call   2f70960 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6a6d5:	movapd 0x10(%rsp),%xmm0
 2f6a6db:	unpcklpd %xmm0,%xmm0
 2f6a6df:	mulpd  0x40(%rsp),%xmm0
 2f6a6e5:	jmp    2f6a71f <<standard_flanger::synth::Synthesizer>::generate_sample+0x75f>
 2f6a6e7:	movsd  -0x2f638d7(%rip),%xmm4        # 6e18 <__abi_tag+0x6b1c>
 2f6a6ef:	subsd  %xmm1,%xmm4
 2f6a6f3:	unpcklpd %xmm3,%xmm3
 2f6a6f7:	mulpd  %xmm3,%xmm2
 2f6a6fb:	unpcklpd %xmm6,%xmm6
 2f6a6ff:	mulpd  %xmm6,%xmm5
 2f6a703:	unpcklpd %xmm4,%xmm4
 2f6a707:	mulpd  %xmm2,%xmm4
 2f6a70b:	unpcklpd %xmm1,%xmm1
 2f6a70f:	mulpd  %xmm5,%xmm1
 2f6a713:	unpcklpd %xmm0,%xmm0
 2f6a717:	mulpd  %xmm1,%xmm0
 2f6a71b:	addpd  %xmm4,%xmm0
 2f6a71f:	movupd %xmm0,(%r14)
 2f6a724:	mov    %r14,%rax
 2f6a727:	add    $0x78,%rsp
 2f6a72b:	pop    %rbx
 2f6a72c:	pop    %r12
 2f6a72e:	pop    %r13
 2f6a730:	pop    %r14
 2f6a732:	pop    %r15
 2f6a734:	pop    %rbp
 2f6a735:	ret
 2f6a736:	lea    0x4e2a3(%rip),%rcx        # 2fb89e0 <__frame_dummy_init_array_entry+0x470>
 2f6a73d:	mov    $0x20,%edx
 2f6a742:	xor    %edi,%edi
 2f6a744:	call   *0x50bfe(%rip)        # 2fbb348 <_DYNAMIC+0x330>
 2f6a74a:	lea    0x4e157(%rip),%rcx        # 2fb88a8 <__frame_dummy_init_array_entry+0x338>
 2f6a751:	mov    $0x20,%edx
 2f6a756:	xor    %edi,%edi
 2f6a758:	call   *0x50bea(%rip)        # 2fbb348 <_DYNAMIC+0x330>
