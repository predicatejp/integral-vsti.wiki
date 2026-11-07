0000000000019480 <<unit::delay::Delay>::process_sample>:
   19480:	41 57                	push   %r15
   19482:	41 56                	push   %r14
   19484:	53                   	push   %rbx
   19485:	48 83 ec 20          	sub    $0x20,%rsp
   19489:	83 7e 38 00          	cmpl   $0x0,0x38(%rsi)
   1948d:	0f 84 f8 02 00 00    	je     1978b <<unit::delay::Delay>::process_sample+0x30b>
   19493:	f2 0f 10 7e 68       	movsd  0x68(%rsi),%xmm7
   19498:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
   1949d:	48 89 c1             	mov    %rax,%rcx
   194a0:	48 c1 f9 3f          	sar    $0x3f,%rcx
   194a4:	66 0f 28 c7          	movapd %xmm7,%xmm0
   194a8:	f2 0f 5c 05 98 e7 fe 	subsd  -0x11868(%rip),%xmm0        # 7c48 <anon.4fb88c25de051d104d844c5097311836.0.llvm.15919380379701999867+0x198e>
   194af:	ff 
   194b0:	f2 4c 0f 2c c0       	cvttsd2si %xmm0,%r8
   194b5:	49 21 c8             	and    %rcx,%r8
   194b8:	49 09 c0             	or     %rax,%r8
   194bb:	31 c0                	xor    %eax,%eax
   194bd:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   194c1:	66 0f 2e f8          	ucomisd %xmm0,%xmm7
   194c5:	49 0f 43 c0          	cmovae %r8,%rax
   194c9:	66 0f 2e 3d 17 e7 fe 	ucomisd -0x118e9(%rip),%xmm7        # 7be8 <anon.4fb88c25de051d104d844c5097311836.0.llvm.15919380379701999867+0x192e>
   194d0:	ff 
   194d1:	49 c7 c3 ff ff ff ff 	mov    $0xffffffffffffffff,%r11
   194d8:	4c 0f 46 d8          	cmovbe %rax,%r11
   194dc:	4c 8b 46 10          	mov    0x10(%rsi),%r8
   194e0:	48 8b 46 40          	mov    0x40(%rsi),%rax
   194e4:	4d 8d 48 ff          	lea    -0x1(%r8),%r9
   194e8:	48 89 c1             	mov    %rax,%rcx
   194eb:	4c 29 d9             	sub    %r11,%rcx
   194ee:	4c 21 c9             	and    %r9,%rcx
   194f1:	4c 8b 56 48          	mov    0x48(%rsi),%r10
   194f5:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   194f9:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   194fd:	4d 39 d3             	cmp    %r10,%r11
   19500:	77 1a                	ja     1951c <<unit::delay::Delay>::process_sample+0x9c>
   19502:	4d 85 c0             	test   %r8,%r8
   19505:	0f 84 bd 02 00 00    	je     197c8 <<unit::delay::Delay>::process_sample+0x348>
   1950b:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1950f:	49 89 ce             	mov    %rcx,%r14
   19512:	49 c1 e6 04          	shl    $0x4,%r14
   19516:	66 42 0f 10 04 33    	movupd (%rbx,%r14,1),%xmm0
   1951c:	4d 39 d3             	cmp    %r10,%r11
   1951f:	73 1c                	jae    1953d <<unit::delay::Delay>::process_sample+0xbd>
   19521:	48 ff c9             	dec    %rcx
   19524:	4c 21 c9             	and    %r9,%rcx
   19527:	4d 85 c0             	test   %r8,%r8
   1952a:	0f 84 aa 02 00 00    	je     197da <<unit::delay::Delay>::process_sample+0x35a>
   19530:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   19534:	48 c1 e1 04          	shl    $0x4,%rcx
   19538:	66 0f 10 0c 0b       	movupd (%rbx,%rcx,1),%xmm1
   1953d:	66 49 0f 6e d3       	movq   %r11,%xmm2
   19542:	66 0f 62 15 66 c8 fe 	punpckldq -0x1379a(%rip),%xmm2        # 5db0 <__abi_tag+0x5ab4>
   19549:	ff 
   1954a:	66 0f 5c 15 fe c7 fe 	subpd  -0x13802(%rip),%xmm2        # 5d50 <__abi_tag+0x5a54>
   19551:	ff 
   19552:	66 0f 28 da          	movapd %xmm2,%xmm3
   19556:	66 0f 15 da          	unpckhpd %xmm2,%xmm3
   1955a:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   1955e:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
   19562:	66 0f 5c c8          	subpd  %xmm0,%xmm1
   19566:	66 0f 14 ff          	unpcklpd %xmm7,%xmm7
   1956a:	66 0f 59 f9          	mulpd  %xmm1,%xmm7
   1956e:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   19572:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   19577:	48 8b 4e 78          	mov    0x78(%rsi),%rcx
   1957b:	48 85 c9             	test   %rcx,%rcx
   1957e:	0f 84 69 01 00 00    	je     196ed <<unit::delay::Delay>::process_sample+0x26d>
   19584:	f2 0f 10 46 60       	movsd  0x60(%rsi),%xmm0
   19589:	f2 4c 0f 2c d8       	cvttsd2si %xmm0,%r11
   1958e:	4c 89 db             	mov    %r11,%rbx
   19591:	48 c1 fb 3f          	sar    $0x3f,%rbx
   19595:	66 0f 28 c8          	movapd %xmm0,%xmm1
   19599:	f2 0f 5c 0d a7 e6 fe 	subsd  -0x11959(%rip),%xmm1        # 7c48 <anon.4fb88c25de051d104d844c5097311836.0.llvm.15919380379701999867+0x198e>
   195a0:	ff 
   195a1:	f2 4c 0f 2c f1       	cvttsd2si %xmm1,%r14
   195a6:	49 21 de             	and    %rbx,%r14
   195a9:	4d 09 de             	or     %r11,%r14
   195ac:	31 db                	xor    %ebx,%ebx
   195ae:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   195b2:	66 0f 2e c1          	ucomisd %xmm1,%xmm0
   195b6:	49 0f 43 de          	cmovae %r14,%rbx
   195ba:	66 0f 2e 05 26 e6 fe 	ucomisd -0x119da(%rip),%xmm0        # 7be8 <anon.4fb88c25de051d104d844c5097311836.0.llvm.15919380379701999867+0x192e>
   195c1:	ff 
   195c2:	49 c7 c3 ff ff ff ff 	mov    $0xffffffffffffffff,%r11
   195c9:	4c 0f 46 db          	cmovbe %rbx,%r11
   195cd:	4c 29 d8             	sub    %r11,%rax
   195d0:	4c 21 c8             	and    %r9,%rax
   195d3:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
   195d7:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   195db:	4d 39 d3             	cmp    %r10,%r11
   195de:	77 1a                	ja     195fa <<unit::delay::Delay>::process_sample+0x17a>
   195e0:	4d 85 c0             	test   %r8,%r8
   195e3:	0f 84 03 02 00 00    	je     197ec <<unit::delay::Delay>::process_sample+0x36c>
   195e9:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   195ed:	49 89 c6             	mov    %rax,%r14
   195f0:	49 c1 e6 04          	shl    $0x4,%r14
   195f4:	66 42 0f 10 0c 33    	movupd (%rbx,%r14,1),%xmm1
   195fa:	4d 39 d3             	cmp    %r10,%r11
   195fd:	73 1d                	jae    1961c <<unit::delay::Delay>::process_sample+0x19c>
   195ff:	48 ff c8             	dec    %rax
   19602:	4c 21 c8             	and    %r9,%rax
   19605:	4d 85 c0             	test   %r8,%r8
   19608:	0f 84 f0 01 00 00    	je     197fe <<unit::delay::Delay>::process_sample+0x37e>
   1960e:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19612:	48 c1 e0 04          	shl    $0x4,%rax
   19616:	66 41 0f 10 14 00    	movupd (%r8,%rax,1),%xmm2
   1961c:	66 49 0f 6e db       	movq   %r11,%xmm3
   19621:	f3 0f 7e 25 87 c7 fe 	movq   -0x13879(%rip),%xmm4        # 5db0 <__abi_tag+0x5ab4>
   19628:	ff 
   19629:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   1962d:	66 0f 28 2d 1b c7 fe 	movapd -0x138e5(%rip),%xmm5        # 5d50 <__abi_tag+0x5a54>
   19634:	ff 
   19635:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   19639:	66 0f 28 f3          	movapd %xmm3,%xmm6
   1963d:	66 0f 15 f3          	unpckhpd %xmm3,%xmm6
   19641:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
   19645:	f2 0f 5c c6          	subsd  %xmm6,%xmm0
   19649:	66 0f 5c d1          	subpd  %xmm1,%xmm2
   1964d:	48 8d 41 ff          	lea    -0x1(%rcx),%rax
   19651:	66 48 0f 6e d8       	movq   %rax,%xmm3
   19656:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   1965a:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   1965e:	66 0f 28 f3          	movapd %xmm3,%xmm6
   19662:	66 0f 15 f3          	unpckhpd %xmm3,%xmm6
   19666:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
   1966a:	48 8b 86 80 00 00 00 	mov    0x80(%rsi),%rax
   19671:	4c 8d 40 ff          	lea    -0x1(%rax),%r8
   19675:	66 49 0f 6e d8       	movq   %r8,%xmm3
   1967a:	66 0f 62 dc          	punpckldq %xmm4,%xmm3
   1967e:	66 0f 5c dd          	subpd  %xmm5,%xmm3
   19682:	66 0f 28 e3          	movapd %xmm3,%xmm4
   19686:	66 0f 15 e3          	unpckhpd %xmm3,%xmm4
   1968a:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
   1968e:	f2 0f 5e f4          	divsd  %xmm4,%xmm6
   19692:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19696:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
   1969a:	66 0f 58 c1          	addpd  %xmm1,%xmm0
   1969e:	66 0f 5c f8          	subpd  %xmm0,%xmm7
   196a2:	66 0f 14 f6          	unpcklpd %xmm6,%xmm6
   196a6:	66 0f 59 fe          	mulpd  %xmm6,%xmm7
   196aa:	66 0f 58 f8          	addpd  %xmm0,%xmm7
   196ae:	66 0f 29 3c 24       	movapd %xmm7,(%rsp)
   196b3:	48 ff c1             	inc    %rcx
   196b6:	48 89 4e 78          	mov    %rcx,0x78(%rsi)
   196ba:	48 39 c1             	cmp    %rax,%rcx
   196bd:	76 2e                	jbe    196ed <<unit::delay::Delay>::process_sample+0x26d>
   196bf:	48 c7 46 78 00 00 00 	movq   $0x0,0x78(%rsi)
   196c6:	00 
   196c7:	48 89 fb             	mov    %rdi,%rbx
   196ca:	48 89 f7             	mov    %rsi,%rdi
   196cd:	49 89 d6             	mov    %rdx,%r14
   196d0:	49 89 f7             	mov    %rsi,%r15
   196d3:	66 0f 29 7c 24 10    	movapd %xmm7,0x10(%rsp)
   196d9:	e8 72 fc ff ff       	call   19350 <<unit::delay::Delay>::update_time>
   196de:	66 0f 28 7c 24 10    	movapd 0x10(%rsp),%xmm7
   196e4:	4c 89 fe             	mov    %r15,%rsi
   196e7:	4c 89 f2             	mov    %r14,%rdx
   196ea:	48 89 df             	mov    %rbx,%rdi
   196ed:	44 0f b6 46 3c       	movzbl 0x3c(%rsi),%r8d
   196f2:	49 83 f8 02          	cmp    $0x2,%r8
   196f6:	0f 83 a4 00 00 00    	jae    197a0 <<unit::delay::Delay>::process_sample+0x320>
   196fc:	48 8b 46 10          	mov    0x10(%rsi),%rax
   19700:	48 8b 4e 40          	mov    0x40(%rsi),%rcx
   19704:	48 39 c1             	cmp    %rax,%rcx
   19707:	0f 83 a8 00 00 00    	jae    197b5 <<unit::delay::Delay>::process_sample+0x335>
   1970d:	66 0f 10 46 30       	movupd 0x30(%rsi),%xmm0
   19712:	f2 0f 10 4e 28       	movsd  0x28(%rsi),%xmm1
   19717:	45 89 c1             	mov    %r8d,%r9d
   1971a:	41 83 f1 01          	xor    $0x1,%r9d
   1971e:	f2 42 0f 10 14 cc    	movsd  (%rsp,%r9,8),%xmm2
   19724:	f2 0f 59 d1          	mulsd  %xmm1,%xmm2
   19728:	f2 42 0f 59 0c c4    	mulsd  (%rsp,%r8,8),%xmm1
   1972e:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   19732:	49 89 c9             	mov    %rcx,%r9
   19735:	49 c1 e1 04          	shl    $0x4,%r9
   19739:	48 ff c1             	inc    %rcx
   1973c:	48 ff c8             	dec    %rax
   1973f:	48 21 c1             	and    %rax,%rcx
   19742:	48 89 4e 40          	mov    %rcx,0x40(%rsi)
   19746:	48 8b 4e 48          	mov    0x48(%rsi),%rcx
   1974a:	48 ff c1             	inc    %rcx
   1974d:	48 39 c8             	cmp    %rcx,%rax
   19750:	48 0f 42 c8          	cmovb  %rax,%rcx
   19754:	48 89 4e 48          	mov    %rcx,0x48(%rsi)
   19758:	66 0f 10 1a          	movupd (%rdx),%xmm3
   1975c:	f2 0f 58 cb          	addsd  %xmm3,%xmm1
   19760:	66 0f 5c fb          	subpd  %xmm3,%xmm7
   19764:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19768:	66 0f 59 c7          	mulpd  %xmm7,%xmm0
   1976c:	66 0f 58 c3          	addpd  %xmm3,%xmm0
   19770:	66 0f 15 db          	unpckhpd %xmm3,%xmm3
   19774:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   19778:	f2 43 0f 11 0c 08    	movsd  %xmm1,(%r8,%r9,1)
   1977e:	f2 43 0f 11 5c 08 08 	movsd  %xmm3,0x8(%r8,%r9,1)
   19785:	66 0f 11 07          	movupd %xmm0,(%rdi)
   19789:	eb 08                	jmp    19793 <<unit::delay::Delay>::process_sample+0x313>
   1978b:	66 0f 10 02          	movupd (%rdx),%xmm0
   1978f:	66 0f 11 07          	movupd %xmm0,(%rdi)
   19793:	48 89 f8             	mov    %rdi,%rax
   19796:	48 83 c4 20          	add    $0x20,%rsp
   1979a:	5b                   	pop    %rbx
   1979b:	41 5e                	pop    %r14
   1979d:	41 5f                	pop    %r15
   1979f:	c3                   	ret
   197a0:	48 8d 15 b1 29 04 00 	lea    0x429b1(%rip),%rdx        # 5c158 <__frame_dummy_init_array_entry+0x1e8>
   197a7:	be 02 00 00 00       	mov    $0x2,%esi
   197ac:	4c 89 c7             	mov    %r8,%rdi
   197af:	ff 15 f3 4f 04 00    	call   *0x44ff3(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>
   197b5:	48 8d 15 14 2a 04 00 	lea    0x42a14(%rip),%rdx        # 5c1d0 <__frame_dummy_init_array_entry+0x260>
   197bc:	48 89 cf             	mov    %rcx,%rdi
   197bf:	48 89 c6             	mov    %rax,%rsi
   197c2:	ff 15 e0 4f 04 00    	call   *0x44fe0(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>
   197c8:	48 8d 15 b9 29 04 00 	lea    0x429b9(%rip),%rdx        # 5c188 <__frame_dummy_init_array_entry+0x218>
   197cf:	48 89 cf             	mov    %rcx,%rdi
   197d2:	31 f6                	xor    %esi,%esi
   197d4:	ff 15 ce 4f 04 00    	call   *0x44fce(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>
   197da:	48 8d 15 bf 29 04 00 	lea    0x429bf(%rip),%rdx        # 5c1a0 <__frame_dummy_init_array_entry+0x230>
   197e1:	48 89 cf             	mov    %rcx,%rdi
   197e4:	31 f6                	xor    %esi,%esi
   197e6:	ff 15 bc 4f 04 00    	call   *0x44fbc(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>
   197ec:	48 8d 15 95 29 04 00 	lea    0x42995(%rip),%rdx        # 5c188 <__frame_dummy_init_array_entry+0x218>
   197f3:	48 89 c7             	mov    %rax,%rdi
   197f6:	31 f6                	xor    %esi,%esi
   197f8:	ff 15 aa 4f 04 00    	call   *0x44faa(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>
   197fe:	48 8d 15 9b 29 04 00 	lea    0x4299b(%rip),%rdx        # 5c1a0 <__frame_dummy_init_array_entry+0x230>
   19805:	48 89 c7             	mov    %rax,%rdi
   19808:	31 f6                	xor    %esi,%esi
   1980a:	ff 15 98 4f 04 00    	call   *0x44f98(%rip)        # 5e7a8 <_DYNAMIC+0x2f0>

