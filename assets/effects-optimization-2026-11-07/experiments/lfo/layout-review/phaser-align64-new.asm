
@EXPERIMENT_ROOT@/experiments/layout/align64/phaser/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b200 <<standard_phaser::synth::Synthesizer>::new>:
 2f6b200:	push   %rbp
 2f6b201:	mov    %rsp,%rbp
 2f6b204:	push   %r15
 2f6b206:	push   %r14
 2f6b208:	push   %rbx
 2f6b209:	and    $0xffffffffffffffc0,%rsp
 2f6b20d:	sub    $0x40,%rsp
 2f6b211:	movq   $0x0,(%rsp)
 2f6b219:	mov    %rsp,%r11
 2f6b21c:	sub    $0x37000,%r11
 2f6b223:	sub    $0x1000,%rsp
 2f6b22a:	movq   $0x0,(%rsp)
 2f6b232:	cmp    %r11,%rsp
 2f6b235:	jne    2f6b223 <<standard_phaser::synth::Synthesizer>::new+0x23>
 2f6b237:	sub    $0xa80,%rsp
 2f6b23e:	lea    0x1bd00(%rsp),%r14
 2f6b246:	mov    %r14,%rdi
 2f6b249:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b24e:	mov    %rsp,%rbx
 2f6b251:	mov    0x500d0(%rip),%r15        # 2fbb328 <memcpy@GLIBC_2.14>
 2f6b258:	mov    $0xde8,%edx
 2f6b25d:	mov    %rbx,%rdi
 2f6b260:	mov    %r14,%rsi
 2f6b263:	call   *%r15
 2f6b266:	mov    %r14,%rdi
 2f6b269:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b26e:	lea    0xde8(%rsp),%rdi
 2f6b276:	mov    $0xde8,%edx
 2f6b27b:	mov    %r14,%rsi
 2f6b27e:	call   *%r15
 2f6b281:	mov    %r14,%rdi
 2f6b284:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b289:	lea    0x1bd0(%rsp),%rdi
 2f6b291:	mov    $0xde8,%edx
 2f6b296:	mov    %r14,%rsi
 2f6b299:	call   *%r15
 2f6b29c:	mov    %r14,%rdi
 2f6b29f:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2a4:	lea    0x29b8(%rsp),%rdi
 2f6b2ac:	mov    $0xde8,%edx
 2f6b2b1:	mov    %r14,%rsi
 2f6b2b4:	call   *%r15
 2f6b2b7:	mov    %r14,%rdi
 2f6b2ba:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2bf:	lea    0x37a0(%rsp),%rdi
 2f6b2c7:	mov    $0xde8,%edx
 2f6b2cc:	mov    %r14,%rsi
 2f6b2cf:	call   *%r15
 2f6b2d2:	mov    %r14,%rdi
 2f6b2d5:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2da:	lea    0x4588(%rsp),%rdi
 2f6b2e2:	mov    $0xde8,%edx
 2f6b2e7:	mov    %r14,%rsi
 2f6b2ea:	call   *%r15
 2f6b2ed:	mov    %r14,%rdi
 2f6b2f0:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2f5:	lea    0x5370(%rsp),%rdi
 2f6b2fd:	mov    $0xde8,%edx
 2f6b302:	mov    %r14,%rsi
 2f6b305:	call   *%r15
 2f6b308:	mov    %r14,%rdi
 2f6b30b:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b310:	lea    0x6158(%rsp),%rdi
 2f6b318:	mov    $0xde8,%edx
 2f6b31d:	mov    %r14,%rsi
 2f6b320:	call   *%r15
 2f6b323:	mov    %r14,%rdi
 2f6b326:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b32b:	lea    0x6f40(%rsp),%rdi
 2f6b333:	mov    $0xde8,%edx
 2f6b338:	mov    %r14,%rsi
 2f6b33b:	call   *%r15
 2f6b33e:	mov    %r14,%rdi
 2f6b341:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b346:	lea    0x7d28(%rsp),%rdi
 2f6b34e:	mov    $0xde8,%edx
 2f6b353:	mov    %r14,%rsi
 2f6b356:	call   *%r15
 2f6b359:	mov    %r14,%rdi
 2f6b35c:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b361:	lea    0x8b10(%rsp),%rdi
 2f6b369:	mov    $0xde8,%edx
 2f6b36e:	mov    %r14,%rsi
 2f6b371:	call   *%r15
 2f6b374:	mov    %r14,%rdi
 2f6b377:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b37c:	lea    0x98f8(%rsp),%rdi
 2f6b384:	mov    $0xde8,%edx
 2f6b389:	mov    %r14,%rsi
 2f6b38c:	call   *%r15
 2f6b38f:	mov    %r14,%rdi
 2f6b392:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b397:	lea    0xa6e0(%rsp),%rdi
 2f6b39f:	mov    $0xde8,%edx
 2f6b3a4:	mov    %r14,%rsi
 2f6b3a7:	call   *%r15
 2f6b3aa:	mov    %r14,%rdi
 2f6b3ad:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3b2:	lea    0xb4c8(%rsp),%rdi
 2f6b3ba:	mov    $0xde8,%edx
 2f6b3bf:	mov    %r14,%rsi
 2f6b3c2:	call   *%r15
 2f6b3c5:	mov    %r14,%rdi
 2f6b3c8:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3cd:	lea    0xc2b0(%rsp),%rdi
 2f6b3d5:	mov    $0xde8,%edx
 2f6b3da:	mov    %r14,%rsi
 2f6b3dd:	call   *%r15
 2f6b3e0:	mov    %r14,%rdi
 2f6b3e3:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3e8:	lea    0xd098(%rsp),%rdi
 2f6b3f0:	mov    $0xde8,%edx
 2f6b3f5:	mov    %r14,%rsi
 2f6b3f8:	call   *%r15
 2f6b3fb:	mov    %r14,%rdi
 2f6b3fe:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b403:	lea    0xde80(%rsp),%rdi
 2f6b40b:	mov    $0xde8,%edx
 2f6b410:	mov    %r14,%rsi
 2f6b413:	call   *%r15
 2f6b416:	mov    %r14,%rdi
 2f6b419:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b41e:	lea    0xec68(%rsp),%rdi
 2f6b426:	mov    $0xde8,%edx
 2f6b42b:	mov    %r14,%rsi
 2f6b42e:	call   *%r15
 2f6b431:	mov    %r14,%rdi
 2f6b434:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b439:	lea    0xfa50(%rsp),%rdi
 2f6b441:	mov    $0xde8,%edx
 2f6b446:	mov    %r14,%rsi
 2f6b449:	call   *%r15
 2f6b44c:	mov    %r14,%rdi
 2f6b44f:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b454:	lea    0x10838(%rsp),%rdi
 2f6b45c:	mov    $0xde8,%edx
 2f6b461:	mov    %r14,%rsi
 2f6b464:	call   *%r15
 2f6b467:	mov    %r14,%rdi
 2f6b46a:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b46f:	lea    0x11620(%rsp),%rdi
 2f6b477:	mov    $0xde8,%edx
 2f6b47c:	mov    %r14,%rsi
 2f6b47f:	call   *%r15
 2f6b482:	mov    %r14,%rdi
 2f6b485:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b48a:	lea    0x12408(%rsp),%rdi
 2f6b492:	mov    $0xde8,%edx
 2f6b497:	mov    %r14,%rsi
 2f6b49a:	call   *%r15
 2f6b49d:	mov    %r14,%rdi
 2f6b4a0:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4a5:	lea    0x131f0(%rsp),%rdi
 2f6b4ad:	mov    $0xde8,%edx
 2f6b4b2:	mov    %r14,%rsi
 2f6b4b5:	call   *%r15
 2f6b4b8:	mov    %r14,%rdi
 2f6b4bb:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4c0:	lea    0x13fd8(%rsp),%rdi
 2f6b4c8:	mov    $0xde8,%edx
 2f6b4cd:	mov    %r14,%rsi
 2f6b4d0:	call   *%r15
 2f6b4d3:	mov    %r14,%rdi
 2f6b4d6:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4db:	lea    0x14dc0(%rsp),%rdi
 2f6b4e3:	mov    $0xde8,%edx
 2f6b4e8:	mov    %r14,%rsi
 2f6b4eb:	call   *%r15
 2f6b4ee:	mov    %r14,%rdi
 2f6b4f1:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4f6:	lea    0x15ba8(%rsp),%rdi
 2f6b4fe:	mov    $0xde8,%edx
 2f6b503:	mov    %r14,%rsi
 2f6b506:	call   *%r15
 2f6b509:	mov    %r14,%rdi
 2f6b50c:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b511:	lea    0x16990(%rsp),%rdi
 2f6b519:	mov    $0xde8,%edx
 2f6b51e:	mov    %r14,%rsi
 2f6b521:	call   *%r15
 2f6b524:	mov    %r14,%rdi
 2f6b527:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b52c:	lea    0x17778(%rsp),%rdi
 2f6b534:	mov    $0xde8,%edx
 2f6b539:	mov    %r14,%rsi
 2f6b53c:	call   *%r15
 2f6b53f:	mov    %r14,%rdi
 2f6b542:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b547:	lea    0x18560(%rsp),%rdi
 2f6b54f:	mov    $0xde8,%edx
 2f6b554:	mov    %r14,%rsi
 2f6b557:	call   *%r15
 2f6b55a:	mov    %r14,%rdi
 2f6b55d:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b562:	lea    0x19348(%rsp),%rdi
 2f6b56a:	mov    $0xde8,%edx
 2f6b56f:	mov    %r14,%rsi
 2f6b572:	call   *%r15
 2f6b575:	mov    %r14,%rdi
 2f6b578:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b57d:	lea    0x1a130(%rsp),%rdi
 2f6b585:	mov    $0xde8,%edx
 2f6b58a:	mov    %r14,%rsi
 2f6b58d:	call   *%r15
 2f6b590:	mov    %r14,%rdi
 2f6b593:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b598:	lea    0x1af18(%rsp),%rdi
 2f6b5a0:	mov    $0xde8,%edx
 2f6b5a5:	mov    %r14,%rsi
 2f6b5a8:	call   *%r15
 2f6b5ab:	xorps  %xmm0,%xmm0
 2f6b5ae:	movaps %xmm0,0x37a00(%rsp)
 2f6b5b6:	movaps %xmm0,0x37a10(%rsp)
 2f6b5be:	movaps %xmm0,0x37a20(%rsp)
 2f6b5c6:	movaps %xmm0,0x37a30(%rsp)
 2f6b5ce:	movaps %xmm0,0x37a40(%rsp)
 2f6b5d6:	movaps %xmm0,0x37a50(%rsp)
 2f6b5de:	movaps %xmm0,0x37a60(%rsp)
 2f6b5e6:	lea    0x1bd00(%rsp),%rdi
 2f6b5ee:	mov    $0x1bd00,%edx
 2f6b5f3:	mov    %rbx,%rsi
 2f6b5f6:	call   *%r15
 2f6b5f9:	call   *0x4fd19(%rip)        # 2fbb318 <_DYNAMIC+0x248>
 2f6b5ff:	mov    $0x1c040,%edi
 2f6b604:	mov    $0x40,%esi
 2f6b609:	call   *0x4fd11(%rip)        # 2fbb320 <_DYNAMIC+0x250>
 2f6b60f:	test   %rax,%rax
 2f6b612:	je     2f6b881 <<standard_phaser::synth::Synthesizer>::new+0x681>
 2f6b618:	lea    0x1bd00(%rsp),%rsi
 2f6b620:	mov    $0x1bd70,%edx
 2f6b625:	mov    %rax,%rdi
 2f6b628:	mov    %rax,%rbx
 2f6b62b:	call   *0x4fcf7(%rip)        # 2fbb328 <memcpy@GLIBC_2.14>
 2f6b631:	movaps -0x2f64c88(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b638:	movaps %xmm0,0x1bd70(%rbx)
 2f6b63f:	movaps %xmm0,0x1bd80(%rbx)
 2f6b646:	xorps  %xmm2,%xmm2
 2f6b649:	movaps %xmm2,0x1bd90(%rbx)
 2f6b650:	movq   $0x0,0x1bda0(%rbx)
 2f6b65b:	movaps -0x2f64df2(%rip),%xmm0        # 6870 <__abi_tag+0x6574>
 2f6b662:	movups %xmm0,0x1bda8(%rbx)
 2f6b669:	movaps -0x2f64ea0(%rip),%xmm0        # 67d0 <__abi_tag+0x64d4>
 2f6b670:	movups %xmm0,0x1bdb8(%rbx)
 2f6b677:	movaps -0x2f64a5e(%rip),%xmm0        # 6c20 <__abi_tag+0x6924>
 2f6b67e:	movups %xmm0,0x1bdc8(%rbx)
 2f6b685:	movaps -0x2f64cfc(%rip),%xmm0        # 6990 <__abi_tag+0x6694>
 2f6b68c:	movups %xmm0,0x1bdd8(%rbx)
 2f6b693:	movaps -0x2f64f2a(%rip),%xmm0        # 6770 <__abi_tag+0x6474>
 2f6b69a:	movups %xmm0,0x1bde8(%rbx)
 2f6b6a1:	movb   $0x0,0x1bdf8(%rbx)
 2f6b6a8:	movl   $0x0,0x1be00(%rbx)
 2f6b6b2:	movaps -0x2f64b39(%rip),%xmm0        # 6b80 <__abi_tag+0x6884>
 2f6b6b9:	movups %xmm0,0x1be08(%rbx)
 2f6b6c0:	movb   $0x0,0x1be18(%rbx)
 2f6b6c7:	movq   $0x0,0x1be20(%rbx)
 2f6b6d2:	movq   $0x1,0x1be28(%rbx)
 2f6b6dd:	movq   $0x0,0x1be30(%rbx)
 2f6b6e8:	movsd  -0x2f649c8(%rip),%xmm1        # 6d28 <__abi_tag+0x6a2c>
 2f6b6f0:	movups %xmm1,0x1be38(%rbx)
 2f6b6f7:	movsd  -0x2f6496f(%rip),%xmm1        # 6d90 <__abi_tag+0x6a94>
 2f6b6ff:	movups %xmm1,0x1be48(%rbx)
 2f6b706:	movaps -0x2f6506d(%rip),%xmm1        # 66a0 <__abi_tag+0x63a4>
 2f6b70d:	movups %xmm1,0x1be58(%rbx)
 2f6b714:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b71e:	mov    %rax,0x1be68(%rbx)
 2f6b725:	movaps %xmm2,0x1be70(%rbx)
 2f6b72c:	movq   $0x0,0x1be80(%rbx)
 2f6b737:	movaps -0x2f64dce(%rip),%xmm1        # 6970 <__abi_tag+0x6674>
 2f6b73e:	movups %xmm1,0x1be88(%rbx)
 2f6b745:	movsd  -0x2f64745(%rip),%xmm1        # 7008 <__abi_tag+0x6d0c>
 2f6b74d:	movups %xmm1,0x1be98(%rbx)
 2f6b754:	movaps -0x2f64d0b(%rip),%xmm1        # 6a50 <__abi_tag+0x6754>
 2f6b75b:	movups %xmm1,0x1bea8(%rbx)
 2f6b762:	xorps  %xmm1,%xmm1
 2f6b765:	movhps -0x2f6486c(%rip),%xmm1        # 6f00 <__abi_tag+0x6c04>
 2f6b76c:	movups %xmm1,0x1beb8(%rbx)
 2f6b773:	movaps -0x2f6517a(%rip),%xmm1        # 6600 <__abi_tag+0x6304>
 2f6b77a:	movups %xmm1,0x1bec8(%rbx)
 2f6b781:	movsd  -0x2f648c9(%rip),%xmm1        # 6ec0 <__abi_tag+0x6bc4>
 2f6b789:	movups %xmm1,0x1bed8(%rbx)
 2f6b790:	movaps -0x2f64d37(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f6b797:	movups %xmm1,0x1bee8(%rbx)
 2f6b79e:	xorps  %xmm1,%xmm1
 2f6b7a1:	movhps -0x2f648e8(%rip),%xmm1        # 6ec0 <__abi_tag+0x6bc4>
 2f6b7a8:	movups %xmm1,0x1bef8(%rbx)
 2f6b7af:	movups %xmm2,0x1bf08(%rbx)
 2f6b7b6:	movabs $0x3fe0000000000000,%rax
 2f6b7c0:	mov    %rax,0x1bf18(%rbx)
 2f6b7c7:	movaps %xmm2,0x1bf20(%rbx)
 2f6b7ce:	movaps %xmm2,0x1bf30(%rbx)
 2f6b7d5:	movq   $0x0,0x1bf40(%rbx)
 2f6b7e0:	movsd  -0x2f64990(%rip),%xmm1        # 6e58 <__abi_tag+0x6b5c>
 2f6b7e8:	movups %xmm1,0x1bf48(%rbx)
 2f6b7ef:	movaps -0x2f64d46(%rip),%xmm1        # 6ab0 <__abi_tag+0x67b4>
 2f6b7f6:	movups %xmm1,0x1bf58(%rbx)
 2f6b7fd:	movaps -0x2f64b64(%rip),%xmm1        # 6ca0 <__abi_tag+0x69a4>
 2f6b804:	movups %xmm1,0x1bf68(%rbx)
 2f6b80b:	movaps -0x2f64b12(%rip),%xmm1        # 6d00 <__abi_tag+0x6a04>
 2f6b812:	movups %xmm1,0x1bf78(%rbx)
 2f6b819:	movups %xmm0,0x1bf88(%rbx)
 2f6b820:	movups %xmm0,0x1bf98(%rbx)
 2f6b827:	movups %xmm0,0x1bfa8(%rbx)
 2f6b82e:	movups %xmm0,0x1bfb8(%rbx)
 2f6b835:	movups %xmm0,0x1bfc8(%rbx)
 2f6b83c:	movups %xmm0,0x1bfd8(%rbx)
 2f6b843:	movups %xmm0,0x1bfe8(%rbx)
 2f6b84a:	movups %xmm0,0x1bff8(%rbx)
 2f6b851:	movups %xmm2,0x1c008(%rbx)
 2f6b858:	movabs $0x3ff0000000000000,%rax
 2f6b862:	mov    %rax,0x1c018(%rbx)
 2f6b869:	movl   $0x0,0x1c020(%rbx)
 2f6b873:	mov    %rbx,%rax
 2f6b876:	lea    -0x18(%rbp),%rsp
 2f6b87a:	pop    %rbx
 2f6b87b:	pop    %r14
 2f6b87d:	pop    %r15
 2f6b87f:	pop    %rbp
 2f6b880:	ret
 2f6b881:	mov    $0x40,%edi
 2f6b886:	mov    $0x1c040,%esi
 2f6b88b:	call   *0x4fab7(%rip)        # 2fbb348 <_DYNAMIC+0x278>
