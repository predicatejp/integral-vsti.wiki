
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f69fe0 <<standard_flanger::synth::Synthesizer>::generate_sample>:
 2f69fe0:	push   %rbp
 2f69fe1:	push   %r15
 2f69fe3:	push   %r14
 2f69fe5:	push   %r13
 2f69fe7:	push   %r12
 2f69fe9:	push   %rbx
 2f69fea:	sub    $0x78,%rsp
 2f69fee:	mov    %rdi,%r14
 2f69ff1:	mov    (%rsi),%rbx
 2f69ff4:	cmpb   $0x0,0x1beeb(%rbx)
 2f69ffb:	jne    2f6a43d <<standard_flanger::synth::Synthesizer>::generate_sample+0x45d>
 2f6a001:	movb   $0x1,0x1beea(%rbx)
 2f6a008:	movzbl 0x1bee9(%rbx),%eax
 2f6a00f:	test   %eax,%eax
 2f6a011:	je     2f6a45b <<standard_flanger::synth::Synthesizer>::generate_sample+0x47b>
 2f6a017:	cmp    $0x22,%eax
 2f6a01a:	jne    2f6a434 <<standard_flanger::synth::Synthesizer>::generate_sample+0x454>
 2f6a020:	movzbl 0x1bf18(%rbx),%edi
 2f6a027:	mov    %dil,0x1bee8(%rbx)
 2f6a02e:	xorpd  %xmm0,%xmm0
 2f6a032:	movupd %xmm0,0xd48(%rbx)
 2f6a03a:	movupd %xmm0,0xd58(%rbx)
 2f6a042:	movupd %xmm0,0xd68(%rbx)
 2f6a04a:	movupd %xmm0,0xd78(%rbx)
 2f6a052:	movupd %xmm0,0x1b30(%rbx)
 2f6a05a:	movupd %xmm0,0x1b40(%rbx)
 2f6a062:	movupd %xmm0,0x1b50(%rbx)
 2f6a06a:	movupd %xmm0,0x1b60(%rbx)
 2f6a072:	movupd %xmm0,0x2918(%rbx)
 2f6a07a:	movupd %xmm0,0x2928(%rbx)
 2f6a082:	movupd %xmm0,0x2938(%rbx)
 2f6a08a:	movupd %xmm0,0x2948(%rbx)
 2f6a092:	movupd %xmm0,0x3700(%rbx)
 2f6a09a:	movupd %xmm0,0x3710(%rbx)
 2f6a0a2:	movupd %xmm0,0x3720(%rbx)
 2f6a0aa:	movupd %xmm0,0x3730(%rbx)
 2f6a0b2:	movupd %xmm0,0x4518(%rbx)
 2f6a0ba:	movupd %xmm0,0x4508(%rbx)
 2f6a0c2:	movupd %xmm0,0x44f8(%rbx)
 2f6a0ca:	movupd %xmm0,0x44e8(%rbx)
 2f6a0d2:	movupd %xmm0,0x5300(%rbx)
 2f6a0da:	movupd %xmm0,0x52f0(%rbx)
 2f6a0e2:	movupd %xmm0,0x52e0(%rbx)
 2f6a0ea:	movupd %xmm0,0x52d0(%rbx)
 2f6a0f2:	movupd %xmm0,0x60e8(%rbx)
 2f6a0fa:	movupd %xmm0,0x60d8(%rbx)
 2f6a102:	movupd %xmm0,0x60c8(%rbx)
 2f6a10a:	movupd %xmm0,0x60b8(%rbx)
 2f6a112:	movupd %xmm0,0x6ed0(%rbx)
 2f6a11a:	movupd %xmm0,0x6ec0(%rbx)
 2f6a122:	movupd %xmm0,0x6eb0(%rbx)
 2f6a12a:	movupd %xmm0,0x6ea0(%rbx)
 2f6a132:	movupd %xmm0,0x7cb8(%rbx)
 2f6a13a:	movupd %xmm0,0x7ca8(%rbx)
 2f6a142:	movupd %xmm0,0x7c98(%rbx)
 2f6a14a:	movupd %xmm0,0x7c88(%rbx)
 2f6a152:	movupd %xmm0,0x8aa0(%rbx)
 2f6a15a:	movupd %xmm0,0x8a90(%rbx)
 2f6a162:	movupd %xmm0,0x8a80(%rbx)
 2f6a16a:	movupd %xmm0,0x8a70(%rbx)
 2f6a172:	movupd %xmm0,0x9888(%rbx)
 2f6a17a:	movupd %xmm0,0x9878(%rbx)
 2f6a182:	movupd %xmm0,0x9868(%rbx)
 2f6a18a:	movupd %xmm0,0x9858(%rbx)
 2f6a192:	movupd %xmm0,0xa670(%rbx)
 2f6a19a:	movupd %xmm0,0xa660(%rbx)
 2f6a1a2:	movupd %xmm0,0xa650(%rbx)
 2f6a1aa:	movupd %xmm0,0xa640(%rbx)
 2f6a1b2:	movupd %xmm0,0xb458(%rbx)
 2f6a1ba:	movupd %xmm0,0xb448(%rbx)
 2f6a1c2:	movupd %xmm0,0xb438(%rbx)
 2f6a1ca:	movupd %xmm0,0xb428(%rbx)
 2f6a1d2:	movupd %xmm0,0xc240(%rbx)
 2f6a1da:	movupd %xmm0,0xc230(%rbx)
 2f6a1e2:	movupd %xmm0,0xc220(%rbx)
 2f6a1ea:	movupd %xmm0,0xc210(%rbx)
 2f6a1f2:	movupd %xmm0,0xd028(%rbx)
 2f6a1fa:	movupd %xmm0,0xd018(%rbx)
 2f6a202:	movupd %xmm0,0xd008(%rbx)
 2f6a20a:	movupd %xmm0,0xcff8(%rbx)
 2f6a212:	movupd %xmm0,0xde10(%rbx)
 2f6a21a:	movupd %xmm0,0xde00(%rbx)
 2f6a222:	movupd %xmm0,0xddf0(%rbx)
 2f6a22a:	movupd %xmm0,0xdde0(%rbx)
 2f6a232:	movupd %xmm0,0xebf8(%rbx)
 2f6a23a:	movupd %xmm0,0xebe8(%rbx)
 2f6a242:	movupd %xmm0,0xebd8(%rbx)
 2f6a24a:	movupd %xmm0,0xebc8(%rbx)
 2f6a252:	movupd %xmm0,0xf9e0(%rbx)
 2f6a25a:	movupd %xmm0,0xf9d0(%rbx)
 2f6a262:	movupd %xmm0,0xf9c0(%rbx)
 2f6a26a:	movupd %xmm0,0xf9b0(%rbx)
 2f6a272:	movupd %xmm0,0x107c8(%rbx)
 2f6a27a:	movupd %xmm0,0x107b8(%rbx)
 2f6a282:	movupd %xmm0,0x107a8(%rbx)
 2f6a28a:	movupd %xmm0,0x10798(%rbx)
 2f6a292:	movupd %xmm0,0x115b0(%rbx)
 2f6a29a:	movupd %xmm0,0x115a0(%rbx)
 2f6a2a2:	movupd %xmm0,0x11590(%rbx)
 2f6a2aa:	movupd %xmm0,0x11580(%rbx)
 2f6a2b2:	movupd %xmm0,0x12398(%rbx)
 2f6a2ba:	movupd %xmm0,0x12388(%rbx)
 2f6a2c2:	movupd %xmm0,0x12378(%rbx)
 2f6a2ca:	movupd %xmm0,0x12368(%rbx)
 2f6a2d2:	movupd %xmm0,0x13180(%rbx)
 2f6a2da:	movupd %xmm0,0x13170(%rbx)
 2f6a2e2:	movupd %xmm0,0x13160(%rbx)
 2f6a2ea:	movupd %xmm0,0x13150(%rbx)
 2f6a2f2:	movupd %xmm0,0x13f68(%rbx)
 2f6a2fa:	movupd %xmm0,0x13f58(%rbx)
 2f6a302:	movupd %xmm0,0x13f48(%rbx)
 2f6a30a:	movupd %xmm0,0x13f38(%rbx)
 2f6a312:	movupd %xmm0,0x14d50(%rbx)
 2f6a31a:	movupd %xmm0,0x14d40(%rbx)
 2f6a322:	movupd %xmm0,0x14d30(%rbx)
 2f6a32a:	movupd %xmm0,0x14d20(%rbx)
 2f6a332:	movupd %xmm0,0x15b38(%rbx)
 2f6a33a:	movupd %xmm0,0x15b28(%rbx)
 2f6a342:	movupd %xmm0,0x15b18(%rbx)
 2f6a34a:	movupd %xmm0,0x15b08(%rbx)
 2f6a352:	movupd %xmm0,0x16920(%rbx)
 2f6a35a:	movupd %xmm0,0x16910(%rbx)
 2f6a362:	movupd %xmm0,0x16900(%rbx)
 2f6a36a:	movupd %xmm0,0x168f0(%rbx)
 2f6a372:	movupd %xmm0,0x17708(%rbx)
 2f6a37a:	movupd %xmm0,0x176f8(%rbx)
 2f6a382:	movupd %xmm0,0x176e8(%rbx)
 2f6a38a:	movupd %xmm0,0x176d8(%rbx)
 2f6a392:	movupd %xmm0,0x184f0(%rbx)
 2f6a39a:	movupd %xmm0,0x184e0(%rbx)
 2f6a3a2:	movupd %xmm0,0x184d0(%rbx)
 2f6a3aa:	movupd %xmm0,0x184c0(%rbx)
 2f6a3b2:	movupd %xmm0,0x192d8(%rbx)
 2f6a3ba:	movupd %xmm0,0x192c8(%rbx)
 2f6a3c2:	movupd %xmm0,0x192b8(%rbx)
 2f6a3ca:	movupd %xmm0,0x192a8(%rbx)
 2f6a3d2:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a3da:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a3e2:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a3ea:	movupd %xmm0,0x1a090(%rbx)
 2f6a3f2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a3fa:	movupd %xmm0,0x1ae98(%rbx)
 2f6a402:	movupd %xmm0,0x1ae88(%rbx)
 2f6a40a:	movupd %xmm0,0x1ae78(%rbx)
 2f6a412:	movupd %xmm0,0x1bc90(%rbx)
 2f6a41a:	movupd %xmm0,0x1bc80(%rbx)
 2f6a422:	movupd %xmm0,0x1bc70(%rbx)
 2f6a42a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a432:	jmp    2f6a472 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a434:	movzbl 0x1bee8(%rbx),%edi
 2f6a43b:	jmp    2f6a472 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a43d:	mov    %rbx,%rdi
 2f6a440:	call   2f6af50 <<standard_flanger::synth::Synthesizer>::update_unused_sample>
 2f6a445:	movb   $0x1,0x1beea(%rbx)
 2f6a44c:	movzbl 0x1bee9(%rbx),%eax
 2f6a453:	test   %eax,%eax
 2f6a455:	jne    2f6a017 <<standard_flanger::synth::Synthesizer>::generate_sample+0x37>
 2f6a45b:	movzbl 0x1bee8(%rbx),%edi
 2f6a462:	cmp    0x1bf18(%rbx),%dil
 2f6a469:	je     2f6a472 <<standard_flanger::synth::Synthesizer>::generate_sample+0x492>
 2f6a46b:	movb   $0x42,0x1bee9(%rbx)
 2f6a472:	test   %dil,%dil
 2f6a475:	je     2f6a556 <<standard_flanger::synth::Synthesizer>::generate_sample+0x576>
 2f6a47b:	mov    0x1bf18(%rbx),%rax
 2f6a482:	mov    %rax,0x30(%rsp)
 2f6a487:	movupd 0x1bf08(%rbx),%xmm0
 2f6a48f:	movapd %xmm0,0x20(%rsp)
 2f6a495:	mov    %dil,0x30(%rsp)
 2f6a49a:	mov    0x1bd10(%rbx),%rsi
 2f6a4a1:	cmp    $0x21,%rsi
 2f6a4a5:	jae    2f6a756 <<standard_flanger::synth::Synthesizer>::generate_sample+0x776>
 2f6a4ab:	test   %rsi,%rsi
 2f6a4ae:	je     2f6a60f <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a4b4:	mov    %dil,0x7(%rsp)
 2f6a4b9:	mov    %r14,0x8(%rsp)
 2f6a4be:	imul   $0xde8,%rsi,%r15
 2f6a4c5:	lea    0x1bed8(%rbx),%r12
 2f6a4cc:	xorpd  %xmm5,%xmm5
 2f6a4d0:	lea    0x40(%rsp),%r13
 2f6a4d5:	lea    0x20(%rsp),%rbp
 2f6a4da:	mov    %rbx,%r14
 2f6a4dd:	xorpd  %xmm3,%xmm3
 2f6a4e1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a4f0:	movapd %xmm3,0x10(%rsp)
 2f6a4f6:	movapd %xmm5,0x60(%rsp)
 2f6a4fc:	movsd  0x1bd18(%rbx),%xmm0
 2f6a504:	mov    %r13,%rdi
 2f6a507:	mov    %r14,%rsi
 2f6a50a:	lea    0x1be68(%rbx),%rdx
 2f6a511:	mov    %r12,%rcx
 2f6a514:	mov    %rbp,%r8
 2f6a517:	call   2f63540 <<standard_flanger::voice::Voice>::generate_distorted_sample>
 2f6a51c:	movapd 0x10(%rsp),%xmm3
 2f6a522:	movapd 0x60(%rsp),%xmm5
 2f6a528:	addpd  0x40(%rsp),%xmm3
 2f6a52e:	addpd  0x50(%rsp),%xmm5
 2f6a534:	add    $0xde8,%r14
 2f6a53b:	add    $0xfffffffffffff218,%r15
 2f6a542:	jne    2f6a4f0 <<standard_flanger::synth::Synthesizer>::generate_sample+0x510>
 2f6a544:	movapd %xmm3,%xmm0
 2f6a548:	unpckhpd %xmm3,%xmm0
 2f6a54c:	movq   %xmm0,%rax
 2f6a551:	jmp    2f6a5ec <<standard_flanger::synth::Synthesizer>::generate_sample+0x60c>
 2f6a556:	mov    0x1bd10(%rbx),%rsi
 2f6a55d:	cmp    $0x21,%rsi
 2f6a561:	jae    2f6a76a <<standard_flanger::synth::Synthesizer>::generate_sample+0x78a>
 2f6a567:	test   %rsi,%rsi
 2f6a56a:	je     2f6a60f <<standard_flanger::synth::Synthesizer>::generate_sample+0x62f>
 2f6a570:	mov    %dil,0x7(%rsp)
 2f6a575:	mov    %r14,0x8(%rsp)
 2f6a57a:	imul   $0xde8,%rsi,%r13
 2f6a581:	lea    0x1be68(%rbx),%r14
 2f6a588:	lea    0x1bed8(%rbx),%r15
 2f6a58f:	xorpd  %xmm3,%xmm3
 2f6a593:	lea    0x40(%rsp),%r12
 2f6a598:	mov    %rbx,%rsi
 2f6a59b:	nopl   0x0(%rax,%rax,1)
 2f6a5a0:	movapd %xmm3,0x10(%rsp)
 2f6a5a6:	lea    0xde8(%rsi),%rbp
 2f6a5ad:	movsd  0x1bd18(%rbx),%xmm0
 2f6a5b5:	mov    %r12,%rdi
 2f6a5b8:	mov    %r14,%rdx
 2f6a5bb:	mov    %r15,%rcx
 2f6a5be:	call   2f5ef10 <<standard_flanger::voice::Voice>::generate_sample>
 2f6a5c3:	movapd 0x10(%rsp),%xmm3
 2f6a5c9:	addpd  0x40(%rsp),%xmm3
 2f6a5cf:	mov    %rbp,%rsi
 2f6a5d2:	add    $0xfffffffffffff218,%r13
 2f6a5d9:	jne    2f6a5a0 <<standard_flanger::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a5db:	movapd %xmm3,%xmm0
 2f6a5df:	unpckhpd %xmm3,%xmm0
 2f6a5e3:	movq   %xmm0,%rax
 2f6a5e8:	xorpd  %xmm5,%xmm5
 2f6a5ec:	mov    0x8(%rsp),%r14
 2f6a5f1:	movzbl 0x7(%rsp),%edi
 2f6a5f6:	movzbl 0x1bee9(%rbx),%ecx
 2f6a5fd:	test   %cl,%cl
 2f6a5ff:	je     2f6a624 <<standard_flanger::synth::Synthesizer>::generate_sample+0x644>
 2f6a601:	cmp    $0x20,%cl
 2f6a604:	ja     2f6a62e <<standard_flanger::synth::Synthesizer>::generate_sample+0x64e>
 2f6a606:	mov    $0x20,%dl
 2f6a608:	sub    %cl,%dl
 2f6a60a:	movzbl %dl,%edx
 2f6a60d:	jmp    2f6a63d <<standard_flanger::synth::Synthesizer>::generate_sample+0x65d>
 2f6a60f:	xorpd  %xmm5,%xmm5
 2f6a613:	xorpd  %xmm3,%xmm3
 2f6a617:	xor    %eax,%eax
 2f6a619:	movzbl 0x1bee9(%rbx),%ecx
 2f6a620:	test   %cl,%cl
 2f6a622:	jne    2f6a601 <<standard_flanger::synth::Synthesizer>::generate_sample+0x621>
 2f6a624:	movsd  -0x2f63814(%rip),%xmm0        # 6e18 <__abi_tag+0x6b1c>
 2f6a62c:	jmp    2f6a64c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a62e:	xorpd  %xmm0,%xmm0
 2f6a632:	cmp    $0x23,%cl
 2f6a635:	jb     2f6a64c <<standard_flanger::synth::Synthesizer>::generate_sample+0x66c>
 2f6a637:	lea    -0x23(%rcx),%edx
 2f6a63a:	movzbl %dl,%edx
 2f6a63d:	xorps  %xmm0,%xmm0
 2f6a640:	cvtsi2sd %edx,%xmm0
 2f6a644:	mulsd  -0x2f6363c(%rip),%xmm0        # 7010 <__abi_tag+0x6d14>
 2f6a64c:	xor    %edx,%edx
 2f6a64e:	sub    $0x1,%cl
 2f6a651:	movzbl %cl,%ecx
 2f6a654:	cmovb  %edx,%ecx
 2f6a657:	mov    %cl,0x1bee9(%rbx)
 2f6a65d:	test   %dil,%dil
 2f6a660:	je     2f6a66c <<standard_flanger::synth::Synthesizer>::generate_sample+0x68c>
 2f6a662:	movsd  0x1bf10(%rbx),%xmm1
 2f6a66a:	jmp    2f6a670 <<standard_flanger::synth::Synthesizer>::generate_sample+0x690>
 2f6a66c:	xorpd  %xmm1,%xmm1
 2f6a670:	movapd 0x1bef0(%rbx),%xmm2
 2f6a678:	movsd  %xmm3,0x1bef0(%rbx)
 2f6a680:	mov    %rax,0x1bef8(%rbx)
 2f6a687:	movsd  0x1be60(%rbx),%xmm6
 2f6a68f:	movsd  0x1bf00(%rbx),%xmm3
 2f6a697:	movsd  %xmm6,0x1bf00(%rbx)
 2f6a69f:	cmpb   $0x0,0x1bf60(%rbx)
 2f6a6a6:	je     2f6a707 <<standard_flanger::synth::Synthesizer>::generate_sample+0x727>
 2f6a6a8:	movsd  -0x2f63898(%rip),%xmm3        # 6e18 <__abi_tag+0x6b1c>
 2f6a6b0:	subsd  %xmm1,%xmm3
 2f6a6b4:	unpcklpd %xmm3,%xmm3
 2f6a6b8:	mulpd  %xmm2,%xmm3
 2f6a6bc:	unpcklpd %xmm1,%xmm1
 2f6a6c0:	mulpd  %xmm1,%xmm5
 2f6a6c4:	unpcklpd %xmm0,%xmm0
 2f6a6c8:	mulpd  %xmm5,%xmm0
 2f6a6cc:	addpd  %xmm3,%xmm0
 2f6a6d0:	movapd %xmm0,0x20(%rsp)
 2f6a6d6:	add    $0x1bf20,%rbx
 2f6a6dd:	lea    0x40(%rsp),%rdi
 2f6a6e2:	lea    0x20(%rsp),%rdx
 2f6a6e7:	mov    %rbx,%rsi
 2f6a6ea:	movapd %xmm6,0x10(%rsp)
 2f6a6f0:	call   2f709e0 <<standard_flanger::flanger::Flanger>::process_sample>
 2f6a6f5:	movapd 0x10(%rsp),%xmm0
 2f6a6fb:	unpcklpd %xmm0,%xmm0
 2f6a6ff:	mulpd  0x40(%rsp),%xmm0
 2f6a705:	jmp    2f6a73f <<standard_flanger::synth::Synthesizer>::generate_sample+0x75f>
 2f6a707:	movsd  -0x2f638f7(%rip),%xmm4        # 6e18 <__abi_tag+0x6b1c>
 2f6a70f:	subsd  %xmm1,%xmm4
 2f6a713:	unpcklpd %xmm3,%xmm3
 2f6a717:	mulpd  %xmm3,%xmm2
 2f6a71b:	unpcklpd %xmm6,%xmm6
 2f6a71f:	mulpd  %xmm6,%xmm5
 2f6a723:	unpcklpd %xmm4,%xmm4
 2f6a727:	mulpd  %xmm2,%xmm4
 2f6a72b:	unpcklpd %xmm1,%xmm1
 2f6a72f:	mulpd  %xmm5,%xmm1
 2f6a733:	unpcklpd %xmm0,%xmm0
 2f6a737:	mulpd  %xmm1,%xmm0
 2f6a73b:	addpd  %xmm4,%xmm0
 2f6a73f:	movupd %xmm0,(%r14)
 2f6a744:	mov    %r14,%rax
 2f6a747:	add    $0x78,%rsp
 2f6a74b:	pop    %rbx
 2f6a74c:	pop    %r12
 2f6a74e:	pop    %r13
 2f6a750:	pop    %r14
 2f6a752:	pop    %r15
 2f6a754:	pop    %rbp
 2f6a755:	ret
 2f6a756:	lea    0x4e303(%rip),%rcx        # 2fb8a60 <__frame_dummy_init_array_entry+0x470>
 2f6a75d:	mov    $0x20,%edx
 2f6a762:	xor    %edi,%edi
 2f6a764:	call   *0x50c5e(%rip)        # 2fbb3c8 <_DYNAMIC+0x330>
 2f6a76a:	lea    0x4e1b7(%rip),%rcx        # 2fb8928 <__frame_dummy_init_array_entry+0x338>
 2f6a771:	mov    $0x20,%edx
 2f6a776:	xor    %edi,%edi
 2f6a778:	call   *0x50c4a(%rip)        # 2fbb3c8 <_DYNAMIC+0x330>
