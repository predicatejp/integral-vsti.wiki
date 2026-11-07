
@EXPERIMENT_ROOT@/round1/standard-after/standard-phaser:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b200 <<standard_phaser::synth::Synthesizer>::new>:
 2f6b200:	push   %r15
 2f6b202:	push   %r14
 2f6b204:	push   %rbx
 2f6b205:	mov    %rsp,%r11
 2f6b208:	sub    $0x37000,%r11
 2f6b20f:	sub    $0x1000,%rsp
 2f6b216:	movq   $0x0,(%rsp)
 2f6b21e:	cmp    %r11,%rsp
 2f6b221:	jne    2f6b20f <<standard_phaser::synth::Synthesizer>::new+0xf>
 2f6b223:	sub    $0xa70,%rsp
 2f6b22a:	lea    0x1bd00(%rsp),%r14
 2f6b232:	mov    %r14,%rdi
 2f6b235:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b23a:	mov    %rsp,%rbx
 2f6b23d:	mov    0x500c4(%rip),%r15        # 2fbb308 <memcpy@GLIBC_2.14>
 2f6b244:	mov    $0xde8,%edx
 2f6b249:	mov    %rbx,%rdi
 2f6b24c:	mov    %r14,%rsi
 2f6b24f:	call   *%r15
 2f6b252:	mov    %r14,%rdi
 2f6b255:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b25a:	lea    0xde8(%rsp),%rdi
 2f6b262:	mov    $0xde8,%edx
 2f6b267:	mov    %r14,%rsi
 2f6b26a:	call   *%r15
 2f6b26d:	mov    %r14,%rdi
 2f6b270:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b275:	lea    0x1bd0(%rsp),%rdi
 2f6b27d:	mov    $0xde8,%edx
 2f6b282:	mov    %r14,%rsi
 2f6b285:	call   *%r15
 2f6b288:	mov    %r14,%rdi
 2f6b28b:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b290:	lea    0x29b8(%rsp),%rdi
 2f6b298:	mov    $0xde8,%edx
 2f6b29d:	mov    %r14,%rsi
 2f6b2a0:	call   *%r15
 2f6b2a3:	mov    %r14,%rdi
 2f6b2a6:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2ab:	lea    0x37a0(%rsp),%rdi
 2f6b2b3:	mov    $0xde8,%edx
 2f6b2b8:	mov    %r14,%rsi
 2f6b2bb:	call   *%r15
 2f6b2be:	mov    %r14,%rdi
 2f6b2c1:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2c6:	lea    0x4588(%rsp),%rdi
 2f6b2ce:	mov    $0xde8,%edx
 2f6b2d3:	mov    %r14,%rsi
 2f6b2d6:	call   *%r15
 2f6b2d9:	mov    %r14,%rdi
 2f6b2dc:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2e1:	lea    0x5370(%rsp),%rdi
 2f6b2e9:	mov    $0xde8,%edx
 2f6b2ee:	mov    %r14,%rsi
 2f6b2f1:	call   *%r15
 2f6b2f4:	mov    %r14,%rdi
 2f6b2f7:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b2fc:	lea    0x6158(%rsp),%rdi
 2f6b304:	mov    $0xde8,%edx
 2f6b309:	mov    %r14,%rsi
 2f6b30c:	call   *%r15
 2f6b30f:	mov    %r14,%rdi
 2f6b312:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b317:	lea    0x6f40(%rsp),%rdi
 2f6b31f:	mov    $0xde8,%edx
 2f6b324:	mov    %r14,%rsi
 2f6b327:	call   *%r15
 2f6b32a:	mov    %r14,%rdi
 2f6b32d:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b332:	lea    0x7d28(%rsp),%rdi
 2f6b33a:	mov    $0xde8,%edx
 2f6b33f:	mov    %r14,%rsi
 2f6b342:	call   *%r15
 2f6b345:	mov    %r14,%rdi
 2f6b348:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b34d:	lea    0x8b10(%rsp),%rdi
 2f6b355:	mov    $0xde8,%edx
 2f6b35a:	mov    %r14,%rsi
 2f6b35d:	call   *%r15
 2f6b360:	mov    %r14,%rdi
 2f6b363:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b368:	lea    0x98f8(%rsp),%rdi
 2f6b370:	mov    $0xde8,%edx
 2f6b375:	mov    %r14,%rsi
 2f6b378:	call   *%r15
 2f6b37b:	mov    %r14,%rdi
 2f6b37e:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b383:	lea    0xa6e0(%rsp),%rdi
 2f6b38b:	mov    $0xde8,%edx
 2f6b390:	mov    %r14,%rsi
 2f6b393:	call   *%r15
 2f6b396:	mov    %r14,%rdi
 2f6b399:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b39e:	lea    0xb4c8(%rsp),%rdi
 2f6b3a6:	mov    $0xde8,%edx
 2f6b3ab:	mov    %r14,%rsi
 2f6b3ae:	call   *%r15
 2f6b3b1:	mov    %r14,%rdi
 2f6b3b4:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3b9:	lea    0xc2b0(%rsp),%rdi
 2f6b3c1:	mov    $0xde8,%edx
 2f6b3c6:	mov    %r14,%rsi
 2f6b3c9:	call   *%r15
 2f6b3cc:	mov    %r14,%rdi
 2f6b3cf:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3d4:	lea    0xd098(%rsp),%rdi
 2f6b3dc:	mov    $0xde8,%edx
 2f6b3e1:	mov    %r14,%rsi
 2f6b3e4:	call   *%r15
 2f6b3e7:	mov    %r14,%rdi
 2f6b3ea:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b3ef:	lea    0xde80(%rsp),%rdi
 2f6b3f7:	mov    $0xde8,%edx
 2f6b3fc:	mov    %r14,%rsi
 2f6b3ff:	call   *%r15
 2f6b402:	mov    %r14,%rdi
 2f6b405:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b40a:	lea    0xec68(%rsp),%rdi
 2f6b412:	mov    $0xde8,%edx
 2f6b417:	mov    %r14,%rsi
 2f6b41a:	call   *%r15
 2f6b41d:	mov    %r14,%rdi
 2f6b420:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b425:	lea    0xfa50(%rsp),%rdi
 2f6b42d:	mov    $0xde8,%edx
 2f6b432:	mov    %r14,%rsi
 2f6b435:	call   *%r15
 2f6b438:	mov    %r14,%rdi
 2f6b43b:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b440:	lea    0x10838(%rsp),%rdi
 2f6b448:	mov    $0xde8,%edx
 2f6b44d:	mov    %r14,%rsi
 2f6b450:	call   *%r15
 2f6b453:	mov    %r14,%rdi
 2f6b456:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b45b:	lea    0x11620(%rsp),%rdi
 2f6b463:	mov    $0xde8,%edx
 2f6b468:	mov    %r14,%rsi
 2f6b46b:	call   *%r15
 2f6b46e:	mov    %r14,%rdi
 2f6b471:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b476:	lea    0x12408(%rsp),%rdi
 2f6b47e:	mov    $0xde8,%edx
 2f6b483:	mov    %r14,%rsi
 2f6b486:	call   *%r15
 2f6b489:	mov    %r14,%rdi
 2f6b48c:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b491:	lea    0x131f0(%rsp),%rdi
 2f6b499:	mov    $0xde8,%edx
 2f6b49e:	mov    %r14,%rsi
 2f6b4a1:	call   *%r15
 2f6b4a4:	mov    %r14,%rdi
 2f6b4a7:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4ac:	lea    0x13fd8(%rsp),%rdi
 2f6b4b4:	mov    $0xde8,%edx
 2f6b4b9:	mov    %r14,%rsi
 2f6b4bc:	call   *%r15
 2f6b4bf:	mov    %r14,%rdi
 2f6b4c2:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4c7:	lea    0x14dc0(%rsp),%rdi
 2f6b4cf:	mov    $0xde8,%edx
 2f6b4d4:	mov    %r14,%rsi
 2f6b4d7:	call   *%r15
 2f6b4da:	mov    %r14,%rdi
 2f6b4dd:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4e2:	lea    0x15ba8(%rsp),%rdi
 2f6b4ea:	mov    $0xde8,%edx
 2f6b4ef:	mov    %r14,%rsi
 2f6b4f2:	call   *%r15
 2f6b4f5:	mov    %r14,%rdi
 2f6b4f8:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b4fd:	lea    0x16990(%rsp),%rdi
 2f6b505:	mov    $0xde8,%edx
 2f6b50a:	mov    %r14,%rsi
 2f6b50d:	call   *%r15
 2f6b510:	mov    %r14,%rdi
 2f6b513:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b518:	lea    0x17778(%rsp),%rdi
 2f6b520:	mov    $0xde8,%edx
 2f6b525:	mov    %r14,%rsi
 2f6b528:	call   *%r15
 2f6b52b:	mov    %r14,%rdi
 2f6b52e:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b533:	lea    0x18560(%rsp),%rdi
 2f6b53b:	mov    $0xde8,%edx
 2f6b540:	mov    %r14,%rsi
 2f6b543:	call   *%r15
 2f6b546:	mov    %r14,%rdi
 2f6b549:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b54e:	lea    0x19348(%rsp),%rdi
 2f6b556:	mov    $0xde8,%edx
 2f6b55b:	mov    %r14,%rsi
 2f6b55e:	call   *%r15
 2f6b561:	mov    %r14,%rdi
 2f6b564:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b569:	lea    0x1a130(%rsp),%rdi
 2f6b571:	mov    $0xde8,%edx
 2f6b576:	mov    %r14,%rsi
 2f6b579:	call   *%r15
 2f6b57c:	mov    %r14,%rdi
 2f6b57f:	call   2f65ec0 <<standard_phaser::voice::Voice>::new>
 2f6b584:	lea    0x1af18(%rsp),%rdi
 2f6b58c:	mov    $0xde8,%edx
 2f6b591:	mov    %r14,%rsi
 2f6b594:	call   *%r15
 2f6b597:	xorps  %xmm0,%xmm0
 2f6b59a:	movups %xmm0,0x37a00(%rsp)
 2f6b5a2:	movups %xmm0,0x37a10(%rsp)
 2f6b5aa:	movups %xmm0,0x37a20(%rsp)
 2f6b5b2:	movups %xmm0,0x37a30(%rsp)
 2f6b5ba:	movups %xmm0,0x37a40(%rsp)
 2f6b5c2:	movups %xmm0,0x37a50(%rsp)
 2f6b5ca:	movups %xmm0,0x37a60(%rsp)
 2f6b5d2:	lea    0x1bd00(%rsp),%rdi
 2f6b5da:	mov    $0x1bd00,%edx
 2f6b5df:	mov    %rbx,%rsi
 2f6b5e2:	call   *%r15
 2f6b5e5:	call   *0x4fd0d(%rip)        # 2fbb2f8 <_DYNAMIC+0x248>
 2f6b5eb:	mov    $0x1c028,%edi
 2f6b5f0:	mov    $0x8,%esi
 2f6b5f5:	call   *0x4fd05(%rip)        # 2fbb300 <_DYNAMIC+0x250>
 2f6b5fb:	test   %rax,%rax
 2f6b5fe:	je     2f6b86f <<standard_phaser::synth::Synthesizer>::new+0x66f>
 2f6b604:	lea    0x1bd00(%rsp),%rsi
 2f6b60c:	mov    $0x1bd70,%edx
 2f6b611:	mov    %rax,%rdi
 2f6b614:	mov    %rax,%rbx
 2f6b617:	call   *0x4fceb(%rip)        # 2fbb308 <memcpy@GLIBC_2.14>
 2f6b61d:	movaps -0x2f64c74(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b624:	movups %xmm0,0x1bd70(%rbx)
 2f6b62b:	movups %xmm0,0x1bd80(%rbx)
 2f6b632:	xorps  %xmm2,%xmm2
 2f6b635:	movups %xmm2,0x1bd90(%rbx)
 2f6b63c:	movq   $0x0,0x1bda0(%rbx)
 2f6b647:	movaps -0x2f64dde(%rip),%xmm0        # 6870 <__abi_tag+0x6574>
 2f6b64e:	movups %xmm0,0x1bda8(%rbx)
 2f6b655:	movaps -0x2f64e8c(%rip),%xmm0        # 67d0 <__abi_tag+0x64d4>
 2f6b65c:	movups %xmm0,0x1bdb8(%rbx)
 2f6b663:	movaps -0x2f64a4a(%rip),%xmm0        # 6c20 <__abi_tag+0x6924>
 2f6b66a:	movups %xmm0,0x1bdc8(%rbx)
 2f6b671:	movaps -0x2f64ce8(%rip),%xmm0        # 6990 <__abi_tag+0x6694>
 2f6b678:	movups %xmm0,0x1bdd8(%rbx)
 2f6b67f:	movaps -0x2f64f16(%rip),%xmm0        # 6770 <__abi_tag+0x6474>
 2f6b686:	movups %xmm0,0x1bde8(%rbx)
 2f6b68d:	movb   $0x0,0x1bdf8(%rbx)
 2f6b694:	movl   $0x0,0x1be00(%rbx)
 2f6b69e:	movaps -0x2f64b25(%rip),%xmm0        # 6b80 <__abi_tag+0x6884>
 2f6b6a5:	movups %xmm0,0x1be08(%rbx)
 2f6b6ac:	movb   $0x0,0x1be18(%rbx)
 2f6b6b3:	movq   $0x0,0x1be20(%rbx)
 2f6b6be:	movq   $0x1,0x1be28(%rbx)
 2f6b6c9:	movq   $0x0,0x1be30(%rbx)
 2f6b6d4:	movsd  -0x2f649b4(%rip),%xmm1        # 6d28 <__abi_tag+0x6a2c>
 2f6b6dc:	movups %xmm1,0x1be38(%rbx)
 2f6b6e3:	movsd  -0x2f6495b(%rip),%xmm1        # 6d90 <__abi_tag+0x6a94>
 2f6b6eb:	movups %xmm1,0x1be48(%rbx)
 2f6b6f2:	movaps -0x2f65059(%rip),%xmm1        # 66a0 <__abi_tag+0x63a4>
 2f6b6f9:	movups %xmm1,0x1be58(%rbx)
 2f6b700:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b70a:	mov    %rax,0x1be68(%rbx)
 2f6b711:	movups %xmm2,0x1be70(%rbx)
 2f6b718:	movq   $0x0,0x1be80(%rbx)
 2f6b723:	movaps -0x2f64dba(%rip),%xmm1        # 6970 <__abi_tag+0x6674>
 2f6b72a:	movups %xmm1,0x1be88(%rbx)
 2f6b731:	movsd  -0x2f64731(%rip),%xmm1        # 7008 <__abi_tag+0x6d0c>
 2f6b739:	movups %xmm1,0x1be98(%rbx)
 2f6b740:	movaps -0x2f64cf7(%rip),%xmm1        # 6a50 <__abi_tag+0x6754>
 2f6b747:	movups %xmm1,0x1bea8(%rbx)
 2f6b74e:	xorps  %xmm1,%xmm1
 2f6b751:	movhps -0x2f64858(%rip),%xmm1        # 6f00 <__abi_tag+0x6c04>
 2f6b758:	movups %xmm1,0x1beb8(%rbx)
 2f6b75f:	movaps -0x2f65166(%rip),%xmm1        # 6600 <__abi_tag+0x6304>
 2f6b766:	movups %xmm1,0x1bec8(%rbx)
 2f6b76d:	movsd  -0x2f648b5(%rip),%xmm1        # 6ec0 <__abi_tag+0x6bc4>
 2f6b775:	movups %xmm1,0x1bed8(%rbx)
 2f6b77c:	movaps -0x2f64d23(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f6b783:	movups %xmm1,0x1bee8(%rbx)
 2f6b78a:	xorps  %xmm1,%xmm1
 2f6b78d:	movhps -0x2f648d4(%rip),%xmm1        # 6ec0 <__abi_tag+0x6bc4>
 2f6b794:	movups %xmm1,0x1bef8(%rbx)
 2f6b79b:	movups %xmm2,0x1bf08(%rbx)
 2f6b7a2:	movabs $0x3fe0000000000000,%rax
 2f6b7ac:	mov    %rax,0x1bf18(%rbx)
 2f6b7b3:	movups %xmm2,0x1bf20(%rbx)
 2f6b7ba:	movups %xmm2,0x1bf30(%rbx)
 2f6b7c1:	movq   $0x0,0x1bf40(%rbx)
 2f6b7cc:	movsd  -0x2f6497c(%rip),%xmm1        # 6e58 <__abi_tag+0x6b5c>
 2f6b7d4:	movups %xmm1,0x1bf48(%rbx)
 2f6b7db:	movaps -0x2f64d32(%rip),%xmm1        # 6ab0 <__abi_tag+0x67b4>
 2f6b7e2:	movups %xmm1,0x1bf58(%rbx)
 2f6b7e9:	movaps -0x2f64b50(%rip),%xmm1        # 6ca0 <__abi_tag+0x69a4>
 2f6b7f0:	movups %xmm1,0x1bf68(%rbx)
 2f6b7f7:	movaps -0x2f64afe(%rip),%xmm1        # 6d00 <__abi_tag+0x6a04>
 2f6b7fe:	movups %xmm1,0x1bf78(%rbx)
 2f6b805:	movups %xmm0,0x1bf88(%rbx)
 2f6b80c:	movups %xmm0,0x1bf98(%rbx)
 2f6b813:	movups %xmm0,0x1bfa8(%rbx)
 2f6b81a:	movups %xmm0,0x1bfb8(%rbx)
 2f6b821:	movups %xmm0,0x1bfc8(%rbx)
 2f6b828:	movups %xmm0,0x1bfd8(%rbx)
 2f6b82f:	movups %xmm0,0x1bfe8(%rbx)
 2f6b836:	movups %xmm0,0x1bff8(%rbx)
 2f6b83d:	movups %xmm2,0x1c008(%rbx)
 2f6b844:	movabs $0x3ff0000000000000,%rax
 2f6b84e:	mov    %rax,0x1c018(%rbx)
 2f6b855:	movl   $0x0,0x1c020(%rbx)
 2f6b85f:	mov    %rbx,%rax
 2f6b862:	add    $0x37a70,%rsp
 2f6b869:	pop    %rbx
 2f6b86a:	pop    %r14
 2f6b86c:	pop    %r15
 2f6b86e:	ret
 2f6b86f:	mov    $0x8,%edi
 2f6b874:	mov    $0x1c028,%esi
 2f6b879:	call   *0x4faa9(%rip)        # 2fbb328 <_DYNAMIC+0x278>
