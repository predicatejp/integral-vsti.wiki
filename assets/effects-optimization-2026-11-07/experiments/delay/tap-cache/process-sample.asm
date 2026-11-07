0000000000019420 <<unit::delay::Delay>::process_sample>:
   19420:	41 57                	push   %r15
   19422:	41 56                	push   %r14
   19424:	53                   	push   %rbx
   19425:	48 83 ec 20          	sub    $0x20,%rsp
   19429:	83 7e 38 00          	cmpl   $0x0,0x38(%rsi)
   1942d:	0f 84 40 02 00 00    	je     19673 <<unit::delay::Delay>::process_sample+0x253>
   19433:	4c 8b 5e 70          	mov    0x70(%rsi),%r11
   19437:	66 0f 10 7e 78       	movupd 0x78(%rsi),%xmm7
   1943c:	4c 8b 46 10          	mov    0x10(%rsi),%r8
   19440:	48 8b 46 40          	mov    0x40(%rsi),%rax
   19444:	4d 8d 48 ff          	lea    -0x1(%r8),%r9
   19448:	48 89 c1             	mov    %rax,%rcx
   1944b:	4c 29 d9             	sub    %r11,%rcx
   1944e:	4c 21 c9             	and    %r9,%rcx
   19451:	4c 8b 56 48          	mov    0x48(%rsi),%r10
   19455:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   19459:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   1945d:	4d 39 d3             	cmp    %r10,%r11
   19460:	77 1a                	ja     1947c <<unit::delay::Delay>::process_sample+0x5c>
   19462:	4d 85 c0             	test   %r8,%r8
   19465:	0f 84 45 02 00 00    	je     196b0 <<unit::delay::Delay>::process_sample+0x290>
   1946b:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1946f:	49 89 ce             	mov    %rcx,%r14
   19472:	49 c1 e6 04          	shl    $0x4,%r14
   19476:	66 42 0f 10 04 33    	movupd (%rbx,%r14,1),%xmm0
   1947c:	4d 39 d3             	cmp    %r10,%r11
   1947f:	73 1d                	jae    1949e <<unit::delay::Delay>::process_sample+0x7e>
   19481:	48 ff c9             	dec    %rcx
   19484:	4c 21 c9             	and    %r9,%rcx
   19487:	4d 85 c0             	test   %r8,%r8
   1948a:	0f 84 32 02 00 00    	je     196c2 <<unit::delay::Delay>::process_sample+0x2a2>
   19490:	4c 8b 5e 08          	mov    0x8(%rsi),%r11
   19494:	48 c1 e1 04          	shl    $0x4,%rcx
   19498:	66 41 0f 10 0c 0b    	movupd (%r11,%rcx,1),%xmm1
   1949e:	66 0f 5c c8          	subpd  %xmm0,%xmm1
   194a2:	66 0f 14 ff          	unpcklpd %xmm7,%xmm7
   194a6:	66 0f 59 f9          	mulpd  %xmm1,%xmm7
   194aa:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   194ae:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   194b3:	48 8b 8e 88 00 00 00 	mov    0x88(%rsi),%rcx
   194ba:	48 85 c9             	test   %rcx,%rcx
   194bd:	0f 84 12 01 00 00    	je     195d5 <<unit::delay::Delay>::process_sample+0x1b5>
   194c3:	4c 8b 5e 60          	mov    0x60(%rsi),%r11
   194c7:	66 0f 10 46 68       	movupd 0x68(%rsi),%xmm0
   194cc:	4c 29 d8             	sub    %r11,%rax
   194cf:	4c 21 c8             	and    %r9,%rax
   194d2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
   194d6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   194da:	4d 39 d3             	cmp    %r10,%r11
   194dd:	77 1a                	ja     194f9 <<unit::delay::Delay>::process_sample+0xd9>
   194df:	4d 85 c0             	test   %r8,%r8
   194e2:	0f 84 ec 01 00 00    	je     196d4 <<unit::delay::Delay>::process_sample+0x2b4>
   194e8:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   194ec:	49 89 c6             	mov    %rax,%r14
   194ef:	49 c1 e6 04          	shl    $0x4,%r14
   194f3:	66 42 0f 10 0c 33    	movupd (%rbx,%r14,1),%xmm1
   194f9:	4d 39 d3             	cmp    %r10,%r11
   194fc:	73 1d                	jae    1951b <<unit::delay::Delay>::process_sample+0xfb>
   194fe:	48 ff c8             	dec    %rax
   19501:	4c 21 c8             	and    %r9,%rax
   19504:	4d 85 c0             	test   %r8,%r8
   19507:	0f 84 d9 01 00 00    	je     196e6 <<unit::delay::Delay>::process_sample+0x2c6>
   1950d:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19511:	48 c1 e0 04          	shl    $0x4,%rax
   19515:	66 41 0f 10 14 00    	movupd (%r8,%rax,1),%xmm2
   1951b:	66 0f 5c d1          	subpd  %xmm1,%xmm2
   1951f:	48 8d 41 ff          	lea    -0x1(%rcx),%rax
   19523:	66 48 0f 6e d8       	movq   %rax,%xmm3
   19528:	f3 0f 7e 25 80 c8 fe 	movq   -0x13780(%rip),%xmm4        # 5db0 <__abi_tag+0x5ab4>
   1952f:	ff 
   19530:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   19534:	66 0f 28 2d 14 c8 fe 	movapd -0x137ec(%rip),%xmm5        # 5d50 <__abi_tag+0x5a54>
   1953b:	ff 
   1953c:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   19540:	66 0f 28 f3          	movapd %xmm3,%xmm6
   19544:	66 0f 15 f3          	unpckhpd %xmm3,%xmm6
   19548:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
   1954c:	48 8b 86 90 00 00 00 	mov    0x90(%rsi),%rax
   19553:	4c 8d 40 ff          	lea    -0x1(%rax),%r8
   19557:	66 49 0f 6e d8       	movq   %r8,%xmm3
   1955c:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   19560:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   19564:	66 0f 28 e3          	movapd %xmm3,%xmm4
   19568:	66 0f 15 e3          	unpckhpd %xmm3,%xmm4
   1956c:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
   19570:	f2 0f 5e f4          	divsd  %xmm4,%xmm6
   19574:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19578:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
   1957c:	66 0f 58 c1          	addpd  %xmm1,%xmm0
   19580:	66 0f 5c f8          	subpd  %xmm0,%xmm7
   19584:	66 0f 14 f6          	unpcklpd %xmm6,%xmm6
   19588:	66 0f 59 fe          	mulpd  %xmm6,%xmm7
   1958c:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   19590:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   19595:	48 ff c1             	inc    %rcx
   19598:	48 89 8e 88 00 00 00 	mov    %rcx,0x88(%rsi)
   1959f:	48 39 c1             	cmp    %rax,%rcx
   195a2:	76 31                	jbe    195d5 <<unit::delay::Delay>::process_sample+0x1b5>
   195a4:	48 c7 86 88 00 00 00 	movq   $0x0,0x88(%rsi)
   195ab:	00 00 00 00 
   195af:	48 89 fb             	mov    %rdi,%rbx
   195b2:	48 89 f7             	mov    %rsi,%rdi
   195b5:	49 89 d6             	mov    %rdx,%r14
   195b8:	49 89 f7             	mov    %rsi,%r15
   195bb:	66 0f 29 7c 24 10    	movapd %xmm7,0x10(%rsp)
   195c1:	e8 9a fc ff ff       	call   19260 <<unit::delay::Delay>::update_time>
   195c6:	66 0f 28 7c 24 10    	movapd 0x10(%rsp),%xmm7
   195cc:	4c 89 fe             	mov    %r15,%rsi
   195cf:	4c 89 f2             	mov    %r14,%rdx
   195d2:	48 89 df             	mov    %rbx,%rdi
   195d5:	44 0f b6 46 3c       	movzbl 0x3c(%rsi),%r8d
   195da:	49 83 f8 02          	cmp    $0x2,%r8
   195de:	0f 83 a4 00 00 00    	jae    19688 <<unit::delay::Delay>::process_sample+0x268>
   195e4:	48 8b 46 10          	mov    0x10(%rsi),%rax
   195e8:	48 8b 4e 40          	mov    0x40(%rsi),%rcx
   195ec:	48 39 c1             	cmp    %rax,%rcx
   195ef:	0f 83 a8 00 00 00    	jae    1969d <<unit::delay::Delay>::process_sample+0x27d>
   195f5:	66 0f 10 46 30       	movupd 0x30(%rsi),%xmm0
   195fa:	f2 0f 10 4e 28       	movsd  0x28(%rsi),%xmm1
   195ff:	45 89 c1             	mov    %r8d,%r9d
   19602:	41 83 f1 01          	xor    $0x1,%r9d
   19606:	f2 42 0f 10 14 cc    	movsd  (%rsp,%r9,8),%xmm2
   1960c:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
   19610:	f2 42 0f 59 0c c4    	mulsd  (%rsp,%r8,8),%xmm1
   19616:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   1961a:	49 89 c9             	mov    %rcx,%r9
   1961d:	49 c1 e1 04          	shl    $0x4,%r9
   19621:	48 ff c1             	inc    %rcx
   19624:	48 ff c8             	dec    %rax
   19627:	48 21 c1             	and    %rax,%rcx
   1962a:	48 89 4e 40          	mov    %rcx,0x40(%rsi)
   1962e:	48 8b 4e 48          	mov    0x48(%rsi),%rcx
   19632:	48 ff c1             	inc    %rcx
   19635:	48 39 c8             	cmp    %rcx,%rax
   19638:	48 0f 42 c8          	cmovb  %rax,%rcx
   1963c:	48 89 4e 48          	mov    %rcx,0x48(%rsi)
   19640:	66 0f 10 1a          	movupd (%rdx),%xmm3
   19644:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
   19648:	66 0f 5c fb          	subpd  %xmm3,%xmm7
   1964c:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19650:	66 0f 59 c7          	mulpd  %xmm7,%xmm0
   19654:	66 0f 58 c3          	addpd  %xmm3,%xmm0
   19658:	66 0f 15 db          	unpckhpd %xmm3,%xmm3
   1965c:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   19660:	f2 43 0f 11 0c 08    	movsd  %xmm1,(%r8,%r9,1)
   19666:	f2 43 0f 11 5c 08 08 	movsd  %xmm3,0x8(%r8,%r9,1)
   1966d:	66 0f 11 07          	movupd %xmm0,(%rdi)
   19671:	eb 08                	jmp    1967b <<unit::delay::Delay>::process_sample+0x25b>
   19673:	66 0f 10 02          	movupd (%rdx),%xmm0
   19677:	66 0f 11 07          	movupd %xmm0,(%rdi)
   1967b:	48 89 f8             	mov    %rdi,%rax
   1967e:	48 83 c4 20          	add    $0x20,%rsp
   19682:	5b                   	pop    %rbx
   19683:	41 5e                	pop    %r14
   19685:	41 5f                	pop    %r15
   19687:	c3                   	ret
   19688:	48 8d 15 b9 2a 04 00 	lea    0x42ab9(%rip),%rdx        # 5c148 <__frame_dummy_init_array_entry+0x1e8>
   1968f:	be 02 00 00 00       	mov    $0x2,%esi
   19694:	4c 89 c7             	mov    %r8,%rdi
   19697:	ff 15 83 50 04 00    	call   *0x45083(%rip)        # 5e720 <_DYNAMIC+0x278>
   1969d:	48 8d 15 1c 2b 04 00 	lea    0x42b1c(%rip),%rdx        # 5c1c0 <__frame_dummy_init_array_entry+0x260>
   196a4:	48 89 cf             	mov    %rcx,%rdi
   196a7:	48 89 c6             	mov    %rax,%rsi
   196aa:	ff 15 70 50 04 00    	call   *0x45070(%rip)        # 5e720 <_DYNAMIC+0x278>
   196b0:	48 8d 15 c1 2a 04 00 	lea    0x42ac1(%rip),%rdx        # 5c178 <__frame_dummy_init_array_entry+0x218>
   196b7:	48 89 cf             	mov    %rcx,%rdi
   196ba:	31 f6                	xor    %esi,%esi
   196bc:	ff 15 5e 50 04 00    	call   *0x4505e(%rip)        # 5e720 <_DYNAMIC+0x278>
   196c2:	48 8d 15 c7 2a 04 00 	lea    0x42ac7(%rip),%rdx        # 5c190 <__frame_dummy_init_array_entry+0x230>
   196c9:	48 89 cf             	mov    %rcx,%rdi
   196cc:	31 f6                	xor    %esi,%esi
   196ce:	ff 15 4c 50 04 00    	call   *0x4504c(%rip)        # 5e720 <_DYNAMIC+0x278>
   196d4:	48 8d 15 9d 2a 04 00 	lea    0x42a9d(%rip),%rdx        # 5c178 <__frame_dummy_init_array_entry+0x218>
   196db:	48 89 c7             	mov    %rax,%rdi
   196de:	31 f6                	xor    %esi,%esi
   196e0:	ff 15 3a 50 04 00    	call   *0x4503a(%rip)        # 5e720 <_DYNAMIC+0x278>
   196e6:	48 8d 15 a3 2a 04 00 	lea    0x42aa3(%rip),%rdx        # 5c190 <__frame_dummy_init_array_entry+0x230>
   196ed:	48 89 c7             	mov    %rax,%rdi
   196f0:	31 f6                	xor    %esi,%esi
   196f2:	ff 15 28 50 04 00    	call   *0x45028(%rip)        # 5e720 <_DYNAMIC+0x278>
   196f8:	cc                   	int3
   196f9:	cc                   	int3
   196fa:	cc                   	int3
   196fb:	cc                   	int3
   196fc:	cc                   	int3
   196fd:	cc                   	int3
   196fe:	cc                   	int3
   196ff:	cc                   	int3

