
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6a490 <<standard_chorus::synth::Synthesizer>::generate_samples>:
 2f6a490:	push   %rbp
 2f6a491:	push   %r15
 2f6a493:	push   %r14
 2f6a495:	push   %r13
 2f6a497:	push   %r12
 2f6a499:	push   %rbx
 2f6a49a:	sub    $0x658,%rsp
 2f6a4a1:	mov    %rdx,%rbp
 2f6a4a4:	mov    %rsi,%r12
 2f6a4a7:	mov    %rdi,%r14
 2f6a4aa:	cmp    $0x2,%rdx
 2f6a4ae:	jae    2f6a4be <<standard_chorus::synth::Synthesizer>::generate_samples+0x2e>
 2f6a4b0:	test   %rbp,%rbp
 2f6a4b3:	jne    2f6a8ca <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4b9:	jmp    2f6a900 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a4be:	mov    (%r14),%r15
 2f6a4c1:	cmpb   $0x0,0x1bee1(%r15)
 2f6a4c9:	jne    2f6a8ca <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4cf:	movzbl 0x1bee0(%r15),%eax
 2f6a4d7:	mov    %al,0x18(%rsp)
 2f6a4db:	cmp    0x1bf10(%r15),%al
 2f6a4e2:	jne    2f6a8ca <<standard_chorus::synth::Synthesizer>::generate_samples+0x43a>
 2f6a4e8:	cmpb   $0x0,0x1bee3(%r15)
 2f6a4f0:	jne    2f6ac3d <<standard_chorus::synth::Synthesizer>::generate_samples+0x7ad>
 2f6a4f6:	movb   $0x1,0x1bee2(%r15)
 2f6a4fe:	mov    %rbp,%rsi
 2f6a501:	shl    $0x4,%rsi
 2f6a505:	lea    -0x10(%rsi),%rcx
 2f6a509:	mov    %ecx,%edx
 2f6a50b:	shr    $0x4,%edx
 2f6a50e:	inc    %edx
 2f6a510:	mov    %r12,%rax
 2f6a513:	and    $0x7,%edx
 2f6a516:	je     2f6a53e <<standard_chorus::synth::Synthesizer>::generate_samples+0xae>
 2f6a518:	shl    $0x4,%edx
 2f6a51b:	xorpd  %xmm0,%xmm0
 2f6a51f:	mov    %r12,%rax
 2f6a522:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a530:	movupd %xmm0,(%rax)
 2f6a534:	add    $0x10,%rax
 2f6a538:	add    $0xfffffffffffffff0,%rdx
 2f6a53c:	jne    2f6a530 <<standard_chorus::synth::Synthesizer>::generate_samples+0xa0>
 2f6a53e:	lea    (%r12,%rsi,1),%rdx
 2f6a542:	cmp    $0x70,%rcx
 2f6a546:	jb     2f6a580 <<standard_chorus::synth::Synthesizer>::generate_samples+0xf0>
 2f6a548:	xorpd  %xmm0,%xmm0
 2f6a54c:	nopl   0x0(%rax)
 2f6a550:	movupd %xmm0,(%rax)
 2f6a554:	movupd %xmm0,0x10(%rax)
 2f6a559:	movupd %xmm0,0x20(%rax)
 2f6a55e:	movupd %xmm0,0x30(%rax)
 2f6a563:	movupd %xmm0,0x40(%rax)
 2f6a568:	movupd %xmm0,0x50(%rax)
 2f6a56d:	movupd %xmm0,0x60(%rax)
 2f6a572:	movupd %xmm0,0x70(%rax)
 2f6a577:	sub    $0xffffffffffffff80,%rax
 2f6a57b:	cmp    %rdx,%rax
 2f6a57e:	jne    2f6a550 <<standard_chorus::synth::Synthesizer>::generate_samples+0xc0>
 2f6a580:	cmpb   $0x0,0x18(%rsp)
 2f6a585:	je     2f6a912 <<standard_chorus::synth::Synthesizer>::generate_samples+0x482>
 2f6a58b:	lea    0x250(%rsp),%rbx
 2f6a593:	jmp    2f6a5b4 <<standard_chorus::synth::Synthesizer>::generate_samples+0x124>
 2f6a595:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a5a0:	mov    %r14,%r12
 2f6a5a3:	test   %rbp,%rbp
 2f6a5a6:	lea    0x250(%rsp),%rbx
 2f6a5ae:	je     2f6a900 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6a5b4:	mov    $0x200,%edx
 2f6a5b9:	lea    0x458(%rsp),%rdi
 2f6a5c1:	xor    %esi,%esi
 2f6a5c3:	mov    0x50d76(%rip),%r14        # 2fbb340 <memset@GLIBC_2.2.5>
 2f6a5ca:	call   *%r14
 2f6a5cd:	movsd  0x1bf00(%r15),%xmm0
 2f6a5d6:	movsd  %xmm0,0x10(%rsp)
 2f6a5dc:	movsd  0x1bf08(%r15),%xmm0
 2f6a5e5:	movsd  %xmm0,0x20(%rsp)
 2f6a5eb:	mov    $0x200,%edx
 2f6a5f0:	mov    %rbx,%rdi
 2f6a5f3:	xor    %esi,%esi
 2f6a5f5:	call   *%r14
 2f6a5f8:	cmp    $0x20,%rbp
 2f6a5fc:	mov    $0x20,%ebx
 2f6a601:	cmovb  %rbp,%rbx
 2f6a605:	mov    $0x200,%edx
 2f6a60a:	lea    0x50(%rsp),%rdi
 2f6a60f:	xor    %esi,%esi
 2f6a611:	call   *%r14
 2f6a614:	mov    0x1bd10(%r15),%rsi
 2f6a61b:	cmp    $0x21,%rsi
 2f6a61f:	jae    2f6ac15 <<standard_chorus::synth::Synthesizer>::generate_samples+0x785>
 2f6a625:	mov    %rbp,0x8(%rsp)
 2f6a62a:	test   %rsi,%rsi
 2f6a62d:	je     2f6a790 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a633:	imul   $0xde8,%rsi,%rax
 2f6a63a:	add    %r15,%rax
 2f6a63d:	mov    %rax,0x28(%rsp)
 2f6a642:	mov    %rbx,%r13
 2f6a645:	shl    $0x4,%r13
 2f6a649:	mov    %r15,%r14
 2f6a64c:	jmp    2f6a662 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1d2>
 2f6a64e:	xchg   %ax,%ax
 2f6a650:	add    $0xde8,%r14
 2f6a657:	cmp    0x28(%rsp),%r14
 2f6a65c:	je     2f6a790 <<standard_chorus::synth::Synthesizer>::generate_samples+0x300>
 2f6a662:	movsd  0x1bd18(%r15),%xmm0
 2f6a66b:	mov    %r14,%rdi
 2f6a66e:	lea    0x1be60(%r15),%rsi
 2f6a675:	lea    0x1bed0(%r15),%rdx
 2f6a67c:	lea    0x250(%rsp),%rbp
 2f6a684:	mov    %rbp,%rcx
 2f6a687:	mov    %rbx,%r8
 2f6a68a:	call   2f61210 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a68f:	lea    0xd48(%r14),%rdi
 2f6a696:	cmpb   $0x2,0x18(%rsp)
 2f6a69b:	jne    2f6a710 <<standard_chorus::synth::Synthesizer>::generate_samples+0x280>
 2f6a69d:	mov    %rbp,%rsi
 2f6a6a0:	mov    %rbx,%rdx
 2f6a6a3:	lea    0x50(%rsp),%rcx
 2f6a6a8:	mov    %rbx,%r8
 2f6a6ab:	movsd  0x10(%rsp),%xmm0
 2f6a6b1:	call   2f715f0 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<false>>
 2f6a6b6:	cmpq   $0x2,0x8(%rsp)
 2f6a6bc:	jb     2f6a731 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2a1>
 2f6a6be:	xor    %eax,%eax
 2f6a6c0:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a6c9:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a6d2:	addpd  %xmm0,%xmm1
 2f6a6d6:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a6dc:	movupd (%r12,%rax,1),%xmm2
 2f6a6e2:	addpd  %xmm0,%xmm2
 2f6a6e6:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a6ef:	movupd %xmm2,(%r12,%rax,1)
 2f6a6f5:	add    $0x10,%rax
 2f6a6f9:	cmp    %rax,%r13
 2f6a6fc:	jne    2f6a6c0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x230>
 2f6a6fe:	jmp    2f6a650 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a703:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a710:	mov    %rbp,%rsi
 2f6a713:	mov    %rbx,%rdx
 2f6a716:	lea    0x50(%rsp),%rcx
 2f6a71b:	mov    %rbx,%r8
 2f6a71e:	movsd  0x10(%rsp),%xmm0
 2f6a724:	call   2f71a90 <<standard_chorus::distortion::Distortion>::process_adaa_samples::<true>>
 2f6a729:	cmpq   $0x2,0x8(%rsp)
 2f6a72f:	jae    2f6a6be <<standard_chorus::synth::Synthesizer>::generate_samples+0x22e>
 2f6a731:	xor    %eax,%eax
 2f6a733:	mov    %rbx,%rcx
 2f6a736:	cs nopw 0x0(%rax,%rax,1)
 2f6a740:	movupd 0x250(%rsp,%rax,1),%xmm0
 2f6a749:	movupd 0x458(%rsp,%rax,1),%xmm1
 2f6a752:	addpd  %xmm0,%xmm1
 2f6a756:	movupd %xmm1,0x458(%rsp,%rax,1)
 2f6a75f:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6a765:	movupd (%r12,%rax,1),%xmm1
 2f6a76b:	addpd  %xmm0,%xmm1
 2f6a76f:	movupd %xmm1,(%r12,%rax,1)
 2f6a775:	add    $0x10,%rax
 2f6a779:	dec    %rcx
 2f6a77c:	jne    2f6a740 <<standard_chorus::synth::Synthesizer>::generate_samples+0x2b0>
 2f6a77e:	jmp    2f6a650 <<standard_chorus::synth::Synthesizer>::generate_samples+0x1c0>
 2f6a783:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a790:	mov    %ebx,%r14d
 2f6a793:	shl    $0x4,%r14d
 2f6a797:	add    %r12,%r14
 2f6a79a:	mov    0x8(%rsp),%rbp
 2f6a79f:	sub    %rbx,%rbp
 2f6a7a2:	movsd  -0x2f639aa(%rip),%xmm6        # 6e00 <__abi_tag+0x6b04>
 2f6a7aa:	subsd  0x20(%rsp),%xmm6
 2f6a7b0:	xor    %r13d,%r13d
 2f6a7b3:	movsd  %xmm6,0x10(%rsp)
 2f6a7b9:	jmp    2f6a83c <<standard_chorus::synth::Synthesizer>::generate_samples+0x3ac>
 2f6a7be:	xchg   %ax,%ax
 2f6a7c0:	mulsd  %xmm6,%xmm3
 2f6a7c4:	movsd  0x20(%rsp),%xmm4
 2f6a7ca:	mulsd  %xmm4,%xmm0
 2f6a7ce:	addsd  %xmm3,%xmm0
 2f6a7d2:	mulsd  %xmm6,%xmm2
 2f6a7d6:	mulsd  %xmm4,%xmm1
 2f6a7da:	addsd  %xmm2,%xmm1
 2f6a7de:	movsd  %xmm0,0x30(%rsp)
 2f6a7e4:	movsd  %xmm1,0x38(%rsp)
 2f6a7ea:	lea    0x40(%rsp),%rdi
 2f6a7ef:	lea    0x1bf18(%r15),%rsi
 2f6a7f6:	lea    0x30(%rsp),%rdx
 2f6a7fb:	movsd  %xmm7,0x8(%rsp)
 2f6a801:	call   2f6ff10 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6a806:	movsd  0x10(%rsp),%xmm6
 2f6a80c:	movsd  0x40(%rsp),%xmm0
 2f6a812:	movsd  0x8(%rsp),%xmm1
 2f6a818:	mulsd  %xmm1,%xmm0
 2f6a81c:	mulsd  0x48(%rsp),%xmm1
 2f6a822:	movsd  %xmm0,(%r12,%r13,1)
 2f6a828:	movsd  %xmm1,0x8(%r12,%r13,1)
 2f6a82f:	add    $0x10,%r13
 2f6a833:	dec    %rbx
 2f6a836:	je     2f6a5a0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x110>
 2f6a83c:	movsd  (%r12,%r13,1),%xmm0
 2f6a842:	movsd  0x8(%r12,%r13,1),%xmm1
 2f6a849:	movsd  0x1bee8(%r15),%xmm3
 2f6a852:	movsd  0x1bef0(%r15),%xmm2
 2f6a85b:	movups 0x458(%rsp,%r13,1),%xmm4
 2f6a864:	lea    0x1bee8(%r15),%rax
 2f6a86b:	movups %xmm4,(%rax)
 2f6a86e:	movsd  0x1be58(%r15),%xmm7
 2f6a877:	movsd  0x1bef8(%r15),%xmm4
 2f6a880:	movsd  %xmm7,0x1bef8(%r15)
 2f6a889:	cmpb   $0x0,0x1bf50(%r15)
 2f6a891:	jne    2f6a7c0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x330>
 2f6a897:	mulsd  %xmm4,%xmm3
 2f6a89b:	mulsd  %xmm6,%xmm3
 2f6a89f:	mulsd  %xmm7,%xmm0
 2f6a8a3:	movsd  0x20(%rsp),%xmm5
 2f6a8a9:	mulsd  %xmm5,%xmm0
 2f6a8ad:	addsd  %xmm3,%xmm0
 2f6a8b1:	mulsd  %xmm4,%xmm2
 2f6a8b5:	mulsd  %xmm6,%xmm2
 2f6a8b9:	mulsd  %xmm7,%xmm1
 2f6a8bd:	mulsd  %xmm5,%xmm1
 2f6a8c1:	addsd  %xmm2,%xmm1
 2f6a8c5:	jmp    2f6a822 <<standard_chorus::synth::Synthesizer>::generate_samples+0x392>
 2f6a8ca:	shl    $0x4,%rbp
 2f6a8ce:	xor    %ebx,%ebx
 2f6a8d0:	lea    0x50(%rsp),%r15
 2f6a8d5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6a8e0:	mov    %r15,%rdi
 2f6a8e3:	mov    %r14,%rsi
 2f6a8e6:	call   2f69cf0 <<standard_chorus::synth::Synthesizer>::generate_sample>
 2f6a8eb:	movupd 0x50(%rsp),%xmm0
 2f6a8f1:	movupd %xmm0,(%r12,%rbx,1)
 2f6a8f7:	add    $0x10,%rbx
 2f6a8fb:	cmp    %rbx,%rbp
 2f6a8fe:	jne    2f6a8e0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x450>
 2f6a900:	add    $0x658,%rsp
 2f6a907:	pop    %rbx
 2f6a908:	pop    %r12
 2f6a90a:	pop    %r13
 2f6a90c:	pop    %r14
 2f6a90e:	pop    %r15
 2f6a910:	pop    %rbp
 2f6a911:	ret
 2f6a912:	mov    %rdx,0x28(%rsp)
 2f6a917:	mov    %rsi,0x18(%rsp)
 2f6a91c:	mov    %r12,%rbx
 2f6a91f:	jmp    2f6a947 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4b7>
 2f6a921:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6a930:	mov    %r14d,%eax
 2f6a933:	shl    $0x4,%eax
 2f6a936:	add    %rax,%rbx
 2f6a939:	mov    0x8(%rsp),%rbp
 2f6a93e:	sub    %r14,%rbp
 2f6a941:	je     2f6aa82 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5f2>
 2f6a947:	cmp    $0x20,%rbp
 2f6a94b:	mov    $0x20,%r14d
 2f6a951:	cmovb  %rbp,%r14
 2f6a955:	mov    $0x200,%edx
 2f6a95a:	lea    0x50(%rsp),%rdi
 2f6a95f:	xor    %esi,%esi
 2f6a961:	call   *0x509d9(%rip)        # 2fbb340 <memset@GLIBC_2.2.5>
 2f6a967:	mov    0x1bd10(%r15),%rsi
 2f6a96e:	cmp    $0x21,%rsi
 2f6a972:	jae    2f6ac29 <<standard_chorus::synth::Synthesizer>::generate_samples+0x799>
 2f6a978:	mov    %rbp,0x8(%rsp)
 2f6a97d:	test   %rsi,%rsi
 2f6a980:	je     2f6a930 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a982:	imul   $0xde8,%rsi,%rax
 2f6a989:	add    %r15,%rax
 2f6a98c:	mov    %rax,0x20(%rsp)
 2f6a991:	mov    %r14d,%eax
 2f6a994:	and    $0x3e,%eax
 2f6a997:	mov    %rax,0x10(%rsp)
 2f6a99c:	mov    %r14,%r13
 2f6a99f:	shl    $0x4,%r13
 2f6a9a3:	and    $0xffffffffffffffe0,%r13
 2f6a9a7:	mov    %r15,%rbp
 2f6a9aa:	jmp    2f6a9c2 <<standard_chorus::synth::Synthesizer>::generate_samples+0x532>
 2f6a9ac:	nopl   0x0(%rax)
 2f6a9b0:	add    $0xde8,%rbp
 2f6a9b7:	cmp    0x20(%rsp),%rbp
 2f6a9bc:	je     2f6a930 <<standard_chorus::synth::Synthesizer>::generate_samples+0x4a0>
 2f6a9c2:	movsd  0x1bd18(%r15),%xmm0
 2f6a9cb:	mov    %rbp,%rdi
 2f6a9ce:	lea    0x1be60(%r15),%rsi
 2f6a9d5:	lea    0x1bed0(%r15),%rdx
 2f6a9dc:	lea    0x50(%rsp),%rcx
 2f6a9e1:	mov    %r14,%r8
 2f6a9e4:	call   2f61210 <<standard_chorus::voice::Voice>::generate_samples>
 2f6a9e9:	cmpq   $0x4,0x8(%rsp)
 2f6a9ef:	jae    2f6aa00 <<standard_chorus::synth::Synthesizer>::generate_samples+0x570>
 2f6a9f1:	xor    %eax,%eax
 2f6a9f3:	jmp    2f6aa54 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5c4>
 2f6a9f5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa00:	xor    %eax,%eax
 2f6aa02:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aa10:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa16:	movupd 0x60(%rsp,%rax,1),%xmm1
 2f6aa1c:	movupd (%rbx,%rax,1),%xmm2
 2f6aa21:	addpd  %xmm0,%xmm2
 2f6aa25:	movupd 0x10(%rbx,%rax,1),%xmm0
 2f6aa2b:	addpd  %xmm1,%xmm0
 2f6aa2f:	movupd %xmm2,(%rbx,%rax,1)
 2f6aa34:	movupd %xmm0,0x10(%rbx,%rax,1)
 2f6aa3a:	add    $0x20,%rax
 2f6aa3e:	cmp    %rax,%r13
 2f6aa41:	jne    2f6aa10 <<standard_chorus::synth::Synthesizer>::generate_samples+0x580>
 2f6aa43:	mov    0x10(%rsp),%rcx
 2f6aa48:	mov    %rcx,%rax
 2f6aa4b:	cmp    %rcx,%r14
 2f6aa4e:	je     2f6a9b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6aa54:	mov    %r14,%rcx
 2f6aa57:	sub    %rax,%rcx
 2f6aa5a:	shl    $0x4,%eax
 2f6aa5d:	nopl   (%rax)
 2f6aa60:	movupd 0x50(%rsp,%rax,1),%xmm0
 2f6aa66:	movupd (%rbx,%rax,1),%xmm1
 2f6aa6b:	addpd  %xmm0,%xmm1
 2f6aa6f:	movupd %xmm1,(%rbx,%rax,1)
 2f6aa74:	add    $0x10,%rax
 2f6aa78:	dec    %rcx
 2f6aa7b:	jne    2f6aa60 <<standard_chorus::synth::Synthesizer>::generate_samples+0x5d0>
 2f6aa7d:	jmp    2f6a9b0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x520>
 2f6aa82:	lea    0x1bee8(%r15),%rbp
 2f6aa89:	cmpb   $0x1,0x1bf50(%r15)
 2f6aa91:	jne    2f6ab7d <<standard_chorus::synth::Synthesizer>::generate_samples+0x6ed>
 2f6aa97:	lea    0x1bf18(%r15),%r14
 2f6aa9e:	lea    0x50(%rsp),%rbx
 2f6aaa3:	lea    0x250(%rsp),%r13
 2f6aaab:	mov    0x28(%rsp),%rax
 2f6aab0:	jmp    2f6ab1a <<standard_chorus::synth::Synthesizer>::generate_samples+0x68a>
 2f6aab2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6aac0:	xorpd  %xmm1,%xmm1
 2f6aac4:	addpd  %xmm1,%xmm0
 2f6aac8:	movapd %xmm0,0x250(%rsp)
 2f6aad1:	mov    %rbx,%rdi
 2f6aad4:	mov    %r14,%rsi
 2f6aad7:	mov    %r13,%rdx
 2f6aada:	movsd  %xmm4,0x8(%rsp)
 2f6aae0:	call   2f6ff10 <<standard_chorus::chorus::Chorus>::process_sample>
 2f6aae5:	mov    0x28(%rsp),%rax
 2f6aaea:	movsd  0x50(%rsp),%xmm1
 2f6aaf0:	movsd  0x8(%rsp),%xmm0
 2f6aaf6:	mulsd  %xmm0,%xmm1
 2f6aafa:	mulsd  0x58(%rsp),%xmm0
 2f6ab00:	movsd  %xmm1,(%r12)
 2f6ab06:	movsd  %xmm0,0x8(%r12)
 2f6ab0d:	add    $0x10,%r12
 2f6ab11:	cmp    %rax,%r12
 2f6ab14:	je     2f6a900 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6ab1a:	movupd 0x1bee8(%r15),%xmm0
 2f6ab23:	movupd (%r12),%xmm1
 2f6ab29:	movupd %xmm1,0x0(%rbp)
 2f6ab2e:	movsd  0x1be58(%r15),%xmm4
 2f6ab37:	movsd  0x1bef8(%r15),%xmm2
 2f6ab40:	movsd  %xmm4,0x1bef8(%r15)
 2f6ab49:	cmpb   $0x0,0x1bf50(%r15)
 2f6ab51:	jne    2f6aac0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x630>
 2f6ab57:	movapd %xmm0,%xmm1
 2f6ab5b:	mulsd  %xmm2,%xmm1
 2f6ab5f:	xorpd  %xmm3,%xmm3
 2f6ab63:	mulsd  %xmm3,%xmm4
 2f6ab67:	mulsd  %xmm3,%xmm4
 2f6ab6b:	addsd  %xmm4,%xmm1
 2f6ab6f:	unpckhpd %xmm0,%xmm0
 2f6ab73:	mulsd  %xmm2,%xmm0
 2f6ab77:	addsd  %xmm4,%xmm0
 2f6ab7b:	jmp    2f6ab00 <<standard_chorus::synth::Synthesizer>::generate_samples+0x670>
 2f6ab7d:	movsd  0x1be58(%r15),%xmm0
 2f6ab86:	xorpd  %xmm2,%xmm2
 2f6ab8a:	movapd %xmm0,%xmm1
 2f6ab8e:	mulsd  %xmm2,%xmm1
 2f6ab92:	mulsd  %xmm2,%xmm1
 2f6ab96:	unpcklpd %xmm1,%xmm1
 2f6ab9a:	movupd 0x1bee8(%r15),%xmm2
 2f6aba3:	movupd (%r12),%xmm3
 2f6aba9:	movsd  0x1bef8(%r15),%xmm4
 2f6abb2:	movupd %xmm3,0x0(%rbp)
 2f6abb7:	unpcklpd %xmm4,%xmm4
 2f6abbb:	mulpd  %xmm2,%xmm4
 2f6abbf:	addpd  %xmm1,%xmm4
 2f6abc3:	movupd %xmm4,(%r12)
 2f6abc9:	movapd %xmm0,%xmm2
 2f6abcd:	unpcklpd %xmm0,%xmm2
 2f6abd1:	mov    $0x10,%eax
 2f6abd6:	mov    0x18(%rsp),%rcx
 2f6abdb:	nopl   0x0(%rax,%rax,1)
 2f6abe0:	movupd 0x0(%rbp),%xmm3
 2f6abe5:	mulpd  %xmm2,%xmm3
 2f6abe9:	movupd (%r12,%rax,1),%xmm4
 2f6abef:	movupd %xmm4,0x0(%rbp)
 2f6abf4:	addpd  %xmm1,%xmm3
 2f6abf8:	movupd %xmm3,(%r12,%rax,1)
 2f6abfe:	add    $0x10,%rax
 2f6ac02:	cmp    %rax,%rcx
 2f6ac05:	jne    2f6abe0 <<standard_chorus::synth::Synthesizer>::generate_samples+0x750>
 2f6ac07:	movsd  %xmm0,0x1bef8(%r15)
 2f6ac10:	jmp    2f6a900 <<standard_chorus::synth::Synthesizer>::generate_samples+0x470>
 2f6ac15:	lea    0x4dd8c(%rip),%rcx        # 2fb89a8 <__frame_dummy_init_array_entry+0x488>
 2f6ac1c:	mov    $0x20,%edx
 2f6ac21:	xor    %edi,%edi
 2f6ac23:	call   *0x506cf(%rip)        # 2fbb2f8 <_DYNAMIC+0x330>
 2f6ac29:	lea    0x4dd90(%rip),%rcx        # 2fb89c0 <__frame_dummy_init_array_entry+0x4a0>
 2f6ac30:	mov    $0x20,%edx
 2f6ac35:	xor    %edi,%edi
 2f6ac37:	call   *0x506bb(%rip)        # 2fbb2f8 <_DYNAMIC+0x330>
 2f6ac3d:	mov    %r15,%rdi
 2f6ac40:	call   2f6ac60 <<standard_chorus::synth::Synthesizer>::update_unused_sample>
 2f6ac45:	movzbl 0x1bee0(%r15),%eax
 2f6ac4d:	mov    %al,0x18(%rsp)
 2f6ac51:	jmp    2f6a4f6 <<standard_chorus::synth::Synthesizer>::generate_samples+0x66>
