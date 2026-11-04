0000000002f5a300 <<standard::voice::Voice>::generate_sample>:
 2f5a300:	55                   	push   %rbp
 2f5a301:	41 57                	push   %r15
 2f5a303:	41 56                	push   %r14
 2f5a305:	41 55                	push   %r13
 2f5a307:	41 54                	push   %r12
 2f5a309:	53                   	push   %rbx
 2f5a30a:	48 81 ec 48 01 00 00 	sub    $0x148,%rsp
 2f5a311:	49 89 cd             	mov    %rcx,%r13
 2f5a314:	49 89 d7             	mov    %rdx,%r15
 2f5a317:	49 89 f6             	mov    %rsi,%r14
 2f5a31a:	49 89 fc             	mov    %rdi,%r12
 2f5a31d:	66 0f 2e 86 10 0d 00 	ucomisd 0xd10(%rsi),%xmm0
 2f5a324:	00 
 2f5a325:	66 48 0f 7e c3       	movq   %xmm0,%rbx
 2f5a32a:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f5a32f:	75 06                	jne    2f5a337 <<standard::voice::Voice>::generate_sample+0x37>
 2f5a331:	0f 8b 99 00 00 00    	jnp    2f5a3d0 <<standard::voice::Voice>::generate_sample+0xd0>
 2f5a337:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rax
 2f5a33e:	ff ff 7f 
 2f5a341:	48 21 d8             	and    %rbx,%rax
 2f5a344:	48 b9 00 00 00 00 00 	movabs $0xfff0000000000000,%rcx
 2f5a34b:	00 f0 ff 
 2f5a34e:	48 01 c1             	add    %rax,%rcx
 2f5a351:	48 c1 e9 35          	shr    $0x35,%rcx
 2f5a355:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5a35b:	0f 92 c0             	setb   %al
 2f5a35e:	48 85 db             	test   %rbx,%rbx
 2f5a361:	0f 99 c1             	setns  %cl
 2f5a364:	20 c1                	and    %al,%cl
 2f5a366:	48 8d 43 ff          	lea    -0x1(%rbx),%rax
 2f5a36a:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffff,%rdx
 2f5a371:	ff 0f 00 
 2f5a374:	48 39 d0             	cmp    %rdx,%rax
 2f5a377:	0f 92 c0             	setb   %al
 2f5a37a:	08 c8                	or     %cl,%al
 2f5a37c:	0f 84 e9 1b 00 00    	je     2f5bf6b <<standard::voice::Voice>::generate_sample+0x1c6b>
 2f5a382:	41 c6 86 e6 0d 00 00 	movb   $0x0,0xde6(%r14)
 2f5a389:	00 
 2f5a38a:	f2 41 0f 11 86 10 0d 	movsd  %xmm0,0xd10(%r14)
 2f5a391:	00 00 
 2f5a393:	49 8d b6 20 0d 00 00 	lea    0xd20(%r14),%rsi
 2f5a39a:	f2 41 0f 10 8e 18 0d 	movsd  0xd18(%r14),%xmm1
 2f5a3a1:	00 00 
 2f5a3a3:	4c 89 f7             	mov    %r14,%rdi
 2f5a3a6:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a3ab:	e8 f0 7b 01 00       	call   2f71fa0 <<standard::envelope::Envelope>::set_input>
 2f5a3b0:	49 8d be a8 01 00 00 	lea    0x1a8(%r14),%rdi
 2f5a3b7:	49 8d b6 98 0d 00 00 	lea    0xd98(%r14),%rsi
 2f5a3be:	f2 0f 10 0d 42 c1 0a 	movsd  -0x2f53ebe(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5a3c5:	fd 
 2f5a3c6:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a3cb:	e8 d0 7b 01 00       	call   2f71fa0 <<standard::envelope::Envelope>::set_input>
 2f5a3d0:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a3d4:	49 83 3e 00          	cmpq   $0x0,(%r14)
 2f5a3d8:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a3dc:	74 27                	je     2f5a405 <<standard::voice::Voice>::generate_sample+0x105>
 2f5a3de:	41 80 be 82 00 00 00 	cmpb   $0x0,0x82(%r14)
 2f5a3e5:	00 
 2f5a3e6:	0f 85 57 22 00 00    	jne    2f5c643 <<standard::voice::Voice>::generate_sample+0x2343>
 2f5a3ec:	49 83 7e 68 00       	cmpq   $0x0,0x68(%r14)
 2f5a3f1:	75 0c                	jne    2f5a3ff <<standard::voice::Voice>::generate_sample+0xff>
 2f5a3f3:	4c 89 f7             	mov    %r14,%rdi
 2f5a3f6:	e8 35 74 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5a3fb:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a3ff:	f2 41 0f 10 46 50    	movsd  0x50(%r14),%xmm0
 2f5a405:	4c 89 7c 24 08       	mov    %r15,0x8(%rsp)
 2f5a40a:	49 8d ae a8 01 00 00 	lea    0x1a8(%r14),%rbp
 2f5a411:	49 83 be a8 01 00 00 	cmpq   $0x0,0x1a8(%r14)
 2f5a418:	00 
 2f5a419:	66 0f 29 44 24 60    	movapd %xmm0,0x60(%rsp)
 2f5a41f:	74 29                	je     2f5a44a <<standard::voice::Voice>::generate_sample+0x14a>
 2f5a421:	41 80 be 2a 02 00 00 	cmpb   $0x0,0x22a(%r14)
 2f5a428:	00 
 2f5a429:	0f 85 21 22 00 00    	jne    2f5c650 <<standard::voice::Voice>::generate_sample+0x2350>
 2f5a42f:	49 83 be 10 02 00 00 	cmpq   $0x0,0x210(%r14)
 2f5a436:	00 
 2f5a437:	75 08                	jne    2f5a441 <<standard::voice::Voice>::generate_sample+0x141>
 2f5a439:	48 89 ef             	mov    %rbp,%rdi
 2f5a43c:	e8 ef 73 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5a441:	f2 41 0f 10 8e f8 01 	movsd  0x1f8(%r14),%xmm1
 2f5a448:	00 00 
 2f5a44a:	48 89 9c 24 b0 00 00 	mov    %rbx,0xb0(%rsp)
 2f5a451:	00 
 2f5a452:	41 0f b6 9e e5 0d 00 	movzbl 0xde5(%r14),%ebx
 2f5a459:	00 
 2f5a45a:	84 db                	test   %bl,%bl
 2f5a45c:	74 46                	je     2f5a4a4 <<standard::voice::Voice>::generate_sample+0x1a4>
 2f5a45e:	f2 41 0f 59 8e c0 0d 	mulsd  0xdc0(%r14),%xmm1
 2f5a465:	00 00 
 2f5a467:	66 41 0f 2e 8e c8 0d 	ucomisd 0xdc8(%r14),%xmm1
 2f5a46e:	00 00 
 2f5a470:	75 02                	jne    2f5a474 <<standard::voice::Voice>::generate_sample+0x174>
 2f5a472:	7b 30                	jnp    2f5a4a4 <<standard::voice::Voice>::generate_sample+0x1a4>
 2f5a474:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5a478:	f2 0f 5e 05 38 c1 0a 	divsd  -0x2f53ec8(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f5a47f:	fd 
 2f5a480:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f5a486:	ff 15 74 eb 05 00    	call   *0x5eb74(%rip)        # 2fb9000 <exp2@GLIBC_2.29>
 2f5a48c:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f5a492:	f2 41 0f 11 8e c8 0d 	movsd  %xmm1,0xdc8(%r14)
 2f5a499:	00 00 
 2f5a49b:	f2 41 0f 11 86 d0 0d 	movsd  %xmm0,0xdd0(%r14)
 2f5a4a2:	00 00 
 2f5a4a4:	41 80 be 80 00 00 00 	cmpb   $0x0,0x80(%r14)
 2f5a4ab:	00 
 2f5a4ac:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4b1:	0f 29 84 24 d0 00 00 	movaps %xmm0,0xd0(%rsp)
 2f5a4b8:	00 
 2f5a4b9:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4be:	0f 29 84 24 e0 00 00 	movaps %xmm0,0xe0(%rsp)
 2f5a4c5:	00 
 2f5a4c6:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4cb:	0f 29 84 24 f0 00 00 	movaps %xmm0,0xf0(%rsp)
 2f5a4d2:	00 
 2f5a4d3:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4d8:	0f 29 84 24 00 01 00 	movaps %xmm0,0x100(%rsp)
 2f5a4df:	00 
 2f5a4e0:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4e5:	0f 29 84 24 10 01 00 	movaps %xmm0,0x110(%rsp)
 2f5a4ec:	00 
 2f5a4ed:	41 0f 10 45 00       	movups 0x0(%r13),%xmm0
 2f5a4f2:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
 2f5a4f9:	00 
 2f5a4fa:	66 41 0f 10 45 00    	movupd 0x0(%r13),%xmm0
 2f5a500:	66 0f 29 84 24 30 01 	movapd %xmm0,0x130(%rsp)
 2f5a507:	00 00 
 2f5a509:	0f 84 fb 17 00 00    	je     2f5bd0a <<standard::voice::Voice>::generate_sample+0x1a0a>
 2f5a50f:	4c 89 a4 24 a8 00 00 	mov    %r12,0xa8(%rsp)
 2f5a516:	00 
 2f5a517:	41 0f b6 86 e6 0d 00 	movzbl 0xde6(%r14),%eax
 2f5a51e:	00 
 2f5a51f:	48 c7 84 24 b8 00 00 	movq   $0x0,0xb8(%rsp)
 2f5a526:	00 00 00 00 00 
 2f5a52b:	66 41 0f 10 86 e0 0c 	movupd 0xce0(%r14),%xmm0
 2f5a532:	00 00 
 2f5a534:	66 0f 11 84 24 c0 00 	movupd %xmm0,0xc0(%rsp)
 2f5a53b:	00 00 
 2f5a53d:	4d 8d ae 58 09 00 00 	lea    0x958(%r14),%r13
 2f5a544:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5a548:	31 db                	xor    %ebx,%ebx
 2f5a54a:	0f b6 e8             	movzbl %al,%ebp
 2f5a54d:	f2 44 0f 10 05 b2 bf 	movsd  -0x2f5404e(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5a554:	0a fd 
 2f5a556:	66 44 0f 28 35 91 c1 	movapd -0x2f53e6f(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5a55d:	0a fd 
 2f5a55f:	f2 44 0f 10 3d f8 c0 	movsd  -0x2f53f08(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5a566:	0a fd 
 2f5a568:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5a56e:	4c 8d 15 a3 f5 83 ff 	lea    -0x7c0a5d(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a575:	f2 44 0f 10 15 92 bf 	movsd  -0x2f5406e(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5a57c:	0a fd 
 2f5a57e:	f2 44 0f 10 0d b1 be 	movsd  -0x2f5414f(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5a585:	0a fd 
 2f5a587:	4c 8d 9c 24 d0 00 00 	lea    0xd0(%rsp),%r11
 2f5a58e:	00 
 2f5a58f:	45 31 e4             	xor    %r12d,%r12d
 2f5a592:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a596:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5a59a:	66 0f 29 4c 24 10    	movapd %xmm1,0x10(%rsp)
 2f5a5a0:	eb 34                	jmp    2f5a5d6 <<standard::voice::Voice>::generate_sample+0x2d6>
 2f5a5a2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5a5a6:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f5a5aa:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5a5ae:	66 0f 28 54 24 10    	movapd 0x10(%rsp),%xmm2
 2f5a5b4:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f5a5b8:	66 0f 29 54 24 10    	movapd %xmm2,0x10(%rsp)
 2f5a5be:	49 ff cc             	dec    %r12
 2f5a5c1:	49 81 c5 a8 fc ff ff 	add    $0xfffffffffffffca8,%r13
 2f5a5c8:	48 83 c3 d8          	add    $0xffffffffffffffd8,%rbx
 2f5a5cc:	49 83 fc fd          	cmp    $0xfffffffffffffffd,%r12
 2f5a5d0:	0f 84 52 17 00 00    	je     2f5bd28 <<standard::voice::Voice>::generate_sample+0x1a28>
 2f5a5d6:	41 c6 84 1e a7 02 00 	movb   $0x1,0x2a7(%r14,%rbx,1)
 2f5a5dd:	00 01 
 2f5a5df:	f2 41 0f 11 84 1e 90 	movsd  %xmm0,0x290(%r14,%rbx,1)
 2f5a5e6:	02 00 00 
 2f5a5e9:	4d 85 e4             	test   %r12,%r12
 2f5a5ec:	74 22                	je     2f5a610 <<standard::voice::Voice>::generate_sample+0x310>
 2f5a5ee:	f2 43 0f 10 84 e6 f0 	movsd  0xcf0(%r14,%r12,8),%xmm0
 2f5a5f5:	0c 00 00 
 2f5a5f8:	f2 0f c2 c5 04       	cmpneqsd %xmm5,%xmm0
 2f5a5fd:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5a602:	83 e0 01             	and    $0x1,%eax
 2f5a605:	eb 0b                	jmp    2f5a612 <<standard::voice::Voice>::generate_sample+0x312>
 2f5a607:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 2f5a60e:	00 00 
 2f5a610:	31 c0                	xor    %eax,%eax
 2f5a612:	4d 8d 3c 1e          	lea    (%r14,%rbx,1),%r15
 2f5a616:	49 81 c7 80 02 00 00 	add    $0x280,%r15
 2f5a61d:	41 88 84 1e a6 02 00 	mov    %al,0x2a6(%r14,%rbx,1)
 2f5a624:	00 
 2f5a625:	41 8d 44 24 02       	lea    0x2(%r12),%eax
 2f5a62a:	0f b6 c0             	movzbl %al,%eax
 2f5a62d:	0f a3 c5             	bt     %eax,%ebp
 2f5a630:	72 56                	jb     2f5a688 <<standard::voice::Voice>::generate_sample+0x388>
 2f5a632:	4c 89 ef             	mov    %r13,%rdi
 2f5a635:	4c 89 fe             	mov    %r15,%rsi
 2f5a638:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5a63d:	e8 0e 13 01 00       	call   2f6b950 <<standard::oscillator::Oscillator>::prepare_sample>
 2f5a642:	4c 8d 9c 24 d0 00 00 	lea    0xd0(%rsp),%r11
 2f5a649:	00 
 2f5a64a:	f2 44 0f 10 0d e5 bd 	movsd  -0x2f5421b(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5a651:	0a fd 
 2f5a653:	f2 44 0f 10 15 b4 be 	movsd  -0x2f5414c(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5a65a:	0a fd 
 2f5a65c:	4c 8d 15 b5 f4 83 ff 	lea    -0x7c0b4b(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a663:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5a669:	f2 44 0f 10 3d ee bf 	movsd  -0x2f54012(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5a670:	0a fd 
 2f5a672:	66 44 0f 28 35 75 c0 	movapd -0x2f53f8b(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5a679:	0a fd 
 2f5a67b:	f2 44 0f 10 05 84 be 	movsd  -0x2f5417c(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5a682:	0a fd 
 2f5a684:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5a688:	49 8d 04 1e          	lea    (%r14,%rbx,1),%rax
 2f5a68c:	f2 43 0f 10 84 e6 d8 	movsd  0xcd8(%r14,%r12,8),%xmm0
 2f5a693:	0c 00 00 
 2f5a696:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5a69a:	0f 85 a0 01 00 00    	jne    2f5a840 <<standard::voice::Voice>::generate_sample+0x540>
 2f5a6a0:	0f 8a 9a 01 00 00    	jp     2f5a840 <<standard::voice::Voice>::generate_sample+0x540>
 2f5a6a6:	f2 42 0f 10 84 e4 c8 	movsd  0xc8(%rsp,%r12,8),%xmm0
 2f5a6ad:	00 00 00 
 2f5a6b0:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5a6b4:	0f b6 88 a7 02 00 00 	movzbl 0x2a7(%rax),%ecx
 2f5a6bb:	0f 85 86 01 00 00    	jne    2f5a847 <<standard::voice::Voice>::generate_sample+0x547>
 2f5a6c1:	0f 8a 80 01 00 00    	jp     2f5a847 <<standard::voice::Voice>::generate_sample+0x547>
 2f5a6c7:	84 c9                	test   %cl,%cl
 2f5a6c9:	0f 84 be 04 00 00    	je     2f5ab8d <<standard::voice::Voice>::generate_sample+0x88d>
 2f5a6cf:	41 0f b6 84 1e a4 02 	movzbl 0x2a4(%r14,%rbx,1),%eax
 2f5a6d6:	00 00 
 2f5a6d8:	85 c0                	test   %eax,%eax
 2f5a6da:	0f 84 a9 05 00 00    	je     2f5ac89 <<standard::voice::Voice>::generate_sample+0x989>
 2f5a6e0:	83 f8 04             	cmp    $0x4,%eax
 2f5a6e3:	0f 85 c1 05 00 00    	jne    2f5acaa <<standard::voice::Voice>::generate_sample+0x9aa>
 2f5a6e9:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5a6f0:	00 
 2f5a6f1:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5a6f8:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5a6fc:	0f 83 19 1f 00 00    	jae    2f5c61b <<standard::voice::Voice>::generate_sample+0x231b>
 2f5a702:	48 85 f6             	test   %rsi,%rsi
 2f5a705:	0f 84 f5 05 00 00    	je     2f5ad00 <<standard::voice::Voice>::generate_sample+0xa00>
 2f5a70b:	49 8b 85 a8 02 00 00 	mov    0x2a8(%r13),%rax
 2f5a712:	49 8b 8d b0 02 00 00 	mov    0x2b0(%r13),%rcx
 2f5a719:	49 89 c8             	mov    %rcx,%r8
 2f5a71c:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a720:	49 8b 95 b8 02 00 00 	mov    0x2b8(%r13),%rdx
 2f5a727:	48 31 c2             	xor    %rax,%rdx
 2f5a72a:	48 89 d7             	mov    %rdx,%rdi
 2f5a72d:	48 31 cf             	xor    %rcx,%rdi
 2f5a730:	49 33 8d c0 02 00 00 	xor    0x2c0(%r13),%rcx
 2f5a737:	48 31 c8             	xor    %rcx,%rax
 2f5a73a:	4c 31 c2             	xor    %r8,%rdx
 2f5a73d:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a741:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5a745:	0f 84 be 00 00 00    	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a74b:	49 89 f8             	mov    %rdi,%r8
 2f5a74e:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a752:	48 31 c2             	xor    %rax,%rdx
 2f5a755:	48 31 f9             	xor    %rdi,%rcx
 2f5a758:	48 31 d7             	xor    %rdx,%rdi
 2f5a75b:	48 31 c8             	xor    %rcx,%rax
 2f5a75e:	4c 31 c2             	xor    %r8,%rdx
 2f5a761:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a765:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5a769:	0f 84 9a 00 00 00    	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a76f:	49 89 f8             	mov    %rdi,%r8
 2f5a772:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a776:	48 31 c2             	xor    %rax,%rdx
 2f5a779:	48 31 f9             	xor    %rdi,%rcx
 2f5a77c:	48 31 d7             	xor    %rdx,%rdi
 2f5a77f:	48 31 c8             	xor    %rcx,%rax
 2f5a782:	4c 31 c2             	xor    %r8,%rdx
 2f5a785:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a789:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5a78d:	74 7a                	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a78f:	49 89 f8             	mov    %rdi,%r8
 2f5a792:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a796:	48 31 c2             	xor    %rax,%rdx
 2f5a799:	48 31 f9             	xor    %rdi,%rcx
 2f5a79c:	48 31 d7             	xor    %rdx,%rdi
 2f5a79f:	48 31 c8             	xor    %rcx,%rax
 2f5a7a2:	4c 31 c2             	xor    %r8,%rdx
 2f5a7a5:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a7a9:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5a7ad:	74 5a                	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a7af:	49 89 f8             	mov    %rdi,%r8
 2f5a7b2:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a7b6:	48 31 c2             	xor    %rax,%rdx
 2f5a7b9:	48 31 f9             	xor    %rdi,%rcx
 2f5a7bc:	48 31 d7             	xor    %rdx,%rdi
 2f5a7bf:	48 31 c8             	xor    %rcx,%rax
 2f5a7c2:	4c 31 c2             	xor    %r8,%rdx
 2f5a7c5:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a7c9:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5a7cd:	74 3a                	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a7cf:	49 89 f8             	mov    %rdi,%r8
 2f5a7d2:	49 c1 e0 11          	shl    $0x11,%r8
 2f5a7d6:	48 31 c2             	xor    %rax,%rdx
 2f5a7d9:	48 31 f9             	xor    %rdi,%rcx
 2f5a7dc:	48 31 d7             	xor    %rdx,%rdi
 2f5a7df:	48 31 c8             	xor    %rcx,%rax
 2f5a7e2:	4c 31 c2             	xor    %r8,%rdx
 2f5a7e5:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a7e9:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5a7ed:	74 1a                	je     2f5a809 <<standard::voice::Voice>::generate_sample+0x509>
 2f5a7ef:	48 89 fe             	mov    %rdi,%rsi
 2f5a7f2:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5a7f6:	48 31 c2             	xor    %rax,%rdx
 2f5a7f9:	48 31 f9             	xor    %rdi,%rcx
 2f5a7fc:	48 31 d7             	xor    %rdx,%rdi
 2f5a7ff:	48 31 c8             	xor    %rcx,%rax
 2f5a802:	48 31 f2             	xor    %rsi,%rdx
 2f5a805:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5a809:	49 89 85 a8 02 00 00 	mov    %rax,0x2a8(%r13)
 2f5a810:	49 89 8d c0 02 00 00 	mov    %rcx,0x2c0(%r13)
 2f5a817:	49 89 bd b0 02 00 00 	mov    %rdi,0x2b0(%r13)
 2f5a81e:	49 89 95 b8 02 00 00 	mov    %rdx,0x2b8(%r13)
 2f5a825:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5a82c:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5a830:	0f 82 db 04 00 00    	jb     2f5ad11 <<standard::voice::Voice>::generate_sample+0xa11>
 2f5a836:	e9 b8 1d 00 00       	jmp    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5a83b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f5a840:	0f b6 88 a7 02 00 00 	movzbl 0x2a7(%rax),%ecx
 2f5a847:	84 c9                	test   %cl,%cl
 2f5a849:	0f 84 11 03 00 00    	je     2f5ab60 <<standard::voice::Voice>::generate_sample+0x860>
 2f5a84f:	41 0f b6 8c 1e a4 02 	movzbl 0x2a4(%r14,%rbx,1),%ecx
 2f5a856:	00 00 
 2f5a858:	85 c9                	test   %ecx,%ecx
 2f5a85a:	0f 84 3e 03 00 00    	je     2f5ab9e <<standard::voice::Voice>::generate_sample+0x89e>
 2f5a860:	83 f9 04             	cmp    $0x4,%ecx
 2f5a863:	0f 85 b4 03 00 00    	jne    2f5ac1d <<standard::voice::Voice>::generate_sample+0x91d>
 2f5a869:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5a870:	00 
 2f5a871:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5a878:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5a87c:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f5a883:	00 00 
 2f5a885:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5a88c:	00 00 
 2f5a88e:	66 0f 29 44 24 70    	movapd %xmm0,0x70(%rsp)
 2f5a894:	48 c7 84 24 a0 00 00 	movq   $0x0,0xa0(%rsp)
 2f5a89b:	00 00 00 00 00 
 2f5a8a0:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5a8a4:	0f 83 71 1d 00 00    	jae    2f5c61b <<standard::voice::Voice>::generate_sample+0x231b>
 2f5a8aa:	48 85 f6             	test   %rsi,%rsi
 2f5a8ad:	66 44 0f 28 35 3a be 	movapd -0x2f541c6(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5a8b4:	0a fd 
 2f5a8b6:	f2 44 0f 10 3d a1 bd 	movsd  -0x2f5425f(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5a8bd:	0a fd 
 2f5a8bf:	4c 8d 15 52 f2 83 ff 	lea    -0x7c0dae(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5a8c6:	0f 84 31 02 00 00    	je     2f5aafd <<standard::voice::Voice>::generate_sample+0x7fd>
 2f5a8cc:	49 8b 8d a8 02 00 00 	mov    0x2a8(%r13),%rcx
 2f5a8d3:	49 8b 85 b0 02 00 00 	mov    0x2b0(%r13),%rax
 2f5a8da:	49 8b 95 c0 02 00 00 	mov    0x2c0(%r13),%rdx
 2f5a8e1:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a8e5:	49 89 c1             	mov    %rax,%r9
 2f5a8e8:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a8ec:	49 8b bd b8 02 00 00 	mov    0x2b8(%r13),%rdi
 2f5a8f3:	48 31 cf             	xor    %rcx,%rdi
 2f5a8f6:	48 31 c2             	xor    %rax,%rdx
 2f5a8f9:	48 31 f8             	xor    %rdi,%rax
 2f5a8fc:	48 31 d1             	xor    %rdx,%rcx
 2f5a8ff:	4c 31 cf             	xor    %r9,%rdi
 2f5a902:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a906:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a90a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a90d:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a912:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5a917:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a91b:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5a920:	f2 0f 11 44 24 70    	movsd  %xmm0,0x70(%rsp)
 2f5a926:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5a92a:	0f 84 b1 01 00 00    	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5a930:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a934:	49 89 c1             	mov    %rax,%r9
 2f5a937:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a93b:	48 31 cf             	xor    %rcx,%rdi
 2f5a93e:	48 31 c2             	xor    %rax,%rdx
 2f5a941:	48 31 f8             	xor    %rdi,%rax
 2f5a944:	48 31 d1             	xor    %rdx,%rcx
 2f5a947:	4c 31 cf             	xor    %r9,%rdi
 2f5a94a:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a94e:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a952:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a955:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a95a:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5a95f:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a963:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5a968:	f2 0f 11 44 24 78    	movsd  %xmm0,0x78(%rsp)
 2f5a96e:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5a972:	0f 84 69 01 00 00    	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5a978:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a97c:	49 89 c1             	mov    %rax,%r9
 2f5a97f:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a983:	48 31 cf             	xor    %rcx,%rdi
 2f5a986:	48 31 c2             	xor    %rax,%rdx
 2f5a989:	48 31 f8             	xor    %rdi,%rax
 2f5a98c:	48 31 d1             	xor    %rdx,%rcx
 2f5a98f:	4c 31 cf             	xor    %r9,%rdi
 2f5a992:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a996:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a99a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a99d:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a9a2:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5a9a7:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a9ab:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5a9b0:	f2 0f 11 84 24 80 00 	movsd  %xmm0,0x80(%rsp)
 2f5a9b7:	00 00 
 2f5a9b9:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5a9bd:	0f 84 1e 01 00 00    	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5a9c3:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5a9c7:	49 89 c1             	mov    %rax,%r9
 2f5a9ca:	49 c1 e1 11          	shl    $0x11,%r9
 2f5a9ce:	48 31 cf             	xor    %rcx,%rdi
 2f5a9d1:	48 31 c2             	xor    %rax,%rdx
 2f5a9d4:	48 31 f8             	xor    %rdi,%rax
 2f5a9d7:	48 31 d1             	xor    %rdx,%rcx
 2f5a9da:	4c 31 cf             	xor    %r9,%rdi
 2f5a9dd:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5a9e1:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5a9e5:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5a9e8:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5a9ed:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5a9f2:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5a9f6:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5a9fb:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f5aa02:	00 00 
 2f5aa04:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5aa08:	0f 84 d3 00 00 00    	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5aa0e:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5aa12:	49 89 c1             	mov    %rax,%r9
 2f5aa15:	49 c1 e1 11          	shl    $0x11,%r9
 2f5aa19:	48 31 cf             	xor    %rcx,%rdi
 2f5aa1c:	48 31 c2             	xor    %rax,%rdx
 2f5aa1f:	48 31 f8             	xor    %rdi,%rax
 2f5aa22:	48 31 d1             	xor    %rdx,%rcx
 2f5aa25:	4c 31 cf             	xor    %r9,%rdi
 2f5aa28:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5aa2c:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5aa30:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5aa33:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5aa38:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5aa3d:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5aa41:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5aa46:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5aa4d:	00 00 
 2f5aa4f:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5aa53:	0f 84 88 00 00 00    	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5aa59:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5aa5d:	49 89 c1             	mov    %rax,%r9
 2f5aa60:	49 c1 e1 11          	shl    $0x11,%r9
 2f5aa64:	48 31 cf             	xor    %rcx,%rdi
 2f5aa67:	48 31 c2             	xor    %rax,%rdx
 2f5aa6a:	48 31 f8             	xor    %rdi,%rax
 2f5aa6d:	48 31 d1             	xor    %rdx,%rcx
 2f5aa70:	4c 31 cf             	xor    %r9,%rdi
 2f5aa73:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5aa77:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5aa7b:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5aa7e:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5aa83:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5aa88:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5aa8c:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5aa91:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5aa98:	00 00 
 2f5aa9a:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5aa9e:	74 41                	je     2f5aae1 <<standard::voice::Voice>::generate_sample+0x7e1>
 2f5aaa0:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5aaa4:	49 89 c1             	mov    %rax,%r9
 2f5aaa7:	49 c1 e1 11          	shl    $0x11,%r9
 2f5aaab:	48 31 cf             	xor    %rcx,%rdi
 2f5aaae:	48 31 c2             	xor    %rax,%rdx
 2f5aab1:	48 31 f8             	xor    %rdi,%rax
 2f5aab4:	48 31 d1             	xor    %rdx,%rcx
 2f5aab7:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5aabb:	4c 31 cf             	xor    %r9,%rdi
 2f5aabe:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5aac2:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5aac5:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5aaca:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5aacf:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5aad3:	f2 41 0f 58 c1       	addsd  %xmm9,%xmm0
 2f5aad8:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5aadf:	00 00 
 2f5aae1:	49 89 8d a8 02 00 00 	mov    %rcx,0x2a8(%r13)
 2f5aae8:	49 89 95 c0 02 00 00 	mov    %rdx,0x2c0(%r13)
 2f5aaef:	49 89 85 b0 02 00 00 	mov    %rax,0x2b0(%r13)
 2f5aaf6:	49 89 bd b8 02 00 00 	mov    %rdi,0x2b8(%r13)
 2f5aafd:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
 2f5ab04:	00 
 2f5ab05:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
 2f5ab0a:	66 0f 28 44 24 70    	movapd 0x70(%rsp),%xmm0
 2f5ab10:	66 0f 28 8c 24 80 00 	movapd 0x80(%rsp),%xmm1
 2f5ab17:	00 00 
 2f5ab19:	66 0f 28 94 24 90 00 	movapd 0x90(%rsp),%xmm2
 2f5ab20:	00 00 
 2f5ab22:	66 0f 29 54 24 40    	movapd %xmm2,0x40(%rsp)
 2f5ab28:	66 0f 29 4c 24 30    	movapd %xmm1,0x30(%rsp)
 2f5ab2e:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f5ab34:	48 89 74 24 58       	mov    %rsi,0x58(%rsp)
 2f5ab39:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5ab3f:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ab46:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ab4a:	0f 82 60 0a 00 00    	jb     2f5b5b0 <<standard::voice::Voice>::generate_sample+0x12b0>
 2f5ab50:	e9 9e 1a 00 00       	jmp    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5ab55:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f5ab5c:	00 00 00 00 
 2f5ab60:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5ab67:	00 
 2f5ab68:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5ab6c:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
 2f5ab72:	66 0f 29 44 24 40    	movapd %xmm0,0x40(%rsp)
 2f5ab78:	66 0f 29 44 24 30    	movapd %xmm0,0x30(%rsp)
 2f5ab7e:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f5ab84:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5ab88:	e9 a9 0b 00 00       	jmp    2f5b736 <<standard::voice::Voice>::generate_sample+0x1436>
 2f5ab8d:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5ab94:	00 
 2f5ab95:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5ab99:	e9 20 fa ff ff       	jmp    2f5a5be <<standard::voice::Voice>::generate_sample+0x2be>
 2f5ab9e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5aba2:	41 80 bc 1e a6 02 00 	cmpb   $0x0,0x2a6(%r14,%rbx,1)
 2f5aba9:	00 00 
 2f5abab:	0f 84 e8 02 00 00    	je     2f5ae99 <<standard::voice::Voice>::generate_sample+0xb99>
 2f5abb1:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5abb6:	4c 89 ee             	mov    %r13,%rsi
 2f5abb9:	4c 89 fa             	mov    %r15,%rdx
 2f5abbc:	e8 9f fb 00 00       	call   2f6a760 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5abc1:	4c 8d 9c 24 d0 00 00 	lea    0xd0(%rsp),%r11
 2f5abc8:	00 
 2f5abc9:	f2 44 0f 10 0d 66 b8 	movsd  -0x2f5479a(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5abd0:	0a fd 
 2f5abd2:	f2 44 0f 10 15 35 b9 	movsd  -0x2f546cb(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5abd9:	0a fd 
 2f5abdb:	4c 8d 15 36 ef 83 ff 	lea    -0x7c10ca(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5abe2:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5abe8:	f2 44 0f 10 3d 6f ba 	movsd  -0x2f54591(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5abef:	0a fd 
 2f5abf1:	66 44 0f 28 35 f6 ba 	movapd -0x2f5450a(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5abf8:	0a fd 
 2f5abfa:	f2 44 0f 10 05 05 b9 	movsd  -0x2f546fb(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5ac01:	0a fd 
 2f5ac03:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5ac07:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ac0e:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ac12:	0f 82 98 09 00 00    	jb     2f5b5b0 <<standard::voice::Voice>::generate_sample+0x12b0>
 2f5ac18:	e9 d6 19 00 00       	jmp    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5ac1d:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5ac22:	4c 89 ee             	mov    %r13,%rsi
 2f5ac25:	4c 89 fa             	mov    %r15,%rdx
 2f5ac28:	e8 d3 07 01 00       	call   2f6b400 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5ac2d:	4c 8d 9c 24 d0 00 00 	lea    0xd0(%rsp),%r11
 2f5ac34:	00 
 2f5ac35:	f2 44 0f 10 0d fa b7 	movsd  -0x2f54806(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5ac3c:	0a fd 
 2f5ac3e:	f2 44 0f 10 15 c9 b8 	movsd  -0x2f54737(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5ac45:	0a fd 
 2f5ac47:	f2 44 0f 10 05 b8 b8 	movsd  -0x2f54748(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5ac4e:	0a fd 
 2f5ac50:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5ac54:	66 44 0f 28 35 93 ba 	movapd -0x2f5456d(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5ac5b:	0a fd 
 2f5ac5d:	f2 44 0f 10 3d fa b9 	movsd  -0x2f54606(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5ac64:	0a fd 
 2f5ac66:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5ac6c:	4c 8d 15 a5 ee 83 ff 	lea    -0x7c115b(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5ac73:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ac7a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ac7e:	0f 82 2c 09 00 00    	jb     2f5b5b0 <<standard::voice::Voice>::generate_sample+0x12b0>
 2f5ac84:	e9 6a 19 00 00       	jmp    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5ac89:	41 80 bc 1e a6 02 00 	cmpb   $0x0,0x2a6(%r14,%rbx,1)
 2f5ac90:	00 00 
 2f5ac92:	0f 84 e0 06 00 00    	je     2f5b378 <<standard::voice::Voice>::generate_sample+0x1078>
 2f5ac98:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5ac9d:	4c 89 ee             	mov    %r13,%rsi
 2f5aca0:	4c 89 fa             	mov    %r15,%rdx
 2f5aca3:	e8 a8 f7 00 00       	call   2f6a450 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5aca8:	eb 10                	jmp    2f5acba <<standard::voice::Voice>::generate_sample+0x9ba>
 2f5acaa:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
 2f5acaf:	4c 89 ee             	mov    %r13,%rsi
 2f5acb2:	4c 89 fa             	mov    %r15,%rdx
 2f5acb5:	e8 06 07 01 00       	call   2f6b3c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f5acba:	4c 8d 9c 24 d0 00 00 	lea    0xd0(%rsp),%r11
 2f5acc1:	00 
 2f5acc2:	f2 44 0f 10 0d 6d b7 	movsd  -0x2f54893(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5acc9:	0a fd 
 2f5accb:	f2 44 0f 10 15 3c b8 	movsd  -0x2f547c4(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5acd2:	0a fd 
 2f5acd4:	4c 8d 15 3d ee 83 ff 	lea    -0x7c11c3(%rip),%r10        # 2799b18 <standard::oscillator::tables::SINE>
 2f5acdb:	41 b9 ff 03 00 00    	mov    $0x3ff,%r9d
 2f5ace1:	f2 44 0f 10 3d 76 b9 	movsd  -0x2f5468a(%rip),%xmm15        # 6660 <__abi_tag+0x6364>
 2f5ace8:	0a fd 
 2f5acea:	66 44 0f 28 35 fd b9 	movapd -0x2f54603(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5acf1:	0a fd 
 2f5acf3:	f2 44 0f 10 05 0c b8 	movsd  -0x2f547f4(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5acfa:	0a fd 
 2f5acfc:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5ad00:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5ad07:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ad0b:	0f 83 e2 18 00 00    	jae    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5ad11:	48 85 f6             	test   %rsi,%rsi
 2f5ad14:	0f 84 76 01 00 00    	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5ad1a:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5ad21:	00 00 
 2f5ad23:	f2 41 0f 58 85 18 03 	addsd  0x318(%r13),%xmm0
 2f5ad2a:	00 00 
 2f5ad2c:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ad31:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ad36:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ad3b:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ad3f:	f2 41 0f 11 85 d8 01 	movsd  %xmm0,0x1d8(%r13)
 2f5ad46:	00 00 
 2f5ad48:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5ad4c:	0f 84 3e 01 00 00    	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5ad52:	f2 41 0f 10 85 e0 01 	movsd  0x1e0(%r13),%xmm0
 2f5ad59:	00 00 
 2f5ad5b:	f2 41 0f 58 85 20 03 	addsd  0x320(%r13),%xmm0
 2f5ad62:	00 00 
 2f5ad64:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ad69:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ad6e:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ad73:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ad77:	f2 41 0f 11 85 e0 01 	movsd  %xmm0,0x1e0(%r13)
 2f5ad7e:	00 00 
 2f5ad80:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5ad84:	0f 84 06 01 00 00    	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5ad8a:	f2 41 0f 10 85 e8 01 	movsd  0x1e8(%r13),%xmm0
 2f5ad91:	00 00 
 2f5ad93:	f2 41 0f 58 85 28 03 	addsd  0x328(%r13),%xmm0
 2f5ad9a:	00 00 
 2f5ad9c:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ada1:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ada6:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5adab:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5adaf:	f2 41 0f 11 85 e8 01 	movsd  %xmm0,0x1e8(%r13)
 2f5adb6:	00 00 
 2f5adb8:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5adbc:	0f 84 ce 00 00 00    	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5adc2:	f2 41 0f 10 85 f0 01 	movsd  0x1f0(%r13),%xmm0
 2f5adc9:	00 00 
 2f5adcb:	f2 41 0f 58 85 30 03 	addsd  0x330(%r13),%xmm0
 2f5add2:	00 00 
 2f5add4:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5add9:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5adde:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ade3:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ade7:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f5adee:	00 00 
 2f5adf0:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5adf4:	0f 84 96 00 00 00    	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5adfa:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f5ae01:	00 00 
 2f5ae03:	f2 41 0f 58 85 38 03 	addsd  0x338(%r13),%xmm0
 2f5ae0a:	00 00 
 2f5ae0c:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ae11:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ae16:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ae1b:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ae1f:	f2 41 0f 11 85 f8 01 	movsd  %xmm0,0x1f8(%r13)
 2f5ae26:	00 00 
 2f5ae28:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5ae2c:	74 62                	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5ae2e:	f2 41 0f 10 85 00 02 	movsd  0x200(%r13),%xmm0
 2f5ae35:	00 00 
 2f5ae37:	f2 41 0f 58 85 40 03 	addsd  0x340(%r13),%xmm0
 2f5ae3e:	00 00 
 2f5ae40:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ae45:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ae4a:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ae4f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ae53:	f2 41 0f 11 85 00 02 	movsd  %xmm0,0x200(%r13)
 2f5ae5a:	00 00 
 2f5ae5c:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5ae60:	74 2e                	je     2f5ae90 <<standard::voice::Voice>::generate_sample+0xb90>
 2f5ae62:	f2 41 0f 10 85 08 02 	movsd  0x208(%r13),%xmm0
 2f5ae69:	00 00 
 2f5ae6b:	f2 41 0f 58 85 48 03 	addsd  0x348(%r13),%xmm0
 2f5ae72:	00 00 
 2f5ae74:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5ae79:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ae7e:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5ae83:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ae87:	f2 41 0f 11 85 08 02 	movsd  %xmm0,0x208(%r13)
 2f5ae8e:	00 00 
 2f5ae90:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5ae94:	e9 25 f7 ff ff       	jmp    2f5a5be <<standard::voice::Voice>::generate_sample+0x2be>
 2f5ae99:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5aea0:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5aea7:	00 
 2f5aea8:	f2 0f 10 a8 90 02 00 	movsd  0x290(%rax),%xmm5
 2f5aeaf:	00 
 2f5aeb0:	66 0f e6 c5          	cvttpd2dq %xmm5,%xmm0
 2f5aeb4:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5aeb8:	f2 0f 5c e8          	subsd  %xmm0,%xmm5
 2f5aebc:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f5aec0:	0f 85 d0 04 00 00    	jne    2f5b396 <<standard::voice::Voice>::generate_sample+0x1096>
 2f5aec6:	0f 8a ca 04 00 00    	jp     2f5b396 <<standard::voice::Voice>::generate_sample+0x1096>
 2f5aecc:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5aed0:	0f 83 59 17 00 00    	jae    2f5c62f <<standard::voice::Voice>::generate_sample+0x232f>
 2f5aed6:	48 85 f6             	test   %rsi,%rsi
 2f5aed9:	0f 84 74 06 00 00    	je     2f5b553 <<standard::voice::Voice>::generate_sample+0x1253>
 2f5aedf:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5aee6:	00 00 
 2f5aee8:	f2 44 0f 10 1d 5f b5 	movsd  -0x2f54aa1(%rip),%xmm11        # 6450 <__abi_tag+0x6154>
 2f5aeef:	0a fd 
 2f5aef1:	f2 41 0f 59 c3       	mulsd  %xmm11,%xmm0
 2f5aef6:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5aefa:	f2 0f 10 2d 66 b5 0a 	movsd  -0x2f54a9a(%rip),%xmm5        # 6468 <__abi_tag+0x616c>
 2f5af01:	fd 
 2f5af02:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f5af06:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5af0a:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5af0f:	89 c1                	mov    %eax,%ecx
 2f5af11:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5af14:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5af19:	89 c1                	mov    %eax,%ecx
 2f5af1b:	83 e1 01             	and    $0x1,%ecx
 2f5af1e:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5af21:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5af25:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5af29:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5af2d:	66 41 0f 54 d6       	andpd  %xmm14,%xmm2
 2f5af32:	f2 41 0f 59 d7       	mulsd  %xmm15,%xmm2
 2f5af37:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5af3b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5af41:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5af45:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5af49:	f2 41 0f 10 04 ca    	movsd  (%r10,%rcx,8),%xmm0
 2f5af4f:	f2 41 0f 10 5c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm3
 2f5af56:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5af5a:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5af5e:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5af62:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5af66:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5af6a:	83 e0 02             	and    $0x2,%eax
 2f5af6d:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5af70:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5af74:	66 41 0f 28 c0       	movapd %xmm8,%xmm0
 2f5af79:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5af7d:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5af81:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5af85:	0f 84 cc 05 00 00    	je     2f5b557 <<standard::voice::Voice>::generate_sample+0x1257>
 2f5af8b:	f2 41 0f 10 8d e0 01 	movsd  0x1e0(%r13),%xmm1
 2f5af92:	00 00 
 2f5af94:	f2 41 0f 59 cb       	mulsd  %xmm11,%xmm1
 2f5af99:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5af9d:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5afa1:	66 0f 28 dd          	movapd %xmm5,%xmm3
 2f5afa5:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5afa9:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5afae:	89 c1                	mov    %eax,%ecx
 2f5afb0:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5afb3:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5afb8:	89 c1                	mov    %eax,%ecx
 2f5afba:	83 e1 01             	and    $0x1,%ecx
 2f5afbd:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5afc0:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5afc4:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5afc8:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5afcc:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f5afd1:	f2 41 0f 59 df       	mulsd  %xmm15,%xmm3
 2f5afd6:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5afda:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5afe0:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5afe4:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5afe8:	f2 41 0f 10 0c ca    	movsd  (%r10,%rcx,8),%xmm1
 2f5afee:	f2 41 0f 10 64 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm4
 2f5aff5:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5aff9:	66 44 0f 28 e5       	movapd %xmm5,%xmm12
 2f5affe:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b001:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5b005:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5b009:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5b00d:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5b011:	83 e0 02             	and    $0x2,%eax
 2f5b014:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b017:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5b01b:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b020:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5b024:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5b028:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b02c:	0f 84 17 05 00 00    	je     2f5b549 <<standard::voice::Voice>::generate_sample+0x1249>
 2f5b032:	f2 41 0f 10 95 e8 01 	movsd  0x1e8(%r13),%xmm2
 2f5b039:	00 00 
 2f5b03b:	f2 41 0f 59 d3       	mulsd  %xmm11,%xmm2
 2f5b040:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b044:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f5b048:	66 41 0f 28 e4       	movapd %xmm12,%xmm4
 2f5b04d:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f5b051:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5b056:	89 c1                	mov    %eax,%ecx
 2f5b058:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b05b:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5b060:	89 c1                	mov    %eax,%ecx
 2f5b062:	83 e1 01             	and    $0x1,%ecx
 2f5b065:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b068:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5b06c:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f5b070:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5b074:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f5b079:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f5b07e:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5b082:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b088:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b08c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b090:	f2 41 0f 10 14 ca    	movsd  (%r10,%rcx,8),%xmm2
 2f5b096:	f2 41 0f 10 6c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm5
 2f5b09d:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f5b0a1:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b0a5:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5b0a9:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5b0ad:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b0b1:	83 e0 02             	and    $0x2,%eax
 2f5b0b4:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b0b7:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5b0bb:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
 2f5b0c0:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5b0c4:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5b0c8:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b0cc:	0f 84 a7 08 00 00    	je     2f5b979 <<standard::voice::Voice>::generate_sample+0x1679>
 2f5b0d2:	f2 41 0f 10 9d f0 01 	movsd  0x1f0(%r13),%xmm3
 2f5b0d9:	00 00 
 2f5b0db:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f5b0e0:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b0e4:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f5b0e8:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f5b0ed:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f5b0f1:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5b0f6:	89 c1                	mov    %eax,%ecx
 2f5b0f8:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b0fb:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b100:	89 c1                	mov    %eax,%ecx
 2f5b102:	83 e1 01             	and    $0x1,%ecx
 2f5b105:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b108:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5b10c:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f5b110:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f5b114:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5b119:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5b11e:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b122:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b128:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b12c:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b130:	f2 41 0f 10 1c ca    	movsd  (%r10,%rcx,8),%xmm3
 2f5b136:	f2 41 0f 10 74 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm6
 2f5b13d:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f5b141:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b145:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5b149:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f5b14d:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f5b151:	83 e0 02             	and    $0x2,%eax
 2f5b154:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b157:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5b15b:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
 2f5b160:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5b164:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f5b168:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b16c:	0f 84 f1 03 00 00    	je     2f5b563 <<standard::voice::Voice>::generate_sample+0x1263>
 2f5b172:	f2 41 0f 10 a5 f8 01 	movsd  0x1f8(%r13),%xmm4
 2f5b179:	00 00 
 2f5b17b:	f2 41 0f 59 e3       	mulsd  %xmm11,%xmm4
 2f5b180:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b184:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f5b188:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f5b18d:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f5b191:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5b196:	89 c1                	mov    %eax,%ecx
 2f5b198:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b19b:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b1a0:	89 c1                	mov    %eax,%ecx
 2f5b1a2:	83 e1 01             	and    $0x1,%ecx
 2f5b1a5:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b1a8:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b1ac:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f5b1b0:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f5b1b4:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5b1b9:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5b1be:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b1c2:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b1c8:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b1cc:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b1d0:	f2 41 0f 10 24 ca    	movsd  (%r10,%rcx,8),%xmm4
 2f5b1d6:	f2 41 0f 10 7c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm7
 2f5b1dd:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f5b1e1:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5b1e6:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f5b1eb:	f2 44 0f 10 05 14 b3 	movsd  -0x2f54cec(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5b1f2:	0a fd 
 2f5b1f4:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f5b1f8:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f5b1fc:	83 e0 02             	and    $0x2,%eax
 2f5b1ff:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b202:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5b206:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
 2f5b20b:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5b20f:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5b213:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b217:	0f 84 4a 03 00 00    	je     2f5b567 <<standard::voice::Voice>::generate_sample+0x1267>
 2f5b21d:	f2 41 0f 10 b5 00 02 	movsd  0x200(%r13),%xmm6
 2f5b224:	00 00 
 2f5b226:	f2 41 0f 59 f3       	mulsd  %xmm11,%xmm6
 2f5b22b:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b22f:	f2 0f 5f ee          	maxsd  %xmm6,%xmm5
 2f5b233:	66 41 0f 28 fc       	movapd %xmm12,%xmm7
 2f5b238:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f5b23c:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5b241:	89 c1                	mov    %eax,%ecx
 2f5b243:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b246:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b24b:	89 c1                	mov    %eax,%ecx
 2f5b24d:	83 e1 01             	and    $0x1,%ecx
 2f5b250:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5b253:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b257:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f5b25b:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5b25f:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5b264:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5b269:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b26d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b273:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b277:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b27b:	f2 41 0f 10 34 ca    	movsd  (%r10,%rcx,8),%xmm6
 2f5b281:	66 45 0f 28 d0       	movapd %xmm8,%xmm10
 2f5b286:	f2 45 0f 10 44 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm8
 2f5b28d:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f5b292:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5b297:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5b29c:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5b2a1:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f5b2a5:	83 e0 02             	and    $0x2,%eax
 2f5b2a8:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5b2ac:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5b2b1:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f5b2b6:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5b2bb:	f2 0f 59 f5          	mulsd  %xmm5,%xmm6
 2f5b2bf:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b2c3:	0f 84 a1 00 00 00    	je     2f5b36a <<standard::voice::Voice>::generate_sample+0x106a>
 2f5b2c9:	f2 41 0f 10 bd 08 02 	movsd  0x208(%r13),%xmm7
 2f5b2d0:	00 00 
 2f5b2d2:	f2 41 0f 59 fb       	mulsd  %xmm11,%xmm7
 2f5b2d7:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b2db:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f5b2df:	66 45 0f 28 c4       	movapd %xmm12,%xmm8
 2f5b2e4:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f5b2e9:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5b2ee:	89 c1                	mov    %eax,%ecx
 2f5b2f0:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5b2f3:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5b2f8:	89 c1                	mov    %eax,%ecx
 2f5b2fa:	83 e1 01             	and    $0x1,%ecx
 2f5b2fd:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5b301:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5b306:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5b30a:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f5b30f:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5b314:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5b319:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5b31d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b323:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b327:	f2 41 0f 10 3c ca    	movsd  (%r10,%rcx,8),%xmm7
 2f5b32d:	f2 45 0f 10 44 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm8
 2f5b334:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5b339:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5b33d:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5b342:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5b347:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5b34c:	83 e0 02             	and    $0x2,%eax
 2f5b34f:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5b353:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5b358:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5b35c:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
 2f5b361:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5b366:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f5b36a:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b36e:	66 45 0f 28 c2       	movapd %xmm10,%xmm8
 2f5b373:	e9 7b 09 00 00       	jmp    2f5bcf3 <<standard::voice::Voice>::generate_sample+0x19f3>
 2f5b378:	41 c6 85 50 03 00 00 	movb   $0x0,0x350(%r13)
 2f5b37f:	00 
 2f5b380:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5b387:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b38b:	0f 82 80 f9 ff ff    	jb     2f5ad11 <<standard::voice::Voice>::generate_sample+0xa11>
 2f5b391:	e9 5d 12 00 00       	jmp    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5b396:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b39a:	0f 83 bd 12 00 00    	jae    2f5c65d <<standard::voice::Voice>::generate_sample+0x235d>
 2f5b3a0:	48 85 f6             	test   %rsi,%rsi
 2f5b3a3:	0f 84 aa 01 00 00    	je     2f5b553 <<standard::voice::Voice>::generate_sample+0x1253>
 2f5b3a9:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5b3b0:	00 00 
 2f5b3b2:	f2 0f 58 c5          	addsd  %xmm5,%xmm0
 2f5b3b6:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5b3ba:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
 2f5b3bf:	66 41 0f 54 d8       	andpd  %xmm8,%xmm3
 2f5b3c4:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5b3c8:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
 2f5b3cd:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5b3d2:	66 41 0f 54 d0       	andpd  %xmm8,%xmm2
 2f5b3d7:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5b3db:	f2 44 0f 10 25 6c b0 	movsd  -0x2f54f94(%rip),%xmm12        # 6450 <__abi_tag+0x6154>
 2f5b3e2:	0a fd 
 2f5b3e4:	f2 41 0f 59 dc       	mulsd  %xmm12,%xmm3
 2f5b3e9:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5b3ed:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
 2f5b3f1:	f2 44 0f 10 2d 6e b0 	movsd  -0x2f54f92(%rip),%xmm13        # 6468 <__abi_tag+0x616c>
 2f5b3f8:	0a fd 
 2f5b3fa:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f5b3ff:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5b403:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5b408:	89 c1                	mov    %eax,%ecx
 2f5b40a:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5b40d:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5b412:	89 c1                	mov    %eax,%ecx
 2f5b414:	83 e1 01             	and    $0x1,%ecx
 2f5b417:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5b41a:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5b41e:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f5b422:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5b426:	66 41 0f 54 d6       	andpd  %xmm14,%xmm2
 2f5b42b:	f2 41 0f 59 d7       	mulsd  %xmm15,%xmm2
 2f5b430:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5b434:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b43a:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b43e:	f2 41 0f 10 04 ca    	movsd  (%r10,%rcx,8),%xmm0
 2f5b444:	f2 41 0f 10 5c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm3
 2f5b44b:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5b44f:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5b453:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5b457:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5b45b:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5b45f:	83 e0 02             	and    $0x2,%eax
 2f5b462:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b465:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5b469:	66 41 0f 28 c0       	movapd %xmm8,%xmm0
 2f5b46e:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5b472:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5b476:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b47a:	0f 84 d7 00 00 00    	je     2f5b557 <<standard::voice::Voice>::generate_sample+0x1257>
 2f5b480:	f2 41 0f 10 8d e0 01 	movsd  0x1e0(%r13),%xmm1
 2f5b487:	00 00 
 2f5b489:	f2 0f 58 cd          	addsd  %xmm5,%xmm1
 2f5b48d:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b491:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5b495:	f2 0f c2 e2 01       	cmpltsd %xmm2,%xmm4
 2f5b49a:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
 2f5b49f:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5b4a3:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
 2f5b4a8:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
 2f5b4ad:	66 41 0f 54 d8       	andpd  %xmm8,%xmm3
 2f5b4b2:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
 2f5b4b6:	f2 41 0f 59 e4       	mulsd  %xmm12,%xmm4
 2f5b4bb:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5b4bf:	f2 0f 5f cc          	maxsd  %xmm4,%xmm1
 2f5b4c3:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f5b4c8:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
 2f5b4cc:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5b4d1:	89 c1                	mov    %eax,%ecx
 2f5b4d3:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b4d6:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5b4db:	89 c1                	mov    %eax,%ecx
 2f5b4dd:	83 e1 01             	and    $0x1,%ecx
 2f5b4e0:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5b4e3:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5b4e7:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f5b4eb:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5b4ef:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f5b4f4:	f2 41 0f 59 df       	mulsd  %xmm15,%xmm3
 2f5b4f9:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5b4fd:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b503:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b507:	f2 41 0f 10 0c ca    	movsd  (%r10,%rcx,8),%xmm1
 2f5b50d:	f2 41 0f 10 64 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm4
 2f5b514:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5b518:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5b51c:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5b520:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5b524:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5b528:	83 e0 02             	and    $0x2,%eax
 2f5b52b:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b52e:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5b532:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b537:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5b53b:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5b53f:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b543:	0f 85 6b 03 00 00    	jne    2f5b8b4 <<standard::voice::Voice>::generate_sample+0x15b4>
 2f5b549:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b54d:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b551:	eb 10                	jmp    2f5b563 <<standard::voice::Voice>::generate_sample+0x1263>
 2f5b553:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5b557:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b55b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b55f:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b563:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5b567:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5b56b:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5b56f:	f2 0f 11 44 24 20    	movsd  %xmm0,0x20(%rsp)
 2f5b575:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f5b57b:	f2 0f 11 54 24 30    	movsd  %xmm2,0x30(%rsp)
 2f5b581:	f2 0f 11 5c 24 38    	movsd  %xmm3,0x38(%rsp)
 2f5b587:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f5b58d:	f2 0f 11 74 24 48    	movsd  %xmm6,0x48(%rsp)
 2f5b593:	f2 0f 11 7c 24 50    	movsd  %xmm7,0x50(%rsp)
 2f5b599:	48 89 74 24 58       	mov    %rsi,0x58(%rsp)
 2f5b59e:	49 8b b5 80 02 00 00 	mov    0x280(%r13),%rsi
 2f5b5a5:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b5a9:	0f 83 44 10 00 00    	jae    2f5c5f3 <<standard::voice::Voice>::generate_sample+0x22f3>
 2f5b5af:	90                   	nop
 2f5b5b0:	48 85 f6             	test   %rsi,%rsi
 2f5b5b3:	0f 84 77 01 00 00    	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b5b9:	f2 41 0f 10 85 d8 01 	movsd  0x1d8(%r13),%xmm0
 2f5b5c0:	00 00 
 2f5b5c2:	f2 41 0f 58 85 18 03 	addsd  0x318(%r13),%xmm0
 2f5b5c9:	00 00 
 2f5b5cb:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b5d0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b5d5:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b5da:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b5de:	f2 41 0f 11 85 d8 01 	movsd  %xmm0,0x1d8(%r13)
 2f5b5e5:	00 00 
 2f5b5e7:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b5eb:	0f 84 3f 01 00 00    	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b5f1:	f2 41 0f 10 85 e0 01 	movsd  0x1e0(%r13),%xmm0
 2f5b5f8:	00 00 
 2f5b5fa:	f2 41 0f 58 85 20 03 	addsd  0x320(%r13),%xmm0
 2f5b601:	00 00 
 2f5b603:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b608:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b60d:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b612:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b616:	f2 41 0f 11 85 e0 01 	movsd  %xmm0,0x1e0(%r13)
 2f5b61d:	00 00 
 2f5b61f:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b623:	0f 84 07 01 00 00    	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b629:	f2 41 0f 10 85 e8 01 	movsd  0x1e8(%r13),%xmm0
 2f5b630:	00 00 
 2f5b632:	f2 41 0f 58 85 28 03 	addsd  0x328(%r13),%xmm0
 2f5b639:	00 00 
 2f5b63b:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b640:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b645:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b64a:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b64e:	f2 41 0f 11 85 e8 01 	movsd  %xmm0,0x1e8(%r13)
 2f5b655:	00 00 
 2f5b657:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b65b:	0f 84 cf 00 00 00    	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b661:	f2 41 0f 10 85 f0 01 	movsd  0x1f0(%r13),%xmm0
 2f5b668:	00 00 
 2f5b66a:	f2 41 0f 58 85 30 03 	addsd  0x330(%r13),%xmm0
 2f5b671:	00 00 
 2f5b673:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b678:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b67d:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b682:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b686:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f5b68d:	00 00 
 2f5b68f:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b693:	0f 84 97 00 00 00    	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b699:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f5b6a0:	00 00 
 2f5b6a2:	f2 41 0f 58 85 38 03 	addsd  0x338(%r13),%xmm0
 2f5b6a9:	00 00 
 2f5b6ab:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b6b0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b6b5:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b6ba:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b6be:	f2 41 0f 11 85 f8 01 	movsd  %xmm0,0x1f8(%r13)
 2f5b6c5:	00 00 
 2f5b6c7:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b6cb:	74 63                	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b6cd:	f2 41 0f 10 85 00 02 	movsd  0x200(%r13),%xmm0
 2f5b6d4:	00 00 
 2f5b6d6:	f2 41 0f 58 85 40 03 	addsd  0x340(%r13),%xmm0
 2f5b6dd:	00 00 
 2f5b6df:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b6e4:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b6e9:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b6ee:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b6f2:	f2 41 0f 11 85 00 02 	movsd  %xmm0,0x200(%r13)
 2f5b6f9:	00 00 
 2f5b6fb:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b6ff:	74 2f                	je     2f5b730 <<standard::voice::Voice>::generate_sample+0x1430>
 2f5b701:	f2 41 0f 10 85 08 02 	movsd  0x208(%r13),%xmm0
 2f5b708:	00 00 
 2f5b70a:	f2 41 0f 58 85 48 03 	addsd  0x348(%r13),%xmm0
 2f5b711:	00 00 
 2f5b713:	66 41 0f 28 c8       	movapd %xmm8,%xmm1
 2f5b718:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5b71d:	66 41 0f 54 c8       	andpd  %xmm8,%xmm1
 2f5b722:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5b726:	f2 41 0f 11 85 08 02 	movsd  %xmm0,0x208(%r13)
 2f5b72d:	00 00 
 2f5b72f:	90                   	nop
 2f5b730:	f2 0f 10 44 24 20    	movsd  0x20(%rsp),%xmm0
 2f5b736:	f2 42 0f 59 84 e4 c8 	mulsd  0xc8(%rsp,%r12,8),%xmm0
 2f5b73d:	00 00 00 
 2f5b740:	f2 43 0f 10 8c e6 d8 	movsd  0xcd8(%r14,%r12,8),%xmm1
 2f5b747:	0c 00 00 
 2f5b74a:	66 0f 2e cd          	ucomisd %xmm5,%xmm1
 2f5b74e:	75 06                	jne    2f5b756 <<standard::voice::Voice>::generate_sample+0x1456>
 2f5b750:	0f 8b 68 ee ff ff    	jnp    2f5a5be <<standard::voice::Voice>::generate_sample+0x2be>
 2f5b756:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f5b75b:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5b75f:	0f 83 a2 0e 00 00    	jae    2f5c607 <<standard::voice::Voice>::generate_sample+0x2307>
 2f5b765:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b769:	4c 89 d8             	mov    %r11,%rax
 2f5b76c:	48 0f 44 44 24 08    	cmove  0x8(%rsp),%rax
 2f5b772:	48 83 fe 07          	cmp    $0x7,%rsi
 2f5b776:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f5b77b:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f5b77f:	48 85 f6             	test   %rsi,%rsi
 2f5b782:	0f 84 1a ee ff ff    	je     2f5a5a2 <<standard::voice::Voice>::generate_sample+0x2a2>
 2f5b788:	66 0f 10 18          	movupd (%rax),%xmm3
 2f5b78c:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f5b792:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f5b796:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
 2f5b79a:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b79e:	66 0f 58 d3          	addpd  %xmm3,%xmm2
 2f5b7a2:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5b7a6:	0f 84 fa ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b7ac:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b7b0:	4c 89 d8             	mov    %r11,%rax
 2f5b7b3:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f5b7b8:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b7bc:	66 0f 10 58 10       	movupd 0x10(%rax),%xmm3
 2f5b7c1:	f2 0f 10 64 24 28    	movsd  0x28(%rsp),%xmm4
 2f5b7c7:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b7cb:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b7cf:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b7d3:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5b7d7:	0f 84 c9 ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b7dd:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b7e1:	4c 89 d8             	mov    %r11,%rax
 2f5b7e4:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b7e8:	66 0f 10 58 20       	movupd 0x20(%rax),%xmm3
 2f5b7ed:	f2 0f 10 64 24 30    	movsd  0x30(%rsp),%xmm4
 2f5b7f3:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b7f7:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b7fb:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b7ff:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b803:	0f 84 9d ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b809:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b80d:	4c 89 d8             	mov    %r11,%rax
 2f5b810:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b814:	66 0f 10 58 30       	movupd 0x30(%rax),%xmm3
 2f5b819:	f2 0f 10 64 24 38    	movsd  0x38(%rsp),%xmm4
 2f5b81f:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b823:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b827:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b82b:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5b82f:	0f 84 71 ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b835:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b839:	4c 89 d8             	mov    %r11,%rax
 2f5b83c:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b840:	66 0f 10 58 40       	movupd 0x40(%rax),%xmm3
 2f5b845:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f5b84b:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b84f:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b853:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b857:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5b85b:	0f 84 45 ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b861:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b865:	4c 89 d8             	mov    %r11,%rax
 2f5b868:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b86c:	66 0f 10 58 50       	movupd 0x50(%rax),%xmm3
 2f5b871:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f5b877:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b87b:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b87f:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b883:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5b887:	0f 84 19 ed ff ff    	je     2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b88d:	49 83 fc fe          	cmp    $0xfffffffffffffffe,%r12
 2f5b891:	4c 89 d8             	mov    %r11,%rax
 2f5b894:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5b898:	66 0f 10 58 60       	movupd 0x60(%rax),%xmm3
 2f5b89d:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f5b8a3:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5b8a7:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f5b8ab:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f5b8af:	e9 f2 ec ff ff       	jmp    2f5a5a6 <<standard::voice::Voice>::generate_sample+0x2a6>
 2f5b8b4:	f2 41 0f 10 95 e8 01 	movsd  0x1e8(%r13),%xmm2
 2f5b8bb:	00 00 
 2f5b8bd:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
 2f5b8c1:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b8c5:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5b8c9:	f2 0f c2 f3 01       	cmpltsd %xmm3,%xmm6
 2f5b8ce:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f5b8d3:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5b8d7:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
 2f5b8dc:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f5b8e1:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
 2f5b8e6:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f5b8ea:	f2 41 0f 59 f4       	mulsd  %xmm12,%xmm6
 2f5b8ef:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5b8f3:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5b8f7:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f5b8fc:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
 2f5b900:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5b905:	89 c1                	mov    %eax,%ecx
 2f5b907:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5b90a:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5b90f:	89 c1                	mov    %eax,%ecx
 2f5b911:	83 e1 01             	and    $0x1,%ecx
 2f5b914:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5b917:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5b91b:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5b91f:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b923:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f5b928:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f5b92d:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5b931:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5b937:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5b93b:	f2 41 0f 10 14 ca    	movsd  (%r10,%rcx,8),%xmm2
 2f5b941:	f2 41 0f 10 74 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm6
 2f5b948:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5b94c:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5b950:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5b954:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5b958:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5b95c:	83 e0 02             	and    $0x2,%eax
 2f5b95f:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b962:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5b966:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
 2f5b96b:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5b96f:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5b973:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5b977:	75 09                	jne    2f5b982 <<standard::voice::Voice>::generate_sample+0x1682>
 2f5b979:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b97d:	e9 e1 fb ff ff       	jmp    2f5b563 <<standard::voice::Voice>::generate_sample+0x1263>
 2f5b982:	f2 41 0f 10 9d f0 01 	movsd  0x1f0(%r13),%xmm3
 2f5b989:	00 00 
 2f5b98b:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5b98f:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5b993:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f5b997:	f2 0f c2 fc 01       	cmpltsd %xmm4,%xmm7
 2f5b99c:	66 41 0f 54 f8       	andpd  %xmm8,%xmm7
 2f5b9a1:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f5b9a5:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
 2f5b9aa:	f2 0f c2 f3 02       	cmplesd %xmm3,%xmm6
 2f5b9af:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f5b9b4:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f5b9b8:	f2 41 0f 59 fc       	mulsd  %xmm12,%xmm7
 2f5b9bd:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5b9c1:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5b9c5:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f5b9ca:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f5b9ce:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5b9d3:	89 c1                	mov    %eax,%ecx
 2f5b9d5:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5b9d8:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f5b9dd:	89 c1                	mov    %eax,%ecx
 2f5b9df:	83 e1 01             	and    $0x1,%ecx
 2f5b9e2:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5b9e5:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5b9e9:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f5b9ed:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5b9f1:	66 41 0f 54 f6       	andpd  %xmm14,%xmm6
 2f5b9f6:	f2 41 0f 59 f7       	mulsd  %xmm15,%xmm6
 2f5b9fb:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f5b9ff:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5ba05:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5ba09:	f2 41 0f 10 1c ca    	movsd  (%r10,%rcx,8),%xmm3
 2f5ba0f:	f2 41 0f 10 7c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm7
 2f5ba16:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
 2f5ba1a:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5ba1f:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5ba24:	f2 44 0f 10 05 db aa 	movsd  -0x2f55525(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f5ba2b:	0a fd 
 2f5ba2d:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5ba31:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5ba35:	83 e0 02             	and    $0x2,%eax
 2f5ba38:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5ba3b:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5ba3f:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
 2f5ba44:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5ba48:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5ba4c:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ba50:	0f 84 0d fb ff ff    	je     2f5b563 <<standard::voice::Voice>::generate_sample+0x1263>
 2f5ba56:	f2 41 0f 10 a5 f8 01 	movsd  0x1f8(%r13),%xmm4
 2f5ba5d:	00 00 
 2f5ba5f:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f5ba63:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5ba67:	66 45 0f 28 d8       	movapd %xmm8,%xmm11
 2f5ba6c:	66 44 0f 28 c4       	movapd %xmm4,%xmm8
 2f5ba71:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f5ba77:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5ba7c:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
 2f5ba81:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5ba86:	f2 0f c2 fc 02       	cmplesd %xmm4,%xmm7
 2f5ba8b:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5ba90:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5ba95:	f2 45 0f 59 c4       	mulsd  %xmm12,%xmm8
 2f5ba9a:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5ba9e:	f2 41 0f 5f e0       	maxsd  %xmm8,%xmm4
 2f5baa3:	66 41 0f 28 fd       	movapd %xmm13,%xmm7
 2f5baa8:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
 2f5baac:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5bab1:	89 c1                	mov    %eax,%ecx
 2f5bab3:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5bab6:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f5babb:	89 c1                	mov    %eax,%ecx
 2f5babd:	83 e1 01             	and    $0x1,%ecx
 2f5bac0:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5bac3:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5bac7:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bacc:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5bad0:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f5bad5:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f5bada:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f5bade:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5bae4:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5bae8:	f2 41 0f 10 24 ca    	movsd  (%r10,%rcx,8),%xmm4
 2f5baee:	f2 45 0f 10 44 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm8
 2f5baf5:	f2 44 0f 5c c4       	subsd  %xmm4,%xmm8
 2f5bafa:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5baff:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f5bb04:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f5bb09:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5bb0d:	83 e0 02             	and    $0x2,%eax
 2f5bb10:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bb14:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5bb19:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5bb1e:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
 2f5bb23:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
 2f5bb27:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5bb2b:	75 12                	jne    2f5bb3f <<standard::voice::Voice>::generate_sample+0x183f>
 2f5bb2d:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5bb31:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bb35:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5bb3a:	e9 bd 01 00 00       	jmp    2f5bcfc <<standard::voice::Voice>::generate_sample+0x19fc>
 2f5bb3f:	f2 41 0f 10 b5 00 02 	movsd  0x200(%r13),%xmm6
 2f5bb46:	00 00 
 2f5bb48:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f5bb4c:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5bb50:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f5bb55:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f5bb5b:	66 45 0f 54 cb       	andpd  %xmm11,%xmm9
 2f5bb60:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f5bb65:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5bb6a:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f5bb70:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5bb75:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f5bb7a:	f2 45 0f 59 cc       	mulsd  %xmm12,%xmm9
 2f5bb7f:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5bb83:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f5bb88:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f5bb8d:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f5bb92:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5bb97:	89 c1                	mov    %eax,%ecx
 2f5bb99:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bb9d:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f5bba2:	89 c1                	mov    %eax,%ecx
 2f5bba4:	83 e1 01             	and    $0x1,%ecx
 2f5bba7:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5bbaa:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5bbae:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f5bbb3:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5bbb8:	66 45 0f 54 c6       	andpd  %xmm14,%xmm8
 2f5bbbd:	f2 45 0f 59 c7       	mulsd  %xmm15,%xmm8
 2f5bbc2:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f5bbc7:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5bbcd:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5bbd1:	f2 41 0f 10 34 ca    	movsd  (%r10,%rcx,8),%xmm6
 2f5bbd7:	f2 45 0f 10 4c ca 08 	movsd  0x8(%r10,%rcx,8),%xmm9
 2f5bbde:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f5bbe3:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f5bbe8:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f5bbed:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f5bbf2:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5bbf7:	83 e0 02             	and    $0x2,%eax
 2f5bbfa:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5bbfe:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f5bc03:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5bc08:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f5bc0d:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5bc12:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5bc16:	0f 84 ce 00 00 00    	je     2f5bcea <<standard::voice::Voice>::generate_sample+0x19ea>
 2f5bc1c:	f2 41 0f 58 ad 08 02 	addsd  0x208(%r13),%xmm5
 2f5bc23:	00 00 
 2f5bc25:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f5bc29:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
 2f5bc2e:	f2 41 0f c2 f8 01    	cmpltsd %xmm8,%xmm7
 2f5bc34:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5bc39:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5bc3d:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5bc42:	f2 44 0f c2 c5 02    	cmplesd %xmm5,%xmm8
 2f5bc48:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5bc4d:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bc52:	f2 41 0f 59 fc       	mulsd  %xmm12,%xmm7
 2f5bc57:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bc5b:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f5bc5f:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f5bc64:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f5bc69:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5bc6e:	89 c1                	mov    %eax,%ecx
 2f5bc70:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5bc73:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5bc78:	89 c1                	mov    %eax,%ecx
 2f5bc7a:	83 e1 01             	and    $0x1,%ecx
 2f5bc7d:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bc81:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5bc86:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5bc8a:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f5bc8f:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f5bc94:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f5bc99:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5bc9d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5bca3:	41 0f 43 c9          	cmovae %r9d,%ecx
 2f5bca7:	f2 41 0f 10 3c ca    	movsd  (%r10,%rcx,8),%xmm7
 2f5bcad:	f2 45 0f 10 44 ca 08 	movsd  0x8(%r10,%rcx,8),%xmm8
 2f5bcb4:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5bcb9:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5bcbd:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5bcc2:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f5bcc7:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f5bccc:	83 e0 02             	and    $0x2,%eax
 2f5bccf:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5bcd3:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5bcd8:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f5bcdc:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5bce1:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5bce6:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f5bcea:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5bcee:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5bcf3:	f2 44 0f 10 15 14 a8 	movsd  -0x2f557ec(%rip),%xmm10        # 6510 <__abi_tag+0x6214>
 2f5bcfa:	0a fd 
 2f5bcfc:	f2 44 0f 10 0d 33 a7 	movsd  -0x2f558cd(%rip),%xmm9        # 6438 <__abi_tag+0x613c>
 2f5bd03:	0a fd 
 2f5bd05:	e9 65 f8 ff ff       	jmp    2f5b56f <<standard::voice::Voice>::generate_sample+0x126f>
 2f5bd0a:	41 c6 86 57 02 00 00 	movb   $0x0,0x257(%r14)
 2f5bd11:	00 
 2f5bd12:	41 c6 86 7f 02 00 00 	movb   $0x0,0x27f(%r14)
 2f5bd19:	00 
 2f5bd1a:	41 c6 86 a7 02 00 00 	movb   $0x0,0x2a7(%r14)
 2f5bd21:	00 
 2f5bd22:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5bd26:	eb 25                	jmp    2f5bd4d <<standard::voice::Voice>::generate_sample+0x1a4d>
 2f5bd28:	41 c6 86 e6 0d 00 00 	movb   $0x7,0xde6(%r14)
 2f5bd2f:	07 
 2f5bd30:	41 0f b6 9e e5 0d 00 	movzbl 0xde5(%r14),%ebx
 2f5bd37:	00 
 2f5bd38:	4c 8b a4 24 a8 00 00 	mov    0xa8(%rsp),%r12
 2f5bd3f:	00 
 2f5bd40:	49 8d ae a8 01 00 00 	lea    0x1a8(%r14),%rbp
 2f5bd47:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5bd4d:	66 0f 28 44 24 60    	movapd 0x60(%rsp),%xmm0
 2f5bd53:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5bd57:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5bd5b:	49 8d 86 88 00 00 00 	lea    0x88(%r14),%rax
 2f5bd62:	84 db                	test   %bl,%bl
 2f5bd64:	0f 84 10 02 00 00    	je     2f5bf7a <<standard::voice::Voice>::generate_sample+0x1c7a>
 2f5bd6a:	f2 45 0f 10 86 38 02 	movsd  0x238(%r14),%xmm8
 2f5bd71:	00 00 
 2f5bd73:	f2 45 0f 59 86 88 0d 	mulsd  0xd88(%r14),%xmm8
 2f5bd7a:	00 00 
 2f5bd7c:	f2 45 0f 59 86 d0 0d 	mulsd  0xdd0(%r14),%xmm8
 2f5bd83:	00 00 
 2f5bd85:	f2 44 0f 5d 05 fa a6 	minsd  -0x2f55906(%rip),%xmm8        # 6488 <__abi_tag+0x618c>
 2f5bd8c:	0a fd 
 2f5bd8e:	66 48 0f 7e c1       	movq   %xmm0,%rcx
 2f5bd93:	48 c1 e9 34          	shr    $0x34,%rcx
 2f5bd97:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f5bd9d:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f5bda3:	0f 92 c2             	setb   %dl
 2f5bda6:	66 4c 0f 7e c1       	movq   %xmm8,%rcx
 2f5bdab:	48 c1 e9 34          	shr    $0x34,%rcx
 2f5bdaf:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f5bdb5:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f5bdbb:	0f 92 c1             	setb   %cl
 2f5bdbe:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
 2f5bdc5:	00 
 2f5bdc6:	48 c1 ee 34          	shr    $0x34,%rsi
 2f5bdca:	81 e6 ff 07 00 00    	and    $0x7ff,%esi
 2f5bdd0:	81 fe ff 07 00 00    	cmp    $0x7ff,%esi
 2f5bdd6:	40 0f 92 c6          	setb   %sil
 2f5bdda:	0f 29 44 24 60       	movaps %xmm0,0x60(%rsp)
 2f5bddf:	66 0f 6d c0          	punpckhqdq %xmm0,%xmm0
 2f5bde3:	66 48 0f 7e c7       	movq   %xmm0,%rdi
 2f5bde8:	48 c1 ef 34          	shr    $0x34,%rdi
 2f5bdec:	81 e7 ff 07 00 00    	and    $0x7ff,%edi
 2f5bdf2:	81 ff fe 07 00 00    	cmp    $0x7fe,%edi
 2f5bdf8:	0f 87 5e 01 00 00    	ja     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5bdfe:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5be03:	66 0f 2e 05 e5 a5 0a 	ucomisd -0x2f55a1b(%rip),%xmm0        # 63f0 <__abi_tag+0x60f4>
 2f5be0a:	fd 
 2f5be0b:	0f 82 4b 01 00 00    	jb     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be11:	40 84 f6             	test   %sil,%sil
 2f5be14:	0f 84 42 01 00 00    	je     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be1a:	84 d2                	test   %dl,%dl
 2f5be1c:	0f 84 3a 01 00 00    	je     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be22:	f2 45 0f 10 8e 90 0d 	movsd  0xd90(%r14),%xmm9
 2f5be29:	00 00 
 2f5be2b:	66 44 0f 2e 0d 2c a7 	ucomisd -0x2f558d4(%rip),%xmm9        # 6560 <__abi_tag+0x6264>
 2f5be32:	0a fd 
 2f5be34:	0f 82 22 01 00 00    	jb     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be3a:	f2 0f 10 05 f6 a6 0a 	movsd  -0x2f5590a(%rip),%xmm0        # 6538 <__abi_tag+0x623c>
 2f5be41:	fd 
 2f5be42:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
 2f5be47:	0f 82 0f 01 00 00    	jb     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be4d:	84 c9                	test   %cl,%cl
 2f5be4f:	0f 84 07 01 00 00    	je     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5be55:	0f b6 db             	movzbl %bl,%ebx
 2f5be58:	48 ff cb             	dec    %rbx
 2f5be5b:	f6 c3 01             	test   $0x1,%bl
 2f5be5e:	75 16                	jne    2f5be76 <<standard::voice::Voice>::generate_sample+0x1b76>
 2f5be60:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be64:	66 41 0f 11 86 08 01 	movupd %xmm0,0x108(%r14)
 2f5be6b:	00 00 
 2f5be6d:	66 41 0f 11 86 98 01 	movupd %xmm0,0x198(%r14)
 2f5be74:	00 00 
 2f5be76:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be7a:	66 0f c2 44 24 60 00 	cmpeqpd 0x60(%rsp),%xmm0
 2f5be81:	66 0f 50 c8          	movmskpd %xmm0,%ecx
 2f5be85:	83 f9 03             	cmp    $0x3,%ecx
 2f5be88:	0f 85 4a 01 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5be8e:	f2 41 0f 10 8e c0 00 	movsd  0xc0(%r14),%xmm1
 2f5be95:	00 00 
 2f5be97:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5be9b:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5be9f:	0f 85 33 01 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bea5:	0f 8a 2d 01 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5beab:	f2 41 0f 10 8e c8 00 	movsd  0xc8(%r14),%xmm1
 2f5beb2:	00 00 
 2f5beb4:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5beb8:	0f 85 1a 01 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bebe:	0f 8a 14 01 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bec4:	f6 c3 01             	test   $0x1,%bl
 2f5bec7:	74 32                	je     2f5befb <<standard::voice::Voice>::generate_sample+0x1bfb>
 2f5bec9:	f2 41 0f 10 8e 08 01 	movsd  0x108(%r14),%xmm1
 2f5bed0:	00 00 
 2f5bed2:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bed6:	0f 85 fc 00 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bedc:	0f 8a f6 00 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bee2:	f2 41 0f 10 8e 10 01 	movsd  0x110(%r14),%xmm1
 2f5bee9:	00 00 
 2f5beeb:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5beef:	0f 85 e3 00 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bef5:	0f 8a dd 00 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5befb:	f2 41 0f 10 8e 50 01 	movsd  0x150(%r14),%xmm1
 2f5bf02:	00 00 
 2f5bf04:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bf08:	0f 85 ca 00 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf0e:	0f 8a c4 00 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf14:	f2 41 0f 10 8e 58 01 	movsd  0x158(%r14),%xmm1
 2f5bf1b:	00 00 
 2f5bf1d:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bf21:	0f 85 b1 00 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf27:	0f 8a ab 00 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf2d:	f6 c3 01             	test   $0x1,%bl
 2f5bf30:	74 2a                	je     2f5bf5c <<standard::voice::Voice>::generate_sample+0x1c5c>
 2f5bf32:	f2 41 0f 10 8e 98 01 	movsd  0x198(%r14),%xmm1
 2f5bf39:	00 00 
 2f5bf3b:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bf3f:	0f 85 93 00 00 00    	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf45:	0f 8a 8d 00 00 00    	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf4b:	f2 41 0f 10 8e a0 01 	movsd  0x1a0(%r14),%xmm1
 2f5bf52:	00 00 
 2f5bf54:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f5bf58:	75 7e                	jne    2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf5a:	7a 7c                	jp     2f5bfd8 <<standard::voice::Voice>::generate_sample+0x1cd8>
 2f5bf5c:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5bf60:	f3 41 0f 7f 04 24    	movdqu %xmm0,(%r12)
 2f5bf66:	e9 59 06 00 00       	jmp    2f5c5c4 <<standard::voice::Voice>::generate_sample+0x22c4>
 2f5bf6b:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5bf6f:	f3 41 0f 7f 04 24    	movdqu %xmm0,(%r12)
 2f5bf75:	e9 5a 06 00 00       	jmp    2f5c5d4 <<standard::voice::Voice>::generate_sample+0x22d4>
 2f5bf7a:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f5bf7e:	0f 84 3d 01 00 00    	je     2f5c0c1 <<standard::voice::Voice>::generate_sample+0x1dc1>
 2f5bf84:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5bf88:	31 c9                	xor    %ecx,%ecx
 2f5bf8a:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5bf8e:	31 f6                	xor    %esi,%esi
 2f5bf90:	eb 17                	jmp    2f5bfa9 <<standard::voice::Voice>::generate_sample+0x1ca9>
 2f5bf92:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5bf99:	1f 84 00 00 00 00 00 
 2f5bfa0:	66 0f 11 46 38       	movupd %xmm0,0x38(%rsi)
 2f5bfa5:	48 83 c6 48          	add    $0x48,%rsi
 2f5bfa9:	48 85 f6             	test   %rsi,%rsi
 2f5bfac:	74 05                	je     2f5bfb3 <<standard::voice::Voice>::generate_sample+0x1cb3>
 2f5bfae:	48 39 d6             	cmp    %rdx,%rsi
 2f5bfb1:	75 ed                	jne    2f5bfa0 <<standard::voice::Voice>::generate_sample+0x1ca0>
 2f5bfb3:	48 81 f9 20 01 00 00 	cmp    $0x120,%rcx
 2f5bfba:	0f 84 f6 00 00 00    	je     2f5c0b6 <<standard::voice::Voice>::generate_sample+0x1db6>
 2f5bfc0:	48 8d 34 08          	lea    (%rax,%rcx,1),%rsi
 2f5bfc4:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
 2f5bfc8:	48 81 c2 90 00 00 00 	add    $0x90,%rdx
 2f5bfcf:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f5bfd6:	eb c8                	jmp    2f5bfa0 <<standard::voice::Voice>::generate_sample+0x1ca0>
 2f5bfd8:	49 89 df             	mov    %rbx,%r15
 2f5bfdb:	49 d1 ef             	shr    %r15
 2f5bfde:	83 38 01             	cmpl   $0x1,(%rax)
 2f5bfe1:	0f 85 e5 00 00 00    	jne    2f5c0cc <<standard::voice::Voice>::generate_sample+0x1dcc>
 2f5bfe7:	f2 41 0f 10 a6 90 00 	movsd  0x90(%r14),%xmm4
 2f5bfee:	00 00 
 2f5bff0:	f2 41 0f 10 9e 98 00 	movsd  0x98(%r14),%xmm3
 2f5bff7:	00 00 
 2f5bff9:	f2 41 0f 10 8e a0 00 	movsd  0xa0(%r14),%xmm1
 2f5c000:	00 00 
 2f5c002:	f2 41 0f 10 86 a8 00 	movsd  0xa8(%r14),%xmm0
 2f5c009:	00 00 
 2f5c00b:	66 41 0f 10 96 b0 00 	movupd 0xb0(%r14),%xmm2
 2f5c012:	00 00 
 2f5c014:	66 41 0f 2e e0       	ucomisd %xmm8,%xmm4
 2f5c019:	75 18                	jne    2f5c033 <<standard::voice::Voice>::generate_sample+0x1d33>
 2f5c01b:	7a 16                	jp     2f5c033 <<standard::voice::Voice>::generate_sample+0x1d33>
 2f5c01d:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f5c022:	75 0f                	jne    2f5c033 <<standard::voice::Voice>::generate_sample+0x1d33>
 2f5c024:	7a 0d                	jp     2f5c033 <<standard::voice::Voice>::generate_sample+0x1d33>
 2f5c026:	66 0f 2e 0c 24       	ucomisd (%rsp),%xmm1
 2f5c02b:	75 06                	jne    2f5c033 <<standard::voice::Voice>::generate_sample+0x1d33>
 2f5c02d:	0f 8b 54 01 00 00    	jnp    2f5c187 <<standard::voice::Voice>::generate_sample+0x1e87>
 2f5c033:	66 0f 2e 0c 24       	ucomisd (%rsp),%xmm1
 2f5c038:	f2 0f 10 2d 68 a6 0a 	movsd  -0x2f55998(%rip),%xmm5        # 66a8 <__abi_tag+0x63ac>
 2f5c03f:	fd 
 2f5c040:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f5c044:	f2 41 0f 5f f8       	maxsd  %xmm8,%xmm7
 2f5c049:	f2 0f 10 35 9f a4 0a 	movsd  -0x2f55b61(%rip),%xmm6        # 64f0 <__abi_tag+0x61f4>
 2f5c050:	fd 
 2f5c051:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5c055:	f2 0f 5d cf          	minsd  %xmm7,%xmm1
 2f5c059:	0f 85 86 00 00 00    	jne    2f5c0e5 <<standard::voice::Voice>::generate_sample+0x1de5>
 2f5c05f:	0f 8a 80 00 00 00    	jp     2f5c0e5 <<standard::voice::Voice>::generate_sample+0x1de5>
 2f5c065:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f5c069:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f5c06d:	66 0f 2e f1          	ucomisd %xmm1,%xmm6
 2f5c071:	75 72                	jne    2f5c0e5 <<standard::voice::Voice>::generate_sample+0x1de5>
 2f5c073:	7a 70                	jp     2f5c0e5 <<standard::voice::Voice>::generate_sample+0x1de5>
 2f5c075:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f5c07a:	0f 85 69 05 00 00    	jne    2f5c5e9 <<standard::voice::Voice>::generate_sample+0x22e9>
 2f5c080:	0f 8a 63 05 00 00    	jp     2f5c5e9 <<standard::voice::Voice>::generate_sample+0x22e9>
 2f5c086:	49 c7 86 88 00 00 00 	movq   $0x1,0x88(%r14)
 2f5c08d:	01 00 00 00 
 2f5c091:	f2 45 0f 11 86 90 00 	movsd  %xmm8,0x90(%r14)
 2f5c098:	00 00 
 2f5c09a:	f2 45 0f 11 8e 98 00 	movsd  %xmm9,0x98(%r14)
 2f5c0a1:	00 00 
 2f5c0a3:	f2 0f 10 0c 24       	movsd  (%rsp),%xmm1
 2f5c0a8:	f2 41 0f 11 8e a0 00 	movsd  %xmm1,0xa0(%r14)
 2f5c0af:	00 00 
 2f5c0b1:	e9 d1 00 00 00       	jmp    2f5c187 <<standard::voice::Voice>::generate_sample+0x1e87>
 2f5c0b6:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
 2f5c0bd:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5c0c1:	66 41 0f 11 04 24    	movupd %xmm0,(%r12)
 2f5c0c7:	e9 f8 04 00 00       	jmp    2f5c5c4 <<standard::voice::Voice>::generate_sample+0x22c4>
 2f5c0cc:	f2 0f 10 05 d4 a5 0a 	movsd  -0x2f55a2c(%rip),%xmm0        # 66a8 <__abi_tag+0x63ac>
 2f5c0d3:	fd 
 2f5c0d4:	f2 41 0f 5f c0       	maxsd  %xmm8,%xmm0
 2f5c0d9:	f2 0f 10 0d 0f a4 0a 	movsd  -0x2f55bf1(%rip),%xmm1        # 64f0 <__abi_tag+0x61f4>
 2f5c0e0:	fd 
 2f5c0e1:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f5c0e5:	f2 0f 5e 0c 24       	divsd  (%rsp),%xmm1
 2f5c0ea:	f2 0f 59 0d ee a5 0a 	mulsd  -0x2f55a12(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f5c0f1:	fd 
 2f5c0f2:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5c0f6:	f2 44 0f 11 44 24 10 	movsd  %xmm8,0x10(%rsp)
 2f5c0fd:	f2 44 0f 11 4c 24 08 	movsd  %xmm9,0x8(%rsp)
 2f5c104:	ff 15 fe ce 05 00    	call   *0x5cefe(%rip)        # 2fb9008 <tan@GLIBC_2.2.5>
 2f5c10a:	f2 0f 10 24 24       	movsd  (%rsp),%xmm4
 2f5c10f:	f2 44 0f 10 4c 24 08 	movsd  0x8(%rsp),%xmm9
 2f5c116:	f2 44 0f 10 44 24 10 	movsd  0x10(%rsp),%xmm8
 2f5c11d:	f2 0f 10 0d e3 a3 0a 	movsd  -0x2f55c1d(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5c124:	fd 
 2f5c125:	66 0f 28 d1          	movapd %xmm1,%xmm2
 2f5c129:	f2 41 0f 5e d1       	divsd  %xmm9,%xmm2
 2f5c12e:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5c132:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5c136:	f2 0f 59 da          	mulsd  %xmm2,%xmm3
 2f5c13a:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5c13e:	f2 0f 5e cb          	divsd  %xmm3,%xmm1
 2f5c142:	49 c7 86 88 00 00 00 	movq   $0x1,0x88(%r14)
 2f5c149:	01 00 00 00 
 2f5c14d:	f2 45 0f 11 86 90 00 	movsd  %xmm8,0x90(%r14)
 2f5c154:	00 00 
 2f5c156:	f2 45 0f 11 8e 98 00 	movsd  %xmm9,0x98(%r14)
 2f5c15d:	00 00 
 2f5c15f:	f2 41 0f 11 a6 a0 00 	movsd  %xmm4,0xa0(%r14)
 2f5c166:	00 00 
 2f5c168:	f2 41 0f 11 86 a8 00 	movsd  %xmm0,0xa8(%r14)
 2f5c16f:	00 00 
 2f5c171:	f2 41 0f 11 96 b0 00 	movsd  %xmm2,0xb0(%r14)
 2f5c178:	00 00 
 2f5c17a:	f2 41 0f 11 8e b8 00 	movsd  %xmm1,0xb8(%r14)
 2f5c181:	00 00 
 2f5c183:	66 0f 14 d1          	unpcklpd %xmm1,%xmm2
 2f5c187:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5c18b:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f5c18f:	66 0f 14 ca          	unpcklpd %xmm2,%xmm1
 2f5c193:	66 0f 15 d2          	unpckhpd %xmm2,%xmm2
 2f5c197:	4d 85 ff             	test   %r15,%r15
 2f5c19a:	0f 84 2e 01 00 00    	je     2f5c2ce <<standard::voice::Voice>::generate_sample+0x1fce>
 2f5c1a0:	49 83 ff 01          	cmp    $0x1,%r15
 2f5c1a4:	0f 85 9d 02 00 00    	jne    2f5c447 <<standard::voice::Voice>::generate_sample+0x2147>
 2f5c1aa:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c1b1:	00 00 
 2f5c1b3:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c1ba:	00 00 
 2f5c1bc:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c1c3:	00 00 
 2f5c1c5:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c1cc:	00 00 
 2f5c1ce:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c1d2:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c1d6:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c1dd:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c1e2:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c1e7:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c1ec:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c1f0:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c1f5:	66 0f 58 f3          	addpd  %xmm3,%xmm6
 2f5c1f9:	66 0f 28 f8          	movapd %xmm0,%xmm7
 2f5c1fd:	66 0f 59 fe          	mulpd  %xmm6,%xmm7
 2f5c201:	66 0f 58 fc          	addpd  %xmm4,%xmm7
 2f5c205:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5c209:	66 0f 5c f3          	subpd  %xmm3,%xmm6
 2f5c20d:	66 0f 58 ff          	addpd  %xmm7,%xmm7
 2f5c211:	66 0f 5c fc          	subpd  %xmm4,%xmm7
 2f5c215:	66 0f 28 1d d3 a4 0a 	movapd -0x2f55b2d(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c21c:	fd 
 2f5c21d:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f5c222:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c227:	66 0f 28 25 11 a5 0a 	movapd -0x2f55aef(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c22e:	fd 
 2f5c22f:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c235:	66 0f 28 ef          	movapd %xmm7,%xmm5
 2f5c239:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c23d:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c242:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c247:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5c24b:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c24f:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f5c254:	66 44 0f 14 c7       	unpcklpd %xmm7,%xmm8
 2f5c259:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c260:	00 00 
 2f5c262:	66 0f 15 f7          	unpckhpd %xmm7,%xmm6
 2f5c266:	66 41 0f 11 b6 50 01 	movupd %xmm6,0x150(%r14)
 2f5c26d:	00 00 
 2f5c26f:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5c274:	f6 c3 01             	test   $0x1,%bl
 2f5c277:	0f 84 41 03 00 00    	je     2f5c5be <<standard::voice::Voice>::generate_sample+0x22be>
 2f5c27d:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c284:	00 00 
 2f5c286:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c28d:	00 00 
 2f5c28f:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c296:	00 00 
 2f5c298:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c29f:	00 00 
 2f5c2a1:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c2a5:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c2a9:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c2ad:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c2b1:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5c2b5:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5c2b9:	66 0f 58 ce          	addpd  %xmm6,%xmm1
 2f5c2bd:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5c2c1:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c2c5:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5c2c9:	e9 9c 02 00 00       	jmp    2f5c56a <<standard::voice::Voice>::generate_sample+0x226a>
 2f5c2ce:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c2d5:	00 00 
 2f5c2d7:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c2de:	00 00 
 2f5c2e0:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c2e7:	00 00 
 2f5c2e9:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c2f0:	00 00 
 2f5c2f2:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c2f6:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c2fa:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c301:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c306:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c30b:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c310:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f5c315:	66 44 0f 58 cb       	addpd  %xmm3,%xmm9
 2f5c31a:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c31e:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c323:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f5c327:	66 45 0f 58 c9       	addpd  %xmm9,%xmm9
 2f5c32c:	66 44 0f 5c cb       	subpd  %xmm3,%xmm9
 2f5c331:	66 0f 28 fe          	movapd %xmm6,%xmm7
 2f5c335:	66 0f 58 fe          	addpd  %xmm6,%xmm7
 2f5c339:	66 0f 5c fc          	subpd  %xmm4,%xmm7
 2f5c33d:	66 0f 28 1d ab a3 0a 	movapd -0x2f55c55(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c344:	fd 
 2f5c345:	66 45 0f 28 c1       	movapd %xmm9,%xmm8
 2f5c34a:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c34f:	66 0f 28 25 e9 a3 0a 	movapd -0x2f55c17(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c356:	fd 
 2f5c357:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c35d:	66 0f 28 ef          	movapd %xmm7,%xmm5
 2f5c361:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c365:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c36a:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c36f:	66 44 0f 54 cd       	andpd  %xmm5,%xmm9
 2f5c374:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c378:	66 45 0f 28 c1       	movapd %xmm9,%xmm8
 2f5c37d:	66 44 0f 14 c7       	unpcklpd %xmm7,%xmm8
 2f5c382:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c389:	00 00 
 2f5c38b:	66 44 0f 15 cf       	unpckhpd %xmm7,%xmm9
 2f5c390:	66 45 0f 11 8e 50 01 	movupd %xmm9,0x150(%r14)
 2f5c397:	00 00 
 2f5c399:	66 0f 54 ee          	andpd  %xmm6,%xmm5
 2f5c39d:	f6 c3 01             	test   $0x1,%bl
 2f5c3a0:	0f 84 18 02 00 00    	je     2f5c5be <<standard::voice::Voice>::generate_sample+0x22be>
 2f5c3a6:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c3ad:	00 00 
 2f5c3af:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c3b6:	00 00 
 2f5c3b8:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c3bf:	00 00 
 2f5c3c1:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c3c8:	00 00 
 2f5c3ca:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c3ce:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c3d2:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c3d6:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c3da:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5c3de:	66 0f 58 d6          	addpd  %xmm6,%xmm2
 2f5c3e2:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5c3e6:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c3ea:	66 0f 58 d2          	addpd  %xmm2,%xmm2
 2f5c3ee:	66 0f 5c d6          	subpd  %xmm6,%xmm2
 2f5c3f2:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5c3f6:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5c3fa:	66 0f 5c cf          	subpd  %xmm7,%xmm1
 2f5c3fe:	66 0f 28 ea          	movapd %xmm2,%xmm5
 2f5c402:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c406:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c40b:	66 0f 54 d9          	andpd  %xmm1,%xmm3
 2f5c40f:	66 0f c2 dc 02       	cmplepd %xmm4,%xmm3
 2f5c414:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f5c418:	66 0f 54 d3          	andpd  %xmm3,%xmm2
 2f5c41c:	66 0f 54 cb          	andpd  %xmm3,%xmm1
 2f5c420:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f5c424:	66 0f 14 e1          	unpcklpd %xmm1,%xmm4
 2f5c428:	66 41 0f 11 a6 08 01 	movupd %xmm4,0x108(%r14)
 2f5c42f:	00 00 
 2f5c431:	66 0f 15 d1          	unpckhpd %xmm1,%xmm2
 2f5c435:	66 41 0f 11 96 98 01 	movupd %xmm2,0x198(%r14)
 2f5c43c:	00 00 
 2f5c43e:	66 0f 54 d8          	andpd  %xmm0,%xmm3
 2f5c442:	e9 73 01 00 00       	jmp    2f5c5ba <<standard::voice::Voice>::generate_sample+0x22ba>
 2f5c447:	f2 41 0f 10 9e c0 00 	movsd  0xc0(%r14),%xmm3
 2f5c44e:	00 00 
 2f5c450:	66 41 0f 16 9e 50 01 	movhpd 0x150(%r14),%xmm3
 2f5c457:	00 00 
 2f5c459:	f2 41 0f 10 a6 c8 00 	movsd  0xc8(%r14),%xmm4
 2f5c460:	00 00 
 2f5c462:	66 41 0f 16 a6 58 01 	movhpd 0x158(%r14),%xmm4
 2f5c469:	00 00 
 2f5c46b:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c46f:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f5c473:	66 44 0f 28 4c 24 60 	movapd 0x60(%rsp),%xmm9
 2f5c47a:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5c47f:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5c484:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f5c489:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f5c48e:	66 44 0f 58 cb       	addpd  %xmm3,%xmm9
 2f5c493:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5c497:	66 41 0f 59 f1       	mulpd  %xmm9,%xmm6
 2f5c49c:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f5c4a0:	66 41 0f 28 f9       	movapd %xmm9,%xmm7
 2f5c4a5:	66 41 0f 58 f9       	addpd  %xmm9,%xmm7
 2f5c4aa:	66 0f 5c fb          	subpd  %xmm3,%xmm7
 2f5c4ae:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5c4b2:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f5c4b6:	66 0f 28 1d 32 a2 0a 	movapd -0x2f55dce(%rip),%xmm3        # 66f0 <__abi_tag+0x63f4>
 2f5c4bd:	fd 
 2f5c4be:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
 2f5c4c3:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f5c4c8:	66 0f 28 25 70 a2 0a 	movapd -0x2f55d90(%rip),%xmm4        # 6740 <__abi_tag+0x6444>
 2f5c4cf:	fd 
 2f5c4d0:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f5c4d6:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f5c4da:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c4de:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c4e3:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f5c4e8:	66 0f 54 fd          	andpd  %xmm5,%xmm7
 2f5c4ec:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5c4f0:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
 2f5c4f5:	66 44 0f 14 c6       	unpcklpd %xmm6,%xmm8
 2f5c4fa:	66 45 0f 11 86 c0 00 	movupd %xmm8,0xc0(%r14)
 2f5c501:	00 00 
 2f5c503:	66 0f 15 fe          	unpckhpd %xmm6,%xmm7
 2f5c507:	66 41 0f 11 be 50 01 	movupd %xmm7,0x150(%r14)
 2f5c50e:	00 00 
 2f5c510:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5c515:	f6 c3 01             	test   $0x1,%bl
 2f5c518:	0f 84 a0 00 00 00    	je     2f5c5be <<standard::voice::Voice>::generate_sample+0x22be>
 2f5c51e:	f2 41 0f 10 b6 08 01 	movsd  0x108(%r14),%xmm6
 2f5c525:	00 00 
 2f5c527:	f2 41 0f 10 be 10 01 	movsd  0x110(%r14),%xmm7
 2f5c52e:	00 00 
 2f5c530:	66 41 0f 16 b6 98 01 	movhpd 0x198(%r14),%xmm6
 2f5c537:	00 00 
 2f5c539:	66 41 0f 16 be a0 01 	movhpd 0x1a0(%r14),%xmm7
 2f5c540:	00 00 
 2f5c542:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f5c546:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f5c54a:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f5c54e:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f5c552:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5c556:	66 0f 58 d6          	addpd  %xmm6,%xmm2
 2f5c55a:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5c55e:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f5c562:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f5c566:	66 0f 58 ca          	addpd  %xmm2,%xmm1
 2f5c56a:	66 0f 5c ce          	subpd  %xmm6,%xmm1
 2f5c56e:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5c572:	66 0f 5c c7          	subpd  %xmm7,%xmm0
 2f5c576:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5c57a:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f5c57e:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f5c583:	66 0f 54 d8          	andpd  %xmm0,%xmm3
 2f5c587:	66 0f c2 dc 02       	cmplepd %xmm4,%xmm3
 2f5c58c:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f5c590:	66 0f 54 cb          	andpd  %xmm3,%xmm1
 2f5c594:	66 0f 54 c3          	andpd  %xmm3,%xmm0
 2f5c598:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5c59c:	66 0f 14 e0          	unpcklpd %xmm0,%xmm4
 2f5c5a0:	66 41 0f 11 a6 08 01 	movupd %xmm4,0x108(%r14)
 2f5c5a7:	00 00 
 2f5c5a9:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f5c5ad:	66 41 0f 11 8e 98 01 	movupd %xmm1,0x198(%r14)
 2f5c5b4:	00 00 
 2f5c5b6:	66 0f 54 da          	andpd  %xmm2,%xmm3
 2f5c5ba:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f5c5be:	66 41 0f 11 2c 24    	movupd %xmm5,(%r12)
 2f5c5c4:	4c 89 f7             	mov    %r14,%rdi
 2f5c5c7:	e8 b4 57 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5c5cc:	48 89 ef             	mov    %rbp,%rdi
 2f5c5cf:	e8 ac 57 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5c5d4:	4c 89 e0             	mov    %r12,%rax
 2f5c5d7:	48 81 c4 48 01 00 00 	add    $0x148,%rsp
 2f5c5de:	5b                   	pop    %rbx
 2f5c5df:	41 5c                	pop    %r12
 2f5c5e1:	41 5d                	pop    %r13
 2f5c5e3:	41 5e                	pop    %r14
 2f5c5e5:	41 5f                	pop    %r15
 2f5c5e7:	5d                   	pop    %rbp
 2f5c5e8:	c3                   	ret
 2f5c5e9:	f2 0f 10 24 24       	movsd  (%rsp),%xmm4
 2f5c5ee:	e9 2a fb ff ff       	jmp    2f5c11d <<standard::voice::Voice>::generate_sample+0x1e1d>
 2f5c5f3:	48 8d 0d 16 a3 05 00 	lea    0x5a316(%rip),%rcx        # 2fb6910 <anon.3e7f41cc5fe64266a8da90a1248c1dc0.8.llvm.13038905082313233980>
 2f5c5fa:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c5ff:	31 ff                	xor    %edi,%edi
 2f5c601:	ff 15 09 ca 05 00    	call   *0x5ca09(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5c607:	48 8d 0d fa 9d 05 00 	lea    0x59dfa(%rip),%rcx        # 2fb6408 <__frame_dummy_init_array_entry+0x8>
 2f5c60e:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c613:	31 ff                	xor    %edi,%edi
 2f5c615:	ff 15 f5 c9 05 00    	call   *0x5c9f5(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5c61b:	48 8d 0d 2e 9e 05 00 	lea    0x59e2e(%rip),%rcx        # 2fb6450 <__frame_dummy_init_array_entry+0x50>
 2f5c622:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c627:	31 ff                	xor    %edi,%edi
 2f5c629:	ff 15 e1 c9 05 00    	call   *0x5c9e1(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5c62f:	48 8d 0d 02 9e 05 00 	lea    0x59e02(%rip),%rcx        # 2fb6438 <__frame_dummy_init_array_entry+0x38>
 2f5c636:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c63b:	31 ff                	xor    %edi,%edi
 2f5c63d:	ff 15 cd c9 05 00    	call   *0x5c9cd(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5c643:	4c 89 f7             	mov    %r14,%rdi
 2f5c646:	e8 85 58 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5c64b:	e9 ab dd ff ff       	jmp    2f5a3fb <<standard::voice::Voice>::generate_sample+0xfb>
 2f5c650:	48 89 ef             	mov    %rbp,%rdi
 2f5c653:	e8 78 58 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5c658:	e9 e4 dd ff ff       	jmp    2f5a441 <<standard::voice::Voice>::generate_sample+0x141>
 2f5c65d:	48 8d 0d bc 9d 05 00 	lea    0x59dbc(%rip),%rcx        # 2fb6420 <__frame_dummy_init_array_entry+0x20>
 2f5c664:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5c669:	31 ff                	xor    %edi,%edi
 2f5c66b:	ff 15 9f c9 05 00    	call   *0x5c99f(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5c671:	cc                   	int3
 2f5c672:	cc                   	int3
 2f5c673:	cc                   	int3
 2f5c674:	cc                   	int3
 2f5c675:	cc                   	int3
 2f5c676:	cc                   	int3
 2f5c677:	cc                   	int3
 2f5c678:	cc                   	int3
 2f5c679:	cc                   	int3
 2f5c67a:	cc                   	int3
 2f5c67b:	cc                   	int3
 2f5c67c:	cc                   	int3
 2f5c67d:	cc                   	int3
 2f5c67e:	cc                   	int3
 2f5c67f:	cc                   	int3


0000000002f5c680 <<standard::voice::Voice>::generate_samples>:
 2f5c680:	55                   	push   %rbp
 2f5c681:	41 57                	push   %r15
 2f5c683:	41 56                	push   %r14
 2f5c685:	41 55                	push   %r13
 2f5c687:	41 54                	push   %r12
 2f5c689:	53                   	push   %rbx
 2f5c68a:	48 81 ec 68 01 00 00 	sub    $0x168,%rsp
 2f5c691:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
 2f5c696:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
 2f5c69b:	48 89 74 24 38       	mov    %rsi,0x38(%rsp)
 2f5c6a0:	4d 85 c0             	test   %r8,%r8
 2f5c6a3:	74 60                	je     2f5c705 <<standard::voice::Voice>::generate_samples+0x85>
 2f5c6a5:	4d 89 c7             	mov    %r8,%r15
 2f5c6a8:	49 89 fc             	mov    %rdi,%r12
 2f5c6ab:	4c 8b 74 24 30       	mov    0x30(%rsp),%r14
 2f5c6b0:	4d 8d 6e 10          	lea    0x10(%r14),%r13
 2f5c6b4:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
 2f5c6bb:	00 
 2f5c6bc:	4c 89 e6             	mov    %r12,%rsi
 2f5c6bf:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f5c6c5:	48 8b 5c 24 38       	mov    0x38(%rsp),%rbx
 2f5c6ca:	48 89 da             	mov    %rbx,%rdx
 2f5c6cd:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
 2f5c6d2:	e8 29 dc ff ff       	call   2f5a300 <<standard::voice::Voice>::generate_sample>
 2f5c6d7:	0f 10 84 24 f0 00 00 	movups 0xf0(%rsp),%xmm0
 2f5c6de:	00 
 2f5c6df:	41 0f 11 06          	movups %xmm0,(%r14)
 2f5c6e3:	41 80 bc 24 56 02 00 	cmpb   $0x0,0x256(%r12)
 2f5c6ea:	00 00 
 2f5c6ec:	75 29                	jne    2f5c717 <<standard::voice::Voice>::generate_samples+0x97>
 2f5c6ee:	41 80 bc 24 7e 02 00 	cmpb   $0x0,0x27e(%r12)
 2f5c6f5:	00 00 
 2f5c6f7:	75 1e                	jne    2f5c717 <<standard::voice::Voice>::generate_samples+0x97>
 2f5c6f9:	49 83 ff 01          	cmp    $0x1,%r15
 2f5c6fd:	f3 0f 7e 44 24 08    	movq   0x8(%rsp),%xmm0
 2f5c703:	75 42                	jne    2f5c747 <<standard::voice::Voice>::generate_samples+0xc7>
 2f5c705:	48 81 c4 68 01 00 00 	add    $0x168,%rsp
 2f5c70c:	5b                   	pop    %rbx
 2f5c70d:	41 5c                	pop    %r12
 2f5c70f:	41 5d                	pop    %r13
 2f5c711:	41 5e                	pop    %r14
 2f5c713:	41 5f                	pop    %r15
 2f5c715:	5d                   	pop    %rbp
 2f5c716:	c3                   	ret
 2f5c717:	49 ff cf             	dec    %r15
 2f5c71a:	4c 89 e7             	mov    %r12,%rdi
 2f5c71d:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c723:	48 89 de             	mov    %rbx,%rsi
 2f5c726:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
 2f5c72b:	4c 89 e9             	mov    %r13,%rcx
 2f5c72e:	4d 89 f8             	mov    %r15,%r8
 2f5c731:	48 81 c4 68 01 00 00 	add    $0x168,%rsp
 2f5c738:	5b                   	pop    %rbx
 2f5c739:	41 5c                	pop    %r12
 2f5c73b:	41 5d                	pop    %r13
 2f5c73d:	41 5e                	pop    %r14
 2f5c73f:	41 5f                	pop    %r15
 2f5c741:	5d                   	pop    %rbp
 2f5c742:	e9 29 22 00 00       	jmp    2f5e970 <<standard::voice::Voice>::generate_pipeline_samples>
 2f5c747:	49 c1 e7 04          	shl    $0x4,%r15
 2f5c74b:	4c 01 7c 24 30       	add    %r15,0x30(%rsp)
 2f5c750:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5c755:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rcx
 2f5c75c:	ff ff 7f 
 2f5c75f:	48 21 c1             	and    %rax,%rcx
 2f5c762:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f5c769:	00 f0 ff 
 2f5c76c:	48 01 ca             	add    %rcx,%rdx
 2f5c76f:	48 c1 ea 35          	shr    $0x35,%rdx
 2f5c773:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f5c779:	0f 92 c1             	setb   %cl
 2f5c77c:	48 85 c0             	test   %rax,%rax
 2f5c77f:	0f 99 c2             	setns  %dl
 2f5c782:	20 ca                	and    %cl,%dl
 2f5c784:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
 2f5c788:	48 be ff ff ff ff ff 	movabs $0xfffffffffffff,%rsi
 2f5c78f:	ff 0f 00 
 2f5c792:	48 39 f1             	cmp    %rsi,%rcx
 2f5c795:	41 0f 92 c7          	setb   %r15b
 2f5c799:	41 08 d7             	or     %dl,%r15b
 2f5c79c:	49 8d 9c 24 a8 01 00 	lea    0x1a8(%r12),%rbx
 2f5c7a3:	00 
 2f5c7a4:	48 c1 e8 34          	shr    $0x34,%rax
 2f5c7a8:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f5c7ad:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f5c7b2:	0f 92 c0             	setb   %al
 2f5c7b5:	66 0f 2e 05 33 9c 0a 	ucomisd -0x2f563cd(%rip),%xmm0        # 63f0 <__abi_tag+0x60f4>
 2f5c7bc:	fd 
 2f5c7bd:	0f 93 c1             	setae  %cl
 2f5c7c0:	20 c1                	and    %al,%cl
 2f5c7c2:	88 4c 24 07          	mov    %cl,0x7(%rsp)
 2f5c7c6:	49 8d ac 24 f0 0c 00 	lea    0xcf0(%r12),%rbp
 2f5c7cd:	00 
 2f5c7ce:	f2 44 0f 10 1d 31 9d 	movsd  -0x2f562cf(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c7d5:	0a fd 
 2f5c7d7:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c7dc:	44 88 7c 24 06       	mov    %r15b,0x6(%rsp)
 2f5c7e1:	eb 5a                	jmp    2f5c83d <<standard::voice::Voice>::generate_samples+0x1bd>
 2f5c7e3:	48 c7 06 00 00 00 00 	movq   $0x0,(%rsi)
 2f5c7ea:	66 45 0f 28 ca       	movapd %xmm10,%xmm9
 2f5c7ef:	66 44 0f 29 4c 24 10 	movapd %xmm9,0x10(%rsp)
 2f5c7f6:	4c 89 e7             	mov    %r12,%rdi
 2f5c7f9:	e8 82 55 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5c7fe:	49 8d 9c 24 a8 01 00 	lea    0x1a8(%r12),%rbx
 2f5c805:	00 
 2f5c806:	48 89 df             	mov    %rbx,%rdi
 2f5c809:	e8 72 55 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5c80e:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5c814:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c819:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c81f:	f2 44 0f 10 1d e0 9c 	movsd  -0x2f56320(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c826:	0a fd 
 2f5c828:	66 41 0f 11 4d 00    	movupd %xmm1,0x0(%r13)
 2f5c82e:	49 83 c5 10          	add    $0x10,%r13
 2f5c832:	4c 3b 6c 24 30       	cmp    0x30(%rsp),%r13
 2f5c837:	0f 84 c8 fe ff ff    	je     2f5c705 <<standard::voice::Voice>::generate_samples+0x85>
 2f5c83d:	66 41 0f 2e 84 24 10 	ucomisd 0xd10(%r12),%xmm0
 2f5c844:	0d 00 00 
 2f5c847:	75 02                	jne    2f5c84b <<standard::voice::Voice>::generate_samples+0x1cb>
 2f5c849:	7b 68                	jnp    2f5c8b3 <<standard::voice::Voice>::generate_samples+0x233>
 2f5c84b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c84f:	45 84 ff             	test   %r15b,%r15b
 2f5c852:	74 d4                	je     2f5c828 <<standard::voice::Voice>::generate_samples+0x1a8>
 2f5c854:	41 c6 84 24 e6 0d 00 	movb   $0x0,0xde6(%r12)
 2f5c85b:	00 00 
 2f5c85d:	f2 41 0f 11 84 24 10 	movsd  %xmm0,0xd10(%r12)
 2f5c864:	0d 00 00 
 2f5c867:	f2 41 0f 10 8c 24 18 	movsd  0xd18(%r12),%xmm1
 2f5c86e:	0d 00 00 
 2f5c871:	4c 89 e7             	mov    %r12,%rdi
 2f5c874:	49 8d b4 24 20 0d 00 	lea    0xd20(%r12),%rsi
 2f5c87b:	00 
 2f5c87c:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c882:	e8 19 57 01 00       	call   2f71fa0 <<standard::envelope::Envelope>::set_input>
 2f5c887:	48 89 df             	mov    %rbx,%rdi
 2f5c88a:	49 8d b4 24 98 0d 00 	lea    0xd98(%r12),%rsi
 2f5c891:	00 
 2f5c892:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f5c898:	f2 0f 10 0d 68 9c 0a 	movsd  -0x2f56398(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f5c89f:	fd 
 2f5c8a0:	e8 fb 56 01 00       	call   2f71fa0 <<standard::envelope::Envelope>::set_input>
 2f5c8a5:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c8aa:	f2 44 0f 10 1d 55 9c 	movsd  -0x2f563ab(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c8b1:	0a fd 
 2f5c8b3:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c8b7:	49 83 3c 24 00       	cmpq   $0x0,(%r12)
 2f5c8bc:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5c8c0:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5c8c7:	00 00 
 2f5c8c9:	74 41                	je     2f5c90c <<standard::voice::Voice>::generate_samples+0x28c>
 2f5c8cb:	41 80 bc 24 82 00 00 	cmpb   $0x0,0x82(%r12)
 2f5c8d2:	00 00 
 2f5c8d4:	0f 85 73 1f 00 00    	jne    2f5e84d <<standard::voice::Voice>::generate_samples+0x21cd>
 2f5c8da:	49 83 7c 24 68 00    	cmpq   $0x0,0x68(%r12)
 2f5c8e0:	75 1a                	jne    2f5c8fc <<standard::voice::Voice>::generate_samples+0x27c>
 2f5c8e2:	4c 89 e7             	mov    %r12,%rdi
 2f5c8e5:	e8 46 4f 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5c8ea:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5c8ee:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c8f3:	f2 44 0f 10 1d 0c 9c 	movsd  -0x2f563f4(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c8fa:	0a fd 
 2f5c8fc:	f2 41 0f 10 44 24 50 	movsd  0x50(%r12),%xmm0
 2f5c903:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f5c90a:	00 00 
 2f5c90c:	48 83 3b 00          	cmpq   $0x0,(%rbx)
 2f5c910:	74 3a                	je     2f5c94c <<standard::voice::Voice>::generate_samples+0x2cc>
 2f5c912:	41 80 bc 24 2a 02 00 	cmpb   $0x0,0x22a(%r12)
 2f5c919:	00 00 
 2f5c91b:	0f 85 39 1f 00 00    	jne    2f5e85a <<standard::voice::Voice>::generate_samples+0x21da>
 2f5c921:	49 83 bc 24 10 02 00 	cmpq   $0x0,0x210(%r12)
 2f5c928:	00 00 
 2f5c92a:	75 16                	jne    2f5c942 <<standard::voice::Voice>::generate_samples+0x2c2>
 2f5c92c:	48 89 df             	mov    %rbx,%rdi
 2f5c92f:	e8 fc 4e 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5c934:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c939:	f2 44 0f 10 1d c6 9b 	movsd  -0x2f5643a(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c940:	0a fd 
 2f5c942:	f2 41 0f 10 8c 24 f8 	movsd  0x1f8(%r12),%xmm1
 2f5c949:	01 00 00 
 2f5c94c:	41 0f b6 9c 24 e5 0d 	movzbl 0xde5(%r12),%ebx
 2f5c953:	00 00 
 2f5c955:	84 db                	test   %bl,%bl
 2f5c957:	74 58                	je     2f5c9b1 <<standard::voice::Voice>::generate_samples+0x331>
 2f5c959:	f2 41 0f 59 8c 24 c0 	mulsd  0xdc0(%r12),%xmm1
 2f5c960:	0d 00 00 
 2f5c963:	66 41 0f 2e 8c 24 c8 	ucomisd 0xdc8(%r12),%xmm1
 2f5c96a:	0d 00 00 
 2f5c96d:	75 02                	jne    2f5c971 <<standard::voice::Voice>::generate_samples+0x2f1>
 2f5c96f:	7b 40                	jnp    2f5c9b1 <<standard::voice::Voice>::generate_samples+0x331>
 2f5c971:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5c975:	f2 0f 5e 05 3b 9c 0a 	divsd  -0x2f563c5(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f5c97c:	fd 
 2f5c97d:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f5c983:	ff 15 77 c6 05 00    	call   *0x5c677(%rip)        # 2fb9000 <exp2@GLIBC_2.29>
 2f5c989:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5c98e:	f2 44 0f 10 1d 71 9b 	movsd  -0x2f5648f(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5c995:	0a fd 
 2f5c997:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f5c99d:	f2 41 0f 11 8c 24 c8 	movsd  %xmm1,0xdc8(%r12)
 2f5c9a4:	0d 00 00 
 2f5c9a7:	f2 41 0f 11 84 24 d0 	movsd  %xmm0,0xdd0(%r12)
 2f5c9ae:	0d 00 00 
 2f5c9b1:	41 80 bc 24 80 00 00 	cmpb   $0x0,0x80(%r12)
 2f5c9b8:	00 00 
 2f5c9ba:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
 2f5c9bf:	0f 10 00             	movups (%rax),%xmm0
 2f5c9c2:	0f 29 84 24 f0 00 00 	movaps %xmm0,0xf0(%rsp)
 2f5c9c9:	00 
 2f5c9ca:	0f 10 00             	movups (%rax),%xmm0
 2f5c9cd:	48 8d 8c 24 00 01 00 	lea    0x100(%rsp),%rcx
 2f5c9d4:	00 
 2f5c9d5:	0f 11 01             	movups %xmm0,(%rcx)
 2f5c9d8:	0f 10 00             	movups (%rax),%xmm0
 2f5c9db:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f5c9df:	0f 10 00             	movups (%rax),%xmm0
 2f5c9e2:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f5c9e6:	0f 10 00             	movups (%rax),%xmm0
 2f5c9e9:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f5c9ed:	0f 10 00             	movups (%rax),%xmm0
 2f5c9f0:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f5c9f4:	66 0f 10 00          	movupd (%rax),%xmm0
 2f5c9f8:	66 0f 11 41 50       	movupd %xmm0,0x50(%rcx)
 2f5c9fd:	0f 84 bd 15 00 00    	je     2f5dfc0 <<standard::voice::Voice>::generate_samples+0x1940>
 2f5ca03:	48 c7 84 24 c8 00 00 	movq   $0x0,0xc8(%rsp)
 2f5ca0a:	00 00 00 00 00 
 2f5ca0f:	66 41 0f 10 84 24 e0 	movupd 0xce0(%r12),%xmm0
 2f5ca16:	0c 00 00 
 2f5ca19:	66 0f 11 84 24 d0 00 	movupd %xmm0,0xd0(%rsp)
 2f5ca20:	00 00 
 2f5ca22:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5ca26:	66 0f 29 44 24 10    	movapd %xmm0,0x10(%rsp)
 2f5ca2c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5ca30:	41 bf 9b 01 00 00    	mov    $0x19b,%r15d
 2f5ca36:	31 db                	xor    %ebx,%ebx
 2f5ca38:	45 31 f6             	xor    %r14d,%r14d
 2f5ca3b:	eb 27                	jmp    2f5ca64 <<standard::voice::Voice>::generate_samples+0x3e4>
 2f5ca3d:	0f 1f 00             	nopl   (%rax)
 2f5ca40:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5ca44:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5ca49:	49 81 c6 a8 fc ff ff 	add    $0xfffffffffffffca8,%r14
 2f5ca50:	49 ff cf             	dec    %r15
 2f5ca53:	48 83 c3 d8          	add    $0xffffffffffffffd8,%rbx
 2f5ca57:	49 81 fe f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%r14
 2f5ca5e:	0f 84 8c 15 00 00    	je     2f5dff0 <<standard::voice::Voice>::generate_samples+0x1970>
 2f5ca64:	41 c6 84 1c a7 02 00 	movb   $0x1,0x2a7(%r12,%rbx,1)
 2f5ca6b:	00 01 
 2f5ca6d:	f2 41 0f 11 9c 1c 90 	movsd  %xmm3,0x290(%r12,%rbx,1)
 2f5ca74:	02 00 00 
 2f5ca77:	4d 85 f6             	test   %r14,%r14
 2f5ca7a:	74 24                	je     2f5caa0 <<standard::voice::Voice>::generate_samples+0x420>
 2f5ca7c:	f2 43 0f 10 44 fc 18 	movsd  0x18(%r12,%r15,8),%xmm0
 2f5ca83:	f2 41 0f c2 c4 04    	cmpneqsd %xmm12,%xmm0
 2f5ca89:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5ca8e:	83 e0 01             	and    $0x1,%eax
 2f5ca91:	eb 0f                	jmp    2f5caa2 <<standard::voice::Voice>::generate_samples+0x422>
 2f5ca93:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5ca9a:	84 00 00 00 00 00 
 2f5caa0:	31 c0                	xor    %eax,%eax
 2f5caa2:	49 8d 14 1c          	lea    (%r12,%rbx,1),%rdx
 2f5caa6:	48 81 c2 80 02 00 00 	add    $0x280,%rdx
 2f5caad:	41 88 84 1c a6 02 00 	mov    %al,0x2a6(%r12,%rbx,1)
 2f5cab4:	00 
 2f5cab5:	f2 43 0f 10 04 fc    	movsd  (%r12,%r15,8),%xmm0
 2f5cabb:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5cac0:	0f 85 aa 01 00 00    	jne    2f5cc70 <<standard::voice::Voice>::generate_samples+0x5f0>
 2f5cac6:	0f 8a a4 01 00 00    	jp     2f5cc70 <<standard::voice::Voice>::generate_samples+0x5f0>
 2f5cacc:	f2 42 0f 10 84 fc 00 	movsd  -0xc00(%rsp,%r15,8),%xmm0
 2f5cad3:	f4 ff ff 
 2f5cad6:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5cadb:	0f 85 8f 01 00 00    	jne    2f5cc70 <<standard::voice::Voice>::generate_samples+0x5f0>
 2f5cae1:	0f 8a 89 01 00 00    	jp     2f5cc70 <<standard::voice::Voice>::generate_samples+0x5f0>
 2f5cae7:	4b 8d 34 34          	lea    (%r12,%r14,1),%rsi
 2f5caeb:	48 81 c6 58 09 00 00 	add    $0x958,%rsi
 2f5caf2:	41 0f b6 8c 1c a4 02 	movzbl 0x2a4(%r12,%rbx,1),%ecx
 2f5caf9:	00 00 
 2f5cafb:	85 c9                	test   %ecx,%ecx
 2f5cafd:	0f 84 a5 04 00 00    	je     2f5cfa8 <<standard::voice::Voice>::generate_samples+0x928>
 2f5cb03:	83 f9 04             	cmp    $0x4,%ecx
 2f5cb06:	0f 85 ca 04 00 00    	jne    2f5cfd6 <<standard::voice::Voice>::generate_samples+0x956>
 2f5cb0c:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5cb12:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cb19:	ff 
 2f5cb1a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cb1e:	0f 83 6b 1d 00 00    	jae    2f5e88f <<standard::voice::Voice>::generate_samples+0x220f>
 2f5cb24:	48 85 f6             	test   %rsi,%rsi
 2f5cb27:	f2 44 0f 10 1d d8 99 	movsd  -0x2f56628(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cb2e:	0a fd 
 2f5cb30:	0f 84 b3 04 00 00    	je     2f5cfe9 <<standard::voice::Voice>::generate_samples+0x969>
 2f5cb36:	4a 8b 84 35 10 ff ff 	mov    -0xf0(%rbp,%r14,1),%rax
 2f5cb3d:	ff 
 2f5cb3e:	4a 8b 8c 35 18 ff ff 	mov    -0xe8(%rbp,%r14,1),%rcx
 2f5cb45:	ff 
 2f5cb46:	49 89 c8             	mov    %rcx,%r8
 2f5cb49:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cb4d:	4a 8b 94 35 20 ff ff 	mov    -0xe0(%rbp,%r14,1),%rdx
 2f5cb54:	ff 
 2f5cb55:	48 31 c2             	xor    %rax,%rdx
 2f5cb58:	48 89 d7             	mov    %rdx,%rdi
 2f5cb5b:	48 31 cf             	xor    %rcx,%rdi
 2f5cb5e:	4a 33 8c 35 28 ff ff 	xor    -0xd8(%rbp,%r14,1),%rcx
 2f5cb65:	ff 
 2f5cb66:	48 31 c8             	xor    %rcx,%rax
 2f5cb69:	4c 31 c2             	xor    %r8,%rdx
 2f5cb6c:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cb70:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5cb74:	0f 84 be 00 00 00    	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cb7a:	49 89 f8             	mov    %rdi,%r8
 2f5cb7d:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cb81:	48 31 c2             	xor    %rax,%rdx
 2f5cb84:	48 31 f9             	xor    %rdi,%rcx
 2f5cb87:	48 31 d7             	xor    %rdx,%rdi
 2f5cb8a:	48 31 c8             	xor    %rcx,%rax
 2f5cb8d:	4c 31 c2             	xor    %r8,%rdx
 2f5cb90:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cb94:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5cb98:	0f 84 9a 00 00 00    	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cb9e:	49 89 f8             	mov    %rdi,%r8
 2f5cba1:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cba5:	48 31 c2             	xor    %rax,%rdx
 2f5cba8:	48 31 f9             	xor    %rdi,%rcx
 2f5cbab:	48 31 d7             	xor    %rdx,%rdi
 2f5cbae:	48 31 c8             	xor    %rcx,%rax
 2f5cbb1:	4c 31 c2             	xor    %r8,%rdx
 2f5cbb4:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cbb8:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5cbbc:	74 7a                	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cbbe:	49 89 f8             	mov    %rdi,%r8
 2f5cbc1:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cbc5:	48 31 c2             	xor    %rax,%rdx
 2f5cbc8:	48 31 f9             	xor    %rdi,%rcx
 2f5cbcb:	48 31 d7             	xor    %rdx,%rdi
 2f5cbce:	48 31 c8             	xor    %rcx,%rax
 2f5cbd1:	4c 31 c2             	xor    %r8,%rdx
 2f5cbd4:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cbd8:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5cbdc:	74 5a                	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cbde:	49 89 f8             	mov    %rdi,%r8
 2f5cbe1:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cbe5:	48 31 c2             	xor    %rax,%rdx
 2f5cbe8:	48 31 f9             	xor    %rdi,%rcx
 2f5cbeb:	48 31 d7             	xor    %rdx,%rdi
 2f5cbee:	48 31 c8             	xor    %rcx,%rax
 2f5cbf1:	4c 31 c2             	xor    %r8,%rdx
 2f5cbf4:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cbf8:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5cbfc:	74 3a                	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cbfe:	49 89 f8             	mov    %rdi,%r8
 2f5cc01:	49 c1 e0 11          	shl    $0x11,%r8
 2f5cc05:	48 31 c2             	xor    %rax,%rdx
 2f5cc08:	48 31 f9             	xor    %rdi,%rcx
 2f5cc0b:	48 31 d7             	xor    %rdx,%rdi
 2f5cc0e:	48 31 c8             	xor    %rcx,%rax
 2f5cc11:	4c 31 c2             	xor    %r8,%rdx
 2f5cc14:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cc18:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5cc1c:	74 1a                	je     2f5cc38 <<standard::voice::Voice>::generate_samples+0x5b8>
 2f5cc1e:	48 89 fe             	mov    %rdi,%rsi
 2f5cc21:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5cc25:	48 31 c2             	xor    %rax,%rdx
 2f5cc28:	48 31 f9             	xor    %rdi,%rcx
 2f5cc2b:	48 31 d7             	xor    %rdx,%rdi
 2f5cc2e:	48 31 c8             	xor    %rcx,%rax
 2f5cc31:	48 31 f2             	xor    %rsi,%rdx
 2f5cc34:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5cc38:	4a 89 84 35 10 ff ff 	mov    %rax,-0xf0(%rbp,%r14,1)
 2f5cc3f:	ff 
 2f5cc40:	4a 89 8c 35 28 ff ff 	mov    %rcx,-0xd8(%rbp,%r14,1)
 2f5cc47:	ff 
 2f5cc48:	4a 89 bc 35 18 ff ff 	mov    %rdi,-0xe8(%rbp,%r14,1)
 2f5cc4f:	ff 
 2f5cc50:	4a 89 94 35 20 ff ff 	mov    %rdx,-0xe0(%rbp,%r14,1)
 2f5cc57:	ff 
 2f5cc58:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cc5f:	ff 
 2f5cc60:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cc64:	0f 82 91 03 00 00    	jb     2f5cffb <<standard::voice::Voice>::generate_samples+0x97b>
 2f5cc6a:	e9 f8 1b 00 00       	jmp    2f5e867 <<standard::voice::Voice>::generate_samples+0x21e7>
 2f5cc6f:	90                   	nop
 2f5cc70:	4b 8d 34 34          	lea    (%r12,%r14,1),%rsi
 2f5cc74:	48 81 c6 58 09 00 00 	add    $0x958,%rsi
 2f5cc7b:	41 0f b6 8c 1c a4 02 	movzbl 0x2a4(%r12,%rbx,1),%ecx
 2f5cc82:	00 00 
 2f5cc84:	85 c9                	test   %ecx,%ecx
 2f5cc86:	0f 84 e4 02 00 00    	je     2f5cf70 <<standard::voice::Voice>::generate_samples+0x8f0>
 2f5cc8c:	83 f9 04             	cmp    $0x4,%ecx
 2f5cc8f:	0f 85 fb 02 00 00    	jne    2f5cf90 <<standard::voice::Voice>::generate_samples+0x910>
 2f5cc95:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5cc9b:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cca2:	ff 
 2f5cca3:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5cca7:	66 0f 29 84 24 b0 00 	movapd %xmm0,0xb0(%rsp)
 2f5ccae:	00 00 
 2f5ccb0:	66 0f 29 84 24 a0 00 	movapd %xmm0,0xa0(%rsp)
 2f5ccb7:	00 00 
 2f5ccb9:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f5ccc0:	00 00 
 2f5ccc2:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
 2f5ccc9:	00 00 00 00 00 
 2f5ccce:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5ccd2:	f2 0f 10 0d 36 98 0a 	movsd  -0x2f567ca(%rip),%xmm1        # 6510 <__abi_tag+0x6214>
 2f5ccd9:	fd 
 2f5ccda:	f2 0f 10 15 56 97 0a 	movsd  -0x2f568aa(%rip),%xmm2        # 6438 <__abi_tag+0x613c>
 2f5cce1:	fd 
 2f5cce2:	0f 83 a7 1b 00 00    	jae    2f5e88f <<standard::voice::Voice>::generate_samples+0x220f>
 2f5cce8:	48 85 f6             	test   %rsi,%rsi
 2f5cceb:	f2 44 0f 10 1d 14 98 	movsd  -0x2f567ec(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5ccf2:	0a fd 
 2f5ccf4:	0f 84 31 02 00 00    	je     2f5cf2b <<standard::voice::Voice>::generate_samples+0x8ab>
 2f5ccfa:	4a 8b 8c 35 10 ff ff 	mov    -0xf0(%rbp,%r14,1),%rcx
 2f5cd01:	ff 
 2f5cd02:	4a 8b 84 35 18 ff ff 	mov    -0xe8(%rbp,%r14,1),%rax
 2f5cd09:	ff 
 2f5cd0a:	4a 8b 94 35 28 ff ff 	mov    -0xd8(%rbp,%r14,1),%rdx
 2f5cd11:	ff 
 2f5cd12:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cd16:	49 89 c1             	mov    %rax,%r9
 2f5cd19:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cd1d:	4a 8b bc 35 20 ff ff 	mov    -0xe0(%rbp,%r14,1),%rdi
 2f5cd24:	ff 
 2f5cd25:	48 31 cf             	xor    %rcx,%rdi
 2f5cd28:	48 31 c2             	xor    %rax,%rdx
 2f5cd2b:	48 31 f8             	xor    %rdi,%rax
 2f5cd2e:	48 31 d1             	xor    %rdx,%rcx
 2f5cd31:	4c 31 cf             	xor    %r9,%rdi
 2f5cd34:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cd38:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cd3c:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cd3f:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cd44:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5cd48:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cd4c:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5cd50:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5cd57:	00 00 
 2f5cd59:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5cd5d:	0f 84 a8 01 00 00    	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cd63:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cd67:	49 89 c1             	mov    %rax,%r9
 2f5cd6a:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cd6e:	48 31 cf             	xor    %rcx,%rdi
 2f5cd71:	48 31 c2             	xor    %rax,%rdx
 2f5cd74:	48 31 f8             	xor    %rdi,%rax
 2f5cd77:	48 31 d1             	xor    %rdx,%rcx
 2f5cd7a:	4c 31 cf             	xor    %r9,%rdi
 2f5cd7d:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cd81:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cd85:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cd88:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cd8d:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5cd91:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cd95:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5cd99:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5cda0:	00 00 
 2f5cda2:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5cda6:	0f 84 5f 01 00 00    	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cdac:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cdb0:	49 89 c1             	mov    %rax,%r9
 2f5cdb3:	49 c1 e1 11          	shl    $0x11,%r9
 2f5cdb7:	48 31 cf             	xor    %rcx,%rdi
 2f5cdba:	48 31 c2             	xor    %rax,%rdx
 2f5cdbd:	48 31 f8             	xor    %rdi,%rax
 2f5cdc0:	48 31 d1             	xor    %rdx,%rcx
 2f5cdc3:	4c 31 cf             	xor    %r9,%rdi
 2f5cdc6:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cdca:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cdce:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cdd1:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cdd6:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5cdda:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cdde:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5cde2:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5cde9:	00 00 
 2f5cdeb:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5cdef:	0f 84 16 01 00 00    	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cdf5:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5cdf9:	49 89 c1             	mov    %rax,%r9
 2f5cdfc:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ce00:	48 31 cf             	xor    %rcx,%rdi
 2f5ce03:	48 31 c2             	xor    %rax,%rdx
 2f5ce06:	48 31 f8             	xor    %rdi,%rax
 2f5ce09:	48 31 d1             	xor    %rdx,%rcx
 2f5ce0c:	4c 31 cf             	xor    %r9,%rdi
 2f5ce0f:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ce13:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ce17:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ce1a:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5ce1f:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5ce23:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ce27:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5ce2b:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f5ce32:	00 00 
 2f5ce34:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ce38:	0f 84 cd 00 00 00    	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5ce3e:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ce42:	49 89 c1             	mov    %rax,%r9
 2f5ce45:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ce49:	48 31 cf             	xor    %rcx,%rdi
 2f5ce4c:	48 31 c2             	xor    %rax,%rdx
 2f5ce4f:	48 31 f8             	xor    %rdi,%rax
 2f5ce52:	48 31 d1             	xor    %rdx,%rcx
 2f5ce55:	4c 31 cf             	xor    %r9,%rdi
 2f5ce58:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5ce5c:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ce60:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ce63:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5ce68:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5ce6c:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ce70:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5ce74:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f5ce7b:	00 00 
 2f5ce7d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5ce81:	0f 84 84 00 00 00    	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5ce87:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ce8b:	49 89 c1             	mov    %rax,%r9
 2f5ce8e:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ce92:	48 31 cf             	xor    %rcx,%rdi
 2f5ce95:	48 31 c2             	xor    %rax,%rdx
 2f5ce98:	48 31 f8             	xor    %rdi,%rax
 2f5ce9b:	48 31 d1             	xor    %rdx,%rcx
 2f5ce9e:	4c 31 cf             	xor    %r9,%rdi
 2f5cea1:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cea5:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5cea9:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ceac:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5ceb1:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5ceb5:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5ceb9:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5cebd:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
 2f5cec4:	00 00 
 2f5cec6:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5ceca:	74 3f                	je     2f5cf0b <<standard::voice::Voice>::generate_samples+0x88b>
 2f5cecc:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5ced0:	49 89 c1             	mov    %rax,%r9
 2f5ced3:	49 c1 e1 11          	shl    $0x11,%r9
 2f5ced7:	48 31 cf             	xor    %rcx,%rdi
 2f5ceda:	48 31 c2             	xor    %rax,%rdx
 2f5cedd:	48 31 f8             	xor    %rdi,%rax
 2f5cee0:	48 31 d1             	xor    %rdx,%rcx
 2f5cee3:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5cee7:	4c 31 cf             	xor    %r9,%rdi
 2f5ceea:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5ceee:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5cef1:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5cef6:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5cefa:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5cefe:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5cf02:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
 2f5cf09:	00 00 
 2f5cf0b:	4a 89 8c 35 10 ff ff 	mov    %rcx,-0xf0(%rbp,%r14,1)
 2f5cf12:	ff 
 2f5cf13:	4a 89 94 35 28 ff ff 	mov    %rdx,-0xd8(%rbp,%r14,1)
 2f5cf1a:	ff 
 2f5cf1b:	4a 89 84 35 18 ff ff 	mov    %rax,-0xe8(%rbp,%r14,1)
 2f5cf22:	ff 
 2f5cf23:	4a 89 bc 35 20 ff ff 	mov    %rdi,-0xe0(%rbp,%r14,1)
 2f5cf2a:	ff 
 2f5cf2b:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
 2f5cf32:	00 
 2f5cf33:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
 2f5cf38:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
 2f5cf3f:	00 00 
 2f5cf41:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
 2f5cf48:	00 00 
 2f5cf4a:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
 2f5cf51:	00 00 
 2f5cf53:	66 0f 29 54 24 60    	movapd %xmm2,0x60(%rsp)
 2f5cf59:	66 0f 29 4c 24 50    	movapd %xmm1,0x50(%rsp)
 2f5cf5f:	66 0f 29 44 24 40    	movapd %xmm0,0x40(%rsp)
 2f5cf65:	e9 e5 08 00 00       	jmp    2f5d84f <<standard::voice::Voice>::generate_samples+0x11cf>
 2f5cf6a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f5cf70:	84 c0                	test   %al,%al
 2f5cf72:	0f 84 0f 02 00 00    	je     2f5d187 <<standard::voice::Voice>::generate_samples+0xb07>
 2f5cf78:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cf7d:	e8 de d7 00 00       	call   2f6a760 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5cf82:	f2 44 0f 10 1d 7d 95 	movsd  -0x2f56a83(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cf89:	0a fd 
 2f5cf8b:	e9 c4 08 00 00       	jmp    2f5d854 <<standard::voice::Voice>::generate_samples+0x11d4>
 2f5cf90:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cf95:	e8 66 e4 00 00       	call   2f6b400 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5cf9a:	f2 44 0f 10 1d 65 95 	movsd  -0x2f56a9b(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cfa1:	0a fd 
 2f5cfa3:	e9 ac 08 00 00       	jmp    2f5d854 <<standard::voice::Voice>::generate_samples+0x11d4>
 2f5cfa8:	84 c0                	test   %al,%al
 2f5cfaa:	0f 84 59 06 00 00    	je     2f5d609 <<standard::voice::Voice>::generate_samples+0xf89>
 2f5cfb0:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cfb5:	e8 96 d4 00 00       	call   2f6a450 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5cfba:	f2 44 0f 10 1d 45 95 	movsd  -0x2f56abb(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cfc1:	0a fd 
 2f5cfc3:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cfca:	ff 
 2f5cfcb:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cfcf:	72 2a                	jb     2f5cffb <<standard::voice::Voice>::generate_samples+0x97b>
 2f5cfd1:	e9 91 18 00 00       	jmp    2f5e867 <<standard::voice::Voice>::generate_samples+0x21e7>
 2f5cfd6:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
 2f5cfdb:	e8 e0 e3 00 00       	call   2f6b3c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f5cfe0:	f2 44 0f 10 1d 1f 95 	movsd  -0x2f56ae1(%rip),%xmm11        # 6508 <__abi_tag+0x620c>
 2f5cfe7:	0a fd 
 2f5cfe9:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5cff0:	ff 
 2f5cff1:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5cff5:	0f 83 6c 18 00 00    	jae    2f5e867 <<standard::voice::Voice>::generate_samples+0x21e7>
 2f5cffb:	48 85 f6             	test   %rsi,%rsi
 2f5cffe:	0f 84 3c fa ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d004:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d00b:	fe ff ff 
 2f5d00e:	f2 42 0f 58 44 35 80 	addsd  -0x80(%rbp,%r14,1),%xmm0
 2f5d015:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d01a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d01f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d024:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d028:	f2 42 0f 11 84 35 40 	movsd  %xmm0,-0x1c0(%rbp,%r14,1)
 2f5d02f:	fe ff ff 
 2f5d032:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d036:	0f 84 04 fa ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d03c:	f2 42 0f 10 84 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm0
 2f5d043:	fe ff ff 
 2f5d046:	f2 42 0f 58 44 35 88 	addsd  -0x78(%rbp,%r14,1),%xmm0
 2f5d04d:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d052:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d057:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d05c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d060:	f2 42 0f 11 84 35 48 	movsd  %xmm0,-0x1b8(%rbp,%r14,1)
 2f5d067:	fe ff ff 
 2f5d06a:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d06e:	0f 84 cc f9 ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d074:	f2 42 0f 10 84 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm0
 2f5d07b:	fe ff ff 
 2f5d07e:	f2 42 0f 58 44 35 90 	addsd  -0x70(%rbp,%r14,1),%xmm0
 2f5d085:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d08a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d08f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d094:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d098:	f2 42 0f 11 84 35 50 	movsd  %xmm0,-0x1b0(%rbp,%r14,1)
 2f5d09f:	fe ff ff 
 2f5d0a2:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d0a6:	0f 84 94 f9 ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d0ac:	f2 42 0f 10 84 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm0
 2f5d0b3:	fe ff ff 
 2f5d0b6:	f2 42 0f 58 44 35 98 	addsd  -0x68(%rbp,%r14,1),%xmm0
 2f5d0bd:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d0c2:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d0c7:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d0cc:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d0d0:	f2 42 0f 11 84 35 58 	movsd  %xmm0,-0x1a8(%rbp,%r14,1)
 2f5d0d7:	fe ff ff 
 2f5d0da:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d0de:	0f 84 5c f9 ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d0e4:	f2 42 0f 10 84 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm0
 2f5d0eb:	fe ff ff 
 2f5d0ee:	f2 42 0f 58 44 35 a0 	addsd  -0x60(%rbp,%r14,1),%xmm0
 2f5d0f5:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d0fa:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d0ff:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d104:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d108:	f2 42 0f 11 84 35 60 	movsd  %xmm0,-0x1a0(%rbp,%r14,1)
 2f5d10f:	fe ff ff 
 2f5d112:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d116:	0f 84 24 f9 ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d11c:	f2 42 0f 10 84 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm0
 2f5d123:	fe ff ff 
 2f5d126:	f2 42 0f 58 44 35 a8 	addsd  -0x58(%rbp,%r14,1),%xmm0
 2f5d12d:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d132:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d137:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d13c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d140:	f2 42 0f 11 84 35 68 	movsd  %xmm0,-0x198(%rbp,%r14,1)
 2f5d147:	fe ff ff 
 2f5d14a:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d14e:	0f 84 ec f8 ff ff    	je     2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d154:	f2 42 0f 10 84 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm0
 2f5d15b:	fe ff ff 
 2f5d15e:	f2 42 0f 58 44 35 b0 	addsd  -0x50(%rbp,%r14,1),%xmm0
 2f5d165:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d16a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d16f:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d174:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d178:	f2 42 0f 11 84 35 70 	movsd  %xmm0,-0x190(%rbp,%r14,1)
 2f5d17f:	fe ff ff 
 2f5d182:	e9 b9 f8 ff ff       	jmp    2f5ca40 <<standard::voice::Voice>::generate_samples+0x3c0>
 2f5d187:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d18e:	ff 
 2f5d18f:	66 0f e6 c3          	cvttpd2dq %xmm3,%xmm0
 2f5d193:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5d197:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5d19d:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5d1a1:	66 41 0f 2e dc       	ucomisd %xmm12,%xmm3
 2f5d1a6:	0f 85 7a 04 00 00    	jne    2f5d626 <<standard::voice::Voice>::generate_samples+0xfa6>
 2f5d1ac:	0f 8a 74 04 00 00    	jp     2f5d626 <<standard::voice::Voice>::generate_samples+0xfa6>
 2f5d1b2:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d1b6:	0f 83 e7 16 00 00    	jae    2f5e8a3 <<standard::voice::Voice>::generate_samples+0x2223>
 2f5d1bc:	48 85 f6             	test   %rsi,%rsi
 2f5d1bf:	0f 84 74 05 00 00    	je     2f5d739 <<standard::voice::Voice>::generate_samples+0x10b9>
 2f5d1c5:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d1cc:	fe ff ff 
 2f5d1cf:	f2 44 0f 10 15 78 92 	movsd  -0x2f56d88(%rip),%xmm10        # 6450 <__abi_tag+0x6154>
 2f5d1d6:	0a fd 
 2f5d1d8:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f5d1dd:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d1e1:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5d1e5:	f2 44 0f 10 25 7a 92 	movsd  -0x2f56d86(%rip),%xmm12        # 6468 <__abi_tag+0x616c>
 2f5d1ec:	0a fd 
 2f5d1ee:	66 41 0f 28 d4       	movapd %xmm12,%xmm2
 2f5d1f3:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5d1f7:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5d1fc:	89 c1                	mov    %eax,%ecx
 2f5d1fe:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d201:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5d206:	89 c1                	mov    %eax,%ecx
 2f5d208:	83 e1 01             	and    $0x1,%ecx
 2f5d20b:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5d20e:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5d212:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5d216:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5d21a:	66 44 0f 28 2d cd 94 	movapd -0x2f56b33(%rip),%xmm13        # 66f0 <__abi_tag+0x63f4>
 2f5d221:	0a fd 
 2f5d223:	66 41 0f 54 d5       	andpd  %xmm13,%xmm2
 2f5d228:	f2 44 0f 10 35 2f 94 	movsd  -0x2f56bd1(%rip),%xmm14        # 6660 <__abi_tag+0x6364>
 2f5d22f:	0a fd 
 2f5d231:	f2 41 0f 59 d6       	mulsd  %xmm14,%xmm2
 2f5d236:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5d23a:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d240:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5d245:	0f 43 ca             	cmovae %edx,%ecx
 2f5d248:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d24c:	48 8d 3d c5 c8 83 ff 	lea    -0x7c373b(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5d253:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5d258:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5d25e:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5d262:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5d266:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5d26a:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5d26e:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d272:	83 e0 02             	and    $0x2,%eax
 2f5d275:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d278:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5d27c:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5d281:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5d285:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5d289:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d28d:	0f 84 99 04 00 00    	je     2f5d72c <<standard::voice::Voice>::generate_samples+0x10ac>
 2f5d293:	f2 42 0f 10 8c 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm1
 2f5d29a:	fe ff ff 
 2f5d29d:	f2 41 0f 59 ca       	mulsd  %xmm10,%xmm1
 2f5d2a2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d2a6:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5d2aa:	66 41 0f 28 dc       	movapd %xmm12,%xmm3
 2f5d2af:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5d2b3:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5d2b8:	89 c1                	mov    %eax,%ecx
 2f5d2ba:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d2bd:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d2c2:	89 c1                	mov    %eax,%ecx
 2f5d2c4:	83 e1 01             	and    $0x1,%ecx
 2f5d2c7:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d2ca:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5d2ce:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5d2d2:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5d2d6:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d2db:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d2e0:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d2e4:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d2ea:	0f 43 ca             	cmovae %edx,%ecx
 2f5d2ed:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d2f1:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5d2f6:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5d2fc:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5d300:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d304:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5d308:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5d30c:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5d310:	83 e0 02             	and    $0x2,%eax
 2f5d313:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d316:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5d31a:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d31f:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5d323:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5d327:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d32b:	0f 84 e4 04 00 00    	je     2f5d815 <<standard::voice::Voice>::generate_samples+0x1195>
 2f5d331:	f2 42 0f 10 94 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm2
 2f5d338:	fe ff ff 
 2f5d33b:	f2 41 0f 59 d2       	mulsd  %xmm10,%xmm2
 2f5d340:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d344:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f5d348:	66 41 0f 28 e4       	movapd %xmm12,%xmm4
 2f5d34d:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f5d351:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5d356:	89 c1                	mov    %eax,%ecx
 2f5d358:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d35b:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d360:	89 c1                	mov    %eax,%ecx
 2f5d362:	83 e1 01             	and    $0x1,%ecx
 2f5d365:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d368:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5d36c:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5d370:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f5d374:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d379:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d37e:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d382:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d388:	0f 43 ca             	cmovae %edx,%ecx
 2f5d38b:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d38f:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5d394:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5d39a:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f5d39e:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d3a2:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5d3a6:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f5d3aa:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5d3ae:	83 e0 02             	and    $0x2,%eax
 2f5d3b1:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d3b4:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5d3b8:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5d3bd:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5d3c1:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5d3c5:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d3c9:	0f 84 4a 04 00 00    	je     2f5d819 <<standard::voice::Voice>::generate_samples+0x1199>
 2f5d3cf:	f2 42 0f 10 a4 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm4
 2f5d3d6:	fe ff ff 
 2f5d3d9:	f2 41 0f 59 e2       	mulsd  %xmm10,%xmm4
 2f5d3de:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d3e2:	f2 0f 5f dc          	maxsd  %xmm4,%xmm3
 2f5d3e6:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f5d3eb:	f2 0f 5d eb          	minsd  %xmm3,%xmm5
 2f5d3ef:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5d3f4:	89 c1                	mov    %eax,%ecx
 2f5d3f6:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d3f9:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d3fe:	89 c1                	mov    %eax,%ecx
 2f5d400:	83 e1 01             	and    $0x1,%ecx
 2f5d403:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d406:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d40a:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f5d40e:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5d412:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d417:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d41c:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d420:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d426:	0f 43 ca             	cmovae %edx,%ecx
 2f5d429:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5d42d:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f5d432:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5d438:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f5d43c:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5d440:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5d444:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5d448:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f5d44c:	83 e0 02             	and    $0x2,%eax
 2f5d44f:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5d452:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5d456:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5d45b:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5d45f:	f2 0f 59 e3          	mulsd  %xmm3,%xmm4
 2f5d463:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d467:	0f 84 b0 03 00 00    	je     2f5d81d <<standard::voice::Voice>::generate_samples+0x119d>
 2f5d46d:	f2 42 0f 10 ac 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm5
 2f5d474:	fe ff ff 
 2f5d477:	f2 41 0f 59 ea       	mulsd  %xmm10,%xmm5
 2f5d47c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d480:	f2 0f 5f dd          	maxsd  %xmm5,%xmm3
 2f5d484:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f5d489:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f5d48d:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5d492:	89 c1                	mov    %eax,%ecx
 2f5d494:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d497:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d49c:	89 c1                	mov    %eax,%ecx
 2f5d49e:	83 e1 01             	and    $0x1,%ecx
 2f5d4a1:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5d4a4:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d4a8:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5d4ac:	f2 0f 58 de          	addsd  %xmm6,%xmm3
 2f5d4b0:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d4b5:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d4ba:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d4be:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d4c4:	0f 43 ca             	cmovae %edx,%ecx
 2f5d4c7:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5d4cb:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f5d4d0:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f5d4d6:	f2 0f 5c fd          	subsd  %xmm5,%xmm7
 2f5d4da:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5d4df:	f2 41 0f 5c d8       	subsd  %xmm8,%xmm3
 2f5d4e4:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
 2f5d4e8:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5d4ec:	83 e0 02             	and    $0x2,%eax
 2f5d4ef:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5d4f2:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5d4f6:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5d4fb:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5d4ff:	f2 0f 59 eb          	mulsd  %xmm3,%xmm5
 2f5d503:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d507:	0f 84 14 03 00 00    	je     2f5d821 <<standard::voice::Voice>::generate_samples+0x11a1>
 2f5d50d:	f2 42 0f 10 b4 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm6
 2f5d514:	fe ff ff 
 2f5d517:	f2 41 0f 59 f2       	mulsd  %xmm10,%xmm6
 2f5d51c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d520:	f2 0f 5f de          	maxsd  %xmm6,%xmm3
 2f5d524:	66 41 0f 28 fc       	movapd %xmm12,%xmm7
 2f5d529:	f2 0f 5d fb          	minsd  %xmm3,%xmm7
 2f5d52d:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5d532:	89 c1                	mov    %eax,%ecx
 2f5d534:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d537:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d53c:	89 c1                	mov    %eax,%ecx
 2f5d53e:	83 e1 01             	and    $0x1,%ecx
 2f5d541:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5d544:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5d548:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5d54c:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f5d550:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d555:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d55a:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5d55e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d564:	0f 43 ca             	cmovae %edx,%ecx
 2f5d567:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5d56b:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f5d570:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5d577:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f5d57c:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5d581:	f2 41 0f 5c d9       	subsd  %xmm9,%xmm3
 2f5d586:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5d58b:	f2 0f 58 de          	addsd  %xmm6,%xmm3
 2f5d58f:	83 e0 02             	and    $0x2,%eax
 2f5d592:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5d596:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5d59b:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5d5a0:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5d5a5:	f2 0f 59 f3          	mulsd  %xmm3,%xmm6
 2f5d5a9:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d5ad:	0f 84 72 02 00 00    	je     2f5d825 <<standard::voice::Voice>::generate_samples+0x11a5>
 2f5d5b3:	f2 42 0f 10 bc 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm7
 2f5d5ba:	fe ff ff 
 2f5d5bd:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f5d5c2:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5d5c6:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5d5ca:	66 45 0f 28 c4       	movapd %xmm12,%xmm8
 2f5d5cf:	f2 44 0f 5d c3       	minsd  %xmm3,%xmm8
 2f5d5d4:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5d5d9:	89 c1                	mov    %eax,%ecx
 2f5d5db:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5d5de:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5d5e3:	89 c1                	mov    %eax,%ecx
 2f5d5e5:	83 e1 01             	and    $0x1,%ecx
 2f5d5e8:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5d5ec:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5d5f1:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5d5f5:	f2 41 0f 58 d8       	addsd  %xmm8,%xmm3
 2f5d5fa:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5d5ff:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f5d604:	e9 62 09 00 00       	jmp    2f5df6b <<standard::voice::Voice>::generate_samples+0x18eb>
 2f5d609:	42 c6 44 35 b8 00    	movb   $0x0,-0x48(%rbp,%r14,1)
 2f5d60f:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d616:	ff 
 2f5d617:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d61b:	0f 82 da f9 ff ff    	jb     2f5cffb <<standard::voice::Voice>::generate_samples+0x97b>
 2f5d621:	e9 41 12 00 00       	jmp    2f5e867 <<standard::voice::Voice>::generate_samples+0x21e7>
 2f5d626:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d62a:	0f 83 87 12 00 00    	jae    2f5e8b7 <<standard::voice::Voice>::generate_samples+0x2237>
 2f5d630:	48 85 f6             	test   %rsi,%rsi
 2f5d633:	0f 84 00 01 00 00    	je     2f5d739 <<standard::voice::Voice>::generate_samples+0x10b9>
 2f5d639:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d640:	fe ff ff 
 2f5d643:	f2 0f 58 c3          	addsd  %xmm3,%xmm0
 2f5d647:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d64b:	66 0f 28 e0          	movapd %xmm0,%xmm4
 2f5d64f:	f2 0f c2 e1 01       	cmpltsd %xmm1,%xmm4
 2f5d654:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5d659:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f5d65d:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5d662:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5d667:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
 2f5d66c:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f5d670:	f2 44 0f 10 2d d7 8d 	movsd  -0x2f57229(%rip),%xmm13        # 6450 <__abi_tag+0x6154>
 2f5d677:	0a fd 
 2f5d679:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f5d67e:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5d682:	f2 0f 5f c4          	maxsd  %xmm4,%xmm0
 2f5d686:	f2 44 0f 10 35 d9 8d 	movsd  -0x2f57227(%rip),%xmm14        # 6468 <__abi_tag+0x616c>
 2f5d68d:	0a fd 
 2f5d68f:	66 41 0f 28 d6       	movapd %xmm14,%xmm2
 2f5d694:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5d698:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5d69d:	89 c1                	mov    %eax,%ecx
 2f5d69f:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5d6a2:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5d6a7:	89 c1                	mov    %eax,%ecx
 2f5d6a9:	83 e1 01             	and    $0x1,%ecx
 2f5d6ac:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5d6af:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5d6b3:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5d6b7:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d6bb:	66 44 0f 28 3d 2c 90 	movapd -0x2f56fd4(%rip),%xmm15        # 66f0 <__abi_tag+0x63f4>
 2f5d6c2:	0a fd 
 2f5d6c4:	66 41 0f 54 d7       	andpd  %xmm15,%xmm2
 2f5d6c9:	f2 44 0f 10 15 8e 8f 	movsd  -0x2f57072(%rip),%xmm10        # 6660 <__abi_tag+0x6364>
 2f5d6d0:	0a fd 
 2f5d6d2:	f2 41 0f 59 d2       	mulsd  %xmm10,%xmm2
 2f5d6d7:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5d6db:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d6e1:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5d6e6:	0f 43 ca             	cmovae %edx,%ecx
 2f5d6e9:	48 8d 3d 28 c4 83 ff 	lea    -0x7c3bd8(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5d6f0:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5d6f5:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5d6fb:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f5d6ff:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5d703:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f5d707:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5d70b:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5d70f:	83 e0 02             	and    $0x2,%eax
 2f5d712:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d715:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5d719:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f5d71e:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
 2f5d722:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5d726:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d72a:	75 22                	jne    2f5d74e <<standard::voice::Voice>::generate_samples+0x10ce>
 2f5d72c:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d730:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d734:	e9 e0 00 00 00       	jmp    2f5d819 <<standard::voice::Voice>::generate_samples+0x1199>
 2f5d739:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5d73d:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d741:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d745:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d749:	e9 cb 00 00 00       	jmp    2f5d819 <<standard::voice::Voice>::generate_samples+0x1199>
 2f5d74e:	f2 42 0f 10 8c 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm1
 2f5d755:	fe ff ff 
 2f5d758:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
 2f5d75c:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5d760:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f5d764:	f2 0f c2 ea 01       	cmpltsd %xmm2,%xmm5
 2f5d769:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
 2f5d76e:	f2 0f 58 e9          	addsd  %xmm1,%xmm5
 2f5d772:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5d777:	f2 0f c2 e1 02       	cmplesd %xmm1,%xmm4
 2f5d77c:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
 2f5d781:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f5d785:	f2 41 0f 59 ed       	mulsd  %xmm13,%xmm5
 2f5d78a:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5d78e:	f2 0f 5f cd          	maxsd  %xmm5,%xmm1
 2f5d792:	66 41 0f 28 e6       	movapd %xmm14,%xmm4
 2f5d797:	f2 0f 5d e1          	minsd  %xmm1,%xmm4
 2f5d79b:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5d7a0:	89 c1                	mov    %eax,%ecx
 2f5d7a2:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5d7a5:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5d7aa:	89 c1                	mov    %eax,%ecx
 2f5d7ac:	83 e1 01             	and    $0x1,%ecx
 2f5d7af:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5d7b2:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5d7b6:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f5d7ba:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5d7be:	66 41 0f 54 e7       	andpd  %xmm15,%xmm4
 2f5d7c3:	f2 41 0f 59 e2       	mulsd  %xmm10,%xmm4
 2f5d7c8:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5d7cc:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5d7d2:	0f 43 ca             	cmovae %edx,%ecx
 2f5d7d5:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5d7da:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f5d7e0:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f5d7e4:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5d7e8:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5d7ec:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f5d7f0:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5d7f4:	83 e0 02             	and    $0x2,%eax
 2f5d7f7:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5d7fa:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f5d7fe:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d803:	f2 0f 5c cd          	subsd  %xmm5,%xmm1
 2f5d807:	f2 0f 59 cc          	mulsd  %xmm4,%xmm1
 2f5d80b:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d80f:	0f 85 99 03 00 00    	jne    2f5dbae <<standard::voice::Voice>::generate_samples+0x152e>
 2f5d815:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5d819:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5d81d:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5d821:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5d825:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f5d82b:	f2 0f 11 4c 24 48    	movsd  %xmm1,0x48(%rsp)
 2f5d831:	f2 0f 11 54 24 50    	movsd  %xmm2,0x50(%rsp)
 2f5d837:	f2 0f 11 64 24 58    	movsd  %xmm4,0x58(%rsp)
 2f5d83d:	f2 0f 11 6c 24 60    	movsd  %xmm5,0x60(%rsp)
 2f5d843:	f2 0f 11 74 24 68    	movsd  %xmm6,0x68(%rsp)
 2f5d849:	f2 0f 11 7c 24 70    	movsd  %xmm7,0x70(%rsp)
 2f5d84f:	48 89 74 24 78       	mov    %rsi,0x78(%rsp)
 2f5d854:	4a 8b b4 35 e8 fe ff 	mov    -0x118(%rbp,%r14,1),%rsi
 2f5d85b:	ff 
 2f5d85c:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5d860:	0f 83 01 10 00 00    	jae    2f5e867 <<standard::voice::Voice>::generate_samples+0x21e7>
 2f5d866:	48 85 f6             	test   %rsi,%rsi
 2f5d869:	0f 84 81 01 00 00    	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d86f:	f2 42 0f 10 84 35 40 	movsd  -0x1c0(%rbp,%r14,1),%xmm0
 2f5d876:	fe ff ff 
 2f5d879:	f2 42 0f 58 44 35 80 	addsd  -0x80(%rbp,%r14,1),%xmm0
 2f5d880:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d885:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d88a:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d88f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d893:	f2 42 0f 11 84 35 40 	movsd  %xmm0,-0x1c0(%rbp,%r14,1)
 2f5d89a:	fe ff ff 
 2f5d89d:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5d8a1:	0f 84 49 01 00 00    	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d8a7:	f2 42 0f 10 84 35 48 	movsd  -0x1b8(%rbp,%r14,1),%xmm0
 2f5d8ae:	fe ff ff 
 2f5d8b1:	f2 42 0f 58 44 35 88 	addsd  -0x78(%rbp,%r14,1),%xmm0
 2f5d8b8:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d8bd:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d8c2:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d8c7:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d8cb:	f2 42 0f 11 84 35 48 	movsd  %xmm0,-0x1b8(%rbp,%r14,1)
 2f5d8d2:	fe ff ff 
 2f5d8d5:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5d8d9:	0f 84 11 01 00 00    	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d8df:	f2 42 0f 10 84 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm0
 2f5d8e6:	fe ff ff 
 2f5d8e9:	f2 42 0f 58 44 35 90 	addsd  -0x70(%rbp,%r14,1),%xmm0
 2f5d8f0:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d8f5:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d8fa:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d8ff:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d903:	f2 42 0f 11 84 35 50 	movsd  %xmm0,-0x1b0(%rbp,%r14,1)
 2f5d90a:	fe ff ff 
 2f5d90d:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5d911:	0f 84 d9 00 00 00    	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d917:	f2 42 0f 10 84 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm0
 2f5d91e:	fe ff ff 
 2f5d921:	f2 42 0f 58 44 35 98 	addsd  -0x68(%rbp,%r14,1),%xmm0
 2f5d928:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d92d:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d932:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d937:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d93b:	f2 42 0f 11 84 35 58 	movsd  %xmm0,-0x1a8(%rbp,%r14,1)
 2f5d942:	fe ff ff 
 2f5d945:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5d949:	0f 84 a1 00 00 00    	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d94f:	f2 42 0f 10 84 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm0
 2f5d956:	fe ff ff 
 2f5d959:	f2 42 0f 58 44 35 a0 	addsd  -0x60(%rbp,%r14,1),%xmm0
 2f5d960:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d965:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d96a:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d96f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d973:	f2 42 0f 11 84 35 60 	movsd  %xmm0,-0x1a0(%rbp,%r14,1)
 2f5d97a:	fe ff ff 
 2f5d97d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5d981:	74 6d                	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d983:	f2 42 0f 10 84 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm0
 2f5d98a:	fe ff ff 
 2f5d98d:	f2 42 0f 58 44 35 a8 	addsd  -0x58(%rbp,%r14,1),%xmm0
 2f5d994:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d999:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d99e:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d9a3:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d9a7:	f2 42 0f 11 84 35 68 	movsd  %xmm0,-0x198(%rbp,%r14,1)
 2f5d9ae:	fe ff ff 
 2f5d9b1:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5d9b5:	74 39                	je     2f5d9f0 <<standard::voice::Voice>::generate_samples+0x1370>
 2f5d9b7:	f2 42 0f 10 84 35 70 	movsd  -0x190(%rbp,%r14,1),%xmm0
 2f5d9be:	fe ff ff 
 2f5d9c1:	f2 42 0f 58 44 35 b0 	addsd  -0x50(%rbp,%r14,1),%xmm0
 2f5d9c8:	66 41 0f 28 cb       	movapd %xmm11,%xmm1
 2f5d9cd:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5d9d2:	66 41 0f 54 cb       	andpd  %xmm11,%xmm1
 2f5d9d7:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5d9db:	f2 42 0f 11 84 35 70 	movsd  %xmm0,-0x190(%rbp,%r14,1)
 2f5d9e2:	fe ff ff 
 2f5d9e5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f5d9ec:	00 00 00 00 
 2f5d9f0:	f2 0f 10 5c 24 40    	movsd  0x40(%rsp),%xmm3
 2f5d9f6:	f2 42 0f 59 9c fc 00 	mulsd  -0xc00(%rsp,%r15,8),%xmm3
 2f5d9fd:	f4 ff ff 
 2f5da00:	f2 43 0f 10 04 fc    	movsd  (%r12,%r15,8),%xmm0
 2f5da06:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5da0b:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5da10:	75 06                	jne    2f5da18 <<standard::voice::Voice>::generate_samples+0x1398>
 2f5da12:	0f 8b 31 f0 ff ff    	jnp    2f5ca49 <<standard::voice::Voice>::generate_samples+0x3c9>
 2f5da18:	48 8b 74 24 78       	mov    0x78(%rsp),%rsi
 2f5da1d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5da21:	0f 83 54 0e 00 00    	jae    2f5e87b <<standard::voice::Voice>::generate_samples+0x21fb>
 2f5da27:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5da2e:	48 8d 84 24 f0 00 00 	lea    0xf0(%rsp),%rax
 2f5da35:	00 
 2f5da36:	48 0f 44 44 24 38    	cmove  0x38(%rsp),%rax
 2f5da3c:	48 83 fe 07          	cmp    $0x7,%rsi
 2f5da40:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f5da45:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f5da49:	48 85 f6             	test   %rsi,%rsi
 2f5da4c:	0f 84 3b 01 00 00    	je     2f5db8d <<standard::voice::Voice>::generate_samples+0x150d>
 2f5da52:	66 0f 10 10          	movupd (%rax),%xmm2
 2f5da56:	f2 0f 10 4c 24 40    	movsd  0x40(%rsp),%xmm1
 2f5da5c:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f5da60:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5da64:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5da68:	66 0f 58 ca          	addpd  %xmm2,%xmm1
 2f5da6c:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5da70:	0f 84 1b 01 00 00    	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5da76:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5da7d:	48 8d 94 24 f0 00 00 	lea    0xf0(%rsp),%rdx
 2f5da84:	00 
 2f5da85:	48 89 d0             	mov    %rdx,%rax
 2f5da88:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
 2f5da8d:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5da91:	66 0f 10 50 10       	movupd 0x10(%rax),%xmm2
 2f5da96:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f5da9c:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5daa0:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5daa4:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5daa8:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5daac:	0f 84 df 00 00 00    	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5dab2:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5dab9:	48 89 d0             	mov    %rdx,%rax
 2f5dabc:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5dac0:	66 0f 10 50 20       	movupd 0x20(%rax),%xmm2
 2f5dac5:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f5dacb:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5dacf:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5dad3:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5dad7:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5dadb:	0f 84 b0 00 00 00    	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5dae1:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5dae8:	48 89 d0             	mov    %rdx,%rax
 2f5daeb:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5daef:	66 0f 10 50 30       	movupd 0x30(%rax),%xmm2
 2f5daf4:	f2 0f 10 64 24 58    	movsd  0x58(%rsp),%xmm4
 2f5dafa:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5dafe:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db02:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db06:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5db0a:	0f 84 81 00 00 00    	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5db10:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db17:	48 89 d0             	mov    %rdx,%rax
 2f5db1a:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db1e:	66 0f 10 50 40       	movupd 0x40(%rax),%xmm2
 2f5db23:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f5db29:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db2d:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db31:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db35:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5db39:	74 56                	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5db3b:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db42:	48 89 d0             	mov    %rdx,%rax
 2f5db45:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db49:	66 0f 10 50 50       	movupd 0x50(%rax),%xmm2
 2f5db4e:	f2 0f 10 64 24 68    	movsd  0x68(%rsp),%xmm4
 2f5db54:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db58:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db5c:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db60:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5db64:	74 2b                	je     2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5db66:	49 81 fe 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r14
 2f5db6d:	48 89 d0             	mov    %rdx,%rax
 2f5db70:	48 0f 44 c1          	cmove  %rcx,%rax
 2f5db74:	66 0f 10 50 60       	movupd 0x60(%rax),%xmm2
 2f5db79:	f2 0f 10 64 24 70    	movsd  0x70(%rsp),%xmm4
 2f5db7f:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f5db83:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
 2f5db87:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5db8b:	eb 04                	jmp    2f5db91 <<standard::voice::Voice>::generate_samples+0x1511>
 2f5db8d:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5db91:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5db95:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5db99:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f5db9f:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5dba3:	66 0f 29 4c 24 10    	movapd %xmm1,0x10(%rsp)
 2f5dba9:	e9 9b ee ff ff       	jmp    2f5ca49 <<standard::voice::Voice>::generate_samples+0x3c9>
 2f5dbae:	f2 42 0f 10 94 35 50 	movsd  -0x1b0(%rbp,%r14,1),%xmm2
 2f5dbb5:	fe ff ff 
 2f5dbb8:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f5dbbc:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5dbc0:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5dbc4:	f2 0f c2 f4 01       	cmpltsd %xmm4,%xmm6
 2f5dbc9:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5dbce:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5dbd2:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5dbd7:	f2 0f c2 ea 02       	cmplesd %xmm2,%xmm5
 2f5dbdc:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
 2f5dbe1:	f2 0f 5c f5          	subsd  %xmm5,%xmm6
 2f5dbe5:	f2 41 0f 59 f5       	mulsd  %xmm13,%xmm6
 2f5dbea:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5dbee:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5dbf2:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f5dbf7:	f2 0f 5d ea          	minsd  %xmm2,%xmm5
 2f5dbfb:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f5dc00:	89 c1                	mov    %eax,%ecx
 2f5dc02:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5dc05:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f5dc0a:	89 c1                	mov    %eax,%ecx
 2f5dc0c:	83 e1 01             	and    $0x1,%ecx
 2f5dc0f:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5dc12:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5dc16:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f5dc1a:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5dc1e:	66 41 0f 54 ef       	andpd  %xmm15,%xmm5
 2f5dc23:	f2 41 0f 59 ea       	mulsd  %xmm10,%xmm5
 2f5dc28:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f5dc2c:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5dc32:	0f 43 ca             	cmovae %edx,%ecx
 2f5dc35:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5dc3a:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5dc40:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5dc44:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5dc48:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f5dc4c:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f5dc50:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
 2f5dc54:	83 e0 02             	and    $0x2,%eax
 2f5dc57:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5dc5a:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5dc5e:	66 41 0f 28 d3       	movapd %xmm11,%xmm2
 2f5dc63:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5dc67:	f2 0f 59 d5          	mulsd  %xmm5,%xmm2
 2f5dc6b:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5dc6f:	0f 84 a4 fb ff ff    	je     2f5d819 <<standard::voice::Voice>::generate_samples+0x1199>
 2f5dc75:	f2 42 0f 10 a4 35 58 	movsd  -0x1a8(%rbp,%r14,1),%xmm4
 2f5dc7c:	fe ff ff 
 2f5dc7f:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f5dc83:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5dc87:	66 0f 28 fc          	movapd %xmm4,%xmm7
 2f5dc8b:	f2 0f c2 fd 01       	cmpltsd %xmm5,%xmm7
 2f5dc90:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5dc95:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5dc99:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5dc9e:	f2 0f c2 f4 02       	cmplesd %xmm4,%xmm6
 2f5dca3:	66 41 0f 54 f3       	andpd  %xmm11,%xmm6
 2f5dca8:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f5dcac:	f2 41 0f 59 fd       	mulsd  %xmm13,%xmm7
 2f5dcb1:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5dcb5:	f2 0f 5f e7          	maxsd  %xmm7,%xmm4
 2f5dcb9:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f5dcbe:	f2 0f 5d f4          	minsd  %xmm4,%xmm6
 2f5dcc2:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5dcc7:	89 c1                	mov    %eax,%ecx
 2f5dcc9:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5dccc:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f5dcd1:	89 c1                	mov    %eax,%ecx
 2f5dcd3:	83 e1 01             	and    $0x1,%ecx
 2f5dcd6:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5dcd9:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5dcdd:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f5dce1:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f5dce5:	66 41 0f 54 f7       	andpd  %xmm15,%xmm6
 2f5dcea:	f2 41 0f 59 f2       	mulsd  %xmm10,%xmm6
 2f5dcef:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f5dcf3:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5dcf9:	0f 43 ca             	cmovae %edx,%ecx
 2f5dcfc:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f5dd01:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f5dd07:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f5dd0b:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5dd10:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5dd15:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5dd19:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f5dd1d:	83 e0 02             	and    $0x2,%eax
 2f5dd20:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5dd23:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5dd27:	66 41 0f 28 e3       	movapd %xmm11,%xmm4
 2f5dd2c:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5dd30:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5dd34:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5dd38:	0f 84 df fa ff ff    	je     2f5d81d <<standard::voice::Voice>::generate_samples+0x119d>
 2f5dd3e:	f2 42 0f 10 ac 35 60 	movsd  -0x1a0(%rbp,%r14,1),%xmm5
 2f5dd45:	fe ff ff 
 2f5dd48:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f5dd4c:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5dd50:	66 44 0f 28 c5       	movapd %xmm5,%xmm8
 2f5dd55:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f5dd5b:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5dd60:	f2 44 0f 58 c5       	addsd  %xmm5,%xmm8
 2f5dd65:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5dd6a:	f2 0f c2 fd 02       	cmplesd %xmm5,%xmm7
 2f5dd6f:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5dd74:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5dd79:	f2 45 0f 59 c5       	mulsd  %xmm13,%xmm8
 2f5dd7e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5dd82:	f2 41 0f 5f e8       	maxsd  %xmm8,%xmm5
 2f5dd87:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f5dd8c:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f5dd90:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5dd95:	89 c1                	mov    %eax,%ecx
 2f5dd97:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5dd9a:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f5dd9f:	89 c1                	mov    %eax,%ecx
 2f5dda1:	83 e1 01             	and    $0x1,%ecx
 2f5dda4:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f5dda7:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5ddab:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5ddb0:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5ddb4:	66 41 0f 54 ff       	andpd  %xmm15,%xmm7
 2f5ddb9:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f5ddbe:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f5ddc2:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5ddc8:	0f 43 ca             	cmovae %edx,%ecx
 2f5ddcb:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f5ddd0:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5ddd7:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
 2f5dddc:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5dde1:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f5dde6:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f5ddeb:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f5ddef:	83 e0 02             	and    $0x2,%eax
 2f5ddf2:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5ddf6:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5ddfb:	66 41 0f 28 eb       	movapd %xmm11,%xmm5
 2f5de00:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f5de05:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f5de09:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5de0d:	0f 84 0e fa ff ff    	je     2f5d821 <<standard::voice::Voice>::generate_samples+0x11a1>
 2f5de13:	f2 42 0f 10 b4 35 68 	movsd  -0x198(%rbp,%r14,1),%xmm6
 2f5de1a:	fe ff ff 
 2f5de1d:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5de21:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5de25:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f5de2a:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f5de30:	66 45 0f 54 cb       	andpd  %xmm11,%xmm9
 2f5de35:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f5de3a:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5de3f:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f5de45:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5de4a:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f5de4f:	f2 45 0f 59 cd       	mulsd  %xmm13,%xmm9
 2f5de54:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5de58:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f5de5d:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f5de62:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f5de67:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5de6c:	89 c1                	mov    %eax,%ecx
 2f5de6e:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5de72:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f5de77:	89 c1                	mov    %eax,%ecx
 2f5de79:	83 e1 01             	and    $0x1,%ecx
 2f5de7c:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5de7f:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5de83:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f5de88:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5de8d:	66 45 0f 54 c7       	andpd  %xmm15,%xmm8
 2f5de92:	f2 45 0f 59 c2       	mulsd  %xmm10,%xmm8
 2f5de97:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f5de9c:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5dea2:	0f 43 ca             	cmovae %edx,%ecx
 2f5dea5:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f5deaa:	f2 44 0f 10 4c cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm9
 2f5deb1:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f5deb6:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f5debb:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f5dec0:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f5dec5:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f5deca:	83 e0 02             	and    $0x2,%eax
 2f5decd:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5ded1:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f5ded6:	66 41 0f 28 f3       	movapd %xmm11,%xmm6
 2f5dedb:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f5dee0:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5dee5:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5dee9:	0f 84 36 f9 ff ff    	je     2f5d825 <<standard::voice::Voice>::generate_samples+0x11a5>
 2f5deef:	f2 42 0f 58 9c 35 70 	addsd  -0x190(%rbp,%r14,1),%xmm3
 2f5def6:	fe ff ff 
 2f5def9:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f5defd:	f2 41 0f c2 fc 01    	cmpltsd %xmm12,%xmm7
 2f5df03:	66 41 0f 54 fb       	andpd  %xmm11,%xmm7
 2f5df08:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f5df0c:	66 45 0f 28 c3       	movapd %xmm11,%xmm8
 2f5df11:	f2 44 0f c2 c3 02    	cmplesd %xmm3,%xmm8
 2f5df17:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
 2f5df1c:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5df21:	f2 41 0f 59 fd       	mulsd  %xmm13,%xmm7
 2f5df26:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5df2a:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5df2e:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f5df33:	f2 44 0f 5d c3       	minsd  %xmm3,%xmm8
 2f5df38:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f5df3d:	89 c1                	mov    %eax,%ecx
 2f5df3f:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5df42:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5df47:	89 c1                	mov    %eax,%ecx
 2f5df49:	83 e1 01             	and    $0x1,%ecx
 2f5df4c:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5df50:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5df55:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5df59:	f2 41 0f 58 d8       	addsd  %xmm8,%xmm3
 2f5df5e:	66 41 0f 54 df       	andpd  %xmm15,%xmm3
 2f5df63:	f2 0f 59 1d f5 86 0a 	mulsd  -0x2f5790b(%rip),%xmm3        # 6660 <__abi_tag+0x6364>
 2f5df6a:	fd 
 2f5df6b:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5df6f:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5df75:	0f 43 ca             	cmovae %edx,%ecx
 2f5df78:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f5df7d:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5df84:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5df89:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f5df8d:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5df92:	f2 41 0f 5c d9       	subsd  %xmm9,%xmm3
 2f5df97:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5df9c:	83 e0 02             	and    $0x2,%eax
 2f5df9f:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5dfa3:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5dfa8:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f5dfac:	66 41 0f 28 fb       	movapd %xmm11,%xmm7
 2f5dfb1:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5dfb6:	f2 0f 59 fb          	mulsd  %xmm3,%xmm7
 2f5dfba:	e9 66 f8 ff ff       	jmp    2f5d825 <<standard::voice::Voice>::generate_samples+0x11a5>
 2f5dfbf:	90                   	nop
 2f5dfc0:	41 c6 84 24 57 02 00 	movb   $0x0,0x257(%r12)
 2f5dfc7:	00 00 
 2f5dfc9:	41 c6 84 24 7f 02 00 	movb   $0x0,0x27f(%r12)
 2f5dfd0:	00 00 
 2f5dfd2:	41 c6 84 24 a7 02 00 	movb   $0x0,0x2a7(%r12)
 2f5dfd9:	00 00 
 2f5dfdb:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5dfdf:	eb 24                	jmp    2f5e005 <<standard::voice::Voice>::generate_samples+0x1985>
 2f5dfe1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5dfe8:	0f 1f 84 00 00 00 00 
 2f5dfef:	00 
 2f5dff0:	41 0f b6 9c 24 e5 0d 	movzbl 0xde5(%r12),%ebx
 2f5dff7:	00 00 
 2f5dff9:	44 0f b6 7c 24 06    	movzbl 0x6(%rsp),%r15d
 2f5dfff:	66 0f 28 44 24 10    	movapd 0x10(%rsp),%xmm0
 2f5e005:	66 44 0f 28 94 24 80 	movapd 0x80(%rsp),%xmm10
 2f5e00c:	00 00 00 
 2f5e00f:	66 45 0f 14 d2       	unpcklpd %xmm10,%xmm10
 2f5e014:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e019:	f2 45 0f 10 9c 24 38 	movsd  0x238(%r12),%xmm11
 2f5e020:	02 00 00 
 2f5e023:	f2 45 0f 59 9c 24 88 	mulsd  0xd88(%r12),%xmm11
 2f5e02a:	0d 00 00 
 2f5e02d:	f2 45 0f 59 9c 24 d0 	mulsd  0xdd0(%r12),%xmm11
 2f5e034:	0d 00 00 
 2f5e037:	f2 44 0f 5d 1d 48 84 	minsd  -0x2f57bb8(%rip),%xmm11        # 6488 <__abi_tag+0x618c>
 2f5e03e:	0a fd 
 2f5e040:	84 db                	test   %bl,%bl
 2f5e042:	66 0f 28 3d a6 86 0a 	movapd -0x2f5795a(%rip),%xmm7        # 66f0 <__abi_tag+0x63f4>
 2f5e049:	fd 
 2f5e04a:	0f 84 30 02 00 00    	je     2f5e280 <<standard::voice::Voice>::generate_samples+0x1c00>
 2f5e050:	f2 45 0f 10 ac 24 90 	movsd  0xd90(%r12),%xmm13
 2f5e057:	0d 00 00 
 2f5e05a:	66 4c 0f 7e d8       	movq   %xmm11,%rax
 2f5e05f:	48 c1 e8 34          	shr    $0x34,%rax
 2f5e063:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f5e068:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f5e06d:	0f 92 c0             	setb   %al
 2f5e070:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f5e075:	66 0f 54 c7          	andpd  %xmm7,%xmm0
 2f5e079:	66 0f 28 0d 1f 89 0a 	movapd -0x2f576e1(%rip),%xmm1        # 69a0 <__abi_tag+0x66a4>
 2f5e080:	fd 
 2f5e081:	f2 41 0f 10 cd       	movsd  %xmm13,%xmm1
 2f5e086:	66 0f 28 15 b2 8a 0a 	movapd -0x2f5754e(%rip),%xmm2        # 6b40 <__abi_tag+0x6844>
 2f5e08d:	fd 
 2f5e08e:	66 41 0f 14 d5       	unpcklpd %xmm13,%xmm2
 2f5e093:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f5e098:	66 0f 28 1d 70 8b 0a 	movapd -0x2f57490(%rip),%xmm3        # 6c10 <__abi_tag+0x6914>
 2f5e09f:	fd 
 2f5e0a0:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f5e0a4:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f5e0a9:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
 2f5e0ae:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f5e0b2:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f5e0b6:	0f 50 c8             	movmskps %xmm0,%ecx
 2f5e0b9:	83 f9 0f             	cmp    $0xf,%ecx
 2f5e0bc:	0f 94 c1             	sete   %cl
 2f5e0bf:	20 c1                	and    %al,%cl
 2f5e0c1:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
 2f5e0c6:	84 4c 24 07          	test   %cl,0x7(%rsp)
 2f5e0ca:	0f 84 1f e7 ff ff    	je     2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e0d0:	44 0f b6 f3          	movzbl %bl,%r14d
 2f5e0d4:	49 ff ce             	dec    %r14
 2f5e0d7:	41 f6 c6 01          	test   $0x1,%r14b
 2f5e0db:	75 19                	jne    2f5e0f6 <<standard::voice::Voice>::generate_samples+0x1a76>
 2f5e0dd:	49 8d 84 24 08 01 00 	lea    0x108(%r12),%rax
 2f5e0e4:	00 
 2f5e0e5:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5e0e8:	0f 11 00             	movups %xmm0,(%rax)
 2f5e0eb:	49 8d 84 24 98 01 00 	lea    0x198(%r12),%rax
 2f5e0f2:	00 
 2f5e0f3:	0f 11 00             	movups %xmm0,(%rax)
 2f5e0f6:	44 89 f3             	mov    %r14d,%ebx
 2f5e0f9:	83 e3 01             	and    $0x1,%ebx
 2f5e0fc:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f5e101:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5e105:	66 0f c2 c1 00       	cmpeqpd %xmm1,%xmm0
 2f5e10a:	66 0f 50 c0          	movmskpd %xmm0,%eax
 2f5e10e:	83 f8 03             	cmp    $0x3,%eax
 2f5e111:	0f 85 ba 00 00 00    	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e117:	f2 41 0f 10 84 24 c0 	movsd  0xc0(%r12),%xmm0
 2f5e11e:	00 00 00 
 2f5e121:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e126:	0f 85 a5 00 00 00    	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e12c:	0f 8a 9f 00 00 00    	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e132:	f2 41 0f 10 84 24 c8 	movsd  0xc8(%r12),%xmm0
 2f5e139:	00 00 00 
 2f5e13c:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e141:	0f 85 8a 00 00 00    	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e147:	0f 8a 84 00 00 00    	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e14d:	48 85 db             	test   %rbx,%rbx
 2f5e150:	74 26                	je     2f5e178 <<standard::voice::Voice>::generate_samples+0x1af8>
 2f5e152:	f2 41 0f 10 84 24 08 	movsd  0x108(%r12),%xmm0
 2f5e159:	01 00 00 
 2f5e15c:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e161:	75 6e                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e163:	7a 6c                	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e165:	f2 41 0f 10 84 24 10 	movsd  0x110(%r12),%xmm0
 2f5e16c:	01 00 00 
 2f5e16f:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e174:	75 5b                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e176:	7a 59                	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e178:	f2 41 0f 10 84 24 50 	movsd  0x150(%r12),%xmm0
 2f5e17f:	01 00 00 
 2f5e182:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e187:	75 48                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e189:	7a 46                	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e18b:	f2 41 0f 10 84 24 58 	movsd  0x158(%r12),%xmm0
 2f5e192:	01 00 00 
 2f5e195:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e19a:	75 35                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e19c:	7a 33                	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e19e:	48 85 db             	test   %rbx,%rbx
 2f5e1a1:	0f 84 48 e6 ff ff    	je     2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e1a7:	f2 41 0f 10 84 24 98 	movsd  0x198(%r12),%xmm0
 2f5e1ae:	01 00 00 
 2f5e1b1:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e1b6:	75 19                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e1b8:	7a 17                	jp     2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e1ba:	f2 41 0f 10 84 24 a0 	movsd  0x1a0(%r12),%xmm0
 2f5e1c1:	01 00 00 
 2f5e1c4:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5e1c9:	75 06                	jne    2f5e1d1 <<standard::voice::Voice>::generate_samples+0x1b51>
 2f5e1cb:	0f 8b 1e e6 ff ff    	jnp    2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e1d1:	49 8d 84 24 88 00 00 	lea    0x88(%r12),%rax
 2f5e1d8:	00 
 2f5e1d9:	83 38 01             	cmpl   $0x1,(%rax)
 2f5e1dc:	0f 85 f4 00 00 00    	jne    2f5e2d6 <<standard::voice::Voice>::generate_samples+0x1c56>
 2f5e1e2:	f2 41 0f 10 ac 24 90 	movsd  0x90(%r12),%xmm5
 2f5e1e9:	00 00 00 
 2f5e1ec:	f2 41 0f 10 a4 24 98 	movsd  0x98(%r12),%xmm4
 2f5e1f3:	00 00 00 
 2f5e1f6:	f2 41 0f 10 8c 24 a0 	movsd  0xa0(%r12),%xmm1
 2f5e1fd:	00 00 00 
 2f5e200:	f2 41 0f 10 84 24 a8 	movsd  0xa8(%r12),%xmm0
 2f5e207:	00 00 00 
 2f5e20a:	f2 41 0f 10 9c 24 b0 	movsd  0xb0(%r12),%xmm3
 2f5e211:	00 00 00 
 2f5e214:	f2 41 0f 10 94 24 b8 	movsd  0xb8(%r12),%xmm2
 2f5e21b:	00 00 00 
 2f5e21e:	66 41 0f 2e eb       	ucomisd %xmm11,%xmm5
 2f5e223:	f2 44 0f 10 05 7c 84 	movsd  -0x2f57b84(%rip),%xmm8        # 66a8 <__abi_tag+0x63ac>
 2f5e22a:	0a fd 
 2f5e22c:	f2 44 0f 10 0d bb 82 	movsd  -0x2f57d45(%rip),%xmm9        # 64f0 <__abi_tag+0x61f4>
 2f5e233:	0a fd 
 2f5e235:	0f 85 79 05 00 00    	jne    2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e23b:	0f 8a 73 05 00 00    	jp     2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e241:	66 41 0f 2e e5       	ucomisd %xmm13,%xmm4
 2f5e246:	0f 85 68 05 00 00    	jne    2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e24c:	0f 8a 62 05 00 00    	jp     2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e252:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f5e258:	0f 85 56 05 00 00    	jne    2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e25e:	0f 8a 50 05 00 00    	jp     2f5e7b4 <<standard::voice::Voice>::generate_samples+0x2134>
 2f5e264:	66 44 0f 28 05 d3 84 	movapd -0x2f57b2d(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e26b:	0a fd 
 2f5e26d:	e9 4f 01 00 00       	jmp    2f5e3c1 <<standard::voice::Voice>::generate_samples+0x1d41>
 2f5e272:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5e279:	1f 84 00 00 00 00 00 
 2f5e280:	49 8d b4 24 88 00 00 	lea    0x88(%r12),%rsi
 2f5e287:	00 
 2f5e288:	48 83 3e 00          	cmpq   $0x0,(%rsi)
 2f5e28c:	0f 84 58 e5 ff ff    	je     2f5c7ea <<standard::voice::Voice>::generate_samples+0x16a>
 2f5e292:	31 d2                	xor    %edx,%edx
 2f5e294:	31 c0                	xor    %eax,%eax
 2f5e296:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5e29a:	eb 2e                	jmp    2f5e2ca <<standard::voice::Voice>::generate_samples+0x1c4a>
 2f5e29c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f5e2a0:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f5e2a6:	0f 84 37 e5 ff ff    	je     2f5c7e3 <<standard::voice::Voice>::generate_samples+0x163>
 2f5e2ac:	48 8d 14 06          	lea    (%rsi,%rax,1),%rdx
 2f5e2b0:	48 8d 0c 06          	lea    (%rsi,%rax,1),%rcx
 2f5e2b4:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f5e2bb:	48 05 90 00 00 00    	add    $0x90,%rax
 2f5e2c1:	66 0f 11 42 38       	movupd %xmm0,0x38(%rdx)
 2f5e2c6:	48 83 c2 48          	add    $0x48,%rdx
 2f5e2ca:	48 85 d2             	test   %rdx,%rdx
 2f5e2cd:	74 d1                	je     2f5e2a0 <<standard::voice::Voice>::generate_samples+0x1c20>
 2f5e2cf:	48 39 ca             	cmp    %rcx,%rdx
 2f5e2d2:	75 ed                	jne    2f5e2c1 <<standard::voice::Voice>::generate_samples+0x1c41>
 2f5e2d4:	eb ca                	jmp    2f5e2a0 <<standard::voice::Voice>::generate_samples+0x1c20>
 2f5e2d6:	f2 0f 10 05 ca 83 0a 	movsd  -0x2f57c36(%rip),%xmm0        # 66a8 <__abi_tag+0x63ac>
 2f5e2dd:	fd 
 2f5e2de:	f2 41 0f 5f c3       	maxsd  %xmm11,%xmm0
 2f5e2e3:	f2 0f 10 0d 05 82 0a 	movsd  -0x2f57dfb(%rip),%xmm1        # 64f0 <__abi_tag+0x61f4>
 2f5e2ea:	fd 
 2f5e2eb:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f5e2ef:	f2 0f 5e 4c 24 08    	divsd  0x8(%rsp),%xmm1
 2f5e2f5:	f2 0f 59 0d e3 83 0a 	mulsd  -0x2f57c1d(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f5e2fc:	fd 
 2f5e2fd:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5e301:	66 44 0f 29 94 24 80 	movapd %xmm10,0x80(%rsp)
 2f5e308:	00 00 00 
 2f5e30b:	f2 44 0f 11 5c 24 10 	movsd  %xmm11,0x10(%rsp)
 2f5e312:	66 44 0f 29 ac 24 e0 	movapd %xmm13,0xe0(%rsp)
 2f5e319:	00 00 00 
 2f5e31c:	ff 15 e6 ac 05 00    	call   *0x5ace6(%rip)        # 2fb9008 <tan@GLIBC_2.2.5>
 2f5e322:	f2 0f 10 64 24 08    	movsd  0x8(%rsp),%xmm4
 2f5e328:	66 44 0f 28 ac 24 e0 	movapd 0xe0(%rsp),%xmm13
 2f5e32f:	00 00 00 
 2f5e332:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f5e339:	66 44 0f 28 94 24 80 	movapd 0x80(%rsp),%xmm10
 2f5e340:	00 00 00 
 2f5e343:	66 0f 28 3d a5 83 0a 	movapd -0x2f57c5b(%rip),%xmm7        # 66f0 <__abi_tag+0x63f4>
 2f5e34a:	fd 
 2f5e34b:	f2 0f 10 15 b5 81 0a 	movsd  -0x2f57e4b(%rip),%xmm2        # 6508 <__abi_tag+0x620c>
 2f5e352:	fd 
 2f5e353:	66 44 0f 28 05 e4 83 	movapd -0x2f57c1c(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e35a:	0a fd 
 2f5e35c:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f5e360:	f2 41 0f 5e dd       	divsd  %xmm13,%xmm3
 2f5e365:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5e369:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e36d:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5e371:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f5e375:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f5e379:	49 c7 84 24 88 00 00 	movq   $0x1,0x88(%r12)
 2f5e380:	00 01 00 00 00 
 2f5e385:	f2 45 0f 11 9c 24 90 	movsd  %xmm11,0x90(%r12)
 2f5e38c:	00 00 00 
 2f5e38f:	f2 45 0f 11 ac 24 98 	movsd  %xmm13,0x98(%r12)
 2f5e396:	00 00 00 
 2f5e399:	f2 41 0f 11 a4 24 a0 	movsd  %xmm4,0xa0(%r12)
 2f5e3a0:	00 00 00 
 2f5e3a3:	f2 41 0f 11 84 24 a8 	movsd  %xmm0,0xa8(%r12)
 2f5e3aa:	00 00 00 
 2f5e3ad:	f2 41 0f 11 9c 24 b0 	movsd  %xmm3,0xb0(%r12)
 2f5e3b4:	00 00 00 
 2f5e3b7:	f2 41 0f 11 94 24 b8 	movsd  %xmm2,0xb8(%r12)
 2f5e3be:	00 00 00 
 2f5e3c1:	49 d1 ee             	shr    %r14
 2f5e3c4:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f5e3c8:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f5e3cc:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f5e3d0:	49 83 fe 01          	cmp    $0x1,%r14
 2f5e3d4:	0f 84 e4 00 00 00    	je     2f5e4be <<standard::voice::Voice>::generate_samples+0x1e3e>
 2f5e3da:	4d 85 f6             	test   %r14,%r14
 2f5e3dd:	0f 85 54 02 00 00    	jne    2f5e637 <<standard::voice::Voice>::generate_samples+0x1fb7>
 2f5e3e3:	4c 29 f3             	sub    %r14,%rbx
 2f5e3e6:	48 ff c3             	inc    %rbx
 2f5e3e9:	4b 8d 04 f6          	lea    (%r14,%r14,8),%rax
 2f5e3ed:	49 8d 8c 24 c0 00 00 	lea    0xc0(%r12),%rcx
 2f5e3f4:	00 
 2f5e3f5:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f5e3f9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f5e400:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f5e404:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f5e40b:	00 
 2f5e40c:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f5e411:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f5e418:	00 
 2f5e419:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e41d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f5e421:	66 44 0f 5c d1       	subpd  %xmm1,%xmm10
 2f5e426:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e42b:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e430:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e435:	66 44 0f 58 d4       	addpd  %xmm4,%xmm10
 2f5e43a:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e43e:	66 41 0f 59 ca       	mulpd  %xmm10,%xmm1
 2f5e443:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f5e447:	66 45 0f 58 d2       	addpd  %xmm10,%xmm10
 2f5e44c:	66 44 0f 5c d4       	subpd  %xmm4,%xmm10
 2f5e451:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e455:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f5e459:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f5e45d:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5e462:	66 0f 54 ef          	andpd  %xmm7,%xmm5
 2f5e466:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f5e46c:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f5e470:	66 0f 54 f7          	andpd  %xmm7,%xmm6
 2f5e474:	66 41 0f c2 f0 02    	cmplepd %xmm8,%xmm6
 2f5e47a:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f5e47e:	66 44 0f 54 d6       	andpd  %xmm6,%xmm10
 2f5e483:	66 0f 54 e6          	andpd  %xmm6,%xmm4
 2f5e487:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f5e48c:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f5e490:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f5e494:	66 44 0f 15 d4       	unpckhpd %xmm4,%xmm10
 2f5e499:	66 44 0f 11 90 90 00 	movupd %xmm10,0x90(%rax)
 2f5e4a0:	00 00 
 2f5e4a2:	66 44 0f 28 d6       	movapd %xmm6,%xmm10
 2f5e4a7:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f5e4ac:	48 83 c0 48          	add    $0x48,%rax
 2f5e4b0:	48 ff cb             	dec    %rbx
 2f5e4b3:	0f 85 47 ff ff ff    	jne    2f5e400 <<standard::voice::Voice>::generate_samples+0x1d80>
 2f5e4b9:	e9 2c e3 ff ff       	jmp    2f5c7ea <<standard::voice::Voice>::generate_samples+0x16a>
 2f5e4be:	f2 41 0f 10 a4 24 c0 	movsd  0xc0(%r12),%xmm4
 2f5e4c5:	00 00 00 
 2f5e4c8:	f2 41 0f 10 ac 24 c8 	movsd  0xc8(%r12),%xmm5
 2f5e4cf:	00 00 00 
 2f5e4d2:	66 41 0f 16 a4 24 50 	movhpd 0x150(%r12),%xmm4
 2f5e4d9:	01 00 00 
 2f5e4dc:	66 41 0f 16 ac 24 58 	movhpd 0x158(%r12),%xmm5
 2f5e4e3:	01 00 00 
 2f5e4e6:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e4ea:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f5e4ee:	66 44 0f 5c d1       	subpd  %xmm1,%xmm10
 2f5e4f3:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e4f8:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e4fd:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e501:	66 41 0f 59 ca       	mulpd  %xmm10,%xmm1
 2f5e506:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5e50a:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f5e50e:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
 2f5e512:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f5e516:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5e51a:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f5e51e:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f5e522:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f5e526:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e52a:	66 0f 54 e7          	andpd  %xmm7,%xmm4
 2f5e52e:	66 41 0f c2 e0 02    	cmplepd %xmm8,%xmm4
 2f5e534:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f5e539:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f5e53e:	66 45 0f c2 c8 02    	cmplepd %xmm8,%xmm9
 2f5e544:	66 44 0f 54 cc       	andpd  %xmm4,%xmm9
 2f5e549:	66 41 0f 54 c9       	andpd  %xmm9,%xmm1
 2f5e54e:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f5e553:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5e557:	66 0f 14 e6          	unpcklpd %xmm6,%xmm4
 2f5e55b:	66 41 0f 11 a4 24 c0 	movupd %xmm4,0xc0(%r12)
 2f5e562:	00 00 00 
 2f5e565:	66 0f 15 ce          	unpckhpd %xmm6,%xmm1
 2f5e569:	66 41 0f 11 8c 24 50 	movupd %xmm1,0x150(%r12)
 2f5e570:	01 00 00 
 2f5e573:	66 45 0f 54 ca       	andpd  %xmm10,%xmm9
 2f5e578:	48 85 db             	test   %rbx,%rbx
 2f5e57b:	0f 84 6e e2 ff ff    	je     2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e581:	f2 41 0f 10 a4 24 08 	movsd  0x108(%r12),%xmm4
 2f5e588:	01 00 00 
 2f5e58b:	f2 41 0f 10 ac 24 10 	movsd  0x110(%r12),%xmm5
 2f5e592:	01 00 00 
 2f5e595:	66 41 0f 16 a4 24 98 	movhpd 0x198(%r12),%xmm4
 2f5e59c:	01 00 00 
 2f5e59f:	66 41 0f 16 ac 24 a0 	movhpd 0x1a0(%r12),%xmm5
 2f5e5a6:	01 00 00 
 2f5e5a9:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f5e5ad:	66 44 0f 5c cb       	subpd  %xmm3,%xmm9
 2f5e5b2:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f5e5b7:	66 41 0f 59 d1       	mulpd  %xmm9,%xmm2
 2f5e5bc:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5e5c0:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f5e5c4:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f5e5c8:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f5e5cc:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f5e5d0:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f5e5d4:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f5e5d8:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5e5dc:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f5e5e0:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f5e5e4:	66 0f 54 df          	andpd  %xmm7,%xmm3
 2f5e5e8:	66 41 0f c2 d8 02    	cmplepd %xmm8,%xmm3
 2f5e5ee:	66 44 0f 28 c8       	movapd %xmm0,%xmm9
 2f5e5f3:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f5e5f8:	66 45 0f c2 c8 02    	cmplepd %xmm8,%xmm9
 2f5e5fe:	66 44 0f 54 cb       	andpd  %xmm3,%xmm9
 2f5e603:	66 41 0f 54 c9       	andpd  %xmm9,%xmm1
 2f5e608:	66 41 0f 54 c1       	andpd  %xmm9,%xmm0
 2f5e60d:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f5e611:	66 0f 14 d8          	unpcklpd %xmm0,%xmm3
 2f5e615:	66 41 0f 11 9c 24 08 	movupd %xmm3,0x108(%r12)
 2f5e61c:	01 00 00 
 2f5e61f:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f5e623:	66 41 0f 11 8c 24 98 	movupd %xmm1,0x198(%r12)
 2f5e62a:	01 00 00 
 2f5e62d:	66 44 0f 54 ca       	andpd  %xmm2,%xmm9
 2f5e632:	e9 b8 e1 ff ff       	jmp    2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e637:	f2 41 0f 10 8c 24 c0 	movsd  0xc0(%r12),%xmm1
 2f5e63e:	00 00 00 
 2f5e641:	f2 41 0f 10 a4 24 c8 	movsd  0xc8(%r12),%xmm4
 2f5e648:	00 00 00 
 2f5e64b:	66 41 0f 16 8c 24 50 	movhpd 0x150(%r12),%xmm1
 2f5e652:	01 00 00 
 2f5e655:	66 41 0f 16 a4 24 58 	movhpd 0x158(%r12),%xmm4
 2f5e65c:	01 00 00 
 2f5e65f:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f5e663:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f5e667:	66 44 0f 5c d5       	subpd  %xmm5,%xmm10
 2f5e66c:	66 44 0f 5c d4       	subpd  %xmm4,%xmm10
 2f5e671:	66 44 0f 59 d2       	mulpd  %xmm2,%xmm10
 2f5e676:	66 44 0f 59 d0       	mulpd  %xmm0,%xmm10
 2f5e67b:	66 44 0f 58 d1       	addpd  %xmm1,%xmm10
 2f5e680:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f5e684:	66 41 0f 59 ea       	mulpd  %xmm10,%xmm5
 2f5e689:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f5e68d:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f5e692:	66 41 0f 58 f2       	addpd  %xmm10,%xmm6
 2f5e697:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f5e69b:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f5e69f:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f5e6a3:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5e6a7:	66 0f 54 cf          	andpd  %xmm7,%xmm1
 2f5e6ab:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f5e6b1:	66 44 0f 28 cd       	movapd %xmm5,%xmm9
 2f5e6b6:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f5e6bb:	66 45 0f c2 c8 02    	cmplepd %xmm8,%xmm9
 2f5e6c1:	66 44 0f 54 c9       	andpd  %xmm1,%xmm9
 2f5e6c6:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f5e6cb:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f5e6d0:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f5e6d4:	66 0f 14 cd          	unpcklpd %xmm5,%xmm1
 2f5e6d8:	66 41 0f 11 8c 24 c0 	movupd %xmm1,0xc0(%r12)
 2f5e6df:	00 00 00 
 2f5e6e2:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f5e6e6:	66 41 0f 11 b4 24 50 	movupd %xmm6,0x150(%r12)
 2f5e6ed:	01 00 00 
 2f5e6f0:	66 45 0f 54 ca       	andpd  %xmm10,%xmm9
 2f5e6f5:	48 85 db             	test   %rbx,%rbx
 2f5e6f8:	0f 84 f1 e0 ff ff    	je     2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e6fe:	f2 41 0f 10 8c 24 08 	movsd  0x108(%r12),%xmm1
 2f5e705:	01 00 00 
 2f5e708:	f2 41 0f 10 a4 24 10 	movsd  0x110(%r12),%xmm4
 2f5e70f:	01 00 00 
 2f5e712:	66 41 0f 16 8c 24 98 	movhpd 0x198(%r12),%xmm1
 2f5e719:	01 00 00 
 2f5e71c:	66 41 0f 16 a4 24 a0 	movhpd 0x1a0(%r12),%xmm4
 2f5e723:	01 00 00 
 2f5e726:	66 0f 59 d9          	mulpd  %xmm1,%xmm3
 2f5e72a:	66 44 0f 5c cb       	subpd  %xmm3,%xmm9
 2f5e72f:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f5e734:	66 41 0f 59 d1       	mulpd  %xmm9,%xmm2
 2f5e739:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f5e73d:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f5e741:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5e745:	66 0f 58 c4          	addpd  %xmm4,%xmm0
 2f5e749:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f5e74d:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f5e751:	66 0f 5c d9          	subpd  %xmm1,%xmm3
 2f5e755:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f5e759:	66 0f 5c c4          	subpd  %xmm4,%xmm0
 2f5e75d:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e761:	66 0f 54 cf          	andpd  %xmm7,%xmm1
 2f5e765:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f5e76b:	66 44 0f 28 c8       	movapd %xmm0,%xmm9
 2f5e770:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f5e775:	66 45 0f c2 c8 02    	cmplepd %xmm8,%xmm9
 2f5e77b:	66 44 0f 54 c9       	andpd  %xmm1,%xmm9
 2f5e780:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f5e785:	66 41 0f 54 c1       	andpd  %xmm9,%xmm0
 2f5e78a:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f5e78e:	66 0f 14 c8          	unpcklpd %xmm0,%xmm1
 2f5e792:	66 41 0f 11 8c 24 08 	movupd %xmm1,0x108(%r12)
 2f5e799:	01 00 00 
 2f5e79c:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f5e7a0:	66 41 0f 11 9c 24 98 	movupd %xmm3,0x198(%r12)
 2f5e7a7:	01 00 00 
 2f5e7aa:	66 44 0f 54 ca       	andpd  %xmm2,%xmm9
 2f5e7af:	e9 3b e0 ff ff       	jmp    2f5c7ef <<standard::voice::Voice>::generate_samples+0x16f>
 2f5e7b4:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f5e7ba:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
 2f5e7bf:	f2 41 0f 5f f3       	maxsd  %xmm11,%xmm6
 2f5e7c4:	66 41 0f 28 c9       	movapd %xmm9,%xmm1
 2f5e7c9:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f5e7cd:	0f 85 1c fb ff ff    	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1c6f>
 2f5e7d3:	0f 8a 16 fb ff ff    	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1c6f>
 2f5e7d9:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
 2f5e7de:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f5e7e2:	66 41 0f 28 e9       	movapd %xmm9,%xmm5
 2f5e7e7:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f5e7eb:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f5e7ef:	0f 85 fa fa ff ff    	jne    2f5e2ef <<standard::voice::Voice>::generate_samples+0x1c6f>
 2f5e7f5:	0f 8a f4 fa ff ff    	jp     2f5e2ef <<standard::voice::Voice>::generate_samples+0x1c6f>
 2f5e7fb:	66 41 0f 2e e5       	ucomisd %xmm13,%xmm4
 2f5e800:	75 40                	jne    2f5e842 <<standard::voice::Voice>::generate_samples+0x21c2>
 2f5e802:	7a 3e                	jp     2f5e842 <<standard::voice::Voice>::generate_samples+0x21c2>
 2f5e804:	49 c7 84 24 88 00 00 	movq   $0x1,0x88(%r12)
 2f5e80b:	00 01 00 00 00 
 2f5e810:	f2 45 0f 11 9c 24 90 	movsd  %xmm11,0x90(%r12)
 2f5e817:	00 00 00 
 2f5e81a:	f2 45 0f 11 ac 24 98 	movsd  %xmm13,0x98(%r12)
 2f5e821:	00 00 00 
 2f5e824:	f2 0f 10 4c 24 08    	movsd  0x8(%rsp),%xmm1
 2f5e82a:	f2 41 0f 11 8c 24 a0 	movsd  %xmm1,0xa0(%r12)
 2f5e831:	00 00 00 
 2f5e834:	66 44 0f 28 05 03 7f 	movapd -0x2f580fd(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f5e83b:	0a fd 
 2f5e83d:	e9 7f fb ff ff       	jmp    2f5e3c1 <<standard::voice::Voice>::generate_samples+0x1d41>
 2f5e842:	f2 0f 10 64 24 08    	movsd  0x8(%rsp),%xmm4
 2f5e848:	e9 fe fa ff ff       	jmp    2f5e34b <<standard::voice::Voice>::generate_samples+0x1ccb>
 2f5e84d:	4c 89 e7             	mov    %r12,%rdi
 2f5e850:	e8 7b 36 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5e855:	e9 90 e0 ff ff       	jmp    2f5c8ea <<standard::voice::Voice>::generate_samples+0x26a>
 2f5e85a:	48 89 df             	mov    %rbx,%rdi
 2f5e85d:	e8 6e 36 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5e862:	e9 cd e0 ff ff       	jmp    2f5c934 <<standard::voice::Voice>::generate_samples+0x2b4>
 2f5e867:	48 8d 0d a2 80 05 00 	lea    0x580a2(%rip),%rcx        # 2fb6910 <anon.3e7f41cc5fe64266a8da90a1248c1dc0.8.llvm.13038905082313233980>
 2f5e86e:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e873:	31 ff                	xor    %edi,%edi
 2f5e875:	ff 15 95 a7 05 00    	call   *0x5a795(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5e87b:	48 8d 0d 86 7b 05 00 	lea    0x57b86(%rip),%rcx        # 2fb6408 <__frame_dummy_init_array_entry+0x8>
 2f5e882:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e887:	31 ff                	xor    %edi,%edi
 2f5e889:	ff 15 81 a7 05 00    	call   *0x5a781(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5e88f:	48 8d 0d ba 7b 05 00 	lea    0x57bba(%rip),%rcx        # 2fb6450 <__frame_dummy_init_array_entry+0x50>
 2f5e896:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e89b:	31 ff                	xor    %edi,%edi
 2f5e89d:	ff 15 6d a7 05 00    	call   *0x5a76d(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5e8a3:	48 8d 0d 8e 7b 05 00 	lea    0x57b8e(%rip),%rcx        # 2fb6438 <__frame_dummy_init_array_entry+0x38>
 2f5e8aa:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e8af:	31 ff                	xor    %edi,%edi
 2f5e8b1:	ff 15 59 a7 05 00    	call   *0x5a759(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5e8b7:	48 8d 0d 62 7b 05 00 	lea    0x57b62(%rip),%rcx        # 2fb6420 <__frame_dummy_init_array_entry+0x20>
 2f5e8be:	ba 07 00 00 00       	mov    $0x7,%edx
 2f5e8c3:	31 ff                	xor    %edi,%edi
 2f5e8c5:	ff 15 45 a7 05 00    	call   *0x5a745(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f5e8cb:	cc                   	int3
 2f5e8cc:	cc                   	int3
 2f5e8cd:	cc                   	int3
 2f5e8ce:	cc                   	int3
 2f5e8cf:	cc                   	int3


0000000002f5e8d0 <<standard::voice::Voice>::generate_distorted_sample>:
 2f5e8d0:	41 57                	push   %r15
 2f5e8d2:	41 56                	push   %r14
 2f5e8d4:	53                   	push   %rbx
 2f5e8d5:	48 83 ec 30          	sub    $0x30,%rsp
 2f5e8d9:	4d 89 c7             	mov    %r8,%r15
 2f5e8dc:	49 89 f6             	mov    %rsi,%r14
 2f5e8df:	48 89 fb             	mov    %rdi,%rbx
 2f5e8e2:	48 89 e7             	mov    %rsp,%rdi
 2f5e8e5:	e8 16 ba ff ff       	call   2f5a300 <<standard::voice::Voice>::generate_sample>
 2f5e8ea:	41 0f b6 47 10       	movzbl 0x10(%r15),%eax
 2f5e8ef:	85 c0                	test   %eax,%eax
 2f5e8f1:	74 2e                	je     2f5e921 <<standard::voice::Voice>::generate_distorted_sample+0x51>
 2f5e8f3:	49 81 c6 48 0d 00 00 	add    $0xd48,%r14
 2f5e8fa:	83 f8 01             	cmp    $0x1,%eax
 2f5e8fd:	75 2d                	jne    2f5e92c <<standard::voice::Voice>::generate_distorted_sample+0x5c>
 2f5e8ff:	f2 41 0f 10 07       	movsd  (%r15),%xmm0
 2f5e904:	0f 10 0c 24          	movups (%rsp),%xmm1
 2f5e908:	0f 29 4c 24 20       	movaps %xmm1,0x20(%rsp)
 2f5e90d:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
 2f5e912:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
 2f5e917:	4c 89 f6             	mov    %r14,%rsi
 2f5e91a:	e8 b1 0d 01 00       	call   2f6f6d0 <<standard::distortion::Distortion>::process_adaa_sample::<true>>
 2f5e91f:	eb 2b                	jmp    2f5e94c <<standard::voice::Voice>::generate_distorted_sample+0x7c>
 2f5e921:	0f 10 04 24          	movups (%rsp),%xmm0
 2f5e925:	0f 29 44 24 10       	movaps %xmm0,0x10(%rsp)
 2f5e92a:	eb 20                	jmp    2f5e94c <<standard::voice::Voice>::generate_distorted_sample+0x7c>
 2f5e92c:	f2 41 0f 10 07       	movsd  (%r15),%xmm0
 2f5e931:	0f 10 0c 24          	movups (%rsp),%xmm1
 2f5e935:	0f 29 4c 24 20       	movaps %xmm1,0x20(%rsp)
 2f5e93a:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
 2f5e93f:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
 2f5e944:	4c 89 f6             	mov    %r14,%rsi
 2f5e947:	e8 74 09 01 00       	call   2f6f2c0 <<standard::distortion::Distortion>::process_adaa_sample::<false>>
 2f5e94c:	0f 10 04 24          	movups (%rsp),%xmm0
 2f5e950:	0f 11 03             	movups %xmm0,(%rbx)
 2f5e953:	0f 28 44 24 10       	movaps 0x10(%rsp),%xmm0
 2f5e958:	0f 11 43 10          	movups %xmm0,0x10(%rbx)
 2f5e95c:	48 89 d8             	mov    %rbx,%rax
 2f5e95f:	48 83 c4 30          	add    $0x30,%rsp
 2f5e963:	5b                   	pop    %rbx
 2f5e964:	41 5e                	pop    %r14
 2f5e966:	41 5f                	pop    %r15
 2f5e968:	c3                   	ret
 2f5e969:	cc                   	int3
 2f5e96a:	cc                   	int3
 2f5e96b:	cc                   	int3
 2f5e96c:	cc                   	int3
 2f5e96d:	cc                   	int3
 2f5e96e:	cc                   	int3
 2f5e96f:	cc                   	int3


0000000002f5e970 <<standard::voice::Voice>::generate_pipeline_samples>:
 2f5e970:	55                   	push   %rbp
 2f5e971:	41 57                	push   %r15
 2f5e973:	41 56                	push   %r14
 2f5e975:	41 55                	push   %r13
 2f5e977:	41 54                	push   %r12
 2f5e979:	53                   	push   %rbx
 2f5e97a:	48 81 ec f8 05 00 00 	sub    $0x5f8,%rsp
 2f5e981:	48 89 94 24 00 01 00 	mov    %rdx,0x100(%rsp)
 2f5e988:	00 
 2f5e989:	48 89 b4 24 80 00 00 	mov    %rsi,0x80(%rsp)
 2f5e990:	00 
 2f5e991:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5e996:	48 be ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rsi
 2f5e99d:	ff ff 7f 
 2f5e9a0:	48 21 c6             	and    %rax,%rsi
 2f5e9a3:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f5e9aa:	00 f0 ff 
 2f5e9ad:	48 01 f2             	add    %rsi,%rdx
 2f5e9b0:	48 c1 ea 35          	shr    $0x35,%rdx
 2f5e9b4:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f5e9ba:	40 0f 93 c6          	setae  %sil
 2f5e9be:	48 85 c0             	test   %rax,%rax
 2f5e9c1:	0f 98 c2             	sets   %dl
 2f5e9c4:	40 08 f2             	or     %sil,%dl
 2f5e9c7:	48 ff c8             	dec    %rax
 2f5e9ca:	48 be fe ff ff ff ff 	movabs $0xffffffffffffe,%rsi
 2f5e9d1:	ff 0f 00 
 2f5e9d4:	48 39 f0             	cmp    %rsi,%rax
 2f5e9d7:	0f 97 c0             	seta   %al
 2f5e9da:	84 d0                	test   %dl,%al
 2f5e9dc:	0f 85 86 00 00 00    	jne    2f5ea68 <<standard::voice::Voice>::generate_pipeline_samples+0xf8>
 2f5e9e2:	4d 85 c0             	test   %r8,%r8
 2f5e9e5:	0f 84 f5 00 00 00    	je     2f5eae0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5e9eb:	48 89 fd             	mov    %rdi,%rbp
 2f5e9ee:	48 8d 87 a8 01 00 00 	lea    0x1a8(%rdi),%rax
 2f5e9f5:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
 2f5e9fa:	48 8d 87 30 02 00 00 	lea    0x230(%rdi),%rax
 2f5ea01:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
 2f5ea08:	00 
 2f5ea09:	48 8d 87 a8 02 00 00 	lea    0x2a8(%rdi),%rax
 2f5ea10:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
 2f5ea15:	4c 8d a7 88 00 00 00 	lea    0x88(%rdi),%r12
 2f5ea1c:	48 8d 87 08 01 00 00 	lea    0x108(%rdi),%rax
 2f5ea23:	48 89 84 24 10 01 00 	mov    %rax,0x110(%rsp)
 2f5ea2a:	00 
 2f5ea2b:	48 8d 87 98 01 00 00 	lea    0x198(%rdi),%rax
 2f5ea32:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
 2f5ea39:	00 
 2f5ea3a:	48 8d 87 c0 00 00 00 	lea    0xc0(%rdi),%rax
 2f5ea41:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
 2f5ea48:	00 
 2f5ea49:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5ea4d:	66 0f d6 44 24 10    	movq   %xmm0,0x10(%rsp)
 2f5ea53:	48 89 bc 24 20 01 00 	mov    %rdi,0x120(%rsp)
 2f5ea5a:	00 
 2f5ea5b:	4c 89 a4 24 18 01 00 	mov    %r12,0x118(%rsp)
 2f5ea62:	00 
 2f5ea63:	e9 a5 00 00 00       	jmp    2f5eb0d <<standard::voice::Voice>::generate_pipeline_samples+0x19d>
 2f5ea68:	4d 85 c0             	test   %r8,%r8
 2f5ea6b:	74 73                	je     2f5eae0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5ea6d:	48 89 c8             	mov    %rcx,%rax
 2f5ea70:	49 c1 e0 04          	shl    $0x4,%r8
 2f5ea74:	49 8d 70 f0          	lea    -0x10(%r8),%rsi
 2f5ea78:	89 f2                	mov    %esi,%edx
 2f5ea7a:	c1 ea 04             	shr    $0x4,%edx
 2f5ea7d:	ff c2                	inc    %edx
 2f5ea7f:	83 e2 07             	and    $0x7,%edx
 2f5ea82:	74 1a                	je     2f5ea9e <<standard::voice::Voice>::generate_pipeline_samples+0x12e>
 2f5ea84:	c1 e2 04             	shl    $0x4,%edx
 2f5ea87:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5ea8b:	48 89 c8             	mov    %rcx,%rax
 2f5ea8e:	66 90                	xchg   %ax,%ax
 2f5ea90:	f3 0f 7f 00          	movdqu %xmm0,(%rax)
 2f5ea94:	48 83 c0 10          	add    $0x10,%rax
 2f5ea98:	48 83 c2 f0          	add    $0xfffffffffffffff0,%rdx
 2f5ea9c:	75 f2                	jne    2f5ea90 <<standard::voice::Voice>::generate_pipeline_samples+0x120>
 2f5ea9e:	48 83 fe 70          	cmp    $0x70,%rsi
 2f5eaa2:	72 3c                	jb     2f5eae0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5eaa4:	4c 01 c1             	add    %r8,%rcx
 2f5eaa7:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5eaab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f5eab0:	f3 0f 7f 00          	movdqu %xmm0,(%rax)
 2f5eab4:	f3 0f 7f 40 10       	movdqu %xmm0,0x10(%rax)
 2f5eab9:	f3 0f 7f 40 20       	movdqu %xmm0,0x20(%rax)
 2f5eabe:	f3 0f 7f 40 30       	movdqu %xmm0,0x30(%rax)
 2f5eac3:	f3 0f 7f 40 40       	movdqu %xmm0,0x40(%rax)
 2f5eac8:	f3 0f 7f 40 50       	movdqu %xmm0,0x50(%rax)
 2f5eacd:	f3 0f 7f 40 60       	movdqu %xmm0,0x60(%rax)
 2f5ead2:	f3 0f 7f 40 70       	movdqu %xmm0,0x70(%rax)
 2f5ead7:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
 2f5eadb:	48 39 c8             	cmp    %rcx,%rax
 2f5eade:	75 d0                	jne    2f5eab0 <<standard::voice::Voice>::generate_pipeline_samples+0x140>
 2f5eae0:	48 81 c4 f8 05 00 00 	add    $0x5f8,%rsp
 2f5eae7:	5b                   	pop    %rbx
 2f5eae8:	41 5c                	pop    %r12
 2f5eaea:	41 5d                	pop    %r13
 2f5eaec:	41 5e                	pop    %r14
 2f5eaee:	41 5f                	pop    %r15
 2f5eaf0:	5d                   	pop    %rbp
 2f5eaf1:	c3                   	ret
 2f5eaf2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5eaf9:	1f 84 00 00 00 00 00 
 2f5eb00:	4c 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%r8
 2f5eb07:	00 
 2f5eb08:	4d 85 c0             	test   %r8,%r8
 2f5eb0b:	74 d3                	je     2f5eae0 <<standard::voice::Voice>::generate_pipeline_samples+0x170>
 2f5eb0d:	48 89 4c 24 18       	mov    %rcx,0x18(%rsp)
 2f5eb12:	66 0f 29 bc 24 70 04 	movapd %xmm7,0x470(%rsp)
 2f5eb19:	00 00 
 2f5eb1b:	66 0f 29 bc 24 60 04 	movapd %xmm7,0x460(%rsp)
 2f5eb22:	00 00 
 2f5eb24:	66 0f 29 bc 24 50 04 	movapd %xmm7,0x450(%rsp)
 2f5eb2b:	00 00 
 2f5eb2d:	66 0f 29 bc 24 40 04 	movapd %xmm7,0x440(%rsp)
 2f5eb34:	00 00 
 2f5eb36:	66 0f 29 bc 24 30 04 	movapd %xmm7,0x430(%rsp)
 2f5eb3d:	00 00 
 2f5eb3f:	66 0f 29 bc 24 20 04 	movapd %xmm7,0x420(%rsp)
 2f5eb46:	00 00 
 2f5eb48:	66 0f 29 bc 24 10 04 	movapd %xmm7,0x410(%rsp)
 2f5eb4f:	00 00 
 2f5eb51:	66 0f 29 bc 24 00 04 	movapd %xmm7,0x400(%rsp)
 2f5eb58:	00 00 
 2f5eb5a:	66 0f 29 bc 24 f0 03 	movapd %xmm7,0x3f0(%rsp)
 2f5eb61:	00 00 
 2f5eb63:	66 0f 29 bc 24 e0 03 	movapd %xmm7,0x3e0(%rsp)
 2f5eb6a:	00 00 
 2f5eb6c:	66 0f 29 bc 24 d0 03 	movapd %xmm7,0x3d0(%rsp)
 2f5eb73:	00 00 
 2f5eb75:	66 0f 29 bc 24 c0 03 	movapd %xmm7,0x3c0(%rsp)
 2f5eb7c:	00 00 
 2f5eb7e:	66 0f 29 bc 24 b0 03 	movapd %xmm7,0x3b0(%rsp)
 2f5eb85:	00 00 
 2f5eb87:	66 0f 29 bc 24 a0 03 	movapd %xmm7,0x3a0(%rsp)
 2f5eb8e:	00 00 
 2f5eb90:	66 0f 29 bc 24 90 03 	movapd %xmm7,0x390(%rsp)
 2f5eb97:	00 00 
 2f5eb99:	66 0f 29 bc 24 80 03 	movapd %xmm7,0x380(%rsp)
 2f5eba0:	00 00 
 2f5eba2:	66 0f 29 bc 24 70 05 	movapd %xmm7,0x570(%rsp)
 2f5eba9:	00 00 
 2f5ebab:	66 0f 29 bc 24 60 05 	movapd %xmm7,0x560(%rsp)
 2f5ebb2:	00 00 
 2f5ebb4:	66 0f 29 bc 24 50 05 	movapd %xmm7,0x550(%rsp)
 2f5ebbb:	00 00 
 2f5ebbd:	66 0f 29 bc 24 40 05 	movapd %xmm7,0x540(%rsp)
 2f5ebc4:	00 00 
 2f5ebc6:	66 0f 29 bc 24 30 05 	movapd %xmm7,0x530(%rsp)
 2f5ebcd:	00 00 
 2f5ebcf:	66 0f 29 bc 24 20 05 	movapd %xmm7,0x520(%rsp)
 2f5ebd6:	00 00 
 2f5ebd8:	66 0f 29 bc 24 10 05 	movapd %xmm7,0x510(%rsp)
 2f5ebdf:	00 00 
 2f5ebe1:	66 0f 29 bc 24 00 05 	movapd %xmm7,0x500(%rsp)
 2f5ebe8:	00 00 
 2f5ebea:	66 0f 29 bc 24 f0 04 	movapd %xmm7,0x4f0(%rsp)
 2f5ebf1:	00 00 
 2f5ebf3:	66 0f 29 bc 24 e0 04 	movapd %xmm7,0x4e0(%rsp)
 2f5ebfa:	00 00 
 2f5ebfc:	66 0f 29 bc 24 d0 04 	movapd %xmm7,0x4d0(%rsp)
 2f5ec03:	00 00 
 2f5ec05:	66 0f 29 bc 24 c0 04 	movapd %xmm7,0x4c0(%rsp)
 2f5ec0c:	00 00 
 2f5ec0e:	66 0f 29 bc 24 b0 04 	movapd %xmm7,0x4b0(%rsp)
 2f5ec15:	00 00 
 2f5ec17:	66 0f 29 bc 24 a0 04 	movapd %xmm7,0x4a0(%rsp)
 2f5ec1e:	00 00 
 2f5ec20:	66 0f 29 bc 24 90 04 	movapd %xmm7,0x490(%rsp)
 2f5ec27:	00 00 
 2f5ec29:	66 0f 29 bc 24 80 04 	movapd %xmm7,0x480(%rsp)
 2f5ec30:	00 00 
 2f5ec32:	66 0f 29 bc 24 70 03 	movapd %xmm7,0x370(%rsp)
 2f5ec39:	00 00 
 2f5ec3b:	66 0f 29 bc 24 60 03 	movapd %xmm7,0x360(%rsp)
 2f5ec42:	00 00 
 2f5ec44:	66 0f 29 bc 24 50 03 	movapd %xmm7,0x350(%rsp)
 2f5ec4b:	00 00 
 2f5ec4d:	66 0f 29 bc 24 40 03 	movapd %xmm7,0x340(%rsp)
 2f5ec54:	00 00 
 2f5ec56:	66 0f 29 bc 24 30 03 	movapd %xmm7,0x330(%rsp)
 2f5ec5d:	00 00 
 2f5ec5f:	66 0f 29 bc 24 20 03 	movapd %xmm7,0x320(%rsp)
 2f5ec66:	00 00 
 2f5ec68:	66 0f 29 bc 24 10 03 	movapd %xmm7,0x310(%rsp)
 2f5ec6f:	00 00 
 2f5ec71:	66 0f 29 bc 24 00 03 	movapd %xmm7,0x300(%rsp)
 2f5ec78:	00 00 
 2f5ec7a:	66 0f 29 bc 24 f0 02 	movapd %xmm7,0x2f0(%rsp)
 2f5ec81:	00 00 
 2f5ec83:	66 0f 29 bc 24 e0 02 	movapd %xmm7,0x2e0(%rsp)
 2f5ec8a:	00 00 
 2f5ec8c:	66 0f 29 bc 24 d0 02 	movapd %xmm7,0x2d0(%rsp)
 2f5ec93:	00 00 
 2f5ec95:	66 0f 29 bc 24 c0 02 	movapd %xmm7,0x2c0(%rsp)
 2f5ec9c:	00 00 
 2f5ec9e:	66 0f 29 bc 24 b0 02 	movapd %xmm7,0x2b0(%rsp)
 2f5eca5:	00 00 
 2f5eca7:	66 0f 29 bc 24 a0 02 	movapd %xmm7,0x2a0(%rsp)
 2f5ecae:	00 00 
 2f5ecb0:	66 0f 29 bc 24 90 02 	movapd %xmm7,0x290(%rsp)
 2f5ecb7:	00 00 
 2f5ecb9:	66 0f 29 bc 24 80 02 	movapd %xmm7,0x280(%rsp)
 2f5ecc0:	00 00 
 2f5ecc2:	49 83 f8 20          	cmp    $0x20,%r8
 2f5ecc6:	b8 20 00 00 00       	mov    $0x20,%eax
 2f5eccb:	4d 89 c5             	mov    %r8,%r13
 2f5ecce:	49 0f 42 c0          	cmovb  %r8,%rax
 2f5ecd2:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
 2f5ecd7:	45 31 e4             	xor    %r12d,%r12d
 2f5ecda:	45 31 ff             	xor    %r15d,%r15d
 2f5ecdd:	eb 70                	jmp    2f5ed4f <<standard::voice::Voice>::generate_pipeline_samples+0x3df>
 2f5ecdf:	48 8b 7c 24 48       	mov    0x48(%rsp),%rdi
 2f5ece4:	e8 e7 31 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5ece9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f5ecf0:	f2 0f 10 8d f8 01 00 	movsd  0x1f8(%rbp),%xmm1
 2f5ecf7:	00 
 2f5ecf8:	f2 0f 59 8d c0 0d 00 	mulsd  0xdc0(%rbp),%xmm1
 2f5ecff:	00 
 2f5ed00:	f2 42 0f 11 8c e4 80 	movsd  %xmm1,0x480(%rsp,%r12,8)
 2f5ed07:	04 00 00 
 2f5ed0a:	49 ff c4             	inc    %r12
 2f5ed0d:	44 0f b6 b5 80 00 00 	movzbl 0x80(%rbp),%r14d
 2f5ed14:	00 
 2f5ed15:	4e 8d 3c 33          	lea    (%rbx,%r14,1),%r15
 2f5ed19:	48 89 ef             	mov    %rbp,%rdi
 2f5ed1c:	e8 5f 30 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5ed21:	48 8b 7c 24 48       	mov    0x48(%rsp),%rdi
 2f5ed26:	e8 55 30 01 00       	call   2f71d80 <<standard::envelope::Envelope>::update_sample>
 2f5ed2b:	4c 39 64 24 20       	cmp    %r12,0x20(%rsp)
 2f5ed30:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f5ed37:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5ed3b:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5ed40:	f2 44 0f 10 2d bf 77 	movsd  -0x2f58841(%rip),%xmm13        # 6508 <__abi_tag+0x620c>
 2f5ed47:	0a fd 
 2f5ed49:	0f 84 81 00 00 00    	je     2f5edd0 <<standard::voice::Voice>::generate_pipeline_samples+0x460>
 2f5ed4f:	4c 89 fb             	mov    %r15,%rbx
 2f5ed52:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5ed56:	48 83 7d 00 00       	cmpq   $0x0,0x0(%rbp)
 2f5ed5b:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f5ed5f:	74 21                	je     2f5ed82 <<standard::voice::Voice>::generate_pipeline_samples+0x412>
 2f5ed61:	80 bd 82 00 00 00 00 	cmpb   $0x0,0x82(%rbp)
 2f5ed68:	75 5b                	jne    2f5edc5 <<standard::voice::Voice>::generate_pipeline_samples+0x455>
 2f5ed6a:	48 83 7d 68 00       	cmpq   $0x0,0x68(%rbp)
 2f5ed6f:	75 0c                	jne    2f5ed7d <<standard::voice::Voice>::generate_pipeline_samples+0x40d>
 2f5ed71:	48 89 ef             	mov    %rbp,%rdi
 2f5ed74:	e8 b7 2a 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5ed79:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5ed7d:	f3 0f 7e 45 50       	movq   0x50(%rbp),%xmm0
 2f5ed82:	66 42 0f d6 84 e4 80 	movq   %xmm0,0x380(%rsp,%r12,8)
 2f5ed89:	03 00 00 
 2f5ed8c:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
 2f5ed91:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f5ed95:	0f 84 5d ff ff ff    	je     2f5ecf8 <<standard::voice::Voice>::generate_pipeline_samples+0x388>
 2f5ed9b:	80 bd 2a 02 00 00 00 	cmpb   $0x0,0x22a(%rbp)
 2f5eda2:	0f 85 37 ff ff ff    	jne    2f5ecdf <<standard::voice::Voice>::generate_pipeline_samples+0x36f>
 2f5eda8:	48 83 bd 10 02 00 00 	cmpq   $0x0,0x210(%rbp)
 2f5edaf:	00 
 2f5edb0:	0f 85 3a ff ff ff    	jne    2f5ecf0 <<standard::voice::Voice>::generate_pipeline_samples+0x380>
 2f5edb6:	48 8b 7c 24 48       	mov    0x48(%rsp),%rdi
 2f5edbb:	e8 70 2a 01 00       	call   2f71830 <<standard::envelope::Envelope>::refresh_value>
 2f5edc0:	e9 2b ff ff ff       	jmp    2f5ecf0 <<standard::voice::Voice>::generate_pipeline_samples+0x380>
 2f5edc5:	48 89 ef             	mov    %rbp,%rdi
 2f5edc8:	e8 03 31 01 00       	call   2f71ed0 <<standard::envelope::Envelope>::apply_note_change>
 2f5edcd:	eb aa                	jmp    2f5ed79 <<standard::voice::Voice>::generate_pipeline_samples+0x409>
 2f5edcf:	90                   	nop
 2f5edd0:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
 2f5edd5:	48 c1 e0 04          	shl    $0x4,%rax
 2f5edd9:	48 89 c2             	mov    %rax,%rdx
 2f5eddc:	48 8d 70 f0          	lea    -0x10(%rax),%rsi
 2f5ede0:	89 f1                	mov    %esi,%ecx
 2f5ede2:	c1 e9 04             	shr    $0x4,%ecx
 2f5ede5:	ff c1                	inc    %ecx
 2f5ede7:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
 2f5edec:	83 e1 07             	and    $0x7,%ecx
 2f5edef:	74 1c                	je     2f5ee0d <<standard::voice::Voice>::generate_pipeline_samples+0x49d>
 2f5edf1:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
 2f5edf6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f5edfd:	00 00 00 
 2f5ee00:	66 0f 11 38          	movupd %xmm7,(%rax)
 2f5ee04:	48 83 c0 10          	add    $0x10,%rax
 2f5ee08:	48 ff c9             	dec    %rcx
 2f5ee0b:	75 f3                	jne    2f5ee00 <<standard::voice::Voice>::generate_pipeline_samples+0x490>
 2f5ee0d:	48 03 54 24 18       	add    0x18(%rsp),%rdx
 2f5ee12:	48 89 b4 24 d0 00 00 	mov    %rsi,0xd0(%rsp)
 2f5ee19:	00 
 2f5ee1a:	48 83 fe 70          	cmp    $0x70,%rsi
 2f5ee1e:	72 30                	jb     2f5ee50 <<standard::voice::Voice>::generate_pipeline_samples+0x4e0>
 2f5ee20:	66 0f 11 38          	movupd %xmm7,(%rax)
 2f5ee24:	66 0f 11 78 10       	movupd %xmm7,0x10(%rax)
 2f5ee29:	66 0f 11 78 20       	movupd %xmm7,0x20(%rax)
 2f5ee2e:	66 0f 11 78 30       	movupd %xmm7,0x30(%rax)
 2f5ee33:	66 0f 11 78 40       	movupd %xmm7,0x40(%rax)
 2f5ee38:	66 0f 11 78 50       	movupd %xmm7,0x50(%rax)
 2f5ee3d:	66 0f 11 78 60       	movupd %xmm7,0x60(%rax)
 2f5ee42:	66 0f 11 78 70       	movupd %xmm7,0x70(%rax)
 2f5ee47:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
 2f5ee4b:	48 39 d0             	cmp    %rdx,%rax
 2f5ee4e:	75 d0                	jne    2f5ee20 <<standard::voice::Voice>::generate_pipeline_samples+0x4b0>
 2f5ee50:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
 2f5ee55:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
 2f5ee5c:	00 
 2f5ee5d:	0f 10 00             	movups (%rax),%xmm0
 2f5ee60:	0f 29 84 24 80 05 00 	movaps %xmm0,0x580(%rsp)
 2f5ee67:	00 
 2f5ee68:	0f 10 00             	movups (%rax),%xmm0
 2f5ee6b:	48 8d 8c 24 90 05 00 	lea    0x590(%rsp),%rcx
 2f5ee72:	00 
 2f5ee73:	0f 11 01             	movups %xmm0,(%rcx)
 2f5ee76:	0f 10 00             	movups (%rax),%xmm0
 2f5ee79:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f5ee7d:	0f 10 00             	movups (%rax),%xmm0
 2f5ee80:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f5ee84:	0f 10 00             	movups (%rax),%xmm0
 2f5ee87:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f5ee8b:	0f 10 00             	movups (%rax),%xmm0
 2f5ee8e:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f5ee92:	0f 10 00             	movups (%rax),%xmm0
 2f5ee95:	0f 11 41 50          	movups %xmm0,0x50(%rcx)
 2f5ee99:	4c 2b 6c 24 20       	sub    0x20(%rsp),%r13
 2f5ee9e:	4c 89 ac 24 e0 00 00 	mov    %r13,0xe0(%rsp)
 2f5eea5:	00 
 2f5eea6:	48 c7 84 24 38 01 00 	movq   $0x0,0x138(%rsp)
 2f5eead:	00 00 00 00 00 
 2f5eeb2:	66 0f 10 85 e0 0c 00 	movupd 0xce0(%rbp),%xmm0
 2f5eeb9:	00 
 2f5eeba:	66 0f 11 84 24 40 01 	movupd %xmm0,0x140(%rsp)
 2f5eec1:	00 00 
 2f5eec3:	4a 8d 04 fd f8 ff ff 	lea    -0x8(,%r15,8),%rax
 2f5eeca:	ff 
 2f5eecb:	48 c1 e8 03          	shr    $0x3,%rax
 2f5eecf:	48 ff c0             	inc    %rax
 2f5eed2:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
 2f5eed9:	00 
 2f5eeda:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
 2f5eede:	48 89 84 24 f0 00 00 	mov    %rax,0xf0(%rsp)
 2f5eee5:	00 
 2f5eee6:	48 8d 04 c4          	lea    (%rsp,%rax,8),%rax
 2f5eeea:	48 05 80 02 00 00    	add    $0x280,%rax
 2f5eef0:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
 2f5eef7:	00 
 2f5eef8:	41 c1 e6 03          	shl    $0x3,%r14d
 2f5eefc:	49 8d 04 de          	lea    (%r14,%rbx,8),%rax
 2f5ef00:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
 2f5ef07:	00 
 2f5ef08:	41 ba 03 00 00 00    	mov    $0x3,%r10d
 2f5ef0e:	eb 19                	jmp    2f5ef29 <<standard::voice::Voice>::generate_pipeline_samples+0x5b9>
 2f5ef10:	4d 85 d2             	test   %r10,%r10
 2f5ef13:	48 8b ac 24 20 01 00 	mov    0x120(%rsp),%rbp
 2f5ef1a:	00 
 2f5ef1b:	4c 8b a4 24 18 01 00 	mov    0x118(%rsp),%r12
 2f5ef22:	00 
 2f5ef23:	0f 84 67 17 00 00    	je     2f60690 <<standard::voice::Voice>::generate_pipeline_samples+0x1d20>
 2f5ef29:	f2 46 0f 10 8c d5 c0 	movsd  0xcc0(%rbp,%r10,8),%xmm9
 2f5ef30:	0c 00 00 
 2f5ef33:	49 ff ca             	dec    %r10
 2f5ef36:	4c 8d 9c 24 80 05 00 	lea    0x580(%rsp),%r11
 2f5ef3d:	00 
 2f5ef3e:	4c 0f 44 9c 24 80 00 	cmove  0x80(%rsp),%r11
 2f5ef45:	00 00 
 2f5ef47:	4b 8d 04 92          	lea    (%r10,%r10,4),%rax
 2f5ef4b:	48 8b 8c 24 28 01 00 	mov    0x128(%rsp),%rcx
 2f5ef52:	00 
 2f5ef53:	4c 8d 2c c1          	lea    (%rcx,%rax,8),%r13
 2f5ef57:	66 45 0f 2e cc       	ucomisd %xmm12,%xmm9
 2f5ef5c:	4c 89 54 24 60       	mov    %r10,0x60(%rsp)
 2f5ef61:	0f 85 f9 03 00 00    	jne    2f5f360 <<standard::voice::Voice>::generate_pipeline_samples+0x9f0>
 2f5ef67:	0f 8a f3 03 00 00    	jp     2f5f360 <<standard::voice::Voice>::generate_pipeline_samples+0x9f0>
 2f5ef6d:	f2 42 0f 10 84 d4 38 	movsd  0x138(%rsp,%r10,8),%xmm0
 2f5ef74:	01 00 00 
 2f5ef77:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f5ef7c:	0f 85 de 03 00 00    	jne    2f5f360 <<standard::voice::Voice>::generate_pipeline_samples+0x9f0>
 2f5ef82:	0f 8a d8 03 00 00    	jp     2f5f360 <<standard::voice::Voice>::generate_pipeline_samples+0x9f0>
 2f5ef88:	49 83 ff 21          	cmp    $0x21,%r15
 2f5ef8c:	0f 83 b2 20 00 00    	jae    2f61044 <<standard::voice::Voice>::generate_pipeline_samples+0x26d4>
 2f5ef92:	4d 85 ff             	test   %r15,%r15
 2f5ef95:	0f 84 d5 16 00 00    	je     2f60670 <<standard::voice::Voice>::generate_pipeline_samples+0x1d00>
 2f5ef9b:	49 69 da 58 03 00 00 	imul   $0x358,%r10,%rbx
 2f5efa2:	48 03 5c 24 78       	add    0x78(%rsp),%rbx
 2f5efa7:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5efac:	0f 84 22 16 00 00    	je     2f605d4 <<standard::voice::Voice>::generate_pipeline_samples+0x1c64>
 2f5efb2:	45 31 f6             	xor    %r14d,%r14d
 2f5efb5:	eb 2e                	jmp    2f5efe5 <<standard::voice::Voice>::generate_pipeline_samples+0x675>
 2f5efb7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 2f5efbe:	00 00 
 2f5efc0:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5efc7:	4a c7 84 34 80 02 00 	movq   $0x0,0x280(%rsp,%r14,1)
 2f5efce:	00 00 00 00 00 
 2f5efd3:	49 83 c6 08          	add    $0x8,%r14
 2f5efd7:	4c 39 b4 24 30 01 00 	cmp    %r14,0x130(%rsp)
 2f5efde:	00 
 2f5efdf:	0f 84 8b 16 00 00    	je     2f60670 <<standard::voice::Voice>::generate_pipeline_samples+0x1d00>
 2f5efe5:	f2 42 0f 10 84 34 80 	movsd  0x280(%rsp,%r14,1),%xmm0
 2f5efec:	02 00 00 
 2f5efef:	f2 41 0f 11 45 10    	movsd  %xmm0,0x10(%r13)
 2f5eff5:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5effa:	74 c4                	je     2f5efc0 <<standard::voice::Voice>::generate_pipeline_samples+0x650>
 2f5effc:	41 0f b6 45 24       	movzbl 0x24(%r13),%eax
 2f5f001:	85 c0                	test   %eax,%eax
 2f5f003:	0f 84 56 01 00 00    	je     2f5f15f <<standard::voice::Voice>::generate_pipeline_samples+0x7ef>
 2f5f009:	83 f8 04             	cmp    $0x4,%eax
 2f5f00c:	0f 85 6d 01 00 00    	jne    2f5f17f <<standard::voice::Voice>::generate_pipeline_samples+0x80f>
 2f5f012:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f019:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f020:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f024:	0f 83 f2 1f 00 00    	jae    2f6101c <<standard::voice::Voice>::generate_pipeline_samples+0x26ac>
 2f5f02a:	48 85 f6             	test   %rsi,%rsi
 2f5f02d:	0f 84 7d 01 00 00    	je     2f5f1b0 <<standard::voice::Voice>::generate_pipeline_samples+0x840>
 2f5f033:	48 8b 83 a8 02 00 00 	mov    0x2a8(%rbx),%rax
 2f5f03a:	48 8b 8b b0 02 00 00 	mov    0x2b0(%rbx),%rcx
 2f5f041:	49 89 c8             	mov    %rcx,%r8
 2f5f044:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f048:	48 8b 93 b8 02 00 00 	mov    0x2b8(%rbx),%rdx
 2f5f04f:	48 31 c2             	xor    %rax,%rdx
 2f5f052:	48 89 d7             	mov    %rdx,%rdi
 2f5f055:	48 31 cf             	xor    %rcx,%rdi
 2f5f058:	48 33 8b c0 02 00 00 	xor    0x2c0(%rbx),%rcx
 2f5f05f:	48 31 c8             	xor    %rcx,%rax
 2f5f062:	4c 31 c2             	xor    %r8,%rdx
 2f5f065:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f069:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f06d:	0f 84 be 00 00 00    	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f073:	49 89 f8             	mov    %rdi,%r8
 2f5f076:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f07a:	48 31 c2             	xor    %rax,%rdx
 2f5f07d:	48 31 f9             	xor    %rdi,%rcx
 2f5f080:	48 31 d7             	xor    %rdx,%rdi
 2f5f083:	48 31 c8             	xor    %rcx,%rax
 2f5f086:	4c 31 c2             	xor    %r8,%rdx
 2f5f089:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f08d:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f091:	0f 84 9a 00 00 00    	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f097:	49 89 f8             	mov    %rdi,%r8
 2f5f09a:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f09e:	48 31 c2             	xor    %rax,%rdx
 2f5f0a1:	48 31 f9             	xor    %rdi,%rcx
 2f5f0a4:	48 31 d7             	xor    %rdx,%rdi
 2f5f0a7:	48 31 c8             	xor    %rcx,%rax
 2f5f0aa:	4c 31 c2             	xor    %r8,%rdx
 2f5f0ad:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f0b1:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f0b5:	74 7a                	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f0b7:	49 89 f8             	mov    %rdi,%r8
 2f5f0ba:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f0be:	48 31 c2             	xor    %rax,%rdx
 2f5f0c1:	48 31 f9             	xor    %rdi,%rcx
 2f5f0c4:	48 31 d7             	xor    %rdx,%rdi
 2f5f0c7:	48 31 c8             	xor    %rcx,%rax
 2f5f0ca:	4c 31 c2             	xor    %r8,%rdx
 2f5f0cd:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f0d1:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f0d5:	74 5a                	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f0d7:	49 89 f8             	mov    %rdi,%r8
 2f5f0da:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f0de:	48 31 c2             	xor    %rax,%rdx
 2f5f0e1:	48 31 f9             	xor    %rdi,%rcx
 2f5f0e4:	48 31 d7             	xor    %rdx,%rdi
 2f5f0e7:	48 31 c8             	xor    %rcx,%rax
 2f5f0ea:	4c 31 c2             	xor    %r8,%rdx
 2f5f0ed:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f0f1:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f0f5:	74 3a                	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f0f7:	49 89 f8             	mov    %rdi,%r8
 2f5f0fa:	49 c1 e0 11          	shl    $0x11,%r8
 2f5f0fe:	48 31 c2             	xor    %rax,%rdx
 2f5f101:	48 31 f9             	xor    %rdi,%rcx
 2f5f104:	48 31 d7             	xor    %rdx,%rdi
 2f5f107:	48 31 c8             	xor    %rcx,%rax
 2f5f10a:	4c 31 c2             	xor    %r8,%rdx
 2f5f10d:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f111:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f115:	74 1a                	je     2f5f131 <<standard::voice::Voice>::generate_pipeline_samples+0x7c1>
 2f5f117:	48 89 fe             	mov    %rdi,%rsi
 2f5f11a:	48 c1 e6 11          	shl    $0x11,%rsi
 2f5f11e:	48 31 c2             	xor    %rax,%rdx
 2f5f121:	48 31 f9             	xor    %rdi,%rcx
 2f5f124:	48 31 d7             	xor    %rdx,%rdi
 2f5f127:	48 31 c8             	xor    %rcx,%rax
 2f5f12a:	48 31 f2             	xor    %rsi,%rdx
 2f5f12d:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f5f131:	48 89 83 a8 02 00 00 	mov    %rax,0x2a8(%rbx)
 2f5f138:	48 89 8b c0 02 00 00 	mov    %rcx,0x2c0(%rbx)
 2f5f13f:	48 89 bb b0 02 00 00 	mov    %rdi,0x2b0(%rbx)
 2f5f146:	48 89 93 b8 02 00 00 	mov    %rdx,0x2b8(%rbx)
 2f5f14d:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f154:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f158:	72 67                	jb     2f5f1c1 <<standard::voice::Voice>::generate_pipeline_samples+0x851>
 2f5f15a:	e9 95 1e 00 00       	jmp    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5f15f:	41 80 7d 26 00       	cmpb   $0x0,0x26(%r13)
 2f5f164:	0f 84 ce 01 00 00    	je     2f5f338 <<standard::voice::Voice>::generate_pipeline_samples+0x9c8>
 2f5f16a:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f171:	00 
 2f5f172:	48 89 de             	mov    %rbx,%rsi
 2f5f175:	4c 89 ea             	mov    %r13,%rdx
 2f5f178:	e8 d3 b2 00 00       	call   2f6a450 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f5f17d:	eb 13                	jmp    2f5f192 <<standard::voice::Voice>::generate_pipeline_samples+0x822>
 2f5f17f:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f186:	00 
 2f5f187:	48 89 de             	mov    %rbx,%rsi
 2f5f18a:	4c 89 ea             	mov    %r13,%rdx
 2f5f18d:	e8 2e c2 00 00       	call   2f6b3c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f5f192:	4c 8b 54 24 60       	mov    0x60(%rsp),%r10
 2f5f197:	f2 44 0f 10 2d 68 73 	movsd  -0x2f58c98(%rip),%xmm13        # 6508 <__abi_tag+0x620c>
 2f5f19e:	0a fd 
 2f5f1a0:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5f1a5:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5f1a9:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f5f1b0:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f1b7:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f1bb:	0f 83 33 1e 00 00    	jae    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5f1c1:	48 85 f6             	test   %rsi,%rsi
 2f5f1c4:	0f 84 fd fd ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f1ca:	f2 0f 10 83 d8 01 00 	movsd  0x1d8(%rbx),%xmm0
 2f5f1d1:	00 
 2f5f1d2:	f2 0f 58 83 18 03 00 	addsd  0x318(%rbx),%xmm0
 2f5f1d9:	00 
 2f5f1da:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f1df:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f1e4:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f1e9:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f1ed:	f2 0f 11 83 d8 01 00 	movsd  %xmm0,0x1d8(%rbx)
 2f5f1f4:	00 
 2f5f1f5:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f1f9:	0f 84 c8 fd ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f1ff:	f2 0f 10 83 e0 01 00 	movsd  0x1e0(%rbx),%xmm0
 2f5f206:	00 
 2f5f207:	f2 0f 58 83 20 03 00 	addsd  0x320(%rbx),%xmm0
 2f5f20e:	00 
 2f5f20f:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f214:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f219:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f21e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f222:	f2 0f 11 83 e0 01 00 	movsd  %xmm0,0x1e0(%rbx)
 2f5f229:	00 
 2f5f22a:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f22e:	0f 84 93 fd ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f234:	f2 0f 10 83 e8 01 00 	movsd  0x1e8(%rbx),%xmm0
 2f5f23b:	00 
 2f5f23c:	f2 0f 58 83 28 03 00 	addsd  0x328(%rbx),%xmm0
 2f5f243:	00 
 2f5f244:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f249:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f24e:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f253:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f257:	f2 0f 11 83 e8 01 00 	movsd  %xmm0,0x1e8(%rbx)
 2f5f25e:	00 
 2f5f25f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f263:	0f 84 5e fd ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f269:	f2 0f 10 83 f0 01 00 	movsd  0x1f0(%rbx),%xmm0
 2f5f270:	00 
 2f5f271:	f2 0f 58 83 30 03 00 	addsd  0x330(%rbx),%xmm0
 2f5f278:	00 
 2f5f279:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f27e:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f283:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f288:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f28c:	f2 0f 11 83 f0 01 00 	movsd  %xmm0,0x1f0(%rbx)
 2f5f293:	00 
 2f5f294:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f298:	0f 84 29 fd ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f29e:	f2 0f 10 83 f8 01 00 	movsd  0x1f8(%rbx),%xmm0
 2f5f2a5:	00 
 2f5f2a6:	f2 0f 58 83 38 03 00 	addsd  0x338(%rbx),%xmm0
 2f5f2ad:	00 
 2f5f2ae:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f2b3:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f2b8:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f2bd:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f2c1:	f2 0f 11 83 f8 01 00 	movsd  %xmm0,0x1f8(%rbx)
 2f5f2c8:	00 
 2f5f2c9:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f2cd:	0f 84 f4 fc ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f2d3:	f2 0f 10 83 00 02 00 	movsd  0x200(%rbx),%xmm0
 2f5f2da:	00 
 2f5f2db:	f2 0f 58 83 40 03 00 	addsd  0x340(%rbx),%xmm0
 2f5f2e2:	00 
 2f5f2e3:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f2e8:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f2ed:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f2f2:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f2f6:	f2 0f 11 83 00 02 00 	movsd  %xmm0,0x200(%rbx)
 2f5f2fd:	00 
 2f5f2fe:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f302:	0f 84 bf fc ff ff    	je     2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f308:	f2 0f 10 83 08 02 00 	movsd  0x208(%rbx),%xmm0
 2f5f30f:	00 
 2f5f310:	f2 0f 58 83 48 03 00 	addsd  0x348(%rbx),%xmm0
 2f5f317:	00 
 2f5f318:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5f31d:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5f322:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5f327:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5f32b:	f2 0f 11 83 08 02 00 	movsd  %xmm0,0x208(%rbx)
 2f5f332:	00 
 2f5f333:	e9 8f fc ff ff       	jmp    2f5efc7 <<standard::voice::Voice>::generate_pipeline_samples+0x657>
 2f5f338:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f5f33f:	48 8b b3 80 02 00 00 	mov    0x280(%rbx),%rsi
 2f5f346:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f34a:	0f 82 71 fe ff ff    	jb     2f5f1c1 <<standard::voice::Voice>::generate_pipeline_samples+0x851>
 2f5f350:	e9 9f 1c 00 00       	jmp    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5f355:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f5f35c:	00 00 00 00 
 2f5f360:	4d 85 ff             	test   %r15,%r15
 2f5f363:	0f 84 07 13 00 00    	je     2f60670 <<standard::voice::Voice>::generate_pipeline_samples+0x1d00>
 2f5f369:	49 69 ea 58 03 00 00 	imul   $0x358,%r10,%rbp
 2f5f370:	48 03 6c 24 78       	add    0x78(%rsp),%rbp
 2f5f375:	4d 85 d2             	test   %r10,%r10
 2f5f378:	4c 8d 84 24 80 05 00 	lea    0x580(%rsp),%r8
 2f5f37f:	00 
 2f5f380:	4c 0f 44 84 24 80 00 	cmove  0x80(%rsp),%r8
 2f5f387:	00 00 
 2f5f389:	4d 89 c4             	mov    %r8,%r12
 2f5f38c:	4d 29 dc             	sub    %r11,%r12
 2f5f38f:	49 83 c4 70          	add    $0x70,%r12
 2f5f393:	49 c1 ec 04          	shr    $0x4,%r12
 2f5f397:	66 45 0f 28 d1       	movapd %xmm9,%xmm10
 2f5f39c:	66 45 0f 14 d1       	unpcklpd %xmm9,%xmm10
 2f5f3a1:	4c 8b 74 24 18       	mov    0x18(%rsp),%r14
 2f5f3a6:	31 db                	xor    %ebx,%ebx
 2f5f3a8:	66 44 0f 29 4c 24 50 	movapd %xmm9,0x50(%rsp)
 2f5f3af:	4c 89 9c 24 88 00 00 	mov    %r11,0x88(%rsp)
 2f5f3b6:	00 
 2f5f3b7:	4c 89 44 24 40       	mov    %r8,0x40(%rsp)
 2f5f3bc:	66 44 0f 29 54 24 30 	movapd %xmm10,0x30(%rsp)
 2f5f3c3:	eb 3d                	jmp    2f5f402 <<standard::voice::Voice>::generate_pipeline_samples+0xa92>
 2f5f3c5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f5f3cc:	00 00 00 00 
 2f5f3d0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5f3d4:	48 3b 5c 24 20       	cmp    0x20(%rsp),%rbx
 2f5f3d9:	0f 83 a7 1c 00 00    	jae    2f61086 <<standard::voice::Voice>::generate_pipeline_samples+0x2716>
 2f5f3df:	66 41 0f 59 c2       	mulpd  %xmm10,%xmm0
 2f5f3e4:	66 41 0f 10 0e       	movupd (%r14),%xmm1
 2f5f3e9:	66 0f 58 c8          	addpd  %xmm0,%xmm1
 2f5f3ed:	66 41 0f 11 0e       	movupd %xmm1,(%r14)
 2f5f3f2:	48 ff c3             	inc    %rbx
 2f5f3f5:	49 83 c6 10          	add    $0x10,%r14
 2f5f3f9:	49 39 df             	cmp    %rbx,%r15
 2f5f3fc:	0f 84 6e 12 00 00    	je     2f60670 <<standard::voice::Voice>::generate_pipeline_samples+0x1d00>
 2f5f402:	48 83 fb 20          	cmp    $0x20,%rbx
 2f5f406:	0f 84 63 1c 00 00    	je     2f6106f <<standard::voice::Voice>::generate_pipeline_samples+0x26ff>
 2f5f40c:	f2 0f 10 ac dc 80 02 	movsd  0x280(%rsp,%rbx,8),%xmm5
 2f5f413:	00 00 
 2f5f415:	f2 41 0f 11 6d 10    	movsd  %xmm5,0x10(%r13)
 2f5f41b:	41 80 7d 27 00       	cmpb   $0x0,0x27(%r13)
 2f5f420:	0f 84 0a 03 00 00    	je     2f5f730 <<standard::voice::Voice>::generate_pipeline_samples+0xdc0>
 2f5f426:	41 0f b6 45 24       	movzbl 0x24(%r13),%eax
 2f5f42b:	85 c0                	test   %eax,%eax
 2f5f42d:	0f 84 2d 03 00 00    	je     2f5f760 <<standard::voice::Voice>::generate_pipeline_samples+0xdf0>
 2f5f433:	83 f8 04             	cmp    $0x4,%eax
 2f5f436:	0f 85 40 03 00 00    	jne    2f5f77c <<standard::voice::Voice>::generate_pipeline_samples+0xe0c>
 2f5f43c:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f443:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f44a:	66 0f 29 bc 24 b0 00 	movapd %xmm7,0xb0(%rsp)
 2f5f451:	00 00 
 2f5f453:	66 0f 29 bc 24 a0 00 	movapd %xmm7,0xa0(%rsp)
 2f5f45a:	00 00 
 2f5f45c:	66 0f 29 bc 24 90 00 	movapd %xmm7,0x90(%rsp)
 2f5f463:	00 00 
 2f5f465:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
 2f5f46c:	00 00 00 00 00 
 2f5f471:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f475:	0f 83 a1 1b 00 00    	jae    2f6101c <<standard::voice::Voice>::generate_pipeline_samples+0x26ac>
 2f5f47b:	48 85 f6             	test   %rsi,%rsi
 2f5f47e:	f2 0f 10 0d 8a 70 0a 	movsd  -0x2f58f76(%rip),%xmm1        # 6510 <__abi_tag+0x6214>
 2f5f485:	fd 
 2f5f486:	f2 0f 10 15 aa 6f 0a 	movsd  -0x2f59056(%rip),%xmm2        # 6438 <__abi_tag+0x613c>
 2f5f48d:	fd 
 2f5f48e:	0f 84 2e 02 00 00    	je     2f5f6c2 <<standard::voice::Voice>::generate_pipeline_samples+0xd52>
 2f5f494:	48 8b 8d a8 02 00 00 	mov    0x2a8(%rbp),%rcx
 2f5f49b:	48 8b 85 b0 02 00 00 	mov    0x2b0(%rbp),%rax
 2f5f4a2:	48 8b 95 c0 02 00 00 	mov    0x2c0(%rbp),%rdx
 2f5f4a9:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f4ad:	49 89 c1             	mov    %rax,%r9
 2f5f4b0:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f4b4:	48 8b bd b8 02 00 00 	mov    0x2b8(%rbp),%rdi
 2f5f4bb:	48 31 cf             	xor    %rcx,%rdi
 2f5f4be:	48 31 c2             	xor    %rax,%rdx
 2f5f4c1:	48 31 f8             	xor    %rdi,%rax
 2f5f4c4:	48 31 d1             	xor    %rdx,%rcx
 2f5f4c7:	4c 31 cf             	xor    %r9,%rdi
 2f5f4ca:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f4ce:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f4d2:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f4d5:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f4da:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f4de:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f4e2:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f4e6:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f5f4ed:	00 00 
 2f5f4ef:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f4f3:	0f 84 a8 01 00 00    	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f4f9:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f4fd:	49 89 c1             	mov    %rax,%r9
 2f5f500:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f504:	48 31 cf             	xor    %rcx,%rdi
 2f5f507:	48 31 c2             	xor    %rax,%rdx
 2f5f50a:	48 31 f8             	xor    %rdi,%rax
 2f5f50d:	48 31 d1             	xor    %rdx,%rcx
 2f5f510:	4c 31 cf             	xor    %r9,%rdi
 2f5f513:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f517:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f51b:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f51e:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f523:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f527:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f52b:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f52f:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f5f536:	00 00 
 2f5f538:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5f53c:	0f 84 5f 01 00 00    	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f542:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f546:	49 89 c1             	mov    %rax,%r9
 2f5f549:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f54d:	48 31 cf             	xor    %rcx,%rdi
 2f5f550:	48 31 c2             	xor    %rax,%rdx
 2f5f553:	48 31 f8             	xor    %rdi,%rax
 2f5f556:	48 31 d1             	xor    %rdx,%rcx
 2f5f559:	4c 31 cf             	xor    %r9,%rdi
 2f5f55c:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f560:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f564:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f567:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f56c:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f570:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f574:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f578:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f5f57f:	00 00 
 2f5f581:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5f585:	0f 84 16 01 00 00    	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f58b:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f58f:	49 89 c1             	mov    %rax,%r9
 2f5f592:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f596:	48 31 cf             	xor    %rcx,%rdi
 2f5f599:	48 31 c2             	xor    %rax,%rdx
 2f5f59c:	48 31 f8             	xor    %rdi,%rax
 2f5f59f:	48 31 d1             	xor    %rdx,%rcx
 2f5f5a2:	4c 31 cf             	xor    %r9,%rdi
 2f5f5a5:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f5a9:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f5ad:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f5b0:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f5b5:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f5b9:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f5bd:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f5c1:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f5f5c8:	00 00 
 2f5f5ca:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5f5ce:	0f 84 cd 00 00 00    	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f5d4:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f5d8:	49 89 c1             	mov    %rax,%r9
 2f5f5db:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f5df:	48 31 cf             	xor    %rcx,%rdi
 2f5f5e2:	48 31 c2             	xor    %rax,%rdx
 2f5f5e5:	48 31 f8             	xor    %rdi,%rax
 2f5f5e8:	48 31 d1             	xor    %rdx,%rcx
 2f5f5eb:	4c 31 cf             	xor    %r9,%rdi
 2f5f5ee:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f5f2:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f5f6:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f5f9:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f5fe:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f602:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f606:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f60a:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f5f611:	00 00 
 2f5f613:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5f617:	0f 84 84 00 00 00    	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f61d:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f621:	49 89 c1             	mov    %rax,%r9
 2f5f624:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f628:	48 31 cf             	xor    %rcx,%rdi
 2f5f62b:	48 31 c2             	xor    %rax,%rdx
 2f5f62e:	48 31 f8             	xor    %rdi,%rax
 2f5f631:	48 31 d1             	xor    %rdx,%rcx
 2f5f634:	4c 31 cf             	xor    %r9,%rdi
 2f5f637:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f63b:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f63f:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f642:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f647:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f64b:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f64f:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f653:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
 2f5f65a:	00 00 
 2f5f65c:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5f660:	74 3f                	je     2f5f6a1 <<standard::voice::Voice>::generate_pipeline_samples+0xd31>
 2f5f662:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f5f666:	49 89 c1             	mov    %rax,%r9
 2f5f669:	49 c1 e1 11          	shl    $0x11,%r9
 2f5f66d:	48 31 cf             	xor    %rcx,%rdi
 2f5f670:	48 31 c2             	xor    %rax,%rdx
 2f5f673:	48 31 f8             	xor    %rdi,%rax
 2f5f676:	48 31 d1             	xor    %rdx,%rcx
 2f5f679:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5f67d:	4c 31 cf             	xor    %r9,%rdi
 2f5f680:	49 c1 e8 0b          	shr    $0xb,%r8
 2f5f684:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f687:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f5f68c:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f5f690:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f5f694:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f5f698:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
 2f5f69f:	00 00 
 2f5f6a1:	48 89 8d a8 02 00 00 	mov    %rcx,0x2a8(%rbp)
 2f5f6a8:	48 89 95 c0 02 00 00 	mov    %rdx,0x2c0(%rbp)
 2f5f6af:	48 89 85 b0 02 00 00 	mov    %rax,0x2b0(%rbp)
 2f5f6b6:	48 89 bd b8 02 00 00 	mov    %rdi,0x2b8(%rbp)
 2f5f6bd:	4c 8b 44 24 40       	mov    0x40(%rsp),%r8
 2f5f6c2:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
 2f5f6c9:	00 
 2f5f6ca:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
 2f5f6d1:	00 
 2f5f6d2:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
 2f5f6d9:	00 00 
 2f5f6db:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
 2f5f6e2:	00 00 
 2f5f6e4:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
 2f5f6eb:	00 00 
 2f5f6ed:	66 0f 29 94 24 70 01 	movapd %xmm2,0x170(%rsp)
 2f5f6f4:	00 00 
 2f5f6f6:	66 0f 29 8c 24 60 01 	movapd %xmm1,0x160(%rsp)
 2f5f6fd:	00 00 
 2f5f6ff:	66 0f 29 84 24 50 01 	movapd %xmm0,0x150(%rsp)
 2f5f706:	00 00 
 2f5f708:	48 89 b4 24 88 01 00 	mov    %rsi,0x188(%rsp)
 2f5f70f:	00 
 2f5f710:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f717:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f71b:	0f 82 3f 07 00 00    	jb     2f5fe60 <<standard::voice::Voice>::generate_pipeline_samples+0x14f0>
 2f5f721:	e9 ce 18 00 00       	jmp    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5f726:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f5f72d:	00 00 00 
 2f5f730:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f737:	66 0f 29 bc 24 80 01 	movapd %xmm7,0x180(%rsp)
 2f5f73e:	00 00 
 2f5f740:	66 0f 29 bc 24 70 01 	movapd %xmm7,0x170(%rsp)
 2f5f747:	00 00 
 2f5f749:	66 0f 29 bc 24 60 01 	movapd %xmm7,0x160(%rsp)
 2f5f750:	00 00 
 2f5f752:	66 0f 29 bc 24 50 01 	movapd %xmm7,0x150(%rsp)
 2f5f759:	00 00 
 2f5f75b:	e9 80 08 00 00       	jmp    2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5f760:	41 80 7d 26 00       	cmpb   $0x0,0x26(%r13)
 2f5f765:	74 6e                	je     2f5f7d5 <<standard::voice::Voice>::generate_pipeline_samples+0xe65>
 2f5f767:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f76e:	00 
 2f5f76f:	48 89 ee             	mov    %rbp,%rsi
 2f5f772:	4c 89 ea             	mov    %r13,%rdx
 2f5f775:	e8 e6 af 00 00       	call   2f6a760 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f5f77a:	eb 13                	jmp    2f5f78f <<standard::voice::Voice>::generate_pipeline_samples+0xe1f>
 2f5f77c:	48 8d bc 24 50 01 00 	lea    0x150(%rsp),%rdi
 2f5f783:	00 
 2f5f784:	48 89 ee             	mov    %rbp,%rsi
 2f5f787:	4c 89 ea             	mov    %r13,%rdx
 2f5f78a:	e8 71 bc 00 00       	call   2f6b400 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f5f78f:	66 44 0f 28 54 24 30 	movapd 0x30(%rsp),%xmm10
 2f5f796:	4c 8b 44 24 40       	mov    0x40(%rsp),%r8
 2f5f79b:	4c 8b 9c 24 88 00 00 	mov    0x88(%rsp),%r11
 2f5f7a2:	00 
 2f5f7a3:	66 44 0f 28 4c 24 50 	movapd 0x50(%rsp),%xmm9
 2f5f7aa:	4c 8b 54 24 60       	mov    0x60(%rsp),%r10
 2f5f7af:	f2 44 0f 10 2d 50 6d 	movsd  -0x2f592b0(%rip),%xmm13        # 6508 <__abi_tag+0x620c>
 2f5f7b6:	0a fd 
 2f5f7b8:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f5f7bf:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f7c6:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f7ca:	0f 82 90 06 00 00    	jb     2f5fe60 <<standard::voice::Voice>::generate_pipeline_samples+0x14f0>
 2f5f7d0:	e9 1f 18 00 00       	jmp    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5f7d5:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5f7dc:	66 0f e6 c5          	cvttpd2dq %xmm5,%xmm0
 2f5f7e0:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f5f7e4:	c6 85 50 03 00 00 00 	movb   $0x0,0x350(%rbp)
 2f5f7eb:	f2 0f 5c e8          	subsd  %xmm0,%xmm5
 2f5f7ef:	66 41 0f 2e ec       	ucomisd %xmm12,%xmm5
 2f5f7f4:	0f 85 ec 00 00 00    	jne    2f5f8e6 <<standard::voice::Voice>::generate_pipeline_samples+0xf76>
 2f5f7fa:	0f 8a e6 00 00 00    	jp     2f5f8e6 <<standard::voice::Voice>::generate_pipeline_samples+0xf76>
 2f5f800:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f804:	f2 0f 10 3d 44 6c 0a 	movsd  -0x2f593bc(%rip),%xmm7        # 6450 <__abi_tag+0x6154>
 2f5f80b:	fd 
 2f5f80c:	0f 83 1e 18 00 00    	jae    2f61030 <<standard::voice::Voice>::generate_pipeline_samples+0x26c0>
 2f5f812:	48 85 f6             	test   %rsi,%rsi
 2f5f815:	0f 84 0c 05 00 00    	je     2f5fd27 <<standard::voice::Voice>::generate_pipeline_samples+0x13b7>
 2f5f81b:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5f822:	00 
 2f5f823:	f2 0f 59 c7          	mulsd  %xmm7,%xmm0
 2f5f827:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5f82b:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f5f82f:	f2 44 0f 10 35 30 6c 	movsd  -0x2f593d0(%rip),%xmm14        # 6468 <__abi_tag+0x616c>
 2f5f836:	0a fd 
 2f5f838:	66 41 0f 28 d6       	movapd %xmm14,%xmm2
 2f5f83d:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f5f841:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5f846:	89 c1                	mov    %eax,%ecx
 2f5f848:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5f84b:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5f850:	89 c1                	mov    %eax,%ecx
 2f5f852:	83 e1 01             	and    $0x1,%ecx
 2f5f855:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5f858:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5f85c:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f5f860:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f5f864:	66 44 0f 28 15 83 6e 	movapd -0x2f5917d(%rip),%xmm10        # 66f0 <__abi_tag+0x63f4>
 2f5f86b:	0a fd 
 2f5f86d:	66 41 0f 54 d2       	andpd  %xmm10,%xmm2
 2f5f872:	f2 44 0f 10 05 e5 6d 	movsd  -0x2f5921b(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5f879:	0a fd 
 2f5f87b:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f5f880:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5f884:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5f88a:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5f88f:	0f 43 ca             	cmovae %edx,%ecx
 2f5f892:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5f896:	48 8d 3d 7b a2 83 ff 	lea    -0x7c5d85(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5f89d:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5f8a2:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5f8a8:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5f8ac:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5f8b0:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5f8b4:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5f8b8:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5f8bc:	83 e0 02             	and    $0x2,%eax
 2f5f8bf:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5f8c2:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5f8c6:	66 41 0f 28 c5       	movapd %xmm13,%xmm0
 2f5f8cb:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5f8cf:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5f8d3:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f8d7:	0f 85 6b 04 00 00    	jne    2f5fd48 <<standard::voice::Voice>::generate_pipeline_samples+0x13d8>
 2f5f8dd:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5f8e1:	e9 fd 04 00 00       	jmp    2f5fde3 <<standard::voice::Voice>::generate_pipeline_samples+0x1473>
 2f5f8e6:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5f8ea:	f2 44 0f 10 3d 5d 6b 	movsd  -0x2f594a3(%rip),%xmm15        # 6450 <__abi_tag+0x6154>
 2f5f8f1:	0a fd 
 2f5f8f3:	0f 83 62 17 00 00    	jae    2f6105b <<standard::voice::Voice>::generate_pipeline_samples+0x26eb>
 2f5f8f9:	48 85 f6             	test   %rsi,%rsi
 2f5f8fc:	0f 84 25 04 00 00    	je     2f5fd27 <<standard::voice::Voice>::generate_pipeline_samples+0x13b7>
 2f5f902:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5f909:	00 
 2f5f90a:	f2 0f 58 c5          	addsd  %xmm5,%xmm0
 2f5f90e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5f912:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f5f916:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
 2f5f91b:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5f920:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f5f924:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f5f929:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f5f92e:	66 41 0f 54 d5       	andpd  %xmm13,%xmm2
 2f5f933:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f5f937:	f2 41 0f 59 df       	mulsd  %xmm15,%xmm3
 2f5f93c:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5f940:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
 2f5f944:	f2 0f 10 3d 1c 6b 0a 	movsd  -0x2f594e4(%rip),%xmm7        # 6468 <__abi_tag+0x616c>
 2f5f94b:	fd 
 2f5f94c:	66 0f 28 d7          	movapd %xmm7,%xmm2
 2f5f950:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f5f954:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f5f959:	89 c1                	mov    %eax,%ecx
 2f5f95b:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5f95e:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f5f963:	89 c1                	mov    %eax,%ecx
 2f5f965:	83 e1 01             	and    $0x1,%ecx
 2f5f968:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5f96b:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f5f96f:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f5f973:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5f977:	66 44 0f 28 35 70 6d 	movapd -0x2f59290(%rip),%xmm14        # 66f0 <__abi_tag+0x63f4>
 2f5f97e:	0a fd 
 2f5f980:	66 41 0f 54 d6       	andpd  %xmm14,%xmm2
 2f5f985:	f2 44 0f 10 05 d2 6c 	movsd  -0x2f5932e(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f5f98c:	0a fd 
 2f5f98e:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f5f993:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f5f997:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5f99d:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f5f9a2:	0f 43 ca             	cmovae %edx,%ecx
 2f5f9a5:	48 8d 3d 6c a1 83 ff 	lea    -0x7c5e94(%rip),%rdi        # 2799b18 <standard::oscillator::tables::SINE>
 2f5f9ac:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f5f9b1:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f5f9b7:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f5f9bb:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5f9bf:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f5f9c3:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f5f9c7:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f5f9cb:	83 e0 02             	and    $0x2,%eax
 2f5f9ce:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5f9d1:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f5f9d5:	66 41 0f 28 c5       	movapd %xmm13,%xmm0
 2f5f9da:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f5f9de:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f5f9e2:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5f9e6:	0f 84 43 03 00 00    	je     2f5fd2f <<standard::voice::Voice>::generate_pipeline_samples+0x13bf>
 2f5f9ec:	f2 0f 10 8d e0 01 00 	movsd  0x1e0(%rbp),%xmm1
 2f5f9f3:	00 
 2f5f9f4:	f2 0f 58 cd          	addsd  %xmm5,%xmm1
 2f5f9f8:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5f9fc:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f5fa00:	f2 0f c2 e2 01       	cmpltsd %xmm2,%xmm4
 2f5fa05:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f5fa0a:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f5fa0e:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f5fa13:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
 2f5fa18:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f5fa1d:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
 2f5fa21:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f5fa26:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fa2a:	f2 0f 5f cc          	maxsd  %xmm4,%xmm1
 2f5fa2e:	66 0f 28 df          	movapd %xmm7,%xmm3
 2f5fa32:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
 2f5fa36:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5fa3b:	89 c1                	mov    %eax,%ecx
 2f5fa3d:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fa40:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5fa45:	89 c1                	mov    %eax,%ecx
 2f5fa47:	83 e1 01             	and    $0x1,%ecx
 2f5fa4a:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5fa4d:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f5fa51:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f5fa55:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fa59:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f5fa5e:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5fa63:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5fa67:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fa6d:	0f 43 ca             	cmovae %edx,%ecx
 2f5fa70:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5fa75:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5fa7b:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5fa7f:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f5fa83:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f5fa87:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5fa8b:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fa8f:	83 e0 02             	and    $0x2,%eax
 2f5fa92:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fa95:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5fa99:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5fa9e:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5faa2:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5faa6:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5faaa:	0f 84 83 02 00 00    	je     2f5fd33 <<standard::voice::Voice>::generate_pipeline_samples+0x13c3>
 2f5fab0:	f2 0f 10 95 e8 01 00 	movsd  0x1e8(%rbp),%xmm2
 2f5fab7:	00 
 2f5fab8:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
 2f5fabc:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fac0:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f5fac4:	f2 0f c2 f3 01       	cmpltsd %xmm3,%xmm6
 2f5fac9:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f5face:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f5fad2:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f5fad7:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f5fadc:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f5fae1:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f5fae5:	f2 41 0f 59 f7       	mulsd  %xmm15,%xmm6
 2f5faea:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5faee:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f5faf2:	66 0f 28 e7          	movapd %xmm7,%xmm4
 2f5faf6:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
 2f5fafa:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f5faff:	89 c1                	mov    %eax,%ecx
 2f5fb01:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fb04:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f5fb09:	89 c1                	mov    %eax,%ecx
 2f5fb0b:	83 e1 01             	and    $0x1,%ecx
 2f5fb0e:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5fb11:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5fb15:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f5fb19:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5fb1d:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f5fb22:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f5fb27:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f5fb2b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fb31:	0f 43 ca             	cmovae %edx,%ecx
 2f5fb34:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f5fb39:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f5fb3f:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f5fb43:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f5fb47:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f5fb4b:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f5fb4f:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f5fb53:	83 e0 02             	and    $0x2,%eax
 2f5fb56:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5fb59:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f5fb5d:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f5fb62:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f5fb66:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f5fb6a:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5fb6e:	0f 84 c3 01 00 00    	je     2f5fd37 <<standard::voice::Voice>::generate_pipeline_samples+0x13c7>
 2f5fb74:	f2 0f 10 9d f0 01 00 	movsd  0x1f0(%rbp),%xmm3
 2f5fb7b:	00 
 2f5fb7c:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f5fb80:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5fb84:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f5fb88:	f2 0f c2 fc 01       	cmpltsd %xmm4,%xmm7
 2f5fb8d:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f5fb92:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f5fb96:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f5fb9b:	f2 0f c2 f3 02       	cmplesd %xmm3,%xmm6
 2f5fba0:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f5fba5:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f5fba9:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f5fbae:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fbb2:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f5fbb6:	f2 0f 10 35 aa 68 0a 	movsd  -0x2f59756(%rip),%xmm6        # 6468 <__abi_tag+0x616c>
 2f5fbbd:	fd 
 2f5fbbe:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f5fbc2:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f5fbc7:	89 c1                	mov    %eax,%ecx
 2f5fbc9:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f5fbcc:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f5fbd1:	89 c1                	mov    %eax,%ecx
 2f5fbd3:	83 e1 01             	and    $0x1,%ecx
 2f5fbd6:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fbd9:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f5fbdd:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f5fbe1:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5fbe5:	66 41 0f 54 f6       	andpd  %xmm14,%xmm6
 2f5fbea:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f5fbef:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f5fbf3:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fbf9:	0f 43 ca             	cmovae %edx,%ecx
 2f5fbfc:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f5fc01:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f5fc07:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
 2f5fc0b:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f5fc10:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f5fc15:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f5fc19:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f5fc1d:	83 e0 02             	and    $0x2,%eax
 2f5fc20:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5fc23:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f5fc27:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f5fc2c:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f5fc30:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f5fc34:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5fc38:	0f 84 fd 00 00 00    	je     2f5fd3b <<standard::voice::Voice>::generate_pipeline_samples+0x13cb>
 2f5fc3e:	f2 0f 10 a5 f8 01 00 	movsd  0x1f8(%rbp),%xmm4
 2f5fc45:	00 
 2f5fc46:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f5fc4a:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5fc4e:	66 44 0f 28 c4       	movapd %xmm4,%xmm8
 2f5fc53:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f5fc59:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f5fc5e:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
 2f5fc63:	66 41 0f 28 fd       	movapd %xmm13,%xmm7
 2f5fc68:	f2 0f c2 fc 02       	cmplesd %xmm4,%xmm7
 2f5fc6d:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f5fc72:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f5fc77:	f2 45 0f 59 c7       	mulsd  %xmm15,%xmm8
 2f5fc7c:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5fc80:	f2 41 0f 5f e0       	maxsd  %xmm8,%xmm4
 2f5fc85:	f2 0f 10 3d db 67 0a 	movsd  -0x2f59825(%rip),%xmm7        # 6468 <__abi_tag+0x616c>
 2f5fc8c:	fd 
 2f5fc8d:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
 2f5fc91:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f5fc96:	89 c1                	mov    %eax,%ecx
 2f5fc98:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f5fc9b:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f5fca0:	89 c1                	mov    %eax,%ecx
 2f5fca2:	83 e1 01             	and    $0x1,%ecx
 2f5fca5:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fca8:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f5fcac:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f5fcb1:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5fcb5:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f5fcba:	f2 0f 59 3d 9e 69 0a 	mulsd  -0x2f59662(%rip),%xmm7        # 6660 <__abi_tag+0x6364>
 2f5fcc1:	fd 
 2f5fcc2:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f5fcc6:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fccc:	0f 43 ca             	cmovae %edx,%ecx
 2f5fccf:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f5fcd4:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f5fcdb:	f2 44 0f 5c c4       	subsd  %xmm4,%xmm8
 2f5fce0:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f5fce5:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f5fcea:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f5fcef:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f5fcf3:	83 e0 02             	and    $0x2,%eax
 2f5fcf6:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f5fcfa:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f5fcff:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f5fd04:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
 2f5fd09:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
 2f5fd0d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5fd11:	0f 85 02 07 00 00    	jne    2f60419 <<standard::voice::Voice>::generate_pipeline_samples+0x1aa9>
 2f5fd17:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fd1b:	66 44 0f 28 4c 24 50 	movapd 0x50(%rsp),%xmm9
 2f5fd22:	e9 d3 00 00 00       	jmp    2f5fdfa <<standard::voice::Voice>::generate_pipeline_samples+0x148a>
 2f5fd27:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fd2b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fd2f:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fd33:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fd37:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5fd3b:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5fd3f:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fd43:	e9 b2 00 00 00       	jmp    2f5fdfa <<standard::voice::Voice>::generate_pipeline_samples+0x148a>
 2f5fd48:	f2 0f 10 8d e0 01 00 	movsd  0x1e0(%rbp),%xmm1
 2f5fd4f:	00 
 2f5fd50:	f2 0f 59 cf          	mulsd  %xmm7,%xmm1
 2f5fd54:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fd58:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f5fd5c:	66 41 0f 28 de       	movapd %xmm14,%xmm3
 2f5fd61:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f5fd65:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f5fd6a:	89 c1                	mov    %eax,%ecx
 2f5fd6c:	0f 57 db             	xorps  %xmm3,%xmm3
 2f5fd6f:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f5fd74:	89 c1                	mov    %eax,%ecx
 2f5fd76:	83 e1 01             	and    $0x1,%ecx
 2f5fd79:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f5fd7c:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f5fd80:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f5fd84:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f5fd88:	66 41 0f 54 da       	andpd  %xmm10,%xmm3
 2f5fd8d:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f5fd92:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f5fd96:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5fd9c:	0f 43 ca             	cmovae %edx,%ecx
 2f5fd9f:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f5fda3:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f5fda8:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f5fdae:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f5fdb2:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f5fdb6:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f5fdba:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f5fdbe:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f5fdc2:	83 e0 02             	and    $0x2,%eax
 2f5fdc5:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f5fdc8:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f5fdcc:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5fdd1:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f5fdd5:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f5fdd9:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5fddd:	0f 85 45 03 00 00    	jne    2f60128 <<standard::voice::Voice>::generate_pipeline_samples+0x17b8>
 2f5fde3:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f5fde7:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f5fdeb:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f5fdef:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fdf3:	66 44 0f 28 54 24 30 	movapd 0x30(%rsp),%xmm10
 2f5fdfa:	f2 0f 11 84 24 50 01 	movsd  %xmm0,0x150(%rsp)
 2f5fe01:	00 00 
 2f5fe03:	f2 0f 11 8c 24 58 01 	movsd  %xmm1,0x158(%rsp)
 2f5fe0a:	00 00 
 2f5fe0c:	f2 0f 11 94 24 60 01 	movsd  %xmm2,0x160(%rsp)
 2f5fe13:	00 00 
 2f5fe15:	f2 0f 11 9c 24 68 01 	movsd  %xmm3,0x168(%rsp)
 2f5fe1c:	00 00 
 2f5fe1e:	f2 0f 11 a4 24 70 01 	movsd  %xmm4,0x170(%rsp)
 2f5fe25:	00 00 
 2f5fe27:	f2 0f 11 b4 24 78 01 	movsd  %xmm6,0x178(%rsp)
 2f5fe2e:	00 00 
 2f5fe30:	f2 0f 11 bc 24 80 01 	movsd  %xmm7,0x180(%rsp)
 2f5fe37:	00 00 
 2f5fe39:	48 89 b4 24 88 01 00 	mov    %rsi,0x188(%rsp)
 2f5fe40:	00 
 2f5fe41:	48 8b b5 80 02 00 00 	mov    0x280(%rbp),%rsi
 2f5fe48:	48 83 fe 08          	cmp    $0x8,%rsi
 2f5fe4c:	0f 83 a2 11 00 00    	jae    2f60ff4 <<standard::voice::Voice>::generate_pipeline_samples+0x2684>
 2f5fe52:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5fe59:	1f 84 00 00 00 00 00 
 2f5fe60:	48 85 f6             	test   %rsi,%rsi
 2f5fe63:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f5fe67:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f5fe6c:	0f 84 6e 01 00 00    	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5fe72:	f2 0f 10 85 d8 01 00 	movsd  0x1d8(%rbp),%xmm0
 2f5fe79:	00 
 2f5fe7a:	f2 0f 58 85 18 03 00 	addsd  0x318(%rbp),%xmm0
 2f5fe81:	00 
 2f5fe82:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5fe87:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5fe8c:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5fe91:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5fe95:	f2 0f 11 85 d8 01 00 	movsd  %xmm0,0x1d8(%rbp)
 2f5fe9c:	00 
 2f5fe9d:	48 83 fe 01          	cmp    $0x1,%rsi
 2f5fea1:	0f 84 39 01 00 00    	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5fea7:	f2 0f 10 85 e0 01 00 	movsd  0x1e0(%rbp),%xmm0
 2f5feae:	00 
 2f5feaf:	f2 0f 58 85 20 03 00 	addsd  0x320(%rbp),%xmm0
 2f5feb6:	00 
 2f5feb7:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5febc:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5fec1:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5fec6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5feca:	f2 0f 11 85 e0 01 00 	movsd  %xmm0,0x1e0(%rbp)
 2f5fed1:	00 
 2f5fed2:	48 83 fe 02          	cmp    $0x2,%rsi
 2f5fed6:	0f 84 04 01 00 00    	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5fedc:	f2 0f 10 85 e8 01 00 	movsd  0x1e8(%rbp),%xmm0
 2f5fee3:	00 
 2f5fee4:	f2 0f 58 85 28 03 00 	addsd  0x328(%rbp),%xmm0
 2f5feeb:	00 
 2f5feec:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5fef1:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5fef6:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5fefb:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5feff:	f2 0f 11 85 e8 01 00 	movsd  %xmm0,0x1e8(%rbp)
 2f5ff06:	00 
 2f5ff07:	48 83 fe 03          	cmp    $0x3,%rsi
 2f5ff0b:	0f 84 cf 00 00 00    	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5ff11:	f2 0f 10 85 f0 01 00 	movsd  0x1f0(%rbp),%xmm0
 2f5ff18:	00 
 2f5ff19:	f2 0f 58 85 30 03 00 	addsd  0x330(%rbp),%xmm0
 2f5ff20:	00 
 2f5ff21:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5ff26:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ff2b:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5ff30:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ff34:	f2 0f 11 85 f0 01 00 	movsd  %xmm0,0x1f0(%rbp)
 2f5ff3b:	00 
 2f5ff3c:	48 83 fe 04          	cmp    $0x4,%rsi
 2f5ff40:	0f 84 9a 00 00 00    	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5ff46:	f2 0f 10 85 f8 01 00 	movsd  0x1f8(%rbp),%xmm0
 2f5ff4d:	00 
 2f5ff4e:	f2 0f 58 85 38 03 00 	addsd  0x338(%rbp),%xmm0
 2f5ff55:	00 
 2f5ff56:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5ff5b:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ff60:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5ff65:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ff69:	f2 0f 11 85 f8 01 00 	movsd  %xmm0,0x1f8(%rbp)
 2f5ff70:	00 
 2f5ff71:	48 83 fe 05          	cmp    $0x5,%rsi
 2f5ff75:	74 69                	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5ff77:	f2 0f 10 85 00 02 00 	movsd  0x200(%rbp),%xmm0
 2f5ff7e:	00 
 2f5ff7f:	f2 0f 58 85 40 03 00 	addsd  0x340(%rbp),%xmm0
 2f5ff86:	00 
 2f5ff87:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5ff8c:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ff91:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5ff96:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ff9a:	f2 0f 11 85 00 02 00 	movsd  %xmm0,0x200(%rbp)
 2f5ffa1:	00 
 2f5ffa2:	48 83 fe 06          	cmp    $0x6,%rsi
 2f5ffa6:	74 38                	je     2f5ffe0 <<standard::voice::Voice>::generate_pipeline_samples+0x1670>
 2f5ffa8:	f2 0f 10 85 08 02 00 	movsd  0x208(%rbp),%xmm0
 2f5ffaf:	00 
 2f5ffb0:	f2 0f 58 85 48 03 00 	addsd  0x348(%rbp),%xmm0
 2f5ffb7:	00 
 2f5ffb8:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f5ffbd:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f5ffc2:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f5ffc7:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f5ffcb:	f2 0f 11 85 08 02 00 	movsd  %xmm0,0x208(%rbp)
 2f5ffd2:	00 
 2f5ffd3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5ffda:	84 00 00 00 00 00 
 2f5ffe0:	66 45 0f 2e cc       	ucomisd %xmm12,%xmm9
 2f5ffe5:	f2 0f 10 84 24 50 01 	movsd  0x150(%rsp),%xmm0
 2f5ffec:	00 00 
 2f5ffee:	f2 42 0f 59 84 d4 38 	mulsd  0x138(%rsp,%r10,8),%xmm0
 2f5fff5:	01 00 00 
 2f5fff8:	f2 0f 11 84 dc 80 02 	movsd  %xmm0,0x280(%rsp,%rbx,8)
 2f5ffff:	00 00 
 2f60001:	75 06                	jne    2f60009 <<standard::voice::Voice>::generate_pipeline_samples+0x1699>
 2f60003:	0f 8b e9 f3 ff ff    	jnp    2f5f3f2 <<standard::voice::Voice>::generate_pipeline_samples+0xa82>
 2f60009:	48 8b b4 24 88 01 00 	mov    0x188(%rsp),%rsi
 2f60010:	00 
 2f60011:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60015:	0f 83 ed 0f 00 00    	jae    2f61008 <<standard::voice::Voice>::generate_pipeline_samples+0x2698>
 2f6001b:	49 39 f4             	cmp    %rsi,%r12
 2f6001e:	49 0f 42 f4          	cmovb  %r12,%rsi
 2f60022:	48 85 f6             	test   %rsi,%rsi
 2f60025:	0f 84 a5 f3 ff ff    	je     2f5f3d0 <<standard::voice::Voice>::generate_pipeline_samples+0xa60>
 2f6002b:	66 41 0f 10 0b       	movupd (%r11),%xmm1
 2f60030:	f2 0f 10 84 24 50 01 	movsd  0x150(%rsp),%xmm0
 2f60037:	00 00 
 2f60039:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f6003d:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f60041:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f60045:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60049:	0f 84 85 f3 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f6004f:	66 41 0f 10 48 10    	movupd 0x10(%r8),%xmm1
 2f60055:	f2 0f 10 94 24 58 01 	movsd  0x158(%rsp),%xmm2
 2f6005c:	00 00 
 2f6005e:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60062:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60066:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f6006a:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6006e:	0f 84 60 f3 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f60074:	66 41 0f 10 48 20    	movupd 0x20(%r8),%xmm1
 2f6007a:	f2 0f 10 94 24 60 01 	movsd  0x160(%rsp),%xmm2
 2f60081:	00 00 
 2f60083:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60087:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f6008b:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f6008f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60093:	0f 84 3b f3 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f60099:	66 41 0f 10 48 30    	movupd 0x30(%r8),%xmm1
 2f6009f:	f2 0f 10 94 24 68 01 	movsd  0x168(%rsp),%xmm2
 2f600a6:	00 00 
 2f600a8:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f600ac:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f600b0:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f600b4:	48 83 fe 04          	cmp    $0x4,%rsi
 2f600b8:	0f 84 16 f3 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f600be:	66 41 0f 10 48 40    	movupd 0x40(%r8),%xmm1
 2f600c4:	f2 0f 10 94 24 70 01 	movsd  0x170(%rsp),%xmm2
 2f600cb:	00 00 
 2f600cd:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f600d1:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f600d5:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f600d9:	48 83 fe 05          	cmp    $0x5,%rsi
 2f600dd:	0f 84 f1 f2 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f600e3:	66 41 0f 10 48 50    	movupd 0x50(%r8),%xmm1
 2f600e9:	f2 0f 10 94 24 78 01 	movsd  0x178(%rsp),%xmm2
 2f600f0:	00 00 
 2f600f2:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f600f6:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f600fa:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f600fe:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60102:	0f 84 cc f2 ff ff    	je     2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f60108:	66 41 0f 10 48 60    	movupd 0x60(%r8),%xmm1
 2f6010e:	f2 0f 10 94 24 80 01 	movsd  0x180(%rsp),%xmm2
 2f60115:	00 00 
 2f60117:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f6011b:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f6011f:	66 0f 58 c2          	addpd  %xmm2,%xmm0
 2f60123:	e9 ac f2 ff ff       	jmp    2f5f3d4 <<standard::voice::Voice>::generate_pipeline_samples+0xa64>
 2f60128:	f2 0f 10 95 e8 01 00 	movsd  0x1e8(%rbp),%xmm2
 2f6012f:	00 
 2f60130:	f2 0f 59 d7          	mulsd  %xmm7,%xmm2
 2f60134:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60138:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f6013c:	66 41 0f 28 e6       	movapd %xmm14,%xmm4
 2f60141:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f60145:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f6014a:	89 c1                	mov    %eax,%ecx
 2f6014c:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6014f:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f60154:	89 c1                	mov    %eax,%ecx
 2f60156:	83 e1 01             	and    $0x1,%ecx
 2f60159:	0f 57 db             	xorps  %xmm3,%xmm3
 2f6015c:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f60160:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f60164:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f60168:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
 2f6016d:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f60172:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f60176:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6017c:	0f 43 ca             	cmovae %edx,%ecx
 2f6017f:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60183:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f60188:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f6018e:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f60192:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f60196:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f6019a:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f6019e:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f601a2:	83 e0 02             	and    $0x2,%eax
 2f601a5:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f601a8:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f601ac:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f601b1:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f601b5:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f601b9:	48 83 fe 03          	cmp    $0x3,%rsi
 2f601bd:	75 11                	jne    2f601d0 <<standard::voice::Voice>::generate_pipeline_samples+0x1860>
 2f601bf:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f601c3:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f601c7:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f601cb:	e9 23 fc ff ff       	jmp    2f5fdf3 <<standard::voice::Voice>::generate_pipeline_samples+0x1483>
 2f601d0:	f2 0f 10 9d f0 01 00 	movsd  0x1f0(%rbp),%xmm3
 2f601d7:	00 
 2f601d8:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
 2f601dc:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f601e0:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f601e4:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f601e9:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f601ed:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f601f2:	89 c1                	mov    %eax,%ecx
 2f601f4:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f601f7:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f601fc:	89 c1                	mov    %eax,%ecx
 2f601fe:	83 e1 01             	and    $0x1,%ecx
 2f60201:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f60204:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f60208:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f6020c:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f60210:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f60215:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f6021a:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f6021e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60224:	0f 43 ca             	cmovae %edx,%ecx
 2f60227:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6022b:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f60230:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f60236:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f6023a:	66 44 0f 28 e7       	movapd %xmm7,%xmm12
 2f6023f:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f60243:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f60247:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f6024b:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f6024f:	83 e0 02             	and    $0x2,%eax
 2f60252:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f60255:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f60259:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f6025e:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f60262:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f60266:	48 83 fe 04          	cmp    $0x4,%rsi
 2f6026a:	75 0d                	jne    2f60279 <<standard::voice::Voice>::generate_pipeline_samples+0x1909>
 2f6026c:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60270:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60274:	e9 7a fb ff ff       	jmp    2f5fdf3 <<standard::voice::Voice>::generate_pipeline_samples+0x1483>
 2f60279:	66 45 0f 28 f8       	movapd %xmm8,%xmm15
 2f6027e:	f2 0f 10 a5 f8 01 00 	movsd  0x1f8(%rbp),%xmm4
 2f60285:	00 
 2f60286:	f2 41 0f 59 e4       	mulsd  %xmm12,%xmm4
 2f6028b:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6028f:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f60293:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f60298:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f6029c:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f602a1:	89 c1                	mov    %eax,%ecx
 2f602a3:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f602a6:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f602ab:	89 c1                	mov    %eax,%ecx
 2f602ad:	83 e1 01             	and    $0x1,%ecx
 2f602b0:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f602b3:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f602b7:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f602bb:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f602bf:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f602c4:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f602c9:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f602cd:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f602d3:	0f 43 ca             	cmovae %edx,%ecx
 2f602d6:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f602da:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f602df:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f602e5:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f602e9:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f602ee:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f602f3:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f602f7:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f602fb:	83 e0 02             	and    $0x2,%eax
 2f602fe:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f60301:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f60305:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f6030a:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f6030e:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f60312:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60316:	75 09                	jne    2f60321 <<standard::voice::Voice>::generate_pipeline_samples+0x19b1>
 2f60318:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6031c:	e9 d2 fa ff ff       	jmp    2f5fdf3 <<standard::voice::Voice>::generate_pipeline_samples+0x1483>
 2f60321:	f2 0f 10 b5 00 02 00 	movsd  0x200(%rbp),%xmm6
 2f60328:	00 
 2f60329:	f2 41 0f 59 f4       	mulsd  %xmm12,%xmm6
 2f6032e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60332:	f2 0f 5f ee          	maxsd  %xmm6,%xmm5
 2f60336:	66 41 0f 28 fe       	movapd %xmm14,%xmm7
 2f6033b:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f6033f:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f60344:	89 c1                	mov    %eax,%ecx
 2f60346:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f60349:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f6034e:	89 c1                	mov    %eax,%ecx
 2f60350:	83 e1 01             	and    $0x1,%ecx
 2f60353:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f60356:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f6035a:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f6035e:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f60362:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f60367:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f6036c:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f60370:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60376:	0f 43 ca             	cmovae %edx,%ecx
 2f60379:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6037d:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f60382:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f60389:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f6038e:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f60393:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f60398:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f6039d:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f603a1:	83 e0 02             	and    $0x2,%eax
 2f603a4:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f603a8:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f603ad:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f603b2:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f603b7:	f2 0f 59 f5          	mulsd  %xmm5,%xmm6
 2f603bb:	48 83 fe 06          	cmp    $0x6,%rsi
 2f603bf:	0f 84 03 02 00 00    	je     2f605c8 <<standard::voice::Voice>::generate_pipeline_samples+0x1c58>
 2f603c5:	f2 0f 10 bd 08 02 00 	movsd  0x208(%rbp),%xmm7
 2f603cc:	00 
 2f603cd:	f2 41 0f 59 fc       	mulsd  %xmm12,%xmm7
 2f603d2:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f603d6:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f603da:	66 45 0f 28 c6       	movapd %xmm14,%xmm8
 2f603df:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f603e4:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f603e9:	89 c1                	mov    %eax,%ecx
 2f603eb:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f603ee:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f603f3:	89 c1                	mov    %eax,%ecx
 2f603f5:	83 e1 01             	and    $0x1,%ecx
 2f603f8:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f603fc:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f60401:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f60405:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f6040a:	66 41 0f 54 ea       	andpd  %xmm10,%xmm5
 2f6040f:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f60414:	e9 60 01 00 00       	jmp    2f60579 <<standard::voice::Voice>::generate_pipeline_samples+0x1c09>
 2f60419:	f2 0f 10 b5 00 02 00 	movsd  0x200(%rbp),%xmm6
 2f60420:	00 
 2f60421:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f60425:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60429:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f6042e:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f60434:	66 45 0f 54 cd       	andpd  %xmm13,%xmm9
 2f60439:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f6043e:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f60443:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f60449:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f6044e:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f60453:	f2 45 0f 59 cf       	mulsd  %xmm15,%xmm9
 2f60458:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6045c:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f60461:	f2 44 0f 10 05 fe 5f 	movsd  -0x2f5a002(%rip),%xmm8        # 6468 <__abi_tag+0x616c>
 2f60468:	0a fd 
 2f6046a:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f6046f:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f60474:	89 c1                	mov    %eax,%ecx
 2f60476:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6047a:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f6047f:	89 c1                	mov    %eax,%ecx
 2f60481:	83 e1 01             	and    $0x1,%ecx
 2f60484:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f60487:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f6048b:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f60490:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f60495:	66 45 0f 54 c6       	andpd  %xmm14,%xmm8
 2f6049a:	f2 44 0f 59 05 bd 61 	mulsd  -0x2f59e43(%rip),%xmm8        # 6660 <__abi_tag+0x6364>
 2f604a1:	0a fd 
 2f604a3:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f604a8:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f604ae:	0f 43 ca             	cmovae %edx,%ecx
 2f604b1:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f604b6:	f2 44 0f 10 4c cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm9
 2f604bd:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f604c2:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f604c7:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f604cc:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f604d1:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f604d6:	83 e0 02             	and    $0x2,%eax
 2f604d9:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f604dd:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f604e2:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f604e7:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f604ec:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f604f1:	48 83 fe 06          	cmp    $0x6,%rsi
 2f604f5:	0f 84 cd 00 00 00    	je     2f605c8 <<standard::voice::Voice>::generate_pipeline_samples+0x1c58>
 2f604fb:	f2 0f 58 ad 08 02 00 	addsd  0x208(%rbp),%xmm5
 2f60502:	00 
 2f60503:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f60507:	f2 41 0f c2 fc 01    	cmpltsd %xmm12,%xmm7
 2f6050d:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f60512:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f60516:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f6051b:	f2 44 0f c2 c5 02    	cmplesd %xmm5,%xmm8
 2f60521:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f60526:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f6052b:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f60530:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60534:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f60538:	f2 44 0f 10 05 27 5f 	movsd  -0x2f5a0d9(%rip),%xmm8        # 6468 <__abi_tag+0x616c>
 2f6053f:	0a fd 
 2f60541:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f60546:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f6054b:	89 c1                	mov    %eax,%ecx
 2f6054d:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f60550:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f60555:	89 c1                	mov    %eax,%ecx
 2f60557:	83 e1 01             	and    $0x1,%ecx
 2f6055a:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6055e:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f60563:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f60567:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f6056c:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f60571:	f2 0f 59 2d e7 60 0a 	mulsd  -0x2f59f19(%rip),%xmm5        # 6660 <__abi_tag+0x6364>
 2f60578:	fd 
 2f60579:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f6057d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60583:	0f 43 ca             	cmovae %edx,%ecx
 2f60586:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f6058b:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f60592:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f60597:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f6059b:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f605a0:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f605a5:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f605aa:	83 e0 02             	and    $0x2,%eax
 2f605ad:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f605b1:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f605b6:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f605ba:	66 41 0f 28 fd       	movapd %xmm13,%xmm7
 2f605bf:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f605c4:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f605c8:	66 44 0f 28 4c 24 50 	movapd 0x50(%rsp),%xmm9
 2f605cf:	e9 1f f8 ff ff       	jmp    2f5fdf3 <<standard::voice::Voice>::generate_pipeline_samples+0x1483>
 2f605d4:	48 8d 84 24 80 02 00 	lea    0x280(%rsp),%rax
 2f605db:	00 
 2f605dc:	4a 8d 0c fd f8 ff ff 	lea    -0x8(,%r15,8),%rcx
 2f605e3:	ff 
 2f605e4:	48 83 f9 18          	cmp    $0x18,%rcx
 2f605e8:	4a 8d 8c fc 80 02 00 	lea    0x280(%rsp,%r15,8),%rcx
 2f605ef:	00 
 2f605f0:	72 4e                	jb     2f60640 <<standard::voice::Voice>::generate_pipeline_samples+0x1cd0>
 2f605f2:	31 c0                	xor    %eax,%eax
 2f605f4:	48 8b 94 24 f0 00 00 	mov    0xf0(%rsp),%rdx
 2f605fb:	00 
 2f605fc:	0f 1f 40 00          	nopl   0x0(%rax)
 2f60600:	66 0f 10 84 c4 90 02 	movupd 0x290(%rsp,%rax,8),%xmm0
 2f60607:	00 00 
 2f60609:	66 0f 11 bc c4 80 02 	movupd %xmm7,0x280(%rsp,%rax,8)
 2f60610:	00 00 
 2f60612:	66 0f 11 bc c4 90 02 	movupd %xmm7,0x290(%rsp,%rax,8)
 2f60619:	00 00 
 2f6061b:	48 83 c0 04          	add    $0x4,%rax
 2f6061f:	48 39 c2             	cmp    %rax,%rdx
 2f60622:	75 dc                	jne    2f60600 <<standard::voice::Voice>::generate_pipeline_samples+0x1c90>
 2f60624:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
 2f6062b:	00 
 2f6062c:	48 39 94 24 f8 00 00 	cmp    %rdx,0xf8(%rsp)
 2f60633:	00 
 2f60634:	75 0a                	jne    2f60640 <<standard::voice::Voice>::generate_pipeline_samples+0x1cd0>
 2f60636:	66 0f 15 c0          	unpckhpd %xmm0,%xmm0
 2f6063a:	eb 18                	jmp    2f60654 <<standard::voice::Voice>::generate_pipeline_samples+0x1ce4>
 2f6063c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f60640:	f2 0f 10 00          	movsd  (%rax),%xmm0
 2f60644:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
 2f6064b:	48 83 c0 08          	add    $0x8,%rax
 2f6064f:	48 39 c8             	cmp    %rcx,%rax
 2f60652:	75 ec                	jne    2f60640 <<standard::voice::Voice>::generate_pipeline_samples+0x1cd0>
 2f60654:	f2 41 0f 11 45 10    	movsd  %xmm0,0x10(%r13)
 2f6065a:	c6 83 50 03 00 00 00 	movb   $0x0,0x350(%rbx)
 2f60661:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60668:	0f 1f 84 00 00 00 00 
 2f6066f:	00 
 2f60670:	4c 3b 7c 24 20       	cmp    0x20(%rsp),%r15
 2f60675:	0f 83 95 e8 ff ff    	jae    2f5ef10 <<standard::voice::Voice>::generate_pipeline_samples+0x5a0>
 2f6067b:	41 c6 45 27 00       	movb   $0x0,0x27(%r13)
 2f60680:	e9 8b e8 ff ff       	jmp    2f5ef10 <<standard::voice::Voice>::generate_pipeline_samples+0x5a0>
 2f60685:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f6068c:	00 00 00 00 
 2f60690:	80 bd e5 0d 00 00 00 	cmpb   $0x0,0xde5(%rbp)
 2f60697:	0f 84 6f 08 00 00    	je     2f60f0c <<standard::voice::Voice>::generate_pipeline_samples+0x259c>
 2f6069d:	31 db                	xor    %ebx,%ebx
 2f6069f:	66 44 0f 28 0d 48 60 	movapd -0x2f59fb8(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f606a6:	0a fd 
 2f606a8:	f2 44 0f 10 15 f7 5f 	movsd  -0x2f5a009(%rip),%xmm10        # 66a8 <__abi_tag+0x63ac>
 2f606af:	0a fd 
 2f606b1:	f2 44 0f 10 2d 36 5e 	movsd  -0x2f5a1ca(%rip),%xmm13        # 64f0 <__abi_tag+0x61f4>
 2f606b8:	0a fd 
 2f606ba:	4c 8b 74 24 18       	mov    0x18(%rsp),%r14
 2f606bf:	eb 3a                	jmp    2f606fb <<standard::voice::Voice>::generate_pipeline_samples+0x1d8b>
 2f606c1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f606c8:	0f 1f 84 00 00 00 00 
 2f606cf:	00 
 2f606d0:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
 2f606d7:	00 
 2f606d8:	66 41 0f 28 ce       	movapd %xmm14,%xmm1
 2f606dd:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f606e2:	48 ff c3             	inc    %rbx
 2f606e5:	4d 89 ee             	mov    %r13,%r14
 2f606e8:	66 41 0f 11 4d 00    	movupd %xmm1,0x0(%r13)
 2f606ee:	49 83 c6 10          	add    $0x10,%r14
 2f606f2:	49 39 ce             	cmp    %rcx,%r14
 2f606f5:	0f 84 05 e4 ff ff    	je     2f5eb00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f606fb:	48 83 fb 20          	cmp    $0x20,%rbx
 2f606ff:	0f 84 96 09 00 00    	je     2f6109b <<standard::voice::Voice>::generate_pipeline_samples+0x272b>
 2f60705:	f2 0f 10 84 dc 80 04 	movsd  0x480(%rsp,%rbx,8),%xmm0
 2f6070c:	00 00 
 2f6070e:	66 0f 2e 85 c8 0d 00 	ucomisd 0xdc8(%rbp),%xmm0
 2f60715:	00 
 2f60716:	75 02                	jne    2f6071a <<standard::voice::Voice>::generate_pipeline_samples+0x1daa>
 2f60718:	7b 66                	jnp    2f60780 <<standard::voice::Voice>::generate_pipeline_samples+0x1e10>
 2f6071a:	f2 0f 11 44 24 20    	movsd  %xmm0,0x20(%rsp)
 2f60720:	f2 0f 5e 05 90 5e 0a 	divsd  -0x2f5a170(%rip),%xmm0        # 65b8 <__abi_tag+0x62bc>
 2f60727:	fd 
 2f60728:	ff 15 d2 88 05 00    	call   *0x588d2(%rip)        # 2fb9000 <exp2@GLIBC_2.29>
 2f6072e:	f2 44 0f 10 2d b9 5d 	movsd  -0x2f5a247(%rip),%xmm13        # 64f0 <__abi_tag+0x61f4>
 2f60735:	0a fd 
 2f60737:	f2 44 0f 10 15 68 5f 	movsd  -0x2f5a098(%rip),%xmm10        # 66a8 <__abi_tag+0x63ac>
 2f6073e:	0a fd 
 2f60740:	66 44 0f 28 0d a7 5f 	movapd -0x2f5a059(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f60747:	0a fd 
 2f60749:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f6074e:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60752:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f60759:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6075f:	f2 0f 11 8d c8 0d 00 	movsd  %xmm1,0xdc8(%rbp)
 2f60766:	00 
 2f60767:	f2 0f 11 85 d0 0d 00 	movsd  %xmm0,0xdd0(%rbp)
 2f6076e:	00 
 2f6076f:	eb 17                	jmp    2f60788 <<standard::voice::Voice>::generate_pipeline_samples+0x1e18>
 2f60771:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60778:	0f 1f 84 00 00 00 00 
 2f6077f:	00 
 2f60780:	f2 0f 10 85 d0 0d 00 	movsd  0xdd0(%rbp),%xmm0
 2f60787:	00 
 2f60788:	4d 89 f5             	mov    %r14,%r13
 2f6078b:	66 41 0f 10 0e       	movupd (%r14),%xmm1
 2f60790:	f2 44 0f 10 b4 dc 80 	movsd  0x380(%rsp,%rbx,8),%xmm14
 2f60797:	03 00 00 
 2f6079a:	66 45 0f 14 f6       	unpcklpd %xmm14,%xmm14
 2f6079f:	66 44 0f 59 f1       	mulpd  %xmm1,%xmm14
 2f607a4:	f2 44 0f 10 bd 38 02 	movsd  0x238(%rbp),%xmm15
 2f607ab:	00 00 
 2f607ad:	f2 44 0f 59 bd 88 0d 	mulsd  0xd88(%rbp),%xmm15
 2f607b4:	00 00 
 2f607b6:	44 0f b6 bd e5 0d 00 	movzbl 0xde5(%rbp),%r15d
 2f607bd:	00 
 2f607be:	f2 44 0f 59 f8       	mulsd  %xmm0,%xmm15
 2f607c3:	f2 44 0f 5d 3d bc 5c 	minsd  -0x2f5a344(%rip),%xmm15        # 6488 <__abi_tag+0x618c>
 2f607ca:	0a fd 
 2f607cc:	4d 85 ff             	test   %r15,%r15
 2f607cf:	0f 84 8b 02 00 00    	je     2f60a60 <<standard::voice::Voice>::generate_pipeline_samples+0x20f0>
 2f607d5:	f2 0f 10 b5 90 0d 00 	movsd  0xd90(%rbp),%xmm6
 2f607dc:	00 
 2f607dd:	66 41 0f 28 c6       	movapd %xmm14,%xmm0
 2f607e2:	66 41 0f 54 c1       	andpd  %xmm9,%xmm0
 2f607e7:	66 4c 0f 7e f8       	movq   %xmm15,%rax
 2f607ec:	48 c1 e8 34          	shr    $0x34,%rax
 2f607f0:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f607f5:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f607fa:	0f 92 c0             	setb   %al
 2f607fd:	66 0f 28 0d 9b 61 0a 	movapd -0x2f59e65(%rip),%xmm1        # 69a0 <__abi_tag+0x66a4>
 2f60804:	fd 
 2f60805:	f2 0f 10 ce          	movsd  %xmm6,%xmm1
 2f60809:	66 0f 28 15 2f 63 0a 	movapd -0x2f59cd1(%rip),%xmm2        # 6b40 <__abi_tag+0x6844>
 2f60810:	fd 
 2f60811:	66 0f 14 d6          	unpcklpd %xmm6,%xmm2
 2f60815:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f6081a:	66 0f 28 1d ee 63 0a 	movapd -0x2f59c12(%rip),%xmm3        # 6c10 <__abi_tag+0x6914>
 2f60821:	fd 
 2f60822:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f60826:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f6082b:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
 2f60830:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f60834:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f60838:	0f 50 c8             	movmskps %xmm0,%ecx
 2f6083b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6083f:	83 f9 0f             	cmp    $0xf,%ecx
 2f60842:	f2 44 0f 10 05 bd 5c 	movsd  -0x2f5a343(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f60849:	0a fd 
 2f6084b:	0f 85 8c fe ff ff    	jne    2f606dd <<standard::voice::Voice>::generate_pipeline_samples+0x1d6d>
 2f60851:	84 c0                	test   %al,%al
 2f60853:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f60858:	0f 84 84 fe ff ff    	je     2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f6085e:	66 44 0f 2e 1d 89 5b 	ucomisd -0x2f5a477(%rip),%xmm11        # 63f0 <__abi_tag+0x60f4>
 2f60865:	0a fd 
 2f60867:	0f 82 75 fe ff ff    	jb     2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f6086d:	49 ff cf             	dec    %r15
 2f60870:	41 f6 c7 01          	test   $0x1,%r15b
 2f60874:	75 18                	jne    2f6088e <<standard::voice::Voice>::generate_pipeline_samples+0x1f1e>
 2f60876:	48 8b 84 24 10 01 00 	mov    0x110(%rsp),%rax
 2f6087d:	00 
 2f6087e:	66 0f 11 38          	movupd %xmm7,(%rax)
 2f60882:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
 2f60889:	00 
 2f6088a:	66 0f 11 38          	movupd %xmm7,(%rax)
 2f6088e:	45 89 fe             	mov    %r15d,%r14d
 2f60891:	41 83 e6 01          	and    $0x1,%r14d
 2f60895:	66 45 0f 2e f4       	ucomisd %xmm12,%xmm14
 2f6089a:	0f 85 d0 00 00 00    	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608a0:	0f 8a ca 00 00 00    	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608a6:	66 41 0f 28 c6       	movapd %xmm14,%xmm0
 2f608ab:	66 41 0f 15 c6       	unpckhpd %xmm14,%xmm0
 2f608b0:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f608b5:	0f 85 b5 00 00 00    	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608bb:	0f 8a af 00 00 00    	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608c1:	f2 0f 10 85 c0 00 00 	movsd  0xc0(%rbp),%xmm0
 2f608c8:	00 
 2f608c9:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f608ce:	0f 85 9c 00 00 00    	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608d4:	0f 8a 96 00 00 00    	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608da:	f2 0f 10 85 c8 00 00 	movsd  0xc8(%rbp),%xmm0
 2f608e1:	00 
 2f608e2:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f608e7:	0f 85 83 00 00 00    	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608ed:	0f 8a 7d 00 00 00    	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f608f3:	4d 85 f6             	test   %r14,%r14
 2f608f6:	74 22                	je     2f6091a <<standard::voice::Voice>::generate_pipeline_samples+0x1faa>
 2f608f8:	f2 0f 10 85 08 01 00 	movsd  0x108(%rbp),%xmm0
 2f608ff:	00 
 2f60900:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60905:	75 69                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60907:	7a 67                	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60909:	f2 0f 10 85 10 01 00 	movsd  0x110(%rbp),%xmm0
 2f60910:	00 
 2f60911:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60916:	75 58                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60918:	7a 56                	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f6091a:	f2 0f 10 85 50 01 00 	movsd  0x150(%rbp),%xmm0
 2f60921:	00 
 2f60922:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60927:	75 47                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60929:	7a 45                	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f6092b:	f2 0f 10 85 58 01 00 	movsd  0x158(%rbp),%xmm0
 2f60932:	00 
 2f60933:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60938:	75 36                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f6093a:	7a 34                	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f6093c:	4d 85 f6             	test   %r14,%r14
 2f6093f:	0f 84 9d fd ff ff    	je     2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f60945:	f2 0f 10 85 98 01 00 	movsd  0x198(%rbp),%xmm0
 2f6094c:	00 
 2f6094d:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60952:	75 1c                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60954:	7a 1a                	jp     2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60956:	f2 0f 10 85 a0 01 00 	movsd  0x1a0(%rbp),%xmm0
 2f6095d:	00 
 2f6095e:	66 41 0f 2e c4       	ucomisd %xmm12,%xmm0
 2f60963:	75 0b                	jne    2f60970 <<standard::voice::Voice>::generate_pipeline_samples+0x2000>
 2f60965:	0f 8b 77 fd ff ff    	jnp    2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f6096b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 2f60970:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
 2f60975:	0f 85 3b 01 00 00    	jne    2f60ab6 <<standard::voice::Voice>::generate_pipeline_samples+0x2146>
 2f6097b:	f2 0f 10 ad 90 00 00 	movsd  0x90(%rbp),%xmm5
 2f60982:	00 
 2f60983:	f2 0f 10 a5 98 00 00 	movsd  0x98(%rbp),%xmm4
 2f6098a:	00 
 2f6098b:	f2 0f 10 8d a0 00 00 	movsd  0xa0(%rbp),%xmm1
 2f60992:	00 
 2f60993:	f2 0f 10 85 a8 00 00 	movsd  0xa8(%rbp),%xmm0
 2f6099a:	00 
 2f6099b:	f2 0f 10 9d b0 00 00 	movsd  0xb0(%rbp),%xmm3
 2f609a2:	00 
 2f609a3:	f2 0f 10 95 b8 00 00 	movsd  0xb8(%rbp),%xmm2
 2f609aa:	00 
 2f609ab:	66 41 0f 2e ef       	ucomisd %xmm15,%xmm5
 2f609b0:	75 17                	jne    2f609c9 <<standard::voice::Voice>::generate_pipeline_samples+0x2059>
 2f609b2:	7a 15                	jp     2f609c9 <<standard::voice::Voice>::generate_pipeline_samples+0x2059>
 2f609b4:	66 0f 2e e6          	ucomisd %xmm6,%xmm4
 2f609b8:	75 0f                	jne    2f609c9 <<standard::voice::Voice>::generate_pipeline_samples+0x2059>
 2f609ba:	7a 0d                	jp     2f609c9 <<standard::voice::Voice>::generate_pipeline_samples+0x2059>
 2f609bc:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f609c1:	75 06                	jne    2f609c9 <<standard::voice::Voice>::generate_pipeline_samples+0x2059>
 2f609c3:	0f 8b d8 01 00 00    	jnp    2f60ba1 <<standard::voice::Voice>::generate_pipeline_samples+0x2231>
 2f609c9:	66 0f 29 74 24 20    	movapd %xmm6,0x20(%rsp)
 2f609cf:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f609d4:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f609d9:	f2 41 0f 5f f7       	maxsd  %xmm15,%xmm6
 2f609de:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f609e3:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f609e7:	0f 85 e2 00 00 00    	jne    2f60acf <<standard::voice::Voice>::generate_pipeline_samples+0x215f>
 2f609ed:	0f 8a dc 00 00 00    	jp     2f60acf <<standard::voice::Voice>::generate_pipeline_samples+0x215f>
 2f609f3:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f609f8:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f609fc:	66 41 0f 28 ed       	movapd %xmm13,%xmm5
 2f60a01:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f60a05:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f60a09:	0f 85 c0 00 00 00    	jne    2f60acf <<standard::voice::Voice>::generate_pipeline_samples+0x215f>
 2f60a0f:	0f 8a ba 00 00 00    	jp     2f60acf <<standard::voice::Voice>::generate_pipeline_samples+0x215f>
 2f60a15:	66 0f 28 6c 24 20    	movapd 0x20(%rsp),%xmm5
 2f60a1b:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f60a1f:	0f 85 1c 01 00 00    	jne    2f60b41 <<standard::voice::Voice>::generate_pipeline_samples+0x21d1>
 2f60a25:	0f 8a 16 01 00 00    	jp     2f60b41 <<standard::voice::Voice>::generate_pipeline_samples+0x21d1>
 2f60a2b:	48 c7 85 88 00 00 00 	movq   $0x1,0x88(%rbp)
 2f60a32:	01 00 00 00 
 2f60a36:	f2 44 0f 11 bd 90 00 	movsd  %xmm15,0x90(%rbp)
 2f60a3d:	00 00 
 2f60a3f:	f2 0f 11 ad 98 00 00 	movsd  %xmm5,0x98(%rbp)
 2f60a46:	00 
 2f60a47:	f2 44 0f 11 9d a0 00 	movsd  %xmm11,0xa0(%rbp)
 2f60a4e:	00 00 
 2f60a50:	e9 4c 01 00 00       	jmp    2f60ba1 <<standard::voice::Voice>::generate_pipeline_samples+0x2231>
 2f60a55:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f60a5c:	00 00 00 00 
 2f60a60:	49 83 3c 24 00       	cmpq   $0x0,(%r12)
 2f60a65:	0f 84 6d fc ff ff    	je     2f606d8 <<standard::voice::Voice>::generate_pipeline_samples+0x1d68>
 2f60a6b:	31 d2                	xor    %edx,%edx
 2f60a6d:	31 c0                	xor    %eax,%eax
 2f60a6f:	eb 18                	jmp    2f60a89 <<standard::voice::Voice>::generate_pipeline_samples+0x2119>
 2f60a71:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60a78:	0f 1f 84 00 00 00 00 
 2f60a7f:	00 
 2f60a80:	66 0f 11 7a 38       	movupd %xmm7,0x38(%rdx)
 2f60a85:	48 83 c2 48          	add    $0x48,%rdx
 2f60a89:	48 85 d2             	test   %rdx,%rdx
 2f60a8c:	74 05                	je     2f60a93 <<standard::voice::Voice>::generate_pipeline_samples+0x2123>
 2f60a8e:	48 39 ca             	cmp    %rcx,%rdx
 2f60a91:	75 ed                	jne    2f60a80 <<standard::voice::Voice>::generate_pipeline_samples+0x2110>
 2f60a93:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f60a99:	0f 84 31 fc ff ff    	je     2f606d0 <<standard::voice::Voice>::generate_pipeline_samples+0x1d60>
 2f60a9f:	49 8d 14 04          	lea    (%r12,%rax,1),%rdx
 2f60aa3:	49 8d 0c 04          	lea    (%r12,%rax,1),%rcx
 2f60aa7:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f60aae:	48 05 90 00 00 00    	add    $0x90,%rax
 2f60ab4:	eb ca                	jmp    2f60a80 <<standard::voice::Voice>::generate_pipeline_samples+0x2110>
 2f60ab6:	66 0f 29 74 24 20    	movapd %xmm6,0x20(%rsp)
 2f60abc:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f60ac1:	f2 41 0f 5f c7       	maxsd  %xmm15,%xmm0
 2f60ac6:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f60acb:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f60acf:	f2 41 0f 5e cb       	divsd  %xmm11,%xmm1
 2f60ad4:	f2 0f 59 0d 04 5c 0a 	mulsd  -0x2f5a3fc(%rip),%xmm1        # 66e0 <__abi_tag+0x63e4>
 2f60adb:	fd 
 2f60adc:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f60ae0:	66 44 0f 29 74 24 60 	movapd %xmm14,0x60(%rsp)
 2f60ae7:	f2 44 0f 11 7c 24 40 	movsd  %xmm15,0x40(%rsp)
 2f60aee:	ff 15 14 85 05 00    	call   *0x58514(%rip)        # 2fb9008 <tan@GLIBC_2.2.5>
 2f60af4:	f2 44 0f 10 7c 24 40 	movsd  0x40(%rsp),%xmm15
 2f60afb:	66 44 0f 28 74 24 60 	movapd 0x60(%rsp),%xmm14
 2f60b02:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f60b07:	f2 44 0f 10 2d e0 59 	movsd  -0x2f5a620(%rip),%xmm13        # 64f0 <__abi_tag+0x61f4>
 2f60b0e:	0a fd 
 2f60b10:	f2 44 0f 10 15 8f 5b 	movsd  -0x2f5a471(%rip),%xmm10        # 66a8 <__abi_tag+0x63ac>
 2f60b17:	0a fd 
 2f60b19:	66 44 0f 28 0d ce 5b 	movapd -0x2f5a432(%rip),%xmm9        # 66f0 <__abi_tag+0x63f4>
 2f60b20:	0a fd 
 2f60b22:	f2 44 0f 10 05 dd 59 	movsd  -0x2f5a623(%rip),%xmm8        # 6508 <__abi_tag+0x620c>
 2f60b29:	0a fd 
 2f60b2b:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f60b30:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60b34:	f2 44 0f 10 5c 24 10 	movsd  0x10(%rsp),%xmm11
 2f60b3b:	66 0f 28 6c 24 20    	movapd 0x20(%rsp),%xmm5
 2f60b41:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
 2f60b46:	f2 0f 5e dd          	divsd  %xmm5,%xmm3
 2f60b4a:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f60b4e:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f60b52:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f60b56:	f2 41 0f 58 c8       	addsd  %xmm8,%xmm1
 2f60b5b:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
 2f60b60:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f60b64:	48 c7 85 88 00 00 00 	movq   $0x1,0x88(%rbp)
 2f60b6b:	01 00 00 00 
 2f60b6f:	f2 44 0f 11 bd 90 00 	movsd  %xmm15,0x90(%rbp)
 2f60b76:	00 00 
 2f60b78:	f2 0f 11 ad 98 00 00 	movsd  %xmm5,0x98(%rbp)
 2f60b7f:	00 
 2f60b80:	f2 44 0f 11 9d a0 00 	movsd  %xmm11,0xa0(%rbp)
 2f60b87:	00 00 
 2f60b89:	f2 0f 11 85 a8 00 00 	movsd  %xmm0,0xa8(%rbp)
 2f60b90:	00 
 2f60b91:	f2 0f 11 9d b0 00 00 	movsd  %xmm3,0xb0(%rbp)
 2f60b98:	00 
 2f60b99:	f2 0f 11 95 b8 00 00 	movsd  %xmm2,0xb8(%rbp)
 2f60ba0:	00 
 2f60ba1:	49 d1 ef             	shr    %r15
 2f60ba4:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f60ba8:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f60bac:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f60bb0:	49 83 ff 01          	cmp    $0x1,%r15
 2f60bb4:	66 44 0f 28 05 83 5b 	movapd -0x2f5a47d(%rip),%xmm8        # 6740 <__abi_tag+0x6444>
 2f60bbb:	0a fd 
 2f60bbd:	0f 84 ed 00 00 00    	je     2f60cb0 <<standard::voice::Voice>::generate_pipeline_samples+0x2340>
 2f60bc3:	4d 85 ff             	test   %r15,%r15
 2f60bc6:	0f 85 e5 01 00 00    	jne    2f60db1 <<standard::voice::Voice>::generate_pipeline_samples+0x2441>
 2f60bcc:	4d 29 fe             	sub    %r15,%r14
 2f60bcf:	49 ff c6             	inc    %r14
 2f60bd2:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
 2f60bd6:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
 2f60bdd:	00 
 2f60bde:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f60be2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60be9:	1f 84 00 00 00 00 00 
 2f60bf0:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f60bf4:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f60bfb:	00 
 2f60bfc:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f60c01:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f60c08:	00 
 2f60c09:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f60c0d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f60c11:	66 44 0f 5c f1       	subpd  %xmm1,%xmm14
 2f60c16:	66 44 0f 5c f5       	subpd  %xmm5,%xmm14
 2f60c1b:	66 44 0f 59 f2       	mulpd  %xmm2,%xmm14
 2f60c20:	66 44 0f 59 f0       	mulpd  %xmm0,%xmm14
 2f60c25:	66 44 0f 58 f4       	addpd  %xmm4,%xmm14
 2f60c2a:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f60c2e:	66 41 0f 59 ce       	mulpd  %xmm14,%xmm1
 2f60c33:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f60c37:	66 45 0f 58 f6       	addpd  %xmm14,%xmm14
 2f60c3c:	66 44 0f 5c f4       	subpd  %xmm4,%xmm14
 2f60c41:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f60c45:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f60c49:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f60c4d:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f60c52:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f60c57:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f60c5d:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f60c61:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f60c66:	66 41 0f c2 f0 02    	cmplepd %xmm8,%xmm6
 2f60c6c:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f60c70:	66 44 0f 54 f6       	andpd  %xmm6,%xmm14
 2f60c75:	66 0f 54 e6          	andpd  %xmm6,%xmm4
 2f60c79:	66 41 0f 28 ee       	movapd %xmm14,%xmm5
 2f60c7e:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f60c82:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f60c86:	66 44 0f 15 f4       	unpckhpd %xmm4,%xmm14
 2f60c8b:	66 44 0f 11 b0 90 00 	movupd %xmm14,0x90(%rax)
 2f60c92:	00 00 
 2f60c94:	66 44 0f 28 f6       	movapd %xmm6,%xmm14
 2f60c99:	66 44 0f 54 f1       	andpd  %xmm1,%xmm14
 2f60c9e:	48 83 c0 48          	add    $0x48,%rax
 2f60ca2:	49 ff ce             	dec    %r14
 2f60ca5:	0f 85 45 ff ff ff    	jne    2f60bf0 <<standard::voice::Voice>::generate_pipeline_samples+0x2280>
 2f60cab:	e9 28 fa ff ff       	jmp    2f606d8 <<standard::voice::Voice>::generate_pipeline_samples+0x1d68>
 2f60cb0:	f2 0f 10 8d c0 00 00 	movsd  0xc0(%rbp),%xmm1
 2f60cb7:	00 
 2f60cb8:	f2 0f 10 ad c8 00 00 	movsd  0xc8(%rbp),%xmm5
 2f60cbf:	00 
 2f60cc0:	66 0f 16 8d 50 01 00 	movhpd 0x150(%rbp),%xmm1
 2f60cc7:	00 
 2f60cc8:	66 0f 16 ad 58 01 00 	movhpd 0x158(%rbp),%xmm5
 2f60ccf:	00 
 2f60cd0:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f60cd4:	66 0f 59 e1          	mulpd  %xmm1,%xmm4
 2f60cd8:	66 44 0f 5c f4       	subpd  %xmm4,%xmm14
 2f60cdd:	66 44 0f 5c f5       	subpd  %xmm5,%xmm14
 2f60ce2:	66 44 0f 59 f2       	mulpd  %xmm2,%xmm14
 2f60ce7:	66 0f 28 e0          	movapd %xmm0,%xmm4
 2f60ceb:	66 41 0f 59 e6       	mulpd  %xmm14,%xmm4
 2f60cf0:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f60cf4:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f60cf8:	66 0f 59 f4          	mulpd  %xmm4,%xmm6
 2f60cfc:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f60d00:	66 0f 58 e4          	addpd  %xmm4,%xmm4
 2f60d04:	66 0f 5c e1          	subpd  %xmm1,%xmm4
 2f60d08:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f60d0c:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f60d10:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f60d14:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f60d19:	66 41 0f c2 e8 02    	cmplepd %xmm8,%xmm5
 2f60d1f:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f60d23:	66 41 0f 54 c9       	andpd  %xmm9,%xmm1
 2f60d28:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f60d2e:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f60d32:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f60d36:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f60d3a:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f60d3e:	66 0f 14 ee          	unpcklpd %xmm6,%xmm5
 2f60d42:	66 0f 11 ad c0 00 00 	movupd %xmm5,0xc0(%rbp)
 2f60d49:	00 
 2f60d4a:	66 0f 15 e6          	unpckhpd %xmm6,%xmm4
 2f60d4e:	66 0f 11 a5 50 01 00 	movupd %xmm4,0x150(%rbp)
 2f60d55:	00 
 2f60d56:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f60d5b:	4d 85 f6             	test   %r14,%r14
 2f60d5e:	0f 84 7e f9 ff ff    	je     2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f60d64:	f2 0f 10 a5 08 01 00 	movsd  0x108(%rbp),%xmm4
 2f60d6b:	00 
 2f60d6c:	f2 0f 10 ad 10 01 00 	movsd  0x110(%rbp),%xmm5
 2f60d73:	00 
 2f60d74:	66 0f 16 a5 98 01 00 	movhpd 0x198(%rbp),%xmm4
 2f60d7b:	00 
 2f60d7c:	66 0f 16 ad a0 01 00 	movhpd 0x1a0(%rbp),%xmm5
 2f60d83:	00 
 2f60d84:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f60d88:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f60d8c:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f60d90:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60d94:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f60d98:	66 0f 59 da          	mulpd  %xmm2,%xmm3
 2f60d9c:	66 0f 58 dc          	addpd  %xmm4,%xmm3
 2f60da0:	66 0f 59 c3          	mulpd  %xmm3,%xmm0
 2f60da4:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f60da8:	66 0f 58 db          	addpd  %xmm3,%xmm3
 2f60dac:	e9 00 01 00 00       	jmp    2f60eb1 <<standard::voice::Voice>::generate_pipeline_samples+0x2541>
 2f60db1:	f2 0f 10 8d c0 00 00 	movsd  0xc0(%rbp),%xmm1
 2f60db8:	00 
 2f60db9:	f2 0f 10 a5 c8 00 00 	movsd  0xc8(%rbp),%xmm4
 2f60dc0:	00 
 2f60dc1:	66 0f 16 8d 50 01 00 	movhpd 0x150(%rbp),%xmm1
 2f60dc8:	00 
 2f60dc9:	66 0f 16 a5 58 01 00 	movhpd 0x158(%rbp),%xmm4
 2f60dd0:	00 
 2f60dd1:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f60dd5:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f60dd9:	66 44 0f 5c f5       	subpd  %xmm5,%xmm14
 2f60dde:	66 44 0f 5c f4       	subpd  %xmm4,%xmm14
 2f60de3:	66 44 0f 59 f2       	mulpd  %xmm2,%xmm14
 2f60de8:	66 44 0f 59 f0       	mulpd  %xmm0,%xmm14
 2f60ded:	66 44 0f 58 f1       	addpd  %xmm1,%xmm14
 2f60df2:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f60df6:	66 41 0f 59 ee       	mulpd  %xmm14,%xmm5
 2f60dfb:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f60dff:	66 41 0f 28 f6       	movapd %xmm14,%xmm6
 2f60e04:	66 41 0f 58 f6       	addpd  %xmm14,%xmm6
 2f60e09:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f60e0d:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f60e11:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f60e15:	66 0f 28 e6          	movapd %xmm6,%xmm4
 2f60e19:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f60e1e:	66 41 0f c2 e0 02    	cmplepd %xmm8,%xmm4
 2f60e24:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f60e28:	66 41 0f 54 c9       	andpd  %xmm9,%xmm1
 2f60e2d:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f60e33:	66 0f 54 cc          	andpd  %xmm4,%xmm1
 2f60e37:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f60e3b:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f60e3f:	66 0f 28 e6          	movapd %xmm6,%xmm4
 2f60e43:	66 0f 14 e5          	unpcklpd %xmm5,%xmm4
 2f60e47:	66 0f 11 a5 c0 00 00 	movupd %xmm4,0xc0(%rbp)
 2f60e4e:	00 
 2f60e4f:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f60e53:	66 0f 11 b5 50 01 00 	movupd %xmm6,0x150(%rbp)
 2f60e5a:	00 
 2f60e5b:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f60e60:	4d 85 f6             	test   %r14,%r14
 2f60e63:	0f 84 79 f8 ff ff    	je     2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f60e69:	f2 0f 10 a5 08 01 00 	movsd  0x108(%rbp),%xmm4
 2f60e70:	00 
 2f60e71:	f2 0f 10 ad 10 01 00 	movsd  0x110(%rbp),%xmm5
 2f60e78:	00 
 2f60e79:	66 0f 16 a5 98 01 00 	movhpd 0x198(%rbp),%xmm4
 2f60e80:	00 
 2f60e81:	66 0f 16 ad a0 01 00 	movhpd 0x1a0(%rbp),%xmm5
 2f60e88:	00 
 2f60e89:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f60e8d:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f60e91:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f60e95:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f60e99:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f60e9d:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f60ea1:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f60ea5:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f60ea9:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f60ead:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f60eb1:	66 0f 5c dc          	subpd  %xmm4,%xmm3
 2f60eb5:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f60eb9:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f60ebd:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f60ec1:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f60ec6:	66 41 0f c2 e0 02    	cmplepd %xmm8,%xmm4
 2f60ecc:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f60ed0:	66 41 0f 54 c9       	andpd  %xmm9,%xmm1
 2f60ed5:	66 41 0f c2 c8 02    	cmplepd %xmm8,%xmm1
 2f60edb:	66 0f 54 cc          	andpd  %xmm4,%xmm1
 2f60edf:	66 0f 54 d9          	andpd  %xmm1,%xmm3
 2f60ee3:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f60ee7:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f60eeb:	66 0f 14 e0          	unpcklpd %xmm0,%xmm4
 2f60eef:	66 0f 11 a5 08 01 00 	movupd %xmm4,0x108(%rbp)
 2f60ef6:	00 
 2f60ef7:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f60efb:	66 0f 11 9d 98 01 00 	movupd %xmm3,0x198(%rbp)
 2f60f02:	00 
 2f60f03:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60f07:	e9 d6 f7 ff ff       	jmp    2f606e2 <<standard::voice::Voice>::generate_pipeline_samples+0x1d72>
 2f60f0c:	ba 00 01 00 00       	mov    $0x100,%edx
 2f60f11:	48 8d 9c 24 70 01 00 	lea    0x170(%rsp),%rbx
 2f60f18:	00 
 2f60f19:	48 89 df             	mov    %rbx,%rdi
 2f60f1c:	48 8d b4 24 80 03 00 	lea    0x380(%rsp),%rsi
 2f60f23:	00 
 2f60f24:	ff 15 ee 80 05 00    	call   *0x580ee(%rip)        # 2fb9018 <memcpy@GLIBC_2.14>
 2f60f2a:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60f2e:	66 0f 11 bb 00 01 00 	movupd %xmm7,0x100(%rbx)
 2f60f35:	00 
 2f60f36:	48 8b b4 24 d0 00 00 	mov    0xd0(%rsp),%rsi
 2f60f3d:	00 
 2f60f3e:	48 83 fe 3f          	cmp    $0x3f,%rsi
 2f60f42:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
 2f60f47:	77 04                	ja     2f60f4d <<standard::voice::Voice>::generate_pipeline_samples+0x25dd>
 2f60f49:	31 f6                	xor    %esi,%esi
 2f60f4b:	eb 67                	jmp    2f60fb4 <<standard::voice::Voice>::generate_pipeline_samples+0x2644>
 2f60f4d:	48 c1 ee 04          	shr    $0x4,%rsi
 2f60f51:	48 83 fe 20          	cmp    $0x20,%rsi
 2f60f55:	b8 20 00 00 00       	mov    $0x20,%eax
 2f60f5a:	48 0f 43 f0          	cmovae %rax,%rsi
 2f60f5e:	83 e6 3e             	and    $0x3e,%esi
 2f60f61:	89 f0                	mov    %esi,%eax
 2f60f63:	c1 e0 04             	shl    $0x4,%eax
 2f60f66:	48 01 d0             	add    %rdx,%rax
 2f60f69:	48 83 c2 10          	add    $0x10,%rdx
 2f60f6d:	31 c9                	xor    %ecx,%ecx
 2f60f6f:	90                   	nop
 2f60f70:	f2 0f 10 84 cc 70 01 	movsd  0x170(%rsp,%rcx,8),%xmm0
 2f60f77:	00 00 
 2f60f79:	f2 0f 10 8c cc 78 01 	movsd  0x178(%rsp,%rcx,8),%xmm1
 2f60f80:	00 00 
 2f60f82:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f60f86:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f60f8a:	66 0f 10 52 f0       	movupd -0x10(%rdx),%xmm2
 2f60f8f:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f60f93:	66 0f 10 02          	movupd (%rdx),%xmm0
 2f60f97:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f60f9b:	66 0f 11 52 f0       	movupd %xmm2,-0x10(%rdx)
 2f60fa0:	66 0f 11 02          	movupd %xmm0,(%rdx)
 2f60fa4:	48 83 c1 02          	add    $0x2,%rcx
 2f60fa8:	48 83 c2 20          	add    $0x20,%rdx
 2f60fac:	48 39 ce             	cmp    %rcx,%rsi
 2f60faf:	75 bf                	jne    2f60f70 <<standard::voice::Voice>::generate_pipeline_samples+0x2600>
 2f60fb1:	48 89 c2             	mov    %rax,%rdx
 2f60fb4:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f60fb9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 2f60fc0:	48 83 fe 20          	cmp    $0x20,%rsi
 2f60fc4:	0f 84 36 db ff ff    	je     2f5eb00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f60fca:	66 0f 10 02          	movupd (%rdx),%xmm0
 2f60fce:	f2 0f 10 8c f4 70 01 	movsd  0x170(%rsp,%rsi,8),%xmm1
 2f60fd5:	00 00 
 2f60fd7:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f60fdb:	66 0f 59 c8          	mulpd  %xmm0,%xmm1
 2f60fdf:	66 0f 11 0a          	movupd %xmm1,(%rdx)
 2f60fe3:	48 83 c2 10          	add    $0x10,%rdx
 2f60fe7:	48 ff c6             	inc    %rsi
 2f60fea:	48 39 ca             	cmp    %rcx,%rdx
 2f60fed:	75 d1                	jne    2f60fc0 <<standard::voice::Voice>::generate_pipeline_samples+0x2650>
 2f60fef:	e9 0c db ff ff       	jmp    2f5eb00 <<standard::voice::Voice>::generate_pipeline_samples+0x190>
 2f60ff4:	48 8d 0d 15 59 05 00 	lea    0x55915(%rip),%rcx        # 2fb6910 <anon.3e7f41cc5fe64266a8da90a1248c1dc0.8.llvm.13038905082313233980>
 2f60ffb:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61000:	31 ff                	xor    %edi,%edi
 2f61002:	ff 15 08 80 05 00    	call   *0x58008(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f61008:	48 8d 0d a1 54 05 00 	lea    0x554a1(%rip),%rcx        # 2fb64b0 <__frame_dummy_init_array_entry+0xb0>
 2f6100f:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61014:	31 ff                	xor    %edi,%edi
 2f61016:	ff 15 f4 7f 05 00    	call   *0x57ff4(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6101c:	48 8d 0d 2d 54 05 00 	lea    0x5542d(%rip),%rcx        # 2fb6450 <__frame_dummy_init_array_entry+0x50>
 2f61023:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61028:	31 ff                	xor    %edi,%edi
 2f6102a:	ff 15 e0 7f 05 00    	call   *0x57fe0(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f61030:	48 8d 0d 01 54 05 00 	lea    0x55401(%rip),%rcx        # 2fb6438 <__frame_dummy_init_array_entry+0x38>
 2f61037:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6103c:	31 ff                	xor    %edi,%edi
 2f6103e:	ff 15 cc 7f 05 00    	call   *0x57fcc(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f61044:	48 8d 0d 7d 54 05 00 	lea    0x5547d(%rip),%rcx        # 2fb64c8 <__frame_dummy_init_array_entry+0xc8>
 2f6104b:	ba 20 00 00 00       	mov    $0x20,%edx
 2f61050:	31 ff                	xor    %edi,%edi
 2f61052:	4c 89 fe             	mov    %r15,%rsi
 2f61055:	ff 15 b5 7f 05 00    	call   *0x57fb5(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6105b:	48 8d 0d be 53 05 00 	lea    0x553be(%rip),%rcx        # 2fb6420 <__frame_dummy_init_array_entry+0x20>
 2f61062:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61067:	31 ff                	xor    %edi,%edi
 2f61069:	ff 15 a1 7f 05 00    	call   *0x57fa1(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6106f:	48 8d 15 0a 54 05 00 	lea    0x5540a(%rip),%rdx        # 2fb6480 <__frame_dummy_init_array_entry+0x80>
 2f61076:	bf 20 00 00 00       	mov    $0x20,%edi
 2f6107b:	be 20 00 00 00       	mov    $0x20,%esi
 2f61080:	ff 15 72 7f 05 00    	call   *0x57f72(%rip)        # 2fb8ff8 <_DYNAMIC+0x238>
 2f61086:	48 8d 15 0b 54 05 00 	lea    0x5540b(%rip),%rdx        # 2fb6498 <__frame_dummy_init_array_entry+0x98>
 2f6108d:	48 89 df             	mov    %rbx,%rdi
 2f61090:	48 8b 74 24 20       	mov    0x20(%rsp),%rsi
 2f61095:	ff 15 5d 7f 05 00    	call   *0x57f5d(%rip)        # 2fb8ff8 <_DYNAMIC+0x238>
 2f6109b:	48 8d 15 c6 53 05 00 	lea    0x553c6(%rip),%rdx        # 2fb6468 <__frame_dummy_init_array_entry+0x68>
 2f610a2:	bf 20 00 00 00       	mov    $0x20,%edi
 2f610a7:	be 20 00 00 00       	mov    $0x20,%esi
 2f610ac:	ff 15 46 7f 05 00    	call   *0x57f46(%rip)        # 2fb8ff8 <_DYNAMIC+0x238>
 2f610b2:	cc                   	int3
 2f610b3:	cc                   	int3
 2f610b4:	cc                   	int3
 2f610b5:	cc                   	int3
 2f610b6:	cc                   	int3
 2f610b7:	cc                   	int3
 2f610b8:	cc                   	int3
 2f610b9:	cc                   	int3
 2f610ba:	cc                   	int3
 2f610bb:	cc                   	int3
 2f610bc:	cc                   	int3
 2f610bd:	cc                   	int3
 2f610be:	cc                   	int3
 2f610bf:	cc                   	int3


0000000002f6a450 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>:
 2f6a450:	48 89 f0             	mov    %rsi,%rax
 2f6a453:	48 8b b6 80 02 00 00 	mov    0x280(%rsi),%rsi
 2f6a45a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6a45e:	0f 83 db 02 00 00    	jae    2f6a73f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2ef>
 2f6a464:	48 85 f6             	test   %rsi,%rsi
 2f6a467:	0f 84 a9 02 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a46d:	f2 0f 10 42 10       	movsd  0x10(%rdx),%xmm0
 2f6a472:	f2 0f 10 98 d8 01 00 	movsd  0x1d8(%rax),%xmm3
 2f6a479:	00 
 2f6a47a:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a47e:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a482:	f2 0f 10 88 18 03 00 	movsd  0x318(%rax),%xmm1
 2f6a489:	00 
 2f6a48a:	0f b6 88 50 03 00 00 	movzbl 0x350(%rax),%ecx
 2f6a491:	84 c9                	test   %cl,%cl
 2f6a493:	75 0a                	jne    2f6a49f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x4f>
 2f6a495:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a499:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f6a49d:	eb 08                	jmp    2f6a4a7 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x57>
 2f6a49f:	f2 0f 10 a0 10 02 00 	movsd  0x210(%rax),%xmm4
 2f6a4a6:	00 
 2f6a4a7:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f6a4ab:	f2 0f 10 0d 55 c0 09 	movsd  -0x2f63fab(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6a4b2:	fd 
 2f6a4b3:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a4b7:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a4bc:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a4c0:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a4c4:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a4c8:	f2 0f 11 90 10 02 00 	movsd  %xmm2,0x210(%rax)
 2f6a4cf:	00 
 2f6a4d0:	f2 0f 11 a0 18 02 00 	movsd  %xmm4,0x218(%rax)
 2f6a4d7:	00 
 2f6a4d8:	48 83 fe 01          	cmp    $0x1,%rsi
 2f6a4dc:	0f 84 34 02 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a4e2:	f2 0f 10 98 e0 01 00 	movsd  0x1e0(%rax),%xmm3
 2f6a4e9:	00 
 2f6a4ea:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a4ee:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a4f2:	f2 0f 10 a8 20 03 00 	movsd  0x320(%rax),%xmm5
 2f6a4f9:	00 
 2f6a4fa:	84 c9                	test   %cl,%cl
 2f6a4fc:	75 0a                	jne    2f6a508 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xb8>
 2f6a4fe:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a502:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a506:	eb 08                	jmp    2f6a510 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xc0>
 2f6a508:	f2 0f 10 a0 20 02 00 	movsd  0x220(%rax),%xmm4
 2f6a50f:	00 
 2f6a510:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a514:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a518:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a51d:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a521:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a525:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a529:	f2 0f 11 90 20 02 00 	movsd  %xmm2,0x220(%rax)
 2f6a530:	00 
 2f6a531:	f2 0f 11 a0 28 02 00 	movsd  %xmm4,0x228(%rax)
 2f6a538:	00 
 2f6a539:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6a53d:	0f 84 d3 01 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a543:	f2 0f 10 98 e8 01 00 	movsd  0x1e8(%rax),%xmm3
 2f6a54a:	00 
 2f6a54b:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a54f:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a553:	f2 0f 10 a8 28 03 00 	movsd  0x328(%rax),%xmm5
 2f6a55a:	00 
 2f6a55b:	84 c9                	test   %cl,%cl
 2f6a55d:	75 0a                	jne    2f6a569 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x119>
 2f6a55f:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a563:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a567:	eb 08                	jmp    2f6a571 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x121>
 2f6a569:	f2 0f 10 a0 30 02 00 	movsd  0x230(%rax),%xmm4
 2f6a570:	00 
 2f6a571:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a575:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a579:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a57e:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a582:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a586:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a58a:	f2 0f 11 90 30 02 00 	movsd  %xmm2,0x230(%rax)
 2f6a591:	00 
 2f6a592:	f2 0f 11 a0 38 02 00 	movsd  %xmm4,0x238(%rax)
 2f6a599:	00 
 2f6a59a:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6a59e:	0f 84 72 01 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a5a4:	f2 0f 10 98 f0 01 00 	movsd  0x1f0(%rax),%xmm3
 2f6a5ab:	00 
 2f6a5ac:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a5b0:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a5b4:	f2 0f 10 a8 30 03 00 	movsd  0x330(%rax),%xmm5
 2f6a5bb:	00 
 2f6a5bc:	84 c9                	test   %cl,%cl
 2f6a5be:	75 0a                	jne    2f6a5ca <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x17a>
 2f6a5c0:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a5c4:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a5c8:	eb 08                	jmp    2f6a5d2 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x182>
 2f6a5ca:	f2 0f 10 a0 40 02 00 	movsd  0x240(%rax),%xmm4
 2f6a5d1:	00 
 2f6a5d2:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a5d6:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a5da:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a5df:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a5e3:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a5e7:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a5eb:	f2 0f 11 90 40 02 00 	movsd  %xmm2,0x240(%rax)
 2f6a5f2:	00 
 2f6a5f3:	f2 0f 11 a0 48 02 00 	movsd  %xmm4,0x248(%rax)
 2f6a5fa:	00 
 2f6a5fb:	48 83 fe 04          	cmp    $0x4,%rsi
 2f6a5ff:	0f 84 11 01 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a605:	f2 0f 10 98 f8 01 00 	movsd  0x1f8(%rax),%xmm3
 2f6a60c:	00 
 2f6a60d:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a611:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a615:	f2 0f 10 a8 38 03 00 	movsd  0x338(%rax),%xmm5
 2f6a61c:	00 
 2f6a61d:	84 c9                	test   %cl,%cl
 2f6a61f:	75 0a                	jne    2f6a62b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1db>
 2f6a621:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a625:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a629:	eb 08                	jmp    2f6a633 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1e3>
 2f6a62b:	f2 0f 10 a0 50 02 00 	movsd  0x250(%rax),%xmm4
 2f6a632:	00 
 2f6a633:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a637:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a63b:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a640:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a644:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a648:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a64c:	f2 0f 11 90 50 02 00 	movsd  %xmm2,0x250(%rax)
 2f6a653:	00 
 2f6a654:	f2 0f 11 a0 58 02 00 	movsd  %xmm4,0x258(%rax)
 2f6a65b:	00 
 2f6a65c:	48 83 fe 05          	cmp    $0x5,%rsi
 2f6a660:	0f 84 b0 00 00 00    	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a666:	f2 0f 10 98 00 02 00 	movsd  0x200(%rax),%xmm3
 2f6a66d:	00 
 2f6a66e:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6a672:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f6a676:	f2 0f 10 a8 40 03 00 	movsd  0x340(%rax),%xmm5
 2f6a67d:	00 
 2f6a67e:	84 c9                	test   %cl,%cl
 2f6a680:	75 0a                	jne    2f6a68c <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x23c>
 2f6a682:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f6a686:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a68a:	eb 08                	jmp    2f6a694 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x244>
 2f6a68c:	f2 0f 10 a0 60 02 00 	movsd  0x260(%rax),%xmm4
 2f6a693:	00 
 2f6a694:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f6a698:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f6a69c:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f6a6a1:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f6a6a5:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f6a6a9:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6a6ad:	f2 0f 11 90 60 02 00 	movsd  %xmm2,0x260(%rax)
 2f6a6b4:	00 
 2f6a6b5:	f2 0f 11 a0 68 02 00 	movsd  %xmm4,0x268(%rax)
 2f6a6bc:	00 
 2f6a6bd:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6a6c1:	74 53                	je     2f6a716 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f6a6c3:	f2 0f 10 90 08 02 00 	movsd  0x208(%rax),%xmm2
 2f6a6ca:	00 
 2f6a6cb:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f6a6cf:	f2 0f 10 a0 48 03 00 	movsd  0x348(%rax),%xmm4
 2f6a6d6:	00 
 2f6a6d7:	84 c9                	test   %cl,%cl
 2f6a6d9:	75 0a                	jne    2f6a6e5 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x295>
 2f6a6db:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f6a6df:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f6a6e3:	eb 08                	jmp    2f6a6ed <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x29d>
 2f6a6e5:	f2 0f 10 98 70 02 00 	movsd  0x270(%rax),%xmm3
 2f6a6ec:	00 
 2f6a6ed:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
 2f6a6f1:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f6a6f5:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f6a6fa:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f6a6fe:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f6a702:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
 2f6a706:	f2 0f 11 80 70 02 00 	movsd  %xmm0,0x270(%rax)
 2f6a70d:	00 
 2f6a70e:	f2 0f 11 98 78 02 00 	movsd  %xmm3,0x278(%rax)
 2f6a715:	00 
 2f6a716:	c6 80 50 03 00 00 01 	movb   $0x1,0x350(%rax)
 2f6a71d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f6a721:	66 0f 11 47 20       	movupd %xmm0,0x20(%rdi)
 2f6a726:	66 0f 11 47 10       	movupd %xmm0,0x10(%rdi)
 2f6a72b:	66 0f 11 07          	movupd %xmm0,(%rdi)
 2f6a72f:	48 c7 47 30 00 00 00 	movq   $0x0,0x30(%rdi)
 2f6a736:	00 
 2f6a737:	48 89 77 38          	mov    %rsi,0x38(%rdi)
 2f6a73b:	48 89 f8             	mov    %rdi,%rax
 2f6a73e:	c3                   	ret
 2f6a73f:	50                   	push   %rax
 2f6a740:	48 8d 0d 99 c1 04 00 	lea    0x4c199(%rip),%rcx        # 2fb68e0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x48>
 2f6a747:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6a74c:	31 ff                	xor    %edi,%edi
 2f6a74e:	ff 15 bc e8 04 00    	call   *0x4e8bc(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6a754:	cc                   	int3
 2f6a755:	cc                   	int3
 2f6a756:	cc                   	int3
 2f6a757:	cc                   	int3
 2f6a758:	cc                   	int3
 2f6a759:	cc                   	int3
 2f6a75a:	cc                   	int3
 2f6a75b:	cc                   	int3
 2f6a75c:	cc                   	int3
 2f6a75d:	cc                   	int3
 2f6a75e:	cc                   	int3
 2f6a75f:	cc                   	int3


0000000002f6a760 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>:
 2f6a760:	55                   	push   %rbp
 2f6a761:	41 57                	push   %r15
 2f6a763:	41 56                	push   %r14
 2f6a765:	41 55                	push   %r13
 2f6a767:	41 54                	push   %r12
 2f6a769:	53                   	push   %rbx
 2f6a76a:	48 81 ec b8 00 00 00 	sub    $0xb8,%rsp
 2f6a771:	48 8b 9e 80 02 00 00 	mov    0x280(%rsi),%rbx
 2f6a778:	48 83 fb 08          	cmp    $0x8,%rbx
 2f6a77c:	0f 83 19 0c 00 00    	jae    2f6b39b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xc3b>
 2f6a782:	49 89 f7             	mov    %rsi,%r15
 2f6a785:	49 89 fe             	mov    %rdi,%r14
 2f6a788:	48 85 db             	test   %rbx,%rbx
 2f6a78b:	74 4d                	je     2f6a7da <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x7a>
 2f6a78d:	f2 0f 10 5a 10       	movsd  0x10(%rdx),%xmm3
 2f6a792:	49 8d 47 18          	lea    0x18(%r15),%rax
 2f6a796:	f2 41 0f 10 87 d8 01 	movsd  0x1d8(%r15),%xmm0
 2f6a79d:	00 00 
 2f6a79f:	f2 41 0f 10 8f 18 03 	movsd  0x318(%r15),%xmm1
 2f6a7a6:	00 00 
 2f6a7a8:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6a7ac:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6a7b2:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f6a7b6:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6a7bd:	00 
 2f6a7be:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6a7c4:	74 21                	je     2f6a7e7 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x87>
 2f6a7c6:	f2 41 0f 10 af 10 02 	movsd  0x210(%r15),%xmm5
 2f6a7cd:	00 00 
 2f6a7cf:	f2 41 0f 10 87 18 02 	movsd  0x218(%r15),%xmm0
 2f6a7d6:	00 00 
 2f6a7d8:	eb 21                	jmp    2f6a7fb <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x9b>
 2f6a7da:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6a7de:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6a7e2:	e9 84 01 00 00       	jmp    2f6a96b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x20b>
 2f6a7e7:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f6a7eb:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6a7ef:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6a7f3:	66 0f 28 c4          	movapd %xmm4,%xmm0
 2f6a7f7:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6a7fb:	0f 10 08             	movups (%rax),%xmm1
 2f6a7fe:	0f 10 50 10          	movups 0x10(%rax),%xmm2
 2f6a802:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6a807:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6a80c:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6a812:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6a817:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6a81d:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f6a821:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6a825:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6a829:	76 13                	jbe    2f6a83e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xde>
 2f6a82b:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6a831:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6a836:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6a83a:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6a83e:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6a842:	76 0d                	jbe    2f6a851 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xf1>
 2f6a844:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6a849:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6a84f:	eb 04                	jmp    2f6a855 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xf5>
 2f6a851:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6a855:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6a85b:	f2 0f 11 64 24 20    	movsd  %xmm4,0x20(%rsp)
 2f6a861:	f2 0f 11 9c 24 88 00 	movsd  %xmm3,0x88(%rsp)
 2f6a868:	00 00 
 2f6a86a:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6a86e:	76 0b                	jbe    2f6a87b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x11b>
 2f6a870:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6a876:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6a87b:	4c 8d 64 24 08       	lea    0x8(%rsp),%r12
 2f6a880:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6a887:	00 
 2f6a888:	49 89 e5             	mov    %rsp,%r13
 2f6a88b:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6a892:	00 
 2f6a893:	48 8d 6c 24 38       	lea    0x38(%rsp),%rbp
 2f6a898:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6a89f:	00 
 2f6a8a0:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6a8a5:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6a8ac:	00 
 2f6a8ad:	e8 ee 26 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6a8b2:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f6a8b6:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6a8bc:	f2 0f 10 4c 24 68    	movsd  0x68(%rsp),%xmm1
 2f6a8c2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6a8c6:	66 0f 2e c2          	ucomisd %xmm2,%xmm0
 2f6a8ca:	75 02                	jne    2f6a8ce <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x16e>
 2f6a8cc:	7b 4c                	jnp    2f6a91a <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x1ba>
 2f6a8ce:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6a8d3:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6a8da:	00 
 2f6a8db:	f2 0f 11 8c 24 80 00 	movsd  %xmm1,0x80(%rsp)
 2f6a8e2:	00 00 
 2f6a8e4:	f2 0f 11 5c 24 48    	movsd  %xmm3,0x48(%rsp)
 2f6a8ea:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f6a8f0:	e8 ab 26 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6a8f5:	f2 0f 10 5c 24 48    	movsd  0x48(%rsp),%xmm3
 2f6a8fb:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6a8ff:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6a906:	00 00 
 2f6a908:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f6a90c:	f2 0f 10 64 24 30    	movsd  0x30(%rsp),%xmm4
 2f6a912:	f2 0f 59 e0          	mulsd  %xmm0,%xmm4
 2f6a916:	f2 0f 58 dc          	addsd  %xmm4,%xmm3
 2f6a91a:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f6a91e:	f2 0f 10 64 24 18    	movsd  0x18(%rsp),%xmm4
 2f6a924:	f2 0f 58 64 24 28    	addsd  0x28(%rsp),%xmm4
 2f6a92a:	f2 0f 10 1d d6 bb 09 	movsd  -0x2f6442a(%rip),%xmm3        # 6508 <__abi_tag+0x620c>
 2f6a931:	fd 
 2f6a932:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6a936:	f2 0f c2 c4 02       	cmplesd %xmm4,%xmm0
 2f6a93b:	66 0f 54 c3          	andpd  %xmm3,%xmm0
 2f6a93f:	f2 0f 10 5c 24 20    	movsd  0x20(%rsp),%xmm3
 2f6a945:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f6a949:	f2 0f 10 64 24 10    	movsd  0x10(%rsp),%xmm4
 2f6a94f:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f6a953:	f2 41 0f 11 9f 10 02 	movsd  %xmm3,0x210(%r15)
 2f6a95a:	00 00 
 2f6a95c:	f2 41 0f 11 a7 18 02 	movsd  %xmm4,0x218(%r15)
 2f6a963:	00 00 
 2f6a965:	48 83 fb 01          	cmp    $0x1,%rbx
 2f6a969:	75 5e                	jne    2f6a9c9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x269>
 2f6a96b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6a96f:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6a973:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6a977:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6a97b:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6a97f:	41 c6 87 50 03 00 00 	movb   $0x1,0x350(%r15)
 2f6a986:	01 
 2f6a987:	f2 41 0f 11 0e       	movsd  %xmm1,(%r14)
 2f6a98c:	f2 41 0f 11 56 08    	movsd  %xmm2,0x8(%r14)
 2f6a992:	f2 41 0f 11 5e 10    	movsd  %xmm3,0x10(%r14)
 2f6a998:	f2 41 0f 11 66 18    	movsd  %xmm4,0x18(%r14)
 2f6a99e:	f2 41 0f 11 6e 20    	movsd  %xmm5,0x20(%r14)
 2f6a9a4:	f2 41 0f 11 7e 28    	movsd  %xmm7,0x28(%r14)
 2f6a9aa:	f2 41 0f 11 76 30    	movsd  %xmm6,0x30(%r14)
 2f6a9b0:	49 89 5e 38          	mov    %rbx,0x38(%r14)
 2f6a9b4:	4c 89 f0             	mov    %r14,%rax
 2f6a9b7:	48 81 c4 b8 00 00 00 	add    $0xb8,%rsp
 2f6a9be:	5b                   	pop    %rbx
 2f6a9bf:	41 5c                	pop    %r12
 2f6a9c1:	41 5d                	pop    %r13
 2f6a9c3:	41 5e                	pop    %r14
 2f6a9c5:	41 5f                	pop    %r15
 2f6a9c7:	5d                   	pop    %rbp
 2f6a9c8:	c3                   	ret
 2f6a9c9:	f2 41 0f 10 87 e0 01 	movsd  0x1e0(%r15),%xmm0
 2f6a9d0:	00 00 
 2f6a9d2:	f2 41 0f 10 97 20 03 	movsd  0x320(%r15),%xmm2
 2f6a9d9:	00 00 
 2f6a9db:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6a9e2:	00 00 
 2f6a9e4:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6a9ea:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6a9ee:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6a9f5:	00 
 2f6a9f6:	f2 0f 11 8c 24 80 00 	movsd  %xmm1,0x80(%rsp)
 2f6a9fd:	00 00 
 2f6a9ff:	f2 0f 11 54 24 28    	movsd  %xmm2,0x28(%rsp)
 2f6aa05:	74 14                	je     2f6aa1b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x2bb>
 2f6aa07:	f2 41 0f 10 a7 20 02 	movsd  0x220(%r15),%xmm4
 2f6aa0e:	00 00 
 2f6aa10:	f2 41 0f 10 87 28 02 	movsd  0x228(%r15),%xmm0
 2f6aa17:	00 00 
 2f6aa19:	eb 18                	jmp    2f6aa33 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x2d3>
 2f6aa1b:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6aa1f:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f6aa23:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f6aa27:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6aa2b:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6aa2f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6aa33:	41 0f 10 4f 38       	movups 0x38(%r15),%xmm1
 2f6aa38:	41 0f 10 57 48       	movups 0x48(%r15),%xmm2
 2f6aa3d:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6aa42:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6aa47:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6aa4d:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6aa52:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6aa58:	66 0f 2e dc          	ucomisd %xmm4,%xmm3
 2f6aa5c:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6aa60:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6aa64:	76 13                	jbe    2f6aa79 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x319>
 2f6aa66:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6aa6c:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6aa71:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6aa75:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6aa79:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6aa7d:	76 1f                	jbe    2f6aa9e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x33e>
 2f6aa7f:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6aa84:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6aa8a:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6aa90:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6aa96:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6aa9a:	77 18                	ja     2f6aab4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x354>
 2f6aa9c:	eb 21                	jmp    2f6aabf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x35f>
 2f6aa9e:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6aaa2:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6aaa8:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6aaae:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6aab2:	76 0b                	jbe    2f6aabf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x35f>
 2f6aab4:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6aaba:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6aabf:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6aac6:	00 
 2f6aac7:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6aace:	00 
 2f6aacf:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6aad6:	00 
 2f6aad7:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6aadc:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6aae3:	00 
 2f6aae4:	e8 b7 24 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6aae9:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6aaed:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6aaf3:	f2 0f 10 54 24 68    	movsd  0x68(%rsp),%xmm2
 2f6aaf9:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6aafd:	66 0f 2e c3          	ucomisd %xmm3,%xmm0
 2f6ab01:	75 02                	jne    2f6ab05 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x3a5>
 2f6ab03:	7b 46                	jnp    2f6ab4b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x3eb>
 2f6ab05:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6ab0a:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6ab11:	00 
 2f6ab12:	f2 0f 11 54 24 48    	movsd  %xmm2,0x48(%rsp)
 2f6ab18:	f2 0f 11 4c 24 30    	movsd  %xmm1,0x30(%rsp)
 2f6ab1e:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f6ab24:	e8 77 24 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6ab29:	f2 0f 10 4c 24 30    	movsd  0x30(%rsp),%xmm1
 2f6ab2f:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6ab33:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6ab39:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ab3d:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6ab43:	f2 0f 59 e0          	mulsd  %xmm0,%xmm4
 2f6ab47:	f2 0f 58 cc          	addsd  %xmm4,%xmm1
 2f6ab4b:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
 2f6ab4f:	f2 0f 10 64 24 18    	movsd  0x18(%rsp),%xmm4
 2f6ab55:	f2 0f 58 64 24 28    	addsd  0x28(%rsp),%xmm4
 2f6ab5b:	f2 0f 10 0d a5 b9 09 	movsd  -0x2f6465b(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6ab62:	fd 
 2f6ab63:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6ab67:	f2 0f c2 c4 02       	cmplesd %xmm4,%xmm0
 2f6ab6c:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6ab70:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6ab76:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6ab7a:	f2 0f 10 64 24 10    	movsd  0x10(%rsp),%xmm4
 2f6ab80:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
 2f6ab84:	f2 41 0f 11 8f 20 02 	movsd  %xmm1,0x220(%r15)
 2f6ab8b:	00 00 
 2f6ab8d:	f2 41 0f 11 a7 28 02 	movsd  %xmm4,0x228(%r15)
 2f6ab94:	00 00 
 2f6ab96:	48 83 fb 02          	cmp    $0x2,%rbx
 2f6ab9a:	75 1e                	jne    2f6abba <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x45a>
 2f6ab9c:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6aba0:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6aba4:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6aba8:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6abac:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6abb3:	00 00 
 2f6abb5:	e9 c5 fd ff ff       	jmp    2f6a97f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6abba:	f2 41 0f 10 87 e8 01 	movsd  0x1e8(%r15),%xmm0
 2f6abc1:	00 00 
 2f6abc3:	f2 41 0f 10 8f 28 03 	movsd  0x328(%r15),%xmm1
 2f6abca:	00 00 
 2f6abcc:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6abd3:	00 00 
 2f6abd5:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6abdb:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6abdf:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6abe6:	00 
 2f6abe7:	f2 0f 11 54 24 48    	movsd  %xmm2,0x48(%rsp)
 2f6abed:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6abf3:	74 14                	je     2f6ac09 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x4a9>
 2f6abf5:	f2 41 0f 10 a7 30 02 	movsd  0x230(%r15),%xmm4
 2f6abfc:	00 00 
 2f6abfe:	f2 41 0f 10 87 38 02 	movsd  0x238(%r15),%xmm0
 2f6ac05:	00 00 
 2f6ac07:	eb 14                	jmp    2f6ac1d <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x4bd>
 2f6ac09:	66 0f 28 e3          	movapd %xmm3,%xmm4
 2f6ac0d:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f6ac11:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6ac15:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6ac19:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ac1d:	41 0f 10 4f 58       	movups 0x58(%r15),%xmm1
 2f6ac22:	41 0f 10 57 68       	movups 0x68(%r15),%xmm2
 2f6ac27:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6ac2c:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6ac31:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6ac37:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6ac3c:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6ac42:	66 0f 2e dc          	ucomisd %xmm4,%xmm3
 2f6ac46:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6ac4a:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6ac4e:	76 13                	jbe    2f6ac63 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x503>
 2f6ac50:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6ac56:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6ac5b:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6ac5f:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6ac63:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6ac67:	76 1f                	jbe    2f6ac88 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x528>
 2f6ac69:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6ac6e:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6ac74:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6ac7a:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6ac80:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6ac84:	77 18                	ja     2f6ac9e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x53e>
 2f6ac86:	eb 21                	jmp    2f6aca9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x549>
 2f6ac88:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6ac8c:	f2 0f 11 64 24 10    	movsd  %xmm4,0x10(%rsp)
 2f6ac92:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6ac98:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6ac9c:	76 0b                	jbe    2f6aca9 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x549>
 2f6ac9e:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6aca4:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6aca9:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6acb0:	00 
 2f6acb1:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6acb8:	00 
 2f6acb9:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6acc0:	00 
 2f6acc1:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6acc6:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6accd:	00 
 2f6acce:	e8 cd 22 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6acd3:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6acd7:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6acdd:	f2 0f 10 5c 24 68    	movsd  0x68(%rsp),%xmm3
 2f6ace3:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6ace7:	66 0f 2e c4          	ucomisd %xmm4,%xmm0
 2f6aceb:	75 02                	jne    2f6acef <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x58f>
 2f6aced:	7b 46                	jnp    2f6ad35 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x5d5>
 2f6acef:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6acf4:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6acfb:	00 
 2f6acfc:	f2 0f 11 5c 24 30    	movsd  %xmm3,0x30(%rsp)
 2f6ad02:	f2 0f 11 4c 24 40    	movsd  %xmm1,0x40(%rsp)
 2f6ad08:	f2 0f 11 44 24 78    	movsd  %xmm0,0x78(%rsp)
 2f6ad0e:	e8 8d 22 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6ad13:	f2 0f 10 4c 24 40    	movsd  0x40(%rsp),%xmm1
 2f6ad19:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6ad1d:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6ad23:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ad27:	f2 0f 10 54 24 78    	movsd  0x78(%rsp),%xmm2
 2f6ad2d:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6ad31:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6ad35:	f2 0f 59 d9          	mulsd  %xmm1,%xmm3
 2f6ad39:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6ad3f:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6ad45:	f2 0f 10 0d bb b7 09 	movsd  -0x2f64845(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6ad4c:	fd 
 2f6ad4d:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6ad51:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6ad56:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6ad5a:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6ad60:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6ad64:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6ad6a:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6ad6e:	f2 41 0f 11 8f 30 02 	movsd  %xmm1,0x230(%r15)
 2f6ad75:	00 00 
 2f6ad77:	f2 41 0f 11 97 38 02 	movsd  %xmm2,0x238(%r15)
 2f6ad7e:	00 00 
 2f6ad80:	48 83 fb 03          	cmp    $0x3,%rbx
 2f6ad84:	75 20                	jne    2f6ada6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x646>
 2f6ad86:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6ad8a:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6ad8e:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6ad92:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6ad99:	00 00 
 2f6ad9b:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6ada1:	e9 d9 fb ff ff       	jmp    2f6a97f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6ada6:	f2 41 0f 10 87 f0 01 	movsd  0x1f0(%r15),%xmm0
 2f6adad:	00 00 
 2f6adaf:	f2 41 0f 10 8f 30 03 	movsd  0x330(%r15),%xmm1
 2f6adb6:	00 00 
 2f6adb8:	f2 0f 10 a4 24 88 00 	movsd  0x88(%rsp),%xmm4
 2f6adbf:	00 00 
 2f6adc1:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6adc7:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
 2f6adcb:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6add2:	00 
 2f6add3:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6add9:	74 14                	je     2f6adef <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x68f>
 2f6addb:	f2 41 0f 10 af 40 02 	movsd  0x240(%r15),%xmm5
 2f6ade2:	00 00 
 2f6ade4:	f2 41 0f 10 87 48 02 	movsd  0x248(%r15),%xmm0
 2f6adeb:	00 00 
 2f6aded:	eb 14                	jmp    2f6ae03 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6a3>
 2f6adef:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f6adf3:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6adf7:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6adfb:	66 0f 28 c4          	movapd %xmm4,%xmm0
 2f6adff:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6ae03:	41 0f 10 4f 78       	movups 0x78(%r15),%xmm1
 2f6ae08:	41 0f 10 97 88 00 00 	movups 0x88(%r15),%xmm2
 2f6ae0f:	00 
 2f6ae10:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6ae15:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6ae1a:	f2 0f 11 64 24 08    	movsd  %xmm4,0x8(%rsp)
 2f6ae20:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6ae25:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6ae2b:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f6ae2f:	66 0f 28 cc          	movapd %xmm4,%xmm1
 2f6ae33:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6ae37:	76 13                	jbe    2f6ae4c <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6ec>
 2f6ae39:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6ae3f:	f2 0f 11 24 24       	movsd  %xmm4,(%rsp)
 2f6ae44:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6ae48:	66 0f 28 d4          	movapd %xmm4,%xmm2
 2f6ae4c:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6ae50:	76 0d                	jbe    2f6ae5f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x6ff>
 2f6ae52:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6ae57:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6ae5d:	eb 04                	jmp    2f6ae63 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x703>
 2f6ae5f:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6ae63:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6ae69:	f2 0f 11 64 24 20    	movsd  %xmm4,0x20(%rsp)
 2f6ae6f:	f2 0f 11 5c 24 30    	movsd  %xmm3,0x30(%rsp)
 2f6ae75:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6ae79:	76 0b                	jbe    2f6ae86 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x726>
 2f6ae7b:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6ae81:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6ae86:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6ae8d:	00 
 2f6ae8e:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6ae95:	00 
 2f6ae96:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6ae9d:	00 
 2f6ae9e:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6aea3:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6aeaa:	00 
 2f6aeab:	e8 f0 20 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6aeb0:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6aeb4:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6aeba:	f2 0f 10 64 24 68    	movsd  0x68(%rsp),%xmm4
 2f6aec0:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6aec4:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f6aec8:	75 02                	jne    2f6aecc <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x76c>
 2f6aeca:	7b 4c                	jnp    2f6af18 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x7b8>
 2f6aecc:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6aed1:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6aed8:	00 
 2f6aed9:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f6aedf:	f2 0f 11 4c 24 78    	movsd  %xmm1,0x78(%rsp)
 2f6aee5:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f6aeec:	00 00 
 2f6aeee:	e8 ad 20 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6aef3:	f2 0f 10 4c 24 78    	movsd  0x78(%rsp),%xmm1
 2f6aef9:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6aefd:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6af03:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6af07:	f2 0f 10 94 24 a8 00 	movsd  0xa8(%rsp),%xmm2
 2f6af0e:	00 00 
 2f6af10:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6af14:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6af18:	f2 0f 59 e1          	mulsd  %xmm1,%xmm4
 2f6af1c:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6af22:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6af28:	f2 0f 10 0d d8 b5 09 	movsd  -0x2f64a28(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6af2f:	fd 
 2f6af30:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6af34:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6af39:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6af3d:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6af43:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6af47:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6af4d:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6af51:	f2 41 0f 11 8f 40 02 	movsd  %xmm1,0x240(%r15)
 2f6af58:	00 00 
 2f6af5a:	f2 41 0f 11 97 48 02 	movsd  %xmm2,0x248(%r15)
 2f6af61:	00 00 
 2f6af63:	48 83 fb 04          	cmp    $0x4,%rbx
 2f6af67:	75 22                	jne    2f6af8b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x82b>
 2f6af69:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6af6d:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6af71:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6af78:	00 00 
 2f6af7a:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6af80:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6af86:	e9 f4 f9 ff ff       	jmp    2f6a97f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6af8b:	f2 41 0f 10 87 f8 01 	movsd  0x1f8(%r15),%xmm0
 2f6af92:	00 00 
 2f6af94:	f2 41 0f 10 8f 38 03 	movsd  0x338(%r15),%xmm1
 2f6af9b:	00 00 
 2f6af9d:	f2 0f 10 9c 24 88 00 	movsd  0x88(%rsp),%xmm3
 2f6afa4:	00 00 
 2f6afa6:	f2 0f 11 44 24 18    	movsd  %xmm0,0x18(%rsp)
 2f6afac:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f6afb0:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6afb7:	00 
 2f6afb8:	f2 0f 11 4c 24 28    	movsd  %xmm1,0x28(%rsp)
 2f6afbe:	74 14                	je     2f6afd4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x874>
 2f6afc0:	f2 41 0f 10 af 50 02 	movsd  0x250(%r15),%xmm5
 2f6afc7:	00 00 
 2f6afc9:	f2 41 0f 10 87 58 02 	movsd  0x258(%r15),%xmm0
 2f6afd0:	00 00 
 2f6afd2:	eb 14                	jmp    2f6afe8 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x888>
 2f6afd4:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f6afd8:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
 2f6afdc:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
 2f6afe0:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f6afe4:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6afe8:	41 0f 10 8f 98 00 00 	movups 0x98(%r15),%xmm1
 2f6afef:	00 
 2f6aff0:	41 0f 10 97 a8 00 00 	movups 0xa8(%r15),%xmm2
 2f6aff7:	00 
 2f6aff8:	0f 29 54 24 60       	movaps %xmm2,0x60(%rsp)
 2f6affd:	0f 29 4c 24 50       	movaps %xmm1,0x50(%rsp)
 2f6b002:	f2 0f 11 5c 24 08    	movsd  %xmm3,0x8(%rsp)
 2f6b008:	f2 0f 11 2c 24       	movsd  %xmm5,(%rsp)
 2f6b00d:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f6b013:	66 0f 2e dd          	ucomisd %xmm5,%xmm3
 2f6b017:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f6b01b:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f6b01f:	76 13                	jbe    2f6b034 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8d4>
 2f6b021:	f2 0f 11 6c 24 08    	movsd  %xmm5,0x8(%rsp)
 2f6b027:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
 2f6b02c:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f6b030:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f6b034:	66 0f 2e d0          	ucomisd %xmm0,%xmm2
 2f6b038:	76 0d                	jbe    2f6b047 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8e7>
 2f6b03a:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f6b03f:	f2 0f 11 54 24 38    	movsd  %xmm2,0x38(%rsp)
 2f6b045:	eb 04                	jmp    2f6b04b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x8eb>
 2f6b047:	66 0f 28 c2          	movapd %xmm2,%xmm0
 2f6b04b:	f2 0f 11 6c 24 10    	movsd  %xmm5,0x10(%rsp)
 2f6b051:	f2 0f 11 5c 24 20    	movsd  %xmm3,0x20(%rsp)
 2f6b057:	f2 0f 11 64 24 40    	movsd  %xmm4,0x40(%rsp)
 2f6b05d:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f6b061:	76 0b                	jbe    2f6b06e <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x90e>
 2f6b063:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6b069:	f2 0f 11 0c 24       	movsd  %xmm1,(%rsp)
 2f6b06e:	4c 89 a4 24 90 00 00 	mov    %r12,0x90(%rsp)
 2f6b075:	00 
 2f6b076:	4c 89 ac 24 98 00 00 	mov    %r13,0x98(%rsp)
 2f6b07d:	00 
 2f6b07e:	48 89 ac 24 a0 00 00 	mov    %rbp,0xa0(%rsp)
 2f6b085:	00 
 2f6b086:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
 2f6b08b:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b092:	00 
 2f6b093:	e8 08 1f 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b098:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b09c:	f2 0f 10 44 24 60    	movsd  0x60(%rsp),%xmm0
 2f6b0a2:	f2 0f 10 6c 24 68    	movsd  0x68(%rsp),%xmm5
 2f6b0a8:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6b0ac:	66 0f 2e c6          	ucomisd %xmm6,%xmm0
 2f6b0b0:	75 02                	jne    2f6b0b4 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x954>
 2f6b0b2:	7b 52                	jnp    2f6b106 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x9a6>
 2f6b0b4:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
 2f6b0b9:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
 2f6b0c0:	00 
 2f6b0c1:	f2 0f 11 6c 24 78    	movsd  %xmm5,0x78(%rsp)
 2f6b0c7:	f2 0f 11 8c 24 a8 00 	movsd  %xmm1,0xa8(%rsp)
 2f6b0ce:	00 00 
 2f6b0d0:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f6b0d7:	00 00 
 2f6b0d9:	e8 c2 1e 00 00       	call   2f6cfa0 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f6b0de:	f2 0f 10 8c 24 a8 00 	movsd  0xa8(%rsp),%xmm1
 2f6b0e5:	00 00 
 2f6b0e7:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6b0eb:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b0f1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b0f5:	f2 0f 10 94 24 b0 00 	movsd  0xb0(%rsp),%xmm2
 2f6b0fc:	00 00 
 2f6b0fe:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
 2f6b102:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
 2f6b106:	f2 0f 59 e9          	mulsd  %xmm1,%xmm5
 2f6b10a:	f2 0f 10 54 24 18    	movsd  0x18(%rsp),%xmm2
 2f6b110:	f2 0f 58 54 24 28    	addsd  0x28(%rsp),%xmm2
 2f6b116:	f2 0f 10 0d ea b3 09 	movsd  -0x2f64c16(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b11d:	fd 
 2f6b11e:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b122:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b127:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b12b:	f2 0f 10 4c 24 20    	movsd  0x20(%rsp),%xmm1
 2f6b131:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b135:	f2 0f 10 54 24 10    	movsd  0x10(%rsp),%xmm2
 2f6b13b:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b13f:	f2 41 0f 11 8f 50 02 	movsd  %xmm1,0x250(%r15)
 2f6b146:	00 00 
 2f6b148:	f2 41 0f 11 97 58 02 	movsd  %xmm2,0x258(%r15)
 2f6b14f:	00 00 
 2f6b151:	48 83 fb 05          	cmp    $0x5,%rbx
 2f6b155:	75 24                	jne    2f6b17b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa1b>
 2f6b157:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6b15b:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b162:	00 00 
 2f6b164:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b16a:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b170:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b176:	e9 04 f8 ff ff       	jmp    2f6a97f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6b17b:	f2 41 0f 10 8f 00 02 	movsd  0x200(%r15),%xmm1
 2f6b182:	00 00 
 2f6b184:	f2 41 0f 10 9f 40 03 	movsd  0x340(%r15),%xmm3
 2f6b18b:	00 00 
 2f6b18d:	f2 0f 10 84 24 88 00 	movsd  0x88(%rsp),%xmm0
 2f6b194:	00 00 
 2f6b196:	f2 0f 11 4c 24 20    	movsd  %xmm1,0x20(%rsp)
 2f6b19c:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
 2f6b1a0:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b1a7:	00 
 2f6b1a8:	f2 0f 11 6c 24 78    	movsd  %xmm5,0x78(%rsp)
 2f6b1ae:	f2 0f 11 5c 24 18    	movsd  %xmm3,0x18(%rsp)
 2f6b1b4:	74 14                	je     2f6b1ca <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa6a>
 2f6b1b6:	f2 41 0f 10 8f 60 02 	movsd  0x260(%r15),%xmm1
 2f6b1bd:	00 00 
 2f6b1bf:	f2 41 0f 10 97 68 02 	movsd  0x268(%r15),%xmm2
 2f6b1c6:	00 00 
 2f6b1c8:	eb 14                	jmp    2f6b1de <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xa7e>
 2f6b1ca:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b1ce:	f2 0f 5c cb          	subsd  %xmm3,%xmm1
 2f6b1d2:	f2 0f 58 db          	addsd  %xmm3,%xmm3
 2f6b1d6:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6b1da:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f6b1de:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f6b1e4:	41 0f 10 9f b8 00 00 	movups 0xb8(%r15),%xmm3
 2f6b1eb:	00 
 2f6b1ec:	41 0f 10 a7 c8 00 00 	movups 0xc8(%r15),%xmm4
 2f6b1f3:	00 
 2f6b1f4:	0f 29 64 24 60       	movaps %xmm4,0x60(%rsp)
 2f6b1f9:	0f 29 5c 24 50       	movaps %xmm3,0x50(%rsp)
 2f6b1fe:	48 8d 7c 24 50       	lea    0x50(%rsp),%rdi
 2f6b203:	f2 0f 11 44 24 28    	movsd  %xmm0,0x28(%rsp)
 2f6b209:	e8 62 3a 00 00       	call   2f6ec70 <<standard::oscillator::adaa::Bank>::generate_sample>
 2f6b20e:	66 0f 28 f8          	movapd %xmm0,%xmm7
 2f6b212:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f6b218:	f2 0f 58 54 24 18    	addsd  0x18(%rsp),%xmm2
 2f6b21e:	f2 0f 10 0d e2 b2 09 	movsd  -0x2f64d1e(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b225:	fd 
 2f6b226:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b22a:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b22f:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b233:	f2 0f 10 54 24 28    	movsd  0x28(%rsp),%xmm2
 2f6b239:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b23d:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f6b243:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b247:	f2 41 0f 11 97 60 02 	movsd  %xmm2,0x260(%r15)
 2f6b24e:	00 00 
 2f6b250:	f2 41 0f 11 8f 68 02 	movsd  %xmm1,0x268(%r15)
 2f6b257:	00 00 
 2f6b259:	48 83 fb 06          	cmp    $0x6,%rbx
 2f6b25d:	75 26                	jne    2f6b285 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb25>
 2f6b25f:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b266:	00 00 
 2f6b268:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b26e:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b274:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b27a:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b280:	e9 f6 f6 ff ff       	jmp    2f6a97b <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21b>
 2f6b285:	f2 41 0f 10 8f 08 02 	movsd  0x208(%r15),%xmm1
 2f6b28c:	00 00 
 2f6b28e:	f2 41 0f 10 9f 48 03 	movsd  0x348(%r15),%xmm3
 2f6b295:	00 00 
 2f6b297:	f2 0f 10 84 24 88 00 	movsd  0x88(%rsp),%xmm0
 2f6b29e:	00 00 
 2f6b2a0:	f2 0f 11 4c 24 20    	movsd  %xmm1,0x20(%rsp)
 2f6b2a6:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
 2f6b2aa:	41 80 bf 50 03 00 00 	cmpb   $0x0,0x350(%r15)
 2f6b2b1:	00 
 2f6b2b2:	f2 0f 11 bc 24 a8 00 	movsd  %xmm7,0xa8(%rsp)
 2f6b2b9:	00 00 
 2f6b2bb:	f2 0f 11 5c 24 18    	movsd  %xmm3,0x18(%rsp)
 2f6b2c1:	74 14                	je     2f6b2d7 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb77>
 2f6b2c3:	f2 41 0f 10 8f 70 02 	movsd  0x270(%r15),%xmm1
 2f6b2ca:	00 00 
 2f6b2cc:	f2 41 0f 10 97 78 02 	movsd  0x278(%r15),%xmm2
 2f6b2d3:	00 00 
 2f6b2d5:	eb 14                	jmp    2f6b2eb <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0xb8b>
 2f6b2d7:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f6b2db:	f2 0f 5c cb          	subsd  %xmm3,%xmm1
 2f6b2df:	f2 0f 58 db          	addsd  %xmm3,%xmm3
 2f6b2e3:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f6b2e7:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f6b2eb:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f6b2f1:	41 0f 10 9f d8 00 00 	movups 0xd8(%r15),%xmm3
 2f6b2f8:	00 
 2f6b2f9:	41 0f 10 a7 e8 00 00 	movups 0xe8(%r15),%xmm4
 2f6b300:	00 
 2f6b301:	0f 29 64 24 60       	movaps %xmm4,0x60(%rsp)
 2f6b306:	0f 29 5c 24 50       	movaps %xmm3,0x50(%rsp)
 2f6b30b:	48 8d 7c 24 50       	lea    0x50(%rsp),%rdi
 2f6b310:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f6b317:	00 00 
 2f6b319:	e8 52 39 00 00       	call   2f6ec70 <<standard::oscillator::adaa::Bank>::generate_sample>
 2f6b31e:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f6b322:	f2 0f 10 54 24 20    	movsd  0x20(%rsp),%xmm2
 2f6b328:	f2 0f 58 54 24 18    	addsd  0x18(%rsp),%xmm2
 2f6b32e:	f2 0f 10 0d d2 b1 09 	movsd  -0x2f64e2e(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f6b335:	fd 
 2f6b336:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f6b33a:	f2 0f c2 c2 02       	cmplesd %xmm2,%xmm0
 2f6b33f:	66 0f 54 c1          	andpd  %xmm1,%xmm0
 2f6b343:	f2 0f 10 94 24 88 00 	movsd  0x88(%rsp),%xmm2
 2f6b34a:	00 00 
 2f6b34c:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6b350:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f6b356:	f2 0f 5c c8          	subsd  %xmm0,%xmm1
 2f6b35a:	f2 41 0f 11 97 70 02 	movsd  %xmm2,0x270(%r15)
 2f6b361:	00 00 
 2f6b363:	f2 41 0f 11 8f 78 02 	movsd  %xmm1,0x278(%r15)
 2f6b36a:	00 00 
 2f6b36c:	f2 0f 10 8c 24 80 00 	movsd  0x80(%rsp),%xmm1
 2f6b373:	00 00 
 2f6b375:	f2 0f 10 54 24 48    	movsd  0x48(%rsp),%xmm2
 2f6b37b:	f2 0f 10 5c 24 30    	movsd  0x30(%rsp),%xmm3
 2f6b381:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6b387:	f2 0f 10 6c 24 78    	movsd  0x78(%rsp),%xmm5
 2f6b38d:	f2 0f 10 bc 24 a8 00 	movsd  0xa8(%rsp),%xmm7
 2f6b394:	00 00 
 2f6b396:	e9 e4 f5 ff ff       	jmp    2f6a97f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>+0x21f>
 2f6b39b:	48 8d 0d 3e b5 04 00 	lea    0x4b53e(%rip),%rcx        # 2fb68e0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x48>
 2f6b3a2:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6b3a7:	31 ff                	xor    %edi,%edi
 2f6b3a9:	48 89 de             	mov    %rbx,%rsi
 2f6b3ac:	ff 15 5e dc 04 00    	call   *0x4dc5e(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6b3b2:	cc                   	int3
 2f6b3b3:	cc                   	int3
 2f6b3b4:	cc                   	int3
 2f6b3b5:	cc                   	int3
 2f6b3b6:	cc                   	int3
 2f6b3b7:	cc                   	int3
 2f6b3b8:	cc                   	int3
 2f6b3b9:	cc                   	int3
 2f6b3ba:	cc                   	int3
 2f6b3bb:	cc                   	int3
 2f6b3bc:	cc                   	int3
 2f6b3bd:	cc                   	int3
 2f6b3be:	cc                   	int3
 2f6b3bf:	cc                   	int3


0000000002f6b3c0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>:
 2f6b3c0:	80 7a 26 00          	cmpb   $0x0,0x26(%rdx)
 2f6b3c4:	74 0e                	je     2f6b3d4 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>+0x14>
 2f6b3c6:	53                   	push   %rbx
 2f6b3c7:	48 89 fb             	mov    %rdi,%rbx
 2f6b3ca:	e8 81 f0 ff ff       	call   2f6a450 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f6b3cf:	48 89 d8             	mov    %rbx,%rax
 2f6b3d2:	5b                   	pop    %rbx
 2f6b3d3:	c3                   	ret
 2f6b3d4:	48 8b 86 80 02 00 00 	mov    0x280(%rsi),%rax
 2f6b3db:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
 2f6b3e2:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6b3e5:	0f 11 47 20          	movups %xmm0,0x20(%rdi)
 2f6b3e9:	0f 11 47 10          	movups %xmm0,0x10(%rdi)
 2f6b3ed:	0f 11 07             	movups %xmm0,(%rdi)
 2f6b3f0:	48 c7 47 30 00 00 00 	movq   $0x0,0x30(%rdi)
 2f6b3f7:	00 
 2f6b3f8:	48 89 47 38          	mov    %rax,0x38(%rdi)
 2f6b3fc:	48 89 f8             	mov    %rdi,%rax
 2f6b3ff:	c3                   	ret


0000000002f6b400 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>:
 2f6b400:	53                   	push   %rbx
 2f6b401:	48 83 ec 40          	sub    $0x40,%rsp
 2f6b405:	48 89 f0             	mov    %rsi,%rax
 2f6b408:	48 8b b6 80 02 00 00 	mov    0x280(%rsi),%rsi
 2f6b40f:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6b412:	0f 29 44 24 20       	movaps %xmm0,0x20(%rsp)
 2f6b417:	0f 29 44 24 10       	movaps %xmm0,0x10(%rsp)
 2f6b41c:	0f 29 04 24          	movaps %xmm0,(%rsp)
 2f6b420:	48 c7 44 24 30 00 00 	movq   $0x0,0x30(%rsp)
 2f6b427:	00 00 
 2f6b429:	80 7a 26 00          	cmpb   $0x0,0x26(%rdx)
 2f6b42d:	74 14                	je     2f6b443 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x43>
 2f6b42f:	48 89 fb             	mov    %rdi,%rbx
 2f6b432:	48 89 c6             	mov    %rax,%rsi
 2f6b435:	e8 26 f3 ff ff       	call   2f6a760 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f6b43a:	48 89 d8             	mov    %rbx,%rax
 2f6b43d:	48 83 c4 40          	add    $0x40,%rsp
 2f6b441:	5b                   	pop    %rbx
 2f6b442:	c3                   	ret
 2f6b443:	c6 80 50 03 00 00 00 	movb   $0x0,0x350(%rax)
 2f6b44a:	f2 0f 10 42 10       	movsd  0x10(%rdx),%xmm0
 2f6b44f:	66 0f e6 c8          	cvttpd2dq %xmm0,%xmm1
 2f6b453:	f3 0f e6 c9          	cvtdq2pd %xmm1,%xmm1
 2f6b457:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6b45b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6b45f:	66 0f 2e c1          	ucomisd %xmm1,%xmm0
 2f6b463:	0f 85 21 02 00 00    	jne    2f6b68a <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x28a>
 2f6b469:	0f 8a 1b 02 00 00    	jp     2f6b68a <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x28a>
 2f6b46f:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6b473:	0f 83 a7 04 00 00    	jae    2f6b920 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x520>
 2f6b479:	48 85 f6             	test   %rsi,%rsi
 2f6b47c:	0f 84 56 04 00 00    	je     2f6b8d8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b482:	0f b6 4a 24          	movzbl 0x24(%rdx),%ecx
 2f6b486:	31 d2                	xor    %edx,%edx
 2f6b488:	f2 0f 10 05 c0 b0 09 	movsd  -0x2f64f40(%rip),%xmm0        # 6550 <__abi_tag+0x6254>
 2f6b48f:	fd 
 2f6b490:	66 0f 28 0d 58 b2 09 	movapd -0x2f64da8(%rip),%xmm1        # 66f0 <__abi_tag+0x63f4>
 2f6b497:	fd 
 2f6b498:	f2 0f 10 15 c0 b0 09 	movsd  -0x2f64f40(%rip),%xmm2        # 6560 <__abi_tag+0x6264>
 2f6b49f:	fd 
 2f6b4a0:	f2 0f 10 1d 90 b1 09 	movsd  -0x2f64e70(%rip),%xmm3        # 6638 <__abi_tag+0x633c>
 2f6b4a7:	fd 
 2f6b4a8:	f2 0f 10 25 e0 b0 09 	movsd  -0x2f64f20(%rip),%xmm4        # 6590 <__abi_tag+0x6294>
 2f6b4af:	fd 
 2f6b4b0:	4c 8d 0d b1 0c 83 ff 	lea    -0x7cf34f(%rip),%r9        # 279c168 <anon.bbcb65342f60536e88145e2e5499778a.12.llvm.14104653537066886774>
 2f6b4b7:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6b4bb:	66 0f 28 35 2d b2 09 	movapd -0x2f64dd3(%rip),%xmm6        # 66f0 <__abi_tag+0x63f4>
 2f6b4c2:	fd 
 2f6b4c3:	66 0f 28 3d 85 b7 09 	movapd -0x2f6487b(%rip),%xmm7        # 6c50 <__abi_tag+0x6954>
 2f6b4ca:	fd 
 2f6b4cb:	49 89 f2             	mov    %rsi,%r10
 2f6b4ce:	eb 3b                	jmp    2f6b50b <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x10b>
 2f6b4d0:	66 44 0f 28 ca       	movapd %xmm2,%xmm9
 2f6b4d5:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f6b4da:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
 2f6b4df:	f2 44 0f 10 84 90 10 	movsd  0x110(%rax,%rdx,4),%xmm8
 2f6b4e6:	01 00 00 
 2f6b4e9:	66 44 0f 54 c6       	andpd  %xmm6,%xmm8
 2f6b4ee:	66 45 0f 56 c1       	orpd   %xmm9,%xmm8
 2f6b4f3:	f2 45 0f 59 c2       	mulsd  %xmm10,%xmm8
 2f6b4f8:	f2 44 0f 11 04 14    	movsd  %xmm8,(%rsp,%rdx,1)
 2f6b4fe:	48 83 c2 08          	add    $0x8,%rdx
 2f6b502:	49 ff ca             	dec    %r10
 2f6b505:	0f 84 cd 03 00 00    	je     2f6b8d8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b50b:	f2 44 0f 10 84 10 d8 	movsd  0x1d8(%rax,%rdx,1),%xmm8
 2f6b512:	01 00 00 
 2f6b515:	66 45 0f 28 d0       	movapd %xmm8,%xmm10
 2f6b51a:	f2 44 0f 58 d0       	addsd  %xmm0,%xmm10
 2f6b51f:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f6b524:	66 44 0f 28 ca       	movapd %xmm2,%xmm9
 2f6b529:	f2 45 0f 5c ca       	subsd  %xmm10,%xmm9
 2f6b52e:	66 45 0f 28 d1       	movapd %xmm9,%xmm10
 2f6b533:	f2 44 0f 58 d3       	addsd  %xmm3,%xmm10
 2f6b538:	80 f9 03             	cmp    $0x3,%cl
 2f6b53b:	74 0f                	je     2f6b54c <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x14c>
 2f6b53d:	66 44 0f 54 d1       	andpd  %xmm1,%xmm10
 2f6b542:	66 44 0f 28 cc       	movapd %xmm4,%xmm9
 2f6b547:	f2 45 0f 5c ca       	subsd  %xmm10,%xmm9
 2f6b54c:	48 8b 9c 90 f8 00 00 	mov    0xf8(%rax,%rdx,4),%rbx
 2f6b553:	00 
 2f6b554:	f2 44 0f 10 5b 08    	movsd  0x8(%rbx),%xmm11
 2f6b55a:	f2 45 0f 59 d9       	mulsd  %xmm9,%xmm11
 2f6b55f:	f2 45 0f 2c db       	cvttsd2si %xmm11,%r11d
 2f6b564:	4d 63 c3             	movslq %r11d,%r8
 2f6b567:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b56b:	4c 03 03             	add    (%rbx),%r8
 2f6b56e:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b575:	0f 83 8c 03 00 00    	jae    2f6b907 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b57b:	45 0f 57 d2          	xorps  %xmm10,%xmm10
 2f6b57f:	f2 45 0f 2a d3       	cvtsi2sd %r11d,%xmm10
 2f6b584:	f3 47 0f 10 24 08    	movss  (%r8,%r9,1),%xmm12
 2f6b58a:	f3 47 0f 10 6c 08 04 	movss  0x4(%r8,%r9,1),%xmm13
 2f6b591:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b596:	f3 45 0f 5a ed       	cvtss2sd %xmm13,%xmm13
 2f6b59b:	f2 45 0f 5c da       	subsd  %xmm10,%xmm11
 2f6b5a0:	f3 47 0f 10 54 08 08 	movss  0x8(%r8,%r9,1),%xmm10
 2f6b5a7:	45 0f 57 f6          	xorps  %xmm14,%xmm14
 2f6b5ab:	f3 45 0f 5a f2       	cvtss2sd %xmm10,%xmm14
 2f6b5b0:	f3 47 0f 10 54 08 0c 	movss  0xc(%r8,%r9,1),%xmm10
 2f6b5b7:	f3 45 0f 5a d2       	cvtss2sd %xmm10,%xmm10
 2f6b5bc:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b5c1:	f2 45 0f 58 d6       	addsd  %xmm14,%xmm10
 2f6b5c6:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b5cb:	f2 45 0f 58 d5       	addsd  %xmm13,%xmm10
 2f6b5d0:	f2 45 0f 59 d3       	mulsd  %xmm11,%xmm10
 2f6b5d5:	f2 45 0f 58 d4       	addsd  %xmm12,%xmm10
 2f6b5da:	f2 44 0f 10 9c 90 08 	movsd  0x108(%rax,%rdx,4),%xmm11
 2f6b5e1:	01 00 00 
 2f6b5e4:	66 44 0f 2e dd       	ucomisd %xmm5,%xmm11
 2f6b5e9:	75 06                	jne    2f6b5f1 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x1f1>
 2f6b5eb:	0f 8b df fe ff ff    	jnp    2f6b4d0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f6b5f1:	48 8b 9c 90 00 01 00 	mov    0x100(%rax,%rdx,4),%rbx
 2f6b5f8:	00 
 2f6b5f9:	f2 44 0f 59 4b 08    	mulsd  0x8(%rbx),%xmm9
 2f6b5ff:	f2 45 0f 2c d9       	cvttsd2si %xmm9,%r11d
 2f6b604:	4d 63 c3             	movslq %r11d,%r8
 2f6b607:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b60b:	4c 03 03             	add    (%rbx),%r8
 2f6b60e:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b615:	0f 83 ec 02 00 00    	jae    2f6b907 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b61b:	45 0f 57 e4          	xorps  %xmm12,%xmm12
 2f6b61f:	f2 45 0f 2a e3       	cvtsi2sd %r11d,%xmm12
 2f6b624:	f3 47 0f 10 2c 08    	movss  (%r8,%r9,1),%xmm13
 2f6b62a:	f3 47 0f 10 74 08 04 	movss  0x4(%r8,%r9,1),%xmm14
 2f6b631:	f3 45 0f 5a ed       	cvtss2sd %xmm13,%xmm13
 2f6b636:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6b63b:	f2 45 0f 5c cc       	subsd  %xmm12,%xmm9
 2f6b640:	f3 47 0f 10 64 08 08 	movss  0x8(%r8,%r9,1),%xmm12
 2f6b647:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b64c:	f3 47 0f 10 7c 08 0c 	movss  0xc(%r8,%r9,1),%xmm15
 2f6b653:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6b658:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b65d:	f2 45 0f 58 fc       	addsd  %xmm12,%xmm15
 2f6b662:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b667:	f2 45 0f 58 fe       	addsd  %xmm14,%xmm15
 2f6b66c:	f2 45 0f 59 f9       	mulsd  %xmm9,%xmm15
 2f6b671:	f2 45 0f 58 fd       	addsd  %xmm13,%xmm15
 2f6b676:	f2 45 0f 5c fa       	subsd  %xmm10,%xmm15
 2f6b67b:	f2 45 0f 59 df       	mulsd  %xmm15,%xmm11
 2f6b680:	f2 45 0f 58 d3       	addsd  %xmm11,%xmm10
 2f6b685:	e9 46 fe ff ff       	jmp    2f6b4d0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0xd0>
 2f6b68a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6b68e:	0f 83 a0 02 00 00    	jae    2f6b934 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x534>
 2f6b694:	48 85 f6             	test   %rsi,%rsi
 2f6b697:	0f 84 3b 02 00 00    	je     2f6b8d8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b69d:	0f b6 4a 24          	movzbl 0x24(%rdx),%ecx
 2f6b6a1:	31 d2                	xor    %edx,%edx
 2f6b6a3:	f2 0f 10 15 5d ae 09 	movsd  -0x2f651a3(%rip),%xmm2        # 6508 <__abi_tag+0x620c>
 2f6b6aa:	fd 
 2f6b6ab:	66 0f 28 25 3d b0 09 	movapd -0x2f64fc3(%rip),%xmm4        # 66f0 <__abi_tag+0x63f4>
 2f6b6b2:	fd 
 2f6b6b3:	f2 0f 10 2d a5 ae 09 	movsd  -0x2f6515b(%rip),%xmm5        # 6560 <__abi_tag+0x6264>
 2f6b6ba:	fd 
 2f6b6bb:	f2 0f 10 35 75 af 09 	movsd  -0x2f6508b(%rip),%xmm6        # 6638 <__abi_tag+0x633c>
 2f6b6c2:	fd 
 2f6b6c3:	4c 8d 0d 9e 0a 83 ff 	lea    -0x7cf562(%rip),%r9        # 279c168 <anon.bbcb65342f60536e88145e2e5499778a.12.llvm.14104653537066886774>
 2f6b6ca:	66 44 0f 28 05 1d b0 	movapd -0x2f64fe3(%rip),%xmm8        # 66f0 <__abi_tag+0x63f4>
 2f6b6d1:	09 fd 
 2f6b6d3:	66 44 0f 28 0d 74 b5 	movapd -0x2f64a8c(%rip),%xmm9        # 6c50 <__abi_tag+0x6954>
 2f6b6da:	09 fd 
 2f6b6dc:	49 89 f2             	mov    %rsi,%r10
 2f6b6df:	eb 46                	jmp    2f6b727 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x327>
 2f6b6e1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6b6e8:	0f 1f 84 00 00 00 00 
 2f6b6ef:	00 
 2f6b6f0:	66 0f 28 dd          	movapd %xmm5,%xmm3
 2f6b6f4:	f2 41 0f 5c da       	subsd  %xmm10,%xmm3
 2f6b6f9:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f6b6fe:	f2 0f 10 bc 90 10 01 	movsd  0x110(%rax,%rdx,4),%xmm7
 2f6b705:	00 00 
 2f6b707:	66 41 0f 54 f8       	andpd  %xmm8,%xmm7
 2f6b70c:	66 0f 56 fb          	orpd   %xmm3,%xmm7
 2f6b710:	f2 41 0f 59 fc       	mulsd  %xmm12,%xmm7
 2f6b715:	f2 0f 11 3c 14       	movsd  %xmm7,(%rsp,%rdx,1)
 2f6b71a:	48 83 c2 08          	add    $0x8,%rdx
 2f6b71e:	49 ff ca             	dec    %r10
 2f6b721:	0f 84 b1 01 00 00    	je     2f6b8d8 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x4d8>
 2f6b727:	f2 44 0f 10 9c 10 d8 	movsd  0x1d8(%rax,%rdx,1),%xmm11
 2f6b72e:	01 00 00 
 2f6b731:	f2 44 0f 58 d8       	addsd  %xmm0,%xmm11
 2f6b736:	66 45 0f 28 d3       	movapd %xmm11,%xmm10
 2f6b73b:	f2 44 0f c2 d1 01    	cmpltsd %xmm1,%xmm10
 2f6b741:	66 44 0f 54 d2       	andpd  %xmm2,%xmm10
 2f6b746:	f2 45 0f 58 d3       	addsd  %xmm11,%xmm10
 2f6b74b:	66 44 0f 28 e2       	movapd %xmm2,%xmm12
 2f6b750:	f2 45 0f c2 e3 02    	cmplesd %xmm11,%xmm12
 2f6b756:	66 44 0f 54 e2       	andpd  %xmm2,%xmm12
 2f6b75b:	f2 45 0f 5c d4       	subsd  %xmm12,%xmm10
 2f6b760:	66 45 0f 28 e2       	movapd %xmm10,%xmm12
 2f6b765:	f2 44 0f 58 25 e2 ad 	addsd  -0x2f6521e(%rip),%xmm12        # 6550 <__abi_tag+0x6254>
 2f6b76c:	09 fd 
 2f6b76e:	66 44 0f 54 e4       	andpd  %xmm4,%xmm12
 2f6b773:	66 44 0f 28 dd       	movapd %xmm5,%xmm11
 2f6b778:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
 2f6b77d:	66 45 0f 28 e3       	movapd %xmm11,%xmm12
 2f6b782:	f2 44 0f 58 e6       	addsd  %xmm6,%xmm12
 2f6b787:	80 f9 03             	cmp    $0x3,%cl
 2f6b78a:	74 13                	je     2f6b79f <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x39f>
 2f6b78c:	66 44 0f 54 e4       	andpd  %xmm4,%xmm12
 2f6b791:	f2 44 0f 10 1d f6 ad 	movsd  -0x2f6520a(%rip),%xmm11        # 6590 <__abi_tag+0x6294>
 2f6b798:	09 fd 
 2f6b79a:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
 2f6b79f:	48 8b 9c 90 f8 00 00 	mov    0xf8(%rax,%rdx,4),%rbx
 2f6b7a6:	00 
 2f6b7a7:	f2 44 0f 10 6b 08    	movsd  0x8(%rbx),%xmm13
 2f6b7ad:	f2 45 0f 59 eb       	mulsd  %xmm11,%xmm13
 2f6b7b2:	f2 45 0f 2c dd       	cvttsd2si %xmm13,%r11d
 2f6b7b7:	4d 63 c3             	movslq %r11d,%r8
 2f6b7ba:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b7be:	4c 03 03             	add    (%rbx),%r8
 2f6b7c1:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b7c8:	0f 83 39 01 00 00    	jae    2f6b907 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b7ce:	45 0f 57 e4          	xorps  %xmm12,%xmm12
 2f6b7d2:	f2 45 0f 2a e3       	cvtsi2sd %r11d,%xmm12
 2f6b7d7:	f3 47 0f 10 34 08    	movss  (%r8,%r9,1),%xmm14
 2f6b7dd:	f3 47 0f 10 7c 08 04 	movss  0x4(%r8,%r9,1),%xmm15
 2f6b7e4:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6b7e9:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6b7ee:	f2 45 0f 5c ec       	subsd  %xmm12,%xmm13
 2f6b7f3:	f3 47 0f 10 64 08 08 	movss  0x8(%r8,%r9,1),%xmm12
 2f6b7fa:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6b7fd:	f3 41 0f 5a fc       	cvtss2sd %xmm12,%xmm7
 2f6b802:	f3 47 0f 10 64 08 0c 	movss  0xc(%r8,%r9,1),%xmm12
 2f6b809:	f3 45 0f 5a e4       	cvtss2sd %xmm12,%xmm12
 2f6b80e:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6b813:	f2 44 0f 58 e7       	addsd  %xmm7,%xmm12
 2f6b818:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6b81d:	f2 45 0f 58 e7       	addsd  %xmm15,%xmm12
 2f6b822:	f2 45 0f 59 e5       	mulsd  %xmm13,%xmm12
 2f6b827:	f2 45 0f 58 e6       	addsd  %xmm14,%xmm12
 2f6b82c:	f2 44 0f 10 ac 90 08 	movsd  0x108(%rax,%rdx,4),%xmm13
 2f6b833:	01 00 00 
 2f6b836:	66 44 0f 2e e9       	ucomisd %xmm1,%xmm13
 2f6b83b:	75 06                	jne    2f6b843 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x443>
 2f6b83d:	0f 8b ad fe ff ff    	jnp    2f6b6f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2f0>
 2f6b843:	48 8b 9c 90 00 01 00 	mov    0x100(%rax,%rdx,4),%rbx
 2f6b84a:	00 
 2f6b84b:	f2 44 0f 59 5b 08    	mulsd  0x8(%rbx),%xmm11
 2f6b851:	f2 45 0f 2c db       	cvttsd2si %xmm11,%r11d
 2f6b856:	4d 63 c3             	movslq %r11d,%r8
 2f6b859:	49 c1 e0 04          	shl    $0x4,%r8
 2f6b85d:	4c 03 03             	add    (%rbx),%r8
 2f6b860:	49 81 f8 81 db 7a 00 	cmp    $0x7adb81,%r8
 2f6b867:	0f 83 9a 00 00 00    	jae    2f6b907 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x507>
 2f6b86d:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6b870:	f2 41 0f 2a fb       	cvtsi2sd %r11d,%xmm7
 2f6b875:	f3 47 0f 10 34 08    	movss  (%r8,%r9,1),%xmm14
 2f6b87b:	f3 47 0f 10 7c 08 04 	movss  0x4(%r8,%r9,1),%xmm15
 2f6b882:	f3 45 0f 5a f6       	cvtss2sd %xmm14,%xmm14
 2f6b887:	f3 45 0f 5a ff       	cvtss2sd %xmm15,%xmm15
 2f6b88c:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
 2f6b891:	f3 43 0f 10 7c 08 08 	movss  0x8(%r8,%r9,1),%xmm7
 2f6b898:	f3 0f 5a ff          	cvtss2sd %xmm7,%xmm7
 2f6b89c:	f3 43 0f 10 5c 08 0c 	movss  0xc(%r8,%r9,1),%xmm3
 2f6b8a3:	f3 0f 5a db          	cvtss2sd %xmm3,%xmm3
 2f6b8a7:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6b8ac:	f2 0f 58 df          	addsd  %xmm7,%xmm3
 2f6b8b0:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6b8b5:	f2 41 0f 58 df       	addsd  %xmm15,%xmm3
 2f6b8ba:	f2 41 0f 59 db       	mulsd  %xmm11,%xmm3
 2f6b8bf:	f2 41 0f 58 de       	addsd  %xmm14,%xmm3
 2f6b8c4:	f2 41 0f 5c dc       	subsd  %xmm12,%xmm3
 2f6b8c9:	f2 44 0f 59 eb       	mulsd  %xmm3,%xmm13
 2f6b8ce:	f2 45 0f 58 e5       	addsd  %xmm13,%xmm12
 2f6b8d3:	e9 18 fe ff ff       	jmp    2f6b6f0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>+0x2f0>
 2f6b8d8:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
 2f6b8dd:	48 89 47 30          	mov    %rax,0x30(%rdi)
 2f6b8e1:	0f 28 04 24          	movaps (%rsp),%xmm0
 2f6b8e5:	0f 28 4c 24 10       	movaps 0x10(%rsp),%xmm1
 2f6b8ea:	0f 28 54 24 20       	movaps 0x20(%rsp),%xmm2
 2f6b8ef:	0f 11 57 20          	movups %xmm2,0x20(%rdi)
 2f6b8f3:	0f 11 4f 10          	movups %xmm1,0x10(%rdi)
 2f6b8f7:	0f 11 07             	movups %xmm0,(%rdi)
 2f6b8fa:	48 89 77 38          	mov    %rsi,0x38(%rdi)
 2f6b8fe:	48 89 f8             	mov    %rdi,%rax
 2f6b901:	48 83 c4 40          	add    $0x40,%rsp
 2f6b905:	5b                   	pop    %rbx
 2f6b906:	c3                   	ret
 2f6b907:	49 8d 70 10          	lea    0x10(%r8),%rsi
 2f6b90b:	48 8d 0d e6 af 04 00 	lea    0x4afe6(%rip),%rcx        # 2fb68f8 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x60>
 2f6b912:	ba 90 db 7a 00       	mov    $0x7adb90,%edx
 2f6b917:	4c 89 c7             	mov    %r8,%rdi
 2f6b91a:	ff 15 f0 d6 04 00    	call   *0x4d6f0(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6b920:	48 8d 0d a1 af 04 00 	lea    0x4afa1(%rip),%rcx        # 2fb68c8 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x30>
 2f6b927:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6b92c:	31 ff                	xor    %edi,%edi
 2f6b92e:	ff 15 dc d6 04 00    	call   *0x4d6dc(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6b934:	48 8d 0d 75 af 04 00 	lea    0x4af75(%rip),%rcx        # 2fb68b0 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.5940411714071155219+0x18>
 2f6b93b:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6b940:	31 ff                	xor    %edi,%edi
 2f6b942:	ff 15 c8 d6 04 00    	call   *0x4d6c8(%rip)        # 2fb9010 <_DYNAMIC+0x250>
 2f6b948:	cc                   	int3
 2f6b949:	cc                   	int3
 2f6b94a:	cc                   	int3
 2f6b94b:	cc                   	int3
 2f6b94c:	cc                   	int3
 2f6b94d:	cc                   	int3
 2f6b94e:	cc                   	int3
 2f6b94f:	cc                   	int3

