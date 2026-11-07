
@EXPERIMENT_ROOT@/experiments/layout/hot-order/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b210 <<standard_phaser::synth::Synthesizer>::new>:
 2f6b210:	push   %r14
 2f6b212:	push   %rbx
 2f6b213:	mov    %rsp,%r11
 2f6b216:	sub    $0x1c000,%r11
 2f6b21d:	sub    $0x1000,%rsp
 2f6b224:	movq   $0x0,(%rsp)
 2f6b22c:	cmp    %r11,%rsp
 2f6b22f:	jne    2f6b21d <<standard_phaser::synth::Synthesizer>::new+0xd>
 2f6b231:	sub    $0xae8,%rsp
 2f6b238:	mov    %rsp,%rbx
 2f6b23b:	mov    %rbx,%rdi
 2f6b23e:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b243:	lea    0xde8(%rsp),%rdi
 2f6b24b:	mov    0x500c6(%rip),%r14        # 2fbb318 <memcpy@GLIBC_2.14>
 2f6b252:	mov    $0xde8,%edx
 2f6b257:	mov    %rbx,%rsi
 2f6b25a:	call   *%r14
 2f6b25d:	mov    %rbx,%rdi
 2f6b260:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b265:	lea    0x1bd0(%rsp),%rdi
 2f6b26d:	mov    $0xde8,%edx
 2f6b272:	mov    %rbx,%rsi
 2f6b275:	call   *%r14
 2f6b278:	mov    %rbx,%rdi
 2f6b27b:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b280:	lea    0x29b8(%rsp),%rdi
 2f6b288:	mov    $0xde8,%edx
 2f6b28d:	mov    %rbx,%rsi
 2f6b290:	call   *%r14
 2f6b293:	mov    %rbx,%rdi
 2f6b296:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b29b:	lea    0x37a0(%rsp),%rdi
 2f6b2a3:	mov    $0xde8,%edx
 2f6b2a8:	mov    %rbx,%rsi
 2f6b2ab:	call   *%r14
 2f6b2ae:	mov    %rbx,%rdi
 2f6b2b1:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b2b6:	lea    0x4588(%rsp),%rdi
 2f6b2be:	mov    $0xde8,%edx
 2f6b2c3:	mov    %rbx,%rsi
 2f6b2c6:	call   *%r14
 2f6b2c9:	mov    %rbx,%rdi
 2f6b2cc:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b2d1:	lea    0x5370(%rsp),%rdi
 2f6b2d9:	mov    $0xde8,%edx
 2f6b2de:	mov    %rbx,%rsi
 2f6b2e1:	call   *%r14
 2f6b2e4:	mov    %rbx,%rdi
 2f6b2e7:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b2ec:	lea    0x6158(%rsp),%rdi
 2f6b2f4:	mov    $0xde8,%edx
 2f6b2f9:	mov    %rbx,%rsi
 2f6b2fc:	call   *%r14
 2f6b2ff:	mov    %rbx,%rdi
 2f6b302:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b307:	lea    0x6f40(%rsp),%rdi
 2f6b30f:	mov    $0xde8,%edx
 2f6b314:	mov    %rbx,%rsi
 2f6b317:	call   *%r14
 2f6b31a:	mov    %rbx,%rdi
 2f6b31d:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b322:	lea    0x7d28(%rsp),%rdi
 2f6b32a:	mov    $0xde8,%edx
 2f6b32f:	mov    %rbx,%rsi
 2f6b332:	call   *%r14
 2f6b335:	mov    %rbx,%rdi
 2f6b338:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b33d:	lea    0x8b10(%rsp),%rdi
 2f6b345:	mov    $0xde8,%edx
 2f6b34a:	mov    %rbx,%rsi
 2f6b34d:	call   *%r14
 2f6b350:	mov    %rbx,%rdi
 2f6b353:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b358:	lea    0x98f8(%rsp),%rdi
 2f6b360:	mov    $0xde8,%edx
 2f6b365:	mov    %rbx,%rsi
 2f6b368:	call   *%r14
 2f6b36b:	mov    %rbx,%rdi
 2f6b36e:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b373:	lea    0xa6e0(%rsp),%rdi
 2f6b37b:	mov    $0xde8,%edx
 2f6b380:	mov    %rbx,%rsi
 2f6b383:	call   *%r14
 2f6b386:	mov    %rbx,%rdi
 2f6b389:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b38e:	lea    0xb4c8(%rsp),%rdi
 2f6b396:	mov    $0xde8,%edx
 2f6b39b:	mov    %rbx,%rsi
 2f6b39e:	call   *%r14
 2f6b3a1:	mov    %rbx,%rdi
 2f6b3a4:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b3a9:	lea    0xc2b0(%rsp),%rdi
 2f6b3b1:	mov    $0xde8,%edx
 2f6b3b6:	mov    %rbx,%rsi
 2f6b3b9:	call   *%r14
 2f6b3bc:	mov    %rbx,%rdi
 2f6b3bf:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b3c4:	lea    0xd098(%rsp),%rdi
 2f6b3cc:	mov    $0xde8,%edx
 2f6b3d1:	mov    %rbx,%rsi
 2f6b3d4:	call   *%r14
 2f6b3d7:	mov    %rbx,%rdi
 2f6b3da:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b3df:	lea    0xde80(%rsp),%rdi
 2f6b3e7:	mov    $0xde8,%edx
 2f6b3ec:	mov    %rbx,%rsi
 2f6b3ef:	call   *%r14
 2f6b3f2:	mov    %rbx,%rdi
 2f6b3f5:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b3fa:	lea    0xec68(%rsp),%rdi
 2f6b402:	mov    $0xde8,%edx
 2f6b407:	mov    %rbx,%rsi
 2f6b40a:	call   *%r14
 2f6b40d:	mov    %rbx,%rdi
 2f6b410:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b415:	lea    0xfa50(%rsp),%rdi
 2f6b41d:	mov    $0xde8,%edx
 2f6b422:	mov    %rbx,%rsi
 2f6b425:	call   *%r14
 2f6b428:	mov    %rbx,%rdi
 2f6b42b:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b430:	lea    0x10838(%rsp),%rdi
 2f6b438:	mov    $0xde8,%edx
 2f6b43d:	mov    %rbx,%rsi
 2f6b440:	call   *%r14
 2f6b443:	mov    %rbx,%rdi
 2f6b446:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b44b:	lea    0x11620(%rsp),%rdi
 2f6b453:	mov    $0xde8,%edx
 2f6b458:	mov    %rbx,%rsi
 2f6b45b:	call   *%r14
 2f6b45e:	mov    %rbx,%rdi
 2f6b461:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b466:	lea    0x12408(%rsp),%rdi
 2f6b46e:	mov    $0xde8,%edx
 2f6b473:	mov    %rbx,%rsi
 2f6b476:	call   *%r14
 2f6b479:	mov    %rbx,%rdi
 2f6b47c:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b481:	lea    0x131f0(%rsp),%rdi
 2f6b489:	mov    $0xde8,%edx
 2f6b48e:	mov    %rbx,%rsi
 2f6b491:	call   *%r14
 2f6b494:	mov    %rbx,%rdi
 2f6b497:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b49c:	lea    0x13fd8(%rsp),%rdi
 2f6b4a4:	mov    $0xde8,%edx
 2f6b4a9:	mov    %rbx,%rsi
 2f6b4ac:	call   *%r14
 2f6b4af:	mov    %rbx,%rdi
 2f6b4b2:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b4b7:	lea    0x14dc0(%rsp),%rdi
 2f6b4bf:	mov    $0xde8,%edx
 2f6b4c4:	mov    %rbx,%rsi
 2f6b4c7:	call   *%r14
 2f6b4ca:	mov    %rbx,%rdi
 2f6b4cd:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b4d2:	lea    0x15ba8(%rsp),%rdi
 2f6b4da:	mov    $0xde8,%edx
 2f6b4df:	mov    %rbx,%rsi
 2f6b4e2:	call   *%r14
 2f6b4e5:	mov    %rbx,%rdi
 2f6b4e8:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b4ed:	lea    0x16990(%rsp),%rdi
 2f6b4f5:	mov    $0xde8,%edx
 2f6b4fa:	mov    %rbx,%rsi
 2f6b4fd:	call   *%r14
 2f6b500:	mov    %rbx,%rdi
 2f6b503:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b508:	lea    0x17778(%rsp),%rdi
 2f6b510:	mov    $0xde8,%edx
 2f6b515:	mov    %rbx,%rsi
 2f6b518:	call   *%r14
 2f6b51b:	mov    %rbx,%rdi
 2f6b51e:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b523:	lea    0x18560(%rsp),%rdi
 2f6b52b:	mov    $0xde8,%edx
 2f6b530:	mov    %rbx,%rsi
 2f6b533:	call   *%r14
 2f6b536:	mov    %rbx,%rdi
 2f6b539:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b53e:	lea    0x19348(%rsp),%rdi
 2f6b546:	mov    $0xde8,%edx
 2f6b54b:	mov    %rbx,%rsi
 2f6b54e:	call   *%r14
 2f6b551:	mov    %rbx,%rdi
 2f6b554:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b559:	lea    0x1a130(%rsp),%rdi
 2f6b561:	mov    $0xde8,%edx
 2f6b566:	mov    %rbx,%rsi
 2f6b569:	call   *%r14
 2f6b56c:	mov    %rbx,%rdi
 2f6b56f:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b574:	lea    0x1af18(%rsp),%rdi
 2f6b57c:	mov    $0xde8,%edx
 2f6b581:	mov    %rbx,%rsi
 2f6b584:	call   *%r14
 2f6b587:	mov    %rbx,%rdi
 2f6b58a:	call   2f65ed0 <<standard_phaser::voice::Voice>::new>
 2f6b58f:	lea    0x1bd00(%rsp),%rdi
 2f6b597:	mov    $0xde8,%edx
 2f6b59c:	mov    %rbx,%rsi
 2f6b59f:	call   *%r14
 2f6b5a2:	xorps  %xmm0,%xmm0
 2f6b5a5:	movups %xmm0,0x4(%rsp)
 2f6b5aa:	call   *0x4fd58(%rip)        # 2fbb308 <_DYNAMIC+0x248>
 2f6b5b0:	mov    $0x1c028,%edi
 2f6b5b5:	mov    $0x8,%esi
 2f6b5ba:	call   *0x4fd50(%rip)        # 2fbb310 <_DYNAMIC+0x250>
 2f6b5c0:	test   %rax,%rax
 2f6b5c3:	je     2f6b871 <<standard_phaser::synth::Synthesizer>::new+0x661>
 2f6b5c9:	lea    0xde8(%rsp),%rsi
 2f6b5d1:	mov    $0x1bd00,%edx
 2f6b5d6:	mov    %rax,%rdi
 2f6b5d9:	mov    %rax,%rbx
 2f6b5dc:	call   *0x4fd36(%rip)        # 2fbb318 <memcpy@GLIBC_2.14>
 2f6b5e2:	movq   $0x0,0x1bd00(%rbx)
 2f6b5ed:	movq   $0x1,0x1bd08(%rbx)
 2f6b5f8:	movq   $0x0,0x1bd10(%rbx)
 2f6b603:	movsd  -0x2f648e3(%rip),%xmm0        # 6d28 <__abi_tag+0x6a2c>
 2f6b60b:	movups %xmm0,0x1bd18(%rbx)
 2f6b612:	movsd  -0x2f6488a(%rip),%xmm0        # 6d90 <__abi_tag+0x6a94>
 2f6b61a:	movups %xmm0,0x1bd28(%rbx)
 2f6b621:	movaps -0x2f64f88(%rip),%xmm0        # 66a0 <__abi_tag+0x63a4>
 2f6b628:	movups %xmm0,0x1bd38(%rbx)
 2f6b62f:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b639:	mov    %rax,0x1bd48(%rbx)
 2f6b640:	xorps  %xmm2,%xmm2
 2f6b643:	movups %xmm2,0x1bd50(%rbx)
 2f6b64a:	movq   $0x0,0x1bd60(%rbx)
 2f6b655:	movaps -0x2f64cec(%rip),%xmm0        # 6970 <__abi_tag+0x6674>
 2f6b65c:	movups %xmm0,0x1bd68(%rbx)
 2f6b663:	movsd  -0x2f64663(%rip),%xmm0        # 7008 <__abi_tag+0x6d0c>
 2f6b66b:	movups %xmm0,0x1bd78(%rbx)
 2f6b672:	movaps -0x2f64c29(%rip),%xmm0        # 6a50 <__abi_tag+0x6754>
 2f6b679:	movups %xmm0,0x1bd88(%rbx)
 2f6b680:	xorps  %xmm0,%xmm0
 2f6b683:	movhps -0x2f6478a(%rip),%xmm0        # 6f00 <__abi_tag+0x6c04>
 2f6b68a:	movups %xmm0,0x1bd98(%rbx)
 2f6b691:	movaps -0x2f65098(%rip),%xmm0        # 6600 <__abi_tag+0x6304>
 2f6b698:	movups %xmm0,0x1bda8(%rbx)
 2f6b69f:	movsd  -0x2f647e7(%rip),%xmm0        # 6ec0 <__abi_tag+0x6bc4>
 2f6b6a7:	movups %xmm0,0x1bdb8(%rbx)
 2f6b6ae:	movaps -0x2f64c55(%rip),%xmm0        # 6a60 <__abi_tag+0x6764>
 2f6b6b5:	movups %xmm0,0x1bdc8(%rbx)
 2f6b6bc:	xorps  %xmm0,%xmm0
 2f6b6bf:	movhps -0x2f64806(%rip),%xmm0        # 6ec0 <__abi_tag+0x6bc4>
 2f6b6c6:	movups %xmm0,0x1bdd8(%rbx)
 2f6b6cd:	movups %xmm2,0x1bde8(%rbx)
 2f6b6d4:	movabs $0x3fe0000000000000,%rax
 2f6b6de:	mov    %rax,0x1bdf8(%rbx)
 2f6b6e5:	movups %xmm2,0x1be10(%rbx)
 2f6b6ec:	movups %xmm2,0x1be00(%rbx)
 2f6b6f3:	movq   $0x0,0x1be20(%rbx)
 2f6b6fe:	movsd  -0x2f648ae(%rip),%xmm0        # 6e58 <__abi_tag+0x6b5c>
 2f6b706:	movups %xmm0,0x1be28(%rbx)
 2f6b70d:	movaps -0x2f64c64(%rip),%xmm0        # 6ab0 <__abi_tag+0x67b4>
 2f6b714:	movups %xmm0,0x1be38(%rbx)
 2f6b71b:	movaps -0x2f64a82(%rip),%xmm0        # 6ca0 <__abi_tag+0x69a4>
 2f6b722:	movups %xmm0,0x1be48(%rbx)
 2f6b729:	movaps -0x2f64a30(%rip),%xmm0        # 6d00 <__abi_tag+0x6a04>
 2f6b730:	movups %xmm0,0x1be58(%rbx)
 2f6b737:	movaps -0x2f64bbe(%rip),%xmm0        # 6b80 <__abi_tag+0x6884>
 2f6b73e:	movups %xmm0,0x1be68(%rbx)
 2f6b745:	movups %xmm0,0x1be78(%rbx)
 2f6b74c:	movups %xmm0,0x1be88(%rbx)
 2f6b753:	movups %xmm0,0x1be98(%rbx)
 2f6b75a:	movups %xmm0,0x1bea8(%rbx)
 2f6b761:	movups %xmm0,0x1beb8(%rbx)
 2f6b768:	movups %xmm0,0x1bec8(%rbx)
 2f6b76f:	movups %xmm0,0x1bed8(%rbx)
 2f6b776:	movl   $0x0,0x1bee8(%rbx)
 2f6b780:	movups (%rsp),%xmm1
 2f6b784:	movups %xmm1,0x1beec(%rbx)
 2f6b78b:	mov    0x10(%rsp),%eax
 2f6b78f:	mov    %eax,0x1befc(%rbx)
 2f6b795:	movups %xmm0,0x1bf00(%rbx)
 2f6b79c:	movabs $0x3ff0000000000000,%rax
 2f6b7a6:	mov    %rax,0x1bf10(%rbx)
 2f6b7ad:	movb   $0x0,0x1bf18(%rbx)
 2f6b7b4:	movups %xmm2,0x1bf80(%rbx)
 2f6b7bb:	movups %xmm2,0x1bf70(%rbx)
 2f6b7c2:	movups %xmm2,0x1bf60(%rbx)
 2f6b7c9:	movups %xmm2,0x1bf50(%rbx)
 2f6b7d0:	movups %xmm2,0x1bf40(%rbx)
 2f6b7d7:	movups %xmm2,0x1bf30(%rbx)
 2f6b7de:	movups %xmm2,0x1bf20(%rbx)
 2f6b7e5:	movaps -0x2f64e3c(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b7ec:	movups %xmm0,0x1bf90(%rbx)
 2f6b7f3:	movups %xmm0,0x1bfa0(%rbx)
 2f6b7fa:	movups %xmm2,0x1bfb0(%rbx)
 2f6b801:	movq   $0x0,0x1bfc0(%rbx)
 2f6b80c:	movaps -0x2f64fa3(%rip),%xmm0        # 6870 <__abi_tag+0x6574>
 2f6b813:	movups %xmm0,0x1bfc8(%rbx)
 2f6b81a:	movaps -0x2f65051(%rip),%xmm0        # 67d0 <__abi_tag+0x64d4>
 2f6b821:	movups %xmm0,0x1bfd8(%rbx)
 2f6b828:	movaps -0x2f64c0f(%rip),%xmm0        # 6c20 <__abi_tag+0x6924>
 2f6b82f:	movups %xmm0,0x1bfe8(%rbx)
 2f6b836:	movaps -0x2f64ead(%rip),%xmm0        # 6990 <__abi_tag+0x6694>
 2f6b83d:	movups %xmm0,0x1bff8(%rbx)
 2f6b844:	movaps -0x2f650db(%rip),%xmm0        # 6770 <__abi_tag+0x6474>
 2f6b84b:	movups %xmm0,0x1c008(%rbx)
 2f6b852:	movb   $0x0,0x1c018(%rbx)
 2f6b859:	movl   $0x0,0x1c020(%rbx)
 2f6b863:	mov    %rbx,%rax
 2f6b866:	add    $0x1cae8,%rsp
 2f6b86d:	pop    %rbx
 2f6b86e:	pop    %r14
 2f6b870:	ret
 2f6b871:	mov    $0x8,%edi
 2f6b876:	mov    $0x1c028,%esi
 2f6b87b:	call   *0x4fab7(%rip)        # 2fbb338 <_DYNAMIC+0x278>
