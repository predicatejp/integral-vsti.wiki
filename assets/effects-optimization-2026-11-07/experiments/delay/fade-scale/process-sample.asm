00000000000194a0 <<unit::delay::Delay>::process_sample>:
   194a0:	41 57                	push   %r15
   194a2:	41 56                	push   %r14
   194a4:	53                   	push   %rbx
   194a5:	48 83 ec 20          	sub    $0x20,%rsp
   194a9:	83 7e 38 00          	cmpl   $0x0,0x38(%rsi)
   194ad:	0f 84 dc 02 00 00    	je     1978f <<unit::delay::Delay>::process_sample+0x2ef>
   194b3:	f2 0f 10 7e 68       	movsd  0x68(%rsi),%xmm7
   194b8:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
   194bd:	48 89 c1             	mov    %rax,%rcx
   194c0:	48 c1 f9 3f          	sar    $0x3f,%rcx
   194c4:	66 0f 28 c7          	movapd %xmm7,%xmm0
   194c8:	f2 0f 5c 05 80 e7 fe 	subsd  -0x11880(%rip),%xmm0        # 7c50 <anon.4fb88c25de051d104d844c5097311836.0.llvm.1730345326602131266+0x217>
   194cf:	ff 
   194d0:	f2 4c 0f 2c c0       	cvttsd2si %xmm0,%r8
   194d5:	49 21 c8             	and    %rcx,%r8
   194d8:	49 09 c0             	or     %rax,%r8
   194db:	31 c0                	xor    %eax,%eax
   194dd:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   194e1:	66 0f 2e f8          	ucomisd %xmm0,%xmm7
   194e5:	49 0f 43 c0          	cmovae %r8,%rax
   194e9:	66 0f 2e 3d ff e6 fe 	ucomisd -0x11901(%rip),%xmm7        # 7bf0 <anon.4fb88c25de051d104d844c5097311836.0.llvm.1730345326602131266+0x1b7>
   194f0:	ff 
   194f1:	49 c7 c3 ff ff ff ff 	mov    $0xffffffffffffffff,%r11
   194f8:	4c 0f 46 d8          	cmovbe %rax,%r11
   194fc:	4c 8b 46 10          	mov    0x10(%rsi),%r8
   19500:	48 8b 46 40          	mov    0x40(%rsi),%rax
   19504:	4d 8d 48 ff          	lea    -0x1(%r8),%r9
   19508:	48 89 c1             	mov    %rax,%rcx
   1950b:	4c 29 d9             	sub    %r11,%rcx
   1950e:	4c 21 c9             	and    %r9,%rcx
   19511:	4c 8b 56 48          	mov    0x48(%rsi),%r10
   19515:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   19519:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   1951d:	4d 39 d3             	cmp    %r10,%r11
   19520:	77 1a                	ja     1953c <<unit::delay::Delay>::process_sample+0x9c>
   19522:	4d 85 c0             	test   %r8,%r8
   19525:	0f 84 a1 02 00 00    	je     197cc <<unit::delay::Delay>::process_sample+0x32c>
   1952b:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1952f:	49 89 ce             	mov    %rcx,%r14
   19532:	49 c1 e6 04          	shl    $0x4,%r14
   19536:	66 42 0f 10 04 33    	movupd (%rbx,%r14,1),%xmm0
   1953c:	4d 39 d3             	cmp    %r10,%r11
   1953f:	73 1c                	jae    1955d <<unit::delay::Delay>::process_sample+0xbd>
   19541:	48 ff c9             	dec    %rcx
   19544:	4c 21 c9             	and    %r9,%rcx
   19547:	4d 85 c0             	test   %r8,%r8
   1954a:	0f 84 8e 02 00 00    	je     197de <<unit::delay::Delay>::process_sample+0x33e>
   19550:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   19554:	48 c1 e1 04          	shl    $0x4,%rcx
   19558:	66 0f 10 0c 0b       	movupd (%rbx,%rcx,1),%xmm1
   1955d:	66 49 0f 6e d3       	movq   %r11,%xmm2
   19562:	66 0f 62 15 46 c8 fe 	punpckldq -0x137ba(%rip),%xmm2        # 5db0 <__abi_tag+0x5ab4>
   19569:	ff 
   1956a:	66 0f 5c 15 de c7 fe 	subpd  -0x13822(%rip),%xmm2        # 5d50 <__abi_tag+0x5a54>
   19571:	ff 
   19572:	66 0f 28 da          	movapd %xmm2,%xmm3
   19576:	66 0f 15 da          	unpckhpd %xmm2,%xmm3
   1957a:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   1957e:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
   19582:	66 0f 5c c8          	subpd  %xmm0,%xmm1
   19586:	66 0f 14 ff          	unpcklpd %xmm7,%xmm7
   1958a:	66 0f 59 f9          	mulpd  %xmm1,%xmm7
   1958e:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   19592:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   19597:	48 8b 4e 78          	mov    0x78(%rsi),%rcx
   1959b:	48 85 c9             	test   %rcx,%rcx
   1959e:	0f 84 4d 01 00 00    	je     196f1 <<unit::delay::Delay>::process_sample+0x251>
   195a4:	f2 0f 10 46 60       	movsd  0x60(%rsi),%xmm0
   195a9:	f2 4c 0f 2c d8       	cvttsd2si %xmm0,%r11
   195ae:	4c 89 db             	mov    %r11,%rbx
   195b1:	48 c1 fb 3f          	sar    $0x3f,%rbx
   195b5:	66 0f 28 c8          	movapd %xmm0,%xmm1
   195b9:	f2 0f 5c 0d 8f e6 fe 	subsd  -0x11971(%rip),%xmm1        # 7c50 <anon.4fb88c25de051d104d844c5097311836.0.llvm.1730345326602131266+0x217>
   195c0:	ff 
   195c1:	f2 4c 0f 2c f1       	cvttsd2si %xmm1,%r14
   195c6:	49 21 de             	and    %rbx,%r14
   195c9:	4d 09 de             	or     %r11,%r14
   195cc:	31 db                	xor    %ebx,%ebx
   195ce:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   195d2:	66 0f 2e c1          	ucomisd %xmm1,%xmm0
   195d6:	49 0f 43 de          	cmovae %r14,%rbx
   195da:	66 0f 2e 05 0e e6 fe 	ucomisd -0x119f2(%rip),%xmm0        # 7bf0 <anon.4fb88c25de051d104d844c5097311836.0.llvm.1730345326602131266+0x1b7>
   195e1:	ff 
   195e2:	49 c7 c3 ff ff ff ff 	mov    $0xffffffffffffffff,%r11
   195e9:	4c 0f 46 db          	cmovbe %rbx,%r11
   195ed:	4c 29 d8             	sub    %r11,%rax
   195f0:	4c 21 c8             	and    %r9,%rax
   195f3:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
   195f7:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   195fb:	4d 39 d3             	cmp    %r10,%r11
   195fe:	77 1a                	ja     1961a <<unit::delay::Delay>::process_sample+0x17a>
   19600:	4d 85 c0             	test   %r8,%r8
   19603:	0f 84 e7 01 00 00    	je     197f0 <<unit::delay::Delay>::process_sample+0x350>
   19609:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1960d:	49 89 c6             	mov    %rax,%r14
   19610:	49 c1 e6 04          	shl    $0x4,%r14
   19614:	66 42 0f 10 0c 33    	movupd (%rbx,%r14,1),%xmm1
   1961a:	4d 39 d3             	cmp    %r10,%r11
   1961d:	73 1d                	jae    1963c <<unit::delay::Delay>::process_sample+0x19c>
   1961f:	48 ff c8             	dec    %rax
   19622:	4c 21 c8             	and    %r9,%rax
   19625:	4d 85 c0             	test   %r8,%r8
   19628:	0f 84 d4 01 00 00    	je     19802 <<unit::delay::Delay>::process_sample+0x362>
   1962e:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19632:	48 c1 e0 04          	shl    $0x4,%rax
   19636:	66 41 0f 10 14 00    	movupd (%r8,%rax,1),%xmm2
   1963c:	66 49 0f 6e db       	movq   %r11,%xmm3
   19641:	f3 0f 7e 25 67 c7 fe 	movq   -0x13899(%rip),%xmm4        # 5db0 <__abi_tag+0x5ab4>
   19648:	ff 
   19649:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   1964d:	66 0f 28 2d fb c6 fe 	movapd -0x13905(%rip),%xmm5        # 5d50 <__abi_tag+0x5a54>
   19654:	ff 
   19655:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   19659:	66 0f 28 f3          	movapd %xmm3,%xmm6
   1965d:	66 0f 15 f3          	unpckhpd %xmm3,%xmm6
   19661:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
   19665:	f2 0f 5c c6          	subsd  %xmm6,%xmm0
   19669:	66 0f 5c d1          	subpd  %xmm1,%xmm2
   1966d:	48 8d 41 ff          	lea    -0x1(%rcx),%rax
   19671:	66 48 0f 6e d8       	movq   %rax,%xmm3
   19676:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   1967a:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   1967e:	66 0f 28 e3          	movapd %xmm3,%xmm4
   19682:	66 0f 15 e3          	unpckhpd %xmm3,%xmm4
   19686:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
   1968a:	f2 0f 59 a6 88 00 00 	mulsd  0x88(%rsi),%xmm4
   19691:	00 
   19692:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19696:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
   1969a:	66 0f 58 c1          	addpd  %xmm1,%xmm0
   1969e:	66 0f 5c f8          	subpd  %xmm0,%xmm7
   196a2:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
   196a6:	66 0f 59 fc          	mulpd  %xmm4,%xmm7
   196aa:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   196ae:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   196b3:	48 ff c1             	inc    %rcx
   196b6:	48 89 4e 78          	mov    %rcx,0x78(%rsi)
   196ba:	48 3b 8e 80 00 00 00 	cmp    0x80(%rsi),%rcx
   196c1:	76 2e                	jbe    196f1 <<unit::delay::Delay>::process_sample+0x251>
   196c3:	48 c7 46 78 00 00 00 	movq   $0x0,0x78(%rsi)
   196ca:	00 
   196cb:	48 89 fb             	mov    %rdi,%rbx
   196ce:	48 89 f7             	mov    %rsi,%rdi
   196d1:	49 89 d6             	mov    %rdx,%r14
   196d4:	49 89 f7             	mov    %rsi,%r15
   196d7:	66 0f 29 7c 24 10    	movapd %xmm7,0x10(%rsp)
   196dd:	e8 8e fc ff ff       	call   19370 <<unit::delay::Delay>::update_time>
   196e2:	66 0f 28 7c 24 10    	movapd 0x10(%rsp),%xmm7
   196e8:	4c 89 fe             	mov    %r15,%rsi
   196eb:	4c 89 f2             	mov    %r14,%rdx
   196ee:	48 89 df             	mov    %rbx,%rdi
   196f1:	44 0f b6 46 3c       	movzbl 0x3c(%rsi),%r8d
   196f6:	49 83 f8 02          	cmp    $0x2,%r8
   196fa:	0f 83 a4 00 00 00    	jae    197a4 <<unit::delay::Delay>::process_sample+0x304>
   19700:	48 8b 46 10          	mov    0x10(%rsi),%rax
   19704:	48 8b 4e 40          	mov    0x40(%rsi),%rcx
   19708:	48 39 c1             	cmp    %rax,%rcx
   1970b:	0f 83 a8 00 00 00    	jae    197b9 <<unit::delay::Delay>::process_sample+0x319>
   19711:	66 0f 10 46 30       	movupd 0x30(%rsi),%xmm0
   19716:	f2 0f 10 4e 28       	movsd  0x28(%rsi),%xmm1
   1971b:	45 89 c1             	mov    %r8d,%r9d
   1971e:	41 83 f1 01          	xor    $0x1,%r9d
   19722:	f2 42 0f 10 14 cc    	movsd  (%rsp,%r9,8),%xmm2
   19728:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
   1972c:	f2 42 0f 59 0c c4    	mulsd  (%rsp,%r8,8),%xmm1
   19732:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19736:	49 89 c9             	mov    %rcx,%r9
   19739:	49 c1 e1 04          	shl    $0x4,%r9
   1973d:	48 ff c1             	inc    %rcx
   19740:	48 ff c8             	dec    %rax
   19743:	48 21 c1             	and    %rax,%rcx
   19746:	48 89 4e 40          	mov    %rcx,0x40(%rsi)
   1974a:	48 8b 4e 48          	mov    0x48(%rsi),%rcx
   1974e:	48 ff c1             	inc    %rcx
   19751:	48 39 c8             	cmp    %rcx,%rax
   19754:	48 0f 42 c8          	cmovb  %rax,%rcx
   19758:	48 89 4e 48          	mov    %rcx,0x48(%rsi)
   1975c:	66 0f 10 1a          	movupd (%rdx),%xmm3
   19760:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
   19764:	66 0f 5c fb          	subpd  %xmm3,%xmm7
   19768:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   1976c:	66 0f 59 c7          	mulpd  %xmm7,%xmm0
   19770:	66 0f 58 c3          	addpd  %xmm3,%xmm0
   19774:	66 0f 15 db          	unpckhpd %xmm3,%xmm3
   19778:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   1977c:	f2 43 0f 11 0c 08    	movsd  %xmm1,(%r8,%r9,1)
   19782:	f2 43 0f 11 5c 08 08 	movsd  %xmm3,0x8(%r8,%r9,1)
   19789:	66 0f 11 07          	movupd %xmm0,(%rdi)
   1978d:	eb 08                	jmp    19797 <<unit::delay::Delay>::process_sample+0x2f7>
   1978f:	66 0f 10 02          	movupd (%rdx),%xmm0
   19793:	66 0f 11 07          	movupd %xmm0,(%rdi)
   19797:	48 89 f8             	mov    %rdi,%rax
   1979a:	48 83 c4 20          	add    $0x20,%rsp
   1979e:	5b                   	pop    %rbx
   1979f:	41 5e                	pop    %r14
   197a1:	41 5f                	pop    %r15
   197a3:	c3                   	ret
   197a4:	48 8d 15 fd 29 04 00 	lea    0x429fd(%rip),%rdx        # 5c1a8 <__frame_dummy_init_array_entry+0x1e8>
   197ab:	be 02 00 00 00       	mov    $0x2,%esi
   197b0:	4c 89 c7             	mov    %r8,%rdi
   197b3:	ff 15 3f 50 04 00    	call   *0x4503f(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   197b9:	48 8d 15 60 2a 04 00 	lea    0x42a60(%rip),%rdx        # 5c220 <__frame_dummy_init_array_entry+0x260>
   197c0:	48 89 cf             	mov    %rcx,%rdi
   197c3:	48 89 c6             	mov    %rax,%rsi
   197c6:	ff 15 2c 50 04 00    	call   *0x4502c(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   197cc:	48 8d 15 05 2a 04 00 	lea    0x42a05(%rip),%rdx        # 5c1d8 <__frame_dummy_init_array_entry+0x218>
   197d3:	48 89 cf             	mov    %rcx,%rdi
   197d6:	31 f6                	xor    %esi,%esi
   197d8:	ff 15 1a 50 04 00    	call   *0x4501a(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   197de:	48 8d 15 0b 2a 04 00 	lea    0x42a0b(%rip),%rdx        # 5c1f0 <__frame_dummy_init_array_entry+0x230>
   197e5:	48 89 cf             	mov    %rcx,%rdi
   197e8:	31 f6                	xor    %esi,%esi
   197ea:	ff 15 08 50 04 00    	call   *0x45008(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   197f0:	48 8d 15 e1 29 04 00 	lea    0x429e1(%rip),%rdx        # 5c1d8 <__frame_dummy_init_array_entry+0x218>
   197f7:	48 89 c7             	mov    %rax,%rdi
   197fa:	31 f6                	xor    %esi,%esi
   197fc:	ff 15 f6 4f 04 00    	call   *0x44ff6(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   19802:	48 8d 15 e7 29 04 00 	lea    0x429e7(%rip),%rdx        # 5c1f0 <__frame_dummy_init_array_entry+0x230>
   19809:	48 89 c7             	mov    %rax,%rdi
   1980c:	31 f6                	xor    %esi,%esi
   1980e:	ff 15 e4 4f 04 00    	call   *0x44fe4(%rip)        # 5e7f8 <_DYNAMIC+0x2f0>
   19814:	cc                   	int3
   19815:	cc                   	int3
   19816:	cc                   	int3
   19817:	cc                   	int3
   19818:	cc                   	int3
   19819:	cc                   	int3
   1981a:	cc                   	int3
   1981b:	cc                   	int3
   1981c:	cc                   	int3
   1981d:	cc                   	int3
   1981e:	cc                   	int3
   1981f:	cc                   	int3

