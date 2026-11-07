
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b200 <<standard_phaser::synth::Synthesizer>::new>:
 2f6b200:	push   %rbp
 2f6b201:	mov    %rsp,%rbp
 2f6b204:	push   %r14
 2f6b206:	push   %rbx
 2f6b207:	and    $0xffffffffffffffc0,%rsp
 2f6b20b:	sub    $0x40,%rsp
 2f6b20f:	movq   $0x0,(%rsp)
 2f6b217:	mov    %rsp,%r11
 2f6b21a:	sub    $0x1c000,%r11
 2f6b221:	sub    $0x1000,%rsp
 2f6b228:	movq   $0x0,(%rsp)
 2f6b230:	cmp    %r11,%rsp
 2f6b233:	jne    2f6b221 <<standard_phaser::synth::Synthesizer>::new+0x21>
 2f6b235:	sub    $0xb00,%rsp
 2f6b23c:	lea    0x18(%rsp),%rbx
 2f6b241:	mov    %rbx,%rdi
 2f6b244:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b249:	lea    0xe00(%rsp),%rdi
 2f6b251:	mov    0x500c0(%rip),%r14        # 2fbb318 <memcpy@GLIBC_2.14>
 2f6b258:	mov    $0xde8,%edx
 2f6b25d:	mov    %rbx,%rsi
 2f6b260:	call   *%r14
 2f6b263:	mov    %rbx,%rdi
 2f6b266:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b26b:	lea    0x1be8(%rsp),%rdi
 2f6b273:	mov    $0xde8,%edx
 2f6b278:	mov    %rbx,%rsi
 2f6b27b:	call   *%r14
 2f6b27e:	mov    %rbx,%rdi
 2f6b281:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b286:	lea    0x29d0(%rsp),%rdi
 2f6b28e:	mov    $0xde8,%edx
 2f6b293:	mov    %rbx,%rsi
 2f6b296:	call   *%r14
 2f6b299:	mov    %rbx,%rdi
 2f6b29c:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2a1:	lea    0x37b8(%rsp),%rdi
 2f6b2a9:	mov    $0xde8,%edx
 2f6b2ae:	mov    %rbx,%rsi
 2f6b2b1:	call   *%r14
 2f6b2b4:	mov    %rbx,%rdi
 2f6b2b7:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2bc:	lea    0x45a0(%rsp),%rdi
 2f6b2c4:	mov    $0xde8,%edx
 2f6b2c9:	mov    %rbx,%rsi
 2f6b2cc:	call   *%r14
 2f6b2cf:	mov    %rbx,%rdi
 2f6b2d2:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2d7:	lea    0x5388(%rsp),%rdi
 2f6b2df:	mov    $0xde8,%edx
 2f6b2e4:	mov    %rbx,%rsi
 2f6b2e7:	call   *%r14
 2f6b2ea:	mov    %rbx,%rdi
 2f6b2ed:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2f2:	lea    0x6170(%rsp),%rdi
 2f6b2fa:	mov    $0xde8,%edx
 2f6b2ff:	mov    %rbx,%rsi
 2f6b302:	call   *%r14
 2f6b305:	mov    %rbx,%rdi
 2f6b308:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b30d:	lea    0x6f58(%rsp),%rdi
 2f6b315:	mov    $0xde8,%edx
 2f6b31a:	mov    %rbx,%rsi
 2f6b31d:	call   *%r14
 2f6b320:	mov    %rbx,%rdi
 2f6b323:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b328:	lea    0x7d40(%rsp),%rdi
 2f6b330:	mov    $0xde8,%edx
 2f6b335:	mov    %rbx,%rsi
 2f6b338:	call   *%r14
 2f6b33b:	mov    %rbx,%rdi
 2f6b33e:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b343:	lea    0x8b28(%rsp),%rdi
 2f6b34b:	mov    $0xde8,%edx
 2f6b350:	mov    %rbx,%rsi
 2f6b353:	call   *%r14
 2f6b356:	mov    %rbx,%rdi
 2f6b359:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b35e:	lea    0x9910(%rsp),%rdi
 2f6b366:	mov    $0xde8,%edx
 2f6b36b:	mov    %rbx,%rsi
 2f6b36e:	call   *%r14
 2f6b371:	mov    %rbx,%rdi
 2f6b374:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b379:	lea    0xa6f8(%rsp),%rdi
 2f6b381:	mov    $0xde8,%edx
 2f6b386:	mov    %rbx,%rsi
 2f6b389:	call   *%r14
 2f6b38c:	mov    %rbx,%rdi
 2f6b38f:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b394:	lea    0xb4e0(%rsp),%rdi
 2f6b39c:	mov    $0xde8,%edx
 2f6b3a1:	mov    %rbx,%rsi
 2f6b3a4:	call   *%r14
 2f6b3a7:	mov    %rbx,%rdi
 2f6b3aa:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3af:	lea    0xc2c8(%rsp),%rdi
 2f6b3b7:	mov    $0xde8,%edx
 2f6b3bc:	mov    %rbx,%rsi
 2f6b3bf:	call   *%r14
 2f6b3c2:	mov    %rbx,%rdi
 2f6b3c5:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3ca:	lea    0xd0b0(%rsp),%rdi
 2f6b3d2:	mov    $0xde8,%edx
 2f6b3d7:	mov    %rbx,%rsi
 2f6b3da:	call   *%r14
 2f6b3dd:	mov    %rbx,%rdi
 2f6b3e0:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3e5:	lea    0xde98(%rsp),%rdi
 2f6b3ed:	mov    $0xde8,%edx
 2f6b3f2:	mov    %rbx,%rsi
 2f6b3f5:	call   *%r14
 2f6b3f8:	mov    %rbx,%rdi
 2f6b3fb:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b400:	lea    0xec80(%rsp),%rdi
 2f6b408:	mov    $0xde8,%edx
 2f6b40d:	mov    %rbx,%rsi
 2f6b410:	call   *%r14
 2f6b413:	mov    %rbx,%rdi
 2f6b416:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b41b:	lea    0xfa68(%rsp),%rdi
 2f6b423:	mov    $0xde8,%edx
 2f6b428:	mov    %rbx,%rsi
 2f6b42b:	call   *%r14
 2f6b42e:	mov    %rbx,%rdi
 2f6b431:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b436:	lea    0x10850(%rsp),%rdi
 2f6b43e:	mov    $0xde8,%edx
 2f6b443:	mov    %rbx,%rsi
 2f6b446:	call   *%r14
 2f6b449:	mov    %rbx,%rdi
 2f6b44c:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b451:	lea    0x11638(%rsp),%rdi
 2f6b459:	mov    $0xde8,%edx
 2f6b45e:	mov    %rbx,%rsi
 2f6b461:	call   *%r14
 2f6b464:	mov    %rbx,%rdi
 2f6b467:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b46c:	lea    0x12420(%rsp),%rdi
 2f6b474:	mov    $0xde8,%edx
 2f6b479:	mov    %rbx,%rsi
 2f6b47c:	call   *%r14
 2f6b47f:	mov    %rbx,%rdi
 2f6b482:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b487:	lea    0x13208(%rsp),%rdi
 2f6b48f:	mov    $0xde8,%edx
 2f6b494:	mov    %rbx,%rsi
 2f6b497:	call   *%r14
 2f6b49a:	mov    %rbx,%rdi
 2f6b49d:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4a2:	lea    0x13ff0(%rsp),%rdi
 2f6b4aa:	mov    $0xde8,%edx
 2f6b4af:	mov    %rbx,%rsi
 2f6b4b2:	call   *%r14
 2f6b4b5:	mov    %rbx,%rdi
 2f6b4b8:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4bd:	lea    0x14dd8(%rsp),%rdi
 2f6b4c5:	mov    $0xde8,%edx
 2f6b4ca:	mov    %rbx,%rsi
 2f6b4cd:	call   *%r14
 2f6b4d0:	mov    %rbx,%rdi
 2f6b4d3:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4d8:	lea    0x15bc0(%rsp),%rdi
 2f6b4e0:	mov    $0xde8,%edx
 2f6b4e5:	mov    %rbx,%rsi
 2f6b4e8:	call   *%r14
 2f6b4eb:	mov    %rbx,%rdi
 2f6b4ee:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4f3:	lea    0x169a8(%rsp),%rdi
 2f6b4fb:	mov    $0xde8,%edx
 2f6b500:	mov    %rbx,%rsi
 2f6b503:	call   *%r14
 2f6b506:	mov    %rbx,%rdi
 2f6b509:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b50e:	lea    0x17790(%rsp),%rdi
 2f6b516:	mov    $0xde8,%edx
 2f6b51b:	mov    %rbx,%rsi
 2f6b51e:	call   *%r14
 2f6b521:	mov    %rbx,%rdi
 2f6b524:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b529:	lea    0x18578(%rsp),%rdi
 2f6b531:	mov    $0xde8,%edx
 2f6b536:	mov    %rbx,%rsi
 2f6b539:	call   *%r14
 2f6b53c:	mov    %rbx,%rdi
 2f6b53f:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b544:	lea    0x19360(%rsp),%rdi
 2f6b54c:	mov    $0xde8,%edx
 2f6b551:	mov    %rbx,%rsi
 2f6b554:	call   *%r14
 2f6b557:	mov    %rbx,%rdi
 2f6b55a:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b55f:	lea    0x1a148(%rsp),%rdi
 2f6b567:	mov    $0xde8,%edx
 2f6b56c:	mov    %rbx,%rsi
 2f6b56f:	call   *%r14
 2f6b572:	mov    %rbx,%rdi
 2f6b575:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b57a:	lea    0x1af30(%rsp),%rdi
 2f6b582:	mov    $0xde8,%edx
 2f6b587:	mov    %rbx,%rsi
 2f6b58a:	call   *%r14
 2f6b58d:	mov    %rbx,%rdi
 2f6b590:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b595:	lea    0x1bd18(%rsp),%rdi
 2f6b59d:	mov    $0xde8,%edx
 2f6b5a2:	mov    %rbx,%rsi
 2f6b5a5:	call   *%r14
 2f6b5a8:	xorps  %xmm0,%xmm0
 2f6b5ab:	movups %xmm0,0x1c(%rsp)
 2f6b5b0:	call   *0x4fd52(%rip)        # 2fbb308 <_DYNAMIC+0x248>
 2f6b5b6:	mov    $0x1c040,%edi
 2f6b5bb:	mov    $0x40,%esi
 2f6b5c0:	call   *0x4fd4a(%rip)        # 2fbb310 <_DYNAMIC+0x250>
 2f6b5c6:	test   %rax,%rax
 2f6b5c9:	je     2f6b876 <<standard_phaser::synth::Synthesizer>::new+0x676>
 2f6b5cf:	lea    0xe00(%rsp),%rsi
 2f6b5d7:	mov    $0x1bd00,%edx
 2f6b5dc:	mov    %rax,%rdi
 2f6b5df:	mov    %rax,%rbx
 2f6b5e2:	call   *0x4fd30(%rip)        # 2fbb318 <memcpy@GLIBC_2.14>
 2f6b5e8:	movq   $0x0,0x1bd00(%rbx)
 2f6b5f3:	movq   $0x1,0x1bd08(%rbx)
 2f6b5fe:	movq   $0x0,0x1bd10(%rbx)
 2f6b609:	movsd  -0x2f648e9(%rip),%xmm0        # 6d28 <__abi_tag+0x6a2c>
 2f6b611:	movups %xmm0,0x1bd18(%rbx)
 2f6b618:	movsd  -0x2f64890(%rip),%xmm0        # 6d90 <__abi_tag+0x6a94>
 2f6b620:	movups %xmm0,0x1bd28(%rbx)
 2f6b627:	movaps -0x2f64f8e(%rip),%xmm0        # 66a0 <__abi_tag+0x63a4>
 2f6b62e:	movups %xmm0,0x1bd38(%rbx)
 2f6b635:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b63f:	mov    %rax,0x1bd48(%rbx)
 2f6b646:	xorps  %xmm2,%xmm2
 2f6b649:	movaps %xmm2,0x1bd50(%rbx)
 2f6b650:	movq   $0x0,0x1bd60(%rbx)
 2f6b65b:	movaps -0x2f64cf2(%rip),%xmm0        # 6970 <__abi_tag+0x6674>
 2f6b662:	movups %xmm0,0x1bd68(%rbx)
 2f6b669:	movsd  -0x2f64669(%rip),%xmm0        # 7008 <__abi_tag+0x6d0c>
 2f6b671:	movups %xmm0,0x1bd78(%rbx)
 2f6b678:	movaps -0x2f64c2f(%rip),%xmm0        # 6a50 <__abi_tag+0x6754>
 2f6b67f:	movups %xmm0,0x1bd88(%rbx)
 2f6b686:	xorps  %xmm0,%xmm0
 2f6b689:	movhps -0x2f64790(%rip),%xmm0        # 6f00 <__abi_tag+0x6c04>
 2f6b690:	movups %xmm0,0x1bd98(%rbx)
 2f6b697:	movaps -0x2f6509e(%rip),%xmm0        # 6600 <__abi_tag+0x6304>
 2f6b69e:	movups %xmm0,0x1bda8(%rbx)
 2f6b6a5:	movsd  -0x2f647ed(%rip),%xmm0        # 6ec0 <__abi_tag+0x6bc4>
 2f6b6ad:	movups %xmm0,0x1bdb8(%rbx)
 2f6b6b4:	movaps -0x2f64c5b(%rip),%xmm0        # 6a60 <__abi_tag+0x6764>
 2f6b6bb:	movups %xmm0,0x1bdc8(%rbx)
 2f6b6c2:	xorps  %xmm0,%xmm0
 2f6b6c5:	movhps -0x2f6480c(%rip),%xmm0        # 6ec0 <__abi_tag+0x6bc4>
 2f6b6cc:	movups %xmm0,0x1bdd8(%rbx)
 2f6b6d3:	movups %xmm2,0x1bde8(%rbx)
 2f6b6da:	movabs $0x3fe0000000000000,%rax
 2f6b6e4:	mov    %rax,0x1bdf8(%rbx)
 2f6b6eb:	movaps %xmm2,0x1be10(%rbx)
 2f6b6f2:	movaps %xmm2,0x1be00(%rbx)
 2f6b6f9:	movq   $0x0,0x1be20(%rbx)
 2f6b704:	movsd  -0x2f648b4(%rip),%xmm0        # 6e58 <__abi_tag+0x6b5c>
 2f6b70c:	movups %xmm0,0x1be28(%rbx)
 2f6b713:	movaps -0x2f64c6a(%rip),%xmm0        # 6ab0 <__abi_tag+0x67b4>
 2f6b71a:	movups %xmm0,0x1be38(%rbx)
 2f6b721:	movaps -0x2f64a88(%rip),%xmm0        # 6ca0 <__abi_tag+0x69a4>
 2f6b728:	movups %xmm0,0x1be48(%rbx)
 2f6b72f:	movaps -0x2f64a36(%rip),%xmm0        # 6d00 <__abi_tag+0x6a04>
 2f6b736:	movups %xmm0,0x1be58(%rbx)
 2f6b73d:	movaps -0x2f64bc4(%rip),%xmm0        # 6b80 <__abi_tag+0x6884>
 2f6b744:	movups %xmm0,0x1be68(%rbx)
 2f6b74b:	movups %xmm0,0x1be78(%rbx)
 2f6b752:	movups %xmm0,0x1be88(%rbx)
 2f6b759:	movups %xmm0,0x1be98(%rbx)
 2f6b760:	movups %xmm0,0x1bea8(%rbx)
 2f6b767:	movups %xmm0,0x1beb8(%rbx)
 2f6b76e:	movups %xmm0,0x1bec8(%rbx)
 2f6b775:	movups %xmm0,0x1bed8(%rbx)
 2f6b77c:	movl   $0x0,0x1bee8(%rbx)
 2f6b786:	movups 0x18(%rsp),%xmm1
 2f6b78b:	movups %xmm1,0x1beec(%rbx)
 2f6b792:	mov    0x28(%rsp),%eax
 2f6b796:	mov    %eax,0x1befc(%rbx)
 2f6b79c:	movaps %xmm0,0x1bf00(%rbx)
 2f6b7a3:	movabs $0x3ff0000000000000,%rax
 2f6b7ad:	mov    %rax,0x1bf10(%rbx)
 2f6b7b4:	movb   $0x0,0x1bf18(%rbx)
 2f6b7bb:	movaps %xmm2,0x1bf80(%rbx)
 2f6b7c2:	movaps %xmm2,0x1bf70(%rbx)
 2f6b7c9:	movaps %xmm2,0x1bf60(%rbx)
 2f6b7d0:	movaps %xmm2,0x1bf50(%rbx)
 2f6b7d7:	movaps %xmm2,0x1bf40(%rbx)
 2f6b7de:	movaps %xmm2,0x1bf30(%rbx)
 2f6b7e5:	movaps %xmm2,0x1bf20(%rbx)
 2f6b7ec:	movaps -0x2f64e43(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b7f3:	movaps %xmm0,0x1bf90(%rbx)
 2f6b7fa:	movaps %xmm0,0x1bfa0(%rbx)
 2f6b801:	movaps %xmm2,0x1bfb0(%rbx)
 2f6b808:	movq   $0x0,0x1bfc0(%rbx)
 2f6b813:	movaps -0x2f64faa(%rip),%xmm0        # 6870 <__abi_tag+0x6574>
 2f6b81a:	movups %xmm0,0x1bfc8(%rbx)
 2f6b821:	movaps -0x2f65058(%rip),%xmm0        # 67d0 <__abi_tag+0x64d4>
 2f6b828:	movups %xmm0,0x1bfd8(%rbx)
 2f6b82f:	movaps -0x2f64c16(%rip),%xmm0        # 6c20 <__abi_tag+0x6924>
 2f6b836:	movups %xmm0,0x1bfe8(%rbx)
 2f6b83d:	movaps -0x2f64eb4(%rip),%xmm0        # 6990 <__abi_tag+0x6694>
 2f6b844:	movups %xmm0,0x1bff8(%rbx)
 2f6b84b:	movaps -0x2f650e2(%rip),%xmm0        # 6770 <__abi_tag+0x6474>
 2f6b852:	movups %xmm0,0x1c008(%rbx)
 2f6b859:	movb   $0x0,0x1c018(%rbx)
 2f6b860:	movl   $0x0,0x1c020(%rbx)
 2f6b86a:	mov    %rbx,%rax
 2f6b86d:	lea    -0x10(%rbp),%rsp
 2f6b871:	pop    %rbx
 2f6b872:	pop    %r14
 2f6b874:	pop    %rbp
 2f6b875:	ret
 2f6b876:	mov    $0x40,%edi
 2f6b87b:	mov    $0x1c040,%esi
 2f6b880:	call   *0x4fab2(%rip)        # 2fbb338 <_DYNAMIC+0x278>
