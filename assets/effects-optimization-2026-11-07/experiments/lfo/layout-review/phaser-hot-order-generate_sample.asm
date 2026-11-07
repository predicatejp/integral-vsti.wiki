
@EXPERIMENT_ROOT@/experiments/layout/hot-order/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a190 <<standard_phaser::synth::Synthesizer>::generate_sample>:
 2f6a190:	push   %rbp
 2f6a191:	push   %r15
 2f6a193:	push   %r14
 2f6a195:	push   %r13
 2f6a197:	push   %r12
 2f6a199:	push   %rbx
 2f6a19a:	sub    $0x78,%rsp
 2f6a19e:	mov    %rdi,%r14
 2f6a1a1:	mov    (%rsi),%rbx
 2f6a1a4:	cmpb   $0x0,0x1beeb(%rbx)
 2f6a1ab:	jne    2f6a5ed <<standard_phaser::synth::Synthesizer>::generate_sample+0x45d>
 2f6a1b1:	movb   $0x1,0x1beea(%rbx)
 2f6a1b8:	movzbl 0x1bee9(%rbx),%eax
 2f6a1bf:	test   %eax,%eax
 2f6a1c1:	je     2f6a60b <<standard_phaser::synth::Synthesizer>::generate_sample+0x47b>
 2f6a1c7:	cmp    $0x22,%eax
 2f6a1ca:	jne    2f6a5e4 <<standard_phaser::synth::Synthesizer>::generate_sample+0x454>
 2f6a1d0:	movzbl 0x1bf18(%rbx),%edi
 2f6a1d7:	mov    %dil,0x1bee8(%rbx)
 2f6a1de:	xorpd  %xmm0,%xmm0
 2f6a1e2:	movupd %xmm0,0xd48(%rbx)
 2f6a1ea:	movupd %xmm0,0xd58(%rbx)
 2f6a1f2:	movupd %xmm0,0xd68(%rbx)
 2f6a1fa:	movupd %xmm0,0xd78(%rbx)
 2f6a202:	movupd %xmm0,0x1b30(%rbx)
 2f6a20a:	movupd %xmm0,0x1b40(%rbx)
 2f6a212:	movupd %xmm0,0x1b50(%rbx)
 2f6a21a:	movupd %xmm0,0x1b60(%rbx)
 2f6a222:	movupd %xmm0,0x2918(%rbx)
 2f6a22a:	movupd %xmm0,0x2928(%rbx)
 2f6a232:	movupd %xmm0,0x2938(%rbx)
 2f6a23a:	movupd %xmm0,0x2948(%rbx)
 2f6a242:	movupd %xmm0,0x3700(%rbx)
 2f6a24a:	movupd %xmm0,0x3710(%rbx)
 2f6a252:	movupd %xmm0,0x3720(%rbx)
 2f6a25a:	movupd %xmm0,0x3730(%rbx)
 2f6a262:	movupd %xmm0,0x4518(%rbx)
 2f6a26a:	movupd %xmm0,0x4508(%rbx)
 2f6a272:	movupd %xmm0,0x44f8(%rbx)
 2f6a27a:	movupd %xmm0,0x44e8(%rbx)
 2f6a282:	movupd %xmm0,0x5300(%rbx)
 2f6a28a:	movupd %xmm0,0x52f0(%rbx)
 2f6a292:	movupd %xmm0,0x52e0(%rbx)
 2f6a29a:	movupd %xmm0,0x52d0(%rbx)
 2f6a2a2:	movupd %xmm0,0x60e8(%rbx)
 2f6a2aa:	movupd %xmm0,0x60d8(%rbx)
 2f6a2b2:	movupd %xmm0,0x60c8(%rbx)
 2f6a2ba:	movupd %xmm0,0x60b8(%rbx)
 2f6a2c2:	movupd %xmm0,0x6ed0(%rbx)
 2f6a2ca:	movupd %xmm0,0x6ec0(%rbx)
 2f6a2d2:	movupd %xmm0,0x6eb0(%rbx)
 2f6a2da:	movupd %xmm0,0x6ea0(%rbx)
 2f6a2e2:	movupd %xmm0,0x7cb8(%rbx)
 2f6a2ea:	movupd %xmm0,0x7ca8(%rbx)
 2f6a2f2:	movupd %xmm0,0x7c98(%rbx)
 2f6a2fa:	movupd %xmm0,0x7c88(%rbx)
 2f6a302:	movupd %xmm0,0x8aa0(%rbx)
 2f6a30a:	movupd %xmm0,0x8a90(%rbx)
 2f6a312:	movupd %xmm0,0x8a80(%rbx)
 2f6a31a:	movupd %xmm0,0x8a70(%rbx)
 2f6a322:	movupd %xmm0,0x9888(%rbx)
 2f6a32a:	movupd %xmm0,0x9878(%rbx)
 2f6a332:	movupd %xmm0,0x9868(%rbx)
 2f6a33a:	movupd %xmm0,0x9858(%rbx)
 2f6a342:	movupd %xmm0,0xa670(%rbx)
 2f6a34a:	movupd %xmm0,0xa660(%rbx)
 2f6a352:	movupd %xmm0,0xa650(%rbx)
 2f6a35a:	movupd %xmm0,0xa640(%rbx)
 2f6a362:	movupd %xmm0,0xb458(%rbx)
 2f6a36a:	movupd %xmm0,0xb448(%rbx)
 2f6a372:	movupd %xmm0,0xb438(%rbx)
 2f6a37a:	movupd %xmm0,0xb428(%rbx)
 2f6a382:	movupd %xmm0,0xc240(%rbx)
 2f6a38a:	movupd %xmm0,0xc230(%rbx)
 2f6a392:	movupd %xmm0,0xc220(%rbx)
 2f6a39a:	movupd %xmm0,0xc210(%rbx)
 2f6a3a2:	movupd %xmm0,0xd028(%rbx)
 2f6a3aa:	movupd %xmm0,0xd018(%rbx)
 2f6a3b2:	movupd %xmm0,0xd008(%rbx)
 2f6a3ba:	movupd %xmm0,0xcff8(%rbx)
 2f6a3c2:	movupd %xmm0,0xde10(%rbx)
 2f6a3ca:	movupd %xmm0,0xde00(%rbx)
 2f6a3d2:	movupd %xmm0,0xddf0(%rbx)
 2f6a3da:	movupd %xmm0,0xdde0(%rbx)
 2f6a3e2:	movupd %xmm0,0xebf8(%rbx)
 2f6a3ea:	movupd %xmm0,0xebe8(%rbx)
 2f6a3f2:	movupd %xmm0,0xebd8(%rbx)
 2f6a3fa:	movupd %xmm0,0xebc8(%rbx)
 2f6a402:	movupd %xmm0,0xf9e0(%rbx)
 2f6a40a:	movupd %xmm0,0xf9d0(%rbx)
 2f6a412:	movupd %xmm0,0xf9c0(%rbx)
 2f6a41a:	movupd %xmm0,0xf9b0(%rbx)
 2f6a422:	movupd %xmm0,0x107c8(%rbx)
 2f6a42a:	movupd %xmm0,0x107b8(%rbx)
 2f6a432:	movupd %xmm0,0x107a8(%rbx)
 2f6a43a:	movupd %xmm0,0x10798(%rbx)
 2f6a442:	movupd %xmm0,0x115b0(%rbx)
 2f6a44a:	movupd %xmm0,0x115a0(%rbx)
 2f6a452:	movupd %xmm0,0x11590(%rbx)
 2f6a45a:	movupd %xmm0,0x11580(%rbx)
 2f6a462:	movupd %xmm0,0x12398(%rbx)
 2f6a46a:	movupd %xmm0,0x12388(%rbx)
 2f6a472:	movupd %xmm0,0x12378(%rbx)
 2f6a47a:	movupd %xmm0,0x12368(%rbx)
 2f6a482:	movupd %xmm0,0x13180(%rbx)
 2f6a48a:	movupd %xmm0,0x13170(%rbx)
 2f6a492:	movupd %xmm0,0x13160(%rbx)
 2f6a49a:	movupd %xmm0,0x13150(%rbx)
 2f6a4a2:	movupd %xmm0,0x13f68(%rbx)
 2f6a4aa:	movupd %xmm0,0x13f58(%rbx)
 2f6a4b2:	movupd %xmm0,0x13f48(%rbx)
 2f6a4ba:	movupd %xmm0,0x13f38(%rbx)
 2f6a4c2:	movupd %xmm0,0x14d50(%rbx)
 2f6a4ca:	movupd %xmm0,0x14d40(%rbx)
 2f6a4d2:	movupd %xmm0,0x14d30(%rbx)
 2f6a4da:	movupd %xmm0,0x14d20(%rbx)
 2f6a4e2:	movupd %xmm0,0x15b38(%rbx)
 2f6a4ea:	movupd %xmm0,0x15b28(%rbx)
 2f6a4f2:	movupd %xmm0,0x15b18(%rbx)
 2f6a4fa:	movupd %xmm0,0x15b08(%rbx)
 2f6a502:	movupd %xmm0,0x16920(%rbx)
 2f6a50a:	movupd %xmm0,0x16910(%rbx)
 2f6a512:	movupd %xmm0,0x16900(%rbx)
 2f6a51a:	movupd %xmm0,0x168f0(%rbx)
 2f6a522:	movupd %xmm0,0x17708(%rbx)
 2f6a52a:	movupd %xmm0,0x176f8(%rbx)
 2f6a532:	movupd %xmm0,0x176e8(%rbx)
 2f6a53a:	movupd %xmm0,0x176d8(%rbx)
 2f6a542:	movupd %xmm0,0x184f0(%rbx)
 2f6a54a:	movupd %xmm0,0x184e0(%rbx)
 2f6a552:	movupd %xmm0,0x184d0(%rbx)
 2f6a55a:	movupd %xmm0,0x184c0(%rbx)
 2f6a562:	movupd %xmm0,0x192d8(%rbx)
 2f6a56a:	movupd %xmm0,0x192c8(%rbx)
 2f6a572:	movupd %xmm0,0x192b8(%rbx)
 2f6a57a:	movupd %xmm0,0x192a8(%rbx)
 2f6a582:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a58a:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a592:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a59a:	movupd %xmm0,0x1a090(%rbx)
 2f6a5a2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a5aa:	movupd %xmm0,0x1ae98(%rbx)
 2f6a5b2:	movupd %xmm0,0x1ae88(%rbx)
 2f6a5ba:	movupd %xmm0,0x1ae78(%rbx)
 2f6a5c2:	movupd %xmm0,0x1bc90(%rbx)
 2f6a5ca:	movupd %xmm0,0x1bc80(%rbx)
 2f6a5d2:	movupd %xmm0,0x1bc70(%rbx)
 2f6a5da:	movupd %xmm0,0x1bc60(%rbx)
 2f6a5e2:	jmp    2f6a622 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a5e4:	movzbl 0x1bee8(%rbx),%edi
 2f6a5eb:	jmp    2f6a622 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a5ed:	mov    %rbx,%rdi
 2f6a5f0:	call   2f6b100 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6a5f5:	movb   $0x1,0x1beea(%rbx)
 2f6a5fc:	movzbl 0x1bee9(%rbx),%eax
 2f6a603:	test   %eax,%eax
 2f6a605:	jne    2f6a1c7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x37>
 2f6a60b:	movzbl 0x1bee8(%rbx),%edi
 2f6a612:	cmp    0x1bf18(%rbx),%dil
 2f6a619:	je     2f6a622 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a61b:	movb   $0x42,0x1bee9(%rbx)
 2f6a622:	test   %dil,%dil
 2f6a625:	je     2f6a706 <<standard_phaser::synth::Synthesizer>::generate_sample+0x576>
 2f6a62b:	mov    0x1bf18(%rbx),%rax
 2f6a632:	mov    %rax,0x30(%rsp)
 2f6a637:	movupd 0x1bf08(%rbx),%xmm0
 2f6a63f:	movapd %xmm0,0x20(%rsp)
 2f6a645:	mov    %dil,0x30(%rsp)
 2f6a64a:	mov    0x1bd10(%rbx),%rsi
 2f6a651:	cmp    $0x21,%rsi
 2f6a655:	jae    2f6a906 <<standard_phaser::synth::Synthesizer>::generate_sample+0x776>
 2f6a65b:	test   %rsi,%rsi
 2f6a65e:	je     2f6a7bf <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a664:	mov    %dil,0x7(%rsp)
 2f6a669:	mov    %r14,0x8(%rsp)
 2f6a66e:	imul   $0xde8,%rsi,%r15
 2f6a675:	lea    0x1bed8(%rbx),%r12
 2f6a67c:	xorpd  %xmm5,%xmm5
 2f6a680:	lea    0x40(%rsp),%r13
 2f6a685:	lea    0x20(%rsp),%rbp
 2f6a68a:	mov    %rbx,%r14
 2f6a68d:	xorpd  %xmm3,%xmm3
 2f6a691:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a6a0:	movapd %xmm3,0x10(%rsp)
 2f6a6a6:	movapd %xmm5,0x60(%rsp)
 2f6a6ac:	movsd  0x1bd18(%rbx),%xmm0
 2f6a6b4:	mov    %r13,%rdi
 2f6a6b7:	mov    %r14,%rsi
 2f6a6ba:	lea    0x1be68(%rbx),%rdx
 2f6a6c1:	mov    %r12,%rcx
 2f6a6c4:	mov    %rbp,%r8
 2f6a6c7:	call   2f636e0 <<standard_phaser::voice::Voice>::generate_distorted_sample>
 2f6a6cc:	movapd 0x10(%rsp),%xmm3
 2f6a6d2:	movapd 0x60(%rsp),%xmm5
 2f6a6d8:	addpd  0x40(%rsp),%xmm3
 2f6a6de:	addpd  0x50(%rsp),%xmm5
 2f6a6e4:	add    $0xde8,%r14
 2f6a6eb:	add    $0xfffffffffffff218,%r15
 2f6a6f2:	jne    2f6a6a0 <<standard_phaser::synth::Synthesizer>::generate_sample+0x510>
 2f6a6f4:	movapd %xmm3,%xmm0
 2f6a6f8:	unpckhpd %xmm3,%xmm0
 2f6a6fc:	movq   %xmm0,%rax
 2f6a701:	jmp    2f6a79c <<standard_phaser::synth::Synthesizer>::generate_sample+0x60c>
 2f6a706:	mov    0x1bd10(%rbx),%rsi
 2f6a70d:	cmp    $0x21,%rsi
 2f6a711:	jae    2f6a91a <<standard_phaser::synth::Synthesizer>::generate_sample+0x78a>
 2f6a717:	test   %rsi,%rsi
 2f6a71a:	je     2f6a7bf <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a720:	mov    %dil,0x7(%rsp)
 2f6a725:	mov    %r14,0x8(%rsp)
 2f6a72a:	imul   $0xde8,%rsi,%r13
 2f6a731:	lea    0x1be68(%rbx),%r14
 2f6a738:	lea    0x1bed8(%rbx),%r15
 2f6a73f:	xorpd  %xmm3,%xmm3
 2f6a743:	lea    0x40(%rsp),%r12
 2f6a748:	mov    %rbx,%rsi
 2f6a74b:	nopl   0x0(%rax,%rax,1)
 2f6a750:	movapd %xmm3,0x10(%rsp)
 2f6a756:	lea    0xde8(%rsi),%rbp
 2f6a75d:	movsd  0x1bd18(%rbx),%xmm0
 2f6a765:	mov    %r12,%rdi
 2f6a768:	mov    %r14,%rdx
 2f6a76b:	mov    %r15,%rcx
 2f6a76e:	call   2f5f0b0 <<standard_phaser::voice::Voice>::generate_sample>
 2f6a773:	movapd 0x10(%rsp),%xmm3
 2f6a779:	addpd  0x40(%rsp),%xmm3
 2f6a77f:	mov    %rbp,%rsi
 2f6a782:	add    $0xfffffffffffff218,%r13
 2f6a789:	jne    2f6a750 <<standard_phaser::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a78b:	movapd %xmm3,%xmm0
 2f6a78f:	unpckhpd %xmm3,%xmm0
 2f6a793:	movq   %xmm0,%rax
 2f6a798:	xorpd  %xmm5,%xmm5
 2f6a79c:	mov    0x8(%rsp),%r14
 2f6a7a1:	movzbl 0x7(%rsp),%edi
 2f6a7a6:	movzbl 0x1bee9(%rbx),%ecx
 2f6a7ad:	test   %cl,%cl
 2f6a7af:	je     2f6a7d4 <<standard_phaser::synth::Synthesizer>::generate_sample+0x644>
 2f6a7b1:	cmp    $0x20,%cl
 2f6a7b4:	ja     2f6a7de <<standard_phaser::synth::Synthesizer>::generate_sample+0x64e>
 2f6a7b6:	mov    $0x20,%dl
 2f6a7b8:	sub    %cl,%dl
 2f6a7ba:	movzbl %dl,%edx
 2f6a7bd:	jmp    2f6a7ed <<standard_phaser::synth::Synthesizer>::generate_sample+0x65d>
 2f6a7bf:	xorpd  %xmm5,%xmm5
 2f6a7c3:	xorpd  %xmm3,%xmm3
 2f6a7c7:	xor    %eax,%eax
 2f6a7c9:	movzbl 0x1bee9(%rbx),%ecx
 2f6a7d0:	test   %cl,%cl
 2f6a7d2:	jne    2f6a7b1 <<standard_phaser::synth::Synthesizer>::generate_sample+0x621>
 2f6a7d4:	movsd  -0x2f63984(%rip),%xmm0        # 6e58 <__abi_tag+0x6b5c>
 2f6a7dc:	jmp    2f6a7fc <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a7de:	xorpd  %xmm0,%xmm0
 2f6a7e2:	cmp    $0x23,%cl
 2f6a7e5:	jb     2f6a7fc <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a7e7:	lea    -0x23(%rcx),%edx
 2f6a7ea:	movzbl %dl,%edx
 2f6a7ed:	xorps  %xmm0,%xmm0
 2f6a7f0:	cvtsi2sd %edx,%xmm0
 2f6a7f4:	mulsd  -0x2f637b4(%rip),%xmm0        # 7048 <__abi_tag+0x6d4c>
 2f6a7fc:	xor    %edx,%edx
 2f6a7fe:	sub    $0x1,%cl
 2f6a801:	movzbl %cl,%ecx
 2f6a804:	cmovb  %edx,%ecx
 2f6a807:	mov    %cl,0x1bee9(%rbx)
 2f6a80d:	test   %dil,%dil
 2f6a810:	je     2f6a81c <<standard_phaser::synth::Synthesizer>::generate_sample+0x68c>
 2f6a812:	movsd  0x1bf10(%rbx),%xmm1
 2f6a81a:	jmp    2f6a820 <<standard_phaser::synth::Synthesizer>::generate_sample+0x690>
 2f6a81c:	xorpd  %xmm1,%xmm1
 2f6a820:	movupd 0x1bef0(%rbx),%xmm2
 2f6a828:	movsd  %xmm3,0x1bef0(%rbx)
 2f6a830:	mov    %rax,0x1bef8(%rbx)
 2f6a837:	movsd  0x1be60(%rbx),%xmm6
 2f6a83f:	movsd  0x1bf00(%rbx),%xmm3
 2f6a847:	movsd  %xmm6,0x1bf00(%rbx)
 2f6a84f:	cmpb   $0x0,0x1c018(%rbx)
 2f6a856:	je     2f6a8b7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x727>
 2f6a858:	movsd  -0x2f63a08(%rip),%xmm3        # 6e58 <__abi_tag+0x6b5c>
 2f6a860:	subsd  %xmm1,%xmm3
 2f6a864:	unpcklpd %xmm3,%xmm3
 2f6a868:	mulpd  %xmm2,%xmm3
 2f6a86c:	unpcklpd %xmm1,%xmm1
 2f6a870:	mulpd  %xmm1,%xmm5
 2f6a874:	unpcklpd %xmm0,%xmm0
 2f6a878:	mulpd  %xmm5,%xmm0
 2f6a87c:	addpd  %xmm3,%xmm0
 2f6a880:	movapd %xmm0,0x20(%rsp)
 2f6a886:	add    $0x1bf20,%rbx
 2f6a88d:	lea    0x40(%rsp),%rdi
 2f6a892:	lea    0x20(%rsp),%rdx
 2f6a897:	mov    %rbx,%rsi
 2f6a89a:	movapd %xmm6,0x10(%rsp)
 2f6a8a0:	call   2f70a60 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6a8a5:	movapd 0x10(%rsp),%xmm0
 2f6a8ab:	unpcklpd %xmm0,%xmm0
 2f6a8af:	mulpd  0x40(%rsp),%xmm0
 2f6a8b5:	jmp    2f6a8ef <<standard_phaser::synth::Synthesizer>::generate_sample+0x75f>
 2f6a8b7:	movsd  -0x2f63a67(%rip),%xmm4        # 6e58 <__abi_tag+0x6b5c>
 2f6a8bf:	subsd  %xmm1,%xmm4
 2f6a8c3:	unpcklpd %xmm3,%xmm3
 2f6a8c7:	mulpd  %xmm3,%xmm2
 2f6a8cb:	unpcklpd %xmm6,%xmm6
 2f6a8cf:	mulpd  %xmm6,%xmm5
 2f6a8d3:	unpcklpd %xmm4,%xmm4
 2f6a8d7:	mulpd  %xmm2,%xmm4
 2f6a8db:	unpcklpd %xmm1,%xmm1
 2f6a8df:	mulpd  %xmm5,%xmm1
 2f6a8e3:	unpcklpd %xmm0,%xmm0
 2f6a8e7:	mulpd  %xmm1,%xmm0
 2f6a8eb:	addpd  %xmm4,%xmm0
 2f6a8ef:	movupd %xmm0,(%r14)
 2f6a8f4:	mov    %r14,%rax
 2f6a8f7:	add    $0x78,%rsp
 2f6a8fb:	pop    %rbx
 2f6a8fc:	pop    %r12
 2f6a8fe:	pop    %r13
 2f6a900:	pop    %r14
 2f6a902:	pop    %r15
 2f6a904:	pop    %rbp
 2f6a905:	ret
 2f6a906:	lea    0x4e193(%rip),%rcx        # 2fb8aa0 <__frame_dummy_init_array_entry+0x470>
 2f6a90d:	mov    $0x20,%edx
 2f6a912:	xor    %edi,%edi
 2f6a914:	call   *0x50af6(%rip)        # 2fbb410 <_DYNAMIC+0x350>
 2f6a91a:	lea    0x4e047(%rip),%rcx        # 2fb8968 <__frame_dummy_init_array_entry+0x338>
 2f6a921:	mov    $0x20,%edx
 2f6a926:	xor    %edi,%edi
 2f6a928:	call   *0x50ae2(%rip)        # 2fbb410 <_DYNAMIC+0x350>
