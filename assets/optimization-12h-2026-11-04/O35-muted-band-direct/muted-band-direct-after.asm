0000000002f5a2e0 <<standard::voice::Voice>::generate_sample>:
 2f5a2e0:	55                   	push   %rbp
 2f5a2e1:	41 57                	push   %r15
 2f5a2e3:	41 56                	push   %r14
 2f5a2e5:	41 55                	push   %r13
 2f5a2e7:	41 54                	push   %r12
 2f5a2e9:	53                   	push   %rbx
 2f5a2ea:	48 81 ec 48 01 00 00 	sub    $0x148,%rsp
 2f5a2f1:	49 89 cd             	mov    %rcx,%r13
 2f5a2f4:	49 89 d7             	mov    %rdx,%r15
 2f5a2f7:	49 89 f6             	mov    %rsi,%r14
 2f5a2fa:	49 89 fc             	mov    %rdi,%r12
 2f5a2fd:	66 0f 2e 86 10 0d 00 	ucomisd 0xd10(%rsi),%xmm0
 2f5a304:	00 
 2f5a305:	66 48 0f 7e c3       	movq   %xmm0,%rbx
 2f5a30a:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f5a30f:	75 06                	jne    2f5a317 <<standard::voice::Voice>::generate_sample+0x37>
 2f5a311:	0f 8b 99 00 00 00    	jnp    2f5a3b0 <<standard::voice::Voice>::generate_sample+0xd0>
 2f5a317:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rax
 2f5a31e:	ff ff 7f 
 2f5a321:	48 21 d8             	and    %rbx,%rax
 2f5a324:	48 b9 00 00 00 00 00 	movabs $0xfff0000000000000,%rcx
 2f5a32b:	00 f0 ff 
 2f5a32e:	48 01 c1             	add    %rax,%rcx
 2f5a331:	48 c1 e9 35          	shr    $0x35,%rcx
 2f5a335:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5a33b:	0f 92 c0             	setb   %al
 2f5a33e:	48 85 db             	test   %rbx,%rbx
 2f5a341:	0f 99 c1             	setns  %cl
 2f5a344:	20 c1                	and    %al,%cl
 2f5a346:	48 8d 43 ff          	lea    -0x1(%rbx),%rax
 2f5a34a:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffff,%rdx
 2f5a351:	ff 0f 00 
 2f5a354:	48 39 d0             	cmp    %rdx,%rax
 2f5a357:	0f 92 c0             	setb   %al
 2f5a35a:	08 c8                	or     %cl,%al
 2f5a35c:	0f 84 bf 1b 00 00    	je     2f5bf21 <<standard::voice::Voice>::generate_sample+0x1c41>
 2f5a362:	41 c6 86 e6 0d 00 00 	movb   $0x0,0xde6(%r14)
 2f5a369:	00 
 2f5a36a:	f2 41 0f 11 86 10 0d 	movsd  %xmm0,0xd10(%r14)
 2f5a371:	00 00 
 2f5a373:	49 8d b6 20 0d 00 00 	lea    0xd20(%r14),%rsi
 2f5a37a:	f2 41 0f 10 8e 18 0d 	movsd  0xd18(%r14),%xmm1
 2f5a381:	00 00 
 2f5a383:	4c 89 f7             	mov    %r14,%rdi
 2f5a386:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a38b:	e8 00 7e 01 00       	call   2f72190 <<standard::envelope::Envelope>::set_input>
 2f5a390:	49 8d be a8 01 00 00 	lea    0x1a8(%r14),%rdi
 2f5a397:	49 8d b6 98 0d 00 00 	lea    0xd98(%r14),%rsi
 2f5a39e:	f2 0f 10 0d 62 c1 0a 	movsd  -0x2f53e9e(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5a3a5:	fd 
 2f5a3a6:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a3ab:	e8 e0 7d 01 00       	call   2f72190 <<standard::envelope::Envelope>::set_input>
 2f5a3b0:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a3b4:	49 83 3e 00          	cmpq   $0x0,(%r14)
 2f5a3b8:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a3bc:	74 27                	je     2f5a3e5 <<standard::voice::Voice>::generate_sample+0x105>
 2f5a3be:	41 80 be 82 00 00 00 	cmpb   $0x0,0x82(%r14)
 2f5a3c5:	00 
 2f5a3c6:	0f 85 27 22 00 00    	jne    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x2313>
 2f5a3cc:	49 83 7e 68 00       	cmpq   $0x0,0x68(%r14)
 2f5a3d1:	75 0c                	jne    2f5a3df <<standard::voice::Voice>::generate_sample+0xff>
 2f5a3d3:	4c 89 f7             	mov    %r14,%rdi
 2f5a3d6:	e8 45 76 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5a3db:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a3df:	f2 41 0f 10 46 50    	movsd  0x50(%r14),%xmm0
 2f5a3e5:	4c 89 7c 24 08       	mov    %r15,0x8(%rsp)
 2f5a3ea:	49 8d ae a8 01 00 00 	lea    0x1a8(%r14),%rbp
 2f5a3f1:	49 83 be a8 01 00 00 	cmpq   $0x0,0x1a8(%r14)
 2f5a3f8:	00 
 2f5a3f9:	66 0f 29 44 24 60    	movapd %xmm0,0x60(%rsp)
 2f5a3ff:	74 29                	je     2f5a42a <<standard::voice::Voice>::generate_sample+0x14a>
 2f5a401:	41 80 be 2a 02 00 00 	cmpb   $0x0,0x22a(%r14)
 2f5a408:	00 
 2f5a409:	0f 85 f1 21 00 00    	jne    2f5c600 <<standard::voice::Voice>::generate_sample+0x2320>
 2f5a40f:	49 83 be 10 02 00 00 	cmpq   $0x0,0x210(%r14)
 2f5a416:	00 
 2f5a417:	75 08                	jne    2f5a421 <<standard::voice::Voice>::generate_sample+0x141>
 2f5a419:	48 89 ef             	mov    %rbp,%rdi
 2f5a41c:	e8 ff 75 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5a421:	f2 41 0f 10 8e f8 01 	movsd  0x1f8(%r14),%xmm1
 2f5a428:	00 00 
 2f5a42a:	48 89 9c 24 b0 00 00 	mov    %rbx,0xb0(%rsp)
 2f5a431:	00 
 2f5a432:	41 0f b6 9e e5 0d 00 	movzbl 0xde5(%r14),%ebx
 2f5a439:	00 
 2f5a43a:	84 db                	test   %bl,%bl
 2f5a43c:	74 46                	je     2f5a484 <<standard::voice::Voice>::generate_sample+0x1a4>
 2f5a43e:	f2 41 0f 59 8e c0 0d 	mulsd  0xdc0(%r14),%xmm1
 2f5a445:	00 00 
 2f5a447:	66 41 0f 2e 8e c8 0d 	ucomisd 0xdc8(%r14),%xmm1
 2f5a44e:	00 00 
 2f5a450:	75 02                	jne    2f5a454 <<standard::voice::Voice>::generate_sample+0x174>
 2f5a452:	7b 30                	jnp    2f5a484 <<standard::voice::Voice>::generate_sample+0x1a4>
 2f5a454:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5a458:	f2 0f 5e 05 58 c1 0a 	divsd  -0x2f53ea8(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f5a45f:	fd 
 2f5a460:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f5a466:	ff 15 84 ed 05 00    	call   *0x5ed84(%rip)        # 2fb91f0 <exp2@GLIBC_2.29>
 2f5a46c:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f5a472:	f2 41 0f 11 8e c8 0d 	movsd  %xmm1,0xdc8(%r14)
 2f5a479:	00 00 
 2f5a47b:	f2 41 0f 11 86 d0 0d 	movsd  %xmm0,0xdd0(%r14)
 2f5a482:	00 00 
 2f5a484:	41 80 be 80 00 00 00 	cmpb   $0x0,0x80(%r14)
 2f5a48b:	00 
 2f5a48c:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a491:	0f 29 84 24 d0 00 00 	movaps %xmm0,0xd0(%rsp)
 2f5a498:	00 
 2f5a499:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a49e:	0f 29 84 24 e0 00 00 	movaps %xmm0,0xe0(%rsp)
 2f5a4a5:	00 
 2f5a4a6:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4ab:	0f 29 84 24 f0 00 00 	movaps %xmm0,0xf0(%rsp)
 2f5a4b2:	00 
 2f5a4b3:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4b8:	0f 29 84 24 00 01 00 	movaps %xmm0,0x100(%rsp)
 2f5a4bf:	00 
 2f5a4c0:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4c5:	0f 29 84 24 10 01 00 	movaps %xmm0,0x110(%rsp)
 2f5a4cc:	00 
 2f5a4cd:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4d2:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
 2f5a4d9:	00 
 2f5a4da:	66 41 0f 10 45 00    	movupd 0x0(%r13),%xmm0
 2f5a4e0:	66 0f 29 84 24 30 01 	movapd %xmm0,0x130(%rsp)
 2f5a4e7:	00 00 
 2f5a4e9:	0f 84 d1 17 00 00    	je     2f5bcc0 <<standard::voice::Voice>::generate_sample+0x19e0>
 2f5a4ef:	4c 89 a4 24 a8 00 00 	mov    %r12,0xa8(%rsp)
 2f5a4f6:	00 
 2f5a4f7:	41 0f b6 86 e6 0d 00 	movzbl 0xde6(%r14),%eax
 2f5a4fe:	00 
 2f5a4ff:	48 c7 84 24 b8 00 00 	movq   $0x0,0xb8(%rsp)
 2f5a506:	00 00 00 00 00 
 2f5a50b:	66 41 0f 10 86 e0 0c 	movupd 0xce0(%r14),%xmm0
 2f5a512:	00 00 
 2f5a514:	66 0f 11 84 24 c0 00 	movupd %xmm0,0xc0(%rsp)
 2f5a51b:	00 00 
 2f5a51d:	4d 8d ae 58 09 00 00 	lea    0x958(%r14),%r13
 2f5a524:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5a528:	31 db                	xor    %ebx,%ebx
 2f5a52a:	0f b6 e8             	movzbl %al,%ebp
 2f5a52d:	f2 44 0f 10 1d d2 bf 	movsd  -0x2f5402e(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5a534:	0a fd 
 2f5a536:	f2 44 0f 10 25 d1 bf 	movsd  -0x2f5402f(%rip),%xmm12        # 6510 <__abi_tag+0x6214>
 2f5a53d:	0a fd 
 2f5a53f:	f2 44 0f 10 2d f0 be 	movsd  -0x2f54110(%rip),%xmm13        # 6438 <__abi_tag+0x613c>
 2f5a546:	0a fd 
 2f5a548:	66 44 0f 28 0d 9f c1 	movapd -0x2f53e61(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5a54f:	0a fd 
 2f5a551:	f2 44 0f 10 05 06 c1 	movsd  -0x2f53efa(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5a558:	0a fd 
 2f5a55a:	41 ba ff 03 00 00    	mov    $0x3ff,%r10d
 2f5a560:	4c 8d 1d b1 f5 83 ff 	lea    -0x7c0a4f(%rip),%r11        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a567:	4c 8d 8c 24 d0 00 00 	lea    0xd0(%rsp),%r9
 2f5a56e:	00 
 2f5a56f:	45 31 e4             	xor    %r12d,%r12d
 2f5a572:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a576:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a57a:	66 0f 29 4c 24 10    	movapd %xmm1,0x10(%rsp)
 2f5a580:	eb 34                	jmp    2f5a5b6 <<standard::voice::Voice>::generate_sample+0x2d6>
 2f5a582:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5a586:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f5a58a:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5a58e:	66 0f 28 54 24 10    	movapd 0x10(%rsp),%xmm2
 2f5a594:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f5a598:	66 0f 29 54 24 10    	movapd %xmm2,0x10(%rsp)
 2f5a59e:	49 ff cc             	dec    %r12
 2f5a5a1:	49 81 c5 a8 fc ff ff 	add    $0xfffffffffffffca8,%r13
 2f5a5a8:	48 83 c3 d8          	add    $0xffffffffffffffd8,%rbx
 2f5a5ac:	49 83 fc fd          	cmp    $0xfffffffffffffffd,%r12
 2f5a5b0:	0f 84 28 17 00 00    	je     2f5bcde <<standard::voice::Voice>::generate_sample+0x19fe>
 2f5a5b6:	41 c6 84 1e a7 02 00 	movb   $0x1,0x2a7(%r14,%rbx,1)
 2f5a5bd:	00 01 
 2f5a5bf:	f2 41 0f 11 84 1e 90 	movsd  %xmm0,0x290(%r14,%rbx,1)
 2f5a5c6:	02 00 00 
 2f5a5c9:	4d 85 e4             	test   %r12,%r12
 2f5a5cc:	74 22                	je     2f5a5f0 <<standard::voice::Voice>::generate_sample+0x310>
 2f5a5ce:	f2 43 0f 10 84 e6 f0 	movsd  0xcf0(%r14,%r12,8),%xmm0
 2f5a5d5:	0c 00 00 
 2f5a5d8:	f2 0f c2 c5 04       	cmpneqsd %xmm5,%xmm0
 2f5a5dd:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5a5e2:	83 e0 01             	and    $0x1,%eax
 2f5a5e5:	eb 0b                	jmp    2f5a5f2 <<standard::voice::Voice>::generate_sample+0x312>
 2f5a5e7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 2f5a5ee:	00 00 
 2f5a5f0:	31 c0                	xor    %eax,%eax
 2f5a5f2:	4d 8d 3c 1e          	lea    (%r14,%rbx,1),%r15
 2f5a5f6:	49 81 c7 80 02 00 00 	add    $0x280,%r15
 2f5a5fd:	41 88 84 1e a6 02 00 	mov    %al,0x2a6(%r14,%rbx,1)
 2f5a604:	00 
 2f5a605:	41 8d 44 24 02       	lea    0x2(%r12),%eax
 2f5a60a:	0f b6 c0             	movzbl %al,%eax
 2f5a60d:	0f a3 c5             	bt     %eax,%ebp
 2f5a610:	72 56                	jb     2f5a668 <<standard::voice::Voice>::generate_sample+0x388>
 2f5a612:	4c 89 ef             	mov    %r13,%rdi
 2f5a615:	4c 89 fe             	mov    %r15,%rsi
 2f5a618:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a61d:	e8 1e 15 01 00       	call   2f6bb40 <<standard::oscillator::Oscillator>::prepare_sample>
 2f5a622:	4c 8d 8c 24 d0 00 00 	lea    0xd0(%rsp),%r9
 2f5a629:	00 
 2f5a62a:	4c 8d 1d e7 f4 83 ff 	lea    -0x7c0b19(%rip),%r11        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a631:	41 ba ff 03 00 00    	mov    $0x3ff,%r10d
 2f5a637:	f2 44 0f 10 05 20 c0 	movsd  -0x2f53fe0(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5a63e:	0a fd 
 2f5a640:	66 44 0f 28 0d a7 c0 	movapd -0x2f53f59(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5a647:	0a fd 
 2f5a649:	f2 44 0f 10 2d e6 bd 	movsd  -0x2f5421a(%rip),%xmm13        # 6438 <__abi_tag+0x613c>
 2f5a650:	0a fd 
 2f5a652:	f2 44 0f 10 25 b5 be 	movsd  -0x2f5414b(%rip),%xmm12        # 6510 <__abi_tag+0x6214>
 2f5a659:	0a fd 
 2f5a65b:	f2 44 0f 10 1d a4 be 	movsd  -0x2f5415c(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5a662:	0a fd 
 2f5a664:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5a668:	49 8d 04 1e          	lea    (%r14,%rbx,1),%rax
 2f5a66c:	f2 43 0f 10 84 e6 d8 	movsd  0xcd8(%r14,%r12,8),%xmm0
 2f5a673:	0c 00 00 
 2f5a676:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5a67a:	0f 85 b0 00 00 00    	jne    2f5a730 <<standard::voice::Voice>::generate_sample+0x450>
 2f5a680:	0f 8a aa 00 00 00    	jp     2f5a730 <<standard::voice::Voice>::generate_sample+0x450>
 2f5a686:	f2 42 0f 10 84 e4 c8 	movsd  0xc8(%rsp,%r12,8),%xmm0
 2f5a68d:	00 00 00 
 2f5a690:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5a694:	0f b6 88 a7 02 00 00 	movzbl 0x2a7(%rax),%ecx
 2f5a69b:	0f 85 96 00 00 00    	jne    2f5a737 <<standard::voice::Voice>::generate_sample+0x457>
 2f5a6a1:	0f 8a 90 00 00 00    	jp     2f5a737 <<standard::voice::Voice>::generate_sample+0x457>
 2f5a6a7:	84 c9                	test   %cl,%cl
 2f5a6a9:	0f 84 fe 00 00 00    	je     2f5a7ad <<standard::voice::Voice>::generate_sample+0x4cd>
 2f5a6af:	41 0f b6 84 1e a4 02 	movzbl 0x2a4(%r14,%rbx,1),%eax
 2f5a6b6:	00 00 
 2f5a6b8:	83 f8 04             	cmp    $0x4,%eax
 2f5a6bb:	0f 84 3e 04 00 00    	je     2f5aaff <<standard::voice::Voice>::generate_sample+0x81f>
 2f5a6c1:	85 c0                	test   %eax,%eax
 2f5a6c3:	41 80 bc 1e a6 02 00 	cmpb   $0x0,0x2a6(%r14,%rbx,1)
 2f5a6ca:	00 00 
 2f5a6cc:	0f 84 8d 05 00 00    	je     2f5ac5f <<standard::voice::Voice>::generate_sample+0x97f>
 2f5a6d2:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5a6d7:	4c 89 ee             	mov    %r13,%rsi
 2f5a6da:	4c 89 fa             	mov    %r15,%rdx
 2f5a6dd:	e8 9e ff 00 00       	call   2f6a680 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5a6e2:	4c 8d 8c 24 d0 00 00 	lea    0xd0(%rsp),%r9
 2f5a6e9:	00 
 2f5a6ea:	4c 8d 1d 27 f4 83 ff 	lea    -0x7c0bd9(%rip),%r11        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a6f1:	41 ba ff 03 00 00    	mov    $0x3ff,%r10d
 2f5a6f7:	f2 44 0f 10 05 60 bf 	movsd  -0x2f540a0(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5a6fe:	0a fd 
 2f5a700:	66 44 0f 28 0d e7 bf 	movapd -0x2f54019(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5a707:	0a fd 
 2f5a709:	f2 44 0f 10 2d 26 bd 	movsd  -0x2f542da(%rip),%xmm13        # 6438 <__abi_tag+0x613c>
 2f5a710:	0a fd 
 2f5a712:	f2 44 0f 10 25 f5 bd 	movsd  -0x2f5420b(%rip),%xmm12        # 6510 <__abi_tag+0x6214>
 2f5a719:	0a fd 
 2f5a71b:	f2 44 0f 10 1d e4 bd 	movsd  -0x2f5421c(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5a722:	0a fd 
 2f5a724:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5a728:	e9 20 05 00 00       	jmp    2f5ac4d <<standard::voice::Voice>::generate_sample+0x96d>
 2f5a72d:	0f 1f 00             	nopl   (%rax)
 2f5a730:	0f b6 88 a7 02 00 00 	movzbl 0x2a7(%rax),%ecx
 2f5a737:	84 c9                	test   %cl,%cl
 2f5a739:	74 45                	je     2f5a780 <<standard::voice::Voice>::generate_sample+0x4a0>
 2f5a73b:	41 0f b6 8c 1e a4 02 	movzbl 0x2a4(%r14,%rbx,1),%ecx
 2f5a742:	00 00 
 2f5a744:	83 f9 04             	cmp    $0x4,%ecx
 2f5a747:	74 75                	je     2f5a7be <<standard::voice::Voice>::generate_sample+0x4de>
 2f5a749:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a74d:	85 c9                	test   %ecx,%ecx
 2f5a74f:	0f 85 3e 03 00 00    	jne    2f5aa93 <<standard::voice::Voice>::generate_sample+0x7b3>
 2f5a755:	41 80 bc 1e a6 02 00 	cmpb   $0x0,0x2a6(%r14,%rbx,1)
 2f5a75c:	00 00 
 2f5a75e:	0f 84 9c 06 00 00    	je     2f5ae00 <<standard::voice::Voice>::generate_sample+0xb20>
 2f5a764:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5a769:	4c 89 ee             	mov    %r13,%rsi
 2f5a76c:	4c 89 fa             	mov    %r15,%rdx
 2f5a76f:	e8 1c 02 01 00       	call   2f6a990 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5a774:	e9 2a 03 00 00       	jmp    2f5aaa3 <<standard::voice::Voice>::generate_sample+0x7c3>
 2f5a779:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f5a780:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5a787:	00 
 2f5a788:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a78c:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
 2f5a792:	66 0f 29 44 24 40    	movapd %xmm0,0x40(%rsp)
 2f5a798:	66 0f 29 44 24 30    	movapd %xmm0,0x30(%rsp)
 2f5a79e:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f5a7a4:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a7a8:	e9 99 0d 00 00       	jmp    2f5b546 <<standard::voice::Voice>::generate_sample+0x1266>
 2f5a7ad:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5a7b4:	00 
 2f5a7b5:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a7b9:	e9 e0 fd ff ff       	jmp    2f5a59e <<standard::voice::Voice>::generate_sample+0x2be>
 2f5a7be:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5a7c5:	00 
 2f5a7c6:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5a7cd:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a7d1:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f5a7d8:	00 00 
 2f5a7da:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5a7e1:	00 00 
 2f5a7e3:	66 0f 29 44 24 70    	movapd %xmm0,0x70(%rsp)
 2f5a7e9:	48 c7 84 24 a0 00 00 	movq   $0x0,0xa0(%rsp)
 2f5a7f0:	00 00 00 00 00 
 2f5a7f5:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5a7f9:	0f 83 cc 1d 00 00    	jae    2f5c5cb <<standard::voice::Voice>::generate_sample+0x22eb>
 2f5a7ff:	48 85 f6             	test   %rsi,%rsi
 2f5a802:	0f 84 39 02 00 00    	je     2f5aa41 <<standard::voice::Voice>::generate_sample+0x761>
 2f5a808:	49 8b 8d a8 02 00 00 	mov    0x2a8(%r13),%rcx
 2f5a80f:	49 8b 85 b0 02 00 00 	mov    0x2b0(%r13),%rax
 2f5a816:	49 8b 95 c0 02 00 00 	mov    0x2c0(%r13),%rdx
 2f5a81d:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a821:	49 89 c1             	mov    %rax,%r9
 2f5a824:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a828:	49 8b bd b8 02 00 00 	mov    0x2b8(%r13),%rdi
 2f5a82f:	48 31 cf             	xor    %rcx,%rdi
 2f5a832:	48 31 c2             	xor    %rax,%rdx
 2f5a835:	48 31 f8             	xor    %rdi,%rax
 2f5a838:	48 31 d1             	xor    %rdx,%rcx
 2f5a83b:	4c 31 cf             	xor    %r9,%rdi
 2f5a83e:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a842:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a846:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a849:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a84e:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a853:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a857:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a85c:	f2 0f 11 44 24 70    	movsd  %xmm0,0x70(%rsp)
 2f5a862:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5a866:	0f 84 b1 01 00 00    	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a86c:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a870:	49 89 c1             	mov    %rax,%r9
 2f5a873:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a877:	48 31 cf             	xor    %rcx,%rdi
 2f5a87a:	48 31 c2             	xor    %rax,%rdx
 2f5a87d:	48 31 f8             	xor    %rdi,%rax
 2f5a880:	48 31 d1             	xor    %rdx,%rcx
 2f5a883:	4c 31 cf             	xor    %r9,%rdi
 2f5a886:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a88a:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a88e:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a891:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a896:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a89b:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a89f:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a8a4:	f2 0f 11 44 24 78    	movsd  %xmm0,0x78(%rsp)
 2f5a8aa:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5a8ae:	0f 84 69 01 00 00    	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a8b4:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a8b8:	49 89 c1             	mov    %rax,%r9
 2f5a8bb:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a8bf:	48 31 cf             	xor    %rcx,%rdi
 2f5a8c2:	48 31 c2             	xor    %rax,%rdx
 2f5a8c5:	48 31 f8             	xor    %rdi,%rax
 2f5a8c8:	48 31 d1             	xor    %rdx,%rcx
 2f5a8cb:	4c 31 cf             	xor    %r9,%rdi
 2f5a8ce:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a8d2:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a8d6:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a8d9:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a8de:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a8e3:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a8e7:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a8ec:	f2 0f 11 84 24 80 00 	movsd  %xmm0,0x80(%rsp)
 2f5a8f3:	00 00 
 2f5a8f5:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5a8f9:	0f 84 1e 01 00 00    	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a8ff:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a903:	49 89 c1             	mov    %rax,%r9
 2f5a906:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a90a:	48 31 cf             	xor    %rcx,%rdi
 2f5a90d:	48 31 c2             	xor    %rax,%rdx
 2f5a910:	48 31 f8             	xor    %rdi,%rax
 2f5a913:	48 31 d1             	xor    %rdx,%rcx
 2f5a916:	4c 31 cf             	xor    %r9,%rdi
 2f5a919:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a91d:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a921:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a924:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a929:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a92e:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a932:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a937:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f5a93e:	00 00 
 2f5a940:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5a944:	0f 84 d3 00 00 00    	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a94a:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a94e:	49 89 c1             	mov    %rax,%r9
 2f5a951:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a955:	48 31 cf             	xor    %rcx,%rdi
 2f5a958:	48 31 c2             	xor    %rax,%rdx
 2f5a95b:	48 31 f8             	xor    %rdi,%rax
 2f5a95e:	48 31 d1             	xor    %rdx,%rcx
 2f5a961:	4c 31 cf             	xor    %r9,%rdi
 2f5a964:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a968:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a96c:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a96f:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a974:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a979:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a97d:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a982:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5a989:	00 00 
 2f5a98b:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5a98f:	0f 84 88 00 00 00    	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a995:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a999:	49 89 c1             	mov    %rax,%r9
 2f5a99c:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a9a0:	48 31 cf             	xor    %rcx,%rdi
 2f5a9a3:	48 31 c2             	xor    %rax,%rdx
 2f5a9a6:	48 31 f8             	xor    %rdi,%rax
 2f5a9a9:	48 31 d1             	xor    %rdx,%rcx
 2f5a9ac:	4c 31 cf             	xor    %r9,%rdi
 2f5a9af:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a9b3:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a9b7:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a9ba:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a9bf:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5a9c4:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a9c8:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5a9cd:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5a9d4:	00 00 
 2f5a9d6:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5a9da:	74 41                	je     2f5aa1d <<standard::voice::Voice>::generate_sample+0x73d>
 2f5a9dc:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a9e0:	49 89 c1             	mov    %rax,%r9
 2f5a9e3:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a9e7:	48 31 cf             	xor    %rcx,%rdi
 2f5a9ea:	48 31 c2             	xor    %rax,%rdx
 2f5a9ed:	48 31 f8             	xor    %rdi,%rax
 2f5a9f0:	48 31 d1             	xor    %rdx,%rcx
 2f5a9f3:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a9f7:	4c 31 cf             	xor    %r9,%rdi
 2f5a9fa:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a9fe:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5aa01:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5aa06:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f5aa0b:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5aa0f:	f2 41 0f 58 c5       	addsd  %xmm13,%xmm0
 2f5aa14:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5aa1b:	00 00 
 2f5aa1d:	49 89 8d a8 02 00 00 	mov    %rcx,0x2a8(%r13)
 2f5aa24:	49 89 95 c0 02 00 00 	mov    %rdx,0x2c0(%r13)
 2f5aa2b:	49 89 85 b0 02 00 00 	mov    %rax,0x2b0(%r13)
 2f5aa32:	49 89 bd b8 02 00 00 	mov    %rdi,0x2b8(%r13)
 2f5aa39:	4c 8d 8c 24 d0 00 00 	lea    0xd0(%rsp),%r9
 2f5aa40:	00 
 2f5aa41:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
 2f5aa48:	00 
 2f5aa49:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
 2f5aa4e:	66 0f 28 44 24 70    	movapd 0x70(%rsp),%xmm0
 2f5aa54:	66 0f 28 8c 24 80 00 	movapd 0x80(%rsp),%xmm1
 2f5aa5b:	00 00 
 2f5aa5d:	66 0f 28 94 24 90 00 	movapd 0x90(%rsp),%xmm2
 2f5aa64:	00 00 
 2f5aa66:	66 0f 29 54 24 40    	movapd %xmm2,0x40(%rsp)
 2f5aa6c:	66 0f 29 4c 24 30    	movapd %xmm1,0x30(%rsp)
 2f5aa72:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f5aa78:	48 89 74 24 58       	mov    %rsi,0x58(%rsp)
 2f5aa7d:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5aa84:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5aa88:	0f 82 32 09 00 00    	jb     2f5b3c0 <<standard::voice::Voice>::generate_sample+0x10e0>
 2f5aa8e:	e9 10 1b 00 00       	jmp    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5aa93:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5aa98:	4c 89 ee             	mov    %r13,%rsi
 2f5aa9b:	4c 89 fa             	mov    %r15,%rdx
 2f5aa9e:	e8 4d 0b 01 00       	call   2f6b5f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5aaa3:	4c 8d 8c 24 d0 00 00 	lea    0xd0(%rsp),%r9
 2f5aaaa:	00 
 2f5aaab:	4c 8d 1d 66 f0 83 ff 	lea    -0x7c0f9a(%rip),%r11        # 2799b18 <standard::oscillator::tables::SINE>
 2f5aab2:	41 ba ff 03 00 00    	mov    $0x3ff,%r10d
 2f5aab8:	f2 44 0f 10 05 9f bb 	movsd  -0x2f54461(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5aabf:	0a fd 
 2f5aac1:	66 44 0f 28 0d 26 bc 	movapd -0x2f543da(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5aac8:	0a fd 
 2f5aaca:	f2 44 0f 10 2d 65 b9 	movsd  -0x2f5469b(%rip),%xmm13        # 6438 <__abi_tag+0x613c>
 2f5aad1:	0a fd 
 2f5aad3:	f2 44 0f 10 25 34 ba 	movsd  -0x2f545cc(%rip),%xmm12        # 6510 <__abi_tag+0x6214>
 2f5aada:	0a fd 
 2f5aadc:	f2 44 0f 10 1d 23 ba 	movsd  -0x2f545dd(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5aae3:	0a fd 
 2f5aae5:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5aae9:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5aaf0:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5aaf4:	0f 82 c6 08 00 00    	jb     2f5b3c0 <<standard::voice::Voice>::generate_sample+0x10e0>
 2f5aafa:	e9 a4 1a 00 00       	jmp    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5aaff:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5ab06:	00 
 2f5ab07:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ab0e:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ab12:	0f 83 b3 1a 00 00    	jae    2f5c5cb <<standard::voice::Voice>::generate_sample+0x22eb>
 2f5ab18:	48 85 f6             	test   %rsi,%rsi
 2f5ab1b:	0f 84 2c 01 00 00    	je     2f5ac4d <<standard::voice::Voice>::generate_sample+0x96d>
 2f5ab21:	49 8b 85 a8 02 00 00 	mov    0x2a8(%r13),%rax
 2f5ab28:	49 8b 8d b0 02 00 00 	mov    0x2b0(%r13),%rcx
 2f5ab2f:	49 89 c8             	mov    %rcx,%r8
 2f5ab32:	49 c1 e0 11          	shl    $0x11,%r8
 2f5ab36:	49 8b 95 b8 02 00 00 	mov    0x2b8(%r13),%rdx
 2f5ab3d:	48 31 c2             	xor    %rax,%rdx
 2f5ab40:	48 89 d7             	mov    %rdx,%rdi
 2f5ab43:	48 31 cf             	xor    %rcx,%rdi
 2f5ab46:	49 33 8d c0 02 00 00 	xor    0x2c0(%r13),%rcx
 2f5ab4d:	48 31 c8             	xor    %rcx,%rax
 2f5ab50:	4c 31 c2             	xor    %r8,%rdx
 2f5ab53:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5ab57:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5ab5b:	0f 84 be 00 00 00    	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5ab61:	49 89 f8             	mov    %rdi,%r8
 2f5ab64:	49 c1 e0 11          	shl    $0x11,%r8
 2f5ab68:	48 31 c2             	xor    %rax,%rdx
 2f5ab6b:	48 31 f9             	xor    %rdi,%rcx
 2f5ab6e:	48 31 d7             	xor    %rdx,%rdi
 2f5ab71:	48 31 c8             	xor    %rcx,%rax
 2f5ab74:	4c 31 c2             	xor    %r8,%rdx
 2f5ab77:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5ab7b:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5ab7f:	0f 84 9a 00 00 00    	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5ab85:	49 89 f8             	mov    %rdi,%r8
 2f5ab88:	49 c1 e0 11          	shl    $0x11,%r8
 2f5ab8c:	48 31 c2             	xor    %rax,%rdx
 2f5ab8f:	48 31 f9             	xor    %rdi,%rcx
 2f5ab92:	48 31 d7             	xor    %rdx,%rdi
 2f5ab95:	48 31 c8             	xor    %rcx,%rax
 2f5ab98:	4c 31 c2             	xor    %r8,%rdx
 2f5ab9b:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5ab9f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5aba3:	74 7a                	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5aba5:	49 89 f8             	mov    %rdi,%r8
 2f5aba8:	49 c1 e0 11          	shl    $0x11,%r8
 2f5abac:	48 31 c2             	xor    %rax,%rdx
 2f5abaf:	48 31 f9             	xor    %rdi,%rcx
 2f5abb2:	48 31 d7             	xor    %rdx,%rdi
 2f5abb5:	48 31 c8             	xor    %rcx,%rax
 2f5abb8:	4c 31 c2             	xor    %r8,%rdx
 2f5abbb:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5abbf:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5abc3:	74 5a                	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5abc5:	49 89 f8             	mov    %rdi,%r8
 2f5abc8:	49 c1 e0 11          	shl    $0x11,%r8
 2f5abcc:	48 31 c2             	xor    %rax,%rdx
 2f5abcf:	48 31 f9             	xor    %rdi,%rcx
 2f5abd2:	48 31 d7             	xor    %rdx,%rdi
 2f5abd5:	48 31 c8             	xor    %rcx,%rax
 2f5abd8:	4c 31 c2             	xor    %r8,%rdx
 2f5abdb:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5abdf:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5abe3:	74 3a                	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5abe5:	49 89 f8             	mov    %rdi,%r8
 2f5abe8:	49 c1 e0 11          	shl    $0x11,%r8
 2f5abec:	48 31 c2             	xor    %rax,%rdx
 2f5abef:	48 31 f9             	xor    %rdi,%rcx
 2f5abf2:	48 31 d7             	xor    %rdx,%rdi
 2f5abf5:	48 31 c8             	xor    %rcx,%rax
 2f5abf8:	4c 31 c2             	xor    %r8,%rdx
 2f5abfb:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5abff:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5ac03:	74 1a                	je     2f5ac1f <<standard::voice::Voice>::generate_sample+0x93f>
 2f5ac05:	48 89 fe             	mov    %rdi,%rsi
 2f5ac08:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5ac0c:	48 31 c2             	xor    %rax,%rdx
 2f5ac0f:	48 31 f9             	xor    %rdi,%rcx
 2f5ac12:	48 31 d7             	xor    %rdx,%rdi
 2f5ac15:	48 31 c8             	xor    %rcx,%rax
 2f5ac18:	48 31 f2             	xor    %rsi,%rdx
 2f5ac1b:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5ac1f:	49 89 85 a8 02 00 00 	mov    %rax,0x2a8(%r13)
 2f5ac26:	49 89 8d c0 02 00 00 	mov    %rcx,0x2c0(%r13)
 2f5ac2d:	49 89 bd b0 02 00 00 	mov    %rdi,0x2b0(%r13)
 2f5ac34:	49 89 95 b8 02 00 00 	mov    %rdx,0x2b8(%r13)
 2f5ac3b:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ac42:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ac46:	72 30                	jb     2f5ac78 <<standard::voice::Voice>::generate_sample+0x998>
 2f5ac48:	e9 56 19 00 00       	jmp    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5ac4d:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ac54:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ac58:	72 1e                	jb     2f5ac78 <<standard::voice::Voice>::generate_sample+0x998>
 2f5ac5a:	e9 44 19 00 00       	jmp    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5ac5f:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5ac66:	00 
 2f5ac67:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ac6e:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ac72:	0f 83 2b 19 00 00    	jae    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5ac78:	48 85 f6             	test   %rsi,%rsi
 2f5ac7b:	0f 84 76 01 00 00    	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5ac81:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5ac88:	00 00 
 2f5ac8a:	f2 41 0f 58 85 18 03 	addsd  0x318(%r13),%xmm0
 2f5ac91:	00 00 
 2f5ac93:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5ac98:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ac9d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5aca2:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5aca6:	f2 41 0f 11 85 d8 01 	movsd  %xmm0,0x1d8(%r13)
 2f5acad:	00 00 
 2f5acaf:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5acb3:	0f 84 3e 01 00 00    	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5acb9:	f2 41 0f 10 85 e0 01 	movsd  0x1e0(%r13),%xmm0
 2f5acc0:	00 00 
 2f5acc2:	f2 41 0f 58 85 20 03 	addsd  0x320(%r13),%xmm0
 2f5acc9:	00 00 
 2f5accb:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5acd0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5acd5:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5acda:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5acde:	f2 41 0f 11 85 e0 01 	movsd  %xmm0,0x1e0(%r13)
 2f5ace5:	00 00 
 2f5ace7:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5aceb:	0f 84 06 01 00 00    	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5acf1:	f2 41 0f 10 85 e8 01 	movsd  0x1e8(%r13),%xmm0
 2f5acf8:	00 00 
 2f5acfa:	f2 41 0f 58 85 28 03 	addsd  0x328(%r13),%xmm0
 2f5ad01:	00 00 
 2f5ad03:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5ad08:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ad0d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5ad12:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ad16:	f2 41 0f 11 85 e8 01 	movsd  %xmm0,0x1e8(%r13)
 2f5ad1d:	00 00 
 2f5ad1f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5ad23:	0f 84 ce 00 00 00    	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5ad29:	f2 41 0f 10 85 f0 01 	movsd  0x1f0(%r13),%xmm0
 2f5ad30:	00 00 
 2f5ad32:	f2 41 0f 58 85 30 03 	addsd  0x330(%r13),%xmm0
 2f5ad39:	00 00 
 2f5ad3b:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5ad40:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ad45:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5ad4a:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ad4e:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f5ad55:	00 00 
 2f5ad57:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ad5b:	0f 84 96 00 00 00    	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5ad61:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f5ad68:	00 00 
 2f5ad6a:	f2 41 0f 58 85 38 03 	addsd  0x338(%r13),%xmm0
 2f5ad71:	00 00 
 2f5ad73:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5ad78:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ad7d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5ad82:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ad86:	f2 41 0f 11 85 f8 01 	movsd  %xmm0,0x1f8(%r13)
 2f5ad8d:	00 00 
 2f5ad8f:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5ad93:	74 62                	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5ad95:	f2 41 0f 10 85 00 02 	movsd  0x200(%r13),%xmm0
 2f5ad9c:	00 00 
 2f5ad9e:	f2 41 0f 58 85 40 03 	addsd  0x340(%r13),%xmm0
 2f5ada5:	00 00 
 2f5ada7:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5adac:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5adb1:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5adb6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5adba:	f2 41 0f 11 85 00 02 	movsd  %xmm0,0x200(%r13)
 2f5adc1:	00 00 
 2f5adc3:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5adc7:	74 2e                	je     2f5adf7 <<standard::voice::Voice>::generate_sample+0xb17>
 2f5adc9:	f2 41 0f 10 85 08 02 	movsd  0x208(%r13),%xmm0
 2f5add0:	00 00 
 2f5add2:	f2 41 0f 58 85 48 03 	addsd  0x348(%r13),%xmm0
 2f5add9:	00 00 
 2f5addb:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5ade0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ade5:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5adea:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5adee:	f2 41 0f 11 85 08 02 	movsd  %xmm0,0x208(%r13)
 2f5adf5:	00 00 
 2f5adf7:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5adfb:	e9 9e f7 ff ff       	jmp    2f5a59e <<standard::voice::Voice>::generate_sample+0x2be>
 2f5ae00:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ae07:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5ae0e:	00 
 2f5ae0f:	f2 0f 10 a8 90 02 00 	movsd  0x290(%rax),%xmm5
 2f5ae16:	00 
 2f5ae17:	66 0f e6 c5          	cvttpd2dq %xmm5,%xmm0
 2f5ae1b:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5ae1f:	f2 0f 5c e8          	subsd  %xmm0,%xmm5
 2f5ae23:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f5ae27:	0f 85 65 03 00 00    	jne    2f5b192 <<standard::voice::Voice>::generate_sample+0xeb2>
 2f5ae2d:	0f 8a 5f 03 00 00    	jp     2f5b192 <<standard::voice::Voice>::generate_sample+0xeb2>
 2f5ae33:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ae37:	0f 83 a2 17 00 00    	jae    2f5c5df <<standard::voice::Voice>::generate_sample+0x22ff>
 2f5ae3d:	48 85 f6             	test   %rsi,%rsi
 2f5ae40:	0f 84 3f 04 00 00    	je     2f5b285 <<standard::voice::Voice>::generate_sample+0xfa5>
 2f5ae46:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5ae4d:	00 00 
 2f5ae4f:	f2 44 0f 10 15 f8 b5 	movsd  -0x2f54a08(%rip),%xmm10        # 6450 <__abi_tag+0x6154>
 2f5ae56:	0a fd 
 2f5ae58:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5ae5d:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5ae61:	f2 0f 10 2d ff b5 0a 	movsd  -0x2f54a01(%rip),%xmm5        # 6468 <__abi_tag+0x616c>
 2f5ae68:	fd 
 2f5ae69:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f5ae6d:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5ae71:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5ae76:	89 c1                	mov    %eax,%ecx
 2f5ae78:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5ae7b:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5ae80:	89 c1                	mov    %eax,%ecx
 2f5ae82:	83 e1 01             	and    $0x1,%ecx
 2f5ae85:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5ae88:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5ae8c:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5ae90:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5ae94:	66 41 0f 54 d1       	andpd  %xmm9,%xmm2
 2f5ae99:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f5ae9e:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5aea2:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5aea8:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5aeac:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5aeb0:	f2 41 0f 10 04 cb    	movsd  (%r11,%rcx,8),%xmm0
 2f5aeb6:	f2 41 0f 10 5c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm3
 2f5aebd:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5aec1:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5aec5:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5aec9:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5aecd:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5aed1:	83 e0 02             	and    $0x2,%eax
 2f5aed4:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5aed7:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5aedb:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5aee0:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5aee4:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5aee8:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5aeec:	0f 84 86 03 00 00    	je     2f5b278 <<standard::voice::Voice>::generate_sample+0xf98>
 2f5aef2:	f2 41 0f 10 8d e0 01 	movsd  0x1e0(%r13),%xmm1
 2f5aef9:	00 00 
 2f5aefb:	f2 41 0f 59 ca       	mulsd  %xmm10,%xmm1
 2f5af00:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5af04:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5af08:	66 0f 28 dd          	movapd %xmm5,%xmm3
 2f5af0c:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5af10:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5af15:	89 c1                	mov    %eax,%ecx
 2f5af17:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5af1a:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5af1f:	89 c1                	mov    %eax,%ecx
 2f5af21:	83 e1 01             	and    $0x1,%ecx
 2f5af24:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5af27:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5af2b:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5af2f:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5af33:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f5af38:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5af3d:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5af41:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5af47:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5af4b:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5af4f:	f2 41 0f 10 0c cb    	movsd  (%r11,%rcx,8),%xmm1
 2f5af55:	f2 41 0f 10 64 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm4
 2f5af5c:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5af60:	66 44 0f 28 f5       	movapd %xmm5,%xmm14
 2f5af65:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5af68:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5af6c:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5af70:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5af74:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5af78:	83 e0 02             	and    $0x2,%eax
 2f5af7b:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5af7e:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5af82:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5af87:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5af8b:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5af8f:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5af93:	0f 84 c6 03 00 00    	je     2f5b35f <<standard::voice::Voice>::generate_sample+0x107f>
 2f5af99:	f2 41 0f 10 95 e8 01 	movsd  0x1e8(%r13),%xmm2
 2f5afa0:	00 00 
 2f5afa2:	f2 41 0f 59 d2       	mulsd  %xmm10,%xmm2
 2f5afa7:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5afab:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f5afaf:	66 41 0f 28 e6       	movapd %xmm14,%xmm4
 2f5afb4:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f5afb8:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5afbd:	89 c1                	mov    %eax,%ecx
 2f5afbf:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5afc2:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5afc7:	89 c1                	mov    %eax,%ecx
 2f5afc9:	83 e1 01             	and    $0x1,%ecx
 2f5afcc:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5afcf:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5afd3:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f5afd7:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5afdb:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f5afe0:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f5afe5:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5afe9:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5afef:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5aff3:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5aff7:	f2 41 0f 10 14 cb    	movsd  (%r11,%rcx,8),%xmm2
 2f5affd:	f2 41 0f 10 6c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm5
 2f5b004:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f5b008:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b00c:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5b010:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5b014:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b018:	83 e0 02             	and    $0x2,%eax
 2f5b01b:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b01e:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5b022:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5b027:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5b02b:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5b02f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b033:	0f 84 2a 03 00 00    	je     2f5b363 <<standard::voice::Voice>::generate_sample+0x1083>
 2f5b039:	f2 41 0f 10 9d f0 01 	movsd  0x1f0(%r13),%xmm3
 2f5b040:	00 00 
 2f5b042:	f2 41 0f 59 da       	mulsd  %xmm10,%xmm3
 2f5b047:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b04b:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f5b04f:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f5b054:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f5b058:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5b05d:	89 c1                	mov    %eax,%ecx
 2f5b05f:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b062:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b067:	89 c1                	mov    %eax,%ecx
 2f5b069:	83 e1 01             	and    $0x1,%ecx
 2f5b06c:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b06f:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5b073:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f5b077:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f5b07b:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5b080:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5b085:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b089:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b08f:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b093:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b097:	f2 41 0f 10 1c cb    	movsd  (%r11,%rcx,8),%xmm3
 2f5b09d:	f2 41 0f 10 74 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm6
 2f5b0a4:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f5b0a8:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b0ac:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5b0b0:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f5b0b4:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f5b0b8:	83 e0 02             	and    $0x2,%eax
 2f5b0bb:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b0be:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5b0c2:	66 41 0f 28 db       	movapd %xmm11,%xmm3
 2f5b0c7:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5b0cb:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f5b0cf:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b0d3:	0f 84 8e 02 00 00    	je     2f5b367 <<standard::voice::Voice>::generate_sample+0x1087>
 2f5b0d9:	f2 41 0f 10 a5 f8 01 	movsd  0x1f8(%r13),%xmm4
 2f5b0e0:	00 00 
 2f5b0e2:	f2 41 0f 59 e2       	mulsd  %xmm10,%xmm4
 2f5b0e7:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b0eb:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f5b0ef:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f5b0f4:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f5b0f8:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5b0fd:	89 c1                	mov    %eax,%ecx
 2f5b0ff:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b102:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b107:	89 c1                	mov    %eax,%ecx
 2f5b109:	83 e1 01             	and    $0x1,%ecx
 2f5b10c:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b10f:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b113:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f5b117:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f5b11b:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5b120:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5b125:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b129:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b12f:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b133:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b137:	f2 41 0f 10 24 cb    	movsd  (%r11,%rcx,8),%xmm4
 2f5b13d:	f2 41 0f 10 7c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm7
 2f5b144:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f5b148:	66 45 0f 28 f8       	movapd %xmm8,%xmm15
 2f5b14d:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5b152:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f5b157:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f5b15b:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f5b15f:	83 e0 02             	and    $0x2,%eax
 2f5b162:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b165:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5b169:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5b16e:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5b172:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5b176:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b17a:	0f 85 d6 07 00 00    	jne    2f5b956 <<standard::voice::Voice>::generate_sample+0x1676>
 2f5b180:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b184:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b188:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f5b18d:	e9 e1 01 00 00       	jmp    2f5b373 <<standard::voice::Voice>::generate_sample+0x1093>
 2f5b192:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b196:	0f 83 71 14 00 00    	jae    2f5c60d <<standard::voice::Voice>::generate_sample+0x232d>
 2f5b19c:	48 85 f6             	test   %rsi,%rsi
 2f5b19f:	0f 84 e0 00 00 00    	je     2f5b285 <<standard::voice::Voice>::generate_sample+0xfa5>
 2f5b1a5:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5b1ac:	00 00 
 2f5b1ae:	f2 0f 58 c5          	addsd  %xmm5,%xmm0
 2f5b1b2:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5b1b6:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
 2f5b1bb:	66 41 0f 54 db       	andpd  %xmm11,%xmm3
 2f5b1c0:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5b1c4:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5b1c9:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5b1ce:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
 2f5b1d3:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5b1d7:	f2 44 0f 10 35 70 b2 	movsd  -0x2f54d90(%rip),%xmm14        # 6450 <__abi_tag+0x6154>
 2f5b1de:	0a fd 
 2f5b1e0:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5b1e5:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5b1e9:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
 2f5b1ed:	f2 44 0f 10 3d 72 b2 	movsd  -0x2f54d8e(%rip),%xmm15        # 6468 <__abi_tag+0x616c>
 2f5b1f4:	0a fd 
 2f5b1f6:	66 41 0f 28 d7       	movapd %xmm15,%xmm2
 2f5b1fb:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5b1ff:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5b204:	89 c1                	mov    %eax,%ecx
 2f5b206:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5b209:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5b20e:	89 c1                	mov    %eax,%ecx
 2f5b210:	83 e1 01             	and    $0x1,%ecx
 2f5b213:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5b216:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5b21a:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f5b21e:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5b222:	66 41 0f 54 d1       	andpd  %xmm9,%xmm2
 2f5b227:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f5b22c:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5b230:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b236:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b23a:	f2 41 0f 10 04 cb    	movsd  (%r11,%rcx,8),%xmm0
 2f5b240:	f2 41 0f 10 5c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm3
 2f5b247:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5b24b:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5b24f:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5b253:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5b257:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5b25b:	83 e0 02             	and    $0x2,%eax
 2f5b25e:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b261:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5b265:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5b26a:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5b26e:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5b272:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b276:	75 1e                	jne    2f5b296 <<standard::voice::Voice>::generate_sample+0xfb6>
 2f5b278:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b27c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b280:	e9 de 00 00 00       	jmp    2f5b363 <<standard::voice::Voice>::generate_sample+0x1083>
 2f5b285:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5b289:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b28d:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b291:	e9 cd 00 00 00       	jmp    2f5b363 <<standard::voice::Voice>::generate_sample+0x1083>
 2f5b296:	f2 41 0f 10 8d e0 01 	movsd  0x1e0(%r13),%xmm1
 2f5b29d:	00 00 
 2f5b29f:	f2 0f 58 cd          	addsd  %xmm5,%xmm1
 2f5b2a3:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b2a7:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5b2ab:	f2 0f c2 e2 01       	cmpltsd %xmm2,%xmm4
 2f5b2b0:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5b2b5:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5b2b9:	66 41 0f 28 db       	movapd %xmm11,%xmm3
 2f5b2be:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
 2f5b2c3:	66 41 0f 54 db       	andpd  %xmm11,%xmm3
 2f5b2c8:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
 2f5b2cc:	f2 41 0f 59 e6       	mulsd  %xmm14,%xmm4
 2f5b2d1:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5b2d5:	f2 0f 5f cc          	maxsd  %xmm4,%xmm1
 2f5b2d9:	66 41 0f 28 df       	movapd %xmm15,%xmm3
 2f5b2de:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
 2f5b2e2:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5b2e7:	89 c1                	mov    %eax,%ecx
 2f5b2e9:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b2ec:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5b2f1:	89 c1                	mov    %eax,%ecx
 2f5b2f3:	83 e1 01             	and    $0x1,%ecx
 2f5b2f6:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5b2f9:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5b2fd:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f5b301:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5b305:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f5b30a:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5b30f:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5b313:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b319:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b31d:	f2 41 0f 10 0c cb    	movsd  (%r11,%rcx,8),%xmm1
 2f5b323:	f2 41 0f 10 64 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm4
 2f5b32a:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5b32e:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b332:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5b336:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5b33a:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5b33e:	83 e0 02             	and    $0x2,%eax
 2f5b341:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b344:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5b348:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b34d:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5b351:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5b355:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b359:	0f 85 65 03 00 00    	jne    2f5b6c4 <<standard::voice::Voice>::generate_sample+0x13e4>
 2f5b35f:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b363:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b367:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b36b:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b36f:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b373:	f2 0f 11 44 24 20    	movsd  %xmm0,0x20(%rsp)
 2f5b379:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f5b37f:	f2 0f 11 54 24 30    	movsd  %xmm2,0x30(%rsp)
 2f5b385:	f2 0f 11 5c 24 38    	movsd  %xmm3,0x38(%rsp)
 2f5b38b:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f5b391:	f2 0f 11 74 24 48    	movsd  %xmm6,0x48(%rsp)
 2f5b397:	f2 0f 11 7c 24 50    	movsd  %xmm7,0x50(%rsp)
 2f5b39d:	48 89 74 24 58       	mov    %rsi,0x58(%rsp)
 2f5b3a2:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5b3a9:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b3ad:	0f 83 f0 11 00 00    	jae    2f5c5a3 <<standard::voice::Voice>::generate_sample+0x22c3>
 2f5b3b3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5b3ba:	84 00 00 00 00 00 
 2f5b3c0:	48 85 f6             	test   %rsi,%rsi
 2f5b3c3:	0f 84 77 01 00 00    	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b3c9:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5b3d0:	00 00 
 2f5b3d2:	f2 41 0f 58 85 18 03 	addsd  0x318(%r13),%xmm0
 2f5b3d9:	00 00 
 2f5b3db:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b3e0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b3e5:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b3ea:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b3ee:	f2 41 0f 11 85 d8 01 	movsd  %xmm0,0x1d8(%r13)
 2f5b3f5:	00 00 
 2f5b3f7:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b3fb:	0f 84 3f 01 00 00    	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b401:	f2 41 0f 10 85 e0 01 	movsd  0x1e0(%r13),%xmm0
 2f5b408:	00 00 
 2f5b40a:	f2 41 0f 58 85 20 03 	addsd  0x320(%r13),%xmm0
 2f5b411:	00 00 
 2f5b413:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b418:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b41d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b422:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b426:	f2 41 0f 11 85 e0 01 	movsd  %xmm0,0x1e0(%r13)
 2f5b42d:	00 00 
 2f5b42f:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b433:	0f 84 07 01 00 00    	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b439:	f2 41 0f 10 85 e8 01 	movsd  0x1e8(%r13),%xmm0
 2f5b440:	00 00 
 2f5b442:	f2 41 0f 58 85 28 03 	addsd  0x328(%r13),%xmm0
 2f5b449:	00 00 
 2f5b44b:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b450:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b455:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b45a:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b45e:	f2 41 0f 11 85 e8 01 	movsd  %xmm0,0x1e8(%r13)
 2f5b465:	00 00 
 2f5b467:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b46b:	0f 84 cf 00 00 00    	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b471:	f2 41 0f 10 85 f0 01 	movsd  0x1f0(%r13),%xmm0
 2f5b478:	00 00 
 2f5b47a:	f2 41 0f 58 85 30 03 	addsd  0x330(%r13),%xmm0
 2f5b481:	00 00 
 2f5b483:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b488:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b48d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b492:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b496:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f5b49d:	00 00 
 2f5b49f:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b4a3:	0f 84 97 00 00 00    	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b4a9:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f5b4b0:	00 00 
 2f5b4b2:	f2 41 0f 58 85 38 03 	addsd  0x338(%r13),%xmm0
 2f5b4b9:	00 00 
 2f5b4bb:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b4c0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b4c5:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b4ca:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b4ce:	f2 41 0f 11 85 f8 01 	movsd  %xmm0,0x1f8(%r13)
 2f5b4d5:	00 00 
 2f5b4d7:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b4db:	74 63                	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b4dd:	f2 41 0f 10 85 00 02 	movsd  0x200(%r13),%xmm0
 2f5b4e4:	00 00 
 2f5b4e6:	f2 41 0f 58 85 40 03 	addsd  0x340(%r13),%xmm0
 2f5b4ed:	00 00 
 2f5b4ef:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b4f4:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b4f9:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b4fe:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b502:	f2 41 0f 11 85 00 02 	movsd  %xmm0,0x200(%r13)
 2f5b509:	00 00 
 2f5b50b:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b50f:	74 2f                	je     2f5b540 <<standard::voice::Voice>::generate_sample+0x1260>
 2f5b511:	f2 41 0f 10 85 08 02 	movsd  0x208(%r13),%xmm0
 2f5b518:	00 00 
 2f5b51a:	f2 41 0f 58 85 48 03 	addsd  0x348(%r13),%xmm0
 2f5b521:	00 00 
 2f5b523:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5b528:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b52d:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5b532:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b536:	f2 41 0f 11 85 08 02 	movsd  %xmm0,0x208(%r13)
 2f5b53d:	00 00 
 2f5b53f:	90                   	nop
 2f5b540:	f2 0f 10 44 24 20    	movsd  0x20(%rsp),%xmm0
 2f5b546:	f2 42 0f 59 84 e4 c8 	mulsd  0xc8(%rsp,%r12,8),%xmm0
 2f5b54d:	00 00 00 
 2f5b550:	f2 43 0f 10 8c e6 d8 	movsd  0xcd8(%r14,%r12,8),%xmm1
 2f5b557:	0c 00 00 
 2f5b55a:	66 0f 2e cd          	ucomisd %xmm5,%xmm1
 2f5b55e:	75 06                	jne    2f5b566 <<standard::voice::Voice>::generate_sample+0x1286>
 2f5b560:	0f 8b 38 f0 ff ff    	jnp    2f5a59e <<standard::voice::Voice>::generate_sample+0x2be>
 2f5b566:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f5b56b:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b56f:	0f 83 42 10 00 00    	jae    2f5c5b7 <<standard::voice::Voice>::generate_sample+0x22d7>
 2f5b575:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b579:	4c 89 c8             	mov    %r9,%rax
 2f5b57c:	48 0f 44 44 24 08    	cmove  0x8(%rsp),%rax
 2f5b582:	48 83 fe 07          	cmp    $0x7,%rsi
 2f5b586:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f5b58b:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f5b58f:	48 85 f6             	test   %rsi,%rsi
 2f5b592:	0f 84 ea ef ff ff    	je     2f5a582 <<standard::voice::Voice>::generate_sample+0x2a2>
 2f5b598:	66 0f 10 18          	movupd (%rax),%xmm3
 2f5b59c:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f5b5a2:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f5b5a6:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
 2f5b5aa:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b5ae:	66 0f 58 d3          	addpd  %xmm3,%xmm2
 2f5b5b2:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b5b6:	0f 84 ca ef ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b5bc:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b5c0:	4c 89 c8             	mov    %r9,%rax
 2f5b5c3:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f5b5c8:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b5cc:	66 0f 10 58 10       	movupd 0x10(%rax),%xmm3
 2f5b5d1:	f2 0f 10 64 24 28    	movsd  0x28(%rsp),%xmm4
 2f5b5d7:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b5db:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b5df:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b5e3:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b5e7:	0f 84 99 ef ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b5ed:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b5f1:	4c 89 c8             	mov    %r9,%rax
 2f5b5f4:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b5f8:	66 0f 10 58 20       	movupd 0x20(%rax),%xmm3
 2f5b5fd:	f2 0f 10 64 24 30    	movsd  0x30(%rsp),%xmm4
 2f5b603:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b607:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b60b:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b60f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b613:	0f 84 6d ef ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b619:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b61d:	4c 89 c8             	mov    %r9,%rax
 2f5b620:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b624:	66 0f 10 58 30       	movupd 0x30(%rax),%xmm3
 2f5b629:	f2 0f 10 64 24 38    	movsd  0x38(%rsp),%xmm4
 2f5b62f:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b633:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b637:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b63b:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b63f:	0f 84 41 ef ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b645:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b649:	4c 89 c8             	mov    %r9,%rax
 2f5b64c:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b650:	66 0f 10 58 40       	movupd 0x40(%rax),%xmm3
 2f5b655:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f5b65b:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b65f:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b663:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b667:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b66b:	0f 84 15 ef ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b671:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b675:	4c 89 c8             	mov    %r9,%rax
 2f5b678:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b67c:	66 0f 10 58 50       	movupd 0x50(%rax),%xmm3
 2f5b681:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f5b687:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b68b:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b68f:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b693:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b697:	0f 84 e9 ee ff ff    	je     2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b69d:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b6a1:	4c 89 c8             	mov    %r9,%rax
 2f5b6a4:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b6a8:	66 0f 10 58 60       	movupd 0x60(%rax),%xmm3
 2f5b6ad:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f5b6b3:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b6b7:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b6bb:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b6bf:	e9 c2 ee ff ff       	jmp    2f5a586 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b6c4:	f2 41 0f 10 95 e8 01 	movsd  0x1e8(%r13),%xmm2
 2f5b6cb:	00 00 
 2f5b6cd:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
 2f5b6d1:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b6d5:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5b6d9:	f2 0f c2 f3 01       	cmpltsd %xmm3,%xmm6
 2f5b6de:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5b6e3:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5b6e7:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5b6ec:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f5b6f1:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5b6f6:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f5b6fa:	f2 41 0f 59 f6       	mulsd  %xmm14,%xmm6
 2f5b6ff:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b703:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5b707:	66 41 0f 28 e7       	movapd %xmm15,%xmm4
 2f5b70c:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
 2f5b710:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5b715:	89 c1                	mov    %eax,%ecx
 2f5b717:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b71a:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5b71f:	89 c1                	mov    %eax,%ecx
 2f5b721:	83 e1 01             	and    $0x1,%ecx
 2f5b724:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5b727:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5b72b:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5b72f:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b733:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f5b738:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f5b73d:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5b741:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b747:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b74b:	f2 41 0f 10 14 cb    	movsd  (%r11,%rcx,8),%xmm2
 2f5b751:	f2 41 0f 10 74 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm6
 2f5b758:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5b75c:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b760:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5b764:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5b768:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b76c:	83 e0 02             	and    $0x2,%eax
 2f5b76f:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b772:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5b776:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5b77b:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5b77f:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5b783:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b787:	0f 84 d6 fb ff ff    	je     2f5b363 <<standard::voice::Voice>::generate_sample+0x1083>
 2f5b78d:	f2 41 0f 10 9d f0 01 	movsd  0x1f0(%r13),%xmm3
 2f5b794:	00 00 
 2f5b796:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5b79a:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b79e:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f5b7a2:	f2 0f c2 fc 01       	cmpltsd %xmm4,%xmm7
 2f5b7a7:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5b7ac:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f5b7b0:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5b7b5:	f2 0f c2 f3 02       	cmplesd %xmm3,%xmm6
 2f5b7ba:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5b7bf:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f5b7c3:	f2 41 0f 59 fe       	mulsd  %xmm14,%xmm7
 2f5b7c8:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b7cc:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5b7d0:	66 41 0f 28 f7       	movapd %xmm15,%xmm6
 2f5b7d5:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f5b7d9:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5b7de:	89 c1                	mov    %eax,%ecx
 2f5b7e0:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b7e3:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f5b7e8:	89 c1                	mov    %eax,%ecx
 2f5b7ea:	83 e1 01             	and    $0x1,%ecx
 2f5b7ed:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b7f0:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5b7f4:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f5b7f8:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5b7fc:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f5b801:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5b806:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f5b80a:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b810:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b814:	f2 41 0f 10 1c cb    	movsd  (%r11,%rcx,8),%xmm3
 2f5b81a:	f2 41 0f 10 7c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm7
 2f5b821:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
 2f5b825:	66 45 0f 28 d0       	movapd %xmm8,%xmm10
 2f5b82a:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5b82f:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5b834:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5b838:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5b83c:	83 e0 02             	and    $0x2,%eax
 2f5b83f:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b842:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5b846:	66 41 0f 28 db       	movapd %xmm11,%xmm3
 2f5b84b:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5b84f:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5b853:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b857:	75 11                	jne    2f5b86a <<standard::voice::Voice>::generate_sample+0x158a>
 2f5b859:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b85d:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b861:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b865:	e9 4c 04 00 00       	jmp    2f5bcb6 <<standard::voice::Voice>::generate_sample+0x19d6>
 2f5b86a:	f2 41 0f 10 a5 f8 01 	movsd  0x1f8(%r13),%xmm4
 2f5b871:	00 00 
 2f5b873:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f5b877:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b87b:	66 44 0f 28 c4       	movapd %xmm4,%xmm8
 2f5b880:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f5b886:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5b88b:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
 2f5b890:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5b895:	f2 0f c2 fc 02       	cmplesd %xmm4,%xmm7
 2f5b89a:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5b89f:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5b8a4:	f2 45 0f 59 c6       	mulsd  %xmm14,%xmm8
 2f5b8a9:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b8ad:	f2 41 0f 5f e0       	maxsd  %xmm8,%xmm4
 2f5b8b2:	66 41 0f 28 ff       	movapd %xmm15,%xmm7
 2f5b8b7:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
 2f5b8bb:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5b8c0:	89 c1                	mov    %eax,%ecx
 2f5b8c2:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b8c5:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f5b8ca:	89 c1                	mov    %eax,%ecx
 2f5b8cc:	83 e1 01             	and    $0x1,%ecx
 2f5b8cf:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b8d2:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5b8d6:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5b8db:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5b8df:	66 41 0f 54 f9       	andpd  %xmm9,%xmm7
 2f5b8e4:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f5b8e9:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f5b8ed:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b8f3:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b8f7:	f2 41 0f 10 24 cb    	movsd  (%r11,%rcx,8),%xmm4
 2f5b8fd:	f2 45 0f 10 44 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm8
 2f5b904:	f2 44 0f 5c c4       	subsd  %xmm4,%xmm8
 2f5b909:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5b90e:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f5b913:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f5b918:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5b91c:	83 e0 02             	and    $0x2,%eax
 2f5b91f:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5b923:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5b928:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5b92d:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
 2f5b932:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
 2f5b936:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b93a:	0f 85 d4 00 00 00    	jne    2f5ba14 <<standard::voice::Voice>::generate_sample+0x1734>
 2f5b940:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b944:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b948:	66 44 0f 28 0d 9f ad 	movapd -0x2f55261(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5b94f:	0a fd 
 2f5b951:	e9 60 03 00 00       	jmp    2f5bcb6 <<standard::voice::Voice>::generate_sample+0x19d6>
 2f5b956:	f2 41 0f 10 b5 00 02 	movsd  0x200(%r13),%xmm6
 2f5b95d:	00 00 
 2f5b95f:	f2 41 0f 59 f2       	mulsd  %xmm10,%xmm6
 2f5b964:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b968:	f2 0f 5f ee          	maxsd  %xmm6,%xmm5
 2f5b96c:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f5b971:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f5b975:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5b97a:	89 c1                	mov    %eax,%ecx
 2f5b97c:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b97f:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b984:	89 c1                	mov    %eax,%ecx
 2f5b986:	83 e1 01             	and    $0x1,%ecx
 2f5b989:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b98c:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b990:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f5b994:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5b998:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5b99d:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5b9a2:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b9a6:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b9ac:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5b9b0:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b9b4:	f2 41 0f 10 34 cb    	movsd  (%r11,%rcx,8),%xmm6
 2f5b9ba:	f2 45 0f 10 44 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm8
 2f5b9c1:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f5b9c6:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5b9cb:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5b9d0:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5b9d5:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f5b9d9:	83 e0 02             	and    $0x2,%eax
 2f5b9dc:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5b9e0:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5b9e5:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5b9ea:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5b9ef:	f2 0f 59 f5          	mulsd  %xmm5,%xmm6
 2f5b9f3:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b9f7:	0f 85 13 01 00 00    	jne    2f5bb10 <<standard::voice::Voice>::generate_sample+0x1830>
 2f5b9fd:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5ba01:	66 44 0f 28 0d e6 ac 	movapd -0x2f5531a(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5ba08:	0a fd 
 2f5ba0a:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f5ba0f:	e9 5f f9 ff ff       	jmp    2f5b373 <<standard::voice::Voice>::generate_sample+0x1093>
 2f5ba14:	f2 41 0f 10 b5 00 02 	movsd  0x200(%r13),%xmm6
 2f5ba1b:	00 00 
 2f5ba1d:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f5ba21:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5ba25:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f5ba2a:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f5ba30:	66 45 0f 54 cb       	andpd  %xmm11,%xmm9
 2f5ba35:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f5ba3a:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5ba3f:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f5ba45:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5ba4a:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f5ba4f:	f2 45 0f 59 ce       	mulsd  %xmm14,%xmm9
 2f5ba54:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5ba58:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f5ba5d:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f5ba62:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f5ba67:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5ba6c:	89 c1                	mov    %eax,%ecx
 2f5ba6e:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5ba72:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f5ba77:	89 c1                	mov    %eax,%ecx
 2f5ba79:	83 e1 01             	and    $0x1,%ecx
 2f5ba7c:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5ba7f:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5ba83:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f5ba88:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5ba8d:	66 44 0f 54 05 5a ac 	andpd  -0x2f553a6(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f5ba94:	0a fd 
 2f5ba96:	f2 45 0f 59 c2       	mulsd  %xmm10,%xmm8
 2f5ba9b:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f5baa0:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5baa6:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5baaa:	f2 41 0f 10 34 cb    	movsd  (%r11,%rcx,8),%xmm6
 2f5bab0:	f2 45 0f 10 4c cb 08 	movsd  0x8(%r11,%rcx,8),%xmm9
 2f5bab7:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f5babc:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f5bac1:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f5bac6:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f5bacb:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5bad0:	83 e0 02             	and    $0x2,%eax
 2f5bad3:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5bad7:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f5badc:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5bae1:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f5bae6:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5baeb:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5baef:	0f 85 d8 00 00 00    	jne    2f5bbcd <<standard::voice::Voice>::generate_sample+0x18ed>
 2f5baf5:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5baf9:	66 44 0f 28 0d ee ab 	movapd -0x2f55412(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f5bb00:	0a fd 
 2f5bb02:	f2 44 0f 10 05 55 ab 	movsd  -0x2f554ab(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5bb09:	0a fd 
 2f5bb0b:	e9 63 f8 ff ff       	jmp    2f5b373 <<standard::voice::Voice>::generate_sample+0x1093>
 2f5bb10:	f2 41 0f 10 bd 08 02 	movsd  0x208(%r13),%xmm7
 2f5bb17:	00 00 
 2f5bb19:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f5bb1e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bb22:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f5bb26:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f5bb2b:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f5bb30:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5bb35:	89 c1                	mov    %eax,%ecx
 2f5bb37:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5bb3a:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5bb3f:	89 c1                	mov    %eax,%ecx
 2f5bb41:	83 e1 01             	and    $0x1,%ecx
 2f5bb44:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bb48:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5bb4d:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5bb51:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f5bb56:	66 44 0f 28 15 91 ab 	movapd -0x2f5546f(%rip),%xmm10        # 66f0 <__abi_tag+0x63f4>
 2f5bb5d:	0a fd 
 2f5bb5f:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f5bb64:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5bb69:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5bb6d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5bb73:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5bb77:	f2 41 0f 10 3c cb    	movsd  (%r11,%rcx,8),%xmm7
 2f5bb7d:	f2 45 0f 10 44 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm8
 2f5bb84:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5bb89:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5bb8d:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5bb92:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5bb97:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5bb9c:	83 e0 02             	and    $0x2,%eax
 2f5bb9f:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bba3:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5bba8:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5bbac:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5bbb1:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bbb6:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f5bbba:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bbbe:	66 45 0f 28 ca       	movapd %xmm10,%xmm9
 2f5bbc3:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f5bbc8:	e9 a6 f7 ff ff       	jmp    2f5b373 <<standard::voice::Voice>::generate_sample+0x1093>
 2f5bbcd:	f2 41 0f 58 ad 08 02 	addsd  0x208(%r13),%xmm5
 2f5bbd4:	00 00 
 2f5bbd6:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f5bbda:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
 2f5bbdf:	f2 41 0f c2 f8 01    	cmpltsd %xmm8,%xmm7
 2f5bbe5:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5bbea:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5bbee:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5bbf3:	f2 44 0f c2 c5 02    	cmplesd %xmm5,%xmm8
 2f5bbf9:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5bbfe:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bc03:	f2 41 0f 59 fe       	mulsd  %xmm14,%xmm7
 2f5bc08:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bc0c:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f5bc10:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f5bc15:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f5bc1a:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5bc1f:	89 c1                	mov    %eax,%ecx
 2f5bc21:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5bc24:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5bc29:	89 c1                	mov    %eax,%ecx
 2f5bc2b:	83 e1 01             	and    $0x1,%ecx
 2f5bc2e:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bc32:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5bc37:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5bc3b:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f5bc40:	66 44 0f 28 35 a7 aa 	movapd -0x2f55559(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5bc47:	0a fd 
 2f5bc49:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5bc4e:	f2 44 0f 10 15 09 aa 	movsd  -0x2f555f7(%rip),%xmm10        # 6660 <__abi_tag+0x6364>
 2f5bc55:	0a fd 
 2f5bc57:	f2 41 0f 59 ea       	mulsd  %xmm10,%xmm5
 2f5bc5c:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5bc60:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5bc66:	41 0f 43 ca          	cmovae %r10d,%ecx
 2f5bc6a:	f2 41 0f 10 3c cb    	movsd  (%r11,%rcx,8),%xmm7
 2f5bc70:	f2 45 0f 10 44 cb 08 	movsd  0x8(%r11,%rcx,8),%xmm8
 2f5bc77:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5bc7c:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5bc80:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5bc85:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5bc8a:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5bc8f:	83 e0 02             	and    $0x2,%eax
 2f5bc92:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bc96:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5bc9b:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5bc9f:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5bca4:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bca9:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f5bcad:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bcb1:	66 45 0f 28 ce       	movapd %xmm14,%xmm9
 2f5bcb6:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f5bcbb:	e9 b3 f6 ff ff       	jmp    2f5b373 <<standard::voice::Voice>::generate_sample+0x1093>
 2f5bcc0:	41 c6 86 57 02 00 00 	movb   $0x0,0x257(%r14)
 2f5bcc7:	00 
 2f5bcc8:	41 c6 86 7f 02 00 00 	movb   $0x0,0x27f(%r14)
 2f5bccf:	00 
 2f5bcd0:	41 c6 86 a7 02 00 00 	movb   $0x0,0x2a7(%r14)
 2f5bcd7:	00 
 2f5bcd8:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5bcdc:	eb 25                	jmp    2f5bd03 <<standard::voice::Voice>::generate_sample+0x1a23>
 2f5bcde:	41 c6 86 e6 0d 00 00 	movb   $0x7,0xde6(%r14)
 2f5bce5:	07 
 2f5bce6:	41 0f b6 9e e5 0d 00 	movzbl 0xde5(%r14),%ebx
 2f5bced:	00 
 2f5bcee:	4c 8b a4 24 a8 00 00 	mov    0xa8(%rsp),%r12
 2f5bcf5:	00 
 2f5bcf6:	49 8d ae a8 01 00 00 	lea    0x1a8(%r14),%rbp
 2f5bcfd:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5bd03:	66 0f 28 44 24 60    	movapd 0x60(%rsp),%xmm0
 2f5bd09:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5bd0d:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5bd11:	49 8d 86 88 00 00 00 	lea    0x88(%r14),%rax
 2f5bd18:	84 db                	test   %bl,%bl
 2f5bd1a:	0f 84 10 02 00 00    	je     2f5bf30 <<standard::voice::Voice>::generate_sample+0x1c50>
 2f5bd20:	f2 45 0f 10 86 38 02 	movsd  0x238(%r14),%xmm8
 2f5bd27:	00 00 
 2f5bd29:	f2 45 0f 59 86 88 0d 	mulsd  0xd88(%r14),%xmm8
 2f5bd30:	00 00 
 2f5bd32:	f2 45 0f 59 86 d0 0d 	mulsd  0xdd0(%r14),%xmm8
 2f5bd39:	00 00 
 2f5bd3b:	f2 44 0f 5d 05 44 a7 	minsd  -0x2f558bc(%rip),%xmm8        # 6488 <__abi_tag+0x618c>
 2f5bd42:	0a fd 
 2f5bd44:	66 48 0f 7e c1       	movq   %xmm0,%rcx
 2f5bd49:	48 c1 e9 34          	shr    $0x34,%rcx
 2f5bd4d:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f5bd53:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f5bd59:	0f 92 c2             	setb   %dl
 2f5bd5c:	66 4c 0f 7e c1       	movq   %xmm8,%rcx
 2f5bd61:	48 c1 e9 34          	shr    $0x34,%rcx
 2f5bd65:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f5bd6b:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f5bd71:	0f 92 c1             	setb   %cl
 2f5bd74:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
 2f5bd7b:	00 
 2f5bd7c:	48 c1 ee 34          	shr    $0x34,%rsi
 2f5bd80:	81 e6 ff 07 00 00    	and    $0x7ff,%esi
 2f5bd86:	81 fe ff 07 00 00    	cmp    $0x7ff,%esi
 2f5bd8c:	40 0f 92 c6          	setb   %sil
 2f5bd90:	0f 29 44 24 60       	movaps %xmm0,0x60(%rsp)
 2f5bd95:	66 0f 6d c0          	punpckhqdq %xmm0,%xmm0
 2f5bd99:	66 48 0f 7e c7       	movq   %xmm0,%rdi
 2f5bd9e:	48 c1 ef 34          	shr    $0x34,%rdi
 2f5bda2:	81 e7 ff 07 00 00    	and    $0x7ff,%edi
 2f5bda8:	81 ff fe 07 00 00    	cmp    $0x7fe,%edi
 2f5bdae:	0f 87 5e 01 00 00    	ja     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bdb4:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5bdb9:	66 0f 2e 05 2f a6 0a 	ucomisd -0x2f559d1(%rip),%xmm0        # 63f0 <__abi_tag+0x60f4>
 2f5bdc0:	fd 
 2f5bdc1:	0f 82 4b 01 00 00    	jb     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bdc7:	40 84 f6             	test   %sil,%sil
 2f5bdca:	0f 84 42 01 00 00    	je     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bdd0:	84 d2                	test   %dl,%dl
 2f5bdd2:	0f 84 3a 01 00 00    	je     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bdd8:	f2 45 0f 10 8e 90 0d 	movsd  0xd90(%r14),%xmm9
 2f5bddf:	00 00 
 2f5bde1:	66 44 0f 2e 0d 76 a7 	ucomisd -0x2f5588a(%rip),%xmm9        # 6560 <__abi_tag+0x6264>
 2f5bde8:	0a fd 
 2f5bdea:	0f 82 22 01 00 00    	jb     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bdf0:	f2 0f 10 05 40 a7 0a 	movsd  -0x2f558c0(%rip),%xmm0        # 6538 <__abi_tag+0x623c>
 2f5bdf7:	fd 
 2f5bdf8:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
 2f5bdfd:	0f 82 0f 01 00 00    	jb     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5be03:	84 c9                	test   %cl,%cl
 2f5be05:	0f 84 07 01 00 00    	je     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5be0b:	0f b6 db             	movzbl %bl,%ebx
 2f5be0e:	48 ff cb             	dec    %rbx
 2f5be11:	f6 c3 01             	test   $0x1,%bl
 2f5be14:	75 16                	jne    2f5be2c <<standard::voice::Voice>::generate_sample+0x1b4c>
 2f5be16:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be1a:	66 41 0f 11 86 08 01 	movupd %xmm0,0x108(%r14)
 2f5be21:	00 00 
 2f5be23:	66 41 0f 11 86 98 01 	movupd %xmm0,0x198(%r14)
 2f5be2a:	00 00 
 2f5be2c:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be30:	66 0f c2 44 24 60 00 	cmpeqpd 0x60(%rsp),%xmm0
 2f5be37:	66 0f 50 c8          	movmskpd %xmm0,%ecx
 2f5be3b:	83 f9 03             	cmp    $0x3,%ecx
 2f5be3e:	0f 85 44 01 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be44:	f2 41 0f 10 8e c0 00 	movsd  0xc0(%r14),%xmm1
 2f5be4b:	00 00 
 2f5be4d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be51:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5be55:	0f 85 2d 01 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be5b:	0f 8a 27 01 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be61:	f2 41 0f 10 8e c8 00 	movsd  0xc8(%r14),%xmm1
 2f5be68:	00 00 
 2f5be6a:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5be6e:	0f 85 14 01 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be74:	0f 8a 0e 01 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be7a:	f6 c3 01             	test   $0x1,%bl
 2f5be7d:	74 32                	je     2f5beb1 <<standard::voice::Voice>::generate_sample+0x1bd1>
 2f5be7f:	f2 41 0f 10 8e 08 01 	movsd  0x108(%r14),%xmm1
 2f5be86:	00 00 
 2f5be88:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5be8c:	0f 85 f6 00 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be92:	0f 8a f0 00 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5be98:	f2 41 0f 10 8e 10 01 	movsd  0x110(%r14),%xmm1
 2f5be9f:	00 00 
 2f5bea1:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bea5:	0f 85 dd 00 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5beab:	0f 8a d7 00 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5beb1:	f2 41 0f 10 8e 50 01 	movsd  0x150(%r14),%xmm1
 2f5beb8:	00 00 
 2f5beba:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bebe:	0f 85 c4 00 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bec4:	0f 8a be 00 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5beca:	f2 41 0f 10 8e 58 01 	movsd  0x158(%r14),%xmm1
 2f5bed1:	00 00 
 2f5bed3:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bed7:	0f 85 ab 00 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bedd:	0f 8a a5 00 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bee3:	f6 c3 01             	test   $0x1,%bl
 2f5bee6:	74 2a                	je     2f5bf12 <<standard::voice::Voice>::generate_sample+0x1c32>
 2f5bee8:	f2 41 0f 10 8e 98 01 	movsd  0x198(%r14),%xmm1
 2f5beef:	00 00 
 2f5bef1:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bef5:	0f 85 8d 00 00 00    	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5befb:	0f 8a 87 00 00 00    	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bf01:	f2 41 0f 10 8e a0 01 	movsd  0x1a0(%r14),%xmm1
 2f5bf08:	00 00 
 2f5bf0a:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bf0e:	75 78                	jne    2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bf10:	7a 76                	jp     2f5bf88 <<standard::voice::Voice>::generate_sample+0x1ca8>
 2f5bf12:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5bf16:	f3 41 0f 7f 04 24    	movdqu %xmm0,(%r12)
 2f5bf1c:	e9 53 06 00 00       	jmp    2f5c574 <<standard::voice::Voice>::generate_sample+0x2294>
 2f5bf21:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5bf25:	f3 41 0f 7f 04 24    	movdqu %xmm0,(%r12)
 2f5bf2b:	e9 54 06 00 00       	jmp    2f5c584 <<standard::voice::Voice>::generate_sample+0x22a4>
 2f5bf30:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f5bf34:	0f 84 37 01 00 00    	je     2f5c071 <<standard::voice::Voice>::generate_sample+0x1d91>
 2f5bf3a:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5bf3e:	31 c9                	xor    %ecx,%ecx
 2f5bf40:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5bf44:	31 f6                	xor    %esi,%esi
 2f5bf46:	eb 11                	jmp    2f5bf59 <<standard::voice::Voice>::generate_sample+0x1c79>
 2f5bf48:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f5bf4f:	00 
 2f5bf50:	66 0f 11 46 38       	movupd %xmm0,0x38(%rsi)
 2f5bf55:	48 83 c6 48          	add    $0x48,%rsi
 2f5bf59:	48 85 f6             	test   %rsi,%rsi
 2f5bf5c:	74 05                	je     2f5bf63 <<standard::voice::Voice>::generate_sample+0x1c83>
 2f5bf5e:	48 39 d6             	cmp    %rdx,%rsi
 2f5bf61:	75 ed                	jne    2f5bf50 <<standard::voice::Voice>::generate_sample+0x1c70>
 2f5bf63:	48 81 f9 20 01 00 00 	cmp    $0x120,%rcx
 2f5bf6a:	0f 84 f6 00 00 00    	je     2f5c066 <<standard::voice::Voice>::generate_sample+0x1d86>
 2f5bf70:	48 8d 34 08          	lea    (%rax,%rcx,1),%rsi
 2f5bf74:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
 2f5bf78:	48 81 c2 90 00 00 00 	add    $0x90,%rdx
 2f5bf7f:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f5bf86:	eb c8                	jmp    2f5bf50 <<standard::voice::Voice>::generate_sample+0x1c70>
 2f5bf88:	49 89 df             	mov    %rbx,%r15
 2f5bf8b:	49 d1 ef             	shr    %r15
 2f5bf8e:	83 38 01             	cmpl   $0x1,(%rax)
 2f5bf91:	0f 85 e5 00 00 00    	jne    2f5c07c <<standard::voice::Voice>::generate_sample+0x1d9c>
 2f5bf97:	f2 41 0f 10 a6 90 00 	movsd  0x90(%r14),%xmm4
 2f5bf9e:	00 00 
 2f5bfa0:	f2 41 0f 10 9e 98 00 	movsd  0x98(%r14),%xmm3
 2f5bfa7:	00 00 
 2f5bfa9:	f2 41 0f 10 8e a0 00 	movsd  0xa0(%r14),%xmm1
 2f5bfb0:	00 00 
 2f5bfb2:	f2 41 0f 10 86 a8 00 	movsd  0xa8(%r14),%xmm0
 2f5bfb9:	00 00 
 2f5bfbb:	66 41 0f 10 96 b0 00 	movupd 0xb0(%r14),%xmm2
 2f5bfc2:	00 00 
 2f5bfc4:	66 41 0f 2e e0       	ucomisd %xmm8,%xmm4
 2f5bfc9:	75 18                	jne    2f5bfe3 <<standard::voice::Voice>::generate_sample+0x1d03>
 2f5bfcb:	7a 16                	jp     2f5bfe3 <<standard::voice::Voice>::generate_sample+0x1d03>
 2f5bfcd:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f5bfd2:	75 0f                	jne    2f5bfe3 <<standard::voice::Voice>::generate_sample+0x1d03>
 2f5bfd4:	7a 0d                	jp     2f5bfe3 <<standard::voice::Voice>::generate_sample+0x1d03>
 2f5bfd6:	66 0f 2e 0c 24       	ucomisd (%rsp),%xmm1
 2f5bfdb:	75 06                	jne    2f5bfe3 <<standard::voice::Voice>::generate_sample+0x1d03>
 2f5bfdd:	0f 8b 54 01 00 00    	jnp    2f5c137 <<standard::voice::Voice>::generate_sample+0x1e57>
 2f5bfe3:	66 0f 2e 0c 24       	ucomisd (%rsp),%xmm1
 2f5bfe8:	f2 0f 10 2d b8 a6 0a 	movsd  -0x2f55948(%rip),%xmm5        # 66a8 <__abi_tag+0x63ac>
 2f5bfef:	fd 
 2f5bff0:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f5bff4:	f2 41 0f 5f f8       	maxsd  %xmm8,%xmm7
 2f5bff9:	f2 0f 10 35 ef a4 0a 	movsd  -0x2f55b11(%rip),%xmm6        # 64f0 <__abi_tag+0x61f4>
 2f5c000:	fd 
 2f5c001:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5c005:	f2 0f 5d cf          	minsd  %xmm7,%xmm1
 2f5c009:	0f 85 86 00 00 00    	jne    2f5c095 <<standard::voice::Voice>::generate_sample+0x1db5>
 2f5c00f:	0f 8a 80 00 00 00    	jp     2f5c095 <<standard::voice::Voice>::generate_sample+0x1db5>
 2f5c015:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f5c019:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f5c01d:	66 0f 2e f1          	ucomisd %xmm1,%xmm6
 2f5c021:	75 72                	jne    2f5c095 <<standard::voice::Voice>::generate_sample+0x1db5>
 2f5c023:	7a 70                	jp     2f5c095 <<standard::voice::Voice>::generate_sample+0x1db5>
 2f5c025:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f5c02a:	0f 85 69 05 00 00    	jne    2f5c599 <<standard::voice::Voice>::generate_sample+0x22b9>
 2f5c030:	0f 8a 63 05 00 00    	jp     2f5c599 <<standard::voice::Voice>::generate_sample+0x22b9>
 2f5c036:	49 c7 86 88 00 00 00 	movq   $0x1,0x88(%r14)
 2f5c03d:	01 00 00 00 
 2f5c041:	f2 45 0f 11 86 90 00 	movsd  %xmm8,0x90(%r14)
 2f5c048:	00 00 
 2f5c04a:	f2 45 0f 11 8e 98 00 	movsd  %xmm9,0x98(%r14)
 2f5c051:	00 00 
 2f5c053:	f2 0f 10 0c 24       	movsd  (%rsp),%xmm1
 2f5c058:	f2 41 0f 11 8e a0 00 	movsd  %xmm1,0xa0(%r14)
 2f5c05f:	00 00 
 2f5c061:	e9 d1 00 00 00       	jmp    2f5c137 <<standard::voice::Voice>::generate_sample+0x1e57>
 2f5c066:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
 2f5c06d:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5c071:	66 41 0f 11 04 24    	movupd %xmm0,(%r12)
 2f5c077:	e9 f8 04 00 00       	jmp    2f5c574 <<standard::voice::Voice>::generate_sample+0x2294>
 2f5c07c:	f2 0f 10 05 24 a6 0a 	movsd  -0x2f559dc(%rip),%xmm0        # 66a8 <__abi_tag+0x63ac>
 2f5c083:	fd 
 2f5c084:	f2 41 0f 5f c0       	maxsd  %xmm8,%xmm0
 2f5c089:	f2 0f 10 0d 5f a4 0a 	movsd  -0x2f55ba1(%rip),%xmm1        # 64f0 <__abi_tag+0x61f4>
 2f5c090:	fd 
 2f5c091:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f5c095:	f2 0f 5e 0c 24       	divsd  (%rsp),%xmm1
 2f5c09a:	f2 0f 59 0d 3e a6 0a 	mulsd  -0x2f559c2(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f5c0a1:	fd 
 2f5c0a2:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5c0a6:	f2 44 0f 11 44 24 10 	movsd  %xmm8,0x10(%rsp)
 2f5c0ad:	f2 44 0f 11 4c 24 08 	movsd  %xmm9,0x8(%rsp)
 2f5c0b4:	ff 15 3e d1 05 00    	call   *0x5d13e(%rip)        # 2fb91f8 <tan@GLIBC_2.2.5>
 2f5c0ba:	f2 0f 10 24 24       	movsd  (%rsp),%xmm4
 2f5c0bf:	f2 44 0f 10 4c 24 08 	movsd  0x8(%rsp),%xmm9
 2f5c0c6:	f2 44 0f 10 44 24 10 	movsd  0x10(%rsp),%xmm8
 2f5c0cd:	f2 0f 10 0d 33 a4 0a 	movsd  -0x2f55bcd(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5c0d4:	fd 
 2f5c0d5:	66 0f 28 d1          	movapd %xmm1,%xmm2
 2f5c0d9:	f2 41 0f 5e d1       	divsd  %xmm9,%xmm2
 2f5c0de:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5c0e2:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5c0e6:	f2 0f 59 da          	mulsd  %xmm2,%xmm3
 2f5c0ea:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5c0ee:	f2 0f 5e cb          	divsd  %xmm3,%xmm1
 2f5c0f2:	49 c7 86 88 00 00 00 	movq   $0x1,0x88(%r14)
 2f5c0f9:	01 00 00 00 
 2f5c0fd:	f2 45 0f 11 86 90 00 	movsd  %xmm8,0x90(%r14)
 2f5c104:	00 00 
 2f5c106:	f2 45 0f 11 8e 98 00 	movsd  %xmm9,0x98(%r14)
 2f5c10d:	00 00 
 2f5c10f:	f2 41 0f 11 a6 a0 00 	movsd  %xmm4,0xa0(%r14)
 2f5c116:	00 00 
 2f5c118:	f2 41 0f 11 86 a8 00 	movsd  %xmm0,0xa8(%r14)
 2f5c11f:	00 00 
 2f5c121:	f2 41 0f 11 96 b0 00 	movsd  %xmm2,0xb0(%r14)
 2f5c128:	00 00 
 2f5c12a:	f2 41 0f 11 8e b8 00 	movsd  %xmm1,0xb8(%r14)
 2f5c131:	00 00 
 2f5c133:	66 0f 14 d1          	unpcklpd %xmm1,%xmm2
 2f5c137:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5c13b:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f5c13f:	66 0f 14 ca          	unpcklpd %xmm2,%xmm1
 2f5c143:	66 0f 15 d2          	unpckhpd %xmm2,%xmm2
 2f5c147:	4d 85 ff             	test   %r15,%r15
 2f5c14a:	0f 84 2e 01 00 00    	je     2f5c27e <<standard::voice::Voice>::generate_sample+0x1f9e>
 2f5c150:	49 83 ff 01          	cmp    $0x1,%r15
 2f5c154:	0f 85 9d 02 00 00    	jne    2f5c3f7 <<standard::voice::Voice>::generate_sample+0x2117>
 2f5c15a:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c161:	00 00 
 2f5c163:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c16a:	00 00 
 2f5c16c:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c173:	00 00 
 2f5c175:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c17c:	00 00 
 2f5c17e:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c182:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c186:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c18d:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c192:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c197:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c19c:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c1a0:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c1a5:	66 0f 58 f3          	addpd  %xmm3,%xmm6
 2f5c1a9:	66 0f 28 f8          	movapd %xmm0,%xmm7
 2f5c1ad:	66 0f 59 fe          	mulpd  %xmm6,%xmm7
 2f5c1b1:	66 0f 58 fc          	addpd  %xmm4,%xmm7
 2f5c1b5:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5c1b9:	66 0f 5c f3          	subpd  %xmm3,%xmm6
 2f5c1bd:	66 0f 58 ff          	addpd  %xmm7,%xmm7
 2f5c1c1:	66 0f 5c fc          	subpd  %xmm4,%xmm7
 2f5c1c5:	66 0f 28 1d 23 a5 0a 	movapd -0x2f55add(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c1cc:	fd 
 2f5c1cd:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f5c1d2:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c1d7:	66 0f 28 25 61 a5 0a 	movapd -0x2f55a9f(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c1de:	fd 
 2f5c1df:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c1e5:	66 0f 28 ef          	movapd %xmm7,%xmm5
 2f5c1e9:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c1ed:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c1f2:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c1f7:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5c1fb:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c1ff:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f5c204:	66 44 0f 14 c7       	unpcklpd %xmm7,%xmm8
 2f5c209:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c210:	00 00 
 2f5c212:	66 0f 15 f7          	unpckhpd %xmm7,%xmm6
 2f5c216:	66 41 0f 11 b6 50 01 	movupd %xmm6,0x150(%r14)
 2f5c21d:	00 00 
 2f5c21f:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5c224:	f6 c3 01             	test   $0x1,%bl
 2f5c227:	0f 84 41 03 00 00    	je     2f5c56e <<standard::voice::Voice>::generate_sample+0x228e>
 2f5c22d:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c234:	00 00 
 2f5c236:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c23d:	00 00 
 2f5c23f:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c246:	00 00 
 2f5c248:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c24f:	00 00 
 2f5c251:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c255:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c259:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c25d:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c261:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5c265:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5c269:	66 0f 58 ce          	addpd  %xmm6,%xmm1
 2f5c26d:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5c271:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c275:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5c279:	e9 9c 02 00 00       	jmp    2f5c51a <<standard::voice::Voice>::generate_sample+0x223a>
 2f5c27e:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c285:	00 00 
 2f5c287:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c28e:	00 00 
 2f5c290:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c297:	00 00 
 2f5c299:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c2a0:	00 00 
 2f5c2a2:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c2a6:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c2aa:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c2b1:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c2b6:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c2bb:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c2c0:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f5c2c5:	66 44 0f 58 cb       	addpd  %xmm3,%xmm9
 2f5c2ca:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c2ce:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c2d3:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f5c2d7:	66 45 0f 58 c9       	addpd  %xmm9,%xmm9
 2f5c2dc:	66 44 0f 5c cb       	subpd  %xmm3,%xmm9
 2f5c2e1:	66 0f 28 fe          	movapd %xmm6,%xmm7
 2f5c2e5:	66 0f 58 fe          	addpd  %xmm6,%xmm7
 2f5c2e9:	66 0f 5c fc          	subpd  %xmm4,%xmm7
 2f5c2ed:	66 0f 28 1d fb a3 0a 	movapd -0x2f55c05(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c2f4:	fd 
 2f5c2f5:	66 45 0f 28 c1       	movapd %xmm9,%xmm8
 2f5c2fa:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c2ff:	66 0f 28 25 39 a4 0a 	movapd -0x2f55bc7(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c306:	fd 
 2f5c307:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c30d:	66 0f 28 ef          	movapd %xmm7,%xmm5
 2f5c311:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c315:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c31a:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c31f:	66 44 0f 54 cd       	andpd  %xmm5,%xmm9
 2f5c324:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c328:	66 45 0f 28 c1       	movapd %xmm9,%xmm8
 2f5c32d:	66 44 0f 14 c7       	unpcklpd %xmm7,%xmm8
 2f5c332:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c339:	00 00 
 2f5c33b:	66 44 0f 15 cf       	unpckhpd %xmm7,%xmm9
 2f5c340:	66 45 0f 11 8e 50 01 	movupd %xmm9,0x150(%r14)
 2f5c347:	00 00 
 2f5c349:	66 0f 54 ee          	andpd  %xmm6,%xmm5
 2f5c34d:	f6 c3 01             	test   $0x1,%bl
 2f5c350:	0f 84 18 02 00 00    	je     2f5c56e <<standard::voice::Voice>::generate_sample+0x228e>
 2f5c356:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c35d:	00 00 
 2f5c35f:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c366:	00 00 
 2f5c368:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c36f:	00 00 
 2f5c371:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c378:	00 00 
 2f5c37a:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c37e:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c382:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c386:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c38a:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5c38e:	66 0f 58 d6          	addpd  %xmm6,%xmm2
 2f5c392:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5c396:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c39a:	66 0f 58 d2          	addpd  %xmm2,%xmm2
 2f5c39e:	66 0f 5c d6          	subpd  %xmm6,%xmm2
 2f5c3a2:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5c3a6:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5c3aa:	66 0f 5c cf          	subpd  %xmm7,%xmm1
 2f5c3ae:	66 0f 28 ea          	movapd %xmm2,%xmm5
 2f5c3b2:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c3b6:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c3bb:	66 0f 54 d9          	andpd  %xmm1,%xmm3
 2f5c3bf:	66 0f c2 dc 02       	cmplepd %xmm4,%xmm3
 2f5c3c4:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f5c3c8:	66 0f 54 d3          	andpd  %xmm3,%xmm2
 2f5c3cc:	66 0f 54 cb          	andpd  %xmm3,%xmm1
 2f5c3d0:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f5c3d4:	66 0f 14 e1          	unpcklpd %xmm1,%xmm4
 2f5c3d8:	66 41 0f 11 a6 08 01 	movupd %xmm4,0x108(%r14)
 2f5c3df:	00 00 
 2f5c3e1:	66 0f 15 d1          	unpckhpd %xmm1,%xmm2
 2f5c3e5:	66 41 0f 11 96 98 01 	movupd %xmm2,0x198(%r14)
 2f5c3ec:	00 00 
 2f5c3ee:	66 0f 54 d8          	andpd  %xmm0,%xmm3
 2f5c3f2:	e9 73 01 00 00       	jmp    2f5c56a <<standard::voice::Voice>::generate_sample+0x228a>
 2f5c3f7:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c3fe:	00 00 
 2f5c400:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c407:	00 00 
 2f5c409:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c410:	00 00 
 2f5c412:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c419:	00 00 
 2f5c41b:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c41f:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c423:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c42a:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c42f:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c434:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c439:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f5c43e:	66 44 0f 58 cb       	addpd  %xmm3,%xmm9
 2f5c443:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c447:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c44c:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f5c450:	66 41 0f 28 f9       	movapd %xmm9,%xmm7
 2f5c455:	66 41 0f 58 f9       	addpd  %xmm9,%xmm7
 2f5c45a:	66 0f 5c fb          	subpd  %xmm3,%xmm7
 2f5c45e:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5c462:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f5c466:	66 0f 28 1d 82 a2 0a 	movapd -0x2f55d7e(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c46d:	fd 
 2f5c46e:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
 2f5c473:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c478:	66 0f 28 25 c0 a2 0a 	movapd -0x2f55d40(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c47f:	fd 
 2f5c480:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c486:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f5c48a:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c48e:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c493:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c498:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c49c:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5c4a0:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
 2f5c4a5:	66 44 0f 14 c6       	unpcklpd %xmm6,%xmm8
 2f5c4aa:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c4b1:	00 00 
 2f5c4b3:	66 0f 15 fe          	unpckhpd %xmm6,%xmm7
 2f5c4b7:	66 41 0f 11 be 50 01 	movupd %xmm7,0x150(%r14)
 2f5c4be:	00 00 
 2f5c4c0:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5c4c5:	f6 c3 01             	test   $0x1,%bl
 2f5c4c8:	0f 84 a0 00 00 00    	je     2f5c56e <<standard::voice::Voice>::generate_sample+0x228e>
 2f5c4ce:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c4d5:	00 00 
 2f5c4d7:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c4de:	00 00 
 2f5c4e0:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c4e7:	00 00 
 2f5c4e9:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c4f0:	00 00 
 2f5c4f2:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c4f6:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c4fa:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c4fe:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c502:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5c506:	66 0f 58 d6          	addpd  %xmm6,%xmm2
 2f5c50a:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5c50e:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c512:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f5c516:	66 0f 58 ca          	addpd  %xmm2,%xmm1
 2f5c51a:	66 0f 5c ce          	subpd  %xmm6,%xmm1
 2f5c51e:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5c522:	66 0f 5c c7          	subpd  %xmm7,%xmm0
 2f5c526:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c52a:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c52e:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c533:	66 0f 54 d8          	andpd  %xmm0,%xmm3
 2f5c537:	66 0f c2 dc 02       	cmplepd %xmm4,%xmm3
 2f5c53c:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f5c540:	66 0f 54 cb          	andpd  %xmm3,%xmm1
 2f5c544:	66 0f 54 c3          	andpd  %xmm3,%xmm0
 2f5c548:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5c54c:	66 0f 14 e0          	unpcklpd %xmm0,%xmm4
 2f5c550:	66 41 0f 11 a6 08 01 	movupd %xmm4,0x108(%r14)
 2f5c557:	00 00 
 2f5c559:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f5c55d:	66 41 0f 11 8e 98 01 	movupd %xmm1,0x198(%r14)
 2f5c564:	00 00 
 2f5c566:	66 0f 54 da          	andpd  %xmm2,%xmm3
 2f5c56a:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f5c56e:	66 41 0f 11 2c 24    	movupd %xmm5,(%r12)
 2f5c574:	4c 89 f7             	mov    %r14,%rdi
 2f5c577:	e8 f4 59 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5c57c:	48 89 ef             	mov    %rbp,%rdi
 2f5c57f:	e8 ec 59 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5c584:	4c 89 e0             	mov    %r12,%rax
 2f5c587:	48 81 c4 48 01 00 00 	add    $0x148,%rsp
 2f5c58e:	5b                   	pop    %rbx
 2f5c58f:	41 5c                	pop    %r12
 2f5c591:	41 5d                	pop    %r13
 2f5c593:	41 5e                	pop    %r14
 2f5c595:	41 5f                	pop    %r15
 2f5c597:	5d                   	pop    %rbp
 2f5c598:	c3                   	ret
 2f5c599:	f2 0f 10 24 24       	movsd  (%rsp),%xmm4
 2f5c59e:	e9 2a fb ff ff       	jmp    2f5c0cd <<standard::voice::Voice>::generate_sample+0x1ded>
 2f5c5a3:	48 8d 0d 56 a5 05 00 	lea    0x5a556(%rip),%rcx        # 2fb6b00 <anon.ecb06d0353b20c83649525afdc7eeafb.8.llvm.9773328244931006330>
 2f5c5aa:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c5af:	31 ff                	xor    %edi,%edi
 2f5c5b1:	ff 15 49 cc 05 00    	call   *0x5cc49(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5c5b7:	48 8d 0d 3a a0 05 00 	lea    0x5a03a(%rip),%rcx        # 2fb65f8 <__frame_dummy_init_array_entry+0x8>
 2f5c5be:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c5c3:	31 ff                	xor    %edi,%edi
 2f5c5c5:	ff 15 35 cc 05 00    	call   *0x5cc35(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5c5cb:	48 8d 0d 6e a0 05 00 	lea    0x5a06e(%rip),%rcx        # 2fb6640 <__frame_dummy_init_array_entry+0x50>
 2f5c5d2:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c5d7:	31 ff                	xor    %edi,%edi
 2f5c5d9:	ff 15 21 cc 05 00    	call   *0x5cc21(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5c5df:	48 8d 0d 42 a0 05 00 	lea    0x5a042(%rip),%rcx        # 2fb6628 <__frame_dummy_init_array_entry+0x38>
 2f5c5e6:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c5eb:	31 ff                	xor    %edi,%edi
 2f5c5ed:	ff 15 0d cc 05 00    	call   *0x5cc0d(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5c5f3:	4c 89 f7             	mov    %r14,%rdi
 2f5c5f6:	e8 c5 5a 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5c5fb:	e9 db dd ff ff       	jmp    2f5a3db <<standard::voice::Voice>::generate_sample+0xfb>
 2f5c600:	48 89 ef             	mov    %rbp,%rdi
 2f5c603:	e8 b8 5a 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5c608:	e9 14 de ff ff       	jmp    2f5a421 <<standard::voice::Voice>::generate_sample+0x141>
 2f5c60d:	48 8d 0d fc 9f 05 00 	lea    0x59ffc(%rip),%rcx        # 2fb6610 <__frame_dummy_init_array_entry+0x20>
 2f5c614:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c619:	31 ff                	xor    %edi,%edi
 2f5c61b:	ff 15 df cb 05 00    	call   *0x5cbdf(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5c621:	cc                   	int3
 2f5c622:	cc                   	int3
 2f5c623:	cc                   	int3
 2f5c624:	cc                   	int3
 2f5c625:	cc                   	int3
 2f5c626:	cc                   	int3
 2f5c627:	cc                   	int3
 2f5c628:	cc                   	int3
 2f5c629:	cc                   	int3
 2f5c62a:	cc                   	int3
 2f5c62b:	cc                   	int3
 2f5c62c:	cc                   	int3
 2f5c62d:	cc                   	int3
 2f5c62e:	cc                   	int3
 2f5c62f:	cc                   	int3


0000000002f5c630 <<standard::voice::Voice>::generate_samples>:
 2f5c630:	55                   	push   %rbp
 2f5c631:	41 57                	push   %r15
 2f5c633:	41 56                	push   %r14
 2f5c635:	41 55                	push   %r13
 2f5c637:	41 54                	push   %r12
 2f5c639:	53                   	push   %rbx
 2f5c63a:	48 81 ec 68 01 00 00 	sub    $0x168,%rsp
 2f5c641:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
 2f5c646:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
 2f5c64b:	48 89 74 24 38       	mov    %rsi,0x38(%rsp)
 2f5c650:	4d 85 c0             	test   %r8,%r8
 2f5c653:	74 60                	je     2f5c6b5 <<standard::voice::Voice>::generate_samples+0x85>
 2f5c655:	4d 89 c7             	mov    %r8,%r15
 2f5c658:	49 89 fc             	mov    %rdi,%r12
 2f5c65b:	4c 8b 74 24 30       	mov    0x30(%rsp),%r14
 2f5c660:	4d 8d 6e 10          	lea    0x10(%r14),%r13
 2f5c664:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
 2f5c66b:	00 
 2f5c66c:	4c 89 e6             	mov    %r12,%rsi
 2f5c66f:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f5c675:	48 8b 5c 24 38       	mov    0x38(%rsp),%rbx
 2f5c67a:	48 89 da             	mov    %rbx,%rdx
 2f5c67d:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
 2f5c682:	e8 59 dc ff ff       	call   2f5a2e0 <<standard::voice::Voice>::generate_sample>
 2f5c687:	0f 10 84 24 f0 00 00 	movups 0xf0(%rsp),%xmm0
 2f5c68e:	00 
 2f5c68f:	41 0f 11 06          	movups %xmm0,(%r14)
 2f5c693:	41 80 bc 24 56 02 00 	cmpb   $0x0,0x256(%r12)
 2f5c69a:	00 00 
 2f5c69c:	75 29                	jne    2f5c6c7 <<standard::voice::Voice>::generate_samples+0x97>
 2f5c69e:	41 80 bc 24 7e 02 00 	cmpb   $0x0,0x27e(%r12)
 2f5c6a5:	00 00 
 2f5c6a7:	75 1e                	jne    2f5c6c7 <<standard::voice::Voice>::generate_samples+0x97>
 2f5c6a9:	49 83 ff 01          	cmp    $0x1,%r15
 2f5c6ad:	f3 0f 7e 44 24 08    	movq   0x8(%rsp),%xmm0
 2f5c6b3:	75 42                	jne    2f5c6f7 <<standard::voice::Voice>::generate_samples+0xc7>
 2f5c6b5:	48 81 c4 68 01 00 00 	add    $0x168,%rsp
 2f5c6bc:	5b                   	pop    %rbx
 2f5c6bd:	41 5c                	pop    %r12
 2f5c6bf:	41 5d                	pop    %r13
 2f5c6c1:	41 5e                	pop    %r14
 2f5c6c3:	41 5f                	pop    %r15
 2f5c6c5:	5d                   	pop    %rbp
 2f5c6c6:	c3                   	ret
 2f5c6c7:	49 ff cf             	dec    %r15
 2f5c6ca:	4c 89 e7             	mov    %r12,%rdi
 2f5c6cd:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c6d3:	48 89 de             	mov    %rbx,%rsi
 2f5c6d6:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
 2f5c6db:	4c 89 e9             	mov    %r13,%rcx
 2f5c6de:	4d 89 f8             	mov    %r15,%r8
 2f5c6e1:	48 81 c4 68 01 00 00 	add    $0x168,%rsp
 2f5c6e8:	5b                   	pop    %rbx
 2f5c6e9:	41 5c                	pop    %r12
 2f5c6eb:	41 5d                	pop    %r13
 2f5c6ed:	41 5e                	pop    %r14
 2f5c6ef:	41 5f                	pop    %r15
 2f5c6f1:	5d                   	pop    %rbp
 2f5c6f2:	e9 79 23 00 00       	jmp    2f5ea70 <<standard::voice::Voice>::generate_pipeline_samples>
 2f5c6f7:	49 c1 e7 04          	shl    $0x4,%r15
 2f5c6fb:	4c 01 7c 24 30       	add    %r15,0x30(%rsp)
 2f5c700:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5c705:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rcx
 2f5c70c:	ff ff 7f 
 2f5c70f:	48 21 c1             	and    %rax,%rcx
 2f5c712:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f5c719:	00 f0 ff 
 2f5c71c:	48 01 ca             	add    %rcx,%rdx
 2f5c71f:	48 c1 ea 35          	shr    $0x35,%rdx
 2f5c723:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f5c729:	0f 92 c1             	setb   %cl
 2f5c72c:	48 85 c0             	test   %rax,%rax
 2f5c72f:	0f 99 c2             	setns  %dl
 2f5c732:	20 ca                	and    %cl,%dl
 2f5c734:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
 2f5c738:	48 be ff ff ff ff ff 	movabs $0xfffffffffffff,%rsi
 2f5c73f:	ff 0f 00 
 2f5c742:	48 39 f1             	cmp    %rsi,%rcx
 2f5c745:	41 0f 92 c7          	setb   %r15b
 2f5c749:	41 08 d7             	or     %dl,%r15b
 2f5c74c:	49 8d 9c 24 a8 01 00 	lea    0x1a8(%r12),%rbx
 2f5c753:	00 
 2f5c754:	48 c1 e8 34          	shr    $0x34,%rax
 2f5c758:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f5c75d:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f5c762:	0f 92 c0             	setb   %al
 2f5c765:	66 0f 2e 05 83 9c 0a 	ucomisd -0x2f5637d(%rip),%xmm0        # 63f0 <__abi_tag+0x60f4>
 2f5c76c:	fd 
 2f5c76d:	0f 93 c1             	setae  %cl
 2f5c770:	20 c1                	and    %al,%cl
 2f5c772:	88 4c 24 07          	mov    %cl,0x7(%rsp)
 2f5c776:	49 8d ac 24 f0 0c 00 	lea    0xcf0(%r12),%rbp
 2f5c77d:	00 
 2f5c77e:	f2 44 0f 10 1d 81 9d 	movsd  -0x2f5627f(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c785:	0a fd 
 2f5c787:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c78c:	f2 44 0f 10 2d 7b 9d 	movsd  -0x2f56285(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5c793:	0a fd 
 2f5c795:	f2 44 0f 10 35 9a 9c 	movsd  -0x2f56366(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5c79c:	0a fd 
 2f5c79e:	f2 44 0f 10 3d a9 9c 	movsd  -0x2f56357(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5c7a5:	0a fd 
 2f5c7a7:	f2 44 0f 10 15 b8 9c 	movsd  -0x2f56348(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5c7ae:	0a fd 
 2f5c7b0:	f2 44 0f 10 0d a7 9e 	movsd  -0x2f56159(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5c7b7:	0a fd 
 2f5c7b9:	44 88 7c 24 06       	mov    %r15b,0x6(%rsp)
 2f5c7be:	e9 86 00 00 00       	jmp    2f5c849 <<standard::voice::Voice>::generate_samples+0x219>
 2f5c7c3:	48 c7 06 00 00 00 00 	movq   $0x0,(%rsi)
 2f5c7ca:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5c7cf:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f5c7d5:	4c 89 e7             	mov    %r12,%rdi
 2f5c7d8:	e8 93 57 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5c7dd:	49 8d 9c 24 a8 01 00 	lea    0x1a8(%r12),%rbx
 2f5c7e4:	00 
 2f5c7e5:	48 89 df             	mov    %rbx,%rdi
 2f5c7e8:	e8 83 57 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5c7ed:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5c7f3:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c7f8:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c7fe:	f2 44 0f 10 1d 01 9d 	movsd  -0x2f562ff(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c805:	0a fd 
 2f5c807:	f2 44 0f 10 2d 00 9d 	movsd  -0x2f56300(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5c80e:	0a fd 
 2f5c810:	f2 44 0f 10 35 1f 9c 	movsd  -0x2f563e1(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5c817:	0a fd 
 2f5c819:	f2 44 0f 10 3d 2e 9c 	movsd  -0x2f563d2(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5c820:	0a fd 
 2f5c822:	f2 44 0f 10 15 3d 9c 	movsd  -0x2f563c3(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5c829:	0a fd 
 2f5c82b:	f2 44 0f 10 0d 2c 9e 	movsd  -0x2f561d4(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5c832:	0a fd 
 2f5c834:	66 41 0f 11 4d 00    	movupd %xmm1,0x0(%r13)
 2f5c83a:	49 83 c5 10          	add    $0x10,%r13
 2f5c83e:	4c 3b 6c 24 30       	cmp    0x30(%rsp),%r13
 2f5c843:	0f 84 6c fe ff ff    	je     2f5c6b5 <<standard::voice::Voice>::generate_samples+0x85>
 2f5c849:	66 41 0f 2e 84 24 10 	ucomisd 0xd10(%r12),%xmm0
 2f5c850:	0d 00 00 
 2f5c853:	75 06                	jne    2f5c85b <<standard::voice::Voice>::generate_samples+0x22b>
 2f5c855:	0f 8b 95 00 00 00    	jnp    2f5c8f0 <<standard::voice::Voice>::generate_samples+0x2c0>
 2f5c85b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c85f:	45 84 ff             	test   %r15b,%r15b
 2f5c862:	74 d0                	je     2f5c834 <<standard::voice::Voice>::generate_samples+0x204>
 2f5c864:	41 c6 84 24 e6 0d 00 	movb   $0x0,0xde6(%r12)
 2f5c86b:	00 00 
 2f5c86d:	f2 41 0f 11 84 24 10 	movsd  %xmm0,0xd10(%r12)
 2f5c874:	0d 00 00 
 2f5c877:	f2 41 0f 10 8c 24 18 	movsd  0xd18(%r12),%xmm1
 2f5c87e:	0d 00 00 
 2f5c881:	4c 89 e7             	mov    %r12,%rdi
 2f5c884:	49 8d b4 24 20 0d 00 	lea    0xd20(%r12),%rsi
 2f5c88b:	00 
 2f5c88c:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c892:	e8 f9 58 01 00       	call   2f72190 <<standard::envelope::Envelope>::set_input>
 2f5c897:	48 89 df             	mov    %rbx,%rdi
 2f5c89a:	49 8d b4 24 98 0d 00 	lea    0xd98(%r12),%rsi
 2f5c8a1:	00 
 2f5c8a2:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c8a8:	f2 0f 10 0d 58 9c 0a 	movsd  -0x2f563a8(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5c8af:	fd 
 2f5c8b0:	e8 db 58 01 00       	call   2f72190 <<standard::envelope::Envelope>::set_input>
 2f5c8b5:	f2 44 0f 10 0d a2 9d 	movsd  -0x2f5625e(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5c8bc:	0a fd 
 2f5c8be:	f2 44 0f 10 15 a1 9b 	movsd  -0x2f5645f(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5c8c5:	0a fd 
 2f5c8c7:	f2 44 0f 10 3d 80 9b 	movsd  -0x2f56480(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5c8ce:	0a fd 
 2f5c8d0:	f2 44 0f 10 35 5f 9b 	movsd  -0x2f564a1(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5c8d7:	0a fd 
 2f5c8d9:	f2 44 0f 10 2d 2e 9c 	movsd  -0x2f563d2(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5c8e0:	0a fd 
 2f5c8e2:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c8e7:	f2 44 0f 10 1d 18 9c 	movsd  -0x2f563e8(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c8ee:	0a fd 
 2f5c8f0:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c8f4:	49 83 3c 24 00       	cmpq   $0x0,(%r12)
 2f5c8f9:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5c8fd:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5c904:	00 00 
 2f5c906:	74 6e                	je     2f5c976 <<standard::voice::Voice>::generate_samples+0x346>
 2f5c908:	41 80 bc 24 82 00 00 	cmpb   $0x0,0x82(%r12)
 2f5c90f:	00 00 
 2f5c911:	0f 85 32 20 00 00    	jne    2f5e949 <<standard::voice::Voice>::generate_samples+0x2319>
 2f5c917:	49 83 7c 24 68 00    	cmpq   $0x0,0x68(%r12)
 2f5c91d:	75 47                	jne    2f5c966 <<standard::voice::Voice>::generate_samples+0x336>
 2f5c91f:	4c 89 e7             	mov    %r12,%rdi
 2f5c922:	e8 f9 50 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5c927:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c92b:	f2 44 0f 10 0d 2c 9d 	movsd  -0x2f562d4(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5c932:	0a fd 
 2f5c934:	f2 44 0f 10 15 2b 9b 	movsd  -0x2f564d5(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5c93b:	0a fd 
 2f5c93d:	f2 44 0f 10 3d 0a 9b 	movsd  -0x2f564f6(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5c944:	0a fd 
 2f5c946:	f2 44 0f 10 35 e9 9a 	movsd  -0x2f56517(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5c94d:	0a fd 
 2f5c94f:	f2 44 0f 10 2d b8 9b 	movsd  -0x2f56448(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5c956:	0a fd 
 2f5c958:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c95d:	f2 44 0f 10 1d a2 9b 	movsd  -0x2f5645e(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c964:	0a fd 
 2f5c966:	f2 41 0f 10 44 24 50 	movsd  0x50(%r12),%xmm0
 2f5c96d:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5c974:	00 00 
 2f5c976:	48 83 3b 00          	cmpq   $0x0,(%rbx)
 2f5c97a:	74 67                	je     2f5c9e3 <<standard::voice::Voice>::generate_samples+0x3b3>
 2f5c97c:	41 80 bc 24 2a 02 00 	cmpb   $0x0,0x22a(%r12)
 2f5c983:	00 00 
 2f5c985:	0f 85 cb 1f 00 00    	jne    2f5e956 <<standard::voice::Voice>::generate_samples+0x2326>
 2f5c98b:	49 83 bc 24 10 02 00 	cmpq   $0x0,0x210(%r12)
 2f5c992:	00 00 
 2f5c994:	75 43                	jne    2f5c9d9 <<standard::voice::Voice>::generate_samples+0x3a9>
 2f5c996:	48 89 df             	mov    %rbx,%rdi
 2f5c999:	e8 82 50 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5c99e:	f2 44 0f 10 0d b9 9c 	movsd  -0x2f56347(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5c9a5:	0a fd 
 2f5c9a7:	f2 44 0f 10 15 b8 9a 	movsd  -0x2f56548(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5c9ae:	0a fd 
 2f5c9b0:	f2 44 0f 10 3d 97 9a 	movsd  -0x2f56569(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5c9b7:	0a fd 
 2f5c9b9:	f2 44 0f 10 35 76 9a 	movsd  -0x2f5658a(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5c9c0:	0a fd 
 2f5c9c2:	f2 44 0f 10 2d 45 9b 	movsd  -0x2f564bb(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5c9c9:	0a fd 
 2f5c9cb:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c9d0:	f2 44 0f 10 1d 2f 9b 	movsd  -0x2f564d1(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c9d7:	0a fd 
 2f5c9d9:	f2 41 0f 10 8c 24 f8 	movsd  0x1f8(%r12),%xmm1
 2f5c9e0:	01 00 00 
 2f5c9e3:	41 0f b6 9c 24 e5 0d 	movzbl 0xde5(%r12),%ebx
 2f5c9ea:	00 00 
 2f5c9ec:	84 db                	test   %bl,%bl
 2f5c9ee:	0f 84 85 00 00 00    	je     2f5ca79 <<standard::voice::Voice>::generate_samples+0x449>
 2f5c9f4:	f2 41 0f 59 8c 24 c0 	mulsd  0xdc0(%r12),%xmm1
 2f5c9fb:	0d 00 00 
 2f5c9fe:	66 41 0f 2e 8c 24 c8 	ucomisd 0xdc8(%r12),%xmm1
 2f5ca05:	0d 00 00 
 2f5ca08:	75 02                	jne    2f5ca0c <<standard::voice::Voice>::generate_samples+0x3dc>
 2f5ca0a:	7b 6d                	jnp    2f5ca79 <<standard::voice::Voice>::generate_samples+0x449>
 2f5ca0c:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5ca10:	f2 0f 5e 05 a0 9b 0a 	divsd  -0x2f56460(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f5ca17:	fd 
 2f5ca18:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f5ca1e:	ff 15 cc c7 05 00    	call   *0x5c7cc(%rip)        # 2fb91f0 <exp2@GLIBC_2.29>
 2f5ca24:	f2 44 0f 10 0d 33 9c 	movsd  -0x2f563cd(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5ca2b:	0a fd 
 2f5ca2d:	f2 44 0f 10 15 32 9a 	movsd  -0x2f565ce(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5ca34:	0a fd 
 2f5ca36:	f2 44 0f 10 3d 11 9a 	movsd  -0x2f565ef(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5ca3d:	0a fd 
 2f5ca3f:	f2 44 0f 10 35 f0 99 	movsd  -0x2f56610(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5ca46:	0a fd 
 2f5ca48:	f2 44 0f 10 2d bf 9a 	movsd  -0x2f56541(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5ca4f:	0a fd 
 2f5ca51:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5ca56:	f2 44 0f 10 1d a9 9a 	movsd  -0x2f56557(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5ca5d:	0a fd 
 2f5ca5f:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f5ca65:	f2 41 0f 11 8c 24 c8 	movsd  %xmm1,0xdc8(%r12)
 2f5ca6c:	0d 00 00 
 2f5ca6f:	f2 41 0f 11 84 24 d0 	movsd  %xmm0,0xdd0(%r12)
 2f5ca76:	0d 00 00 
 2f5ca79:	41 80 bc 24 80 00 00 	cmpb   $0x0,0x80(%r12)
 2f5ca80:	00 00 
 2f5ca82:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
 2f5ca87:	0f 10 00             	movups (%rax),%xmm0
 2f5ca8a:	0f 29 84 24 f0 00 00 	movaps %xmm0,0xf0(%rsp)
 2f5ca91:	00 
 2f5ca92:	0f 10 00             	movups (%rax),%xmm0
 2f5ca95:	48 8d 8c 24 00 01 00 	lea    0x100(%rsp),%rcx
 2f5ca9c:	00 
 2f5ca9d:	0f 11 01             	movups %xmm0,(%rcx)
 2f5caa0:	0f 10 00             	movups (%rax),%xmm0
 2f5caa3:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f5caa7:	0f 10 00             	movups (%rax),%xmm0
 2f5caaa:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f5caae:	0f 10 00             	movups (%rax),%xmm0
 2f5cab1:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f5cab5:	0f 10 00             	movups (%rax),%xmm0
 2f5cab8:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f5cabc:	66 0f 10 00          	movupd (%rax),%xmm0
 2f5cac0:	66 0f 11 41 50       	movupd %xmm0,0x50(%rcx)
 2f5cac5:	0f 84 15 16 00 00    	je     2f5e0e0 <<standard::voice::Voice>::generate_samples+0x1ab0>
 2f5cacb:	48 c7 84 24 c8 00 00 	movq   $0x0,0xc8(%rsp)
 2f5cad2:	00 00 00 00 00 
 2f5cad7:	66 41 0f 10 84 24 e0 	movupd 0xce0(%r12),%xmm0
 2f5cade:	0c 00 00 
 2f5cae1:	66 0f 11 84 24 d0 00 	movupd %xmm0,0xd0(%rsp)
 2f5cae8:	00 00 
 2f5caea:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5caee:	66 0f 29 44 24 10    	movapd %xmm0,0x10(%rsp)
 2f5caf4:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5caf8:	41 bf 9b 01 00 00    	mov    $0x19b,%r15d
 2f5cafe:	31 db                	xor    %ebx,%ebx
 2f5cb00:	45 31 f6             	xor    %r14d,%r14d
 2f5cb03:	eb 2a                	jmp    2f5cb2f <<standard::voice::Voice>::generate_samples+0x4ff>
 2f5cb05:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f5cb0c:	00 00 00 00 
 2f5cb10:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5cb14:	49 81 c6 a8 fc ff ff 	add    $0xfffffffffffffca8,%r14
 2f5cb1b:	49 ff cf             	dec    %r15
 2f5cb1e:	48 83 c3 d8          	add    $0xffffffffffffffd8,%rbx
 2f5cb22:	49 81 fe f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%r14
 2f5cb29:	0f 84 e1 15 00 00    	je     2f5e110 <<standard::voice::Voice>::generate_samples+0x1ae0>
 2f5cb2f:	41 c6 84 1c a7 02 00 	movb   $0x1,0x2a7(%r12,%rbx,1)
 2f5cb36:	00 01 
 2f5cb38:	f2 41 0f 11 9c 1c 90 	movsd  %xmm3,0x290(%r12,%rbx,1)
 2f5cb3f:	02 00 00 
 2f5cb42:	4d 85 f6             	test   %r14,%r14
 2f5cb45:	74 19                	je     2f5cb60 <<standard::voice::Voice>::generate_samples+0x530>
 2f5cb47:	f2 43 0f 10 44 fc 18 	movsd  0x18(%r12,%r15,8),%xmm0
 2f5cb4e:	f2 41 0f c2 c4 04    	cmpneqsd %xmm12,%xmm0
 2f5cb54:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5cb59:	83 e0 01             	and    $0x1,%eax
 2f5cb5c:	eb 04                	jmp    2f5cb62 <<standard::voice::Voice>::generate_samples+0x532>
 2f5cb5e:	66 90                	xchg   %ax,%ax
 2f5cb60:	31 c0                	xor    %eax,%eax
 2f5cb62:	49 8d 14 1c          	lea    (%r12,%rbx,1),%rdx
 2f5cb66:	48 81 c2 80 02 00 00 	add    $0x280,%rdx
 2f5cb6d:	41 88 84 1c a6 02 00 	mov    %al,0x2a6(%r12,%rbx,1)
 2f5cb74:	00 
 2f5cb75:	f2 43 0f 10 04 fc    	movsd  (%r12,%r15,8),%xmm0
 2f5cb7b:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5cb80:	0f 85 8a 00 00 00    	jne    2f5cc10 <<standard::voice::Voice>::generate_samples+0x5e0>
 2f5cb86:	0f 8a 84 00 00 00    	jp     2f5cc10 <<standard::voice::Voice>::generate_samples+0x5e0>
 2f5cb8c:	f2 42 0f 10 84 fc 00 	movsd  -0xc00(%rsp,%r15,8),%xmm0
 2f5cb93:	f4 ff ff 
 2f5cb96:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5cb9b:	75 73                	jne    2f5cc10 <<standard::voice::Voice>::generate_samples+0x5e0>
 2f5cb9d:	7a 71                	jp     2f5cc10 <<standard::voice::Voice>::generate_samples+0x5e0>
 2f5cb9f:	41 0f b6 8c 1c a4 02 	movzbl 0x2a4(%r12,%rbx,1),%ecx
 2f5cba6:	00 00 
 2f5cba8:	83 f9 04             	cmp    $0x4,%ecx
 2f5cbab:	0f 84 e6 03 00 00    	je     2f5cf97 <<standard::voice::Voice>::generate_samples+0x967>
 2f5cbb1:	4b 8d 34 34          	lea    (%r12,%r14,1),%rsi
 2f5cbb5:	48 81 c6 58 09 00 00 	add    $0x958,%rsi
 2f5cbbc:	85 c9                	test   %ecx,%ecx
 2f5cbbe:	84 c0                	test   %al,%al
 2f5cbc0:	0f 84 3d 05 00 00    	je     2f5d103 <<standard::voice::Voice>::generate_samples+0xad3>
 2f5cbc6:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cbcb:	e8 b0 da 00 00       	call   2f6a680 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5cbd0:	f2 44 0f 10 0d 87 9a 	movsd  -0x2f56579(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5cbd7:	0a fd 
 2f5cbd9:	f2 44 0f 10 15 86 98 	movsd  -0x2f5677a(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5cbe0:	0a fd 
 2f5cbe2:	f2 44 0f 10 3d 65 98 	movsd  -0x2f5679b(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5cbe9:	0a fd 
 2f5cbeb:	f2 44 0f 10 35 44 98 	movsd  -0x2f567bc(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5cbf2:	0a fd 
 2f5cbf4:	f2 44 0f 10 2d 13 99 	movsd  -0x2f566ed(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5cbfb:	0a fd 
 2f5cbfd:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5cc02:	f2 44 0f 10 1d fd 98 	movsd  -0x2f56703(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cc09:	0a fd 
 2f5cc0b:	e9 e0 04 00 00       	jmp    2f5d0f0 <<standard::voice::Voice>::generate_samples+0xac0>
 2f5cc10:	41 0f b6 8c 1c a4 02 	movzbl 0x2a4(%r12,%rbx,1),%ecx
 2f5cc17:	00 00 
 2f5cc19:	83 f9 04             	cmp    $0x4,%ecx
 2f5cc1c:	74 32                	je     2f5cc50 <<standard::voice::Voice>::generate_samples+0x620>
 2f5cc1e:	4b 8d 34 34          	lea    (%r12,%r14,1),%rsi
 2f5cc22:	48 81 c6 58 09 00 00 	add    $0x958,%rsi
 2f5cc29:	85 c9                	test   %ecx,%ecx
 2f5cc2b:	0f 85 0f 03 00 00    	jne    2f5cf40 <<standard::voice::Voice>::generate_samples+0x910>
 2f5cc31:	84 c0                	test   %al,%al
 2f5cc33:	0f 84 6e 06 00 00    	je     2f5d2a7 <<standard::voice::Voice>::generate_samples+0xc77>
 2f5cc39:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cc3e:	e8 4d dd 00 00       	call   2f6a990 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5cc43:	e9 02 03 00 00       	jmp    2f5cf4a <<standard::voice::Voice>::generate_samples+0x91a>
 2f5cc48:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f5cc4f:	00 
 2f5cc50:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5cc56:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cc5d:	ff 
 2f5cc5e:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5cc62:	66 0f 29 84 24 b0 00 	movapd %xmm0,0xb0(%rsp)
 2f5cc69:	00 00 
 2f5cc6b:	66 0f 29 84 24 a0 00 	movapd %xmm0,0xa0(%rsp)
 2f5cc72:	00 00 
 2f5cc74:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f5cc7b:	00 00 
 2f5cc7d:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
 2f5cc84:	00 00 00 00 00 
 2f5cc89:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cc8d:	0f 83 f8 1c 00 00    	jae    2f5e98b <<standard::voice::Voice>::generate_samples+0x235b>
 2f5cc93:	48 85 f6             	test   %rsi,%rsi
 2f5cc96:	0f 84 3f 02 00 00    	je     2f5cedb <<standard::voice::Voice>::generate_samples+0x8ab>
 2f5cc9c:	4a 8b 8c 35 10 ff ff 	mov    -0xf0(%rbp,%r14,1),%rcx
 2f5cca3:	ff 
 2f5cca4:	4a 8b 84 35 18 ff ff 	mov    -0xe8(%rbp,%r14,1),%rax
 2f5ccab:	ff 
 2f5ccac:	4a 8b 94 35 28 ff ff 	mov    -0xd8(%rbp,%r14,1),%rdx
 2f5ccb3:	ff 
 2f5ccb4:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ccb8:	49 89 c1             	mov    %rax,%r9
 2f5ccbb:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ccbf:	4a 8b bc 35 20 ff ff 	mov    -0xe0(%rbp,%r14,1),%rdi
 2f5ccc6:	ff 
 2f5ccc7:	48 31 cf             	xor    %rcx,%rdi
 2f5ccca:	48 31 c2             	xor    %rax,%rdx
 2f5cccd:	48 31 f8             	xor    %rdi,%rax
 2f5ccd0:	48 31 d1             	xor    %rdx,%rcx
 2f5ccd3:	4c 31 cf             	xor    %r9,%rdi
 2f5ccd6:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ccda:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ccde:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cce1:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cce6:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5cceb:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ccef:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5ccf4:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5ccfb:	00 00 
 2f5ccfd:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5cd01:	0f 84 b4 01 00 00    	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cd07:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cd0b:	49 89 c1             	mov    %rax,%r9
 2f5cd0e:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cd12:	48 31 cf             	xor    %rcx,%rdi
 2f5cd15:	48 31 c2             	xor    %rax,%rdx
 2f5cd18:	48 31 f8             	xor    %rdi,%rax
 2f5cd1b:	48 31 d1             	xor    %rdx,%rcx
 2f5cd1e:	4c 31 cf             	xor    %r9,%rdi
 2f5cd21:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cd25:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cd29:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cd2c:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cd31:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5cd36:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cd3a:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5cd3f:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5cd46:	00 00 
 2f5cd48:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5cd4c:	0f 84 69 01 00 00    	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cd52:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cd56:	49 89 c1             	mov    %rax,%r9
 2f5cd59:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cd5d:	48 31 cf             	xor    %rcx,%rdi
 2f5cd60:	48 31 c2             	xor    %rax,%rdx
 2f5cd63:	48 31 f8             	xor    %rdi,%rax
 2f5cd66:	48 31 d1             	xor    %rdx,%rcx
 2f5cd69:	4c 31 cf             	xor    %r9,%rdi
 2f5cd6c:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cd70:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cd74:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cd77:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cd7c:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5cd81:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cd85:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5cd8a:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5cd91:	00 00 
 2f5cd93:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5cd97:	0f 84 1e 01 00 00    	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cd9d:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cda1:	49 89 c1             	mov    %rax,%r9
 2f5cda4:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cda8:	48 31 cf             	xor    %rcx,%rdi
 2f5cdab:	48 31 c2             	xor    %rax,%rdx
 2f5cdae:	48 31 f8             	xor    %rdi,%rax
 2f5cdb1:	48 31 d1             	xor    %rdx,%rcx
 2f5cdb4:	4c 31 cf             	xor    %r9,%rdi
 2f5cdb7:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cdbb:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cdbf:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cdc2:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cdc7:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5cdcc:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cdd0:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5cdd5:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f5cddc:	00 00 
 2f5cdde:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5cde2:	0f 84 d3 00 00 00    	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cde8:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cdec:	49 89 c1             	mov    %rax,%r9
 2f5cdef:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cdf3:	48 31 cf             	xor    %rcx,%rdi
 2f5cdf6:	48 31 c2             	xor    %rax,%rdx
 2f5cdf9:	48 31 f8             	xor    %rdi,%rax
 2f5cdfc:	48 31 d1             	xor    %rdx,%rcx
 2f5cdff:	4c 31 cf             	xor    %r9,%rdi
 2f5ce02:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ce06:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ce0a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ce0d:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5ce12:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5ce17:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ce1b:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5ce20:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f5ce27:	00 00 
 2f5ce29:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5ce2d:	0f 84 88 00 00 00    	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5ce33:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ce37:	49 89 c1             	mov    %rax,%r9
 2f5ce3a:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ce3e:	48 31 cf             	xor    %rcx,%rdi
 2f5ce41:	48 31 c2             	xor    %rax,%rdx
 2f5ce44:	48 31 f8             	xor    %rdi,%rax
 2f5ce47:	48 31 d1             	xor    %rdx,%rcx
 2f5ce4a:	4c 31 cf             	xor    %r9,%rdi
 2f5ce4d:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ce51:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ce55:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ce58:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5ce5d:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5ce62:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ce66:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5ce6b:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
 2f5ce72:	00 00 
 2f5ce74:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5ce78:	74 41                	je     2f5cebb <<standard::voice::Voice>::generate_samples+0x88b>
 2f5ce7a:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ce7e:	49 89 c1             	mov    %rax,%r9
 2f5ce81:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ce85:	48 31 cf             	xor    %rcx,%rdi
 2f5ce88:	48 31 c2             	xor    %rax,%rdx
 2f5ce8b:	48 31 f8             	xor    %rdi,%rax
 2f5ce8e:	48 31 d1             	xor    %rdx,%rcx
 2f5ce91:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ce95:	4c 31 cf             	xor    %r9,%rdi
 2f5ce98:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ce9c:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ce9f:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cea4:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
 2f5cea9:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cead:	f2 41 0f 58 c6       	addsd  %xmm14,%xmm0
 2f5ceb2:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
 2f5ceb9:	00 00 
 2f5cebb:	4a 89 8c 35 10 ff ff 	mov    %rcx,-0xf0(%rbp,%r14,1)
 2f5cec2:	ff 
 2f5cec3:	4a 89 94 35 28 ff ff 	mov    %rdx,-0xd8(%rbp,%r14,1)
 2f5ceca:	ff 
 2f5cecb:	4a 89 84 35 18 ff ff 	mov    %rax,-0xe8(%rbp,%r14,1)
 2f5ced2:	ff 
 2f5ced3:	4a 89 bc 35 20 ff ff 	mov    %rdi,-0xe0(%rbp,%r14,1)
 2f5ceda:	ff 
 2f5cedb:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
 2f5cee2:	00 
 2f5cee3:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
 2f5cee8:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
 2f5ceef:	00 00 
 2f5cef1:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
 2f5cef8:	00 00 
 2f5cefa:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
 2f5cf01:	00 00 
 2f5cf03:	66 0f 29 54 24 60    	movapd %xmm2,0x60(%rsp)
 2f5cf09:	66 0f 29 4c 24 50    	movapd %xmm1,0x50(%rsp)
 2f5cf0f:	66 0f 29 44 24 40    	movapd %xmm0,0x40(%rsp)
 2f5cf15:	48 89 74 24 78       	mov    %rsi,0x78(%rsp)
 2f5cf1a:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cf21:	ff 
 2f5cf22:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cf26:	0f 82 c4 09 00 00    	jb     2f5d8f0 <<standard::voice::Voice>::generate_samples+0x12c0>
 2f5cf2c:	e9 32 1a 00 00       	jmp    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5cf31:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5cf38:	0f 1f 84 00 00 00 00 
 2f5cf3f:	00 
 2f5cf40:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cf45:	e8 a6 e6 00 00       	call   2f6b5f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5cf4a:	f2 44 0f 10 0d 0d 97 	movsd  -0x2f568f3(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5cf51:	0a fd 
 2f5cf53:	f2 44 0f 10 15 0c 95 	movsd  -0x2f56af4(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5cf5a:	0a fd 
 2f5cf5c:	f2 44 0f 10 3d eb 94 	movsd  -0x2f56b15(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5cf63:	0a fd 
 2f5cf65:	f2 44 0f 10 35 ca 94 	movsd  -0x2f56b36(%rip),%xmm14        # 6438 <__abi_tag+0x613c>
 2f5cf6c:	0a fd 
 2f5cf6e:	f2 44 0f 10 2d 99 95 	movsd  -0x2f56a67(%rip),%xmm13        # 6510 <__abi_tag+0x6214>
 2f5cf75:	0a fd 
 2f5cf77:	f2 44 0f 10 1d 88 95 	movsd  -0x2f56a78(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cf7e:	0a fd 
 2f5cf80:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cf87:	ff 
 2f5cf88:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cf8c:	0f 82 5e 09 00 00    	jb     2f5d8f0 <<standard::voice::Voice>::generate_samples+0x12c0>
 2f5cf92:	e9 cc 19 00 00       	jmp    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5cf97:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5cf9d:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cfa4:	ff 
 2f5cfa5:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cfa9:	0f 83 dc 19 00 00    	jae    2f5e98b <<standard::voice::Voice>::generate_samples+0x235b>
 2f5cfaf:	48 85 f6             	test   %rsi,%rsi
 2f5cfb2:	0f 84 38 01 00 00    	je     2f5d0f0 <<standard::voice::Voice>::generate_samples+0xac0>
 2f5cfb8:	4a 8b 84 35 10 ff ff 	mov    -0xf0(%rbp,%r14,1),%rax
 2f5cfbf:	ff 
 2f5cfc0:	4a 8b 8c 35 18 ff ff 	mov    -0xe8(%rbp,%r14,1),%rcx
 2f5cfc7:	ff 
 2f5cfc8:	49 89 c8             	mov    %rcx,%r8
 2f5cfcb:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cfcf:	4a 8b 94 35 20 ff ff 	mov    -0xe0(%rbp,%r14,1),%rdx
 2f5cfd6:	ff 
 2f5cfd7:	48 31 c2             	xor    %rax,%rdx
 2f5cfda:	48 89 d7             	mov    %rdx,%rdi
 2f5cfdd:	48 31 cf             	xor    %rcx,%rdi
 2f5cfe0:	4a 33 8c 35 28 ff ff 	xor    -0xd8(%rbp,%r14,1),%rcx
 2f5cfe7:	ff 
 2f5cfe8:	48 31 c8             	xor    %rcx,%rax
 2f5cfeb:	4c 31 c2             	xor    %r8,%rdx
 2f5cfee:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cff2:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5cff6:	0f 84 be 00 00 00    	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5cffc:	49 89 f8             	mov    %rdi,%r8
 2f5cfff:	49 c1 e0 11          	shl    $0x11,%r8
 2f5d003:	48 31 c2             	xor    %rax,%rdx
 2f5d006:	48 31 f9             	xor    %rdi,%rcx
 2f5d009:	48 31 d7             	xor    %rdx,%rdi
 2f5d00c:	48 31 c8             	xor    %rcx,%rax
 2f5d00f:	4c 31 c2             	xor    %r8,%rdx
 2f5d012:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d016:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d01a:	0f 84 9a 00 00 00    	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5d020:	49 89 f8             	mov    %rdi,%r8
 2f5d023:	49 c1 e0 11          	shl    $0x11,%r8
 2f5d027:	48 31 c2             	xor    %rax,%rdx
 2f5d02a:	48 31 f9             	xor    %rdi,%rcx
 2f5d02d:	48 31 d7             	xor    %rdx,%rdi
 2f5d030:	48 31 c8             	xor    %rcx,%rax
 2f5d033:	4c 31 c2             	xor    %r8,%rdx
 2f5d036:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d03a:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d03e:	74 7a                	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5d040:	49 89 f8             	mov    %rdi,%r8
 2f5d043:	49 c1 e0 11          	shl    $0x11,%r8
 2f5d047:	48 31 c2             	xor    %rax,%rdx
 2f5d04a:	48 31 f9             	xor    %rdi,%rcx
 2f5d04d:	48 31 d7             	xor    %rdx,%rdi
 2f5d050:	48 31 c8             	xor    %rcx,%rax
 2f5d053:	4c 31 c2             	xor    %r8,%rdx
 2f5d056:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d05a:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d05e:	74 5a                	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5d060:	49 89 f8             	mov    %rdi,%r8
 2f5d063:	49 c1 e0 11          	shl    $0x11,%r8
 2f5d067:	48 31 c2             	xor    %rax,%rdx
 2f5d06a:	48 31 f9             	xor    %rdi,%rcx
 2f5d06d:	48 31 d7             	xor    %rdx,%rdi
 2f5d070:	48 31 c8             	xor    %rcx,%rax
 2f5d073:	4c 31 c2             	xor    %r8,%rdx
 2f5d076:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d07a:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d07e:	74 3a                	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5d080:	49 89 f8             	mov    %rdi,%r8
 2f5d083:	49 c1 e0 11          	shl    $0x11,%r8
 2f5d087:	48 31 c2             	xor    %rax,%rdx
 2f5d08a:	48 31 f9             	xor    %rdi,%rcx
 2f5d08d:	48 31 d7             	xor    %rdx,%rdi
 2f5d090:	48 31 c8             	xor    %rcx,%rax
 2f5d093:	4c 31 c2             	xor    %r8,%rdx
 2f5d096:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d09a:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d09e:	74 1a                	je     2f5d0ba <<standard::voice::Voice>::generate_samples+0xa8a>
 2f5d0a0:	48 89 fe             	mov    %rdi,%rsi
 2f5d0a3:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5d0a7:	48 31 c2             	xor    %rax,%rdx
 2f5d0aa:	48 31 f9             	xor    %rdi,%rcx
 2f5d0ad:	48 31 d7             	xor    %rdx,%rdi
 2f5d0b0:	48 31 c8             	xor    %rcx,%rax
 2f5d0b3:	48 31 f2             	xor    %rsi,%rdx
 2f5d0b6:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5d0ba:	4a 89 84 35 10 ff ff 	mov    %rax,-0xf0(%rbp,%r14,1)
 2f5d0c1:	ff 
 2f5d0c2:	4a 89 8c 35 28 ff ff 	mov    %rcx,-0xd8(%rbp,%r14,1)
 2f5d0c9:	ff 
 2f5d0ca:	4a 89 bc 35 18 ff ff 	mov    %rdi,-0xe8(%rbp,%r14,1)
 2f5d0d1:	ff 
 2f5d0d2:	4a 89 94 35 20 ff ff 	mov    %rdx,-0xe0(%rbp,%r14,1)
 2f5d0d9:	ff 
 2f5d0da:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d0e1:	ff 
 2f5d0e2:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d0e6:	72 33                	jb     2f5d11b <<standard::voice::Voice>::generate_samples+0xaeb>
 2f5d0e8:	e9 76 18 00 00       	jmp    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5d0ed:	0f 1f 00             	nopl   (%rax)
 2f5d0f0:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d0f7:	ff 
 2f5d0f8:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d0fc:	72 1d                	jb     2f5d11b <<standard::voice::Voice>::generate_samples+0xaeb>
 2f5d0fe:	e9 60 18 00 00       	jmp    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5d103:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5d109:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d110:	ff 
 2f5d111:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d115:	0f 83 48 18 00 00    	jae    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5d11b:	48 85 f6             	test   %rsi,%rsi
 2f5d11e:	0f 84 ec f9 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d124:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d12b:	fe ff ff 
 2f5d12e:	f2 42 0f 58 44 35 80 	addsd  -0x80(%rbp,%r14,1),%xmm0
 2f5d135:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d13a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d13f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d144:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d148:	f2 42 0f 11 84 35 40 	movsd  %xmm0,-0x1c0(%rbp,%r14,1)
 2f5d14f:	fe ff ff 
 2f5d152:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d156:	0f 84 b4 f9 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d15c:	f2 42 0f 10 84 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm0
 2f5d163:	fe ff ff 
 2f5d166:	f2 42 0f 58 44 35 88 	addsd  -0x78(%rbp,%r14,1),%xmm0
 2f5d16d:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d172:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d177:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d17c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d180:	f2 42 0f 11 84 35 48 	movsd  %xmm0,-0x1b8(%rbp,%r14,1)
 2f5d187:	fe ff ff 
 2f5d18a:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d18e:	0f 84 7c f9 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d194:	f2 42 0f 10 84 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm0
 2f5d19b:	fe ff ff 
 2f5d19e:	f2 42 0f 58 44 35 90 	addsd  -0x70(%rbp,%r14,1),%xmm0
 2f5d1a5:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d1aa:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d1af:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d1b4:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d1b8:	f2 42 0f 11 84 35 50 	movsd  %xmm0,-0x1b0(%rbp,%r14,1)
 2f5d1bf:	fe ff ff 
 2f5d1c2:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d1c6:	0f 84 44 f9 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d1cc:	f2 42 0f 10 84 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm0
 2f5d1d3:	fe ff ff 
 2f5d1d6:	f2 42 0f 58 44 35 98 	addsd  -0x68(%rbp,%r14,1),%xmm0
 2f5d1dd:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d1e2:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d1e7:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d1ec:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d1f0:	f2 42 0f 11 84 35 58 	movsd  %xmm0,-0x1a8(%rbp,%r14,1)
 2f5d1f7:	fe ff ff 
 2f5d1fa:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d1fe:	0f 84 0c f9 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d204:	f2 42 0f 10 84 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm0
 2f5d20b:	fe ff ff 
 2f5d20e:	f2 42 0f 58 44 35 a0 	addsd  -0x60(%rbp,%r14,1),%xmm0
 2f5d215:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d21a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d21f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d224:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d228:	f2 42 0f 11 84 35 60 	movsd  %xmm0,-0x1a0(%rbp,%r14,1)
 2f5d22f:	fe ff ff 
 2f5d232:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d236:	0f 84 d4 f8 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d23c:	f2 42 0f 10 84 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm0
 2f5d243:	fe ff ff 
 2f5d246:	f2 42 0f 58 44 35 a8 	addsd  -0x58(%rbp,%r14,1),%xmm0
 2f5d24d:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d252:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d257:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d25c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d260:	f2 42 0f 11 84 35 68 	movsd  %xmm0,-0x198(%rbp,%r14,1)
 2f5d267:	fe ff ff 
 2f5d26a:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d26e:	0f 84 9c f8 ff ff    	je     2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d274:	f2 42 0f 10 84 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm0
 2f5d27b:	fe ff ff 
 2f5d27e:	f2 42 0f 58 44 35 b0 	addsd  -0x50(%rbp,%r14,1),%xmm0
 2f5d285:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d28a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d28f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d294:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d298:	f2 42 0f 11 84 35 70 	movsd  %xmm0,-0x190(%rbp,%r14,1)
 2f5d29f:	fe ff ff 
 2f5d2a2:	e9 69 f8 ff ff       	jmp    2f5cb10 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f5d2a7:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d2ae:	ff 
 2f5d2af:	66 0f e6 c3          	cvttpd2dq %xmm3,%xmm0
 2f5d2b3:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5d2b7:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5d2bd:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5d2c1:	66 41 0f 2e dc       	ucomisd %xmm12,%xmm3
 2f5d2c6:	0f 85 fa 03 00 00    	jne    2f5d6c6 <<standard::voice::Voice>::generate_samples+0x1096>
 2f5d2cc:	0f 8a f4 03 00 00    	jp     2f5d6c6 <<standard::voice::Voice>::generate_samples+0x1096>
 2f5d2d2:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d2d6:	0f 83 c3 16 00 00    	jae    2f5e99f <<standard::voice::Voice>::generate_samples+0x236f>
 2f5d2dc:	48 85 f6             	test   %rsi,%rsi
 2f5d2df:	0f 84 d9 04 00 00    	je     2f5d7be <<standard::voice::Voice>::generate_samples+0x118e>
 2f5d2e5:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d2ec:	fe ff ff 
 2f5d2ef:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f5d2f4:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d2f8:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5d2fc:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f5d301:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5d305:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5d30a:	89 c1                	mov    %eax,%ecx
 2f5d30c:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d30f:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5d314:	89 c1                	mov    %eax,%ecx
 2f5d316:	83 e1 01             	and    $0x1,%ecx
 2f5d319:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5d31c:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5d320:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5d324:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5d328:	66 44 0f 28 25 bf 93 	movapd -0x2f56c41(%rip),%xmm12        # 66f0 <__abi_tag+0x63f4>
 2f5d32f:	0a fd 
 2f5d331:	66 41 0f 54 d4       	andpd  %xmm12,%xmm2
 2f5d336:	f2 41 0f 59 d1       	mulsd  %xmm9,%xmm2
 2f5d33b:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5d33f:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d345:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5d34a:	0f 43 ca             	cmovae %edx,%ecx
 2f5d34d:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d351:	48 8d 3d c0 c7 83 ff 	lea    -0x7c3840(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5d358:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5d35d:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5d363:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5d367:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5d36b:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5d36f:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5d373:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d377:	83 e0 02             	and    $0x2,%eax
 2f5d37a:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d37d:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5d381:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5d386:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5d38a:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5d38e:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d392:	0f 84 19 04 00 00    	je     2f5d7b1 <<standard::voice::Voice>::generate_samples+0x1181>
 2f5d398:	f2 42 0f 10 8c 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm1
 2f5d39f:	fe ff ff 
 2f5d3a2:	f2 41 0f 59 cf       	mulsd  %xmm15,%xmm1
 2f5d3a7:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d3ab:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5d3af:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f5d3b4:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5d3b8:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5d3bd:	89 c1                	mov    %eax,%ecx
 2f5d3bf:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d3c2:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d3c7:	89 c1                	mov    %eax,%ecx
 2f5d3c9:	83 e1 01             	and    $0x1,%ecx
 2f5d3cc:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d3cf:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5d3d3:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5d3d7:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5d3db:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5d3e0:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f5d3e5:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d3e9:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d3ef:	0f 43 ca             	cmovae %edx,%ecx
 2f5d3f2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d3f6:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5d3fb:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5d401:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5d405:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d409:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5d40d:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5d411:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5d415:	83 e0 02             	and    $0x2,%eax
 2f5d418:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d41b:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5d41f:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d424:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5d428:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5d42c:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d430:	0f 84 64 04 00 00    	je     2f5d89a <<standard::voice::Voice>::generate_samples+0x126a>
 2f5d436:	f2 42 0f 10 94 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm2
 2f5d43d:	fe ff ff 
 2f5d440:	f2 41 0f 59 d7       	mulsd  %xmm15,%xmm2
 2f5d445:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d449:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f5d44d:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
 2f5d452:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f5d456:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5d45b:	89 c1                	mov    %eax,%ecx
 2f5d45d:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d460:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d465:	89 c1                	mov    %eax,%ecx
 2f5d467:	83 e1 01             	and    $0x1,%ecx
 2f5d46a:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d46d:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5d471:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5d475:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f5d479:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5d47e:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f5d483:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d487:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d48d:	0f 43 ca             	cmovae %edx,%ecx
 2f5d490:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d494:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5d499:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5d49f:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f5d4a3:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d4a7:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5d4ab:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f5d4af:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5d4b3:	83 e0 02             	and    $0x2,%eax
 2f5d4b6:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d4b9:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5d4bd:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5d4c2:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5d4c6:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5d4ca:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d4ce:	0f 84 ca 03 00 00    	je     2f5d89e <<standard::voice::Voice>::generate_samples+0x126e>
 2f5d4d4:	f2 42 0f 10 a4 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm4
 2f5d4db:	fe ff ff 
 2f5d4de:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f5d4e3:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d4e7:	f2 0f 5f dc          	maxsd  %xmm4,%xmm3
 2f5d4eb:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5d4f0:	f2 0f 5d eb          	minsd  %xmm3,%xmm5
 2f5d4f4:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5d4f9:	89 c1                	mov    %eax,%ecx
 2f5d4fb:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d4fe:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d503:	89 c1                	mov    %eax,%ecx
 2f5d505:	83 e1 01             	and    $0x1,%ecx
 2f5d508:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d50b:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d50f:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f5d513:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5d517:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5d51c:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f5d521:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d525:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d52b:	0f 43 ca             	cmovae %edx,%ecx
 2f5d52e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5d532:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f5d537:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5d53d:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f5d541:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5d545:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5d549:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5d54d:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f5d551:	83 e0 02             	and    $0x2,%eax
 2f5d554:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5d557:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5d55b:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5d560:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5d564:	f2 0f 59 e3          	mulsd  %xmm3,%xmm4
 2f5d568:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d56c:	0f 84 30 03 00 00    	je     2f5d8a2 <<standard::voice::Voice>::generate_samples+0x1272>
 2f5d572:	f2 42 0f 10 ac 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm5
 2f5d579:	fe ff ff 
 2f5d57c:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5d581:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d585:	f2 0f 5f dd          	maxsd  %xmm5,%xmm3
 2f5d589:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f5d58e:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f5d592:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5d597:	89 c1                	mov    %eax,%ecx
 2f5d599:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d59c:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d5a1:	89 c1                	mov    %eax,%ecx
 2f5d5a3:	83 e1 01             	and    $0x1,%ecx
 2f5d5a6:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5d5a9:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d5ad:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5d5b1:	f2 0f 58 de          	addsd  %xmm6,%xmm3
 2f5d5b5:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5d5ba:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f5d5bf:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d5c3:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d5c9:	0f 43 ca             	cmovae %edx,%ecx
 2f5d5cc:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5d5d0:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f5d5d5:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f5d5db:	f2 0f 5c fd          	subsd  %xmm5,%xmm7
 2f5d5df:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5d5e4:	f2 41 0f 5c d8       	subsd  %xmm8,%xmm3
 2f5d5e9:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
 2f5d5ed:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5d5f1:	83 e0 02             	and    $0x2,%eax
 2f5d5f4:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5d5f7:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5d5fb:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5d600:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5d604:	f2 0f 59 eb          	mulsd  %xmm3,%xmm5
 2f5d608:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d60c:	0f 84 94 02 00 00    	je     2f5d8a6 <<standard::voice::Voice>::generate_samples+0x1276>
 2f5d612:	f2 42 0f 10 b4 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm6
 2f5d619:	fe ff ff 
 2f5d61c:	f2 41 0f 59 f7       	mulsd  %xmm15,%xmm6
 2f5d621:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d625:	f2 0f 5f de          	maxsd  %xmm6,%xmm3
 2f5d629:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
 2f5d62e:	f2 0f 5d fb          	minsd  %xmm3,%xmm7
 2f5d632:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5d637:	89 c1                	mov    %eax,%ecx
 2f5d639:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d63c:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d641:	89 c1                	mov    %eax,%ecx
 2f5d643:	83 e1 01             	and    $0x1,%ecx
 2f5d646:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5d649:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5d64d:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5d651:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f5d655:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5d65a:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f5d65f:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d663:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d669:	0f 43 ca             	cmovae %edx,%ecx
 2f5d66c:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5d670:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f5d675:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5d67c:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f5d681:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5d686:	f2 41 0f 5c d9       	subsd  %xmm9,%xmm3
 2f5d68b:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5d690:	f2 0f 58 de          	addsd  %xmm6,%xmm3
 2f5d694:	83 e0 02             	and    $0x2,%eax
 2f5d697:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5d69b:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5d6a0:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5d6a5:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5d6aa:	f2 0f 59 f3          	mulsd  %xmm3,%xmm6
 2f5d6ae:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d6b2:	0f 85 e3 08 00 00    	jne    2f5df9b <<standard::voice::Voice>::generate_samples+0x196b>
 2f5d6b8:	f2 44 0f 10 0d 9f 8f 	movsd  -0x2f57061(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5d6bf:	0a fd 
 2f5d6c1:	e9 e4 01 00 00       	jmp    2f5d8aa <<standard::voice::Voice>::generate_samples+0x127a>
 2f5d6c6:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d6ca:	0f 83 e3 12 00 00    	jae    2f5e9b3 <<standard::voice::Voice>::generate_samples+0x2383>
 2f5d6d0:	48 85 f6             	test   %rsi,%rsi
 2f5d6d3:	0f 84 e5 00 00 00    	je     2f5d7be <<standard::voice::Voice>::generate_samples+0x118e>
 2f5d6d9:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d6e0:	fe ff ff 
 2f5d6e3:	f2 0f 58 c3          	addsd  %xmm3,%xmm0
 2f5d6e7:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d6eb:	66 0f 28 e0          	movapd %xmm0,%xmm4
 2f5d6ef:	f2 0f c2 e1 01       	cmpltsd %xmm1,%xmm4
 2f5d6f4:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5d6f9:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f5d6fd:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5d702:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5d707:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
 2f5d70c:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f5d710:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f5d715:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5d719:	f2 0f 5f c4          	maxsd  %xmm4,%xmm0
 2f5d71d:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f5d722:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5d726:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5d72b:	89 c1                	mov    %eax,%ecx
 2f5d72d:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d730:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5d735:	89 c1                	mov    %eax,%ecx
 2f5d737:	83 e1 01             	and    $0x1,%ecx
 2f5d73a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5d73d:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5d741:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5d745:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d749:	66 44 0f 28 05 9e 8f 	movapd -0x2f57062(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f5d750:	0a fd 
 2f5d752:	66 41 0f 54 d0       	andpd  %xmm8,%xmm2
 2f5d757:	f2 41 0f 59 d1       	mulsd  %xmm9,%xmm2
 2f5d75c:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5d760:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d766:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5d76b:	0f 43 ca             	cmovae %edx,%ecx
 2f5d76e:	48 8d 3d a3 c3 83 ff 	lea    -0x7c3c5d(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5d775:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5d77a:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5d780:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f5d784:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d788:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5d78c:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5d790:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d794:	83 e0 02             	and    $0x2,%eax
 2f5d797:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d79a:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5d79e:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5d7a3:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
 2f5d7a7:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5d7ab:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d7af:	75 22                	jne    2f5d7d3 <<standard::voice::Voice>::generate_samples+0x11a3>
 2f5d7b1:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d7b5:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d7b9:	e9 e0 00 00 00       	jmp    2f5d89e <<standard::voice::Voice>::generate_samples+0x126e>
 2f5d7be:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5d7c2:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d7c6:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d7ca:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d7ce:	e9 cb 00 00 00       	jmp    2f5d89e <<standard::voice::Voice>::generate_samples+0x126e>
 2f5d7d3:	f2 42 0f 10 8c 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm1
 2f5d7da:	fe ff ff 
 2f5d7dd:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
 2f5d7e1:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d7e5:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5d7e9:	f2 0f c2 ea 01       	cmpltsd %xmm2,%xmm5
 2f5d7ee:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
 2f5d7f3:	f2 0f 58 e9          	addsd  %xmm1,%xmm5
 2f5d7f7:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5d7fc:	f2 0f c2 e1 02       	cmplesd %xmm1,%xmm4
 2f5d801:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5d806:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f5d80a:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5d80f:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d813:	f2 0f 5f cd          	maxsd  %xmm5,%xmm1
 2f5d817:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
 2f5d81c:	f2 0f 5d e1          	minsd  %xmm1,%xmm4
 2f5d820:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5d825:	89 c1                	mov    %eax,%ecx
 2f5d827:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d82a:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5d82f:	89 c1                	mov    %eax,%ecx
 2f5d831:	83 e1 01             	and    $0x1,%ecx
 2f5d834:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5d837:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5d83b:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f5d83f:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5d843:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
 2f5d848:	f2 41 0f 59 e1       	mulsd  %xmm9,%xmm4
 2f5d84d:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5d851:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d857:	0f 43 ca             	cmovae %edx,%ecx
 2f5d85a:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5d85f:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5d865:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f5d869:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d86d:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5d871:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5d875:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5d879:	83 e0 02             	and    $0x2,%eax
 2f5d87c:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d87f:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5d883:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d888:	f2 0f 5c cd          	subsd  %xmm5,%xmm1
 2f5d88c:	f2 0f 59 cc          	mulsd  %xmm4,%xmm1
 2f5d890:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d894:	0f 85 94 03 00 00    	jne    2f5dc2e <<standard::voice::Voice>::generate_samples+0x15fe>
 2f5d89a:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d89e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5d8a2:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5d8a6:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5d8aa:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f5d8b0:	f2 0f 11 4c 24 48    	movsd  %xmm1,0x48(%rsp)
 2f5d8b6:	f2 0f 11 54 24 50    	movsd  %xmm2,0x50(%rsp)
 2f5d8bc:	f2 0f 11 64 24 58    	movsd  %xmm4,0x58(%rsp)
 2f5d8c2:	f2 0f 11 6c 24 60    	movsd  %xmm5,0x60(%rsp)
 2f5d8c8:	f2 0f 11 74 24 68    	movsd  %xmm6,0x68(%rsp)
 2f5d8ce:	f2 0f 11 7c 24 70    	movsd  %xmm7,0x70(%rsp)
 2f5d8d4:	48 89 74 24 78       	mov    %rsi,0x78(%rsp)
 2f5d8d9:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d8e0:	ff 
 2f5d8e1:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d8e5:	0f 83 78 10 00 00    	jae    2f5e963 <<standard::voice::Voice>::generate_samples+0x2333>
 2f5d8eb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f5d8f0:	48 85 f6             	test   %rsi,%rsi
 2f5d8f3:	0f 84 77 01 00 00    	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5d8f9:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d900:	fe ff ff 
 2f5d903:	f2 42 0f 58 44 35 80 	addsd  -0x80(%rbp,%r14,1),%xmm0
 2f5d90a:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d90f:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d914:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d919:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d91d:	f2 42 0f 11 84 35 40 	movsd  %xmm0,-0x1c0(%rbp,%r14,1)
 2f5d924:	fe ff ff 
 2f5d927:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d92b:	0f 84 3f 01 00 00    	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5d931:	f2 42 0f 10 84 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm0
 2f5d938:	fe ff ff 
 2f5d93b:	f2 42 0f 58 44 35 88 	addsd  -0x78(%rbp,%r14,1),%xmm0
 2f5d942:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d947:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d94c:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d951:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d955:	f2 42 0f 11 84 35 48 	movsd  %xmm0,-0x1b8(%rbp,%r14,1)
 2f5d95c:	fe ff ff 
 2f5d95f:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d963:	0f 84 07 01 00 00    	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5d969:	f2 42 0f 10 84 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm0
 2f5d970:	fe ff ff 
 2f5d973:	f2 42 0f 58 44 35 90 	addsd  -0x70(%rbp,%r14,1),%xmm0
 2f5d97a:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d97f:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d984:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d989:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d98d:	f2 42 0f 11 84 35 50 	movsd  %xmm0,-0x1b0(%rbp,%r14,1)
 2f5d994:	fe ff ff 
 2f5d997:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d99b:	0f 84 cf 00 00 00    	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5d9a1:	f2 42 0f 10 84 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm0
 2f5d9a8:	fe ff ff 
 2f5d9ab:	f2 42 0f 58 44 35 98 	addsd  -0x68(%rbp,%r14,1),%xmm0
 2f5d9b2:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d9b7:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d9bc:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d9c1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d9c5:	f2 42 0f 11 84 35 58 	movsd  %xmm0,-0x1a8(%rbp,%r14,1)
 2f5d9cc:	fe ff ff 
 2f5d9cf:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d9d3:	0f 84 97 00 00 00    	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5d9d9:	f2 42 0f 10 84 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm0
 2f5d9e0:	fe ff ff 
 2f5d9e3:	f2 42 0f 58 44 35 a0 	addsd  -0x60(%rbp,%r14,1),%xmm0
 2f5d9ea:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d9ef:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d9f4:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d9f9:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d9fd:	f2 42 0f 11 84 35 60 	movsd  %xmm0,-0x1a0(%rbp,%r14,1)
 2f5da04:	fe ff ff 
 2f5da07:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5da0b:	74 63                	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5da0d:	f2 42 0f 10 84 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm0
 2f5da14:	fe ff ff 
 2f5da17:	f2 42 0f 58 44 35 a8 	addsd  -0x58(%rbp,%r14,1),%xmm0
 2f5da1e:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5da23:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5da28:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5da2d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5da31:	f2 42 0f 11 84 35 68 	movsd  %xmm0,-0x198(%rbp,%r14,1)
 2f5da38:	fe ff ff 
 2f5da3b:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5da3f:	74 2f                	je     2f5da70 <<standard::voice::Voice>::generate_samples+0x1440>
 2f5da41:	f2 42 0f 10 84 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm0
 2f5da48:	fe ff ff 
 2f5da4b:	f2 42 0f 58 44 35 b0 	addsd  -0x50(%rbp,%r14,1),%xmm0
 2f5da52:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5da57:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5da5c:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5da61:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5da65:	f2 42 0f 11 84 35 70 	movsd  %xmm0,-0x190(%rbp,%r14,1)
 2f5da6c:	fe ff ff 
 2f5da6f:	90                   	nop
 2f5da70:	f2 0f 10 5c 24 40    	movsd  0x40(%rsp),%xmm3
 2f5da76:	f2 42 0f 59 9c fc 00 	mulsd  -0xc00(%rsp,%r15,8),%xmm3
 2f5da7d:	f4 ff ff 
 2f5da80:	f2 43 0f 10 04 fc    	movsd  (%r12,%r15,8),%xmm0
 2f5da86:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5da8b:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5da90:	75 06                	jne    2f5da98 <<standard::voice::Voice>::generate_samples+0x1468>
 2f5da92:	0f 8b 7c f0 ff ff    	jnp    2f5cb14 <<standard::voice::Voice>::generate_samples+0x4e4>
 2f5da98:	48 8b 74 24 78       	mov    0x78(%rsp),%rsi
 2f5da9d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5daa1:	0f 83 d0 0e 00 00    	jae    2f5e977 <<standard::voice::Voice>::generate_samples+0x2347>
 2f5daa7:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5daae:	48 8d 84 24 f0 00 00 	lea    0xf0(%rsp),%rax
 2f5dab5:	00 
 2f5dab6:	48 0f 44 44 24 38    	cmove  0x38(%rsp),%rax
 2f5dabc:	48 83 fe 07          	cmp    $0x7,%rsi
 2f5dac0:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f5dac5:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f5dac9:	48 85 f6             	test   %rsi,%rsi
 2f5dacc:	0f 84 3b 01 00 00    	je     2f5dc0d <<standard::voice::Voice>::generate_samples+0x15dd>
 2f5dad2:	66 0f 10 10          	movupd (%rax),%xmm2
 2f5dad6:	f2 0f 10 4c 24 40    	movsd  0x40(%rsp),%xmm1
 2f5dadc:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f5dae0:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5dae4:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5dae8:	66 0f 58 ca          	addpd  %xmm2,%xmm1
 2f5daec:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5daf0:	0f 84 1b 01 00 00    	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5daf6:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5dafd:	48 8d 94 24 f0 00 00 	lea    0xf0(%rsp),%rdx
 2f5db04:	00 
 2f5db05:	48 89 d0             	mov    %rdx,%rax
 2f5db08:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
 2f5db0d:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db11:	66 0f 10 50 10       	movupd 0x10(%rax),%xmm2
 2f5db16:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f5db1c:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db20:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db24:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db28:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5db2c:	0f 84 df 00 00 00    	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5db32:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db39:	48 89 d0             	mov    %rdx,%rax
 2f5db3c:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db40:	66 0f 10 50 20       	movupd 0x20(%rax),%xmm2
 2f5db45:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f5db4b:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db4f:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db53:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db57:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5db5b:	0f 84 b0 00 00 00    	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5db61:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db68:	48 89 d0             	mov    %rdx,%rax
 2f5db6b:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db6f:	66 0f 10 50 30       	movupd 0x30(%rax),%xmm2
 2f5db74:	f2 0f 10 64 24 58    	movsd  0x58(%rsp),%xmm4
 2f5db7a:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db7e:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db82:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db86:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5db8a:	0f 84 81 00 00 00    	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5db90:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db97:	48 89 d0             	mov    %rdx,%rax
 2f5db9a:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db9e:	66 0f 10 50 40       	movupd 0x40(%rax),%xmm2
 2f5dba3:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f5dba9:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5dbad:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5dbb1:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5dbb5:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5dbb9:	74 56                	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5dbbb:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5dbc2:	48 89 d0             	mov    %rdx,%rax
 2f5dbc5:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5dbc9:	66 0f 10 50 50       	movupd 0x50(%rax),%xmm2
 2f5dbce:	f2 0f 10 64 24 68    	movsd  0x68(%rsp),%xmm4
 2f5dbd4:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5dbd8:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5dbdc:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5dbe0:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5dbe4:	74 2b                	je     2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5dbe6:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5dbed:	48 89 d0             	mov    %rdx,%rax
 2f5dbf0:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5dbf4:	66 0f 10 50 60       	movupd 0x60(%rax),%xmm2
 2f5dbf9:	f2 0f 10 64 24 70    	movsd  0x70(%rsp),%xmm4
 2f5dbff:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5dc03:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5dc07:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5dc0b:	eb 04                	jmp    2f5dc11 <<standard::voice::Voice>::generate_samples+0x15e1>
 2f5dc0d:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5dc11:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5dc15:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5dc19:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5dc1f:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5dc23:	66 0f 29 4c 24 10    	movapd %xmm1,0x10(%rsp)
 2f5dc29:	e9 e6 ee ff ff       	jmp    2f5cb14 <<standard::voice::Voice>::generate_samples+0x4e4>
 2f5dc2e:	f2 42 0f 10 94 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm2
 2f5dc35:	fe ff ff 
 2f5dc38:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f5dc3c:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5dc40:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5dc44:	f2 0f c2 f4 01       	cmpltsd %xmm4,%xmm6
 2f5dc49:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5dc4e:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5dc52:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5dc57:	f2 0f c2 ea 02       	cmplesd %xmm2,%xmm5
 2f5dc5c:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
 2f5dc61:	f2 0f 5c f5          	subsd  %xmm5,%xmm6
 2f5dc65:	f2 41 0f 59 f7       	mulsd  %xmm15,%xmm6
 2f5dc6a:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5dc6e:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5dc72:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5dc77:	f2 0f 5d ea          	minsd  %xmm2,%xmm5
 2f5dc7b:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5dc80:	89 c1                	mov    %eax,%ecx
 2f5dc82:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5dc85:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5dc8a:	89 c1                	mov    %eax,%ecx
 2f5dc8c:	83 e1 01             	and    $0x1,%ecx
 2f5dc8f:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5dc92:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5dc96:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f5dc9a:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5dc9e:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5dca3:	f2 41 0f 59 e9       	mulsd  %xmm9,%xmm5
 2f5dca8:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5dcac:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5dcb2:	0f 43 ca             	cmovae %edx,%ecx
 2f5dcb5:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5dcba:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5dcc0:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5dcc4:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5dcc8:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5dccc:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f5dcd0:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5dcd4:	83 e0 02             	and    $0x2,%eax
 2f5dcd7:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5dcda:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5dcde:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5dce3:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5dce7:	f2 0f 59 d5          	mulsd  %xmm5,%xmm2
 2f5dceb:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5dcef:	0f 84 a9 fb ff ff    	je     2f5d89e <<standard::voice::Voice>::generate_samples+0x126e>
 2f5dcf5:	f2 42 0f 10 a4 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm4
 2f5dcfc:	fe ff ff 
 2f5dcff:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5dd03:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5dd07:	66 0f 28 fc          	movapd %xmm4,%xmm7
 2f5dd0b:	f2 0f c2 fd 01       	cmpltsd %xmm5,%xmm7
 2f5dd10:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5dd15:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5dd19:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5dd1e:	f2 0f c2 f4 02       	cmplesd %xmm4,%xmm6
 2f5dd23:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5dd28:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f5dd2c:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f5dd31:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5dd35:	f2 0f 5f e7          	maxsd  %xmm7,%xmm4
 2f5dd39:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f5dd3e:	f2 0f 5d f4          	minsd  %xmm4,%xmm6
 2f5dd42:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5dd47:	89 c1                	mov    %eax,%ecx
 2f5dd49:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5dd4c:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f5dd51:	89 c1                	mov    %eax,%ecx
 2f5dd53:	83 e1 01             	and    $0x1,%ecx
 2f5dd56:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5dd59:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5dd5d:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f5dd61:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f5dd65:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f5dd6a:	f2 41 0f 59 f1       	mulsd  %xmm9,%xmm6
 2f5dd6f:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f5dd73:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5dd79:	0f 43 ca             	cmovae %edx,%ecx
 2f5dd7c:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f5dd81:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f5dd87:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f5dd8b:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5dd90:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5dd95:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5dd99:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f5dd9d:	83 e0 02             	and    $0x2,%eax
 2f5dda0:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5dda3:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5dda7:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5ddac:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5ddb0:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5ddb4:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ddb8:	0f 84 e4 fa ff ff    	je     2f5d8a2 <<standard::voice::Voice>::generate_samples+0x1272>
 2f5ddbe:	f2 42 0f 10 ac 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm5
 2f5ddc5:	fe ff ff 
 2f5ddc8:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f5ddcc:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5ddd0:	66 44 0f 28 c5       	movapd %xmm5,%xmm8
 2f5ddd5:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f5dddb:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5dde0:	f2 44 0f 58 c5       	addsd  %xmm5,%xmm8
 2f5dde5:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5ddea:	f2 0f c2 fd 02       	cmplesd %xmm5,%xmm7
 2f5ddef:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5ddf4:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5ddf9:	f2 45 0f 59 c7       	mulsd  %xmm15,%xmm8
 2f5ddfe:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5de02:	f2 41 0f 5f e8       	maxsd  %xmm8,%xmm5
 2f5de07:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
 2f5de0c:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f5de10:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5de15:	89 c1                	mov    %eax,%ecx
 2f5de17:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5de1a:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f5de1f:	89 c1                	mov    %eax,%ecx
 2f5de21:	83 e1 01             	and    $0x1,%ecx
 2f5de24:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5de27:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5de2b:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5de30:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5de34:	66 0f 54 3d b4 88 0a 	andpd  -0x2f5774c(%rip),%xmm7        # 66f0 <__abi_tag+0x63f4>
 2f5de3b:	fd 
 2f5de3c:	f2 41 0f 59 f9       	mulsd  %xmm9,%xmm7
 2f5de41:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f5de45:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5de4b:	0f 43 ca             	cmovae %edx,%ecx
 2f5de4e:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f5de53:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5de5a:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
 2f5de5f:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5de64:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f5de69:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f5de6e:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5de72:	83 e0 02             	and    $0x2,%eax
 2f5de75:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5de79:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5de7e:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5de83:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f5de88:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f5de8c:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5de90:	75 12                	jne    2f5dea4 <<standard::voice::Voice>::generate_samples+0x1874>
 2f5de92:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5de96:	f2 44 0f 10 0d c1 87 	movsd  -0x2f5783f(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5de9d:	0a fd 
 2f5de9f:	e9 06 fa ff ff       	jmp    2f5d8aa <<standard::voice::Voice>::generate_samples+0x127a>
 2f5dea4:	f2 42 0f 10 b4 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm6
 2f5deab:	fe ff ff 
 2f5deae:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5deb2:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5deb6:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f5debb:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f5dec1:	66 45 0f 54 cb       	andpd  %xmm11,%xmm9
 2f5dec6:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f5decb:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5ded0:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f5ded6:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5dedb:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f5dee0:	f2 45 0f 59 cf       	mulsd  %xmm15,%xmm9
 2f5dee5:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5dee9:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f5deee:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f5def3:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f5def8:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5defd:	89 c1                	mov    %eax,%ecx
 2f5deff:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5df03:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f5df08:	89 c1                	mov    %eax,%ecx
 2f5df0a:	83 e1 01             	and    $0x1,%ecx
 2f5df0d:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5df10:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5df14:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f5df19:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5df1e:	66 44 0f 54 05 c9 87 	andpd  -0x2f57837(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f5df25:	0a fd 
 2f5df27:	f2 44 0f 59 05 30 87 	mulsd  -0x2f578d0(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5df2e:	0a fd 
 2f5df30:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f5df35:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5df3b:	0f 43 ca             	cmovae %edx,%ecx
 2f5df3e:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f5df43:	f2 44 0f 10 4c cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm9
 2f5df4a:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f5df4f:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f5df54:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f5df59:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f5df5e:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5df63:	83 e0 02             	and    $0x2,%eax
 2f5df66:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5df6a:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f5df6f:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5df74:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f5df79:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5df7e:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5df82:	75 68                	jne    2f5dfec <<standard::voice::Voice>::generate_samples+0x19bc>
 2f5df84:	f2 44 0f 10 15 db 84 	movsd  -0x2f57b25(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5df8b:	0a fd 
 2f5df8d:	f2 44 0f 10 0d ca 86 	movsd  -0x2f57936(%rip),%xmm9        # 6660 <__abi_tag+0x6364>
 2f5df94:	0a fd 
 2f5df96:	e9 0f f9 ff ff       	jmp    2f5d8aa <<standard::voice::Voice>::generate_samples+0x127a>
 2f5df9b:	f2 42 0f 10 bc 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm7
 2f5dfa2:	fe ff ff 
 2f5dfa5:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f5dfaa:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5dfae:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5dfb2:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f5dfb7:	f2 44 0f 5d c3       	minsd  %xmm3,%xmm8
 2f5dfbc:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5dfc1:	89 c1                	mov    %eax,%ecx
 2f5dfc3:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5dfc6:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5dfcb:	89 c1                	mov    %eax,%ecx
 2f5dfcd:	83 e1 01             	and    $0x1,%ecx
 2f5dfd0:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5dfd4:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5dfd9:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5dfdd:	f2 41 0f 58 d8       	addsd  %xmm8,%xmm3
 2f5dfe2:	66 41 0f 54 dc       	andpd  %xmm12,%xmm3
 2f5dfe7:	e9 80 00 00 00       	jmp    2f5e06c <<standard::voice::Voice>::generate_samples+0x1a3c>
 2f5dfec:	f2 42 0f 58 9c 35 70 	addsd  -0x190(%rbp,%r14,1),%xmm3
 2f5dff3:	fe ff ff 
 2f5dff6:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f5dffa:	f2 41 0f c2 fc 01    	cmpltsd %xmm12,%xmm7
 2f5e000:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5e005:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f5e009:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5e00e:	f2 44 0f c2 c3 02    	cmplesd %xmm3,%xmm8
 2f5e014:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5e019:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5e01e:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f5e023:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5e027:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5e02b:	f2 44 0f 10 15 34 84 	movsd  -0x2f57bcc(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5e032:	0a fd 
 2f5e034:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f5e039:	f2 44 0f 5d c3       	minsd  %xmm3,%xmm8
 2f5e03e:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5e043:	89 c1                	mov    %eax,%ecx
 2f5e045:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5e048:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5e04d:	89 c1                	mov    %eax,%ecx
 2f5e04f:	83 e1 01             	and    $0x1,%ecx
 2f5e052:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5e056:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5e05b:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5e05f:	f2 41 0f 58 d8       	addsd  %xmm8,%xmm3
 2f5e064:	66 0f 54 1d 84 86 0a 	andpd  -0x2f5797c(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5e06b:	fd 
 2f5e06c:	f2 44 0f 10 25 eb 85 	movsd  -0x2f57a15(%rip),%xmm12        # 6660 <__abi_tag+0x6364>
 2f5e073:	0a fd 
 2f5e075:	f2 41 0f 59 dc       	mulsd  %xmm12,%xmm3
 2f5e07a:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5e07e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5e084:	0f 43 ca             	cmovae %edx,%ecx
 2f5e087:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f5e08c:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5e093:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5e098:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5e09c:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5e0a1:	f2 41 0f 5c d9       	subsd  %xmm9,%xmm3
 2f5e0a6:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5e0ab:	83 e0 02             	and    $0x2,%eax
 2f5e0ae:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5e0b2:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5e0b7:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f5e0bb:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5e0c0:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5e0c5:	f2 0f 59 fb          	mulsd  %xmm3,%xmm7
 2f5e0c9:	66 45 0f 28 cc       	movapd %xmm12,%xmm9
 2f5e0ce:	e9 d7 f7 ff ff       	jmp    2f5d8aa <<standard::voice::Voice>::generate_samples+0x127a>
 2f5e0d3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5e0da:	84 00 00 00 00 00 
 2f5e0e0:	41 c6 84 24 57 02 00 	movb   $0x0,0x257(%r12)
 2f5e0e7:	00 00 
 2f5e0e9:	41 c6 84 24 7f 02 00 	movb   $0x0,0x27f(%r12)
 2f5e0f0:	00 00 
 2f5e0f2:	41 c6 84 24 a7 02 00 	movb   $0x0,0x2a7(%r12)
 2f5e0f9:	00 00 
 2f5e0fb:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5e0ff:	eb 24                	jmp    2f5e125 <<standard::voice::Voice>::generate_samples+0x1af5>
 2f5e101:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5e108:	0f 1f 84 00 00 00 00 
 2f5e10f:	00 
 2f5e110:	41 0f b6 9c 24 e5 0d 	movzbl 0xde5(%r12),%ebx
 2f5e117:	00 00 
 2f5e119:	44 0f b6 7c 24 06    	movzbl 0x6(%rsp),%r15d
 2f5e11f:	66 0f 28 44 24 10    	movapd 0x10(%rsp),%xmm0
 2f5e125:	66 44 0f 28 94 24 80 	movapd 0x80(%rsp),%xmm10
 2f5e12c:	00 00 00 
 2f5e12f:	66 45 0f 14 d2       	unpcklpd %xmm10,%xmm10
 2f5e134:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e139:	f2 45 0f 10 9c 24 38 	movsd  0x238(%r12),%xmm11
 2f5e140:	02 00 00 
 2f5e143:	f2 45 0f 59 9c 24 88 	mulsd  0xd88(%r12),%xmm11
 2f5e14a:	0d 00 00 
 2f5e14d:	f2 45 0f 59 9c 24 d0 	mulsd  0xdd0(%r12),%xmm11
 2f5e154:	0d 00 00 
 2f5e157:	f2 44 0f 5d 1d 28 83 	minsd  -0x2f57cd8(%rip),%xmm11        # 6488 <__abi_tag+0x618c>
 2f5e15e:	0a fd 
 2f5e160:	84 db                	test   %bl,%bl
 2f5e162:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5e166:	66 0f 28 3d 82 85 0a 	movapd -0x2f57a7e(%rip),%xmm7        # 66f0 <__abi_tag+0x63f4>
 2f5e16d:	fd 
 2f5e16e:	0f 84 1c 02 00 00    	je     2f5e390 <<standard::voice::Voice>::generate_samples+0x1d60>
 2f5e174:	f2 45 0f 10 ac 24 90 	movsd  0xd90(%r12),%xmm13
 2f5e17b:	0d 00 00 
 2f5e17e:	66 4c 0f 7e d8       	movq   %xmm11,%rax
 2f5e183:	48 c1 e8 34          	shr    $0x34,%rax
 2f5e187:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f5e18c:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f5e191:	0f 92 c0             	setb   %al
 2f5e194:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f5e199:	66 0f 54 c7          	andpd  %xmm7,%xmm0
 2f5e19d:	66 0f 28 0d fb 87 0a 	movapd -0x2f57805(%rip),%xmm1        # 69a0 <__abi_tag+0x66a4>
 2f5e1a4:	fd 
 2f5e1a5:	f2 41 0f 10 cd       	movsd  %xmm13,%xmm1
 2f5e1aa:	66 0f 28 15 8e 89 0a 	movapd -0x2f57672(%rip),%xmm2        # 6b40 <__abi_tag+0x6844>
 2f5e1b1:	fd 
 2f5e1b2:	66 41 0f 14 d5       	unpcklpd %xmm13,%xmm2
 2f5e1b7:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f5e1bc:	66 0f 28 25 4c 8a 0a 	movapd -0x2f575b4(%rip),%xmm4        # 6c10 <__abi_tag+0x6914>
 2f5e1c3:	fd 
 2f5e1c4:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f5e1c8:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f5e1cd:	66 0f c2 c4 07       	cmpordpd %xmm4,%xmm0
 2f5e1d2:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f5e1d6:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f5e1da:	0f 50 c8             	movmskps %xmm0,%ecx
 2f5e1dd:	83 f9 0f             	cmp    $0xf,%ecx
 2f5e1e0:	0f 94 c1             	sete   %cl
 2f5e1e3:	20 c1                	and    %al,%cl
 2f5e1e5:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5e1e9:	84 4c 24 07          	test   %cl,0x7(%rsp)
 2f5e1ed:	0f 84 dc e5 ff ff    	je     2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e1f3:	44 0f b6 f3          	movzbl %bl,%r14d
 2f5e1f7:	49 ff ce             	dec    %r14
 2f5e1fa:	41 f6 c6 01          	test   $0x1,%r14b
 2f5e1fe:	75 18                	jne    2f5e218 <<standard::voice::Voice>::generate_samples+0x1be8>
 2f5e200:	49 8d 84 24 08 01 00 	lea    0x108(%r12),%rax
 2f5e207:	00 
 2f5e208:	66 0f 11 18          	movupd %xmm3,(%rax)
 2f5e20c:	49 8d 84 24 98 01 00 	lea    0x198(%r12),%rax
 2f5e213:	00 
 2f5e214:	66 0f 11 18          	movupd %xmm3,(%rax)
 2f5e218:	44 89 f3             	mov    %r14d,%ebx
 2f5e21b:	83 e3 01             	and    $0x1,%ebx
 2f5e21e:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f5e223:	66 0f c2 c3 00       	cmpeqpd %xmm3,%xmm0
 2f5e228:	66 0f 50 c0          	movmskpd %xmm0,%eax
 2f5e22c:	83 f8 03             	cmp    $0x3,%eax
 2f5e22f:	0f 85 ba 00 00 00    	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e235:	f2 41 0f 10 84 24 c0 	movsd  0xc0(%r12),%xmm0
 2f5e23c:	00 00 00 
 2f5e23f:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e244:	0f 85 a5 00 00 00    	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e24a:	0f 8a 9f 00 00 00    	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e250:	f2 41 0f 10 84 24 c8 	movsd  0xc8(%r12),%xmm0
 2f5e257:	00 00 00 
 2f5e25a:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e25f:	0f 85 8a 00 00 00    	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e265:	0f 8a 84 00 00 00    	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e26b:	48 85 db             	test   %rbx,%rbx
 2f5e26e:	74 26                	je     2f5e296 <<standard::voice::Voice>::generate_samples+0x1c66>
 2f5e270:	f2 41 0f 10 84 24 08 	movsd  0x108(%r12),%xmm0
 2f5e277:	01 00 00 
 2f5e27a:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e27f:	75 6e                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e281:	7a 6c                	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e283:	f2 41 0f 10 84 24 10 	movsd  0x110(%r12),%xmm0
 2f5e28a:	01 00 00 
 2f5e28d:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e292:	75 5b                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e294:	7a 59                	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e296:	f2 41 0f 10 84 24 50 	movsd  0x150(%r12),%xmm0
 2f5e29d:	01 00 00 
 2f5e2a0:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e2a5:	75 48                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2a7:	7a 46                	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2a9:	f2 41 0f 10 84 24 58 	movsd  0x158(%r12),%xmm0
 2f5e2b0:	01 00 00 
 2f5e2b3:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e2b8:	75 35                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2ba:	7a 33                	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2bc:	48 85 db             	test   %rbx,%rbx
 2f5e2bf:	0f 84 0a e5 ff ff    	je     2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e2c5:	f2 41 0f 10 84 24 98 	movsd  0x198(%r12),%xmm0
 2f5e2cc:	01 00 00 
 2f5e2cf:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e2d4:	75 19                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2d6:	7a 17                	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2d8:	f2 41 0f 10 84 24 a0 	movsd  0x1a0(%r12),%xmm0
 2f5e2df:	01 00 00 
 2f5e2e2:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e2e7:	75 06                	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f5e2e9:	0f 8b e0 e4 ff ff    	jnp    2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e2ef:	49 8d 84 24 88 00 00 	lea    0x88(%r12),%rax
 2f5e2f6:	00 
 2f5e2f7:	83 38 01             	cmpl   $0x1,(%rax)
 2f5e2fa:	0f 85 e6 00 00 00    	jne    2f5e3e6 <<standard::voice::Voice>::generate_samples+0x1db6>
 2f5e300:	f2 41 0f 10 ac 24 90 	movsd  0x90(%r12),%xmm5
 2f5e307:	00 00 00 
 2f5e30a:	f2 41 0f 10 a4 24 98 	movsd  0x98(%r12),%xmm4
 2f5e311:	00 00 00 
 2f5e314:	f2 41 0f 10 8c 24 a0 	movsd  0xa0(%r12),%xmm1
 2f5e31b:	00 00 00 
 2f5e31e:	f2 41 0f 10 84 24 a8 	movsd  0xa8(%r12),%xmm0
 2f5e325:	00 00 00 
 2f5e328:	f2 41 0f 10 9c 24 b0 	movsd  0xb0(%r12),%xmm3
 2f5e32f:	00 00 00 
 2f5e332:	f2 41 0f 10 94 24 b8 	movsd  0xb8(%r12),%xmm2
 2f5e339:	00 00 00 
 2f5e33c:	66 41 0f 2e eb       	ucomisd %xmm11,%xmm5
 2f5e341:	f2 44 0f 10 05 5e 83 	movsd  -0x2f57ca2(%rip),%xmm8        # 66a8 <__abi_tag+0x63ac>
 2f5e348:	0a fd 
 2f5e34a:	f2 44 0f 10 0d 9d 81 	movsd  -0x2f57e63(%rip),%xmm9        # 64f0 <__abi_tag+0x61f4>
 2f5e351:	0a fd 
 2f5e353:	0f 85 57 05 00 00    	jne    2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e359:	0f 8a 51 05 00 00    	jp     2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e35f:	66 41 0f 2e e5       	ucomisd %xmm13,%xmm4
 2f5e364:	0f 85 46 05 00 00    	jne    2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e36a:	0f 8a 40 05 00 00    	jp     2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e370:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f5e376:	0f 85 34 05 00 00    	jne    2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e37c:	0f 8a 2e 05 00 00    	jp     2f5e8b0 <<standard::voice::Voice>::generate_samples+0x2280>
 2f5e382:	66 44 0f 28 05 b5 83 	movapd -0x2f57c4b(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e389:	0a fd 
 2f5e38b:	e9 41 01 00 00       	jmp    2f5e4d1 <<standard::voice::Voice>::generate_samples+0x1ea1>
 2f5e390:	49 8d b4 24 88 00 00 	lea    0x88(%r12),%rsi
 2f5e397:	00 
 2f5e398:	48 83 3e 00          	cmpq   $0x0,(%rsi)
 2f5e39c:	0f 84 28 e4 ff ff    	je     2f5c7ca <<standard::voice::Voice>::generate_samples+0x19a>
 2f5e3a2:	31 d2                	xor    %edx,%edx
 2f5e3a4:	31 c0                	xor    %eax,%eax
 2f5e3a6:	eb 32                	jmp    2f5e3da <<standard::voice::Voice>::generate_samples+0x1daa>
 2f5e3a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f5e3af:	00 
 2f5e3b0:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f5e3b6:	0f 84 07 e4 ff ff    	je     2f5c7c3 <<standard::voice::Voice>::generate_samples+0x193>
 2f5e3bc:	48 8d 14 06          	lea    (%rsi,%rax,1),%rdx
 2f5e3c0:	48 8d 0c 06          	lea    (%rsi,%rax,1),%rcx
 2f5e3c4:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f5e3cb:	48 05 90 00 00 00    	add    $0x90,%rax
 2f5e3d1:	66 0f 11 5a 38       	movupd %xmm3,0x38(%rdx)
 2f5e3d6:	48 83 c2 48          	add    $0x48,%rdx
 2f5e3da:	48 85 d2             	test   %rdx,%rdx
 2f5e3dd:	74 d1                	je     2f5e3b0 <<standard::voice::Voice>::generate_samples+0x1d80>
 2f5e3df:	48 39 ca             	cmp    %rcx,%rdx
 2f5e3e2:	75 ed                	jne    2f5e3d1 <<standard::voice::Voice>::generate_samples+0x1da1>
 2f5e3e4:	eb ca                	jmp    2f5e3b0 <<standard::voice::Voice>::generate_samples+0x1d80>
 2f5e3e6:	f2 0f 10 05 ba 82 0a 	movsd  -0x2f57d46(%rip),%xmm0        # 66a8 <__abi_tag+0x63ac>
 2f5e3ed:	fd 
 2f5e3ee:	f2 41 0f 5f c3       	maxsd  %xmm11,%xmm0
 2f5e3f3:	f2 0f 10 0d f5 80 0a 	movsd  -0x2f57f0b(%rip),%xmm1        # 64f0 <__abi_tag+0x61f4>
 2f5e3fa:	fd 
 2f5e3fb:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f5e3ff:	f2 0f 5e 4c 24 08    	divsd  0x8(%rsp),%xmm1
 2f5e405:	f2 0f 59 0d d3 82 0a 	mulsd  -0x2f57d2d(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f5e40c:	fd 
 2f5e40d:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5e411:	66 44 0f 29 94 24 80 	movapd %xmm10,0x80(%rsp)
 2f5e418:	00 00 00 
 2f5e41b:	f2 44 0f 11 5c 24 10 	movsd  %xmm11,0x10(%rsp)
 2f5e422:	66 44 0f 29 ac 24 e0 	movapd %xmm13,0xe0(%rsp)
 2f5e429:	00 00 00 
 2f5e42c:	ff 15 c6 ad 05 00    	call   *0x5adc6(%rip)        # 2fb91f8 <tan@GLIBC_2.2.5>
 2f5e432:	f2 0f 10 64 24 08    	movsd  0x8(%rsp),%xmm4
 2f5e438:	66 44 0f 28 ac 24 e0 	movapd 0xe0(%rsp),%xmm13
 2f5e43f:	00 00 00 
 2f5e442:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f5e449:	66 44 0f 28 94 24 80 	movapd 0x80(%rsp),%xmm10
 2f5e450:	00 00 00 
 2f5e453:	66 0f 28 3d 95 82 0a 	movapd -0x2f57d6b(%rip),%xmm7        # 66f0 <__abi_tag+0x63f4>
 2f5e45a:	fd 
 2f5e45b:	f2 0f 10 15 a5 80 0a 	movsd  -0x2f57f5b(%rip),%xmm2        # 6508 <__abi_tag+0x620c>
 2f5e462:	fd 
 2f5e463:	66 44 0f 28 05 d4 82 	movapd -0x2f57d2c(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e46a:	0a fd 
 2f5e46c:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f5e470:	f2 41 0f 5e dd       	divsd  %xmm13,%xmm3
 2f5e475:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5e479:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e47d:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5e481:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f5e485:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f5e489:	49 c7 84 24 88 00 00 	movq   $0x1,0x88(%r12)
 2f5e490:	00 01 00 00 00 
 2f5e495:	f2 45 0f 11 9c 24 90 	movsd  %xmm11,0x90(%r12)
 2f5e49c:	00 00 00 
 2f5e49f:	f2 45 0f 11 ac 24 98 	movsd  %xmm13,0x98(%r12)
 2f5e4a6:	00 00 00 
 2f5e4a9:	f2 41 0f 11 a4 24 a0 	movsd  %xmm4,0xa0(%r12)
 2f5e4b0:	00 00 00 
 2f5e4b3:	f2 41 0f 11 84 24 a8 	movsd  %xmm0,0xa8(%r12)
 2f5e4ba:	00 00 00 
 2f5e4bd:	f2 41 0f 11 9c 24 b0 	movsd  %xmm3,0xb0(%r12)
 2f5e4c4:	00 00 00 
 2f5e4c7:	f2 41 0f 11 94 24 b8 	movsd  %xmm2,0xb8(%r12)
 2f5e4ce:	00 00 00 
 2f5e4d1:	49 d1 ee             	shr    %r14
 2f5e4d4:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5e4d8:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f5e4dc:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f5e4e0:	49 83 fe 01          	cmp    $0x1,%r14
 2f5e4e4:	0f 84 e4 00 00 00    	je     2f5e5ce <<standard::voice::Voice>::generate_samples+0x1f9e>
 2f5e4ea:	4d 85 f6             	test   %r14,%r14
 2f5e4ed:	0f 85 4a 02 00 00    	jne    2f5e73d <<standard::voice::Voice>::generate_samples+0x210d>
 2f5e4f3:	4c 29 f3             	sub    %r14,%rbx
 2f5e4f6:	48 ff c3             	inc    %rbx
 2f5e4f9:	4b 8d 04 f6          	lea    (%r14,%r14,8),%rax
 2f5e4fd:	49 8d 8c 24 c0 00 00 	lea    0xc0(%r12),%rcx
 2f5e504:	00 
 2f5e505:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f5e509:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f5e510:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f5e514:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f5e51b:	00 
 2f5e51c:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f5e521:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f5e528:	00 
 2f5e529:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e52d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f5e531:	66 44 0f 5c d1       	subpd  %xmm1,%xmm10
 2f5e536:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e53b:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e540:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e545:	66 44 0f 58 d4       	addpd  %xmm4,%xmm10
 2f5e54a:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e54e:	66 41 0f 59 ca       	mulpd  %xmm10,%xmm1
 2f5e553:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f5e557:	66 45 0f 58 d2       	addpd  %xmm10,%xmm10
 2f5e55c:	66 44 0f 5c d4       	subpd  %xmm4,%xmm10
 2f5e561:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e565:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f5e569:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f5e56d:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5e572:	66 0f 54 ef          	andpd  %xmm7,%xmm5
 2f5e576:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f5e57c:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f5e580:	66 0f 54 f7          	andpd  %xmm7,%xmm6
 2f5e584:	66 41 0f c2 f0 02    	cmplepd %xmm8,%xmm6
 2f5e58a:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5e58e:	66 44 0f 54 d6       	andpd  %xmm6,%xmm10
 2f5e593:	66 0f 54 e6          	andpd  %xmm6,%xmm4
 2f5e597:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5e59c:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f5e5a0:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f5e5a4:	66 44 0f 15 d4       	unpckhpd %xmm4,%xmm10
 2f5e5a9:	66 44 0f 11 90 90 00 	movupd %xmm10,0x90(%rax)
 2f5e5b0:	00 00 
 2f5e5b2:	66 44 0f 28 d6       	movapd %xmm6,%xmm10
 2f5e5b7:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f5e5bc:	48 83 c0 48          	add    $0x48,%rax
 2f5e5c0:	48 ff cb             	dec    %rbx
 2f5e5c3:	0f 85 47 ff ff ff    	jne    2f5e510 <<standard::voice::Voice>::generate_samples+0x1ee0>
 2f5e5c9:	e9 fc e1 ff ff       	jmp    2f5c7ca <<standard::voice::Voice>::generate_samples+0x19a>
 2f5e5ce:	f2 41 0f 10 a4 24 c0 	movsd  0xc0(%r12),%xmm4
 2f5e5d5:	00 00 00 
 2f5e5d8:	f2 41 0f 10 ac 24 c8 	movsd  0xc8(%r12),%xmm5
 2f5e5df:	00 00 00 
 2f5e5e2:	66 41 0f 16 a4 24 50 	movhpd 0x150(%r12),%xmm4
 2f5e5e9:	01 00 00 
 2f5e5ec:	66 41 0f 16 ac 24 58 	movhpd 0x158(%r12),%xmm5
 2f5e5f3:	01 00 00 
 2f5e5f6:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e5fa:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f5e5fe:	66 44 0f 5c d1       	subpd  %xmm1,%xmm10
 2f5e603:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e608:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e60d:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e611:	66 41 0f 59 ca       	mulpd  %xmm10,%xmm1
 2f5e616:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5e61a:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5e61e:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
 2f5e622:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f5e626:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5e62a:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f5e62e:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5e632:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f5e636:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e63a:	66 0f 54 e7          	andpd  %xmm7,%xmm4
 2f5e63e:	66 41 0f c2 e0 02    	cmplepd %xmm8,%xmm4
 2f5e644:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f5e648:	66 0f 54 ef          	andpd  %xmm7,%xmm5
 2f5e64c:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f5e652:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f5e656:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f5e65a:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5e65e:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e662:	66 0f 14 e6          	unpcklpd %xmm6,%xmm4
 2f5e666:	66 41 0f 11 a4 24 c0 	movupd %xmm4,0xc0(%r12)
 2f5e66d:	00 00 00 
 2f5e670:	66 0f 15 ce          	unpckhpd %xmm6,%xmm1
 2f5e674:	66 41 0f 11 8c 24 50 	movupd %xmm1,0x150(%r12)
 2f5e67b:	01 00 00 
 2f5e67e:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f5e683:	48 85 db             	test   %rbx,%rbx
 2f5e686:	0f 84 43 e1 ff ff    	je     2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e68c:	f2 41 0f 10 a4 24 08 	movsd  0x108(%r12),%xmm4
 2f5e693:	01 00 00 
 2f5e696:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f5e69a:	f2 41 0f 10 ac 24 10 	movsd  0x110(%r12),%xmm5
 2f5e6a1:	01 00 00 
 2f5e6a4:	66 41 0f 16 a4 24 98 	movhpd 0x198(%r12),%xmm4
 2f5e6ab:	01 00 00 
 2f5e6ae:	66 41 0f 16 ac 24 a0 	movhpd 0x1a0(%r12),%xmm5
 2f5e6b5:	01 00 00 
 2f5e6b8:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f5e6bc:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f5e6c0:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f5e6c4:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f5e6c8:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e6cc:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5e6d0:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5e6d4:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5e6d8:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f5e6dc:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5e6e0:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f5e6e4:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5e6e8:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f5e6ec:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f5e6f0:	66 0f 54 df          	andpd  %xmm7,%xmm3
 2f5e6f4:	66 41 0f c2 d8 02    	cmplepd %xmm8,%xmm3
 2f5e6fa:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f5e6fe:	66 0f 54 ef          	andpd  %xmm7,%xmm5
 2f5e702:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f5e708:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5e70c:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f5e710:	66 0f 54 c5          	andpd  %xmm5,%xmm0
 2f5e714:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f5e718:	66 0f 14 d8          	unpcklpd %xmm0,%xmm3
 2f5e71c:	66 41 0f 11 9c 24 08 	movupd %xmm3,0x108(%r12)
 2f5e723:	01 00 00 
 2f5e726:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f5e72a:	66 41 0f 11 8c 24 98 	movupd %xmm1,0x198(%r12)
 2f5e731:	01 00 00 
 2f5e734:	66 0f 54 ea          	andpd  %xmm2,%xmm5
 2f5e738:	e9 92 e0 ff ff       	jmp    2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e73d:	f2 41 0f 10 8c 24 c0 	movsd  0xc0(%r12),%xmm1
 2f5e744:	00 00 00 
 2f5e747:	f2 41 0f 10 a4 24 c8 	movsd  0xc8(%r12),%xmm4
 2f5e74e:	00 00 00 
 2f5e751:	66 41 0f 16 8c 24 50 	movhpd 0x150(%r12),%xmm1
 2f5e758:	01 00 00 
 2f5e75b:	66 41 0f 16 a4 24 58 	movhpd 0x158(%r12),%xmm4
 2f5e762:	01 00 00 
 2f5e765:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f5e769:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f5e76d:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e772:	66 44 0f 5c d4       	subpd  %xmm4,%xmm10
 2f5e777:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e77c:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e781:	66 44 0f 58 d1       	addpd  %xmm1,%xmm10
 2f5e786:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f5e78a:	66 41 0f 59 ea       	mulpd  %xmm10,%xmm5
 2f5e78f:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f5e793:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f5e798:	66 41 0f 58 f2       	addpd  %xmm10,%xmm6
 2f5e79d:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f5e7a1:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f5e7a5:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f5e7a9:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5e7ad:	66 0f 54 cf          	andpd  %xmm7,%xmm1
 2f5e7b1:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f5e7b7:	66 0f 28 e5          	movapd %xmm5,%xmm4
 2f5e7bb:	66 0f 54 e7          	andpd  %xmm7,%xmm4
 2f5e7bf:	66 41 0f c2 e0 02    	cmplepd %xmm8,%xmm4
 2f5e7c5:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f5e7c9:	66 0f 54 f4          	andpd  %xmm4,%xmm6
 2f5e7cd:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f5e7d1:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5e7d5:	66 0f 14 cd          	unpcklpd %xmm5,%xmm1
 2f5e7d9:	66 41 0f 11 8c 24 c0 	movupd %xmm1,0xc0(%r12)
 2f5e7e0:	00 00 00 
 2f5e7e3:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f5e7e7:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f5e7eb:	66 41 0f 11 b4 24 50 	movupd %xmm6,0x150(%r12)
 2f5e7f2:	01 00 00 
 2f5e7f5:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f5e7fa:	48 85 db             	test   %rbx,%rbx
 2f5e7fd:	0f 84 cc df ff ff    	je     2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e803:	f2 41 0f 10 8c 24 08 	movsd  0x108(%r12),%xmm1
 2f5e80a:	01 00 00 
 2f5e80d:	f2 41 0f 10 a4 24 10 	movsd  0x110(%r12),%xmm4
 2f5e814:	01 00 00 
 2f5e817:	66 41 0f 16 8c 24 98 	movhpd 0x198(%r12),%xmm1
 2f5e81e:	01 00 00 
 2f5e821:	66 41 0f 16 a4 24 a0 	movhpd 0x1a0(%r12),%xmm4
 2f5e828:	01 00 00 
 2f5e82b:	66 0f 59 d9          	mulpd  %xmm1,%xmm3
 2f5e82f:	66 0f 5c eb          	subpd  %xmm3,%xmm5
 2f5e833:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f5e837:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5e83b:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5e83f:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f5e843:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5e847:	66 0f 58 c4          	addpd  %xmm4,%xmm0
 2f5e84b:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f5e84f:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f5e853:	66 0f 5c d9          	subpd  %xmm1,%xmm3
 2f5e857:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5e85b:	66 0f 5c c4          	subpd  %xmm4,%xmm0
 2f5e85f:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e863:	66 0f 54 cf          	andpd  %xmm7,%xmm1
 2f5e867:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f5e86d:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f5e871:	66 0f 54 ef          	andpd  %xmm7,%xmm5
 2f5e875:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f5e87b:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f5e87f:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f5e883:	66 0f 54 c5          	andpd  %xmm5,%xmm0
 2f5e887:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e88b:	66 0f 14 c8          	unpcklpd %xmm0,%xmm1
 2f5e88f:	66 41 0f 11 8c 24 08 	movupd %xmm1,0x108(%r12)
 2f5e896:	01 00 00 
 2f5e899:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f5e89d:	66 41 0f 11 9c 24 98 	movupd %xmm3,0x198(%r12)
 2f5e8a4:	01 00 00 
 2f5e8a7:	66 0f 54 ea          	andpd  %xmm2,%xmm5
 2f5e8ab:	e9 1f df ff ff       	jmp    2f5c7cf <<standard::voice::Voice>::generate_samples+0x19f>
 2f5e8b0:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f5e8b6:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
 2f5e8bb:	f2 41 0f 5f f3       	maxsd  %xmm11,%xmm6
 2f5e8c0:	66 41 0f 28 c9       	movapd %xmm9,%xmm1
 2f5e8c5:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f5e8c9:	0f 85 30 fb ff ff    	jne    2f5e3ff <<standard::voice::Voice>::generate_samples+0x1dcf>
 2f5e8cf:	0f 8a 2a fb ff ff    	jp     2f5e3ff <<standard::voice::Voice>::generate_samples+0x1dcf>
 2f5e8d5:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
 2f5e8da:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f5e8de:	66 41 0f 28 e9       	movapd %xmm9,%xmm5
 2f5e8e3:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f5e8e7:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f5e8eb:	0f 85 0e fb ff ff    	jne    2f5e3ff <<standard::voice::Voice>::generate_samples+0x1dcf>
 2f5e8f1:	0f 8a 08 fb ff ff    	jp     2f5e3ff <<standard::voice::Voice>::generate_samples+0x1dcf>
 2f5e8f7:	66 41 0f 2e e5       	ucomisd %xmm13,%xmm4
 2f5e8fc:	75 40                	jne    2f5e93e <<standard::voice::Voice>::generate_samples+0x230e>
 2f5e8fe:	7a 3e                	jp     2f5e93e <<standard::voice::Voice>::generate_samples+0x230e>
 2f5e900:	49 c7 84 24 88 00 00 	movq   $0x1,0x88(%r12)
 2f5e907:	00 01 00 00 00 
 2f5e90c:	f2 45 0f 11 9c 24 90 	movsd  %xmm11,0x90(%r12)
 2f5e913:	00 00 00 
 2f5e916:	f2 45 0f 11 ac 24 98 	movsd  %xmm13,0x98(%r12)
 2f5e91d:	00 00 00 
 2f5e920:	f2 0f 10 4c 24 08    	movsd  0x8(%rsp),%xmm1
 2f5e926:	f2 41 0f 11 8c 24 a0 	movsd  %xmm1,0xa0(%r12)
 2f5e92d:	00 00 00 
 2f5e930:	66 44 0f 28 05 07 7e 	movapd -0x2f581f9(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e937:	0a fd 
 2f5e939:	e9 93 fb ff ff       	jmp    2f5e4d1 <<standard::voice::Voice>::generate_samples+0x1ea1>
 2f5e93e:	f2 0f 10 64 24 08    	movsd  0x8(%rsp),%xmm4
 2f5e944:	e9 12 fb ff ff       	jmp    2f5e45b <<standard::voice::Voice>::generate_samples+0x1e2b>
 2f5e949:	4c 89 e7             	mov    %r12,%rdi
 2f5e94c:	e8 6f 37 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5e951:	e9 d1 df ff ff       	jmp    2f5c927 <<standard::voice::Voice>::generate_samples+0x2f7>
 2f5e956:	48 89 df             	mov    %rbx,%rdi
 2f5e959:	e8 62 37 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5e95e:	e9 3b e0 ff ff       	jmp    2f5c99e <<standard::voice::Voice>::generate_samples+0x36e>
 2f5e963:	48 8d 0d 96 81 05 00 	lea    0x58196(%rip),%rcx        # 2fb6b00 <anon.ecb06d0353b20c83649525afdc7eeafb.8.llvm.9773328244931006330>
 2f5e96a:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e96f:	31 ff                	xor    %edi,%edi
 2f5e971:	ff 15 89 a8 05 00    	call   *0x5a889(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5e977:	48 8d 0d 7a 7c 05 00 	lea    0x57c7a(%rip),%rcx        # 2fb65f8 <__frame_dummy_init_array_entry+0x8>
 2f5e97e:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e983:	31 ff                	xor    %edi,%edi
 2f5e985:	ff 15 75 a8 05 00    	call   *0x5a875(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5e98b:	48 8d 0d ae 7c 05 00 	lea    0x57cae(%rip),%rcx        # 2fb6640 <__frame_dummy_init_array_entry+0x50>
 2f5e992:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e997:	31 ff                	xor    %edi,%edi
 2f5e999:	ff 15 61 a8 05 00    	call   *0x5a861(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5e99f:	48 8d 0d 82 7c 05 00 	lea    0x57c82(%rip),%rcx        # 2fb6628 <__frame_dummy_init_array_entry+0x38>
 2f5e9a6:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e9ab:	31 ff                	xor    %edi,%edi
 2f5e9ad:	ff 15 4d a8 05 00    	call   *0x5a84d(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5e9b3:	48 8d 0d 56 7c 05 00 	lea    0x57c56(%rip),%rcx        # 2fb6610 <__frame_dummy_init_array_entry+0x20>
 2f5e9ba:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e9bf:	31 ff                	xor    %edi,%edi
 2f5e9c1:	ff 15 39 a8 05 00    	call   *0x5a839(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f5e9c7:	cc                   	int3
 2f5e9c8:	cc                   	int3
 2f5e9c9:	cc                   	int3
 2f5e9ca:	cc                   	int3
 2f5e9cb:	cc                   	int3
 2f5e9cc:	cc                   	int3
 2f5e9cd:	cc                   	int3
 2f5e9ce:	cc                   	int3
 2f5e9cf:	cc                   	int3


0000000002f5e9d0 <<standard::voice::Voice>::generate_distorted_sample>:
 2f5e9d0:	41 57                	push   %r15
 2f5e9d2:	41 56                	push   %r14
 2f5e9d4:	53                   	push   %rbx
 2f5e9d5:	48 83 ec 30          	sub    $0x30,%rsp
 2f5e9d9:	4d 89 c7             	mov    %r8,%r15
 2f5e9dc:	49 89 f6             	mov    %rsi,%r14
 2f5e9df:	48 89 fb             	mov    %rdi,%rbx
 2f5e9e2:	48 89 e7             	mov    %rsp,%rdi
 2f5e9e5:	e8 f6 b8 ff ff       	call   2f5a2e0 <<standard::voice::Voice>::generate_sample>
 2f5e9ea:	41 0f b6 47 10       	movzbl 0x10(%r15),%eax
 2f5e9ef:	85 c0                	test   %eax,%eax
 2f5e9f1:	74 2e                	je     2f5ea21 <<standard::voice::Voice>::generate_distorted_sample+0x51>
 2f5e9f3:	49 81 c6 48 0d 00 00 	add    $0xd48,%r14
 2f5e9fa:	83 f8 01             	cmp    $0x1,%eax
 2f5e9fd:	75 2d                	jne    2f5ea2c <<standard::voice::Voice>::generate_distorted_sample+0x5c>
 2f5e9ff:	f2 41 0f 10 07       	movsd  (%r15),%xmm0
 2f5ea04:	0f 10 0c 24          	movups (%rsp),%xmm1
 2f5ea08:	0f 29 4c 24 20       	movaps %xmm1,0x20(%rsp)
 2f5ea0d:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
 2f5ea12:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
 2f5ea17:	4c 89 f6             	mov    %r14,%rsi
 2f5ea1a:	e8 a1 0e 01 00       	call   2f6f8c0 <<standard::distortion::Distortion>::process_adaa_sample::<true>>
 2f5ea1f:	eb 2b                	jmp    2f5ea4c <<standard::voice::Voice>::generate_distorted_sample+0x7c>
 2f5ea21:	0f 10 04 24          	movups (%rsp),%xmm0
 2f5ea25:	0f 29 44 24 10       	movaps %xmm0,0x10(%rsp)
 2f5ea2a:	eb 20                	jmp    2f5ea4c <<standard::voice::Voice>::generate_distorted_sample+0x7c>
 2f5ea2c:	f2 41 0f 10 07       	movsd  (%r15),%xmm0
 2f5ea31:	0f 10 0c 24          	movups (%rsp),%xmm1
 2f5ea35:	0f 29 4c 24 20       	movaps %xmm1,0x20(%rsp)
 2f5ea3a:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
 2f5ea3f:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
 2f5ea44:	4c 89 f6             	mov    %r14,%rsi
 2f5ea47:	e8 64 0a 01 00       	call   2f6f4b0 <<standard::distortion::Distortion>::process_adaa_sample::<false>>
 2f5ea4c:	0f 10 04 24          	movups (%rsp),%xmm0
 2f5ea50:	0f 11 03             	movups %xmm0,(%rbx)
 2f5ea53:	0f 28 44 24 10       	movaps 0x10(%rsp),%xmm0
 2f5ea58:	0f 11 43 10          	movups %xmm0,0x10(%rbx)
 2f5ea5c:	48 89 d8             	mov    %rbx,%rax
 2f5ea5f:	48 83 c4 30          	add    $0x30,%rsp
 2f5ea63:	5b                   	pop    %rbx
 2f5ea64:	41 5e                	pop    %r14
 2f5ea66:	41 5f                	pop    %r15
 2f5ea68:	c3                   	ret
 2f5ea69:	cc                   	int3
 2f5ea6a:	cc                   	int3
 2f5ea6b:	cc                   	int3
 2f5ea6c:	cc                   	int3
 2f5ea6d:	cc                   	int3
 2f5ea6e:	cc                   	int3
 2f5ea6f:	cc                   	int3


0000000002f5ea70 <<standard::voice::Voice>::generate_pipeline_samples>:
 2f5ea70:	55                   	push   %rbp
 2f5ea71:	41 57                	push   %r15
 2f5ea73:	41 56                	push   %r14
 2f5ea75:	41 55                	push   %r13
 2f5ea77:	41 54                	push   %r12
 2f5ea79:	53                   	push   %rbx
 2f5ea7a:	48 81 ec f8 05 00 00 	sub    $0x5f8,%rsp
 2f5ea81:	48 89 94 24 00 01 00 	mov    %rdx,0x100(%rsp)
 2f5ea88:	00 
 2f5ea89:	48 89 b4 24 80 00 00 	mov    %rsi,0x80(%rsp)
 2f5ea90:	00 
 2f5ea91:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5ea96:	48 be ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rsi
 2f5ea9d:	ff ff 7f 
 2f5eaa0:	48 21 c6             	and    %rax,%rsi
 2f5eaa3:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f5eaaa:	00 f0 ff 
 2f5eaad:	48 01 f2             	add    %rsi,%rdx
 2f5eab0:	48 c1 ea 35          	shr    $0x35,%rdx
 2f5eab4:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f5eaba:	40 0f 93 c6          	setae  %sil
 2f5eabe:	48 85 c0             	test   %rax,%rax
 2f5eac1:	0f 98 c2             	sets   %dl
 2f5eac4:	40 08 f2             	or     %sil,%dl
 2f5eac7:	48 ff c8             	dec    %rax
 2f5eaca:	48 be fe ff ff ff ff 	movabs $0xffffffffffffe,%rsi
 2f5ead1:	ff 0f 00 
 2f5ead4:	48 39 f0             	cmp    %rsi,%rax
 2f5ead7:	0f 97 c0             	seta   %al
 2f5eada:	84 d0                	test   %dl,%al
 2f5eadc:	0f 85 87 00 00 00    	jne    2f5eb69 <<standard::voice::Voice>::generate_pipeline_samples+0xf9>
 2f5eae2:	4d 85 c0             	test   %r8,%r8
 2f5eae5:	0f 84 f5 00 00 00    	je     2f5ebe0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5eaeb:	48 89 fd             	mov    %rdi,%rbp
 2f5eaee:	48 8d 87 a8 01 00 00 	lea    0x1a8(%rdi),%rax
 2f5eaf5:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
 2f5eafa:	48 8d 87 30 02 00 00 	lea    0x230(%rdi),%rax
 2f5eb01:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
 2f5eb08:	00 
 2f5eb09:	48 8d 87 a8 02 00 00 	lea    0x2a8(%rdi),%rax
 2f5eb10:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
 2f5eb15:	4c 8d a7 88 00 00 00 	lea    0x88(%rdi),%r12
 2f5eb1c:	48 8d 87 08 01 00 00 	lea    0x108(%rdi),%rax
 2f5eb23:	48 89 84 24 10 01 00 	mov    %rax,0x110(%rsp)
 2f5eb2a:	00 
 2f5eb2b:	48 8d 87 98 01 00 00 	lea    0x198(%rdi),%rax
 2f5eb32:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
 2f5eb39:	00 
 2f5eb3a:	48 8d 87 c0 00 00 00 	lea    0xc0(%rdi),%rax
 2f5eb41:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
 2f5eb48:	00 
 2f5eb49:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5eb4e:	66 0f d6 44 24 20    	movq   %xmm0,0x20(%rsp)
 2f5eb54:	48 89 bc 24 20 01 00 	mov    %rdi,0x120(%rsp)
 2f5eb5b:	00 
 2f5eb5c:	4c 89 a4 24 18 01 00 	mov    %r12,0x118(%rsp)
 2f5eb63:	00 
 2f5eb64:	e9 a4 00 00 00       	jmp    2f5ec0d <<standard::voice::Voice>::generate_pipeline_samples+0x19d>
 2f5eb69:	4d 85 c0             	test   %r8,%r8
 2f5eb6c:	74 72                	je     2f5ebe0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5eb6e:	48 89 c8             	mov    %rcx,%rax
 2f5eb71:	49 c1 e0 04          	shl    $0x4,%r8
 2f5eb75:	49 8d 70 f0          	lea    -0x10(%r8),%rsi
 2f5eb79:	89 f2                	mov    %esi,%edx
 2f5eb7b:	c1 ea 04             	shr    $0x4,%edx
 2f5eb7e:	ff c2                	inc    %edx
 2f5eb80:	83 e2 07             	and    $0x7,%edx
 2f5eb83:	74 19                	je     2f5eb9e <<standard::voice::Voice>::generate_pipeline_samples+0x12e>
 2f5eb85:	c1 e2 04             	shl    $0x4,%edx
 2f5eb88:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5eb8c:	48 89 c8             	mov    %rcx,%rax
 2f5eb8f:	90                   	nop
 2f5eb90:	f3 0f 7f 00          	movdqu %xmm0,(%rax)
 2f5eb94:	48 83 c0 10          	add    $0x10,%rax
 2f5eb98:	48 83 c2 f0          	add    $0xfffffffffffffff0,%rdx
 2f5eb9c:	75 f2                	jne    2f5eb90 <<standard::voice::Voice>::generate_pipeline_samples+0x120>
 2f5eb9e:	48 83 fe 70          	cmp    $0x70,%rsi
 2f5eba2:	72 3c                	jb     2f5ebe0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5eba4:	4c 01 c1             	add    %r8,%rcx
 2f5eba7:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5ebab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f5ebb0:	f3 0f 7f 00          	movdqu %xmm0,(%rax)
 2f5ebb4:	f3 0f 7f 40 10       	movdqu %xmm0,0x10(%rax)
 2f5ebb9:	f3 0f 7f 40 20       	movdqu %xmm0,0x20(%rax)
 2f5ebbe:	f3 0f 7f 40 30       	movdqu %xmm0,0x30(%rax)
 2f5ebc3:	f3 0f 7f 40 40       	movdqu %xmm0,0x40(%rax)
 2f5ebc8:	f3 0f 7f 40 50       	movdqu %xmm0,0x50(%rax)
 2f5ebcd:	f3 0f 7f 40 60       	movdqu %xmm0,0x60(%rax)
 2f5ebd2:	f3 0f 7f 40 70       	movdqu %xmm0,0x70(%rax)
 2f5ebd7:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
 2f5ebdb:	48 39 c8             	cmp    %rcx,%rax
 2f5ebde:	75 d0                	jne    2f5ebb0 <<standard::voice::Voice>::generate_pipeline_samples+0x140>
 2f5ebe0:	48 81 c4 f8 05 00 00 	add    $0x5f8,%rsp
 2f5ebe7:	5b                   	pop    %rbx
 2f5ebe8:	41 5c                	pop    %r12
 2f5ebea:	41 5d                	pop    %r13
 2f5ebec:	41 5e                	pop    %r14
 2f5ebee:	41 5f                	pop    %r15
 2f5ebf0:	5d                   	pop    %rbp
 2f5ebf1:	c3                   	ret
 2f5ebf2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5ebf9:	1f 84 00 00 00 00 00 
 2f5ec00:	4c 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%r8
 2f5ec07:	00 
 2f5ec08:	4d 85 c0             	test   %r8,%r8
 2f5ec0b:	74 d3                	je     2f5ebe0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5ec0d:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
 2f5ec12:	66 44 0f 29 a4 24 70 	movapd %xmm12,0x470(%rsp)
 2f5ec19:	04 00 00 
 2f5ec1c:	66 44 0f 29 a4 24 60 	movapd %xmm12,0x460(%rsp)
 2f5ec23:	04 00 00 
 2f5ec26:	66 44 0f 29 a4 24 50 	movapd %xmm12,0x450(%rsp)
 2f5ec2d:	04 00 00 
 2f5ec30:	66 44 0f 29 a4 24 40 	movapd %xmm12,0x440(%rsp)
 2f5ec37:	04 00 00 
 2f5ec3a:	66 44 0f 29 a4 24 30 	movapd %xmm12,0x430(%rsp)
 2f5ec41:	04 00 00 
 2f5ec44:	66 44 0f 29 a4 24 20 	movapd %xmm12,0x420(%rsp)
 2f5ec4b:	04 00 00 
 2f5ec4e:	66 44 0f 29 a4 24 10 	movapd %xmm12,0x410(%rsp)
 2f5ec55:	04 00 00 
 2f5ec58:	66 44 0f 29 a4 24 00 	movapd %xmm12,0x400(%rsp)
 2f5ec5f:	04 00 00 
 2f5ec62:	66 44 0f 29 a4 24 f0 	movapd %xmm12,0x3f0(%rsp)
 2f5ec69:	03 00 00 
 2f5ec6c:	66 44 0f 29 a4 24 e0 	movapd %xmm12,0x3e0(%rsp)
 2f5ec73:	03 00 00 
 2f5ec76:	66 44 0f 29 a4 24 d0 	movapd %xmm12,0x3d0(%rsp)
 2f5ec7d:	03 00 00 
 2f5ec80:	66 44 0f 29 a4 24 c0 	movapd %xmm12,0x3c0(%rsp)
 2f5ec87:	03 00 00 
 2f5ec8a:	66 44 0f 29 a4 24 b0 	movapd %xmm12,0x3b0(%rsp)
 2f5ec91:	03 00 00 
 2f5ec94:	66 44 0f 29 a4 24 a0 	movapd %xmm12,0x3a0(%rsp)
 2f5ec9b:	03 00 00 
 2f5ec9e:	66 44 0f 29 a4 24 90 	movapd %xmm12,0x390(%rsp)
 2f5eca5:	03 00 00 
 2f5eca8:	66 44 0f 29 a4 24 80 	movapd %xmm12,0x380(%rsp)
 2f5ecaf:	03 00 00 
 2f5ecb2:	66 44 0f 29 a4 24 70 	movapd %xmm12,0x570(%rsp)
 2f5ecb9:	05 00 00 
 2f5ecbc:	66 44 0f 29 a4 24 60 	movapd %xmm12,0x560(%rsp)
 2f5ecc3:	05 00 00 
 2f5ecc6:	66 44 0f 29 a4 24 50 	movapd %xmm12,0x550(%rsp)
 2f5eccd:	05 00 00 
 2f5ecd0:	66 44 0f 29 a4 24 40 	movapd %xmm12,0x540(%rsp)
 2f5ecd7:	05 00 00 
 2f5ecda:	66 44 0f 29 a4 24 30 	movapd %xmm12,0x530(%rsp)
 2f5ece1:	05 00 00 
 2f5ece4:	66 44 0f 29 a4 24 20 	movapd %xmm12,0x520(%rsp)
 2f5eceb:	05 00 00 
 2f5ecee:	66 44 0f 29 a4 24 10 	movapd %xmm12,0x510(%rsp)
 2f5ecf5:	05 00 00 
 2f5ecf8:	66 44 0f 29 a4 24 00 	movapd %xmm12,0x500(%rsp)
 2f5ecff:	05 00 00 
 2f5ed02:	66 44 0f 29 a4 24 f0 	movapd %xmm12,0x4f0(%rsp)
 2f5ed09:	04 00 00 
 2f5ed0c:	66 44 0f 29 a4 24 e0 	movapd %xmm12,0x4e0(%rsp)
 2f5ed13:	04 00 00 
 2f5ed16:	66 44 0f 29 a4 24 d0 	movapd %xmm12,0x4d0(%rsp)
 2f5ed1d:	04 00 00 
 2f5ed20:	66 44 0f 29 a4 24 c0 	movapd %xmm12,0x4c0(%rsp)
 2f5ed27:	04 00 00 
 2f5ed2a:	66 44 0f 29 a4 24 b0 	movapd %xmm12,0x4b0(%rsp)
 2f5ed31:	04 00 00 
 2f5ed34:	66 44 0f 29 a4 24 a0 	movapd %xmm12,0x4a0(%rsp)
 2f5ed3b:	04 00 00 
 2f5ed3e:	66 44 0f 29 a4 24 90 	movapd %xmm12,0x490(%rsp)
 2f5ed45:	04 00 00 
 2f5ed48:	66 44 0f 29 a4 24 80 	movapd %xmm12,0x480(%rsp)
 2f5ed4f:	04 00 00 
 2f5ed52:	66 44 0f 29 a4 24 70 	movapd %xmm12,0x370(%rsp)
 2f5ed59:	03 00 00 
 2f5ed5c:	66 44 0f 29 a4 24 60 	movapd %xmm12,0x360(%rsp)
 2f5ed63:	03 00 00 
 2f5ed66:	66 44 0f 29 a4 24 50 	movapd %xmm12,0x350(%rsp)
 2f5ed6d:	03 00 00 
 2f5ed70:	66 44 0f 29 a4 24 40 	movapd %xmm12,0x340(%rsp)
 2f5ed77:	03 00 00 
 2f5ed7a:	66 44 0f 29 a4 24 30 	movapd %xmm12,0x330(%rsp)
 2f5ed81:	03 00 00 
 2f5ed84:	66 44 0f 29 a4 24 20 	movapd %xmm12,0x320(%rsp)
 2f5ed8b:	03 00 00 
 2f5ed8e:	66 44 0f 29 a4 24 10 	movapd %xmm12,0x310(%rsp)
 2f5ed95:	03 00 00 
 2f5ed98:	66 44 0f 29 a4 24 00 	movapd %xmm12,0x300(%rsp)
 2f5ed9f:	03 00 00 
 2f5eda2:	66 44 0f 29 a4 24 f0 	movapd %xmm12,0x2f0(%rsp)
 2f5eda9:	02 00 00 
 2f5edac:	66 44 0f 29 a4 24 e0 	movapd %xmm12,0x2e0(%rsp)
 2f5edb3:	02 00 00 
 2f5edb6:	66 44 0f 29 a4 24 d0 	movapd %xmm12,0x2d0(%rsp)
 2f5edbd:	02 00 00 
 2f5edc0:	66 44 0f 29 a4 24 c0 	movapd %xmm12,0x2c0(%rsp)
 2f5edc7:	02 00 00 
 2f5edca:	66 44 0f 29 a4 24 b0 	movapd %xmm12,0x2b0(%rsp)
 2f5edd1:	02 00 00 
 2f5edd4:	66 44 0f 29 a4 24 a0 	movapd %xmm12,0x2a0(%rsp)
 2f5eddb:	02 00 00 
 2f5edde:	66 44 0f 29 a4 24 90 	movapd %xmm12,0x290(%rsp)
 2f5ede5:	02 00 00 
 2f5ede8:	66 44 0f 29 a4 24 80 	movapd %xmm12,0x280(%rsp)
 2f5edef:	02 00 00 
 2f5edf2:	49 83 f8 20          	cmp    $0x20,%r8
 2f5edf6:	b8 20 00 00 00       	mov    $0x20,%eax
 2f5edfb:	4d 89 c5             	mov    %r8,%r13
 2f5edfe:	49 0f 42 c0          	cmovb  %r8,%rax
 2f5ee02:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
 2f5ee07:	45 31 e4             	xor    %r12d,%r12d
 2f5ee0a:	45 31 ff             	xor    %r15d,%r15d
 2f5ee0d:	e9 89 00 00 00       	jmp    2f5ee9b <<standard::voice::Voice>::generate_pipeline_samples+0x42b>
 2f5ee12:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
 2f5ee17:	e8 a4 32 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5ee1c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f5ee20:	f2 0f 10 8d f8 01 00 	movsd  0x1f8(%rbp),%xmm1
 2f5ee27:	00 
 2f5ee28:	f2 0f 59 8d c0 0d 00 	mulsd  0xdc0(%rbp),%xmm1
 2f5ee2f:	00 
 2f5ee30:	f2 42 0f 11 8c e4 80 	movsd  %xmm1,0x480(%rsp,%r12,8)
 2f5ee37:	04 00 00 
 2f5ee3a:	49 ff c4             	inc    %r12
 2f5ee3d:	44 0f b6 b5 80 00 00 	movzbl 0x80(%rbp),%r14d
 2f5ee44:	00 
 2f5ee45:	4e 8d 3c 33          	lea    (%rbx,%r14,1),%r15
 2f5ee49:	48 89 ef             	mov    %rbp,%rdi
 2f5ee4c:	e8 1f 31 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5ee51:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
 2f5ee56:	e8 15 31 01 00       	call   2f71f70 <<standard::envelope::Envelope>::update_sample>
 2f5ee5b:	4c 39 64 24 30       	cmp    %r12,0x30(%rsp)
 2f5ee60:	f2 44 0f 10 5c 24 20 	movsd  0x20(%rsp),%xmm11
 2f5ee67:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5ee6c:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
 2f5ee71:	f2 44 0f 10 35 8e 76 	movsd  -0x2f58972(%rip),%xmm14        # 6508 <__abi_tag+0x620c>
 2f5ee78:	0a fd 
 2f5ee7a:	f2 44 0f 10 0d 8d 76 	movsd  -0x2f58973(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f5ee81:	0a fd 
 2f5ee83:	f2 44 0f 10 05 ac 75 	movsd  -0x2f58a54(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f5ee8a:	0a fd 
 2f5ee8c:	f2 44 0f 10 15 d3 75 	movsd  -0x2f58a2d(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5ee93:	0a fd 
 2f5ee95:	0f 84 85 00 00 00    	je     2f5ef20 <<standard::voice::Voice>::generate_pipeline_samples+0x4b0>
 2f5ee9b:	4c 89 fb             	mov    %r15,%rbx
 2f5ee9e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5eea2:	48 83 7d 00 00       	cmpq   $0x0,0x0(%rbp)
 2f5eea7:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5eeab:	74 21                	je     2f5eece <<standard::voice::Voice>::generate_pipeline_samples+0x45e>
 2f5eead:	80 bd 82 00 00 00 00 	cmpb   $0x0,0x82(%rbp)
 2f5eeb4:	75 5b                	jne    2f5ef11 <<standard::voice::Voice>::generate_pipeline_samples+0x4a1>
 2f5eeb6:	48 83 7d 68 00       	cmpq   $0x0,0x68(%rbp)
 2f5eebb:	75 0c                	jne    2f5eec9 <<standard::voice::Voice>::generate_pipeline_samples+0x459>
 2f5eebd:	48 89 ef             	mov    %rbp,%rdi
 2f5eec0:	e8 5b 2b 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5eec5:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5eec9:	f3 0f 7e 45 50       	movq   0x50(%rbp),%xmm0
 2f5eece:	66 42 0f d6 84 e4 80 	movq   %xmm0,0x380(%rsp,%r12,8)
 2f5eed5:	03 00 00 
 2f5eed8:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
 2f5eedd:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f5eee1:	0f 84 41 ff ff ff    	je     2f5ee28 <<standard::voice::Voice>::generate_pipeline_samples+0x3b8>
 2f5eee7:	80 bd 2a 02 00 00 00 	cmpb   $0x0,0x22a(%rbp)
 2f5eeee:	0f 85 1e ff ff ff    	jne    2f5ee12 <<standard::voice::Voice>::generate_pipeline_samples+0x3a2>
 2f5eef4:	48 83 bd 10 02 00 00 	cmpq   $0x0,0x210(%rbp)
 2f5eefb:	00 
 2f5eefc:	0f 85 1e ff ff ff    	jne    2f5ee20 <<standard::voice::Voice>::generate_pipeline_samples+0x3b0>
 2f5ef02:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
 2f5ef07:	e8 14 2b 01 00       	call   2f71a20 <<standard::envelope::Envelope>::refresh_value>
 2f5ef0c:	e9 0f ff ff ff       	jmp    2f5ee20 <<standard::voice::Voice>::generate_pipeline_samples+0x3b0>
 2f5ef11:	48 89 ef             	mov    %rbp,%rdi
 2f5ef14:	e8 a7 31 01 00       	call   2f720c0 <<standard::envelope::Envelope>::apply_note_change>
 2f5ef19:	eb aa                	jmp    2f5eec5 <<standard::voice::Voice>::generate_pipeline_samples+0x455>
 2f5ef1b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f5ef20:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
 2f5ef25:	48 c1 e0 04          	shl    $0x4,%rax
 2f5ef29:	48 89 c2             	mov    %rax,%rdx
 2f5ef2c:	48 8d 70 f0          	lea    -0x10(%rax),%rsi
 2f5ef30:	89 f1                	mov    %esi,%ecx
 2f5ef32:	c1 e9 04             	shr    $0x4,%ecx
 2f5ef35:	ff c1                	inc    %ecx
 2f5ef37:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
 2f5ef3c:	83 e1 07             	and    $0x7,%ecx
 2f5ef3f:	74 1d                	je     2f5ef5e <<standard::voice::Voice>::generate_pipeline_samples+0x4ee>
 2f5ef41:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
 2f5ef46:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f5ef4d:	00 00 00 
 2f5ef50:	66 44 0f 11 20       	movupd %xmm12,(%rax)
 2f5ef55:	48 83 c0 10          	add    $0x10,%rax
 2f5ef59:	48 ff c9             	dec    %rcx
 2f5ef5c:	75 f2                	jne    2f5ef50 <<standard::voice::Voice>::generate_pipeline_samples+0x4e0>
 2f5ef5e:	48 03 54 24 28       	add    0x28(%rsp),%rdx
 2f5ef63:	48 89 b4 24 d0 00 00 	mov    %rsi,0xd0(%rsp)
 2f5ef6a:	00 
 2f5ef6b:	48 83 fe 70          	cmp    $0x70,%rsi
 2f5ef6f:	72 47                	jb     2f5efb8 <<standard::voice::Voice>::generate_pipeline_samples+0x548>
 2f5ef71:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5ef78:	0f 1f 84 00 00 00 00 
 2f5ef7f:	00 
 2f5ef80:	66 44 0f 11 20       	movupd %xmm12,(%rax)
 2f5ef85:	66 44 0f 11 60 10    	movupd %xmm12,0x10(%rax)
 2f5ef8b:	66 44 0f 11 60 20    	movupd %xmm12,0x20(%rax)
 2f5ef91:	66 44 0f 11 60 30    	movupd %xmm12,0x30(%rax)
 2f5ef97:	66 44 0f 11 60 40    	movupd %xmm12,0x40(%rax)
 2f5ef9d:	66 44 0f 11 60 50    	movupd %xmm12,0x50(%rax)
 2f5efa3:	66 44 0f 11 60 60    	movupd %xmm12,0x60(%rax)
 2f5efa9:	66 44 0f 11 60 70    	movupd %xmm12,0x70(%rax)
 2f5efaf:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
 2f5efb3:	48 39 d0             	cmp    %rdx,%rax
 2f5efb6:	75 c8                	jne    2f5ef80 <<standard::voice::Voice>::generate_pipeline_samples+0x510>
 2f5efb8:	48 89 54 24 18       	mov    %rdx,0x18(%rsp)
 2f5efbd:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
 2f5efc4:	00 
 2f5efc5:	0f 10 00             	movups (%rax),%xmm0
 2f5efc8:	0f 29 84 24 80 05 00 	movaps %xmm0,0x580(%rsp)
 2f5efcf:	00 
 2f5efd0:	0f 10 00             	movups (%rax),%xmm0
 2f5efd3:	48 8d 8c 24 90 05 00 	lea    0x590(%rsp),%rcx
 2f5efda:	00 
 2f5efdb:	0f 11 01             	movups %xmm0,(%rcx)
 2f5efde:	0f 10 00             	movups (%rax),%xmm0
 2f5efe1:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f5efe5:	0f 10 00             	movups (%rax),%xmm0
 2f5efe8:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f5efec:	0f 10 00             	movups (%rax),%xmm0
 2f5efef:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f5eff3:	0f 10 00             	movups (%rax),%xmm0
 2f5eff6:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f5effa:	0f 10 00             	movups (%rax),%xmm0
 2f5effd:	0f 11 41 50          	movups %xmm0,0x50(%rcx)
 2f5f001:	4c 2b 6c 24 30       	sub    0x30(%rsp),%r13
 2f5f006:	4c 89 ac 24 e0 00 00 	mov    %r13,0xe0(%rsp)
 2f5f00d:	00 
 2f5f00e:	48 c7 84 24 38 01 00 	movq   $0x0,0x138(%rsp)
 2f5f015:	00 00 00 00 00 
 2f5f01a:	66 0f 10 85 e0 0c 00 	movupd 0xce0(%rbp),%xmm0
 2f5f021:	00 
 2f5f022:	66 0f 11 84 24 40 01 	movupd %xmm0,0x140(%rsp)
 2f5f029:	00 00 
 2f5f02b:	4a 8d 04 fd f8 ff ff 	lea    -0x8(,%r15,8),%rax
 2f5f032:	ff 
 2f5f033:	48 c1 e8 03          	shr    $0x3,%rax
 2f5f037:	48 ff c0             	inc    %rax
 2f5f03a:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
 2f5f041:	00 
 2f5f042:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
 2f5f046:	48 89 84 24 f0 00 00 	mov    %rax,0xf0(%rsp)
 2f5f04d:	00 
 2f5f04e:	48 8d 04 c4          	lea    (%rsp,%rax,8),%rax
 2f5f052:	48 05 80 02 00 00    	add    $0x280,%rax
 2f5f058:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
 2f5f05f:	00 
 2f5f060:	41 c1 e6 03          	shl    $0x3,%r14d
 2f5f064:	49 8d 04 de          	lea    (%r14,%rbx,8),%rax
 2f5f068:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
 2f5f06f:	00 
 2f5f070:	41 ba 03 00 00 00    	mov    $0x3,%r10d
 2f5f076:	eb 21                	jmp    2f5f099 <<standard::voice::Voice>::generate_pipeline_samples+0x629>
 2f5f078:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f5f07f:	00 
 2f5f080:	4d 85 d2             	test   %r10,%r10
 2f5f083:	48 8b ac 24 20 01 00 	mov    0x120(%rsp),%rbp
 2f5f08a:	00 
 2f5f08b:	4c 8b a4 24 18 01 00 	mov    0x118(%rsp),%r12
 2f5f092:	00 
 2f5f093:	0f 84 27 18 00 00    	je     2f608c0 <<standard::voice::Voice>::generate_pipeline_samples+0x1e50>
 2f5f099:	f2 46 0f 10 bc d5 c0 	movsd  0xcc0(%rbp,%r10,8),%xmm15
 2f5f0a0:	0c 00 00 
 2f5f0a3:	49 ff ca             	dec    %r10
 2f5f0a6:	4c 8d 9c 24 80 05 00 	lea    0x580(%rsp),%r11
 2f5f0ad:	00 
 2f5f0ae:	4c 0f 44 9c 24 80 00 	cmove  0x80(%rsp),%r11
 2f5f0b5:	00 00 
 2f5f0b7:	4b 8d 04 92          	lea    (%r10,%r10,4),%rax
 2f5f0bb:	48 8b 8c 24 28 01 00 	mov    0x128(%rsp),%rcx
 2f5f0c2:	00 
 2f5f0c3:	4c 8d 2c c1          	lea    (%rcx,%rax,8),%r13
 2f5f0c7:	66 45 0f 2e fd       	ucomisd %xmm13,%xmm15
 2f5f0cc:	4c 89 54 24 50       	mov    %r10,0x50(%rsp)
 2f5f0d1:	0f 85 e9 03 00 00    	jne    2f5f4c0 <<standard::voice::Voice>::generate_pipeline_samples+0xa50>
 2f5f0d7:	0f 8a e3 03 00 00    	jp     2f5f4c0 <<standard::voice::Voice>::generate_pipeline_samples+0xa50>
 2f5f0dd:	f2 42 0f 10 84 d4 38 	movsd  0x138(%rsp,%r10,8),%xmm0
 2f5f0e4:	01 00 00 
 2f5f0e7:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f5f0ec:	0f 85 ce 03 00 00    	jne    2f5f4c0 <<standard::voice::Voice>::generate_pipeline_samples+0xa50>
 2f5f0f2:	0f 8a c8 03 00 00    	jp     2f5f4c0 <<standard::voice::Voice>::generate_pipeline_samples+0xa50>
 2f5f0f8:	49 83 ff 21          	cmp    $0x21,%r15
 2f5f0fc:	0f 83 72 21 00 00    	jae    2f61274 <<standard::voice::Voice>::generate_pipeline_samples+0x2804>
 2f5f102:	4d 85 ff             	test   %r15,%r15
 2f5f105:	0f 84 95 17 00 00    	je     2f608a0 <<standard::voice::Voice>::generate_pipeline_samples+0x1e30>
 2f5f10b:	49 69 da 58 03 00 00 	imul   $0x358,%r10,%rbx
 2f5f112:	48 03 5c 24 78       	add    0x78(%rsp),%rbx
 2f5f117:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5f11c:	0f 84 d7 16 00 00    	je     2f607f9 <<standard::voice::Voice>::generate_pipeline_samples+0x1d89>
 2f5f122:	45 31 f6             	xor    %r14d,%r14d
 2f5f125:	eb 2e                	jmp    2f5f155 <<standard::voice::Voice>::generate_pipeline_samples+0x6e5>
 2f5f127:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 2f5f12e:	00 00 
 2f5f130:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f137:	4a c7 84 34 80 02 00 	movq   $0x0,0x280(%rsp,%r14,1)
 2f5f13e:	00 00 00 00 00 
 2f5f143:	49 83 c6 08          	add    $0x8,%r14
 2f5f147:	4c 39 b4 24 30 01 00 	cmp    %r14,0x130(%rsp)
 2f5f14e:	00 
 2f5f14f:	0f 84 4b 17 00 00    	je     2f608a0 <<standard::voice::Voice>::generate_pipeline_samples+0x1e30>
 2f5f155:	f2 42 0f 10 84 34 80 	movsd  0x280(%rsp,%r14,1),%xmm0
 2f5f15c:	02 00 00 
 2f5f15f:	f2 41 0f 11 45 10    	movsd  %xmm0,0x10(%r13)
 2f5f165:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5f16a:	74 c4                	je     2f5f130 <<standard::voice::Voice>::generate_pipeline_samples+0x6c0>
 2f5f16c:	41 0f b6 45 24       	movzbl 0x24(%r13),%eax
 2f5f171:	83 f8 04             	cmp    $0x4,%eax
 2f5f174:	74 26                	je     2f5f19c <<standard::voice::Voice>::generate_pipeline_samples+0x72c>
 2f5f176:	85 c0                	test   %eax,%eax
 2f5f178:	0f 85 5b 01 00 00    	jne    2f5f2d9 <<standard::voice::Voice>::generate_pipeline_samples+0x869>
 2f5f17e:	41 80 7d 26 00       	cmpb   $0x0,0x26(%r13)
 2f5f183:	0f 85 57 01 00 00    	jne    2f5f2e0 <<standard::voice::Voice>::generate_pipeline_samples+0x870>
 2f5f189:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f190:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f197:	e9 a1 01 00 00       	jmp    2f5f33d <<standard::voice::Voice>::generate_pipeline_samples+0x8cd>
 2f5f19c:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f1a3:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f1aa:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f1ae:	0f 83 98 20 00 00    	jae    2f6124c <<standard::voice::Voice>::generate_pipeline_samples+0x27dc>
 2f5f1b4:	48 85 f6             	test   %rsi,%rsi
 2f5f1b7:	0f 84 79 01 00 00    	je     2f5f336 <<standard::voice::Voice>::generate_pipeline_samples+0x8c6>
 2f5f1bd:	48 8b 83 a8 02 00 00 	mov    0x2a8(%rbx),%rax
 2f5f1c4:	48 8b 8b b0 02 00 00 	mov    0x2b0(%rbx),%rcx
 2f5f1cb:	49 89 c8             	mov    %rcx,%r8
 2f5f1ce:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f1d2:	48 8b 93 b8 02 00 00 	mov    0x2b8(%rbx),%rdx
 2f5f1d9:	48 31 c2             	xor    %rax,%rdx
 2f5f1dc:	48 89 d7             	mov    %rdx,%rdi
 2f5f1df:	48 31 cf             	xor    %rcx,%rdi
 2f5f1e2:	48 33 8b c0 02 00 00 	xor    0x2c0(%rbx),%rcx
 2f5f1e9:	48 31 c8             	xor    %rcx,%rax
 2f5f1ec:	4c 31 c2             	xor    %r8,%rdx
 2f5f1ef:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f1f3:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f1f7:	0f 84 be 00 00 00    	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f1fd:	49 89 f8             	mov    %rdi,%r8
 2f5f200:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f204:	48 31 c2             	xor    %rax,%rdx
 2f5f207:	48 31 f9             	xor    %rdi,%rcx
 2f5f20a:	48 31 d7             	xor    %rdx,%rdi
 2f5f20d:	48 31 c8             	xor    %rcx,%rax
 2f5f210:	4c 31 c2             	xor    %r8,%rdx
 2f5f213:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f217:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f21b:	0f 84 9a 00 00 00    	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f221:	49 89 f8             	mov    %rdi,%r8
 2f5f224:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f228:	48 31 c2             	xor    %rax,%rdx
 2f5f22b:	48 31 f9             	xor    %rdi,%rcx
 2f5f22e:	48 31 d7             	xor    %rdx,%rdi
 2f5f231:	48 31 c8             	xor    %rcx,%rax
 2f5f234:	4c 31 c2             	xor    %r8,%rdx
 2f5f237:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f23b:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f23f:	74 7a                	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f241:	49 89 f8             	mov    %rdi,%r8
 2f5f244:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f248:	48 31 c2             	xor    %rax,%rdx
 2f5f24b:	48 31 f9             	xor    %rdi,%rcx
 2f5f24e:	48 31 d7             	xor    %rdx,%rdi
 2f5f251:	48 31 c8             	xor    %rcx,%rax
 2f5f254:	4c 31 c2             	xor    %r8,%rdx
 2f5f257:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f25b:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f25f:	74 5a                	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f261:	49 89 f8             	mov    %rdi,%r8
 2f5f264:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f268:	48 31 c2             	xor    %rax,%rdx
 2f5f26b:	48 31 f9             	xor    %rdi,%rcx
 2f5f26e:	48 31 d7             	xor    %rdx,%rdi
 2f5f271:	48 31 c8             	xor    %rcx,%rax
 2f5f274:	4c 31 c2             	xor    %r8,%rdx
 2f5f277:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f27b:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f27f:	74 3a                	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f281:	49 89 f8             	mov    %rdi,%r8
 2f5f284:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f288:	48 31 c2             	xor    %rax,%rdx
 2f5f28b:	48 31 f9             	xor    %rdi,%rcx
 2f5f28e:	48 31 d7             	xor    %rdx,%rdi
 2f5f291:	48 31 c8             	xor    %rcx,%rax
 2f5f294:	4c 31 c2             	xor    %r8,%rdx
 2f5f297:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f29b:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f29f:	74 1a                	je     2f5f2bb <<standard::voice::Voice>::generate_pipeline_samples+0x84b>
 2f5f2a1:	48 89 fe             	mov    %rdi,%rsi
 2f5f2a4:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5f2a8:	48 31 c2             	xor    %rax,%rdx
 2f5f2ab:	48 31 f9             	xor    %rdi,%rcx
 2f5f2ae:	48 31 d7             	xor    %rdx,%rdi
 2f5f2b1:	48 31 c8             	xor    %rcx,%rax
 2f5f2b4:	48 31 f2             	xor    %rsi,%rdx
 2f5f2b7:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f2bb:	48 89 83 a8 02 00 00 	mov    %rax,0x2a8(%rbx)
 2f5f2c2:	48 89 8b c0 02 00 00 	mov    %rcx,0x2c0(%rbx)
 2f5f2c9:	48 89 bb b0 02 00 00 	mov    %rdi,0x2b0(%rbx)
 2f5f2d0:	48 89 93 b8 02 00 00 	mov    %rdx,0x2b8(%rbx)
 2f5f2d7:	eb 5d                	jmp    2f5f336 <<standard::voice::Voice>::generate_pipeline_samples+0x8c6>
 2f5f2d9:	41 80 7d 26 00       	cmpb   $0x0,0x26(%r13)
 2f5f2de:	74 4f                	je     2f5f32f <<standard::voice::Voice>::generate_pipeline_samples+0x8bf>
 2f5f2e0:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f2e7:	00 
 2f5f2e8:	48 89 de             	mov    %rbx,%rsi
 2f5f2eb:	4c 89 ea             	mov    %r13,%rdx
 2f5f2ee:	e8 8d b3 00 00       	call   2f6a680 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5f2f3:	4c 8b 54 24 50       	mov    0x50(%rsp),%r10
 2f5f2f8:	f2 44 0f 10 15 67 71 	movsd  -0x2f58e99(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5f2ff:	0a fd 
 2f5f301:	f2 44 0f 10 05 2e 71 	movsd  -0x2f58ed2(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f5f308:	0a fd 
 2f5f30a:	f2 44 0f 10 0d fd 71 	movsd  -0x2f58e03(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f5f311:	0a fd 
 2f5f313:	f2 44 0f 10 35 ec 71 	movsd  -0x2f58e14(%rip),%xmm14        # 6508 <__abi_tag+0x620c>
 2f5f31a:	0a fd 
 2f5f31c:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
 2f5f321:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5f326:	f2 44 0f 10 5c 24 20 	movsd  0x20(%rsp),%xmm11
 2f5f32d:	eb 07                	jmp    2f5f336 <<standard::voice::Voice>::generate_pipeline_samples+0x8c6>
 2f5f32f:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f336:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f33d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f341:	0f 83 dd 1e 00 00    	jae    2f61224 <<standard::voice::Voice>::generate_pipeline_samples+0x27b4>
 2f5f347:	48 85 f6             	test   %rsi,%rsi
 2f5f34a:	0f 84 e7 fd ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f350:	f2 0f 10 83 d8 01 00 	movsd  0x1d8(%rbx),%xmm0
 2f5f357:	00 
 2f5f358:	f2 0f 58 83 18 03 00 	addsd  0x318(%rbx),%xmm0
 2f5f35f:	00 
 2f5f360:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f365:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f36a:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f36f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f373:	f2 0f 11 83 d8 01 00 	movsd  %xmm0,0x1d8(%rbx)
 2f5f37a:	00 
 2f5f37b:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f37f:	0f 84 b2 fd ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f385:	f2 0f 10 83 e0 01 00 	movsd  0x1e0(%rbx),%xmm0
 2f5f38c:	00 
 2f5f38d:	f2 0f 58 83 20 03 00 	addsd  0x320(%rbx),%xmm0
 2f5f394:	00 
 2f5f395:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f39a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f39f:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f3a4:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f3a8:	f2 0f 11 83 e0 01 00 	movsd  %xmm0,0x1e0(%rbx)
 2f5f3af:	00 
 2f5f3b0:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f3b4:	0f 84 7d fd ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f3ba:	f2 0f 10 83 e8 01 00 	movsd  0x1e8(%rbx),%xmm0
 2f5f3c1:	00 
 2f5f3c2:	f2 0f 58 83 28 03 00 	addsd  0x328(%rbx),%xmm0
 2f5f3c9:	00 
 2f5f3ca:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f3cf:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f3d4:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f3d9:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f3dd:	f2 0f 11 83 e8 01 00 	movsd  %xmm0,0x1e8(%rbx)
 2f5f3e4:	00 
 2f5f3e5:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f3e9:	0f 84 48 fd ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f3ef:	f2 0f 10 83 f0 01 00 	movsd  0x1f0(%rbx),%xmm0
 2f5f3f6:	00 
 2f5f3f7:	f2 0f 58 83 30 03 00 	addsd  0x330(%rbx),%xmm0
 2f5f3fe:	00 
 2f5f3ff:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f404:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f409:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f40e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f412:	f2 0f 11 83 f0 01 00 	movsd  %xmm0,0x1f0(%rbx)
 2f5f419:	00 
 2f5f41a:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f41e:	0f 84 13 fd ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f424:	f2 0f 10 83 f8 01 00 	movsd  0x1f8(%rbx),%xmm0
 2f5f42b:	00 
 2f5f42c:	f2 0f 58 83 38 03 00 	addsd  0x338(%rbx),%xmm0
 2f5f433:	00 
 2f5f434:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f439:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f43e:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f443:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f447:	f2 0f 11 83 f8 01 00 	movsd  %xmm0,0x1f8(%rbx)
 2f5f44e:	00 
 2f5f44f:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f453:	0f 84 de fc ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f459:	f2 0f 10 83 00 02 00 	movsd  0x200(%rbx),%xmm0
 2f5f460:	00 
 2f5f461:	f2 0f 58 83 40 03 00 	addsd  0x340(%rbx),%xmm0
 2f5f468:	00 
 2f5f469:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f46e:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f473:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f478:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f47c:	f2 0f 11 83 00 02 00 	movsd  %xmm0,0x200(%rbx)
 2f5f483:	00 
 2f5f484:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f488:	0f 84 a9 fc ff ff    	je     2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f48e:	f2 0f 10 83 08 02 00 	movsd  0x208(%rbx),%xmm0
 2f5f495:	00 
 2f5f496:	f2 0f 58 83 48 03 00 	addsd  0x348(%rbx),%xmm0
 2f5f49d:	00 
 2f5f49e:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5f4a3:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f4a8:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5f4ad:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f4b1:	f2 0f 11 83 08 02 00 	movsd  %xmm0,0x208(%rbx)
 2f5f4b8:	00 
 2f5f4b9:	e9 79 fc ff ff       	jmp    2f5f137 <<standard::voice::Voice>::generate_pipeline_samples+0x6c7>
 2f5f4be:	66 90                	xchg   %ax,%ax
 2f5f4c0:	4d 85 ff             	test   %r15,%r15
 2f5f4c3:	0f 84 d7 13 00 00    	je     2f608a0 <<standard::voice::Voice>::generate_pipeline_samples+0x1e30>
 2f5f4c9:	49 69 ea 58 03 00 00 	imul   $0x358,%r10,%rbp
 2f5f4d0:	48 03 6c 24 78       	add    0x78(%rsp),%rbp
 2f5f4d5:	4d 85 d2             	test   %r10,%r10
 2f5f4d8:	4c 8d 84 24 80 05 00 	lea    0x580(%rsp),%r8
 2f5f4df:	00 
 2f5f4e0:	4c 0f 44 84 24 80 00 	cmove  0x80(%rsp),%r8
 2f5f4e7:	00 00 
 2f5f4e9:	4d 89 c4             	mov    %r8,%r12
 2f5f4ec:	4d 29 dc             	sub    %r11,%r12
 2f5f4ef:	49 83 c4 70          	add    $0x70,%r12
 2f5f4f3:	49 c1 ec 04          	shr    $0x4,%r12
 2f5f4f7:	66 41 0f 28 c7       	movapd %xmm15,%xmm0
 2f5f4fc:	66 41 0f 14 c7       	unpcklpd %xmm15,%xmm0
 2f5f501:	66 0f 29 44 24 60    	movapd %xmm0,0x60(%rsp)
 2f5f507:	4c 8b 74 24 28       	mov    0x28(%rsp),%r14
 2f5f50c:	31 db                	xor    %ebx,%ebx
 2f5f50e:	66 44 0f 29 3c 24    	movapd %xmm15,(%rsp)
 2f5f514:	4c 89 9c 24 88 00 00 	mov    %r11,0x88(%rsp)
 2f5f51b:	00 
 2f5f51c:	4c 89 44 24 48       	mov    %r8,0x48(%rsp)
 2f5f521:	eb 40                	jmp    2f5f563 <<standard::voice::Voice>::generate_pipeline_samples+0xaf3>
 2f5f523:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5f52a:	84 00 00 00 00 00 
 2f5f530:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5f534:	48 3b 5c 24 30       	cmp    0x30(%rsp),%rbx
 2f5f539:	0f 83 77 1d 00 00    	jae    2f612b6 <<standard::voice::Voice>::generate_pipeline_samples+0x2846>
 2f5f53f:	66 0f 59 44 24 60    	mulpd  0x60(%rsp),%xmm0
 2f5f545:	66 41 0f 10 0e       	movupd (%r14),%xmm1
 2f5f54a:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5f54e:	66 41 0f 11 0e       	movupd %xmm1,(%r14)
 2f5f553:	48 ff c3             	inc    %rbx
 2f5f556:	49 83 c6 10          	add    $0x10,%r14
 2f5f55a:	49 39 df             	cmp    %rbx,%r15
 2f5f55d:	0f 84 3d 13 00 00    	je     2f608a0 <<standard::voice::Voice>::generate_pipeline_samples+0x1e30>
 2f5f563:	48 83 fb 20          	cmp    $0x20,%rbx
 2f5f567:	0f 84 32 1d 00 00    	je     2f6129f <<standard::voice::Voice>::generate_pipeline_samples+0x282f>
 2f5f56d:	f2 0f 10 a4 dc 80 02 	movsd  0x280(%rsp,%rbx,8),%xmm4
 2f5f574:	00 00 
 2f5f576:	f2 41 0f 11 65 10    	movsd  %xmm4,0x10(%r13)
 2f5f57c:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5f581:	74 3d                	je     2f5f5c0 <<standard::voice::Voice>::generate_pipeline_samples+0xb50>
 2f5f583:	41 0f b6 45 24       	movzbl 0x24(%r13),%eax
 2f5f588:	83 f8 04             	cmp    $0x4,%eax
 2f5f58b:	74 67                	je     2f5f5f4 <<standard::voice::Voice>::generate_pipeline_samples+0xb84>
 2f5f58d:	85 c0                	test   %eax,%eax
 2f5f58f:	0f 85 4a 03 00 00    	jne    2f5f8df <<standard::voice::Voice>::generate_pipeline_samples+0xe6f>
 2f5f595:	41 80 7d 26 00       	cmpb   $0x0,0x26(%r13)
 2f5f59a:	0f 84 b0 03 00 00    	je     2f5f950 <<standard::voice::Voice>::generate_pipeline_samples+0xee0>
 2f5f5a0:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f5a7:	00 
 2f5f5a8:	48 89 ee             	mov    %rbp,%rsi
 2f5f5ab:	4c 89 ea             	mov    %r13,%rdx
 2f5f5ae:	e8 dd b3 00 00       	call   2f6a990 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5f5b3:	e9 3a 03 00 00       	jmp    2f5f8f2 <<standard::voice::Voice>::generate_pipeline_samples+0xe82>
 2f5f5b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f5f5bf:	00 
 2f5f5c0:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f5c7:	66 44 0f 29 a4 24 80 	movapd %xmm12,0x180(%rsp)
 2f5f5ce:	01 00 00 
 2f5f5d1:	66 44 0f 29 a4 24 70 	movapd %xmm12,0x170(%rsp)
 2f5f5d8:	01 00 00 
 2f5f5db:	66 44 0f 29 a4 24 60 	movapd %xmm12,0x160(%rsp)
 2f5f5e2:	01 00 00 
 2f5f5e5:	66 44 0f 29 a4 24 50 	movapd %xmm12,0x150(%rsp)
 2f5f5ec:	01 00 00 
 2f5f5ef:	e9 0c 0b 00 00       	jmp    2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f5f5f4:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f5fb:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f602:	66 44 0f 29 a4 24 b0 	movapd %xmm12,0xb0(%rsp)
 2f5f609:	00 00 00 
 2f5f60c:	66 44 0f 29 a4 24 a0 	movapd %xmm12,0xa0(%rsp)
 2f5f613:	00 00 00 
 2f5f616:	66 44 0f 29 a4 24 90 	movapd %xmm12,0x90(%rsp)
 2f5f61d:	00 00 00 
 2f5f620:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
 2f5f627:	00 00 00 00 00 
 2f5f62c:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f630:	0f 83 16 1c 00 00    	jae    2f6124c <<standard::voice::Voice>::generate_pipeline_samples+0x27dc>
 2f5f636:	48 85 f6             	test   %rsi,%rsi
 2f5f639:	0f 84 3c 02 00 00    	je     2f5f87b <<standard::voice::Voice>::generate_pipeline_samples+0xe0b>
 2f5f63f:	48 8b 8d a8 02 00 00 	mov    0x2a8(%rbp),%rcx
 2f5f646:	48 8b 85 b0 02 00 00 	mov    0x2b0(%rbp),%rax
 2f5f64d:	48 8b 95 c0 02 00 00 	mov    0x2c0(%rbp),%rdx
 2f5f654:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f658:	49 89 c1             	mov    %rax,%r9
 2f5f65b:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f65f:	48 8b bd b8 02 00 00 	mov    0x2b8(%rbp),%rdi
 2f5f666:	48 31 cf             	xor    %rcx,%rdi
 2f5f669:	48 31 c2             	xor    %rax,%rdx
 2f5f66c:	48 31 f8             	xor    %rdi,%rax
 2f5f66f:	48 31 d1             	xor    %rdx,%rcx
 2f5f672:	4c 31 cf             	xor    %r9,%rdi
 2f5f675:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f679:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f67d:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f680:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f685:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f68a:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f68e:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f693:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5f69a:	00 00 
 2f5f69c:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f6a0:	0f 84 b4 01 00 00    	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f6a6:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f6aa:	49 89 c1             	mov    %rax,%r9
 2f5f6ad:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f6b1:	48 31 cf             	xor    %rcx,%rdi
 2f5f6b4:	48 31 c2             	xor    %rax,%rdx
 2f5f6b7:	48 31 f8             	xor    %rdi,%rax
 2f5f6ba:	48 31 d1             	xor    %rdx,%rcx
 2f5f6bd:	4c 31 cf             	xor    %r9,%rdi
 2f5f6c0:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f6c4:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f6c8:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f6cb:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f6d0:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f6d5:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f6d9:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f6de:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5f6e5:	00 00 
 2f5f6e7:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f6eb:	0f 84 69 01 00 00    	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f6f1:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f6f5:	49 89 c1             	mov    %rax,%r9
 2f5f6f8:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f6fc:	48 31 cf             	xor    %rcx,%rdi
 2f5f6ff:	48 31 c2             	xor    %rax,%rdx
 2f5f702:	48 31 f8             	xor    %rdi,%rax
 2f5f705:	48 31 d1             	xor    %rdx,%rcx
 2f5f708:	4c 31 cf             	xor    %r9,%rdi
 2f5f70b:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f70f:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f713:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f716:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f71b:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f720:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f724:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f729:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5f730:	00 00 
 2f5f732:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f736:	0f 84 1e 01 00 00    	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f73c:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f740:	49 89 c1             	mov    %rax,%r9
 2f5f743:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f747:	48 31 cf             	xor    %rcx,%rdi
 2f5f74a:	48 31 c2             	xor    %rax,%rdx
 2f5f74d:	48 31 f8             	xor    %rdi,%rax
 2f5f750:	48 31 d1             	xor    %rdx,%rcx
 2f5f753:	4c 31 cf             	xor    %r9,%rdi
 2f5f756:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f75a:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f75e:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f761:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f766:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f76b:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f76f:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f774:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f5f77b:	00 00 
 2f5f77d:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f781:	0f 84 d3 00 00 00    	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f787:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f78b:	49 89 c1             	mov    %rax,%r9
 2f5f78e:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f792:	48 31 cf             	xor    %rcx,%rdi
 2f5f795:	48 31 c2             	xor    %rax,%rdx
 2f5f798:	48 31 f8             	xor    %rdi,%rax
 2f5f79b:	48 31 d1             	xor    %rdx,%rcx
 2f5f79e:	4c 31 cf             	xor    %r9,%rdi
 2f5f7a1:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f7a5:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f7a9:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f7ac:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f7b1:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f7b6:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f7ba:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f7bf:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f5f7c6:	00 00 
 2f5f7c8:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f7cc:	0f 84 88 00 00 00    	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f7d2:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f7d6:	49 89 c1             	mov    %rax,%r9
 2f5f7d9:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f7dd:	48 31 cf             	xor    %rcx,%rdi
 2f5f7e0:	48 31 c2             	xor    %rax,%rdx
 2f5f7e3:	48 31 f8             	xor    %rdi,%rax
 2f5f7e6:	48 31 d1             	xor    %rdx,%rcx
 2f5f7e9:	4c 31 cf             	xor    %r9,%rdi
 2f5f7ec:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f7f0:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f7f4:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f7f7:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f7fc:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f801:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f805:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f80a:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
 2f5f811:	00 00 
 2f5f813:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f817:	74 41                	je     2f5f85a <<standard::voice::Voice>::generate_pipeline_samples+0xdea>
 2f5f819:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f81d:	49 89 c1             	mov    %rax,%r9
 2f5f820:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f824:	48 31 cf             	xor    %rcx,%rdi
 2f5f827:	48 31 c2             	xor    %rax,%rdx
 2f5f82a:	48 31 f8             	xor    %rdi,%rax
 2f5f82d:	48 31 d1             	xor    %rdx,%rcx
 2f5f830:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f834:	4c 31 cf             	xor    %r9,%rdi
 2f5f837:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f83b:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f83e:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f843:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f5f848:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f84c:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f5f851:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
 2f5f858:	00 00 
 2f5f85a:	48 89 8d a8 02 00 00 	mov    %rcx,0x2a8(%rbp)
 2f5f861:	48 89 95 c0 02 00 00 	mov    %rdx,0x2c0(%rbp)
 2f5f868:	48 89 85 b0 02 00 00 	mov    %rax,0x2b0(%rbp)
 2f5f86f:	48 89 bd b8 02 00 00 	mov    %rdi,0x2b8(%rbp)
 2f5f876:	4c 8b 44 24 48       	mov    0x48(%rsp),%r8
 2f5f87b:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
 2f5f882:	00 
 2f5f883:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
 2f5f88a:	00 
 2f5f88b:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
 2f5f892:	00 00 
 2f5f894:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
 2f5f89b:	00 00 
 2f5f89d:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
 2f5f8a4:	00 00 
 2f5f8a6:	66 0f 29 94 24 70 01 	movapd %xmm2,0x170(%rsp)
 2f5f8ad:	00 00 
 2f5f8af:	66 0f 29 8c 24 60 01 	movapd %xmm1,0x160(%rsp)
 2f5f8b6:	00 00 
 2f5f8b8:	66 0f 29 84 24 50 01 	movapd %xmm0,0x150(%rsp)
 2f5f8bf:	00 00 
 2f5f8c1:	48 89 b4 24 88 01 00 	mov    %rsi,0x188(%rsp)
 2f5f8c8:	00 
 2f5f8c9:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f8d0:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f8d4:	0f 82 b6 06 00 00    	jb     2f5ff90 <<standard::voice::Voice>::generate_pipeline_samples+0x1520>
 2f5f8da:	e9 45 19 00 00       	jmp    2f61224 <<standard::voice::Voice>::generate_pipeline_samples+0x27b4>
 2f5f8df:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f8e6:	00 
 2f5f8e7:	48 89 ee             	mov    %rbp,%rsi
 2f5f8ea:	4c 89 ea             	mov    %r13,%rdx
 2f5f8ed:	e8 fe bc 00 00       	call   2f6b5f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5f8f2:	4c 8b 44 24 48       	mov    0x48(%rsp),%r8
 2f5f8f7:	4c 8b 9c 24 88 00 00 	mov    0x88(%rsp),%r11
 2f5f8fe:	00 
 2f5f8ff:	66 44 0f 28 3c 24    	movapd (%rsp),%xmm15
 2f5f905:	4c 8b 54 24 50       	mov    0x50(%rsp),%r10
 2f5f90a:	f2 44 0f 10 15 55 6b 	movsd  -0x2f594ab(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f5f911:	0a fd 
 2f5f913:	f2 44 0f 10 05 1c 6b 	movsd  -0x2f594e4(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f5f91a:	0a fd 
 2f5f91c:	f2 44 0f 10 0d eb 6b 	movsd  -0x2f59415(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f5f923:	0a fd 
 2f5f925:	f2 44 0f 10 35 da 6b 	movsd  -0x2f59426(%rip),%xmm14        # 6508 <__abi_tag+0x620c>
 2f5f92c:	0a fd 
 2f5f92e:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5f933:	f2 44 0f 10 5c 24 20 	movsd  0x20(%rsp),%xmm11
 2f5f93a:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f941:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f945:	0f 82 45 06 00 00    	jb     2f5ff90 <<standard::voice::Voice>::generate_pipeline_samples+0x1520>
 2f5f94b:	e9 d4 18 00 00       	jmp    2f61224 <<standard::voice::Voice>::generate_pipeline_samples+0x27b4>
 2f5f950:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f957:	66 0f e6 c4          	cvttpd2dq %xmm4,%xmm0
 2f5f95b:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5f95f:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f966:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f5f96a:	66 41 0f 2e e5       	ucomisd %xmm13,%xmm4
 2f5f96f:	0f 85 f3 00 00 00    	jne    2f5fa68 <<standard::voice::Voice>::generate_pipeline_samples+0xff8>
 2f5f975:	0f 8a ed 00 00 00    	jp     2f5fa68 <<standard::voice::Voice>::generate_pipeline_samples+0xff8>
 2f5f97b:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f97f:	0f 83 db 18 00 00    	jae    2f61260 <<standard::voice::Voice>::generate_pipeline_samples+0x27f0>
 2f5f985:	48 85 f6             	test   %rsi,%rsi
 2f5f988:	0f 84 e2 01 00 00    	je     2f5fb70 <<standard::voice::Voice>::generate_pipeline_samples+0x1100>
 2f5f98e:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5f995:	00 
 2f5f996:	f2 0f 10 3d b2 6a 0a 	movsd  -0x2f5954e(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f5f99d:	fd 
 2f5f99e:	f2 0f 59 c7          	mulsd  %xmm7,%xmm0
 2f5f9a2:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5f9a6:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5f9aa:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f5f9af:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5f9b3:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5f9b8:	89 c1                	mov    %eax,%ecx
 2f5f9ba:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5f9bd:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5f9c2:	89 c1                	mov    %eax,%ecx
 2f5f9c4:	83 e1 01             	and    $0x1,%ecx
 2f5f9c7:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5f9ca:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5f9ce:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5f9d2:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5f9d6:	66 45 0f 28 fa       	movapd %xmm10,%xmm15
 2f5f9db:	66 44 0f 28 15 0c 6d 	movapd -0x2f592f4(%rip),%xmm10        # 66f0 <__abi_tag+0x63f4>
 2f5f9e2:	0a fd 
 2f5f9e4:	66 41 0f 54 d2       	andpd  %xmm10,%xmm2
 2f5f9e9:	f2 44 0f 10 2d 6e 6c 	movsd  -0x2f59392(%rip),%xmm13        # 6660 <__abi_tag+0x6364>
 2f5f9f0:	0a fd 
 2f5f9f2:	f2 41 0f 59 d5       	mulsd  %xmm13,%xmm2
 2f5f9f7:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5f9fb:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fa01:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5fa06:	0f 43 ca             	cmovae %edx,%ecx
 2f5fa09:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fa0d:	48 8d 3d 04 a1 83 ff 	lea    -0x7c5efc(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5fa14:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5fa19:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5fa1f:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5fa23:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fa26:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5fa2a:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5fa2e:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5fa32:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5fa36:	83 e0 02             	and    $0x2,%eax
 2f5fa39:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fa3c:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5fa40:	66 41 0f 28 c6       	movapd %xmm14,%xmm0
 2f5fa45:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5fa49:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5fa4d:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5fa51:	0f 85 3a 01 00 00    	jne    2f5fb91 <<standard::voice::Voice>::generate_pipeline_samples+0x1121>
 2f5fa57:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fa5b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fa5f:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fa63:	e9 b7 04 00 00       	jmp    2f5ff1f <<standard::voice::Voice>::generate_pipeline_samples+0x14af>
 2f5fa68:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5fa6c:	0f 83 19 18 00 00    	jae    2f6128b <<standard::voice::Voice>::generate_pipeline_samples+0x281b>
 2f5fa72:	48 85 f6             	test   %rsi,%rsi
 2f5fa75:	0f 84 f5 00 00 00    	je     2f5fb70 <<standard::voice::Voice>::generate_pipeline_samples+0x1100>
 2f5fa7b:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5fa82:	00 
 2f5fa83:	f2 0f 58 c4          	addsd  %xmm4,%xmm0
 2f5fa87:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fa8b:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5fa8f:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
 2f5fa94:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f5fa99:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5fa9d:	66 41 0f 28 d6       	movapd %xmm14,%xmm2
 2f5faa2:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5faa7:	66 41 0f 54 d6       	andpd  %xmm14,%xmm2
 2f5faac:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5fab0:	f2 0f 10 3d 98 69 0a 	movsd  -0x2f59668(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f5fab7:	fd 
 2f5fab8:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
 2f5fabc:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fac0:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
 2f5fac4:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f5fac9:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5facd:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5fad2:	89 c1                	mov    %eax,%ecx
 2f5fad4:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5fad7:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5fadc:	89 c1                	mov    %eax,%ecx
 2f5fade:	83 e1 01             	and    $0x1,%ecx
 2f5fae1:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5fae4:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5fae8:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f5faec:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5faf0:	66 44 0f 28 3d f7 6b 	movapd -0x2f59409(%rip),%xmm15        # 66f0 <__abi_tag+0x63f4>
 2f5faf7:	0a fd 
 2f5faf9:	66 41 0f 54 d7       	andpd  %xmm15,%xmm2
 2f5fafe:	f2 0f 10 35 5a 6b 0a 	movsd  -0x2f594a6(%rip),%xmm6        # 6660 <__abi_tag+0x6364>
 2f5fb05:	fd 
 2f5fb06:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
 2f5fb0a:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5fb0e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fb14:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5fb19:	0f 43 ca             	cmovae %edx,%ecx
 2f5fb1c:	48 8d 3d f5 9f 83 ff 	lea    -0x7c600b(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5fb23:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5fb28:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5fb2e:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5fb32:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5fb36:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5fb3a:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5fb3e:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5fb42:	83 e0 02             	and    $0x2,%eax
 2f5fb45:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fb48:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5fb4c:	66 41 0f 28 c6       	movapd %xmm14,%xmm0
 2f5fb51:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5fb55:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5fb59:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5fb5d:	0f 85 d6 00 00 00    	jne    2f5fc39 <<standard::voice::Voice>::generate_pipeline_samples+0x11c9>
 2f5fb63:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fb67:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fb6b:	e9 03 03 00 00       	jmp    2f5fe73 <<standard::voice::Voice>::generate_pipeline_samples+0x1403>
 2f5fb70:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fb74:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fb78:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fb7c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fb80:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fb84:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5fb88:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fb8c:	e9 a1 03 00 00       	jmp    2f5ff32 <<standard::voice::Voice>::generate_pipeline_samples+0x14c2>
 2f5fb91:	f2 0f 10 8d e0 01 00 	movsd  0x1e0(%rbp),%xmm1
 2f5fb98:	00 
 2f5fb99:	f2 0f 59 cf          	mulsd  %xmm7,%xmm1
 2f5fb9d:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fba1:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5fba5:	66 41 0f 28 df       	movapd %xmm15,%xmm3
 2f5fbaa:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5fbae:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5fbb3:	89 c1                	mov    %eax,%ecx
 2f5fbb5:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fbb8:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5fbbd:	89 c1                	mov    %eax,%ecx
 2f5fbbf:	83 e1 01             	and    $0x1,%ecx
 2f5fbc2:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5fbc5:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5fbc9:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5fbcd:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5fbd1:	66 41 0f 54 da       	andpd  %xmm10,%xmm3
 2f5fbd6:	f2 41 0f 59 dd       	mulsd  %xmm13,%xmm3
 2f5fbdb:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5fbdf:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fbe5:	0f 43 ca             	cmovae %edx,%ecx
 2f5fbe8:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fbec:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5fbf1:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5fbf7:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5fbfb:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5fbff:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5fc03:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5fc07:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fc0b:	83 e0 02             	and    $0x2,%eax
 2f5fc0e:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fc11:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5fc15:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5fc1a:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5fc1e:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5fc22:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5fc26:	0f 85 dc 00 00 00    	jne    2f5fd08 <<standard::voice::Voice>::generate_pipeline_samples+0x1298>
 2f5fc2c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fc30:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fc34:	e9 e6 02 00 00       	jmp    2f5ff1f <<standard::voice::Voice>::generate_pipeline_samples+0x14af>
 2f5fc39:	f2 0f 10 8d e0 01 00 	movsd  0x1e0(%rbp),%xmm1
 2f5fc40:	00 
 2f5fc41:	f2 0f 58 cc          	addsd  %xmm4,%xmm1
 2f5fc45:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fc49:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5fc4d:	f2 0f c2 ea 01       	cmpltsd %xmm2,%xmm5
 2f5fc52:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5fc57:	f2 0f 58 e9          	addsd  %xmm1,%xmm5
 2f5fc5b:	66 41 0f 28 de       	movapd %xmm14,%xmm3
 2f5fc60:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
 2f5fc65:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f5fc6a:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f5fc6e:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f5fc72:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fc76:	f2 0f 5f cd          	maxsd  %xmm5,%xmm1
 2f5fc7a:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f5fc7f:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
 2f5fc83:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5fc88:	89 c1                	mov    %eax,%ecx
 2f5fc8a:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fc8d:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5fc92:	89 c1                	mov    %eax,%ecx
 2f5fc94:	83 e1 01             	and    $0x1,%ecx
 2f5fc97:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5fc9a:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5fc9e:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5fca2:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fca6:	66 41 0f 54 df       	andpd  %xmm15,%xmm3
 2f5fcab:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5fcaf:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5fcb3:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fcb9:	0f 43 ca             	cmovae %edx,%ecx
 2f5fcbc:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5fcc1:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5fcc7:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f5fccb:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5fcce:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5fcd2:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5fcd6:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f5fcda:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fcde:	83 e0 02             	and    $0x2,%eax
 2f5fce1:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5fce4:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5fce8:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5fced:	f2 0f 5c cd          	subsd  %xmm5,%xmm1
 2f5fcf1:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5fcf5:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5fcf9:	0f 85 ad 00 00 00    	jne    2f5fdac <<standard::voice::Voice>::generate_pipeline_samples+0x133c>
 2f5fcff:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fd03:	e9 6b 01 00 00       	jmp    2f5fe73 <<standard::voice::Voice>::generate_pipeline_samples+0x1403>
 2f5fd08:	f2 0f 10 95 e8 01 00 	movsd  0x1e8(%rbp),%xmm2
 2f5fd0f:	00 
 2f5fd10:	f2 0f 59 d7          	mulsd  %xmm7,%xmm2
 2f5fd14:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fd18:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f5fd1c:	66 41 0f 28 e7       	movapd %xmm15,%xmm4
 2f5fd21:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f5fd25:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5fd2a:	89 c1                	mov    %eax,%ecx
 2f5fd2c:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fd2f:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5fd34:	89 c1                	mov    %eax,%ecx
 2f5fd36:	83 e1 01             	and    $0x1,%ecx
 2f5fd39:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fd3c:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5fd40:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f5fd44:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5fd48:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f5fd4d:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f5fd52:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5fd56:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fd5c:	0f 43 ca             	cmovae %edx,%ecx
 2f5fd5f:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fd63:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5fd68:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5fd6e:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f5fd72:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5fd76:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5fd7a:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5fd7e:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5fd82:	83 e0 02             	and    $0x2,%eax
 2f5fd85:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5fd88:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5fd8c:	66 41 0f 28 d6       	movapd %xmm14,%xmm2
 2f5fd91:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5fd95:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5fd99:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5fd9d:	0f 85 e1 00 00 00    	jne    2f5fe84 <<standard::voice::Voice>::generate_pipeline_samples+0x1414>
 2f5fda3:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fda7:	e9 73 01 00 00       	jmp    2f5ff1f <<standard::voice::Voice>::generate_pipeline_samples+0x14af>
 2f5fdac:	f2 0f 10 95 e8 01 00 	movsd  0x1e8(%rbp),%xmm2
 2f5fdb3:	00 
 2f5fdb4:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
 2f5fdb8:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fdbc:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5fdc0:	f2 0f c2 f3 01       	cmpltsd %xmm3,%xmm6
 2f5fdc5:	66 41 0f 54 f6       	andpd  %xmm14,%xmm6
 2f5fdca:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5fdce:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f5fdd3:	f2 0f c2 ea 02       	cmplesd %xmm2,%xmm5
 2f5fdd8:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5fddd:	f2 0f 5c f5          	subsd  %xmm5,%xmm6
 2f5fde1:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5fde5:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fde9:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5fded:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5fdf2:	f2 0f 5d ea          	minsd  %xmm2,%xmm5
 2f5fdf6:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5fdfb:	89 c1                	mov    %eax,%ecx
 2f5fdfd:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5fe00:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5fe05:	89 c1                	mov    %eax,%ecx
 2f5fe07:	83 e1 01             	and    $0x1,%ecx
 2f5fe0a:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5fe0d:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5fe11:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f5fe15:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5fe19:	66 41 0f 54 ef       	andpd  %xmm15,%xmm5
 2f5fe1e:	f2 0f 59 2d 3a 68 0a 	mulsd  -0x2f597c6(%rip),%xmm5        # 6660 <__abi_tag+0x6364>
 2f5fe25:	fd 
 2f5fe26:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5fe2a:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fe30:	0f 43 ca             	cmovae %edx,%ecx
 2f5fe33:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5fe38:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5fe3e:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5fe42:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5fe46:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5fe4a:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f5fe4e:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5fe52:	83 e0 02             	and    $0x2,%eax
 2f5fe55:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5fe58:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5fe5c:	66 41 0f 28 d6       	movapd %xmm14,%xmm2
 2f5fe61:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5fe65:	f2 0f 59 d5          	mulsd  %xmm5,%xmm2
 2f5fe69:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5fe6d:	0f 85 d6 03 00 00    	jne    2f60249 <<standard::voice::Voice>::generate_pipeline_samples+0x17d9>
 2f5fe73:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fe77:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5fe7b:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fe7f:	e9 a8 00 00 00       	jmp    2f5ff2c <<standard::voice::Voice>::generate_pipeline_samples+0x14bc>
 2f5fe84:	f2 0f 10 9d f0 01 00 	movsd  0x1f0(%rbp),%xmm3
 2f5fe8b:	00 
 2f5fe8c:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
 2f5fe90:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5fe94:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f5fe98:	66 41 0f 28 ef       	movapd %xmm15,%xmm5
 2f5fe9d:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f5fea1:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5fea6:	89 c1                	mov    %eax,%ecx
 2f5fea8:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5feab:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5feb0:	89 c1                	mov    %eax,%ecx
 2f5feb2:	83 e1 01             	and    $0x1,%ecx
 2f5feb5:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5feb8:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5febc:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
 2f5fec0:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f5fec4:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f5fec9:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f5fece:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5fed2:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fed8:	0f 43 ca             	cmovae %edx,%ecx
 2f5fedb:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fedf:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f5fee4:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5feea:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f5feee:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5fef2:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5fef6:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5fefa:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5fefe:	83 e0 02             	and    $0x2,%eax
 2f5ff01:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5ff04:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5ff08:	66 41 0f 28 de       	movapd %xmm14,%xmm3
 2f5ff0d:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5ff11:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5ff15:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ff19:	0f 85 04 04 00 00    	jne    2f60323 <<standard::voice::Voice>::generate_pipeline_samples+0x18b3>
 2f5ff1f:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5ff23:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5ff27:	66 45 0f 28 d7       	movapd %xmm15,%xmm10
 2f5ff2c:	66 44 0f 28 3c 24    	movapd (%rsp),%xmm15
 2f5ff32:	f2 0f 11 84 24 50 01 	movsd  %xmm0,0x150(%rsp)
 2f5ff39:	00 00 
 2f5ff3b:	f2 0f 11 8c 24 58 01 	movsd  %xmm1,0x158(%rsp)
 2f5ff42:	00 00 
 2f5ff44:	f2 0f 11 94 24 60 01 	movsd  %xmm2,0x160(%rsp)
 2f5ff4b:	00 00 
 2f5ff4d:	f2 0f 11 9c 24 68 01 	movsd  %xmm3,0x168(%rsp)
 2f5ff54:	00 00 
 2f5ff56:	f2 0f 11 ac 24 70 01 	movsd  %xmm5,0x170(%rsp)
 2f5ff5d:	00 00 
 2f5ff5f:	f2 0f 11 b4 24 78 01 	movsd  %xmm6,0x178(%rsp)
 2f5ff66:	00 00 
 2f5ff68:	f2 0f 11 bc 24 80 01 	movsd  %xmm7,0x180(%rsp)
 2f5ff6f:	00 00 
 2f5ff71:	48 89 b4 24 88 01 00 	mov    %rsi,0x188(%rsp)
 2f5ff78:	00 
 2f5ff79:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5ff80:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ff84:	0f 83 9a 12 00 00    	jae    2f61224 <<standard::voice::Voice>::generate_pipeline_samples+0x27b4>
 2f5ff8a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f5ff90:	48 85 f6             	test   %rsi,%rsi
 2f5ff93:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
 2f5ff98:	0f 84 62 01 00 00    	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f5ff9e:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5ffa5:	00 
 2f5ffa6:	f2 0f 58 85 18 03 00 	addsd  0x318(%rbp),%xmm0
 2f5ffad:	00 
 2f5ffae:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5ffb3:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ffb8:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5ffbd:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ffc1:	f2 0f 11 85 d8 01 00 	movsd  %xmm0,0x1d8(%rbp)
 2f5ffc8:	00 
 2f5ffc9:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5ffcd:	0f 84 2d 01 00 00    	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f5ffd3:	f2 0f 10 85 e0 01 00 	movsd  0x1e0(%rbp),%xmm0
 2f5ffda:	00 
 2f5ffdb:	f2 0f 58 85 20 03 00 	addsd  0x320(%rbp),%xmm0
 2f5ffe2:	00 
 2f5ffe3:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f5ffe8:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ffed:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f5fff2:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5fff6:	f2 0f 11 85 e0 01 00 	movsd  %xmm0,0x1e0(%rbp)
 2f5fffd:	00 
 2f5fffe:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60002:	0f 84 f8 00 00 00    	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f60008:	f2 0f 10 85 e8 01 00 	movsd  0x1e8(%rbp),%xmm0
 2f6000f:	00 
 2f60010:	f2 0f 58 85 28 03 00 	addsd  0x328(%rbp),%xmm0
 2f60017:	00 
 2f60018:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f6001d:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60022:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f60027:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6002b:	f2 0f 11 85 e8 01 00 	movsd  %xmm0,0x1e8(%rbp)
 2f60032:	00 
 2f60033:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60037:	0f 84 c3 00 00 00    	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f6003d:	f2 0f 10 85 f0 01 00 	movsd  0x1f0(%rbp),%xmm0
 2f60044:	00 
 2f60045:	f2 0f 58 85 30 03 00 	addsd  0x330(%rbp),%xmm0
 2f6004c:	00 
 2f6004d:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f60052:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60057:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f6005c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60060:	f2 0f 11 85 f0 01 00 	movsd  %xmm0,0x1f0(%rbp)
 2f60067:	00 
 2f60068:	48 83 fe 04          	cmp    $0x4,%rsi
 2f6006c:	0f 84 8e 00 00 00    	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f60072:	f2 0f 10 85 f8 01 00 	movsd  0x1f8(%rbp),%xmm0
 2f60079:	00 
 2f6007a:	f2 0f 58 85 38 03 00 	addsd  0x338(%rbp),%xmm0
 2f60081:	00 
 2f60082:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f60087:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f6008c:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f60091:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60095:	f2 0f 11 85 f8 01 00 	movsd  %xmm0,0x1f8(%rbp)
 2f6009c:	00 
 2f6009d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f600a1:	74 5d                	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f600a3:	f2 0f 10 85 00 02 00 	movsd  0x200(%rbp),%xmm0
 2f600aa:	00 
 2f600ab:	f2 0f 58 85 40 03 00 	addsd  0x340(%rbp),%xmm0
 2f600b2:	00 
 2f600b3:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f600b8:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f600bd:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f600c2:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f600c6:	f2 0f 11 85 00 02 00 	movsd  %xmm0,0x200(%rbp)
 2f600cd:	00 
 2f600ce:	48 83 fe 06          	cmp    $0x6,%rsi
 2f600d2:	74 2c                	je     2f60100 <<standard::voice::Voice>::generate_pipeline_samples+0x1690>
 2f600d4:	f2 0f 10 85 08 02 00 	movsd  0x208(%rbp),%xmm0
 2f600db:	00 
 2f600dc:	f2 0f 58 85 48 03 00 	addsd  0x348(%rbp),%xmm0
 2f600e3:	00 
 2f600e4:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f600e9:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f600ee:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f600f3:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f600f7:	f2 0f 11 85 08 02 00 	movsd  %xmm0,0x208(%rbp)
 2f600fe:	00 
 2f600ff:	90                   	nop
 2f60100:	66 45 0f 2e fd       	ucomisd %xmm13,%xmm15
 2f60105:	f2 0f 10 84 24 50 01 	movsd  0x150(%rsp),%xmm0
 2f6010c:	00 00 
 2f6010e:	f2 42 0f 59 84 d4 38 	mulsd  0x138(%rsp,%r10,8),%xmm0
 2f60115:	01 00 00 
 2f60118:	f2 0f 11 84 dc 80 02 	movsd  %xmm0,0x280(%rsp,%rbx,8)
 2f6011f:	00 00 
 2f60121:	75 06                	jne    2f60129 <<standard::voice::Voice>::generate_pipeline_samples+0x16b9>
 2f60123:	0f 8b 2a f4 ff ff    	jnp    2f5f553 <<standard::voice::Voice>::generate_pipeline_samples+0xae3>
 2f60129:	48 8b b4 24 88 01 00 	mov    0x188(%rsp),%rsi
 2f60130:	00 
 2f60131:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60135:	0f 83 fd 10 00 00    	jae    2f61238 <<standard::voice::Voice>::generate_pipeline_samples+0x27c8>
 2f6013b:	49 39 f4             	cmp    %rsi,%r12
 2f6013e:	49 0f 42 f4          	cmovb  %r12,%rsi
 2f60142:	48 85 f6             	test   %rsi,%rsi
 2f60145:	0f 84 e5 f3 ff ff    	je     2f5f530 <<standard::voice::Voice>::generate_pipeline_samples+0xac0>
 2f6014b:	66 41 0f 10 0b       	movupd (%r11),%xmm1
 2f60150:	f2 0f 10 84 24 50 01 	movsd  0x150(%rsp),%xmm0
 2f60157:	00 00 
 2f60159:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f6015d:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f60161:	66 41 0f 58 c4       	addpd  %xmm12,%xmm0
 2f60166:	48 83 fe 01          	cmp    $0x1,%rsi
 2f6016a:	0f 84 c4 f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f60170:	66 41 0f 10 48 10    	movupd 0x10(%r8),%xmm1
 2f60176:	f2 0f 10 94 24 58 01 	movsd  0x158(%rsp),%xmm2
 2f6017d:	00 00 
 2f6017f:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60183:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60187:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f6018b:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6018f:	0f 84 9f f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f60195:	66 41 0f 10 48 20    	movupd 0x20(%r8),%xmm1
 2f6019b:	f2 0f 10 94 24 60 01 	movsd  0x160(%rsp),%xmm2
 2f601a2:	00 00 
 2f601a4:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f601a8:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f601ac:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f601b0:	48 83 fe 03          	cmp    $0x3,%rsi
 2f601b4:	0f 84 7a f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f601ba:	66 41 0f 10 48 30    	movupd 0x30(%r8),%xmm1
 2f601c0:	f2 0f 10 94 24 68 01 	movsd  0x168(%rsp),%xmm2
 2f601c7:	00 00 
 2f601c9:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f601cd:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f601d1:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f601d5:	48 83 fe 04          	cmp    $0x4,%rsi
 2f601d9:	0f 84 55 f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f601df:	66 41 0f 10 48 40    	movupd 0x40(%r8),%xmm1
 2f601e5:	f2 0f 10 94 24 70 01 	movsd  0x170(%rsp),%xmm2
 2f601ec:	00 00 
 2f601ee:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f601f2:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f601f6:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f601fa:	48 83 fe 05          	cmp    $0x5,%rsi
 2f601fe:	0f 84 30 f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f60204:	66 41 0f 10 48 50    	movupd 0x50(%r8),%xmm1
 2f6020a:	f2 0f 10 94 24 78 01 	movsd  0x178(%rsp),%xmm2
 2f60211:	00 00 
 2f60213:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60217:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f6021b:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f6021f:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60223:	0f 84 0b f3 ff ff    	je     2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f60229:	66 41 0f 10 48 60    	movupd 0x60(%r8),%xmm1
 2f6022f:	f2 0f 10 94 24 80 01 	movsd  0x180(%rsp),%xmm2
 2f60236:	00 00 
 2f60238:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f6023c:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60240:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f60244:	e9 eb f2 ff ff       	jmp    2f5f534 <<standard::voice::Voice>::generate_pipeline_samples+0xac4>
 2f60249:	f2 0f 10 9d f0 01 00 	movsd  0x1f0(%rbp),%xmm3
 2f60250:	00 
 2f60251:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f60255:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60259:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f6025d:	f2 0f c2 fd 01       	cmpltsd %xmm5,%xmm7
 2f60262:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f60267:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f6026b:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f60270:	f2 0f c2 f3 02       	cmplesd %xmm3,%xmm6
 2f60275:	66 41 0f 54 f6       	andpd  %xmm14,%xmm6
 2f6027a:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f6027e:	f2 0f 59 3d ca 61 0a 	mulsd  -0x2f59e36(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f60285:	fd 
 2f60286:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6028a:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f6028e:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f60293:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f60297:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f6029c:	89 c1                	mov    %eax,%ecx
 2f6029e:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f602a1:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f602a6:	89 c1                	mov    %eax,%ecx
 2f602a8:	83 e1 01             	and    $0x1,%ecx
 2f602ab:	0f 57 db             	xorps  %xmm3,%xmm3
 2f602ae:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f602b2:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f602b6:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f602ba:	66 41 0f 54 f7       	andpd  %xmm15,%xmm6
 2f602bf:	f2 0f 59 35 99 63 0a 	mulsd  -0x2f59c67(%rip),%xmm6        # 6660 <__abi_tag+0x6364>
 2f602c6:	fd 
 2f602c7:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f602cb:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f602d1:	0f 43 ca             	cmovae %edx,%ecx
 2f602d4:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f602d9:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f602df:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
 2f602e3:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f602e8:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f602ed:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f602f1:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f602f5:	83 e0 02             	and    $0x2,%eax
 2f602f8:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f602fb:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f602ff:	66 41 0f 28 de       	movapd %xmm14,%xmm3
 2f60304:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f60308:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f6030c:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60310:	0f 85 b7 00 00 00    	jne    2f603cd <<standard::voice::Voice>::generate_pipeline_samples+0x195d>
 2f60316:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6031a:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6031e:	e9 c8 04 00 00       	jmp    2f607eb <<standard::voice::Voice>::generate_pipeline_samples+0x1d7b>
 2f60323:	f2 0f 10 ad f8 01 00 	movsd  0x1f8(%rbp),%xmm5
 2f6032a:	00 
 2f6032b:	f2 0f 59 2d 1d 61 0a 	mulsd  -0x2f59ee3(%rip),%xmm5        # 6450 <__abi_tag+0x6154>
 2f60332:	fd 
 2f60333:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f60337:	f2 0f 5f e5          	maxsd  %xmm5,%xmm4
 2f6033b:	66 41 0f 28 f7       	movapd %xmm15,%xmm6
 2f60340:	f2 0f 5d f4          	minsd  %xmm4,%xmm6
 2f60344:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f60349:	89 c1                	mov    %eax,%ecx
 2f6034b:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6034e:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f60353:	89 c1                	mov    %eax,%ecx
 2f60355:	83 e1 01             	and    $0x1,%ecx
 2f60358:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f6035b:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f6035f:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f60363:	f2 0f 58 e6          	addsd  %xmm6,%xmm4
 2f60367:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f6036c:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f60371:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f60375:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6037b:	0f 43 ca             	cmovae %edx,%ecx
 2f6037e:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60382:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f60387:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f6038d:	f2 0f 5c fd          	subsd  %xmm5,%xmm7
 2f60391:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f60396:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
 2f6039b:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
 2f6039f:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f603a3:	83 e0 02             	and    $0x2,%eax
 2f603a6:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f603a9:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f603ad:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f603b2:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f603b6:	f2 0f 59 ec          	mulsd  %xmm4,%xmm5
 2f603ba:	48 83 fe 05          	cmp    $0x5,%rsi
 2f603be:	0f 85 ec 00 00 00    	jne    2f604b0 <<standard::voice::Voice>::generate_pipeline_samples+0x1a40>
 2f603c4:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f603c8:	e9 34 02 00 00       	jmp    2f60601 <<standard::voice::Voice>::generate_pipeline_samples+0x1b91>
 2f603cd:	f2 0f 10 ad f8 01 00 	movsd  0x1f8(%rbp),%xmm5
 2f603d4:	00 
 2f603d5:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f603d9:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f603dd:	66 44 0f 28 c5       	movapd %xmm5,%xmm8
 2f603e2:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f603e8:	66 45 0f 54 c6       	andpd  %xmm14,%xmm8
 2f603ed:	f2 44 0f 58 c5       	addsd  %xmm5,%xmm8
 2f603f2:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f603f7:	f2 0f c2 fd 02       	cmplesd %xmm5,%xmm7
 2f603fc:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f60401:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f60406:	f2 44 0f 59 05 41 60 	mulsd  -0x2f59fbf(%rip),%xmm8        # 6450 <__abi_tag+0x6154>
 2f6040d:	0a fd 
 2f6040f:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60413:	f2 41 0f 5f e8       	maxsd  %xmm8,%xmm5
 2f60418:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
 2f6041d:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f60421:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f60426:	89 c1                	mov    %eax,%ecx
 2f60428:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6042b:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f60430:	89 c1                	mov    %eax,%ecx
 2f60432:	83 e1 01             	and    $0x1,%ecx
 2f60435:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f60438:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f6043c:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f60441:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f60445:	66 41 0f 54 ff       	andpd  %xmm15,%xmm7
 2f6044a:	f2 0f 59 3d 0e 62 0a 	mulsd  -0x2f59df2(%rip),%xmm7        # 6660 <__abi_tag+0x6364>
 2f60451:	fd 
 2f60452:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f60456:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6045c:	0f 43 ca             	cmovae %edx,%ecx
 2f6045f:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f60464:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f6046b:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
 2f60470:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f60475:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f6047a:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f6047f:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f60483:	83 e0 02             	and    $0x2,%eax
 2f60486:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6048a:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f6048f:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f60494:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f60499:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f6049d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f604a1:	0f 85 68 01 00 00    	jne    2f6060f <<standard::voice::Voice>::generate_pipeline_samples+0x1b9f>
 2f604a7:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f604ab:	e9 32 03 00 00       	jmp    2f607e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f604b0:	f2 0f 10 b5 00 02 00 	movsd  0x200(%rbp),%xmm6
 2f604b7:	00 
 2f604b8:	f2 0f 59 35 90 5f 0a 	mulsd  -0x2f5a070(%rip),%xmm6        # 6450 <__abi_tag+0x6154>
 2f604bf:	fd 
 2f604c0:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f604c4:	f2 0f 5f e6          	maxsd  %xmm6,%xmm4
 2f604c8:	66 41 0f 28 ff       	movapd %xmm15,%xmm7
 2f604cd:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
 2f604d1:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f604d6:	89 c1                	mov    %eax,%ecx
 2f604d8:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f604db:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f604e0:	89 c1                	mov    %eax,%ecx
 2f604e2:	83 e1 01             	and    $0x1,%ecx
 2f604e5:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f604e8:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f604ec:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f604f0:	f2 0f 58 e7          	addsd  %xmm7,%xmm4
 2f604f4:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f604f9:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f604fe:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f60502:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60508:	0f 43 ca             	cmovae %edx,%ecx
 2f6050b:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6050f:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f60514:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f6051b:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f60520:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f60525:	f2 41 0f 5c e1       	subsd  %xmm9,%xmm4
 2f6052a:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f6052f:	f2 0f 58 e6          	addsd  %xmm6,%xmm4
 2f60533:	83 e0 02             	and    $0x2,%eax
 2f60536:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6053a:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f6053f:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f60544:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f60549:	f2 0f 59 f4          	mulsd  %xmm4,%xmm6
 2f6054d:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60551:	0f 84 a1 00 00 00    	je     2f605f8 <<standard::voice::Voice>::generate_pipeline_samples+0x1b88>
 2f60557:	f2 0f 10 bd 08 02 00 	movsd  0x208(%rbp),%xmm7
 2f6055e:	00 
 2f6055f:	f2 0f 59 3d e9 5e 0a 	mulsd  -0x2f5a117(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f60566:	fd 
 2f60567:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6056b:	f2 0f 5f e7          	maxsd  %xmm7,%xmm4
 2f6056f:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f60574:	f2 44 0f 5d c4       	minsd  %xmm4,%xmm8
 2f60579:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f6057e:	89 c1                	mov    %eax,%ecx
 2f60580:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f60583:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f60588:	89 c1                	mov    %eax,%ecx
 2f6058a:	83 e1 01             	and    $0x1,%ecx
 2f6058d:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f60591:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f60596:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f6059a:	f2 41 0f 58 e0       	addsd  %xmm8,%xmm4
 2f6059f:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f605a4:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f605a9:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f605ad:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f605b3:	0f 43 ca             	cmovae %edx,%ecx
 2f605b6:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f605bb:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f605c2:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f605c7:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f605cb:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f605d0:	f2 41 0f 5c e1       	subsd  %xmm9,%xmm4
 2f605d5:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f605da:	83 e0 02             	and    $0x2,%eax
 2f605dd:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f605e1:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f605e6:	f2 0f 58 e7          	addsd  %xmm7,%xmm4
 2f605ea:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f605ef:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f605f4:	f2 0f 59 fc          	mulsd  %xmm4,%xmm7
 2f605f8:	f2 44 0f 10 0d 0f 5f 	movsd  -0x2f5a0f1(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f605ff:	0a fd 
 2f60601:	f2 44 0f 10 05 2e 5e 	movsd  -0x2f5a1d2(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f60608:	0a fd 
 2f6060a:	e9 18 f9 ff ff       	jmp    2f5ff27 <<standard::voice::Voice>::generate_pipeline_samples+0x14b7>
 2f6060f:	f2 0f 10 b5 00 02 00 	movsd  0x200(%rbp),%xmm6
 2f60616:	00 
 2f60617:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f6061b:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6061f:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f60624:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f6062a:	66 45 0f 54 ce       	andpd  %xmm14,%xmm9
 2f6062f:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f60634:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f60639:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f6063f:	66 45 0f 54 c6       	andpd  %xmm14,%xmm8
 2f60644:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f60649:	f2 44 0f 59 0d fe 5d 	mulsd  -0x2f5a202(%rip),%xmm9        # 6450 <__abi_tag+0x6154>
 2f60650:	0a fd 
 2f60652:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60656:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f6065b:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f60660:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f60665:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f6066a:	89 c1                	mov    %eax,%ecx
 2f6066c:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f60670:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f60675:	89 c1                	mov    %eax,%ecx
 2f60677:	83 e1 01             	and    $0x1,%ecx
 2f6067a:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f6067d:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f60681:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f60686:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f6068b:	66 45 0f 54 c7       	andpd  %xmm15,%xmm8
 2f60690:	f2 44 0f 59 05 c7 5f 	mulsd  -0x2f5a039(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f60697:	0a fd 
 2f60699:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f6069e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f606a4:	0f 43 ca             	cmovae %edx,%ecx
 2f606a7:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f606ac:	f2 44 0f 10 4c cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm9
 2f606b3:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f606b8:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f606bd:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f606c2:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f606c7:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f606cc:	83 e0 02             	and    $0x2,%eax
 2f606cf:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f606d3:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f606d8:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f606dd:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f606e2:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f606e7:	48 83 fe 06          	cmp    $0x6,%rsi
 2f606eb:	75 20                	jne    2f6070d <<standard::voice::Voice>::generate_pipeline_samples+0x1c9d>
 2f606ed:	f2 44 0f 10 0d 1a 5e 	movsd  -0x2f5a1e6(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f606f4:	0a fd 
 2f606f6:	f2 44 0f 10 05 39 5d 	movsd  -0x2f5a2c7(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f606fd:	0a fd 
 2f606ff:	f2 44 0f 10 15 60 5d 	movsd  -0x2f5a2a0(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f60706:	0a fd 
 2f60708:	e9 1f f8 ff ff       	jmp    2f5ff2c <<standard::voice::Voice>::generate_pipeline_samples+0x14bc>
 2f6070d:	f2 0f 58 a5 08 02 00 	addsd  0x208(%rbp),%xmm4
 2f60714:	00 
 2f60715:	66 0f 28 fc          	movapd %xmm4,%xmm7
 2f60719:	f2 41 0f c2 fd 01    	cmpltsd %xmm13,%xmm7
 2f6071f:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f60724:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f60728:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f6072d:	f2 44 0f c2 c4 02    	cmplesd %xmm4,%xmm8
 2f60733:	66 45 0f 54 c6       	andpd  %xmm14,%xmm8
 2f60738:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f6073d:	f2 0f 59 3d 0b 5d 0a 	mulsd  -0x2f5a2f5(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f60744:	fd 
 2f60745:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f60749:	f2 0f 5f e7          	maxsd  %xmm7,%xmm4
 2f6074d:	f2 44 0f 10 15 12 5d 	movsd  -0x2f5a2ee(%rip),%xmm10        # 6468 <__abi_tag+0x616c>
 2f60754:	0a fd 
 2f60756:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f6075b:	f2 44 0f 5d c4       	minsd  %xmm4,%xmm8
 2f60760:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f60765:	89 c1                	mov    %eax,%ecx
 2f60767:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6076a:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f6076f:	89 c1                	mov    %eax,%ecx
 2f60771:	83 e1 01             	and    $0x1,%ecx
 2f60774:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f60778:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f6077d:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f60781:	f2 41 0f 58 e0       	addsd  %xmm8,%xmm4
 2f60786:	66 41 0f 54 e7       	andpd  %xmm15,%xmm4
 2f6078b:	f2 0f 59 25 cd 5e 0a 	mulsd  -0x2f5a133(%rip),%xmm4        # 6660 <__abi_tag+0x6364>
 2f60792:	fd 
 2f60793:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f60797:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6079d:	0f 43 ca             	cmovae %edx,%ecx
 2f607a0:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f607a5:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f607ac:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f607b1:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f607b5:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f607ba:	f2 41 0f 5c e1       	subsd  %xmm9,%xmm4
 2f607bf:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f607c4:	83 e0 02             	and    $0x2,%eax
 2f607c7:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f607cb:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f607d0:	f2 0f 58 e7          	addsd  %xmm7,%xmm4
 2f607d4:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f607d9:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f607de:	f2 0f 59 fc          	mulsd  %xmm4,%xmm7
 2f607e2:	f2 44 0f 10 0d 25 5d 	movsd  -0x2f5a2db(%rip),%xmm9        # 6510 <__abi_tag+0x6214>
 2f607e9:	0a fd 
 2f607eb:	f2 44 0f 10 05 44 5c 	movsd  -0x2f5a3bc(%rip),%xmm8        # 6438 <__abi_tag+0x613c>
 2f607f2:	0a fd 
 2f607f4:	e9 33 f7 ff ff       	jmp    2f5ff2c <<standard::voice::Voice>::generate_pipeline_samples+0x14bc>
 2f607f9:	48 8d 84 24 80 02 00 	lea    0x280(%rsp),%rax
 2f60800:	00 
 2f60801:	4a 8d 0c fd f8 ff ff 	lea    -0x8(,%r15,8),%rcx
 2f60808:	ff 
 2f60809:	48 83 f9 18          	cmp    $0x18,%rcx
 2f6080d:	4a 8d 8c fc 80 02 00 	lea    0x280(%rsp,%r15,8),%rcx
 2f60814:	00 
 2f60815:	72 59                	jb     2f60870 <<standard::voice::Voice>::generate_pipeline_samples+0x1e00>
 2f60817:	31 c0                	xor    %eax,%eax
 2f60819:	48 8b 94 24 f0 00 00 	mov    0xf0(%rsp),%rdx
 2f60820:	00 
 2f60821:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60828:	0f 1f 84 00 00 00 00 
 2f6082f:	00 
 2f60830:	66 0f 10 84 c4 90 02 	movupd 0x290(%rsp,%rax,8),%xmm0
 2f60837:	00 00 
 2f60839:	66 44 0f 11 a4 c4 80 	movupd %xmm12,0x280(%rsp,%rax,8)
 2f60840:	02 00 00 
 2f60843:	66 44 0f 11 a4 c4 90 	movupd %xmm12,0x290(%rsp,%rax,8)
 2f6084a:	02 00 00 
 2f6084d:	48 83 c0 04          	add    $0x4,%rax
 2f60851:	48 39 c2             	cmp    %rax,%rdx
 2f60854:	75 da                	jne    2f60830 <<standard::voice::Voice>::generate_pipeline_samples+0x1dc0>
 2f60856:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
 2f6085d:	00 
 2f6085e:	48 39 94 24 f8 00 00 	cmp    %rdx,0xf8(%rsp)
 2f60865:	00 
 2f60866:	75 08                	jne    2f60870 <<standard::voice::Voice>::generate_pipeline_samples+0x1e00>
 2f60868:	66 0f 15 c0          	unpckhpd %xmm0,%xmm0
 2f6086c:	eb 16                	jmp    2f60884 <<standard::voice::Voice>::generate_pipeline_samples+0x1e14>
 2f6086e:	66 90                	xchg   %ax,%ax
 2f60870:	f2 0f 10 00          	movsd  (%rax),%xmm0
 2f60874:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
 2f6087b:	48 83 c0 08          	add    $0x8,%rax
 2f6087f:	48 39 c8             	cmp    %rcx,%rax
 2f60882:	75 ec                	jne    2f60870 <<standard::voice::Voice>::generate_pipeline_samples+0x1e00>
 2f60884:	f2 41 0f 11 45 10    	movsd  %xmm0,0x10(%r13)
 2f6088a:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f60891:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60898:	0f 1f 84 00 00 00 00 
 2f6089f:	00 
 2f608a0:	4c 3b 7c 24 30       	cmp    0x30(%rsp),%r15
 2f608a5:	0f 83 d5 e7 ff ff    	jae    2f5f080 <<standard::voice::Voice>::generate_pipeline_samples+0x610>
 2f608ab:	41 c6 45 27 00       	movb   $0x0,0x27(%r13)
 2f608b0:	e9 cb e7 ff ff       	jmp    2f5f080 <<standard::voice::Voice>::generate_pipeline_samples+0x610>
 2f608b5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f608bc:	00 00 00 00 
 2f608c0:	80 bd e5 0d 00 00 00 	cmpb   $0x0,0xde5(%rbp)
 2f608c7:	0f 84 6a 08 00 00    	je     2f61137 <<standard::voice::Voice>::generate_pipeline_samples+0x26c7>
 2f608cd:	31 db                	xor    %ebx,%ebx
 2f608cf:	66 44 0f 28 05 18 5e 	movapd -0x2f5a1e8(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f608d6:	0a fd 
 2f608d8:	f2 44 0f 10 0d c7 5d 	movsd  -0x2f5a239(%rip),%xmm9        # 66a8 <__abi_tag+0x63ac>
 2f608df:	0a fd 
 2f608e1:	f2 44 0f 10 15 06 5c 	movsd  -0x2f5a3fa(%rip),%xmm10        # 64f0 <__abi_tag+0x61f4>
 2f608e8:	0a fd 
 2f608ea:	66 44 0f 28 35 4d 5e 	movapd -0x2f5a1b3(%rip),%xmm14        # 6740 <__abi_tag+0x6444>
 2f608f1:	0a fd 
 2f608f3:	4c 8b 74 24 28       	mov    0x28(%rsp),%r14
 2f608f8:	eb 31                	jmp    2f6092b <<standard::voice::Voice>::generate_pipeline_samples+0x1ebb>
 2f608fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f60900:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
 2f60907:	00 
 2f60908:	66 41 0f 28 cf       	movapd %xmm15,%xmm1
 2f6090d:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
 2f60912:	48 ff c3             	inc    %rbx
 2f60915:	4d 89 ee             	mov    %r13,%r14
 2f60918:	66 41 0f 11 4d 00    	movupd %xmm1,0x0(%r13)
 2f6091e:	49 83 c6 10          	add    $0x10,%r14
 2f60922:	49 39 ce             	cmp    %rcx,%r14
 2f60925:	0f 84 d5 e2 ff ff    	je     2f5ec00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f6092b:	48 83 fb 20          	cmp    $0x20,%rbx
 2f6092f:	0f 84 96 09 00 00    	je     2f612cb <<standard::voice::Voice>::generate_pipeline_samples+0x285b>
 2f60935:	f2 0f 10 84 dc 80 04 	movsd  0x480(%rsp,%rbx,8),%xmm0
 2f6093c:	00 00 
 2f6093e:	66 0f 2e 85 c8 0d 00 	ucomisd 0xdc8(%rbp),%xmm0
 2f60945:	00 
 2f60946:	75 02                	jne    2f6094a <<standard::voice::Voice>::generate_pipeline_samples+0x1eda>
 2f60948:	7b 66                	jnp    2f609b0 <<standard::voice::Voice>::generate_pipeline_samples+0x1f40>
 2f6094a:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f60950:	f2 0f 5e 05 60 5c 0a 	divsd  -0x2f5a3a0(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f60957:	fd 
 2f60958:	ff 15 92 88 05 00    	call   *0x58892(%rip)        # 2fb91f0 <exp2@GLIBC_2.29>
 2f6095e:	66 44 0f 28 35 d9 5d 	movapd -0x2f5a227(%rip),%xmm14        # 6740 <__abi_tag+0x6444>
 2f60965:	0a fd 
 2f60967:	f2 44 0f 10 15 80 5b 	movsd  -0x2f5a480(%rip),%xmm10        # 64f0 <__abi_tag+0x61f4>
 2f6096e:	0a fd 
 2f60970:	f2 44 0f 10 0d 2f 5d 	movsd  -0x2f5a2d1(%rip),%xmm9        # 66a8 <__abi_tag+0x63ac>
 2f60977:	0a fd 
 2f60979:	66 44 0f 28 05 6e 5d 	movapd -0x2f5a292(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f60980:	0a fd 
 2f60982:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
 2f60987:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f6098c:	f2 44 0f 10 5c 24 20 	movsd  0x20(%rsp),%xmm11
 2f60993:	f2 0f 10 4c 24 30    	movsd  0x30(%rsp),%xmm1
 2f60999:	f2 0f 11 8d c8 0d 00 	movsd  %xmm1,0xdc8(%rbp)
 2f609a0:	00 
 2f609a1:	f2 0f 11 85 d0 0d 00 	movsd  %xmm0,0xdd0(%rbp)
 2f609a8:	00 
 2f609a9:	eb 0d                	jmp    2f609b8 <<standard::voice::Voice>::generate_pipeline_samples+0x1f48>
 2f609ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f609b0:	f2 0f 10 85 d0 0d 00 	movsd  0xdd0(%rbp),%xmm0
 2f609b7:	00 
 2f609b8:	4d 89 f5             	mov    %r14,%r13
 2f609bb:	66 41 0f 10 0e       	movupd (%r14),%xmm1
 2f609c0:	f2 44 0f 10 bc dc 80 	movsd  0x380(%rsp,%rbx,8),%xmm15
 2f609c7:	03 00 00 
 2f609ca:	66 45 0f 14 ff       	unpcklpd %xmm15,%xmm15
 2f609cf:	66 44 0f 59 f9       	mulpd  %xmm1,%xmm15
 2f609d4:	f2 0f 10 b5 38 02 00 	movsd  0x238(%rbp),%xmm6
 2f609db:	00 
 2f609dc:	f2 0f 59 b5 88 0d 00 	mulsd  0xd88(%rbp),%xmm6
 2f609e3:	00 
 2f609e4:	44 0f b6 bd e5 0d 00 	movzbl 0xde5(%rbp),%r15d
 2f609eb:	00 
 2f609ec:	f2 0f 59 f0          	mulsd  %xmm0,%xmm6
 2f609f0:	f2 0f 5d 35 90 5a 0a 	minsd  -0x2f5a570(%rip),%xmm6        # 6488 <__abi_tag+0x618c>
 2f609f7:	fd 
 2f609f8:	4d 85 ff             	test   %r15,%r15
 2f609fb:	0f 84 8f 02 00 00    	je     2f60c90 <<standard::voice::Voice>::generate_pipeline_samples+0x2220>
 2f60a01:	f2 0f 10 a5 90 0d 00 	movsd  0xd90(%rbp),%xmm4
 2f60a08:	00 
 2f60a09:	66 41 0f 28 c7       	movapd %xmm15,%xmm0
 2f60a0e:	66 41 0f 54 c0       	andpd  %xmm8,%xmm0
 2f60a13:	66 48 0f 7e f0       	movq   %xmm6,%rax
 2f60a18:	48 c1 e8 34          	shr    $0x34,%rax
 2f60a1c:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f60a21:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f60a26:	0f 92 c0             	setb   %al
 2f60a29:	66 0f 28 0d 6f 5f 0a 	movapd -0x2f5a091(%rip),%xmm1        # 69a0 <__abi_tag+0x66a4>
 2f60a30:	fd 
 2f60a31:	f2 0f 10 cc          	movsd  %xmm4,%xmm1
 2f60a35:	66 0f 28 15 03 61 0a 	movapd -0x2f59efd(%rip),%xmm2        # 6b40 <__abi_tag+0x6844>
 2f60a3c:	fd 
 2f60a3d:	66 0f 14 d4          	unpcklpd %xmm4,%xmm2
 2f60a41:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f60a46:	66 0f 28 1d c2 61 0a 	movapd -0x2f59e3e(%rip),%xmm3        # 6c10 <__abi_tag+0x6914>
 2f60a4d:	fd 
 2f60a4e:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f60a52:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f60a57:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
 2f60a5c:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f60a60:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f60a64:	0f 50 c8             	movmskps %xmm0,%ecx
 2f60a67:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60a6b:	83 f9 0f             	cmp    $0xf,%ecx
 2f60a6e:	f2 0f 10 3d 92 5a 0a 	movsd  -0x2f5a56e(%rip),%xmm7        # 6508 <__abi_tag+0x620c>
 2f60a75:	fd 
 2f60a76:	0f 85 91 fe ff ff    	jne    2f6090d <<standard::voice::Voice>::generate_pipeline_samples+0x1e9d>
 2f60a7c:	84 c0                	test   %al,%al
 2f60a7e:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
 2f60a83:	0f 84 89 fe ff ff    	je     2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f60a89:	66 44 0f 2e 1d 5e 59 	ucomisd -0x2f5a6a2(%rip),%xmm11        # 63f0 <__abi_tag+0x60f4>
 2f60a90:	0a fd 
 2f60a92:	0f 82 7a fe ff ff    	jb     2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f60a98:	49 ff cf             	dec    %r15
 2f60a9b:	41 f6 c7 01          	test   $0x1,%r15b
 2f60a9f:	75 1a                	jne    2f60abb <<standard::voice::Voice>::generate_pipeline_samples+0x204b>
 2f60aa1:	48 8b 84 24 10 01 00 	mov    0x110(%rsp),%rax
 2f60aa8:	00 
 2f60aa9:	66 44 0f 11 20       	movupd %xmm12,(%rax)
 2f60aae:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
 2f60ab5:	00 
 2f60ab6:	66 44 0f 11 20       	movupd %xmm12,(%rax)
 2f60abb:	45 89 fe             	mov    %r15d,%r14d
 2f60abe:	41 83 e6 01          	and    $0x1,%r14d
 2f60ac2:	66 45 0f 2e fd       	ucomisd %xmm13,%xmm15
 2f60ac7:	0f 85 c3 00 00 00    	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60acd:	0f 8a bd 00 00 00    	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60ad3:	66 41 0f 28 c7       	movapd %xmm15,%xmm0
 2f60ad8:	66 41 0f 15 c7       	unpckhpd %xmm15,%xmm0
 2f60add:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60ae2:	0f 85 a8 00 00 00    	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60ae8:	0f 8a a2 00 00 00    	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60aee:	f2 0f 10 85 c0 00 00 	movsd  0xc0(%rbp),%xmm0
 2f60af5:	00 
 2f60af6:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60afb:	0f 85 8f 00 00 00    	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b01:	0f 8a 89 00 00 00    	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b07:	f2 0f 10 85 c8 00 00 	movsd  0xc8(%rbp),%xmm0
 2f60b0e:	00 
 2f60b0f:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b14:	75 7a                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b16:	7a 78                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b18:	4d 85 f6             	test   %r14,%r14
 2f60b1b:	74 22                	je     2f60b3f <<standard::voice::Voice>::generate_pipeline_samples+0x20cf>
 2f60b1d:	f2 0f 10 85 08 01 00 	movsd  0x108(%rbp),%xmm0
 2f60b24:	00 
 2f60b25:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b2a:	75 64                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b2c:	7a 62                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b2e:	f2 0f 10 85 10 01 00 	movsd  0x110(%rbp),%xmm0
 2f60b35:	00 
 2f60b36:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b3b:	75 53                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b3d:	7a 51                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b3f:	f2 0f 10 85 50 01 00 	movsd  0x150(%rbp),%xmm0
 2f60b46:	00 
 2f60b47:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b4c:	75 42                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b4e:	7a 40                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b50:	f2 0f 10 85 58 01 00 	movsd  0x158(%rbp),%xmm0
 2f60b57:	00 
 2f60b58:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b5d:	75 31                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b5f:	7a 2f                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b61:	4d 85 f6             	test   %r14,%r14
 2f60b64:	0f 84 a8 fd ff ff    	je     2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f60b6a:	f2 0f 10 85 98 01 00 	movsd  0x198(%rbp),%xmm0
 2f60b71:	00 
 2f60b72:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b77:	75 17                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b79:	7a 15                	jp     2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b7b:	f2 0f 10 85 a0 01 00 	movsd  0x1a0(%rbp),%xmm0
 2f60b82:	00 
 2f60b83:	66 41 0f 2e c5       	ucomisd %xmm13,%xmm0
 2f60b88:	75 06                	jne    2f60b90 <<standard::voice::Voice>::generate_pipeline_samples+0x2120>
 2f60b8a:	0f 8b 82 fd ff ff    	jnp    2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f60b90:	66 0f 29 64 24 30    	movapd %xmm4,0x30(%rsp)
 2f60b96:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
 2f60b9b:	0f 85 46 01 00 00    	jne    2f60ce7 <<standard::voice::Voice>::generate_pipeline_samples+0x2277>
 2f60ba1:	f2 0f 10 ad 90 00 00 	movsd  0x90(%rbp),%xmm5
 2f60ba8:	00 
 2f60ba9:	f2 0f 10 a5 98 00 00 	movsd  0x98(%rbp),%xmm4
 2f60bb0:	00 
 2f60bb1:	f2 0f 10 8d a0 00 00 	movsd  0xa0(%rbp),%xmm1
 2f60bb8:	00 
 2f60bb9:	f2 0f 10 85 a8 00 00 	movsd  0xa8(%rbp),%xmm0
 2f60bc0:	00 
 2f60bc1:	f2 0f 10 9d b0 00 00 	movsd  0xb0(%rbp),%xmm3
 2f60bc8:	00 
 2f60bc9:	f2 0f 10 95 b8 00 00 	movsd  0xb8(%rbp),%xmm2
 2f60bd0:	00 
 2f60bd1:	66 0f 2e ee          	ucomisd %xmm6,%xmm5
 2f60bd5:	75 19                	jne    2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2180>
 2f60bd7:	7a 17                	jp     2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2180>
 2f60bd9:	66 0f 2e 64 24 30    	ucomisd 0x30(%rsp),%xmm4
 2f60bdf:	75 0f                	jne    2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2180>
 2f60be1:	7a 0d                	jp     2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2180>
 2f60be3:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f60be8:	75 06                	jne    2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2180>
 2f60bea:	0f 8b de 01 00 00    	jnp    2f60dce <<standard::voice::Voice>::generate_pipeline_samples+0x235e>
 2f60bf0:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f60bf5:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f60bf9:	66 41 0f 28 f1       	movapd %xmm9,%xmm6
 2f60bfe:	f2 0f 11 4c 24 60    	movsd  %xmm1,0x60(%rsp)
 2f60c04:	f2 0f 5f f1          	maxsd  %xmm1,%xmm6
 2f60c08:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60c0d:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f60c11:	0f 85 e8 00 00 00    	jne    2f60cff <<standard::voice::Voice>::generate_pipeline_samples+0x228f>
 2f60c17:	0f 8a e2 00 00 00    	jp     2f60cff <<standard::voice::Voice>::generate_pipeline_samples+0x228f>
 2f60c1d:	66 41 0f 28 f1       	movapd %xmm9,%xmm6
 2f60c22:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f60c26:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f60c2b:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f60c2f:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f60c33:	0f 85 c6 00 00 00    	jne    2f60cff <<standard::voice::Voice>::generate_pipeline_samples+0x228f>
 2f60c39:	0f 8a c0 00 00 00    	jp     2f60cff <<standard::voice::Voice>::generate_pipeline_samples+0x228f>
 2f60c3f:	66 0f 28 6c 24 30    	movapd 0x30(%rsp),%xmm5
 2f60c45:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f60c49:	0f 85 dd 04 00 00    	jne    2f6112c <<standard::voice::Voice>::generate_pipeline_samples+0x26bc>
 2f60c4f:	0f 8a d7 04 00 00    	jp     2f6112c <<standard::voice::Voice>::generate_pipeline_samples+0x26bc>
 2f60c55:	48 c7 85 88 00 00 00 	movq   $0x1,0x88(%rbp)
 2f60c5c:	01 00 00 00 
 2f60c60:	f2 0f 10 4c 24 60    	movsd  0x60(%rsp),%xmm1
 2f60c66:	f2 0f 11 8d 90 00 00 	movsd  %xmm1,0x90(%rbp)
 2f60c6d:	00 
 2f60c6e:	f2 0f 11 ad 98 00 00 	movsd  %xmm5,0x98(%rbp)
 2f60c75:	00 
 2f60c76:	f2 44 0f 11 9d a0 00 	movsd  %xmm11,0xa0(%rbp)
 2f60c7d:	00 00 
 2f60c7f:	e9 4a 01 00 00       	jmp    2f60dce <<standard::voice::Voice>::generate_pipeline_samples+0x235e>
 2f60c84:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60c8b:	00 00 00 00 00 
 2f60c90:	49 83 3c 24 00       	cmpq   $0x0,(%r12)
 2f60c95:	0f 84 6d fc ff ff    	je     2f60908 <<standard::voice::Voice>::generate_pipeline_samples+0x1e98>
 2f60c9b:	31 d2                	xor    %edx,%edx
 2f60c9d:	31 c0                	xor    %eax,%eax
 2f60c9f:	eb 3a                	jmp    2f60cdb <<standard::voice::Voice>::generate_pipeline_samples+0x226b>
 2f60ca1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60ca8:	0f 1f 84 00 00 00 00 
 2f60caf:	00 
 2f60cb0:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f60cb6:	0f 84 44 fc ff ff    	je     2f60900 <<standard::voice::Voice>::generate_pipeline_samples+0x1e90>
 2f60cbc:	49 8d 14 04          	lea    (%r12,%rax,1),%rdx
 2f60cc0:	49 8d 0c 04          	lea    (%r12,%rax,1),%rcx
 2f60cc4:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f60ccb:	48 05 90 00 00 00    	add    $0x90,%rax
 2f60cd1:	66 44 0f 11 62 38    	movupd %xmm12,0x38(%rdx)
 2f60cd7:	48 83 c2 48          	add    $0x48,%rdx
 2f60cdb:	48 85 d2             	test   %rdx,%rdx
 2f60cde:	74 d0                	je     2f60cb0 <<standard::voice::Voice>::generate_pipeline_samples+0x2240>
 2f60ce0:	48 39 ca             	cmp    %rcx,%rdx
 2f60ce3:	75 ec                	jne    2f60cd1 <<standard::voice::Voice>::generate_pipeline_samples+0x2261>
 2f60ce5:	eb c9                	jmp    2f60cb0 <<standard::voice::Voice>::generate_pipeline_samples+0x2240>
 2f60ce7:	66 41 0f 28 c1       	movapd %xmm9,%xmm0
 2f60cec:	f2 0f 11 74 24 60    	movsd  %xmm6,0x60(%rsp)
 2f60cf2:	f2 0f 5f c6          	maxsd  %xmm6,%xmm0
 2f60cf6:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60cfb:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f60cff:	f2 41 0f 5e cb       	divsd  %xmm11,%xmm1
 2f60d04:	f2 0f 59 0d d4 59 0a 	mulsd  -0x2f5a62c(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f60d0b:	fd 
 2f60d0c:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f60d10:	66 44 0f 29 7c 24 50 	movapd %xmm15,0x50(%rsp)
 2f60d17:	ff 15 db 84 05 00    	call   *0x584db(%rip)        # 2fb91f8 <tan@GLIBC_2.2.5>
 2f60d1d:	66 44 0f 28 7c 24 50 	movapd 0x50(%rsp),%xmm15
 2f60d24:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
 2f60d29:	66 44 0f 28 35 0e 5a 	movapd -0x2f5a5f2(%rip),%xmm14        # 6740 <__abi_tag+0x6444>
 2f60d30:	0a fd 
 2f60d32:	f2 44 0f 10 15 b5 57 	movsd  -0x2f5a84b(%rip),%xmm10        # 64f0 <__abi_tag+0x61f4>
 2f60d39:	0a fd 
 2f60d3b:	f2 44 0f 10 0d 64 59 	movsd  -0x2f5a69c(%rip),%xmm9        # 66a8 <__abi_tag+0x63ac>
 2f60d42:	0a fd 
 2f60d44:	66 44 0f 28 05 a3 59 	movapd -0x2f5a65d(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f60d4b:	0a fd 
 2f60d4d:	f2 0f 10 3d b3 57 0a 	movsd  -0x2f5a84d(%rip),%xmm7        # 6508 <__abi_tag+0x620c>
 2f60d54:	fd 
 2f60d55:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
 2f60d5a:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f60d5f:	f2 44 0f 10 5c 24 20 	movsd  0x20(%rsp),%xmm11
 2f60d66:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f60d6c:	66 0f 28 6c 24 30    	movapd 0x30(%rsp),%xmm5
 2f60d72:	66 0f 28 df          	movapd %xmm7,%xmm3
 2f60d76:	f2 0f 5e dd          	divsd  %xmm5,%xmm3
 2f60d7a:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f60d7e:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f60d82:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f60d86:	f2 0f 58 cf          	addsd  %xmm7,%xmm1
 2f60d8a:	66 0f 28 d7          	movapd %xmm7,%xmm2
 2f60d8e:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f60d92:	48 c7 85 88 00 00 00 	movq   $0x1,0x88(%rbp)
 2f60d99:	01 00 00 00 
 2f60d9d:	f2 0f 11 a5 90 00 00 	movsd  %xmm4,0x90(%rbp)
 2f60da4:	00 
 2f60da5:	f2 0f 11 ad 98 00 00 	movsd  %xmm5,0x98(%rbp)
 2f60dac:	00 
 2f60dad:	f2 44 0f 11 9d a0 00 	movsd  %xmm11,0xa0(%rbp)
 2f60db4:	00 00 
 2f60db6:	f2 0f 11 85 a8 00 00 	movsd  %xmm0,0xa8(%rbp)
 2f60dbd:	00 
 2f60dbe:	f2 0f 11 9d b0 00 00 	movsd  %xmm3,0xb0(%rbp)
 2f60dc5:	00 
 2f60dc6:	f2 0f 11 95 b8 00 00 	movsd  %xmm2,0xb8(%rbp)
 2f60dcd:	00 
 2f60dce:	49 d1 ef             	shr    %r15
 2f60dd1:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f60dd5:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f60dd9:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60ddd:	49 83 ff 01          	cmp    $0x1,%r15
 2f60de1:	0f 84 e9 00 00 00    	je     2f60ed0 <<standard::voice::Voice>::generate_pipeline_samples+0x2460>
 2f60de7:	4d 85 ff             	test   %r15,%r15
 2f60dea:	0f 85 e1 01 00 00    	jne    2f60fd1 <<standard::voice::Voice>::generate_pipeline_samples+0x2561>
 2f60df0:	4d 29 fe             	sub    %r15,%r14
 2f60df3:	49 ff c6             	inc    %r14
 2f60df6:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
 2f60dfa:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
 2f60e01:	00 
 2f60e02:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f60e06:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f60e0d:	00 00 00 
 2f60e10:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f60e14:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f60e1b:	00 
 2f60e1c:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f60e21:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f60e28:	00 
 2f60e29:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f60e2d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f60e31:	66 44 0f 5c f9       	subpd  %xmm1,%xmm15
 2f60e36:	66 44 0f 5c fd       	subpd  %xmm5,%xmm15
 2f60e3b:	66 44 0f 59 fa       	mulpd  %xmm2,%xmm15
 2f60e40:	66 44 0f 59 f8       	mulpd  %xmm0,%xmm15
 2f60e45:	66 44 0f 58 fc       	addpd  %xmm4,%xmm15
 2f60e4a:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f60e4e:	66 41 0f 59 cf       	mulpd  %xmm15,%xmm1
 2f60e53:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f60e57:	66 45 0f 58 ff       	addpd  %xmm15,%xmm15
 2f60e5c:	66 44 0f 5c fc       	subpd  %xmm4,%xmm15
 2f60e61:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f60e65:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f60e69:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f60e6d:	66 41 0f 28 ef       	movapd %xmm15,%xmm5
 2f60e72:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f60e77:	66 41 0f c2 ee 02    	cmplepd %xmm14,%xmm5
 2f60e7d:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f60e81:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f60e86:	66 41 0f c2 f6 02    	cmplepd %xmm14,%xmm6
 2f60e8c:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f60e90:	66 44 0f 54 fe       	andpd  %xmm6,%xmm15
 2f60e95:	66 0f 54 e6          	andpd  %xmm6,%xmm4
 2f60e99:	66 41 0f 28 ef       	movapd %xmm15,%xmm5
 2f60e9e:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f60ea2:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f60ea6:	66 44 0f 15 fc       	unpckhpd %xmm4,%xmm15
 2f60eab:	66 44 0f 11 b8 90 00 	movupd %xmm15,0x90(%rax)
 2f60eb2:	00 00 
 2f60eb4:	66 44 0f 28 fe       	movapd %xmm6,%xmm15
 2f60eb9:	66 44 0f 54 f9       	andpd  %xmm1,%xmm15
 2f60ebe:	48 83 c0 48          	add    $0x48,%rax
 2f60ec2:	49 ff ce             	dec    %r14
 2f60ec5:	0f 85 45 ff ff ff    	jne    2f60e10 <<standard::voice::Voice>::generate_pipeline_samples+0x23a0>
 2f60ecb:	e9 38 fa ff ff       	jmp    2f60908 <<standard::voice::Voice>::generate_pipeline_samples+0x1e98>
 2f60ed0:	f2 0f 10 8d c0 00 00 	movsd  0xc0(%rbp),%xmm1
 2f60ed7:	00 
 2f60ed8:	f2 0f 10 ad c8 00 00 	movsd  0xc8(%rbp),%xmm5
 2f60edf:	00 
 2f60ee0:	66 0f 16 8d 50 01 00 	movhpd 0x150(%rbp),%xmm1
 2f60ee7:	00 
 2f60ee8:	66 0f 16 ad 58 01 00 	movhpd 0x158(%rbp),%xmm5
 2f60eef:	00 
 2f60ef0:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f60ef4:	66 0f 59 e1          	mulpd  %xmm1,%xmm4
 2f60ef8:	66 44 0f 5c fc       	subpd  %xmm4,%xmm15
 2f60efd:	66 44 0f 5c fd       	subpd  %xmm5,%xmm15
 2f60f02:	66 44 0f 59 fa       	mulpd  %xmm2,%xmm15
 2f60f07:	66 0f 28 e0          	movapd %xmm0,%xmm4
 2f60f0b:	66 41 0f 59 e7       	mulpd  %xmm15,%xmm4
 2f60f10:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f60f14:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f60f18:	66 0f 59 f4          	mulpd  %xmm4,%xmm6
 2f60f1c:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f60f20:	66 0f 58 e4          	addpd  %xmm4,%xmm4
 2f60f24:	66 0f 5c e1          	subpd  %xmm1,%xmm4
 2f60f28:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f60f2c:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f60f30:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f60f34:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f60f39:	66 41 0f c2 ee 02    	cmplepd %xmm14,%xmm5
 2f60f3f:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f60f43:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f60f48:	66 41 0f c2 ce 02    	cmplepd %xmm14,%xmm1
 2f60f4e:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f60f52:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f60f56:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f60f5a:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f60f5e:	66 0f 14 ee          	unpcklpd %xmm6,%xmm5
 2f60f62:	66 0f 11 ad c0 00 00 	movupd %xmm5,0xc0(%rbp)
 2f60f69:	00 
 2f60f6a:	66 0f 15 e6          	unpckhpd %xmm6,%xmm4
 2f60f6e:	66 0f 11 a5 50 01 00 	movupd %xmm4,0x150(%rbp)
 2f60f75:	00 
 2f60f76:	66 41 0f 54 cf       	andpd  %xmm15,%xmm1
 2f60f7b:	4d 85 f6             	test   %r14,%r14
 2f60f7e:	0f 84 8e f9 ff ff    	je     2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f60f84:	f2 0f 10 a5 08 01 00 	movsd  0x108(%rbp),%xmm4
 2f60f8b:	00 
 2f60f8c:	f2 0f 10 ad 10 01 00 	movsd  0x110(%rbp),%xmm5
 2f60f93:	00 
 2f60f94:	66 0f 16 a5 98 01 00 	movhpd 0x198(%rbp),%xmm4
 2f60f9b:	00 
 2f60f9c:	66 0f 16 ad a0 01 00 	movhpd 0x1a0(%rbp),%xmm5
 2f60fa3:	00 
 2f60fa4:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f60fa8:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f60fac:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f60fb0:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60fb4:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f60fb8:	66 0f 59 da          	mulpd  %xmm2,%xmm3
 2f60fbc:	66 0f 58 dc          	addpd  %xmm4,%xmm3
 2f60fc0:	66 0f 59 c3          	mulpd  %xmm3,%xmm0
 2f60fc4:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f60fc8:	66 0f 58 db          	addpd  %xmm3,%xmm3
 2f60fcc:	e9 00 01 00 00       	jmp    2f610d1 <<standard::voice::Voice>::generate_pipeline_samples+0x2661>
 2f60fd1:	f2 0f 10 8d c0 00 00 	movsd  0xc0(%rbp),%xmm1
 2f60fd8:	00 
 2f60fd9:	f2 0f 10 a5 c8 00 00 	movsd  0xc8(%rbp),%xmm4
 2f60fe0:	00 
 2f60fe1:	66 0f 16 8d 50 01 00 	movhpd 0x150(%rbp),%xmm1
 2f60fe8:	00 
 2f60fe9:	66 0f 16 a5 58 01 00 	movhpd 0x158(%rbp),%xmm4
 2f60ff0:	00 
 2f60ff1:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f60ff5:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f60ff9:	66 44 0f 5c fd       	subpd  %xmm5,%xmm15
 2f60ffe:	66 44 0f 5c fc       	subpd  %xmm4,%xmm15
 2f61003:	66 44 0f 59 fa       	mulpd  %xmm2,%xmm15
 2f61008:	66 44 0f 59 f8       	mulpd  %xmm0,%xmm15
 2f6100d:	66 44 0f 58 f9       	addpd  %xmm1,%xmm15
 2f61012:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61016:	66 41 0f 59 ef       	mulpd  %xmm15,%xmm5
 2f6101b:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f6101f:	66 41 0f 28 f7       	movapd %xmm15,%xmm6
 2f61024:	66 41 0f 58 f7       	addpd  %xmm15,%xmm6
 2f61029:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f6102d:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f61031:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f61035:	66 0f 28 e6          	movapd %xmm6,%xmm4
 2f61039:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
 2f6103e:	66 41 0f c2 e6 02    	cmplepd %xmm14,%xmm4
 2f61044:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f61048:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f6104d:	66 41 0f c2 ce 02    	cmplepd %xmm14,%xmm1
 2f61053:	66 0f 54 cc          	andpd  %xmm4,%xmm1
 2f61057:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f6105b:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6105f:	66 0f 28 e6          	movapd %xmm6,%xmm4
 2f61063:	66 0f 14 e5          	unpcklpd %xmm5,%xmm4
 2f61067:	66 0f 11 a5 c0 00 00 	movupd %xmm4,0xc0(%rbp)
 2f6106e:	00 
 2f6106f:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f61073:	66 0f 11 b5 50 01 00 	movupd %xmm6,0x150(%rbp)
 2f6107a:	00 
 2f6107b:	66 41 0f 54 cf       	andpd  %xmm15,%xmm1
 2f61080:	4d 85 f6             	test   %r14,%r14
 2f61083:	0f 84 89 f8 ff ff    	je     2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f61089:	f2 0f 10 a5 08 01 00 	movsd  0x108(%rbp),%xmm4
 2f61090:	00 
 2f61091:	f2 0f 10 ad 10 01 00 	movsd  0x110(%rbp),%xmm5
 2f61098:	00 
 2f61099:	66 0f 16 a5 98 01 00 	movhpd 0x198(%rbp),%xmm4
 2f610a0:	00 
 2f610a1:	66 0f 16 ad a0 01 00 	movhpd 0x1a0(%rbp),%xmm5
 2f610a8:	00 
 2f610a9:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f610ad:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f610b1:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f610b5:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f610b9:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f610bd:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f610c1:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f610c5:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f610c9:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f610cd:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f610d1:	66 0f 5c dc          	subpd  %xmm4,%xmm3
 2f610d5:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f610d9:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f610dd:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f610e1:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
 2f610e6:	66 41 0f c2 e6 02    	cmplepd %xmm14,%xmm4
 2f610ec:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f610f0:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f610f5:	66 41 0f c2 ce 02    	cmplepd %xmm14,%xmm1
 2f610fb:	66 0f 54 cc          	andpd  %xmm4,%xmm1
 2f610ff:	66 0f 54 d9          	andpd  %xmm1,%xmm3
 2f61103:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f61107:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6110b:	66 0f 14 e0          	unpcklpd %xmm0,%xmm4
 2f6110f:	66 0f 11 a5 08 01 00 	movupd %xmm4,0x108(%rbp)
 2f61116:	00 
 2f61117:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f6111b:	66 0f 11 9d 98 01 00 	movupd %xmm3,0x198(%rbp)
 2f61122:	00 
 2f61123:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f61127:	e9 e6 f7 ff ff       	jmp    2f60912 <<standard::voice::Voice>::generate_pipeline_samples+0x1ea2>
 2f6112c:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f61132:	e9 3b fc ff ff       	jmp    2f60d72 <<standard::voice::Voice>::generate_pipeline_samples+0x2302>
 2f61137:	ba 00 01 00 00       	mov    $0x100,%edx
 2f6113c:	48 8d 9c 24 70 01 00 	lea    0x170(%rsp),%rbx
 2f61143:	00 
 2f61144:	48 89 df             	mov    %rbx,%rdi
 2f61147:	48 8d b4 24 80 03 00 	lea    0x380(%rsp),%rsi
 2f6114e:	00 
 2f6114f:	ff 15 b3 80 05 00    	call   *0x580b3(%rip)        # 2fb9208 <memcpy@GLIBC_2.14>
 2f61155:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f6115a:	66 44 0f 11 a3 00 01 	movupd %xmm12,0x100(%rbx)
 2f61161:	00 00 
 2f61163:	48 8b b4 24 d0 00 00 	mov    0xd0(%rsp),%rsi
 2f6116a:	00 
 2f6116b:	48 83 fe 3f          	cmp    $0x3f,%rsi
 2f6116f:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
 2f61174:	77 04                	ja     2f6117a <<standard::voice::Voice>::generate_pipeline_samples+0x270a>
 2f61176:	31 f6                	xor    %esi,%esi
 2f61178:	eb 6a                	jmp    2f611e4 <<standard::voice::Voice>::generate_pipeline_samples+0x2774>
 2f6117a:	48 c1 ee 04          	shr    $0x4,%rsi
 2f6117e:	48 83 fe 20          	cmp    $0x20,%rsi
 2f61182:	b8 20 00 00 00       	mov    $0x20,%eax
 2f61187:	48 0f 43 f0          	cmovae %rax,%rsi
 2f6118b:	83 e6 3e             	and    $0x3e,%esi
 2f6118e:	89 f0                	mov    %esi,%eax
 2f61190:	c1 e0 04             	shl    $0x4,%eax
 2f61193:	48 01 d0             	add    %rdx,%rax
 2f61196:	48 83 c2 10          	add    $0x10,%rdx
 2f6119a:	31 c9                	xor    %ecx,%ecx
 2f6119c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f611a0:	f2 0f 10 84 cc 70 01 	movsd  0x170(%rsp,%rcx,8),%xmm0
 2f611a7:	00 00 
 2f611a9:	f2 0f 10 8c cc 78 01 	movsd  0x178(%rsp,%rcx,8),%xmm1
 2f611b0:	00 00 
 2f611b2:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f611b6:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f611ba:	66 0f 10 52 f0       	movupd -0x10(%rdx),%xmm2
 2f611bf:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f611c3:	66 0f 10 02          	movupd (%rdx),%xmm0
 2f611c7:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f611cb:	66 0f 11 52 f0       	movupd %xmm2,-0x10(%rdx)
 2f611d0:	66 0f 11 02          	movupd %xmm0,(%rdx)
 2f611d4:	48 83 c1 02          	add    $0x2,%rcx
 2f611d8:	48 83 c2 20          	add    $0x20,%rdx
 2f611dc:	48 39 ce             	cmp    %rcx,%rsi
 2f611df:	75 bf                	jne    2f611a0 <<standard::voice::Voice>::generate_pipeline_samples+0x2730>
 2f611e1:	48 89 c2             	mov    %rax,%rdx
 2f611e4:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
 2f611e9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f611f0:	48 83 fe 20          	cmp    $0x20,%rsi
 2f611f4:	0f 84 06 da ff ff    	je     2f5ec00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f611fa:	66 0f 10 02          	movupd (%rdx),%xmm0
 2f611fe:	f2 0f 10 8c f4 70 01 	movsd  0x170(%rsp,%rsi,8),%xmm1
 2f61205:	00 00 
 2f61207:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f6120b:	66 0f 59 c8          	mulpd  %xmm0,%xmm1
 2f6120f:	66 0f 11 0a          	movupd %xmm1,(%rdx)
 2f61213:	48 83 c2 10          	add    $0x10,%rdx
 2f61217:	48 ff c6             	inc    %rsi
 2f6121a:	48 39 ca             	cmp    %rcx,%rdx
 2f6121d:	75 d1                	jne    2f611f0 <<standard::voice::Voice>::generate_pipeline_samples+0x2780>
 2f6121f:	e9 dc d9 ff ff       	jmp    2f5ec00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f61224:	48 8d 0d d5 58 05 00 	lea    0x558d5(%rip),%rcx        # 2fb6b00 <anon.ecb06d0353b20c83649525afdc7eeafb.8.llvm.9773328244931006330>
 2f6122b:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61230:	31 ff                	xor    %edi,%edi
 2f61232:	ff 15 c8 7f 05 00    	call   *0x57fc8(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f61238:	48 8d 0d 61 54 05 00 	lea    0x55461(%rip),%rcx        # 2fb66a0 <__frame_dummy_init_array_entry+0xb0>
 2f6123f:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61244:	31 ff                	xor    %edi,%edi
 2f61246:	ff 15 b4 7f 05 00    	call   *0x57fb4(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6124c:	48 8d 0d ed 53 05 00 	lea    0x553ed(%rip),%rcx        # 2fb6640 <__frame_dummy_init_array_entry+0x50>
 2f61253:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61258:	31 ff                	xor    %edi,%edi
 2f6125a:	ff 15 a0 7f 05 00    	call   *0x57fa0(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f61260:	48 8d 0d c1 53 05 00 	lea    0x553c1(%rip),%rcx        # 2fb6628 <__frame_dummy_init_array_entry+0x38>
 2f61267:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6126c:	31 ff                	xor    %edi,%edi
 2f6126e:	ff 15 8c 7f 05 00    	call   *0x57f8c(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f61274:	48 8d 0d 3d 54 05 00 	lea    0x5543d(%rip),%rcx        # 2fb66b8 <__frame_dummy_init_array_entry+0xc8>
 2f6127b:	ba 20 00 00 00       	mov    $0x20,%edx
 2f61280:	31 ff                	xor    %edi,%edi
 2f61282:	4c 89 fe             	mov    %r15,%rsi
 2f61285:	ff 15 75 7f 05 00    	call   *0x57f75(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6128b:	48 8d 0d 7e 53 05 00 	lea    0x5537e(%rip),%rcx        # 2fb6610 <__frame_dummy_init_array_entry+0x20>
 2f61292:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61297:	31 ff                	xor    %edi,%edi
 2f61299:	ff 15 61 7f 05 00    	call   *0x57f61(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6129f:	48 8d 15 ca 53 05 00 	lea    0x553ca(%rip),%rdx        # 2fb6670 <__frame_dummy_init_array_entry+0x80>
 2f612a6:	bf 20 00 00 00       	mov    $0x20,%edi
 2f612ab:	be 20 00 00 00       	mov    $0x20,%esi
 2f612b0:	ff 15 32 7f 05 00    	call   *0x57f32(%rip)        # 2fb91e8 <_DYNAMIC+0x238>
 2f612b6:	48 8d 15 cb 53 05 00 	lea    0x553cb(%rip),%rdx        # 2fb6688 <__frame_dummy_init_array_entry+0x98>
 2f612bd:	48 89 df             	mov    %rbx,%rdi
 2f612c0:	48 8b 74 24 30       	mov    0x30(%rsp),%rsi
 2f612c5:	ff 15 1d 7f 05 00    	call   *0x57f1d(%rip)        # 2fb91e8 <_DYNAMIC+0x238>
 2f612cb:	48 8d 15 86 53 05 00 	lea    0x55386(%rip),%rdx        # 2fb6658 <__frame_dummy_init_array_entry+0x68>
 2f612d2:	bf 20 00 00 00       	mov    $0x20,%edi
 2f612d7:	be 20 00 00 00       	mov    $0x20,%esi
 2f612dc:	ff 15 06 7f 05 00    	call   *0x57f06(%rip)        # 2fb91e8 <_DYNAMIC+0x238>
 2f612e2:	cc                   	int3
 2f612e3:	cc                   	int3
 2f612e4:	cc                   	int3
 2f612e5:	cc                   	int3
 2f612e6:	cc                   	int3
 2f612e7:	cc                   	int3
 2f612e8:	cc                   	int3
 2f612e9:	cc                   	int3
 2f612ea:	cc                   	int3
 2f612eb:	cc                   	int3
 2f612ec:	cc                   	int3
 2f612ed:	cc                   	int3
 2f612ee:	cc                   	int3
 2f612ef:	cc                   	int3


0000000002f6a680 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>:
 2f6a680:	48 89 f0             	mov    %rsi,%rax
 2f6a683:	48 8b b6 80 02 00 00 	mov    0x280(%rsi),%rsi
 2f6a68a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6a68e:	0f 83 db 02 00 00    	jae    2f6a96f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2ef>
 2f6a694:	48 85 f6             	test   %rsi,%rsi
 2f6a697:	0f 84 a9 02 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a69d:	f2 0f 10 42 10       	movsd  0x10(%rdx),%xmm0
 2f6a6a2:	f2 0f 10 98 d8 01 00 	movsd  0x1d8(%rax),%xmm3
 2f6a6a9:	00 
 2f6a6aa:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a6ae:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a6b2:	f2 0f 10 88 18 03 00 	movsd  0x318(%rax),%xmm1
 2f6a6b9:	00 
 2f6a6ba:	0f b6 88 50 03 00 00 	movzbl 0x350(%rax),%ecx
 2f6a6c1:	84 c9                	test   %cl,%cl
 2f6a6c3:	75 0a                	jne    2f6a6cf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x4f>
 2f6a6c5:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a6c9:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f6a6cd:	eb 08                	jmp    2f6a6d7 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x57>
 2f6a6cf:	f2 0f 10 a0 10 02 00 	movsd  0x210(%rax),%xmm4
 2f6a6d6:	00 
 2f6a6d7:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f6a6db:	f2 0f 10 0d 25 be 09 	movsd  -0x2f641db(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6a6e2:	fd 
 2f6a6e3:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a6e7:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a6ec:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a6f0:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a6f4:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a6f8:	f2 0f 11 90 10 02 00 	movsd  %xmm2,0x210(%rax)
 2f6a6ff:	00 
 2f6a700:	f2 0f 11 a0 18 02 00 	movsd  %xmm4,0x218(%rax)
 2f6a707:	00 
 2f6a708:	48 83 fe 01          	cmp    $0x1,%rsi
 2f6a70c:	0f 84 34 02 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a712:	f2 0f 10 98 e0 01 00 	movsd  0x1e0(%rax),%xmm3
 2f6a719:	00 
 2f6a71a:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a71e:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a722:	f2 0f 10 a8 20 03 00 	movsd  0x320(%rax),%xmm5
 2f6a729:	00 
 2f6a72a:	84 c9                	test   %cl,%cl
 2f6a72c:	75 0a                	jne    2f6a738 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xb8>
 2f6a72e:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a732:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a736:	eb 08                	jmp    2f6a740 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xc0>
 2f6a738:	f2 0f 10 a0 20 02 00 	movsd  0x220(%rax),%xmm4
 2f6a73f:	00 
 2f6a740:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a744:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a748:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a74d:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a751:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a755:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a759:	f2 0f 11 90 20 02 00 	movsd  %xmm2,0x220(%rax)
 2f6a760:	00 
 2f6a761:	f2 0f 11 a0 28 02 00 	movsd  %xmm4,0x228(%rax)
 2f6a768:	00 
 2f6a769:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6a76d:	0f 84 d3 01 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a773:	f2 0f 10 98 e8 01 00 	movsd  0x1e8(%rax),%xmm3
 2f6a77a:	00 
 2f6a77b:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a77f:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a783:	f2 0f 10 a8 28 03 00 	movsd  0x328(%rax),%xmm5
 2f6a78a:	00 
 2f6a78b:	84 c9                	test   %cl,%cl
 2f6a78d:	75 0a                	jne    2f6a799 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x119>
 2f6a78f:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a793:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a797:	eb 08                	jmp    2f6a7a1 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x121>
 2f6a799:	f2 0f 10 a0 30 02 00 	movsd  0x230(%rax),%xmm4
 2f6a7a0:	00 
 2f6a7a1:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a7a5:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a7a9:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a7ae:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a7b2:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a7b6:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a7ba:	f2 0f 11 90 30 02 00 	movsd  %xmm2,0x230(%rax)
 2f6a7c1:	00 
 2f6a7c2:	f2 0f 11 a0 38 02 00 	movsd  %xmm4,0x238(%rax)
 2f6a7c9:	00 
 2f6a7ca:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6a7ce:	0f 84 72 01 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a7d4:	f2 0f 10 98 f0 01 00 	movsd  0x1f0(%rax),%xmm3
 2f6a7db:	00 
 2f6a7dc:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a7e0:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a7e4:	f2 0f 10 a8 30 03 00 	movsd  0x330(%rax),%xmm5
 2f6a7eb:	00 
 2f6a7ec:	84 c9                	test   %cl,%cl
 2f6a7ee:	75 0a                	jne    2f6a7fa <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x17a>
 2f6a7f0:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a7f4:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a7f8:	eb 08                	jmp    2f6a802 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x182>
 2f6a7fa:	f2 0f 10 a0 40 02 00 	movsd  0x240(%rax),%xmm4
 2f6a801:	00 
 2f6a802:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a806:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a80a:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a80f:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a813:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a817:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a81b:	f2 0f 11 90 40 02 00 	movsd  %xmm2,0x240(%rax)
 2f6a822:	00 
 2f6a823:	f2 0f 11 a0 48 02 00 	movsd  %xmm4,0x248(%rax)
 2f6a82a:	00 
 2f6a82b:	48 83 fe 04          	cmp    $0x4,%rsi
 2f6a82f:	0f 84 11 01 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a835:	f2 0f 10 98 f8 01 00 	movsd  0x1f8(%rax),%xmm3
 2f6a83c:	00 
 2f6a83d:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a841:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a845:	f2 0f 10 a8 38 03 00 	movsd  0x338(%rax),%xmm5
 2f6a84c:	00 
 2f6a84d:	84 c9                	test   %cl,%cl
 2f6a84f:	75 0a                	jne    2f6a85b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1db>
 2f6a851:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a855:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a859:	eb 08                	jmp    2f6a863 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1e3>
 2f6a85b:	f2 0f 10 a0 50 02 00 	movsd  0x250(%rax),%xmm4
 2f6a862:	00 
 2f6a863:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a867:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a86b:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a870:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a874:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a878:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a87c:	f2 0f 11 90 50 02 00 	movsd  %xmm2,0x250(%rax)
 2f6a883:	00 
 2f6a884:	f2 0f 11 a0 58 02 00 	movsd  %xmm4,0x258(%rax)
 2f6a88b:	00 
 2f6a88c:	48 83 fe 05          	cmp    $0x5,%rsi
 2f6a890:	0f 84 b0 00 00 00    	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a896:	f2 0f 10 98 00 02 00 	movsd  0x200(%rax),%xmm3
 2f6a89d:	00 
 2f6a89e:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a8a2:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a8a6:	f2 0f 10 a8 40 03 00 	movsd  0x340(%rax),%xmm5
 2f6a8ad:	00 
 2f6a8ae:	84 c9                	test   %cl,%cl
 2f6a8b0:	75 0a                	jne    2f6a8bc <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x23c>
 2f6a8b2:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a8b6:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a8ba:	eb 08                	jmp    2f6a8c4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x244>
 2f6a8bc:	f2 0f 10 a0 60 02 00 	movsd  0x260(%rax),%xmm4
 2f6a8c3:	00 
 2f6a8c4:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a8c8:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a8cc:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a8d1:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a8d5:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a8d9:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a8dd:	f2 0f 11 90 60 02 00 	movsd  %xmm2,0x260(%rax)
 2f6a8e4:	00 
 2f6a8e5:	f2 0f 11 a0 68 02 00 	movsd  %xmm4,0x268(%rax)
 2f6a8ec:	00 
 2f6a8ed:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6a8f1:	74 53                	je     2f6a946 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a8f3:	f2 0f 10 90 08 02 00 	movsd  0x208(%rax),%xmm2
 2f6a8fa:	00 
 2f6a8fb:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f6a8ff:	f2 0f 10 a0 48 03 00 	movsd  0x348(%rax),%xmm4
 2f6a906:	00 
 2f6a907:	84 c9                	test   %cl,%cl
 2f6a909:	75 0a                	jne    2f6a915 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x295>
 2f6a90b:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f6a90f:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f6a913:	eb 08                	jmp    2f6a91d <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x29d>
 2f6a915:	f2 0f 10 98 70 02 00 	movsd  0x270(%rax),%xmm3
 2f6a91c:	00 
 2f6a91d:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
 2f6a921:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f6a925:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f6a92a:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f6a92e:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f6a932:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
 2f6a936:	f2 0f 11 80 70 02 00 	movsd  %xmm0,0x270(%rax)
 2f6a93d:	00 
 2f6a93e:	f2 0f 11 98 78 02 00 	movsd  %xmm3,0x278(%rax)
 2f6a945:	00 
 2f6a946:	c6 80 50 03 00 00 01 	movb   $0x1,0x350(%rax)
 2f6a94d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f6a951:	66 0f 11 47 20       	movupd %xmm0,0x20(%rdi)
 2f6a956:	66 0f 11 47 10       	movupd %xmm0,0x10(%rdi)
 2f6a95b:	66 0f 11 07          	movupd %xmm0,(%rdi)
 2f6a95f:	48 c7 47 30 00 00 00 	movq   $0x0,0x30(%rdi)
 2f6a966:	00 
 2f6a967:	48 89 77 38          	mov    %rsi,0x38(%rdi)
 2f6a96b:	48 89 f8             	mov    %rdi,%rax
 2f6a96e:	c3                   	ret
 2f6a96f:	50                   	push   %rax
 2f6a970:	48 8d 0d 59 c1 04 00 	lea    0x4c159(%rip),%rcx        # 2fb6ad0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x48>
 2f6a977:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6a97c:	31 ff                	xor    %edi,%edi
 2f6a97e:	ff 15 7c e8 04 00    	call   *0x4e87c(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6a984:	cc                   	int3
 2f6a985:	cc                   	int3
 2f6a986:	cc                   	int3
 2f6a987:	cc                   	int3
 2f6a988:	cc                   	int3
 2f6a989:	cc                   	int3
 2f6a98a:	cc                   	int3
 2f6a98b:	cc                   	int3
 2f6a98c:	cc                   	int3
 2f6a98d:	cc                   	int3
 2f6a98e:	cc                   	int3
 2f6a98f:	cc                   	int3


0000000002f6a990 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>:
 2f6a990:	55                   	push   %rbp
 2f6a991:	41 57                	push   %r15
 2f6a993:	41 56                	push   %r14
 2f6a995:	41 55                	push   %r13
 2f6a997:	41 54                	push   %r12
 2f6a999:	53                   	push   %rbx
 2f6a99a:	48 81 ec b8 00 00 00 	sub    $0xb8,%rsp
 2f6a9a1:	48 8b 9e 80 02 00 00 	mov    0x280(%rsi),%rbx
 2f6a9a8:	48 83 fb 08          	cmp    $0x8,%rbx
 2f6a9ac:	0f 83 19 0c 00 00    	jae    2f6b5cb <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xc3b>
 2f6a9b2:	49 89 f7             	mov    %rsi,%r15
 2f6a9b5:	49 89 fe             	mov    %rdi,%r14
 2f6a9b8:	48 85 db             	test   %rbx,%rbx
 2f6a9bb:	74 4d                	je     2f6aa0a <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x7a>
 2f6a9bd:	f2 0f 10 5a 10       	movsd  0x10(%rdx),%xmm3
 2f6a9c2:	49 8d 47 18          	lea    0x18(%r15),%rax
 2f6a9c6:	f2 41 0f 10 87 d8 01 	movsd  0x1d8(%r15),%xmm0
 2f6a9cd:	00 00 
 2f6a9cf:	f2 41 0f 10 8f 18 03 	movsd  0x318(%r15),%xmm1
 2f6a9d6:	00 00 
 2f6a9d8:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6a9dc:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6a9e2:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f6a9e6:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6a9ed:	00 
 2f6a9ee:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6a9f4:	74 21                	je     2f6aa17 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x87>
 2f6a9f6:	f2 41 0f 10 af 10 02 	movsd  0x210(%r15),%xmm5
 2f6a9fd:	00 00 
 2f6a9ff:	f2 41 0f 10 87 18 02 	movsd  0x218(%r15),%xmm0
 2f6aa06:	00 00 
 2f6aa08:	eb 21                	jmp    2f6aa2b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x9b>
 2f6aa0a:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6aa0e:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6aa12:	e9 84 01 00 00       	jmp    2f6ab9b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x20b>
 2f6aa17:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f6aa1b:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6aa1f:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6aa23:	66 0f 28 c4          	movapd %xmm4,%xmm0
 2f6aa27:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6aa2b:	0f 10 08             	movups (%rax),%xmm1
 2f6aa2e:	0f 10 50 10          	movups 0x10(%rax),%xmm2
 2f6aa32:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6aa37:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6aa3c:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6aa42:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6aa47:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6aa4d:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f6aa51:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6aa55:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6aa59:	76 13                	jbe    2f6aa6e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xde>
 2f6aa5b:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6aa61:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6aa66:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6aa6a:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6aa6e:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6aa72:	76 0d                	jbe    2f6aa81 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xf1>
 2f6aa74:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6aa79:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6aa7f:	eb 04                	jmp    2f6aa85 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xf5>
 2f6aa81:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6aa85:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6aa8b:	f2 0f 11 64 24 20    	movsd  %xmm4,0x20(%rsp)
 2f6aa91:	f2 0f 11 9c 24 88 00 	movsd  %xmm3,0x88(%rsp)
 2f6aa98:	00 00 
 2f6aa9a:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6aa9e:	76 0b                	jbe    2f6aaab <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x11b>
 2f6aaa0:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6aaa6:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6aaab:	4c 8d 64 24 08       	lea    0x8(%rsp),%r12
 2f6aab0:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6aab7:	00 
 2f6aab8:	49 89 e5             	mov    %rsp,%r13
 2f6aabb:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6aac2:	00 
 2f6aac3:	48 8d 6c 24 38       	lea    0x38(%rsp),%rbp
 2f6aac8:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6aacf:	00 
 2f6aad0:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6aad5:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6aadc:	00 
 2f6aadd:	e8 ae 26 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6aae2:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f6aae6:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6aaec:	f2 0f 10 4c 24 68    	movsd  0x68(%rsp),%xmm1
 2f6aaf2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6aaf6:	66 0f 2e c2          	ucomisd %xmm2,%xmm0
 2f6aafa:	75 02                	jne    2f6aafe <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x16e>
 2f6aafc:	7b 4c                	jnp    2f6ab4a <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x1ba>
 2f6aafe:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6ab03:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6ab0a:	00 
 2f6ab0b:	f2 0f 11 8c 24 80 00 	movsd  %xmm1,0x80(%rsp)
 2f6ab12:	00 00 
 2f6ab14:	f2 0f 11 5c 24 48    	movsd  %xmm3,0x48(%rsp)
 2f6ab1a:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f6ab20:	e8 6b 26 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6ab25:	f2 0f 10 5c 24 48    	movsd  0x48(%rsp),%xmm3
 2f6ab2b:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6ab2f:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6ab36:	00 00 
 2f6ab38:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f6ab3c:	f2 0f 10 64 24 30    	movsd  0x30(%rsp),%xmm4
 2f6ab42:	f2 0f 59 e0          	mulsd  %xmm0,%xmm4
 2f6ab46:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f6ab4a:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f6ab4e:	f2 0f 10 64 24 18    	movsd  0x18(%rsp),%xmm4
 2f6ab54:	f2 0f 58 64 24 28    	addsd  0x28(%rsp),%xmm4
 2f6ab5a:	f2 0f 10 1d a6 b9 09 	movsd  -0x2f6465a(%rip),%xmm3        # 6508 <__abi_tag+0x620c>
 2f6ab61:	fd 
 2f6ab62:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6ab66:	f2 0f c2 c4 02       	cmplesd %xmm4,%xmm0
 2f6ab6b:	66 0f 54 c3          	andpd  %xmm3,%xmm0
 2f6ab6f:	f2 0f 10 5c 24 20    	movsd  0x20(%rsp),%xmm3
 2f6ab75:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f6ab79:	f2 0f 10 64 24 10    	movsd  0x10(%rsp),%xmm4
 2f6ab7f:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f6ab83:	f2 41 0f 11 9f 10 02 	movsd  %xmm3,0x210(%r15)
 2f6ab8a:	00 00 
 2f6ab8c:	f2 41 0f 11 a7 18 02 	movsd  %xmm4,0x218(%r15)
 2f6ab93:	00 00 
 2f6ab95:	48 83 fb 01          	cmp    $0x1,%rbx
 2f6ab99:	75 5e                	jne    2f6abf9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x269>
 2f6ab9b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6ab9f:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6aba3:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6aba7:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6abab:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6abaf:	41 c6 87 50 03 00 00 	movb   $0x1,0x350(%r15)
 2f6abb6:	01 
 2f6abb7:	f2 41 0f 11 0e       	movsd  %xmm1,(%r14)
 2f6abbc:	f2 41 0f 11 56 08    	movsd  %xmm2,0x8(%r14)
 2f6abc2:	f2 41 0f 11 5e 10    	movsd  %xmm3,0x10(%r14)
 2f6abc8:	f2 41 0f 11 66 18    	movsd  %xmm4,0x18(%r14)
 2f6abce:	f2 41 0f 11 6e 20    	movsd  %xmm5,0x20(%r14)
 2f6abd4:	f2 41 0f 11 7e 28    	movsd  %xmm7,0x28(%r14)
 2f6abda:	f2 41 0f 11 76 30    	movsd  %xmm6,0x30(%r14)
 2f6abe0:	49 89 5e 38          	mov    %rbx,0x38(%r14)
 2f6abe4:	4c 89 f0             	mov    %r14,%rax
 2f6abe7:	48 81 c4 b8 00 00 00 	add    $0xb8,%rsp
 2f6abee:	5b                   	pop    %rbx
 2f6abef:	41 5c                	pop    %r12
 2f6abf1:	41 5d                	pop    %r13
 2f6abf3:	41 5e                	pop    %r14
 2f6abf5:	41 5f                	pop    %r15
 2f6abf7:	5d                   	pop    %rbp
 2f6abf8:	c3                   	ret
 2f6abf9:	f2 41 0f 10 87 e0 01 	movsd  0x1e0(%r15),%xmm0
 2f6ac00:	00 00 
 2f6ac02:	f2 41 0f 10 97 20 03 	movsd  0x320(%r15),%xmm2
 2f6ac09:	00 00 
 2f6ac0b:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6ac12:	00 00 
 2f6ac14:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6ac1a:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6ac1e:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6ac25:	00 
 2f6ac26:	f2 0f 11 8c 24 80 00 	movsd  %xmm1,0x80(%rsp)
 2f6ac2d:	00 00 
 2f6ac2f:	f2 0f 11 54 24 28    	movsd  %xmm2,0x28(%rsp)
 2f6ac35:	74 14                	je     2f6ac4b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x2bb>
 2f6ac37:	f2 41 0f 10 a7 20 02 	movsd  0x220(%r15),%xmm4
 2f6ac3e:	00 00 
 2f6ac40:	f2 41 0f 10 87 28 02 	movsd  0x228(%r15),%xmm0
 2f6ac47:	00 00 
 2f6ac49:	eb 18                	jmp    2f6ac63 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x2d3>
 2f6ac4b:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6ac4f:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f6ac53:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f6ac57:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6ac5b:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6ac5f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ac63:	41 0f 10 4f 38       	movups 0x38(%r15),%xmm1
 2f6ac68:	41 0f 10 57 48       	movups 0x48(%r15),%xmm2
 2f6ac6d:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6ac72:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6ac77:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6ac7d:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6ac82:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6ac88:	66 0f 2e dc          	ucomisd %xmm4,%xmm3
 2f6ac8c:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6ac90:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6ac94:	76 13                	jbe    2f6aca9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x319>
 2f6ac96:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6ac9c:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6aca1:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6aca5:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6aca9:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6acad:	76 1f                	jbe    2f6acce <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x33e>
 2f6acaf:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6acb4:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6acba:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6acc0:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6acc6:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6acca:	77 18                	ja     2f6ace4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x354>
 2f6accc:	eb 21                	jmp    2f6acef <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x35f>
 2f6acce:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6acd2:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6acd8:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6acde:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6ace2:	76 0b                	jbe    2f6acef <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x35f>
 2f6ace4:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6acea:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6acef:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6acf6:	00 
 2f6acf7:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6acfe:	00 
 2f6acff:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6ad06:	00 
 2f6ad07:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6ad0c:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6ad13:	00 
 2f6ad14:	e8 77 24 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6ad19:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6ad1d:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6ad23:	f2 0f 10 54 24 68    	movsd  0x68(%rsp),%xmm2
 2f6ad29:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6ad2d:	66 0f 2e c3          	ucomisd %xmm3,%xmm0
 2f6ad31:	75 02                	jne    2f6ad35 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x3a5>
 2f6ad33:	7b 46                	jnp    2f6ad7b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x3eb>
 2f6ad35:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6ad3a:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6ad41:	00 
 2f6ad42:	f2 0f 11 54 24 48    	movsd  %xmm2,0x48(%rsp)
 2f6ad48:	f2 0f 11 4c 24 30    	movsd  %xmm1,0x30(%rsp)
 2f6ad4e:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f6ad54:	e8 37 24 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6ad59:	f2 0f 10 4c 24 30    	movsd  0x30(%rsp),%xmm1
 2f6ad5f:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6ad63:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6ad69:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ad6d:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6ad73:	f2 0f 59 e0          	mulsd  %xmm0,%xmm4
 2f6ad77:	f2 0f 58 cc          	addsd  %xmm4,%xmm1
 2f6ad7b:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
 2f6ad7f:	f2 0f 10 64 24 18    	movsd  0x18(%rsp),%xmm4
 2f6ad85:	f2 0f 58 64 24 28    	addsd  0x28(%rsp),%xmm4
 2f6ad8b:	f2 0f 10 0d 75 b7 09 	movsd  -0x2f6488b(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6ad92:	fd 
 2f6ad93:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6ad97:	f2 0f c2 c4 02       	cmplesd %xmm4,%xmm0
 2f6ad9c:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6ada0:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6ada6:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6adaa:	f2 0f 10 64 24 10    	movsd  0x10(%rsp),%xmm4
 2f6adb0:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f6adb4:	f2 41 0f 11 8f 20 02 	movsd  %xmm1,0x220(%r15)
 2f6adbb:	00 00 
 2f6adbd:	f2 41 0f 11 a7 28 02 	movsd  %xmm4,0x228(%r15)
 2f6adc4:	00 00 
 2f6adc6:	48 83 fb 02          	cmp    $0x2,%rbx
 2f6adca:	75 1e                	jne    2f6adea <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x45a>
 2f6adcc:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6add0:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6add4:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6add8:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6addc:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6ade3:	00 00 
 2f6ade5:	e9 c5 fd ff ff       	jmp    2f6abaf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6adea:	f2 41 0f 10 87 e8 01 	movsd  0x1e8(%r15),%xmm0
 2f6adf1:	00 00 
 2f6adf3:	f2 41 0f 10 8f 28 03 	movsd  0x328(%r15),%xmm1
 2f6adfa:	00 00 
 2f6adfc:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6ae03:	00 00 
 2f6ae05:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6ae0b:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6ae0f:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6ae16:	00 
 2f6ae17:	f2 0f 11 54 24 48    	movsd  %xmm2,0x48(%rsp)
 2f6ae1d:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6ae23:	74 14                	je     2f6ae39 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x4a9>
 2f6ae25:	f2 41 0f 10 a7 30 02 	movsd  0x230(%r15),%xmm4
 2f6ae2c:	00 00 
 2f6ae2e:	f2 41 0f 10 87 38 02 	movsd  0x238(%r15),%xmm0
 2f6ae35:	00 00 
 2f6ae37:	eb 14                	jmp    2f6ae4d <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x4bd>
 2f6ae39:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6ae3d:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f6ae41:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6ae45:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6ae49:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ae4d:	41 0f 10 4f 58       	movups 0x58(%r15),%xmm1
 2f6ae52:	41 0f 10 57 68       	movups 0x68(%r15),%xmm2
 2f6ae57:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6ae5c:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6ae61:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6ae67:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6ae6c:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6ae72:	66 0f 2e dc          	ucomisd %xmm4,%xmm3
 2f6ae76:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6ae7a:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6ae7e:	76 13                	jbe    2f6ae93 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x503>
 2f6ae80:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6ae86:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6ae8b:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6ae8f:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6ae93:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6ae97:	76 1f                	jbe    2f6aeb8 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x528>
 2f6ae99:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6ae9e:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6aea4:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6aeaa:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6aeb0:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6aeb4:	77 18                	ja     2f6aece <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x53e>
 2f6aeb6:	eb 21                	jmp    2f6aed9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x549>
 2f6aeb8:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6aebc:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6aec2:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6aec8:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6aecc:	76 0b                	jbe    2f6aed9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x549>
 2f6aece:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6aed4:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6aed9:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6aee0:	00 
 2f6aee1:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6aee8:	00 
 2f6aee9:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6aef0:	00 
 2f6aef1:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6aef6:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6aefd:	00 
 2f6aefe:	e8 8d 22 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6af03:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6af07:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6af0d:	f2 0f 10 5c 24 68    	movsd  0x68(%rsp),%xmm3
 2f6af13:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6af17:	66 0f 2e c4          	ucomisd %xmm4,%xmm0
 2f6af1b:	75 02                	jne    2f6af1f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x58f>
 2f6af1d:	7b 46                	jnp    2f6af65 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x5d5>
 2f6af1f:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6af24:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6af2b:	00 
 2f6af2c:	f2 0f 11 5c 24 30    	movsd  %xmm3,0x30(%rsp)
 2f6af32:	f2 0f 11 4c 24 40    	movsd  %xmm1,0x40(%rsp)
 2f6af38:	f2 0f 11 44 24 78    	movsd  %xmm0,0x78(%rsp)
 2f6af3e:	e8 4d 22 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6af43:	f2 0f 10 4c 24 40    	movsd  0x40(%rsp),%xmm1
 2f6af49:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6af4d:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6af53:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6af57:	f2 0f 10 54 24 78    	movsd  0x78(%rsp),%xmm2
 2f6af5d:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6af61:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6af65:	f2 0f 59 d9          	mulsd  %xmm1,%xmm3
 2f6af69:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6af6f:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6af75:	f2 0f 10 0d 8b b5 09 	movsd  -0x2f64a75(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6af7c:	fd 
 2f6af7d:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6af81:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6af86:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6af8a:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6af90:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6af94:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6af9a:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6af9e:	f2 41 0f 11 8f 30 02 	movsd  %xmm1,0x230(%r15)
 2f6afa5:	00 00 
 2f6afa7:	f2 41 0f 11 97 38 02 	movsd  %xmm2,0x238(%r15)
 2f6afae:	00 00 
 2f6afb0:	48 83 fb 03          	cmp    $0x3,%rbx
 2f6afb4:	75 20                	jne    2f6afd6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x646>
 2f6afb6:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6afba:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6afbe:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6afc2:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6afc9:	00 00 
 2f6afcb:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6afd1:	e9 d9 fb ff ff       	jmp    2f6abaf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6afd6:	f2 41 0f 10 87 f0 01 	movsd  0x1f0(%r15),%xmm0
 2f6afdd:	00 00 
 2f6afdf:	f2 41 0f 10 8f 30 03 	movsd  0x330(%r15),%xmm1
 2f6afe6:	00 00 
 2f6afe8:	f2 0f 10 a4 24 88 00 	movsd  0x88(%rsp),%xmm4
 2f6afef:	00 00 
 2f6aff1:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6aff7:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f6affb:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b002:	00 
 2f6b003:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6b009:	74 14                	je     2f6b01f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x68f>
 2f6b00b:	f2 41 0f 10 af 40 02 	movsd  0x240(%r15),%xmm5
 2f6b012:	00 00 
 2f6b014:	f2 41 0f 10 87 48 02 	movsd  0x248(%r15),%xmm0
 2f6b01b:	00 00 
 2f6b01d:	eb 14                	jmp    2f6b033 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6a3>
 2f6b01f:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f6b023:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6b027:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6b02b:	66 0f 28 c4          	movapd %xmm4,%xmm0
 2f6b02f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b033:	41 0f 10 4f 78       	movups 0x78(%r15),%xmm1
 2f6b038:	41 0f 10 97 88 00 00 	movups 0x88(%r15),%xmm2
 2f6b03f:	00 
 2f6b040:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6b045:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6b04a:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6b050:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6b055:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6b05b:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f6b05f:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6b063:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6b067:	76 13                	jbe    2f6b07c <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6ec>
 2f6b069:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6b06f:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6b074:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6b078:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6b07c:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6b080:	76 0d                	jbe    2f6b08f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6ff>
 2f6b082:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6b087:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6b08d:	eb 04                	jmp    2f6b093 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x703>
 2f6b08f:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6b093:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6b099:	f2 0f 11 64 24 20    	movsd  %xmm4,0x20(%rsp)
 2f6b09f:	f2 0f 11 5c 24 30    	movsd  %xmm3,0x30(%rsp)
 2f6b0a5:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6b0a9:	76 0b                	jbe    2f6b0b6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x726>
 2f6b0ab:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6b0b1:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6b0b6:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6b0bd:	00 
 2f6b0be:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6b0c5:	00 
 2f6b0c6:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6b0cd:	00 
 2f6b0ce:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6b0d3:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b0da:	00 
 2f6b0db:	e8 b0 20 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b0e0:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b0e4:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6b0ea:	f2 0f 10 64 24 68    	movsd  0x68(%rsp),%xmm4
 2f6b0f0:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6b0f4:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f6b0f8:	75 02                	jne    2f6b0fc <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x76c>
 2f6b0fa:	7b 4c                	jnp    2f6b148 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x7b8>
 2f6b0fc:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6b101:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b108:	00 
 2f6b109:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f6b10f:	f2 0f 11 4c 24 78    	movsd  %xmm1,0x78(%rsp)
 2f6b115:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f6b11c:	00 00 
 2f6b11e:	e8 6d 20 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b123:	f2 0f 10 4c 24 78    	movsd  0x78(%rsp),%xmm1
 2f6b129:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6b12d:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b133:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b137:	f2 0f 10 94 24 a8 00 	movsd  0xa8(%rsp),%xmm2
 2f6b13e:	00 00 
 2f6b140:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6b144:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6b148:	f2 0f 59 e1          	mulsd  %xmm1,%xmm4
 2f6b14c:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6b152:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6b158:	f2 0f 10 0d a8 b3 09 	movsd  -0x2f64c58(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b15f:	fd 
 2f6b160:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b164:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b169:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b16d:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6b173:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b177:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6b17d:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b181:	f2 41 0f 11 8f 40 02 	movsd  %xmm1,0x240(%r15)
 2f6b188:	00 00 
 2f6b18a:	f2 41 0f 11 97 48 02 	movsd  %xmm2,0x248(%r15)
 2f6b191:	00 00 
 2f6b193:	48 83 fb 04          	cmp    $0x4,%rbx
 2f6b197:	75 22                	jne    2f6b1bb <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x82b>
 2f6b199:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6b19d:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6b1a1:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b1a8:	00 00 
 2f6b1aa:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b1b0:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b1b6:	e9 f4 f9 ff ff       	jmp    2f6abaf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6b1bb:	f2 41 0f 10 87 f8 01 	movsd  0x1f8(%r15),%xmm0
 2f6b1c2:	00 00 
 2f6b1c4:	f2 41 0f 10 8f 38 03 	movsd  0x338(%r15),%xmm1
 2f6b1cb:	00 00 
 2f6b1cd:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6b1d4:	00 00 
 2f6b1d6:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6b1dc:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6b1e0:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b1e7:	00 
 2f6b1e8:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6b1ee:	74 14                	je     2f6b204 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x874>
 2f6b1f0:	f2 41 0f 10 af 50 02 	movsd  0x250(%r15),%xmm5
 2f6b1f7:	00 00 
 2f6b1f9:	f2 41 0f 10 87 58 02 	movsd  0x258(%r15),%xmm0
 2f6b200:	00 00 
 2f6b202:	eb 14                	jmp    2f6b218 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x888>
 2f6b204:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f6b208:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6b20c:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6b210:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6b214:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b218:	41 0f 10 8f 98 00 00 	movups 0x98(%r15),%xmm1
 2f6b21f:	00 
 2f6b220:	41 0f 10 97 a8 00 00 	movups 0xa8(%r15),%xmm2
 2f6b227:	00 
 2f6b228:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6b22d:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6b232:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6b238:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6b23d:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6b243:	66 0f 2e dd          	ucomisd %xmm5,%xmm3
 2f6b247:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6b24b:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6b24f:	76 13                	jbe    2f6b264 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8d4>
 2f6b251:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6b257:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6b25c:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6b260:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6b264:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6b268:	76 0d                	jbe    2f6b277 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8e7>
 2f6b26a:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6b26f:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6b275:	eb 04                	jmp    2f6b27b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8eb>
 2f6b277:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6b27b:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6b281:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6b287:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f6b28d:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6b291:	76 0b                	jbe    2f6b29e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x90e>
 2f6b293:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6b299:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6b29e:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6b2a5:	00 
 2f6b2a6:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6b2ad:	00 
 2f6b2ae:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6b2b5:	00 
 2f6b2b6:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6b2bb:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b2c2:	00 
 2f6b2c3:	e8 c8 1e 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b2c8:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b2cc:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6b2d2:	f2 0f 10 6c 24 68    	movsd  0x68(%rsp),%xmm5
 2f6b2d8:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6b2dc:	66 0f 2e c6          	ucomisd %xmm6,%xmm0
 2f6b2e0:	75 02                	jne    2f6b2e4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x954>
 2f6b2e2:	7b 52                	jnp    2f6b336 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x9a6>
 2f6b2e4:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6b2e9:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b2f0:	00 
 2f6b2f1:	f2 0f 11 6c 24 78    	movsd  %xmm5,0x78(%rsp)
 2f6b2f7:	f2 0f 11 8c 24 a8 00 	movsd  %xmm1,0xa8(%rsp)
 2f6b2fe:	00 00 
 2f6b300:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f6b307:	00 00 
 2f6b309:	e8 82 1e 00 00       	call   2f6d190 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b30e:	f2 0f 10 8c 24 a8 00 	movsd  0xa8(%rsp),%xmm1
 2f6b315:	00 00 
 2f6b317:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6b31b:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b321:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b325:	f2 0f 10 94 24 b0 00 	movsd  0xb0(%rsp),%xmm2
 2f6b32c:	00 00 
 2f6b32e:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6b332:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6b336:	f2 0f 59 e9          	mulsd  %xmm1,%xmm5
 2f6b33a:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6b340:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6b346:	f2 0f 10 0d ba b1 09 	movsd  -0x2f64e46(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b34d:	fd 
 2f6b34e:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b352:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b357:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b35b:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6b361:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b365:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6b36b:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b36f:	f2 41 0f 11 8f 50 02 	movsd  %xmm1,0x250(%r15)
 2f6b376:	00 00 
 2f6b378:	f2 41 0f 11 97 58 02 	movsd  %xmm2,0x258(%r15)
 2f6b37f:	00 00 
 2f6b381:	48 83 fb 05          	cmp    $0x5,%rbx
 2f6b385:	75 24                	jne    2f6b3ab <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa1b>
 2f6b387:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6b38b:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b392:	00 00 
 2f6b394:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b39a:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b3a0:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b3a6:	e9 04 f8 ff ff       	jmp    2f6abaf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6b3ab:	f2 41 0f 10 8f 00 02 	movsd  0x200(%r15),%xmm1
 2f6b3b2:	00 00 
 2f6b3b4:	f2 41 0f 10 9f 40 03 	movsd  0x340(%r15),%xmm3
 2f6b3bb:	00 00 
 2f6b3bd:	f2 0f 10 84 24 88 00 	movsd  0x88(%rsp),%xmm0
 2f6b3c4:	00 00 
 2f6b3c6:	f2 0f 11 4c 24 20    	movsd  %xmm1,0x20(%rsp)
 2f6b3cc:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
 2f6b3d0:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b3d7:	00 
 2f6b3d8:	f2 0f 11 6c 24 78    	movsd  %xmm5,0x78(%rsp)
 2f6b3de:	f2 0f 11 5c 24 18    	movsd  %xmm3,0x18(%rsp)
 2f6b3e4:	74 14                	je     2f6b3fa <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa6a>
 2f6b3e6:	f2 41 0f 10 8f 60 02 	movsd  0x260(%r15),%xmm1
 2f6b3ed:	00 00 
 2f6b3ef:	f2 41 0f 10 97 68 02 	movsd  0x268(%r15),%xmm2
 2f6b3f6:	00 00 
 2f6b3f8:	eb 14                	jmp    2f6b40e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa7e>
 2f6b3fa:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b3fe:	f2 0f 5c cb          	subsd  %xmm3,%xmm1
 2f6b402:	f2 0f 58 db          	addsd  %xmm3,%xmm3
 2f6b406:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6b40a:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f6b40e:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f6b414:	41 0f 10 9f b8 00 00 	movups 0xb8(%r15),%xmm3
 2f6b41b:	00 
 2f6b41c:	41 0f 10 a7 c8 00 00 	movups 0xc8(%r15),%xmm4
 2f6b423:	00 
 2f6b424:	0f 29 64 24 60       	movaps %xmm4,0x60(%rsp)
 2f6b429:	0f 29 5c 24 50       	movaps %xmm3,0x50(%rsp)
 2f6b42e:	48 8d 7c 24 50       	lea    0x50(%rsp),%rdi
 2f6b433:	f2 0f 11 44 24 28    	movsd  %xmm0,0x28(%rsp)
 2f6b439:	e8 22 3a 00 00       	call   2f6ee60 <<standard::oscillator::adaa::Bank>::generate_sample>
 2f6b43e:	66 0f 28 f8          	movapd %xmm0,%xmm7
 2f6b442:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f6b448:	f2 0f 58 54 24 18    	addsd  0x18(%rsp),%xmm2
 2f6b44e:	f2 0f 10 0d b2 b0 09 	movsd  -0x2f64f4e(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b455:	fd 
 2f6b456:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b45a:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b45f:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b463:	f2 0f 10 54 24 28    	movsd  0x28(%rsp),%xmm2
 2f6b469:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b46d:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f6b473:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b477:	f2 41 0f 11 97 60 02 	movsd  %xmm2,0x260(%r15)
 2f6b47e:	00 00 
 2f6b480:	f2 41 0f 11 8f 68 02 	movsd  %xmm1,0x268(%r15)
 2f6b487:	00 00 
 2f6b489:	48 83 fb 06          	cmp    $0x6,%rbx
 2f6b48d:	75 26                	jne    2f6b4b5 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb25>
 2f6b48f:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b496:	00 00 
 2f6b498:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b49e:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b4a4:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b4aa:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b4b0:	e9 f6 f6 ff ff       	jmp    2f6abab <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21b>
 2f6b4b5:	f2 41 0f 10 8f 08 02 	movsd  0x208(%r15),%xmm1
 2f6b4bc:	00 00 
 2f6b4be:	f2 41 0f 10 9f 48 03 	movsd  0x348(%r15),%xmm3
 2f6b4c5:	00 00 
 2f6b4c7:	f2 0f 10 84 24 88 00 	movsd  0x88(%rsp),%xmm0
 2f6b4ce:	00 00 
 2f6b4d0:	f2 0f 11 4c 24 20    	movsd  %xmm1,0x20(%rsp)
 2f6b4d6:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
 2f6b4da:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b4e1:	00 
 2f6b4e2:	f2 0f 11 bc 24 a8 00 	movsd  %xmm7,0xa8(%rsp)
 2f6b4e9:	00 00 
 2f6b4eb:	f2 0f 11 5c 24 18    	movsd  %xmm3,0x18(%rsp)
 2f6b4f1:	74 14                	je     2f6b507 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb77>
 2f6b4f3:	f2 41 0f 10 8f 70 02 	movsd  0x270(%r15),%xmm1
 2f6b4fa:	00 00 
 2f6b4fc:	f2 41 0f 10 97 78 02 	movsd  0x278(%r15),%xmm2
 2f6b503:	00 00 
 2f6b505:	eb 14                	jmp    2f6b51b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb8b>
 2f6b507:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b50b:	f2 0f 5c cb          	subsd  %xmm3,%xmm1
 2f6b50f:	f2 0f 58 db          	addsd  %xmm3,%xmm3
 2f6b513:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6b517:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f6b51b:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f6b521:	41 0f 10 9f d8 00 00 	movups 0xd8(%r15),%xmm3
 2f6b528:	00 
 2f6b529:	41 0f 10 a7 e8 00 00 	movups 0xe8(%r15),%xmm4
 2f6b530:	00 
 2f6b531:	0f 29 64 24 60       	movaps %xmm4,0x60(%rsp)
 2f6b536:	0f 29 5c 24 50       	movaps %xmm3,0x50(%rsp)
 2f6b53b:	48 8d 7c 24 50       	lea    0x50(%rsp),%rdi
 2f6b540:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f6b547:	00 00 
 2f6b549:	e8 12 39 00 00       	call   2f6ee60 <<standard::oscillator::adaa::Bank>::generate_sample>
 2f6b54e:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f6b552:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f6b558:	f2 0f 58 54 24 18    	addsd  0x18(%rsp),%xmm2
 2f6b55e:	f2 0f 10 0d a2 af 09 	movsd  -0x2f6505e(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b565:	fd 
 2f6b566:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b56a:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b56f:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b573:	f2 0f 10 94 24 88 00 	movsd  0x88(%rsp),%xmm2
 2f6b57a:	00 00 
 2f6b57c:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b580:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f6b586:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b58a:	f2 41 0f 11 97 70 02 	movsd  %xmm2,0x270(%r15)
 2f6b591:	00 00 
 2f6b593:	f2 41 0f 11 8f 78 02 	movsd  %xmm1,0x278(%r15)
 2f6b59a:	00 00 
 2f6b59c:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b5a3:	00 00 
 2f6b5a5:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b5ab:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b5b1:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b5b7:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b5bd:	f2 0f 10 bc 24 a8 00 	movsd  0xa8(%rsp),%xmm7
 2f6b5c4:	00 00 
 2f6b5c6:	e9 e4 f5 ff ff       	jmp    2f6abaf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6b5cb:	48 8d 0d fe b4 04 00 	lea    0x4b4fe(%rip),%rcx        # 2fb6ad0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x48>
 2f6b5d2:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6b5d7:	31 ff                	xor    %edi,%edi
 2f6b5d9:	48 89 de             	mov    %rbx,%rsi
 2f6b5dc:	ff 15 1e dc 04 00    	call   *0x4dc1e(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6b5e2:	cc                   	int3
 2f6b5e3:	cc                   	int3
 2f6b5e4:	cc                   	int3
 2f6b5e5:	cc                   	int3
 2f6b5e6:	cc                   	int3
 2f6b5e7:	cc                   	int3
 2f6b5e8:	cc                   	int3
 2f6b5e9:	cc                   	int3
 2f6b5ea:	cc                   	int3
 2f6b5eb:	cc                   	int3
 2f6b5ec:	cc                   	int3
 2f6b5ed:	cc                   	int3
 2f6b5ee:	cc                   	int3
 2f6b5ef:	cc                   	int3


0000000002f6b5f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>:
 2f6b5f0:	53                   	push   %rbx
 2f6b5f1:	48 83 ec 40          	sub    $0x40,%rsp
 2f6b5f5:	48 89 f0             	mov    %rsi,%rax
 2f6b5f8:	48 8b b6 80 02 00 00 	mov    0x280(%rsi),%rsi
 2f6b5ff:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6b602:	0f 29 44 24 20       	movaps %xmm0,0x20(%rsp)
 2f6b607:	0f 29 44 24 10       	movaps %xmm0,0x10(%rsp)
 2f6b60c:	0f 29 04 24          	movaps %xmm0,(%rsp)
 2f6b610:	48 c7 44 24 30 00 00 	movq   $0x0,0x30(%rsp)
 2f6b617:	00 00 
 2f6b619:	80 7a 26 00          	cmpb   $0x0,0x26(%rdx)
 2f6b61d:	74 14                	je     2f6b633 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x43>
 2f6b61f:	48 89 fb             	mov    %rdi,%rbx
 2f6b622:	48 89 c6             	mov    %rax,%rsi
 2f6b625:	e8 66 f3 ff ff       	call   2f6a990 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f6b62a:	48 89 d8             	mov    %rbx,%rax
 2f6b62d:	48 83 c4 40          	add    $0x40,%rsp
 2f6b631:	5b                   	pop    %rbx
 2f6b632:	c3                   	ret
 2f6b633:	c6 80 50 03 00 00 00 	movb   $0x0,0x350(%rax)
 2f6b63a:	f2 0f 10 42 10       	movsd  0x10(%rdx),%xmm0
 2f6b63f:	66 0f e6 c8          	cvttpd2dq %xmm0,%xmm1
 2f6b643:	f3 0f e6 c9          	cvtdq2pd %xmm1,%xmm1
 2f6b647:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b64b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6b64f:	66 0f 2e c1          	ucomisd %xmm1,%xmm0
 2f6b653:	0f 85 21 02 00 00    	jne    2f6b87a <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x28a>
 2f6b659:	0f 8a 1b 02 00 00    	jp     2f6b87a <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x28a>
 2f6b65f:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6b663:	0f 83 a7 04 00 00    	jae    2f6bb10 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x520>
 2f6b669:	48 85 f6             	test   %rsi,%rsi
 2f6b66c:	0f 84 56 04 00 00    	je     2f6bac8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b672:	0f b6 4a 24          	movzbl 0x24(%rdx),%ecx
 2f6b676:	31 d2                	xor    %edx,%edx
 2f6b678:	f2 0f 10 05 d0 ae 09 	movsd  -0x2f65130(%rip),%xmm0        # 6550 <__abi_tag+0x6254>
 2f6b67f:	fd 
 2f6b680:	66 0f 28 0d 68 b0 09 	movapd -0x2f64f98(%rip),%xmm1        # 66f0 <__abi_tag+0x63f4>
 2f6b687:	fd 
 2f6b688:	f2 0f 10 15 d0 ae 09 	movsd  -0x2f65130(%rip),%xmm2        # 6560 <__abi_tag+0x6264>
 2f6b68f:	fd 
 2f6b690:	f2 0f 10 1d a0 af 09 	movsd  -0x2f65060(%rip),%xmm3        # 6638 <__abi_tag+0x633c>
 2f6b697:	fd 
 2f6b698:	f2 0f 10 25 f0 ae 09 	movsd  -0x2f65110(%rip),%xmm4        # 6590 <__abi_tag+0x6294>
 2f6b69f:	fd 
 2f6b6a0:	4c 8d 0d c1 0a 83 ff 	lea    -0x7cf53f(%rip),%r9        # 279c168 <anon.bbcb65342f60536e88145e2e5499778a.12.llvm.14104653537066886774>
 2f6b6a7:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6b6ab:	66 0f 28 35 3d b0 09 	movapd -0x2f64fc3(%rip),%xmm6        # 66f0 <__abi_tag+0x63f4>
 2f6b6b2:	fd 
 2f6b6b3:	66 0f 28 3d 95 b5 09 	movapd -0x2f64a6b(%rip),%xmm7        # 6c50 <__abi_tag+0x6954>
 2f6b6ba:	fd 
 2f6b6bb:	49 89 f2             	mov    %rsi,%r10
 2f6b6be:	eb 3b                	jmp    2f6b6fb <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x10b>
 2f6b6c0:	66 44 0f 28 ca       	movapd %xmm2,%xmm9
 2f6b6c5:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f6b6ca:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f6b6cf:	f2 44 0f 10 84 90 10 	movsd  0x110(%rax,%rdx,4),%xmm8
 2f6b6d6:	01 00 00 
 2f6b6d9:	66 44 0f 54 c6       	andpd  %xmm6,%xmm8
 2f6b6de:	66 45 0f 56 c1       	orpd   %xmm9,%xmm8
 2f6b6e3:	f2 45 0f 59 c2       	mulsd  %xmm10,%xmm8
 2f6b6e8:	f2 44 0f 11 04 14    	movsd  %xmm8,(%rsp,%rdx,1)
 2f6b6ee:	48 83 c2 08          	add    $0x8,%rdx
 2f6b6f2:	49 ff ca             	dec    %r10
 2f6b6f5:	0f 84 cd 03 00 00    	je     2f6bac8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b6fb:	f2 44 0f 10 84 10 d8 	movsd  0x1d8(%rax,%rdx,1),%xmm8
 2f6b702:	01 00 00 
 2f6b705:	66 45 0f 28 d0       	movapd %xmm8,%xmm10
 2f6b70a:	f2 44 0f 58 d0       	addsd  %xmm0,%xmm10
 2f6b70f:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f6b714:	66 44 0f 28 ca       	movapd %xmm2,%xmm9
 2f6b719:	f2 45 0f 5c ca       	subsd  %xmm10,%xmm9
 2f6b71e:	66 45 0f 28 d1       	movapd %xmm9,%xmm10
 2f6b723:	f2 44 0f 58 d3       	addsd  %xmm3,%xmm10
 2f6b728:	80 f9 03             	cmp    $0x3,%cl
 2f6b72b:	74 0f                	je     2f6b73c <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x14c>
 2f6b72d:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f6b732:	66 44 0f 28 cc       	movapd %xmm4,%xmm9
 2f6b737:	f2 45 0f 5c ca       	subsd  %xmm10,%xmm9
 2f6b73c:	48 8b 9c 90 f8 00 00 	mov    0xf8(%rax,%rdx,4),%rbx
 2f6b743:	00 
 2f6b744:	f2 44 0f 10 5b 08    	movsd  0x8(%rbx),%xmm11
 2f6b74a:	f2 45 0f 59 d9       	mulsd  %xmm9,%xmm11
 2f6b74f:	f2 45 0f 2c db       	cvttsd2si %xmm11,%r11d
 2f6b754:	4d 63 c3             	movslq %r11d,%r8
 2f6b757:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b75b:	4c 03 03             	add    (%rbx),%r8
 2f6b75e:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b765:	0f 83 8c 03 00 00    	jae    2f6baf7 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b76b:	45 0f 57 d2          	xorps  %xmm10,%xmm10
 2f6b76f:	f2 45 0f 2a d3       	cvtsi2sd %r11d,%xmm10
 2f6b774:	f3 47 0f 10 24 08    	movss  (%r8,%r9,1),%xmm12
 2f6b77a:	f3 47 0f 10 6c 08 04 	movss  0x4(%r8,%r9,1),%xmm13
 2f6b781:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b786:	f3 45 0f 5a ed       	cvtss2sd %xmm13,%xmm13
 2f6b78b:	f2 45 0f 5c da       	subsd  %xmm10,%xmm11
 2f6b790:	f3 47 0f 10 54 08 08 	movss  0x8(%r8,%r9,1),%xmm10
 2f6b797:	45 0f 57 f6          	xorps  %xmm14,%xmm14
 2f6b79b:	f3 45 0f 5a f2       	cvtss2sd %xmm10,%xmm14
 2f6b7a0:	f3 47 0f 10 54 08 0c 	movss  0xc(%r8,%r9,1),%xmm10
 2f6b7a7:	f3 45 0f 5a d2       	cvtss2sd %xmm10,%xmm10
 2f6b7ac:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b7b1:	f2 45 0f 58 d6       	addsd  %xmm14,%xmm10
 2f6b7b6:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b7bb:	f2 45 0f 58 d5       	addsd  %xmm13,%xmm10
 2f6b7c0:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b7c5:	f2 45 0f 58 d4       	addsd  %xmm12,%xmm10
 2f6b7ca:	f2 44 0f 10 9c 90 08 	movsd  0x108(%rax,%rdx,4),%xmm11
 2f6b7d1:	01 00 00 
 2f6b7d4:	66 44 0f 2e dd       	ucomisd %xmm5,%xmm11
 2f6b7d9:	75 06                	jne    2f6b7e1 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x1f1>
 2f6b7db:	0f 8b df fe ff ff    	jnp    2f6b6c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f6b7e1:	48 8b 9c 90 00 01 00 	mov    0x100(%rax,%rdx,4),%rbx
 2f6b7e8:	00 
 2f6b7e9:	f2 44 0f 59 4b 08    	mulsd  0x8(%rbx),%xmm9
 2f6b7ef:	f2 45 0f 2c d9       	cvttsd2si %xmm9,%r11d
 2f6b7f4:	4d 63 c3             	movslq %r11d,%r8
 2f6b7f7:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b7fb:	4c 03 03             	add    (%rbx),%r8
 2f6b7fe:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b805:	0f 83 ec 02 00 00    	jae    2f6baf7 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b80b:	45 0f 57 e4          	xorps  %xmm12,%xmm12
 2f6b80f:	f2 45 0f 2a e3       	cvtsi2sd %r11d,%xmm12
 2f6b814:	f3 47 0f 10 2c 08    	movss  (%r8,%r9,1),%xmm13
 2f6b81a:	f3 47 0f 10 74 08 04 	movss  0x4(%r8,%r9,1),%xmm14
 2f6b821:	f3 45 0f 5a ed       	cvtss2sd %xmm13,%xmm13
 2f6b826:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6b82b:	f2 45 0f 5c cc       	subsd  %xmm12,%xmm9
 2f6b830:	f3 47 0f 10 64 08 08 	movss  0x8(%r8,%r9,1),%xmm12
 2f6b837:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b83c:	f3 47 0f 10 7c 08 0c 	movss  0xc(%r8,%r9,1),%xmm15
 2f6b843:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6b848:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b84d:	f2 45 0f 58 fc       	addsd  %xmm12,%xmm15
 2f6b852:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b857:	f2 45 0f 58 fe       	addsd  %xmm14,%xmm15
 2f6b85c:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b861:	f2 45 0f 58 fd       	addsd  %xmm13,%xmm15
 2f6b866:	f2 45 0f 5c fa       	subsd  %xmm10,%xmm15
 2f6b86b:	f2 45 0f 59 df       	mulsd  %xmm15,%xmm11
 2f6b870:	f2 45 0f 58 d3       	addsd  %xmm11,%xmm10
 2f6b875:	e9 46 fe ff ff       	jmp    2f6b6c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f6b87a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6b87e:	0f 83 a0 02 00 00    	jae    2f6bb24 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x534>
 2f6b884:	48 85 f6             	test   %rsi,%rsi
 2f6b887:	0f 84 3b 02 00 00    	je     2f6bac8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b88d:	0f b6 4a 24          	movzbl 0x24(%rdx),%ecx
 2f6b891:	31 d2                	xor    %edx,%edx
 2f6b893:	f2 0f 10 15 6d ac 09 	movsd  -0x2f65393(%rip),%xmm2        # 6508 <__abi_tag+0x620c>
 2f6b89a:	fd 
 2f6b89b:	66 0f 28 25 4d ae 09 	movapd -0x2f651b3(%rip),%xmm4        # 66f0 <__abi_tag+0x63f4>
 2f6b8a2:	fd 
 2f6b8a3:	f2 0f 10 2d b5 ac 09 	movsd  -0x2f6534b(%rip),%xmm5        # 6560 <__abi_tag+0x6264>
 2f6b8aa:	fd 
 2f6b8ab:	f2 0f 10 35 85 ad 09 	movsd  -0x2f6527b(%rip),%xmm6        # 6638 <__abi_tag+0x633c>
 2f6b8b2:	fd 
 2f6b8b3:	4c 8d 0d ae 08 83 ff 	lea    -0x7cf752(%rip),%r9        # 279c168 <anon.bbcb65342f60536e88145e2e5499778a.12.llvm.14104653537066886774>
 2f6b8ba:	66 44 0f 28 05 2d ae 	movapd -0x2f651d3(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f6b8c1:	09 fd 
 2f6b8c3:	66 44 0f 28 0d 84 b3 	movapd -0x2f64c7c(%rip),%xmm9        # 6c50 <__abi_tag+0x6954>
 2f6b8ca:	09 fd 
 2f6b8cc:	49 89 f2             	mov    %rsi,%r10
 2f6b8cf:	eb 46                	jmp    2f6b917 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x327>
 2f6b8d1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6b8d8:	0f 1f 84 00 00 00 00 
 2f6b8df:	00 
 2f6b8e0:	66 0f 28 dd          	movapd %xmm5,%xmm3
 2f6b8e4:	f2 41 0f 5c da       	subsd  %xmm10,%xmm3
 2f6b8e9:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f6b8ee:	f2 0f 10 bc 90 10 01 	movsd  0x110(%rax,%rdx,4),%xmm7
 2f6b8f5:	00 00 
 2f6b8f7:	66 41 0f 54 f8       	andpd  %xmm8,%xmm7
 2f6b8fc:	66 0f 56 fb          	orpd   %xmm3,%xmm7
 2f6b900:	f2 41 0f 59 fc       	mulsd  %xmm12,%xmm7
 2f6b905:	f2 0f 11 3c 14       	movsd  %xmm7,(%rsp,%rdx,1)
 2f6b90a:	48 83 c2 08          	add    $0x8,%rdx
 2f6b90e:	49 ff ca             	dec    %r10
 2f6b911:	0f 84 b1 01 00 00    	je     2f6bac8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b917:	f2 44 0f 10 9c 10 d8 	movsd  0x1d8(%rax,%rdx,1),%xmm11
 2f6b91e:	01 00 00 
 2f6b921:	f2 44 0f 58 d8       	addsd  %xmm0,%xmm11
 2f6b926:	66 45 0f 28 d3       	movapd %xmm11,%xmm10
 2f6b92b:	f2 44 0f c2 d1 01    	cmpltsd %xmm1,%xmm10
 2f6b931:	66 44 0f 54 d2       	andpd  %xmm2,%xmm10
 2f6b936:	f2 45 0f 58 d3       	addsd  %xmm11,%xmm10
 2f6b93b:	66 44 0f 28 e2       	movapd %xmm2,%xmm12
 2f6b940:	f2 45 0f c2 e3 02    	cmplesd %xmm11,%xmm12
 2f6b946:	66 44 0f 54 e2       	andpd  %xmm2,%xmm12
 2f6b94b:	f2 45 0f 5c d4       	subsd  %xmm12,%xmm10
 2f6b950:	66 45 0f 28 e2       	movapd %xmm10,%xmm12
 2f6b955:	f2 44 0f 58 25 f2 ab 	addsd  -0x2f6540e(%rip),%xmm12        # 6550 <__abi_tag+0x6254>
 2f6b95c:	09 fd 
 2f6b95e:	66 44 0f 54 e4       	andpd  %xmm4,%xmm12
 2f6b963:	66 44 0f 28 dd       	movapd %xmm5,%xmm11
 2f6b968:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
 2f6b96d:	66 45 0f 28 e3       	movapd %xmm11,%xmm12
 2f6b972:	f2 44 0f 58 e6       	addsd  %xmm6,%xmm12
 2f6b977:	80 f9 03             	cmp    $0x3,%cl
 2f6b97a:	74 13                	je     2f6b98f <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x39f>
 2f6b97c:	66 44 0f 54 e4       	andpd  %xmm4,%xmm12
 2f6b981:	f2 44 0f 10 1d 06 ac 	movsd  -0x2f653fa(%rip),%xmm11        # 6590 <__abi_tag+0x6294>
 2f6b988:	09 fd 
 2f6b98a:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
 2f6b98f:	48 8b 9c 90 f8 00 00 	mov    0xf8(%rax,%rdx,4),%rbx
 2f6b996:	00 
 2f6b997:	f2 44 0f 10 6b 08    	movsd  0x8(%rbx),%xmm13
 2f6b99d:	f2 45 0f 59 eb       	mulsd  %xmm11,%xmm13
 2f6b9a2:	f2 45 0f 2c dd       	cvttsd2si %xmm13,%r11d
 2f6b9a7:	4d 63 c3             	movslq %r11d,%r8
 2f6b9aa:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b9ae:	4c 03 03             	add    (%rbx),%r8
 2f6b9b1:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b9b8:	0f 83 39 01 00 00    	jae    2f6baf7 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b9be:	45 0f 57 e4          	xorps  %xmm12,%xmm12
 2f6b9c2:	f2 45 0f 2a e3       	cvtsi2sd %r11d,%xmm12
 2f6b9c7:	f3 47 0f 10 34 08    	movss  (%r8,%r9,1),%xmm14
 2f6b9cd:	f3 47 0f 10 7c 08 04 	movss  0x4(%r8,%r9,1),%xmm15
 2f6b9d4:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6b9d9:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6b9de:	f2 45 0f 5c ec       	subsd  %xmm12,%xmm13
 2f6b9e3:	f3 47 0f 10 64 08 08 	movss  0x8(%r8,%r9,1),%xmm12
 2f6b9ea:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6b9ed:	f3 41 0f 5a fc       	cvtss2sd %xmm12,%xmm7
 2f6b9f2:	f3 47 0f 10 64 08 0c 	movss  0xc(%r8,%r9,1),%xmm12
 2f6b9f9:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b9fe:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6ba03:	f2 44 0f 58 e7       	addsd  %xmm7,%xmm12
 2f6ba08:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6ba0d:	f2 45 0f 58 e7       	addsd  %xmm15,%xmm12
 2f6ba12:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6ba17:	f2 45 0f 58 e6       	addsd  %xmm14,%xmm12
 2f6ba1c:	f2 44 0f 10 ac 90 08 	movsd  0x108(%rax,%rdx,4),%xmm13
 2f6ba23:	01 00 00 
 2f6ba26:	66 44 0f 2e e9       	ucomisd %xmm1,%xmm13
 2f6ba2b:	75 06                	jne    2f6ba33 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x443>
 2f6ba2d:	0f 8b ad fe ff ff    	jnp    2f6b8e0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2f0>
 2f6ba33:	48 8b 9c 90 00 01 00 	mov    0x100(%rax,%rdx,4),%rbx
 2f6ba3a:	00 
 2f6ba3b:	f2 44 0f 59 5b 08    	mulsd  0x8(%rbx),%xmm11
 2f6ba41:	f2 45 0f 2c db       	cvttsd2si %xmm11,%r11d
 2f6ba46:	4d 63 c3             	movslq %r11d,%r8
 2f6ba49:	49 c1 e0 04          	shl    $0x4,%r8
 2f6ba4d:	4c 03 03             	add    (%rbx),%r8
 2f6ba50:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6ba57:	0f 83 9a 00 00 00    	jae    2f6baf7 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6ba5d:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6ba60:	f2 41 0f 2a fb       	cvtsi2sd %r11d,%xmm7
 2f6ba65:	f3 47 0f 10 34 08    	movss  (%r8,%r9,1),%xmm14
 2f6ba6b:	f3 47 0f 10 7c 08 04 	movss  0x4(%r8,%r9,1),%xmm15
 2f6ba72:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6ba77:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6ba7c:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
 2f6ba81:	f3 43 0f 10 7c 08 08 	movss  0x8(%r8,%r9,1),%xmm7
 2f6ba88:	f3 0f 5a ff          	cvtss2sd %xmm7,%xmm7
 2f6ba8c:	f3 43 0f 10 5c 08 0c 	movss  0xc(%r8,%r9,1),%xmm3
 2f6ba93:	f3 0f 5a db          	cvtss2sd %xmm3,%xmm3
 2f6ba97:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6ba9c:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f6baa0:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6baa5:	f2 41 0f 58 df       	addsd  %xmm15,%xmm3
 2f6baaa:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6baaf:	f2 41 0f 58 de       	addsd  %xmm14,%xmm3
 2f6bab4:	f2 41 0f 5c dc       	subsd  %xmm12,%xmm3
 2f6bab9:	f2 44 0f 59 eb       	mulsd  %xmm3,%xmm13
 2f6babe:	f2 45 0f 58 e5       	addsd  %xmm13,%xmm12
 2f6bac3:	e9 18 fe ff ff       	jmp    2f6b8e0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2f0>
 2f6bac8:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
 2f6bacd:	48 89 47 30          	mov    %rax,0x30(%rdi)
 2f6bad1:	0f 28 04 24          	movaps (%rsp),%xmm0
 2f6bad5:	0f 28 4c 24 10       	movaps 0x10(%rsp),%xmm1
 2f6bada:	0f 28 54 24 20       	movaps 0x20(%rsp),%xmm2
 2f6badf:	0f 11 57 20          	movups %xmm2,0x20(%rdi)
 2f6bae3:	0f 11 4f 10          	movups %xmm1,0x10(%rdi)
 2f6bae7:	0f 11 07             	movups %xmm0,(%rdi)
 2f6baea:	48 89 77 38          	mov    %rsi,0x38(%rdi)
 2f6baee:	48 89 f8             	mov    %rdi,%rax
 2f6baf1:	48 83 c4 40          	add    $0x40,%rsp
 2f6baf5:	5b                   	pop    %rbx
 2f6baf6:	c3                   	ret
 2f6baf7:	49 8d 70 10          	lea    0x10(%r8),%rsi
 2f6bafb:	48 8d 0d e6 af 04 00 	lea    0x4afe6(%rip),%rcx        # 2fb6ae8 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x60>
 2f6bb02:	ba 90 db 7a 00       	mov    $0x7adb90,%edx
 2f6bb07:	4c 89 c7             	mov    %r8,%rdi
 2f6bb0a:	ff 15 f0 d6 04 00    	call   *0x4d6f0(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6bb10:	48 8d 0d a1 af 04 00 	lea    0x4afa1(%rip),%rcx        # 2fb6ab8 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x30>
 2f6bb17:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6bb1c:	31 ff                	xor    %edi,%edi
 2f6bb1e:	ff 15 dc d6 04 00    	call   *0x4d6dc(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6bb24:	48 8d 0d 75 af 04 00 	lea    0x4af75(%rip),%rcx        # 2fb6aa0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x18>
 2f6bb2b:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6bb30:	31 ff                	xor    %edi,%edi
 2f6bb32:	ff 15 c8 d6 04 00    	call   *0x4d6c8(%rip)        # 2fb9200 <_DYNAMIC+0x250>
 2f6bb38:	cc                   	int3
 2f6bb39:	cc                   	int3
 2f6bb3a:	cc                   	int3
 2f6bb3b:	cc                   	int3
 2f6bb3c:	cc                   	int3
 2f6bb3d:	cc                   	int3
 2f6bb3e:	cc                   	int3
 2f6bb3f:	cc                   	int3

