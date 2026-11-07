0000000000019410 <<unit::delay::Delay>::process_sample>:
   19410:	41 57                	push   %r15
   19412:	41 56                	push   %r14
   19414:	53                   	push   %rbx
   19415:	48 83 ec 20          	sub    $0x20,%rsp
   19419:	83 7e 38 00          	cmpl   $0x0,0x38(%rsi)
   1941d:	0f 84 1c 02 00 00    	je     1963f <<unit::delay::Delay>::process_sample+0x22f>
   19423:	4c 8b 5e 70          	mov    0x70(%rsi),%r11
   19427:	66 0f 10 6e 78       	movupd 0x78(%rsi),%xmm5
   1942c:	4c 8b 46 10          	mov    0x10(%rsi),%r8
   19430:	48 8b 46 40          	mov    0x40(%rsi),%rax
   19434:	4d 8d 48 ff          	lea    -0x1(%r8),%r9
   19438:	48 89 c1             	mov    %rax,%rcx
   1943b:	4c 29 d9             	sub    %r11,%rcx
   1943e:	4c 21 c9             	and    %r9,%rcx
   19441:	4c 8b 56 48          	mov    0x48(%rsi),%r10
   19445:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   19449:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   1944d:	4d 39 d3             	cmp    %r10,%r11
   19450:	77 1a                	ja     1946c <<unit::delay::Delay>::process_sample+0x5c>
   19452:	4d 85 c0             	test   %r8,%r8
   19455:	0f 84 21 02 00 00    	je     1967c <<unit::delay::Delay>::process_sample+0x26c>
   1945b:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1945f:	49 89 ce             	mov    %rcx,%r14
   19462:	49 c1 e6 04          	shl    $0x4,%r14
   19466:	66 42 0f 10 04 33    	movupd (%rbx,%r14,1),%xmm0
   1946c:	4d 39 d3             	cmp    %r10,%r11
   1946f:	73 1d                	jae    1948e <<unit::delay::Delay>::process_sample+0x7e>
   19471:	48 ff c9             	dec    %rcx
   19474:	4c 21 c9             	and    %r9,%rcx
   19477:	4d 85 c0             	test   %r8,%r8
   1947a:	0f 84 0e 02 00 00    	je     1968e <<unit::delay::Delay>::process_sample+0x27e>
   19480:	4c 8b 5e 08          	mov    0x8(%rsi),%r11
   19484:	48 c1 e1 04          	shl    $0x4,%rcx
   19488:	66 41 0f 10 0c 0b    	movupd (%r11,%rcx,1),%xmm1
   1948e:	66 0f 5c c8          	subpd  %xmm0,%xmm1
   19492:	66 0f 14 ed          	unpcklpd %xmm5,%xmm5
   19496:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
   1949a:	66 0f 58 e8          	addpd  %xmm0,%xmm5
   1949e:	66 0f 29 2c 24       	movapd %xmm5,(%rsp)
   194a3:	48 8b 8e 88 00 00 00 	mov    0x88(%rsi),%rcx
   194aa:	48 85 c9             	test   %rcx,%rcx
   194ad:	0f 84 ee 00 00 00    	je     195a1 <<unit::delay::Delay>::process_sample+0x191>
   194b3:	4c 8b 5e 60          	mov    0x60(%rsi),%r11
   194b7:	66 0f 10 46 68       	movupd 0x68(%rsi),%xmm0
   194bc:	4c 29 d8             	sub    %r11,%rax
   194bf:	4c 21 c8             	and    %r9,%rax
   194c2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
   194c6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   194ca:	4d 39 d3             	cmp    %r10,%r11
   194cd:	77 1a                	ja     194e9 <<unit::delay::Delay>::process_sample+0xd9>
   194cf:	4d 85 c0             	test   %r8,%r8
   194d2:	0f 84 c8 01 00 00    	je     196a0 <<unit::delay::Delay>::process_sample+0x290>
   194d8:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   194dc:	49 89 c6             	mov    %rax,%r14
   194df:	49 c1 e6 04          	shl    $0x4,%r14
   194e3:	66 42 0f 10 0c 33    	movupd (%rbx,%r14,1),%xmm1
   194e9:	4d 39 d3             	cmp    %r10,%r11
   194ec:	73 1d                	jae    1950b <<unit::delay::Delay>::process_sample+0xfb>
   194ee:	48 ff c8             	dec    %rax
   194f1:	4c 21 c8             	and    %r9,%rax
   194f4:	4d 85 c0             	test   %r8,%r8
   194f7:	0f 84 b5 01 00 00    	je     196b2 <<unit::delay::Delay>::process_sample+0x2a2>
   194fd:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19501:	48 c1 e0 04          	shl    $0x4,%rax
   19505:	66 41 0f 10 14 00    	movupd (%r8,%rax,1),%xmm2
   1950b:	48 8d 41 ff          	lea    -0x1(%rcx),%rax
   1950f:	66 48 0f 6e d8       	movq   %rax,%xmm3
   19514:	66 0f 62 1d 94 c8 fe 	punpckldq -0x1376c(%rip),%xmm3        # 5db0 <__abi_tag+0x5ab4>
   1951b:	ff 
   1951c:	66 0f 5c d1          	subpd  %xmm1,%xmm2
   19520:	66 0f 5c 1d 28 c8 fe 	subpd  -0x137d8(%rip),%xmm3        # 5d50 <__abi_tag+0x5a54>
   19527:	ff 
   19528:	66 0f 28 e3          	movapd %xmm3,%xmm4
   1952c:	66 0f 15 e3          	unpckhpd %xmm3,%xmm4
   19530:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
   19534:	f2 0f 59 a6 98 00 00 	mulsd  0x98(%rsi),%xmm4
   1953b:	00 
   1953c:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19540:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
   19544:	66 0f 58 c1          	addpd  %xmm1,%xmm0
   19548:	66 0f 5c e8          	subpd  %xmm0,%xmm5
   1954c:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
   19550:	66 0f 59 ec          	mulpd  %xmm4,%xmm5
   19554:	66 0f 58 e8          	addpd  %xmm0,%xmm5
   19558:	66 0f 29 2c 24       	movapd %xmm5,(%rsp)
   1955d:	48 ff c1             	inc    %rcx
   19560:	48 89 8e 88 00 00 00 	mov    %rcx,0x88(%rsi)
   19567:	48 3b 8e 90 00 00 00 	cmp    0x90(%rsi),%rcx
   1956e:	76 31                	jbe    195a1 <<unit::delay::Delay>::process_sample+0x191>
   19570:	48 c7 86 88 00 00 00 	movq   $0x0,0x88(%rsi)
   19577:	00 00 00 00 
   1957b:	48 89 fb             	mov    %rdi,%rbx
   1957e:	48 89 f7             	mov    %rsi,%rdi
   19581:	49 89 d6             	mov    %rdx,%r14
   19584:	49 89 f7             	mov    %rsi,%r15
   19587:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
   1958d:	e8 be fc ff ff       	call   19250 <<unit::delay::Delay>::update_time>
   19592:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
   19598:	4c 89 fe             	mov    %r15,%rsi
   1959b:	4c 89 f2             	mov    %r14,%rdx
   1959e:	48 89 df             	mov    %rbx,%rdi
   195a1:	44 0f b6 46 3c       	movzbl 0x3c(%rsi),%r8d
   195a6:	49 83 f8 02          	cmp    $0x2,%r8
   195aa:	0f 83 a4 00 00 00    	jae    19654 <<unit::delay::Delay>::process_sample+0x244>
   195b0:	48 8b 46 10          	mov    0x10(%rsi),%rax
   195b4:	48 8b 4e 40          	mov    0x40(%rsi),%rcx
   195b8:	48 39 c1             	cmp    %rax,%rcx
   195bb:	0f 83 a8 00 00 00    	jae    19669 <<unit::delay::Delay>::process_sample+0x259>
   195c1:	66 0f 10 46 30       	movupd 0x30(%rsi),%xmm0
   195c6:	f2 0f 10 4e 28       	movsd  0x28(%rsi),%xmm1
   195cb:	45 89 c1             	mov    %r8d,%r9d
   195ce:	41 83 f1 01          	xor    $0x1,%r9d
   195d2:	f2 42 0f 10 14 cc    	movsd  (%rsp,%r9,8),%xmm2
   195d8:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
   195dc:	f2 42 0f 59 0c c4    	mulsd  (%rsp,%r8,8),%xmm1
   195e2:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   195e6:	49 89 c9             	mov    %rcx,%r9
   195e9:	49 c1 e1 04          	shl    $0x4,%r9
   195ed:	48 ff c1             	inc    %rcx
   195f0:	48 ff c8             	dec    %rax
   195f3:	48 21 c1             	and    %rax,%rcx
   195f6:	48 89 4e 40          	mov    %rcx,0x40(%rsi)
   195fa:	48 8b 4e 48          	mov    0x48(%rsi),%rcx
   195fe:	48 ff c1             	inc    %rcx
   19601:	48 39 c8             	cmp    %rcx,%rax
   19604:	48 0f 42 c8          	cmovb  %rax,%rcx
   19608:	48 89 4e 48          	mov    %rcx,0x48(%rsi)
   1960c:	66 0f 10 1a          	movupd (%rdx),%xmm3
   19610:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
   19614:	66 0f 5c eb          	subpd  %xmm3,%xmm5
   19618:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   1961c:	66 0f 59 c5          	mulpd  %xmm5,%xmm0
   19620:	66 0f 58 c3          	addpd  %xmm3,%xmm0
   19624:	66 0f 15 db          	unpckhpd %xmm3,%xmm3
   19628:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   1962c:	f2 43 0f 11 0c 08    	movsd  %xmm1,(%r8,%r9,1)
   19632:	f2 43 0f 11 5c 08 08 	movsd  %xmm3,0x8(%r8,%r9,1)
   19639:	66 0f 11 07          	movupd %xmm0,(%rdi)
   1963d:	eb 08                	jmp    19647 <<unit::delay::Delay>::process_sample+0x237>
   1963f:	66 0f 10 02          	movupd (%rdx),%xmm0
   19643:	66 0f 11 07          	movupd %xmm0,(%rdi)
   19647:	48 89 f8             	mov    %rdi,%rax
   1964a:	48 83 c4 20          	add    $0x20,%rsp
   1964e:	5b                   	pop    %rbx
   1964f:	41 5e                	pop    %r14
   19651:	41 5f                	pop    %r15
   19653:	c3                   	ret
   19654:	48 8d 15 0d 2b 04 00 	lea    0x42b0d(%rip),%rdx        # 5c168 <__frame_dummy_init_array_entry+0x1e8>
   1965b:	be 02 00 00 00       	mov    $0x2,%esi
   19660:	4c 89 c7             	mov    %r8,%rdi
   19663:	ff 15 d7 50 04 00    	call   *0x450d7(%rip)        # 5e740 <_DYNAMIC+0x278>
   19669:	48 8d 15 70 2b 04 00 	lea    0x42b70(%rip),%rdx        # 5c1e0 <__frame_dummy_init_array_entry+0x260>
   19670:	48 89 cf             	mov    %rcx,%rdi
   19673:	48 89 c6             	mov    %rax,%rsi
   19676:	ff 15 c4 50 04 00    	call   *0x450c4(%rip)        # 5e740 <_DYNAMIC+0x278>
   1967c:	48 8d 15 15 2b 04 00 	lea    0x42b15(%rip),%rdx        # 5c198 <__frame_dummy_init_array_entry+0x218>
   19683:	48 89 cf             	mov    %rcx,%rdi
   19686:	31 f6                	xor    %esi,%esi
   19688:	ff 15 b2 50 04 00    	call   *0x450b2(%rip)        # 5e740 <_DYNAMIC+0x278>
   1968e:	48 8d 15 1b 2b 04 00 	lea    0x42b1b(%rip),%rdx        # 5c1b0 <__frame_dummy_init_array_entry+0x230>
   19695:	48 89 cf             	mov    %rcx,%rdi
   19698:	31 f6                	xor    %esi,%esi
   1969a:	ff 15 a0 50 04 00    	call   *0x450a0(%rip)        # 5e740 <_DYNAMIC+0x278>
   196a0:	48 8d 15 f1 2a 04 00 	lea    0x42af1(%rip),%rdx        # 5c198 <__frame_dummy_init_array_entry+0x218>
   196a7:	48 89 c7             	mov    %rax,%rdi
   196aa:	31 f6                	xor    %esi,%esi
   196ac:	ff 15 8e 50 04 00    	call   *0x4508e(%rip)        # 5e740 <_DYNAMIC+0x278>
   196b2:	48 8d 15 f7 2a 04 00 	lea    0x42af7(%rip),%rdx        # 5c1b0 <__frame_dummy_init_array_entry+0x230>
   196b9:	48 89 c7             	mov    %rax,%rdi
   196bc:	31 f6                	xor    %esi,%esi
   196be:	ff 15 7c 50 04 00    	call   *0x4507c(%rip)        # 5e740 <_DYNAMIC+0x278>
   196c4:	cc                   	int3
   196c5:	cc                   	int3
   196c6:	cc                   	int3
   196c7:	cc                   	int3
   196c8:	cc                   	int3
   196c9:	cc                   	int3
   196ca:	cc                   	int3
   196cb:	cc                   	int3
   196cc:	cc                   	int3
   196cd:	cc                   	int3
   196ce:	cc                   	int3
   196cf:	cc                   	int3

