
0000000002f6a1c0 <<standard_phaser::synth::Synthesizer>::generate_sample>:
 2f6a1c0:	push   %rbp
 2f6a1c1:	push   %r15
 2f6a1c3:	push   %r14
 2f6a1c5:	push   %r13
 2f6a1c7:	push   %r12
 2f6a1c9:	push   %rbx
 2f6a1ca:	sub    $0x78,%rsp
 2f6a1ce:	mov    %rdi,%r14
 2f6a1d1:	mov    (%rsi),%rbx
 2f6a1d4:	cmpb   $0x0,0x1c021(%rbx)
 2f6a1db:	jne    2f6a61d <<standard_phaser::synth::Synthesizer>::generate_sample+0x45d>
 2f6a1e1:	movb   $0x1,0x1c020(%rbx)
 2f6a1e8:	movzbl 0x1c023(%rbx),%eax
 2f6a1ef:	test   %eax,%eax
 2f6a1f1:	je     2f6a63b <<standard_phaser::synth::Synthesizer>::generate_sample+0x47b>
 2f6a1f7:	cmp    $0x22,%eax
 2f6a1fa:	jne    2f6a614 <<standard_phaser::synth::Synthesizer>::generate_sample+0x454>
 2f6a200:	movzbl 0x1be18(%rbx),%edi
 2f6a207:	mov    %dil,0x1c022(%rbx)
 2f6a20e:	xorpd  %xmm0,%xmm0
 2f6a212:	movupd %xmm0,0xd48(%rbx)
 2f6a21a:	movupd %xmm0,0xd58(%rbx)
 2f6a222:	movupd %xmm0,0xd68(%rbx)
 2f6a22a:	movupd %xmm0,0xd78(%rbx)
 2f6a232:	movupd %xmm0,0x1b30(%rbx)
 2f6a23a:	movupd %xmm0,0x1b40(%rbx)
 2f6a242:	movupd %xmm0,0x1b50(%rbx)
 2f6a24a:	movupd %xmm0,0x1b60(%rbx)
 2f6a252:	movupd %xmm0,0x2918(%rbx)
 2f6a25a:	movupd %xmm0,0x2928(%rbx)
 2f6a262:	movupd %xmm0,0x2938(%rbx)
 2f6a26a:	movupd %xmm0,0x2948(%rbx)
 2f6a272:	movupd %xmm0,0x3700(%rbx)
 2f6a27a:	movupd %xmm0,0x3710(%rbx)
 2f6a282:	movupd %xmm0,0x3720(%rbx)
 2f6a28a:	movupd %xmm0,0x3730(%rbx)
 2f6a292:	movupd %xmm0,0x4518(%rbx)
 2f6a29a:	movupd %xmm0,0x4508(%rbx)
 2f6a2a2:	movupd %xmm0,0x44f8(%rbx)
 2f6a2aa:	movupd %xmm0,0x44e8(%rbx)
 2f6a2b2:	movupd %xmm0,0x5300(%rbx)
 2f6a2ba:	movupd %xmm0,0x52f0(%rbx)
 2f6a2c2:	movupd %xmm0,0x52e0(%rbx)
 2f6a2ca:	movupd %xmm0,0x52d0(%rbx)
 2f6a2d2:	movupd %xmm0,0x60e8(%rbx)
 2f6a2da:	movupd %xmm0,0x60d8(%rbx)
 2f6a2e2:	movupd %xmm0,0x60c8(%rbx)
 2f6a2ea:	movupd %xmm0,0x60b8(%rbx)
 2f6a2f2:	movupd %xmm0,0x6ed0(%rbx)
 2f6a2fa:	movupd %xmm0,0x6ec0(%rbx)
 2f6a302:	movupd %xmm0,0x6eb0(%rbx)
 2f6a30a:	movupd %xmm0,0x6ea0(%rbx)
 2f6a312:	movupd %xmm0,0x7cb8(%rbx)
 2f6a31a:	movupd %xmm0,0x7ca8(%rbx)
 2f6a322:	movupd %xmm0,0x7c98(%rbx)
 2f6a32a:	movupd %xmm0,0x7c88(%rbx)
 2f6a332:	movupd %xmm0,0x8aa0(%rbx)
 2f6a33a:	movupd %xmm0,0x8a90(%rbx)
 2f6a342:	movupd %xmm0,0x8a80(%rbx)
 2f6a34a:	movupd %xmm0,0x8a70(%rbx)
 2f6a352:	movupd %xmm0,0x9888(%rbx)
 2f6a35a:	movupd %xmm0,0x9878(%rbx)
 2f6a362:	movupd %xmm0,0x9868(%rbx)
 2f6a36a:	movupd %xmm0,0x9858(%rbx)
 2f6a372:	movupd %xmm0,0xa670(%rbx)
 2f6a37a:	movupd %xmm0,0xa660(%rbx)
 2f6a382:	movupd %xmm0,0xa650(%rbx)
 2f6a38a:	movupd %xmm0,0xa640(%rbx)
 2f6a392:	movupd %xmm0,0xb458(%rbx)
 2f6a39a:	movupd %xmm0,0xb448(%rbx)
 2f6a3a2:	movupd %xmm0,0xb438(%rbx)
 2f6a3aa:	movupd %xmm0,0xb428(%rbx)
 2f6a3b2:	movupd %xmm0,0xc240(%rbx)
 2f6a3ba:	movupd %xmm0,0xc230(%rbx)
 2f6a3c2:	movupd %xmm0,0xc220(%rbx)
 2f6a3ca:	movupd %xmm0,0xc210(%rbx)
 2f6a3d2:	movupd %xmm0,0xd028(%rbx)
 2f6a3da:	movupd %xmm0,0xd018(%rbx)
 2f6a3e2:	movupd %xmm0,0xd008(%rbx)
 2f6a3ea:	movupd %xmm0,0xcff8(%rbx)
 2f6a3f2:	movupd %xmm0,0xde10(%rbx)
 2f6a3fa:	movupd %xmm0,0xde00(%rbx)
 2f6a402:	movupd %xmm0,0xddf0(%rbx)
 2f6a40a:	movupd %xmm0,0xdde0(%rbx)
 2f6a412:	movupd %xmm0,0xebf8(%rbx)
 2f6a41a:	movupd %xmm0,0xebe8(%rbx)
 2f6a422:	movupd %xmm0,0xebd8(%rbx)
 2f6a42a:	movupd %xmm0,0xebc8(%rbx)
 2f6a432:	movupd %xmm0,0xf9e0(%rbx)
 2f6a43a:	movupd %xmm0,0xf9d0(%rbx)
 2f6a442:	movupd %xmm0,0xf9c0(%rbx)
 2f6a44a:	movupd %xmm0,0xf9b0(%rbx)
 2f6a452:	movupd %xmm0,0x107c8(%rbx)
 2f6a45a:	movupd %xmm0,0x107b8(%rbx)
 2f6a462:	movupd %xmm0,0x107a8(%rbx)
 2f6a46a:	movupd %xmm0,0x10798(%rbx)
 2f6a472:	movupd %xmm0,0x115b0(%rbx)
 2f6a47a:	movupd %xmm0,0x115a0(%rbx)
 2f6a482:	movupd %xmm0,0x11590(%rbx)
 2f6a48a:	movupd %xmm0,0x11580(%rbx)
 2f6a492:	movupd %xmm0,0x12398(%rbx)
 2f6a49a:	movupd %xmm0,0x12388(%rbx)
 2f6a4a2:	movupd %xmm0,0x12378(%rbx)
 2f6a4aa:	movupd %xmm0,0x12368(%rbx)
 2f6a4b2:	movupd %xmm0,0x13180(%rbx)
 2f6a4ba:	movupd %xmm0,0x13170(%rbx)
 2f6a4c2:	movupd %xmm0,0x13160(%rbx)
 2f6a4ca:	movupd %xmm0,0x13150(%rbx)
 2f6a4d2:	movupd %xmm0,0x13f68(%rbx)
 2f6a4da:	movupd %xmm0,0x13f58(%rbx)
 2f6a4e2:	movupd %xmm0,0x13f48(%rbx)
 2f6a4ea:	movupd %xmm0,0x13f38(%rbx)
 2f6a4f2:	movupd %xmm0,0x14d50(%rbx)
 2f6a4fa:	movupd %xmm0,0x14d40(%rbx)
 2f6a502:	movupd %xmm0,0x14d30(%rbx)
 2f6a50a:	movupd %xmm0,0x14d20(%rbx)
 2f6a512:	movupd %xmm0,0x15b38(%rbx)
 2f6a51a:	movupd %xmm0,0x15b28(%rbx)
 2f6a522:	movupd %xmm0,0x15b18(%rbx)
 2f6a52a:	movupd %xmm0,0x15b08(%rbx)
 2f6a532:	movupd %xmm0,0x16920(%rbx)
 2f6a53a:	movupd %xmm0,0x16910(%rbx)
 2f6a542:	movupd %xmm0,0x16900(%rbx)
 2f6a54a:	movupd %xmm0,0x168f0(%rbx)
 2f6a552:	movupd %xmm0,0x17708(%rbx)
 2f6a55a:	movupd %xmm0,0x176f8(%rbx)
 2f6a562:	movupd %xmm0,0x176e8(%rbx)
 2f6a56a:	movupd %xmm0,0x176d8(%rbx)
 2f6a572:	movupd %xmm0,0x184f0(%rbx)
 2f6a57a:	movupd %xmm0,0x184e0(%rbx)
 2f6a582:	movupd %xmm0,0x184d0(%rbx)
 2f6a58a:	movupd %xmm0,0x184c0(%rbx)
 2f6a592:	movupd %xmm0,0x192d8(%rbx)
 2f6a59a:	movupd %xmm0,0x192c8(%rbx)
 2f6a5a2:	movupd %xmm0,0x192b8(%rbx)
 2f6a5aa:	movupd %xmm0,0x192a8(%rbx)
 2f6a5b2:	movupd %xmm0,0x1a0c0(%rbx)
 2f6a5ba:	movupd %xmm0,0x1a0b0(%rbx)
 2f6a5c2:	movupd %xmm0,0x1a0a0(%rbx)
 2f6a5ca:	movupd %xmm0,0x1a090(%rbx)
 2f6a5d2:	movupd %xmm0,0x1aea8(%rbx)
 2f6a5da:	movupd %xmm0,0x1ae98(%rbx)
 2f6a5e2:	movupd %xmm0,0x1ae88(%rbx)
 2f6a5ea:	movupd %xmm0,0x1ae78(%rbx)
 2f6a5f2:	movupd %xmm0,0x1bc90(%rbx)
 2f6a5fa:	movupd %xmm0,0x1bc80(%rbx)
 2f6a602:	movupd %xmm0,0x1bc70(%rbx)
 2f6a60a:	movupd %xmm0,0x1bc60(%rbx)
 2f6a612:	jmp    2f6a652 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a614:	movzbl 0x1c022(%rbx),%edi
 2f6a61b:	jmp    2f6a652 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a61d:	mov    %rbx,%rdi
 2f6a620:	call   2f6b130 <<standard_phaser::synth::Synthesizer>::update_unused_sample>
 2f6a625:	movb   $0x1,0x1c020(%rbx)
 2f6a62c:	movzbl 0x1c023(%rbx),%eax
 2f6a633:	test   %eax,%eax
 2f6a635:	jne    2f6a1f7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x37>
 2f6a63b:	movzbl 0x1c022(%rbx),%edi
 2f6a642:	cmp    0x1be18(%rbx),%dil
 2f6a649:	je     2f6a652 <<standard_phaser::synth::Synthesizer>::generate_sample+0x492>
 2f6a64b:	movb   $0x42,0x1c023(%rbx)
 2f6a652:	test   %dil,%dil
 2f6a655:	je     2f6a736 <<standard_phaser::synth::Synthesizer>::generate_sample+0x576>
 2f6a65b:	mov    0x1be18(%rbx),%rax
 2f6a662:	mov    %rax,0x30(%rsp)
 2f6a667:	movupd 0x1be08(%rbx),%xmm0
 2f6a66f:	movapd %xmm0,0x20(%rsp)
 2f6a675:	mov    %dil,0x30(%rsp)
 2f6a67a:	mov    0x1be30(%rbx),%rsi
 2f6a681:	cmp    $0x21,%rsi
 2f6a685:	jae    2f6a936 <<standard_phaser::synth::Synthesizer>::generate_sample+0x776>
 2f6a68b:	test   %rsi,%rsi
 2f6a68e:	je     2f6a7ef <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a694:	mov    %dil,0x7(%rsp)
 2f6a699:	mov    %r14,0x8(%rsp)
 2f6a69e:	imul   $0xde8,%rsi,%r15
 2f6a6a5:	lea    0x1bff8(%rbx),%r12
 2f6a6ac:	xorpd  %xmm5,%xmm5
 2f6a6b0:	lea    0x40(%rsp),%r13
 2f6a6b5:	lea    0x20(%rsp),%rbp
 2f6a6ba:	mov    %rbx,%r14
 2f6a6bd:	xorpd  %xmm3,%xmm3
 2f6a6c1:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a6d0:	movapd %xmm3,0x10(%rsp)
 2f6a6d6:	movapd %xmm5,0x60(%rsp)
 2f6a6dc:	movsd  0x1be38(%rbx),%xmm0
 2f6a6e4:	mov    %r13,%rdi
 2f6a6e7:	mov    %r14,%rsi
 2f6a6ea:	lea    0x1bf88(%rbx),%rdx
 2f6a6f1:	mov    %r12,%rcx
 2f6a6f4:	mov    %rbp,%r8
 2f6a6f7:	call   2f63700 <<standard_phaser::voice::Voice>::generate_distorted_sample>
 2f6a6fc:	movapd 0x10(%rsp),%xmm3
 2f6a702:	movapd 0x60(%rsp),%xmm5
 2f6a708:	addpd  0x40(%rsp),%xmm3
 2f6a70e:	addpd  0x50(%rsp),%xmm5
 2f6a714:	add    $0xde8,%r14
 2f6a71b:	add    $0xfffffffffffff218,%r15
 2f6a722:	jne    2f6a6d0 <<standard_phaser::synth::Synthesizer>::generate_sample+0x510>
 2f6a724:	movapd %xmm3,%xmm0
 2f6a728:	unpckhpd %xmm3,%xmm0
 2f6a72c:	movq   %xmm0,%rax
 2f6a731:	jmp    2f6a7cc <<standard_phaser::synth::Synthesizer>::generate_sample+0x60c>
 2f6a736:	mov    0x1be30(%rbx),%rsi
 2f6a73d:	cmp    $0x21,%rsi
 2f6a741:	jae    2f6a94a <<standard_phaser::synth::Synthesizer>::generate_sample+0x78a>
 2f6a747:	test   %rsi,%rsi
 2f6a74a:	je     2f6a7ef <<standard_phaser::synth::Synthesizer>::generate_sample+0x62f>
 2f6a750:	mov    %dil,0x7(%rsp)
 2f6a755:	mov    %r14,0x8(%rsp)
 2f6a75a:	imul   $0xde8,%rsi,%r13
 2f6a761:	lea    0x1bf88(%rbx),%r14
 2f6a768:	lea    0x1bff8(%rbx),%r15
 2f6a76f:	xorpd  %xmm3,%xmm3
 2f6a773:	lea    0x40(%rsp),%r12
 2f6a778:	mov    %rbx,%rsi
 2f6a77b:	nopl   0x0(%rax,%rax,1)
 2f6a780:	movapd %xmm3,0x10(%rsp)
 2f6a786:	lea    0xde8(%rsi),%rbp
 2f6a78d:	movsd  0x1be38(%rbx),%xmm0
 2f6a795:	mov    %r12,%rdi
 2f6a798:	mov    %r14,%rdx
 2f6a79b:	mov    %r15,%rcx
 2f6a79e:	call   2f5f0d0 <<standard_phaser::voice::Voice>::generate_sample>
 2f6a7a3:	movapd 0x10(%rsp),%xmm3
 2f6a7a9:	addpd  0x40(%rsp),%xmm3
 2f6a7af:	mov    %rbp,%rsi
 2f6a7b2:	add    $0xfffffffffffff218,%r13
 2f6a7b9:	jne    2f6a780 <<standard_phaser::synth::Synthesizer>::generate_sample+0x5c0>
 2f6a7bb:	movapd %xmm3,%xmm0
 2f6a7bf:	unpckhpd %xmm3,%xmm0
 2f6a7c3:	movq   %xmm0,%rax
 2f6a7c8:	xorpd  %xmm5,%xmm5
 2f6a7cc:	mov    0x8(%rsp),%r14
 2f6a7d1:	movzbl 0x7(%rsp),%edi
 2f6a7d6:	movzbl 0x1c023(%rbx),%ecx
 2f6a7dd:	test   %cl,%cl
 2f6a7df:	je     2f6a804 <<standard_phaser::synth::Synthesizer>::generate_sample+0x644>
 2f6a7e1:	cmp    $0x20,%cl
 2f6a7e4:	ja     2f6a80e <<standard_phaser::synth::Synthesizer>::generate_sample+0x64e>
 2f6a7e6:	mov    $0x20,%dl
 2f6a7e8:	sub    %cl,%dl
 2f6a7ea:	movzbl %dl,%edx
 2f6a7ed:	jmp    2f6a81d <<standard_phaser::synth::Synthesizer>::generate_sample+0x65d>
 2f6a7ef:	xorpd  %xmm5,%xmm5
 2f6a7f3:	xorpd  %xmm3,%xmm3
 2f6a7f7:	xor    %eax,%eax
 2f6a7f9:	movzbl 0x1c023(%rbx),%ecx
 2f6a800:	test   %cl,%cl
 2f6a802:	jne    2f6a7e1 <<standard_phaser::synth::Synthesizer>::generate_sample+0x621>
 2f6a804:	movsd  -0x2f639a4(%rip),%xmm0        # 6e68 <__abi_tag+0x6b6c>
 2f6a80c:	jmp    2f6a82c <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a80e:	xorpd  %xmm0,%xmm0
 2f6a812:	cmp    $0x23,%cl
 2f6a815:	jb     2f6a82c <<standard_phaser::synth::Synthesizer>::generate_sample+0x66c>
 2f6a817:	lea    -0x23(%rcx),%edx
 2f6a81a:	movzbl %dl,%edx
 2f6a81d:	xorps  %xmm0,%xmm0
 2f6a820:	cvtsi2sd %edx,%xmm0
 2f6a824:	mulsd  -0x2f637d4(%rip),%xmm0        # 7058 <__abi_tag+0x6d5c>
 2f6a82c:	xor    %edx,%edx
 2f6a82e:	sub    $0x1,%cl
 2f6a831:	movzbl %cl,%ecx
 2f6a834:	cmovb  %edx,%ecx
 2f6a837:	mov    %cl,0x1c023(%rbx)
 2f6a83d:	test   %dil,%dil
 2f6a840:	je     2f6a84c <<standard_phaser::synth::Synthesizer>::generate_sample+0x68c>
 2f6a842:	movsd  0x1be10(%rbx),%xmm1
 2f6a84a:	jmp    2f6a850 <<standard_phaser::synth::Synthesizer>::generate_sample+0x690>
 2f6a84c:	xorpd  %xmm1,%xmm1
 2f6a850:	movupd 0x1c008(%rbx),%xmm2
 2f6a858:	movsd  %xmm3,0x1c008(%rbx)
 2f6a860:	mov    %rax,0x1c010(%rbx)
 2f6a867:	movsd  0x1bf80(%rbx),%xmm6
 2f6a86f:	movsd  0x1c018(%rbx),%xmm3
 2f6a877:	movsd  %xmm6,0x1c018(%rbx)
 2f6a87f:	cmpb   $0x0,0x1bdf8(%rbx)
 2f6a886:	je     2f6a8e7 <<standard_phaser::synth::Synthesizer>::generate_sample+0x727>
 2f6a888:	movsd  -0x2f63a28(%rip),%xmm3        # 6e68 <__abi_tag+0x6b6c>
 2f6a890:	subsd  %xmm1,%xmm3
 2f6a894:	unpcklpd %xmm3,%xmm3
 2f6a898:	mulpd  %xmm2,%xmm3
 2f6a89c:	unpcklpd %xmm1,%xmm1
 2f6a8a0:	mulpd  %xmm1,%xmm5
 2f6a8a4:	unpcklpd %xmm0,%xmm0
 2f6a8a8:	mulpd  %xmm5,%xmm0
 2f6a8ac:	addpd  %xmm3,%xmm0
 2f6a8b0:	movapd %xmm0,0x20(%rsp)
 2f6a8b6:	add    $0x1bd00,%rbx
 2f6a8bd:	lea    0x40(%rsp),%rdi
 2f6a8c2:	lea    0x20(%rsp),%rdx
 2f6a8c7:	mov    %rbx,%rsi
 2f6a8ca:	movapd %xmm6,0x10(%rsp)
 2f6a8d0:	call   2f70a90 <<standard_phaser::phaser::Phaser>::process_sample>
 2f6a8d5:	movapd 0x10(%rsp),%xmm0
 2f6a8db:	unpcklpd %xmm0,%xmm0
 2f6a8df:	mulpd  0x40(%rsp),%xmm0
 2f6a8e5:	jmp    2f6a91f <<standard_phaser::synth::Synthesizer>::generate_sample+0x75f>
 2f6a8e7:	movsd  -0x2f63a87(%rip),%xmm4        # 6e68 <__abi_tag+0x6b6c>
 2f6a8ef:	subsd  %xmm1,%xmm4
 2f6a8f3:	unpcklpd %xmm3,%xmm3
 2f6a8f7:	mulpd  %xmm3,%xmm2
 2f6a8fb:	unpcklpd %xmm6,%xmm6
 2f6a8ff:	mulpd  %xmm6,%xmm5
 2f6a903:	unpcklpd %xmm4,%xmm4
 2f6a907:	mulpd  %xmm2,%xmm4
 2f6a90b:	unpcklpd %xmm1,%xmm1
 2f6a90f:	mulpd  %xmm5,%xmm1
 2f6a913:	unpcklpd %xmm0,%xmm0
 2f6a917:	mulpd  %xmm1,%xmm0
 2f6a91b:	addpd  %xmm4,%xmm0
 2f6a91f:	movupd %xmm0,(%r14)
 2f6a924:	mov    %r14,%rax
 2f6a927:	add    $0x78,%rsp
 2f6a92b:	pop    %rbx
 2f6a92c:	pop    %r12
 2f6a92e:	pop    %r13
 2f6a930:	pop    %r14
 2f6a932:	pop    %r15
 2f6a934:	pop    %rbp
 2f6a935:	ret
 2f6a936:	lea    0x4e1b3(%rip),%rcx        # 2fb8af0 <__frame_dummy_init_array_entry+0x470>
 2f6a93d:	mov    $0x20,%edx
 2f6a942:	xor    %edi,%edi
 2f6a944:	call   *0x50b16(%rip)        # 2fbb460 <_DYNAMIC+0x350>
 2f6a94a:	lea    0x4e067(%rip),%rcx        # 2fb89b8 <__frame_dummy_init_array_entry+0x338>
 2f6a951:	mov    $0x20,%edx
 2f6a956:	xor    %edi,%edi
 2f6a958:	call   *0x50b02(%rip)        # 2fbb460 <_DYNAMIC+0x350>
 2f6a95e:	int3
 2f6a95f:	int3
