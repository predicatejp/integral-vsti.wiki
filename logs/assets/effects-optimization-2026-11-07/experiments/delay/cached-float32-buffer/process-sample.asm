0000000000019430 <<unit::delay::Delay>::process_sample>:
   19430:	41 57                	push   %r15
   19432:	41 56                	push   %r14
   19434:	53                   	push   %rbx
   19435:	48 83 ec 20          	sub    $0x20,%rsp
   19439:	83 7e 38 00          	cmpl   $0x0,0x38(%rsi)
   1943d:	0f 84 0b 02 00 00    	je     1964e <<unit::delay::Delay>::process_sample+0x21e>
   19443:	4c 8b 5e 70          	mov    0x70(%rsi),%r11
   19447:	66 0f 10 6e 78       	movupd 0x78(%rsi),%xmm5
   1944c:	4c 8b 46 10          	mov    0x10(%rsi),%r8
   19450:	48 8b 46 40          	mov    0x40(%rsi),%rax
   19454:	4d 8d 48 ff          	lea    -0x1(%r8),%r9
   19458:	48 89 c1             	mov    %rax,%rcx
   1945b:	4c 29 d9             	sub    %r11,%rcx
   1945e:	4c 21 c9             	and    %r9,%rcx
   19461:	4c 8b 56 48          	mov    0x48(%rsi),%r10
   19465:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   19469:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
   1946d:	4d 39 d3             	cmp    %r10,%r11
   19470:	77 11                	ja     19483 <<unit::delay::Delay>::process_sample+0x53>
   19472:	4d 85 c0             	test   %r8,%r8
   19475:	0f 84 0e 02 00 00    	je     19689 <<unit::delay::Delay>::process_sample+0x259>
   1947b:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   1947f:	0f 5a 04 cb          	cvtps2pd (%rbx,%rcx,8),%xmm0
   19483:	4d 39 d3             	cmp    %r10,%r11
   19486:	73 18                	jae    194a0 <<unit::delay::Delay>::process_sample+0x70>
   19488:	48 ff c9             	dec    %rcx
   1948b:	4c 21 c9             	and    %r9,%rcx
   1948e:	4d 85 c0             	test   %r8,%r8
   19491:	0f 84 04 02 00 00    	je     1969b <<unit::delay::Delay>::process_sample+0x26b>
   19497:	4c 8b 5e 08          	mov    0x8(%rsi),%r11
   1949b:	41 0f 5a 0c cb       	cvtps2pd (%r11,%rcx,8),%xmm1
   194a0:	66 0f 5c c8          	subpd  %xmm0,%xmm1
   194a4:	66 0f 14 ed          	unpcklpd %xmm5,%xmm5
   194a8:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
   194ac:	66 0f 58 e8          	addpd  %xmm0,%xmm5
   194b0:	66 0f 29 2c 24       	movapd %xmm5,(%rsp)
   194b5:	48 8b 8e 88 00 00 00 	mov    0x88(%rsi),%rcx
   194bc:	48 85 c9             	test   %rcx,%rcx
   194bf:	0f 84 e0 00 00 00    	je     195a5 <<unit::delay::Delay>::process_sample+0x175>
   194c5:	4c 8b 5e 60          	mov    0x60(%rsi),%r11
   194c9:	66 0f 10 46 68       	movupd 0x68(%rsi),%xmm0
   194ce:	4c 29 d8             	sub    %r11,%rax
   194d1:	4c 21 c8             	and    %r9,%rax
   194d4:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
   194d8:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
   194dc:	4d 39 d3             	cmp    %r10,%r11
   194df:	77 11                	ja     194f2 <<unit::delay::Delay>::process_sample+0xc2>
   194e1:	4d 85 c0             	test   %r8,%r8
   194e4:	0f 84 c3 01 00 00    	je     196ad <<unit::delay::Delay>::process_sample+0x27d>
   194ea:	48 8b 5e 08          	mov    0x8(%rsi),%rbx
   194ee:	0f 5a 0c c3          	cvtps2pd (%rbx,%rax,8),%xmm1
   194f2:	4d 39 d3             	cmp    %r10,%r11
   194f5:	73 18                	jae    1950f <<unit::delay::Delay>::process_sample+0xdf>
   194f7:	48 ff c8             	dec    %rax
   194fa:	4c 21 c8             	and    %r9,%rax
   194fd:	4d 85 c0             	test   %r8,%r8
   19500:	0f 84 b9 01 00 00    	je     196bf <<unit::delay::Delay>::process_sample+0x28f>
   19506:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   1950a:	41 0f 5a 14 c0       	cvtps2pd (%r8,%rax,8),%xmm2
   1950f:	48 8d 41 ff          	lea    -0x1(%rcx),%rax
   19513:	66 48 0f 6e d8       	movq   %rax,%xmm3
   19518:	66 0f 62 1d 90 c8 fe 	punpckldq -0x13770(%rip),%xmm3        # 5db0 <__abi_tag+0x5ab4>
   1951f:	ff 
   19520:	66 0f 5c d1          	subpd  %xmm1,%xmm2
   19524:	66 0f 5c 1d 24 c8 fe 	subpd  -0x137dc(%rip),%xmm3        # 5d50 <__abi_tag+0x5a54>
   1952b:	ff 
   1952c:	66 0f 28 e3          	movapd %xmm3,%xmm4
   19530:	66 0f 15 e3          	unpckhpd %xmm3,%xmm4
   19534:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
   19538:	f2 0f 59 a6 98 00 00 	mulsd  0x98(%rsi),%xmm4
   1953f:	00 
   19540:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
   19544:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
   19548:	66 0f 58 c1          	addpd  %xmm1,%xmm0
   1954c:	66 0f 5c e8          	subpd  %xmm0,%xmm5
   19550:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
   19554:	66 0f 59 ec          	mulpd  %xmm4,%xmm5
   19558:	66 0f 58 e8          	addpd  %xmm0,%xmm5
   1955c:	66 0f 29 2c 24       	movapd %xmm5,(%rsp)
   19561:	48 ff c1             	inc    %rcx
   19564:	48 89 8e 88 00 00 00 	mov    %rcx,0x88(%rsi)
   1956b:	48 3b 8e 90 00 00 00 	cmp    0x90(%rsi),%rcx
   19572:	76 31                	jbe    195a5 <<unit::delay::Delay>::process_sample+0x175>
   19574:	48 c7 86 88 00 00 00 	movq   $0x0,0x88(%rsi)
   1957b:	00 00 00 00 
   1957f:	48 89 fb             	mov    %rdi,%rbx
   19582:	48 89 f7             	mov    %rsi,%rdi
   19585:	49 89 d6             	mov    %rdx,%r14
   19588:	49 89 f7             	mov    %rsi,%r15
   1958b:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
   19591:	e8 da fc ff ff       	call   19270 <<unit::delay::Delay>::update_time>
   19596:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
   1959c:	4c 89 fe             	mov    %r15,%rsi
   1959f:	4c 89 f2             	mov    %r14,%rdx
   195a2:	48 89 df             	mov    %rbx,%rdi
   195a5:	44 0f b6 46 3c       	movzbl 0x3c(%rsi),%r8d
   195aa:	49 83 f8 02          	cmp    $0x2,%r8
   195ae:	0f 83 ad 00 00 00    	jae    19661 <<unit::delay::Delay>::process_sample+0x231>
   195b4:	48 8b 4e 10          	mov    0x10(%rsi),%rcx
   195b8:	48 8b 46 40          	mov    0x40(%rsi),%rax
   195bc:	48 39 c8             	cmp    %rcx,%rax
   195bf:	0f 83 b1 00 00 00    	jae    19676 <<unit::delay::Delay>::process_sample+0x246>
   195c5:	f2 0f 10 46 28       	movsd  0x28(%rsi),%xmm0
   195ca:	45 89 c1             	mov    %r8d,%r9d
   195cd:	41 83 f1 01          	xor    $0x1,%r9d
   195d1:	f2 42 0f 10 14 cc    	movsd  (%rsp,%r9,8),%xmm2
   195d7:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
   195db:	f2 42 0f 59 04 c4    	mulsd  (%rsp,%r8,8),%xmm0
   195e1:	66 0f 10 4e 30       	movupd 0x30(%rsi),%xmm1
   195e6:	4c 8b 46 08          	mov    0x8(%rsi),%r8
   195ea:	4c 8d 48 01          	lea    0x1(%rax),%r9
   195ee:	48 ff c9             	dec    %rcx
   195f1:	49 21 c9             	and    %rcx,%r9
   195f4:	4c 89 4e 40          	mov    %r9,0x40(%rsi)
   195f8:	4c 8b 4e 48          	mov    0x48(%rsi),%r9
   195fc:	49 ff c1             	inc    %r9
   195ff:	4c 39 c9             	cmp    %r9,%rcx
   19602:	4c 0f 42 c9          	cmovb  %rcx,%r9
   19606:	4c 89 4e 48          	mov    %r9,0x48(%rsi)
   1960a:	66 0f 10 1a          	movupd (%rdx),%xmm3
   1960e:	f2 0f 58 c3          	addsd  %xmm3,%xmm0
   19612:	66 0f 5c eb          	subpd  %xmm3,%xmm5
   19616:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
   1961a:	66 0f 59 cd          	mulpd  %xmm5,%xmm1
   1961e:	66 0f 58 cb          	addpd  %xmm3,%xmm1
   19622:	66 0f 15 db          	unpckhpd %xmm3,%xmm3
   19626:	f2 0f 58 da          	addsd  %xmm2,%xmm3
   1962a:	0f 57 d2             	xorps  %xmm2,%xmm2
   1962d:	f2 0f 5a d3          	cvtsd2ss %xmm3,%xmm2
   19631:	66 0f 7e d1          	movd   %xmm2,%ecx
   19635:	48 c1 e1 20          	shl    $0x20,%rcx
   19639:	f2 0f 5a c0          	cvtsd2ss %xmm0,%xmm0
   1963d:	66 0f 7e c2          	movd   %xmm0,%edx
   19641:	48 09 ca             	or     %rcx,%rdx
   19644:	49 89 14 c0          	mov    %rdx,(%r8,%rax,8)
   19648:	66 0f 11 0f          	movupd %xmm1,(%rdi)
   1964c:	eb 06                	jmp    19654 <<unit::delay::Delay>::process_sample+0x224>
   1964e:	0f 10 02             	movups (%rdx),%xmm0
   19651:	0f 11 07             	movups %xmm0,(%rdi)
   19654:	48 89 f8             	mov    %rdi,%rax
   19657:	48 83 c4 20          	add    $0x20,%rsp
   1965b:	5b                   	pop    %rbx
   1965c:	41 5e                	pop    %r14
   1965e:	41 5f                	pop    %r15
   19660:	c3                   	ret
   19661:	48 8d 15 c0 2a 04 00 	lea    0x42ac0(%rip),%rdx        # 5c128 <__frame_dummy_init_array_entry+0x1e8>
   19668:	be 02 00 00 00       	mov    $0x2,%esi
   1966d:	4c 89 c7             	mov    %r8,%rdi
   19670:	ff 15 8a 50 04 00    	call   *0x4508a(%rip)        # 5e700 <_DYNAMIC+0x278>
   19676:	48 8d 15 23 2b 04 00 	lea    0x42b23(%rip),%rdx        # 5c1a0 <__frame_dummy_init_array_entry+0x260>
   1967d:	48 89 c7             	mov    %rax,%rdi
   19680:	48 89 ce             	mov    %rcx,%rsi
   19683:	ff 15 77 50 04 00    	call   *0x45077(%rip)        # 5e700 <_DYNAMIC+0x278>
   19689:	48 8d 15 c8 2a 04 00 	lea    0x42ac8(%rip),%rdx        # 5c158 <__frame_dummy_init_array_entry+0x218>
   19690:	48 89 cf             	mov    %rcx,%rdi
   19693:	31 f6                	xor    %esi,%esi
   19695:	ff 15 65 50 04 00    	call   *0x45065(%rip)        # 5e700 <_DYNAMIC+0x278>
   1969b:	48 8d 15 ce 2a 04 00 	lea    0x42ace(%rip),%rdx        # 5c170 <__frame_dummy_init_array_entry+0x230>
   196a2:	48 89 cf             	mov    %rcx,%rdi
   196a5:	31 f6                	xor    %esi,%esi
   196a7:	ff 15 53 50 04 00    	call   *0x45053(%rip)        # 5e700 <_DYNAMIC+0x278>
   196ad:	48 8d 15 a4 2a 04 00 	lea    0x42aa4(%rip),%rdx        # 5c158 <__frame_dummy_init_array_entry+0x218>
   196b4:	48 89 c7             	mov    %rax,%rdi
   196b7:	31 f6                	xor    %esi,%esi
   196b9:	ff 15 41 50 04 00    	call   *0x45041(%rip)        # 5e700 <_DYNAMIC+0x278>
   196bf:	48 8d 15 aa 2a 04 00 	lea    0x42aaa(%rip),%rdx        # 5c170 <__frame_dummy_init_array_entry+0x230>
   196c6:	48 89 c7             	mov    %rax,%rdi
   196c9:	31 f6                	xor    %esi,%esi
   196cb:	ff 15 2f 50 04 00    	call   *0x4502f(%rip)        # 5e700 <_DYNAMIC+0x278>
   196d1:	cc                   	int3
   196d2:	cc                   	int3
   196d3:	cc                   	int3
   196d4:	cc                   	int3
   196d5:	cc                   	int3
   196d6:	cc                   	int3
   196d7:	cc                   	int3
   196d8:	cc                   	int3
   196d9:	cc                   	int3
   196da:	cc                   	int3
   196db:	cc                   	int3
   196dc:	cc                   	int3
   196dd:	cc                   	int3
   196de:	cc                   	int3
   196df:	cc                   	int3

