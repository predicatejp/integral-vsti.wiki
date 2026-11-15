
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a180 <<standard_phaser::synth::Synthesizer>::generate_sample>:
 2f6a180:	push   %rbp
 2f6a181:	push   %r15
 2f6a183:	push   %r14
 2f6a185:	push   %r13
 2f6a187:	push   %r12
 2f6a189:	push   %rbx
 2f6a18a:	sub    $0x78,%rsp
 2f6a18e:	mov    %rdi,%r14
 2f6a191:	mov    (%rsi),%rbx
 2f6a194:	cmpb   $0x0,0x1beeb(%rbx)
 2f6a19b:	jne    2f6a5dd <<standard_phaser::synth::Synthesizer>::generate_sample+0x45d>
 2f6a1a1:	movb   $0x1,0x1beea(%rbx)
 2f6a1a8:	movzbl 0x1bee9(%rbx),%eax
 2f6a1af:	test   %eax,%eax
 2f6a1b1:	je     2f6a5fb <<standard_phaser::synth::Synthesizer>::generate_sample+0x47b>
 2f6a1b7:	cmp    $0x22,%eax
 2f6a1ba:	jne    2f6a5d4 <<standard_phaser::synth::Synthesizer>::generate_sample+0x454>
 2f6a1c0:	movzbl 0x1bf18(%rbx),%edi
 2f6a1c7:	mov    %dil,0x1bee8(%rbx)
 2f6a1ce:	xorpd  %xmm0,%xmm0
 2f6a1d2:	movupd %xmm0,0xd48(%rbx)
 2f6a1da:	movupd %xmm0,0xd58(%rbx)
 2f6a1e2:	movupd %xmm0,0xd68(%rbx)
 2f6a1ea:	movupd %xmm0,0xd78(%rbx)
 2f6a1f2:	movupd %xmm0,0x1b30(%rbx)
 2f6a1fa:	movupd %xmm0,0x1b40(%rbx)
 2f6a202:	movupd %xmm0,0x1b50(%rbx)
 2f6a20a:	movupd %xmm0,0x1b60(%rbx)
 2f6a212:	movupd %xmm0,0x2918(%rbx)
 2f6a21a:	movupd %xmm0,0x2928(%rbx)
 2f6a222:	movupd %xmm0,0x2938(%rbx)
 2f6a22a:	movupd %xmm0,0x2948(%rbx)
 2f6a232:	movupd %xmm0,0x3700(%rbx)
 2f6a23a:	movupd %xmm0,0x3710(%rbx)
 2f6a242:	movupd %xmm0,0x3720(%rbx)
 2f6a24a:	movupd %xmm0,0x3730(%rbx)
 2f6a252:	movupd %xmm0,0x4518(%rbx)
 2f6a25a:	movupd %xmm0,0x4508(%rbx)
 2f6a262:	movupd %xmm0,0x44f8(%rbx)
 2f6a26a:	movupd %xmm0,0x44e8(%rbx)
 2f6a272:	movupd %xmm0,0x5300(%rbx)
 2f6a27a:	movupd %xmm0,0x52f0(%rbx)
 2f6a282:	movupd %xmm0,0x52e0(%rbx)
 2f6a28a:	movupd %xmm0,0x52d0(%rbx)
 2f6a292:	movupd %xmm0,0x60e8(%rbx)
 2f6a29a:	movupd %xmm0,0x60d8(%rbx)
 2f6a2a2:	movupd %xmm0,0x60c8(%rbx)
 2f6a2aa:	movupd %xmm0,0x60b8(%rbx)
 2f6a2b2:	movupd %xmm0,0x6ed0(%rbx)
 2f6a2ba:	movupd %xmm0,0x6ec0(%rbx)
 2f6a2c2:	movupd %xmm0,0x6eb0(%rbx)
 2f6a2ca:	movupd %xmm0,0x6ea0(%rbx)
 2f6a2d2:	movupd %xmm0,0x7cb8(%rbx)
 2f6a2da:	movupd %xmm0,0x7ca8(%rbx)
 2f6a2e2:	movupd %xmm0,0x7c98(%rbx)
 2f6a2ea:	movupd %xmm0,0x7c88(%rbx)
 2f6a2f2:	movupd %xmm0,0x8aa0(%rbx)
 2f6a2fa:	movupd %xmm0,0x8a90(%rbx)
 2f6a302:	movupd %xmm0,0x8a80(%rbx)
 2f6a30a:	movupd %xmm0,0x8a70(%rbx)
 2f6a312:	movupd %xmm0,0x9888(%rbx)
 2f6a31a:	movupd %xmm0,0x9878(%rbx)
 2f6a322:	movupd %xmm0,0x9868(%rbx)
 2f6a32a:	movupd %xmm0,0x9858(%rbx)
 2f6a332:	movupd %xmm0,0xa670(%rbx)
 2f6a33a:	movupd %xmm0,0xa660(%rbx)
 2f6a342:	movupd %xmm0,0xa650(%rbx)
 2f6a34a:	movupd %xmm0,0xa640(%rbx)
 2f6a352:	movupd %xmm0,0xb458(%rbx)
 2f6a35a:	movupd %xmm0,0xb448(%rbx)
 2f6a362:	movupd %xmm0,0xb438(%rbx)
 2f6a36a:	movupd %xmm0,0xb428(%rbx)
 2f6a372:	movupd %xmm0,0xc240(%rbx)
 2f6a37a:	movupd %xmm0,0xc230(%rbx)
 2f6a382:	movupd %xmm0,0xc220(%rbx)
 2f6a38a:	movupd %xmm0,0xc210(%rbx)
 2f6a392:	movupd %xmm0,0xd028(%rbx)
 2f6a39a:	movupd %xmm0,0xd018(%rbx)
 2f6a3a2:	movupd %xmm0,0xd008(%rbx)
 2f6a3aa:	movupd %xmm0,0xcff8(%rbx)
 2f6a3b2:	movupd %xmm0,0xde10(%rbx)
 2f6a3ba:	movupd %xmm0,0xde00(%rbx)
 2f6a3c2:	movupd %xmm0,0xddf0(%rbx)
 2f6a3ca:	movupd %xmm0,0xdde0(%rbx)
 2f6a3d2:	movupd %xmm0,0xebf8(%rbx)
 2f6a3da:	movupd %xmm0,0xebe8(%rbx)
 2f6a3e2:	movupd %xmm0,0xebd8(%rbx)
 2f6a3ea:	movupd %xmm0,0xebc8(%rbx)
 2f6a3f2:	movupd %xmm0,0xf9e0(%rbx)
 2f6a3fa:	movupd %xmm0,0xf9d0(%rbx)
 2f6a402:	movupd %xmm0,0xf9c0(%rbx)
 2f6a40a:	movupd %xmm0,0xf9b0(%rbx)
 2f6a412:	movupd %xmm0,0x107c8(%rbx)
 2f6a41a:	movupd %xmm0,0x107b8(%rbx)
 2f6a422:	movupd %xmm0,0x107a8(%rbx)
 2f6a42a:	movupd %xmm0,0x10798(%rbx)
 2f6a432:	movupd %xmm0,0x115b0(%rbx)
 2f6a43a:	movupd %xmm0,0x115a0(%rbx)
 2f6a442:	movupd %xmm0,0x11590(%rbx)
 2f6a44a:	movupd %xmm0,0x11580(%rbx)
 2f6a452:	movupd %xmm0,0x12398(%rbx)
 2f6a45a:	movupd %xmm0,0x12388(%rbx)
 2f6a462:	movupd %xmm0,0x12378(%rbx)
 2f6a46a:	movupd %xmm0,0x12368(%rbx)
 2f6a472:	movupd %xmm0,0x13180(%rbx)
 2f6a47a:	movupd %xmm0,0x13170(%rbx)
 2f6a482:	movupd %xmm0,0x13160(%rbx)
 2f6a48a:	movupd %xmm0,0x13150(%rbx)
 2f6a492:	movupd %xmm0,0x13f68(%rbx)
 2f6a49a:	movupd %xmm0,0x13f58(%rbx)
 2f6a4a2:	movupd %xmm0,0x13f48(%rbx)
 2f6a4aa:	movupd %xmm0,0x13f38(%rbx)
 2f6a4b2:	movupd %xmm0,0x14d50(%rbx)
 2f6a4ba:	movupd %xmm0,0x14d40(%rbx)
 2f6a4c2:	movupd %xmm0,0x14d30(%rbx)
 2f6a4ca:	movupd %xmm0,0x14d20(%rbx)
 2f6a4d2:	movupd %xmm0,0x15b38(%rbx)
 2f6a4da:	movupd %xmm0,0x15b28(%rbx)
 2f6a4e2:	movupd %xmm0,0x15b18(%rbx)
 2f6a4ea:	movupd %xmm0,0x15b08(%rbx)
 2f6a4f2:	movupd %xmm0,0x16920(%rbx)
 2f6a4fa:	movupd %xmm0,0x16910(%rbx)
 2f6a502:	movupd %xmm0,0x16900(%rbx)
 2f6a50a:	movupd %xmm0,0x168f0(%rbx)
 2f6a512:	movupd %xmm0,0x17708(%rbx)
 2f6a51a:	movupd %xmm0,0x176f8(%rbx)
 2f6a522:	movupd %xmm0,0x176e8(%rbx)
 2f6a52a:	movupd %xmm0,0x176d8(%rbx)
 2f6a532:	movupd %xmm0,0x184f0(%rbx)
 2f6a53a:	movupd %xmm0,0x184e0(%rbx)
 2f6a542:	movupd %xmm0,0x184d0(%rbx)
 2f6a54a:	movupd %xmm0,0x184c0(%rbx)
 2f6a552:	movupd %xmm0,0x192d8(%rbx)
 2f6a55a:	movupd %xmm0,0x192c8(%rbx)
 2f6a562:	movupd %xmm0,0x192b8(%rbx)
 2f6a56a:	movupd %xmm0,0x192a8(%rbx)
 2f6a572:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a57a:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a582:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a58a:	movupd %xmm0,0x1a090(%rbx)
 2f6a592:	movupd %xmm0,0x1aea8(%rbx)
 2f6a59a:	movupd %xmm0,0x1ae98(%rbx)
 2f6a5a2:	movupd %xmm0,0x1ae88(%rbx)
 2f6a5aa:	movupd %xmm0,0x1ae78(%rbx)
 2f6a5b2:	movupd %xmm0,0x1bc90(%rbx)
 2f6a5ba:	movupd %xmm0,0x1bc80(%rbx)
 2f6a5c2:	movupd %xmm0,0x1bc70(%rbx)
 2f6a5ca:	movupd %xmm0,0x1bc60(%rbx)
 2f6a5d2:	jmp    2f6a612 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a5d4:	movzbl 0x1bee8(%rbx),%edi
 2f6a5db:	jmp    2f6a612 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a5dd:	mov    %rbx,%rdi
 2f6a5e0:	call   2f6b0f0 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6a5e5:	movb   $0x1,0x1beea(%rbx)
 2f6a5ec:	movzbl 0x1bee9(%rbx),%eax
 2f6a5f3:	test   %eax,%eax
 2f6a5f5:	jne    2f6a1b7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x37>
 2f6a5fb:	movzbl 0x1bee8(%rbx),%edi
 2f6a602:	cmp    0x1bf18(%rbx),%dil
 2f6a609:	je     2f6a612 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a60b:	movb   $0x42,0x1bee9(%rbx)
 2f6a612:	test   %dil,%dil
 2f6a615:	je     2f6a6f6 <<standard_phaser::synth::Synthesizer>::generate_sample+0x576>
 2f6a61b:	mov    0x1bf18(%rbx),%rax
 2f6a622:	mov    %rax,0x30(%rsp)
 2f6a627:	movupd 0x1bf08(%rbx),%xmm0
 2f6a62f:	movapd %xmm0,0x20(%rsp)
 2f6a635:	mov    %dil,0x30(%rsp)
 2f6a63a:	mov    0x1bd10(%rbx),%rsi
 2f6a641:	cmp    $0x21,%rsi
 2f6a645:	jae    2f6a8f6 <<standard_phaser::synth::Synthesizer>::generate_sample+0x776>
 2f6a64b:	test   %rsi,%rsi
 2f6a64e:	je     2f6a7af <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a654:	mov    %dil,0x7(%rsp)
 2f6a659:	mov    %r14,0x8(%rsp)
 2f6a65e:	imul   $0xde8,%rsi,%r15
 2f6a665:	lea    0x1bed8(%rbx),%r12
 2f6a66c:	xorpd  %xmm5,%xmm5
 2f6a670:	lea    0x40(%rsp),%r13
 2f6a675:	lea    0x20(%rsp),%rbp
 2f6a67a:	mov    %rbx,%r14
 2f6a67d:	xorpd  %xmm3,%xmm3
 2f6a681:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a690:	movapd %xmm3,0x10(%rsp)
 2f6a696:	movapd %xmm5,0x60(%rsp)
 2f6a69c:	movsd  0x1bd18(%rbx),%xmm0
 2f6a6a4:	mov    %r13,%rdi
 2f6a6a7:	mov    %r14,%rsi
 2f6a6aa:	lea    0x1be68(%rbx),%rdx
 2f6a6b1:	mov    %r12,%rcx
 2f6a6b4:	mov    %rbp,%r8
 2f6a6b7:	call   2f636d0 <<standard_phaser::voice::Voice>::generate_distorted_sample>
 2f6a6bc:	movapd 0x10(%rsp),%xmm3
 2f6a6c2:	movapd 0x60(%rsp),%xmm5
 2f6a6c8:	addpd  0x40(%rsp),%xmm3
 2f6a6ce:	addpd  0x50(%rsp),%xmm5
 2f6a6d4:	add    $0xde8,%r14
 2f6a6db:	add    $0xfffffffffffff218,%r15
 2f6a6e2:	jne    2f6a690 <<standard_phaser::synth::Synthesizer>::generate_sample+0x510>
 2f6a6e4:	movapd %xmm3,%xmm0
 2f6a6e8:	unpckhpd %xmm3,%xmm0
 2f6a6ec:	movq   %xmm0,%rax
 2f6a6f1:	jmp    2f6a78c <<standard_phaser::synth::Synthesizer>::generate_sample+0x60c>
 2f6a6f6:	mov    0x1bd10(%rbx),%rsi
 2f6a6fd:	cmp    $0x21,%rsi
 2f6a701:	jae    2f6a90a <<standard_phaser::synth::Synthesizer>::generate_sample+0x78a>
 2f6a707:	test   %rsi,%rsi
 2f6a70a:	je     2f6a7af <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a710:	mov    %dil,0x7(%rsp)
 2f6a715:	mov    %r14,0x8(%rsp)
 2f6a71a:	imul   $0xde8,%rsi,%r13
 2f6a721:	lea    0x1be68(%rbx),%r14
 2f6a728:	lea    0x1bed8(%rbx),%r15
 2f6a72f:	xorpd  %xmm3,%xmm3
 2f6a733:	lea    0x40(%rsp),%r12
 2f6a738:	mov    %rbx,%rsi
 2f6a73b:	nopl   0x0(%rax,%rax,1)
 2f6a740:	movapd %xmm3,0x10(%rsp)
 2f6a746:	lea    0xde8(%rsi),%rbp
 2f6a74d:	movsd  0x1bd18(%rbx),%xmm0
 2f6a755:	mov    %r12,%rdi
 2f6a758:	mov    %r14,%rdx
 2f6a75b:	mov    %r15,%rcx
 2f6a75e:	call   2f5f0a0 <<standard_phaser::voice::Voice>::generate_sample>
 2f6a763:	movapd 0x10(%rsp),%xmm3
 2f6a769:	addpd  0x40(%rsp),%xmm3
 2f6a76f:	mov    %rbp,%rsi
 2f6a772:	add    $0xfffffffffffff218,%r13
 2f6a779:	jne    2f6a740 <<standard_phaser::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a77b:	movapd %xmm3,%xmm0
 2f6a77f:	unpckhpd %xmm3,%xmm0
 2f6a783:	movq   %xmm0,%rax
 2f6a788:	xorpd  %xmm5,%xmm5
 2f6a78c:	mov    0x8(%rsp),%r14
 2f6a791:	movzbl 0x7(%rsp),%edi
 2f6a796:	movzbl 0x1bee9(%rbx),%ecx
 2f6a79d:	test   %cl,%cl
 2f6a79f:	je     2f6a7c4 <<standard_phaser::synth::Synthesizer>::generate_sample+0x644>
 2f6a7a1:	cmp    $0x20,%cl
 2f6a7a4:	ja     2f6a7ce <<standard_phaser::synth::Synthesizer>::generate_sample+0x64e>
 2f6a7a6:	mov    $0x20,%dl
 2f6a7a8:	sub    %cl,%dl
 2f6a7aa:	movzbl %dl,%edx
 2f6a7ad:	jmp    2f6a7dd <<standard_phaser::synth::Synthesizer>::generate_sample+0x65d>
 2f6a7af:	xorpd  %xmm5,%xmm5
 2f6a7b3:	xorpd  %xmm3,%xmm3
 2f6a7b7:	xor    %eax,%eax
 2f6a7b9:	movzbl 0x1bee9(%rbx),%ecx
 2f6a7c0:	test   %cl,%cl
 2f6a7c2:	jne    2f6a7a1 <<standard_phaser::synth::Synthesizer>::generate_sample+0x621>
 2f6a7c4:	movsd  -0x2f63974(%rip),%xmm0        # 6e58 <__abi_tag+0x6b5c>
 2f6a7cc:	jmp    2f6a7ec <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a7ce:	xorpd  %xmm0,%xmm0
 2f6a7d2:	cmp    $0x23,%cl
 2f6a7d5:	jb     2f6a7ec <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a7d7:	lea    -0x23(%rcx),%edx
 2f6a7da:	movzbl %dl,%edx
 2f6a7dd:	xorps  %xmm0,%xmm0
 2f6a7e0:	cvtsi2sd %edx,%xmm0
 2f6a7e4:	mulsd  -0x2f637a4(%rip),%xmm0        # 7048 <__abi_tag+0x6d4c>
 2f6a7ec:	xor    %edx,%edx
 2f6a7ee:	sub    $0x1,%cl
 2f6a7f1:	movzbl %cl,%ecx
 2f6a7f4:	cmovb  %edx,%ecx
 2f6a7f7:	mov    %cl,0x1bee9(%rbx)
 2f6a7fd:	test   %dil,%dil
 2f6a800:	je     2f6a80c <<standard_phaser::synth::Synthesizer>::generate_sample+0x68c>
 2f6a802:	movsd  0x1bf10(%rbx),%xmm1
 2f6a80a:	jmp    2f6a810 <<standard_phaser::synth::Synthesizer>::generate_sample+0x690>
 2f6a80c:	xorpd  %xmm1,%xmm1
 2f6a810:	movapd 0x1bef0(%rbx),%xmm2
 2f6a818:	movsd  %xmm3,0x1bef0(%rbx)
 2f6a820:	mov    %rax,0x1bef8(%rbx)
 2f6a827:	movsd  0x1be60(%rbx),%xmm6
 2f6a82f:	movsd  0x1bf00(%rbx),%xmm3
 2f6a837:	movsd  %xmm6,0x1bf00(%rbx)
 2f6a83f:	cmpb   $0x0,0x1c018(%rbx)
 2f6a846:	je     2f6a8a7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x727>
 2f6a848:	movsd  -0x2f639f8(%rip),%xmm3        # 6e58 <__abi_tag+0x6b5c>
 2f6a850:	subsd  %xmm1,%xmm3
 2f6a854:	unpcklpd %xmm3,%xmm3
 2f6a858:	mulpd  %xmm2,%xmm3
 2f6a85c:	unpcklpd %xmm1,%xmm1
 2f6a860:	mulpd  %xmm1,%xmm5
 2f6a864:	unpcklpd %xmm0,%xmm0
 2f6a868:	mulpd  %xmm5,%xmm0
 2f6a86c:	addpd  %xmm3,%xmm0
 2f6a870:	movapd %xmm0,0x20(%rsp)
 2f6a876:	add    $0x1bf20,%rbx
 2f6a87d:	lea    0x40(%rsp),%rdi
 2f6a882:	lea    0x20(%rsp),%rdx
 2f6a887:	mov    %rbx,%rsi
 2f6a88a:	movapd %xmm6,0x10(%rsp)
 2f6a890:	call   2f70a60 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6a895:	movapd 0x10(%rsp),%xmm0
 2f6a89b:	unpcklpd %xmm0,%xmm0
 2f6a89f:	mulpd  0x40(%rsp),%xmm0
 2f6a8a5:	jmp    2f6a8df <<standard_phaser::synth::Synthesizer>::generate_sample+0x75f>
 2f6a8a7:	movsd  -0x2f63a57(%rip),%xmm4        # 6e58 <__abi_tag+0x6b5c>
 2f6a8af:	subsd  %xmm1,%xmm4
 2f6a8b3:	unpcklpd %xmm3,%xmm3
 2f6a8b7:	mulpd  %xmm3,%xmm2
 2f6a8bb:	unpcklpd %xmm6,%xmm6
 2f6a8bf:	mulpd  %xmm6,%xmm5
 2f6a8c3:	unpcklpd %xmm4,%xmm4
 2f6a8c7:	mulpd  %xmm2,%xmm4
 2f6a8cb:	unpcklpd %xmm1,%xmm1
 2f6a8cf:	mulpd  %xmm5,%xmm1
 2f6a8d3:	unpcklpd %xmm0,%xmm0
 2f6a8d7:	mulpd  %xmm1,%xmm0
 2f6a8db:	addpd  %xmm4,%xmm0
 2f6a8df:	movupd %xmm0,(%r14)
 2f6a8e4:	mov    %r14,%rax
 2f6a8e7:	add    $0x78,%rsp
 2f6a8eb:	pop    %rbx
 2f6a8ec:	pop    %r12
 2f6a8ee:	pop    %r13
 2f6a8f0:	pop    %r14
 2f6a8f2:	pop    %r15
 2f6a8f4:	pop    %rbp
 2f6a8f5:	ret
 2f6a8f6:	lea    0x4e1a3(%rip),%rcx        # 2fb8aa0 <__frame_dummy_init_array_entry+0x470>
 2f6a8fd:	mov    $0x20,%edx
 2f6a902:	xor    %edi,%edi
 2f6a904:	call   *0x50b06(%rip)        # 2fbb410 <_DYNAMIC+0x350>
 2f6a90a:	lea    0x4e057(%rip),%rcx        # 2fb8968 <__frame_dummy_init_array_entry+0x338>
 2f6a911:	mov    $0x20,%edx
 2f6a916:	xor    %edi,%edi
 2f6a918:	call   *0x50af2(%rip)        # 2fbb410 <_DYNAMIC+0x350>
