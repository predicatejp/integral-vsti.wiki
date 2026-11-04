0000000000000000 <<voice_pair_win_after::voice::Voice>::generate_pair_sample>:
       0:	41 57                	push   %r15
       2:	41 56                	push   %r14
       4:	41 55                	push   %r13
       6:	41 54                	push   %r12
       8:	56                   	push   %rsi
       9:	57                   	push   %rdi
       a:	55                   	push   %rbp
       b:	53                   	push   %rbx
       c:	48 81 ec f8 01 00 00 	sub    $0x1f8,%rsp
      13:	66 44 0f 29 bc 24 e0 	movapd %xmm15,0x1e0(%rsp)
      1a:	01 00 00 
      1d:	66 44 0f 29 b4 24 d0 	movapd %xmm14,0x1d0(%rsp)
      24:	01 00 00 
      27:	66 44 0f 29 ac 24 c0 	movapd %xmm13,0x1c0(%rsp)
      2e:	01 00 00 
      31:	66 44 0f 29 a4 24 b0 	movapd %xmm12,0x1b0(%rsp)
      38:	01 00 00 
      3b:	66 44 0f 29 9c 24 a0 	movapd %xmm11,0x1a0(%rsp)
      42:	01 00 00 
      45:	66 44 0f 29 94 24 90 	movapd %xmm10,0x190(%rsp)
      4c:	01 00 00 
      4f:	66 44 0f 29 8c 24 80 	movapd %xmm9,0x180(%rsp)
      56:	01 00 00 
      59:	66 44 0f 29 84 24 70 	movapd %xmm8,0x170(%rsp)
      60:	01 00 00 
      63:	66 0f 29 bc 24 60 01 	movapd %xmm7,0x160(%rsp)
      6a:	00 00 
      6c:	0f 29 b4 24 50 01 00 	movaps %xmm6,0x150(%rsp)
      73:	00 
      74:	4c 89 cb             	mov    %r9,%rbx
      77:	4c 89 c7             	mov    %r8,%rdi
      7a:	66 0f 28 f1          	movapd %xmm1,%xmm6
      7e:	48 89 ce             	mov    %rcx,%rsi
      81:	66 0f 2e 89 10 0d 00 	ucomisd 0xd10(%rcx),%xmm1
      88:	00 
      89:	66 49 0f 7e cf       	movq   %xmm1,%r15
      8e:	75 06                	jne    96 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x96>
      90:	0f 8b 91 00 00 00    	jnp    127 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x127>
      96:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rax
      9d:	ff ff 7f 
      a0:	4c 21 f8             	and    %r15,%rax
      a3:	48 b9 00 00 00 00 00 	movabs $0xfff0000000000000,%rcx
      aa:	00 f0 ff 
      ad:	48 01 c1             	add    %rax,%rcx
      b0:	48 c1 e9 35          	shr    $0x35,%rcx
      b4:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
      ba:	0f 92 c0             	setb   %al
      bd:	4d 85 ff             	test   %r15,%r15
      c0:	0f 99 c1             	setns  %cl
      c3:	20 c1                	and    %al,%cl
      c5:	49 8d 47 ff          	lea    -0x1(%r15),%rax
      c9:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffff,%rdx
      d0:	ff 0f 00 
      d3:	48 39 d0             	cmp    %rdx,%rax
      d6:	0f 92 c0             	setb   %al
      d9:	08 c8                	or     %cl,%al
      db:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
      df:	0f 84 19 23 00 00    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
      e5:	f2 0f 11 b6 10 0d 00 	movsd  %xmm6,0xd10(%rsi)
      ec:	00 
      ed:	48 8d 96 20 0d 00 00 	lea    0xd20(%rsi),%rdx
      f4:	f2 0f 10 9e 18 0d 00 	movsd  0xd18(%rsi),%xmm3
      fb:	00 
      fc:	48 89 f1             	mov    %rsi,%rcx
      ff:	66 0f 28 d6          	movapd %xmm6,%xmm2
     103:	e8 00 00 00 00       	call   108 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x108>
			104: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::set_input
     108:	48 8d 8e a8 01 00 00 	lea    0x1a8(%rsi),%rcx
     10f:	48 8d 96 98 0d 00 00 	lea    0xd98(%rsi),%rdx
     116:	f2 0f 10 1d 00 00 00 	movsd  0x0(%rip),%xmm3        # 11e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x11e>
     11d:	00 
			11a: IMAGE_REL_AMD64_REL32	__real@3ff0000000000000
     11e:	66 0f 28 d6          	movapd %xmm6,%xmm2
     122:	e8 00 00 00 00       	call   127 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x127>
			123: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::set_input
     127:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
     12b:	48 83 3e 00          	cmpq   $0x0,(%rsi)
     12f:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
     134:	74 22                	je     158 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x158>
     136:	80 be 82 00 00 00 00 	cmpb   $0x0,0x82(%rsi)
     13d:	0f 85 1b 26 00 00    	jne    275e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x275e>
     143:	48 83 7e 68 00       	cmpq   $0x0,0x68(%rsi)
     148:	75 08                	jne    152 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x152>
     14a:	48 89 f1             	mov    %rsi,%rcx
     14d:	e8 00 00 00 00       	call   152 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x152>
			14e: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::refresh_value
     152:	f2 44 0f 10 66 50    	movsd  0x50(%rsi),%xmm12
     158:	4c 8d b6 a8 01 00 00 	lea    0x1a8(%rsi),%r14
     15f:	48 83 be a8 01 00 00 	cmpq   $0x0,0x1a8(%rsi)
     166:	00 
     167:	74 27                	je     190 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x190>
     169:	80 be 2a 02 00 00 00 	cmpb   $0x0,0x22a(%rsi)
     170:	0f 85 f5 25 00 00    	jne    276b <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x276b>
     176:	48 83 be 10 02 00 00 	cmpq   $0x0,0x210(%rsi)
     17d:	00 
     17e:	75 08                	jne    188 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x188>
     180:	4c 89 f1             	mov    %r14,%rcx
     183:	e8 00 00 00 00       	call   188 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x188>
			184: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::refresh_value
     188:	f2 0f 10 be f8 01 00 	movsd  0x1f8(%rsi),%xmm7
     18f:	00 
     190:	80 be e5 0d 00 00 00 	cmpb   $0x0,0xde5(%rsi)
     197:	74 35                	je     1ce <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ce>
     199:	f2 0f 59 be c0 0d 00 	mulsd  0xdc0(%rsi),%xmm7
     1a0:	00 
     1a1:	66 0f 2e be c8 0d 00 	ucomisd 0xdc8(%rsi),%xmm7
     1a8:	00 
     1a9:	75 02                	jne    1ad <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ad>
     1ab:	7b 21                	jnp    1ce <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ce>
     1ad:	66 0f 28 c7          	movapd %xmm7,%xmm0
     1b1:	f2 0f 5e 05 00 00 00 	divsd  0x0(%rip),%xmm0        # 1b9 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1b9>
     1b8:	00 
			1b5: IMAGE_REL_AMD64_REL32	__real@4092c00000000000
     1b9:	e8 00 00 00 00       	call   1be <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1be>
			1ba: IMAGE_REL_AMD64_REL32	exp2
     1be:	f2 0f 11 be c8 0d 00 	movsd  %xmm7,0xdc8(%rsi)
     1c5:	00 
     1c6:	f2 0f 11 86 d0 0d 00 	movsd  %xmm0,0xdd0(%rsi)
     1cd:	00 
     1ce:	0f b6 ae 80 00 00 00 	movzbl 0x80(%rsi),%ebp
     1d5:	48 89 f1             	mov    %rsi,%rcx
     1d8:	e8 00 00 00 00       	call   1dd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1dd>
			1d9: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::update_sample
     1dd:	4c 89 f1             	mov    %r14,%rcx
     1e0:	e8 00 00 00 00       	call   1e5 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e5>
			1e1: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::update_sample
     1e5:	40 84 ed             	test   %bpl,%bpl
     1e8:	0f 84 45 1d 00 00    	je     1f33 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1f33>
     1ee:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
     1f5:	00 
     1f6:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
     1fd:	00 00 00 00 00 
     202:	0f 10 86 e0 0c 00 00 	movups 0xce0(%rsi),%xmm0
     209:	0f 11 84 24 e0 00 00 	movups %xmm0,0xe0(%rsp)
     210:	00 
     211:	66 44 0f 10 07       	movupd (%rdi),%xmm8
     216:	66 44 0f 10 5f 10    	movupd 0x10(%rdi),%xmm11
     21c:	0f 10 47 20          	movups 0x20(%rdi),%xmm0
     220:	0f 29 84 24 30 01 00 	movaps %xmm0,0x130(%rsp)
     227:	00 
     228:	0f 10 47 30          	movups 0x30(%rdi),%xmm0
     22c:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
     233:	00 
     234:	66 0f 10 3b          	movupd (%rbx),%xmm7
     238:	0f 10 47 40          	movups 0x40(%rdi),%xmm0
     23c:	0f 29 84 24 10 01 00 	movaps %xmm0,0x110(%rsp)
     243:	00 
     244:	0f 10 47 50          	movups 0x50(%rdi),%xmm0
     248:	0f 29 84 24 00 01 00 	movaps %xmm0,0x100(%rsp)
     24f:	00 
     250:	66 0f 10 47 60       	movupd 0x60(%rdi),%xmm0
     255:	66 0f 29 84 24 f0 00 	movapd %xmm0,0xf0(%rsp)
     25c:	00 00 
     25e:	4c 8d be f0 0c 00 00 	lea    0xcf0(%rsi),%r15
     265:	66 45 0f 57 ff       	xorpd  %xmm15,%xmm15
     26a:	66 45 0f 57 f6       	xorpd  %xmm14,%xmm14
     26f:	41 bd 9b 01 00 00    	mov    $0x19b,%r13d
     275:	31 ed                	xor    %ebp,%ebp
     277:	4c 8d 64 24 50       	lea    0x50(%rsp),%r12
     27c:	f2 44 0f 10 15 00 00 	movsd  0x0(%rip),%xmm10        # 285 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x285>
     283:	00 00 
			281: IMAGE_REL_AMD64_REL32	__real@3ff0000000000000
     285:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 28e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x28e>
     28c:	00 00 
			28a: IMAGE_REL_AMD64_REL32	__real@3ca0000000000000
     28e:	31 ff                	xor    %edi,%edi
     290:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     294:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
     299:	66 0f 29 bc 24 40 01 	movapd %xmm7,0x140(%rsp)
     2a0:	00 00 
     2a2:	66 44 0f 29 44 24 30 	movapd %xmm8,0x30(%rsp)
     2a9:	eb 24                	jmp    2cf <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2cf>
     2ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
     2b0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     2b4:	48 81 c7 a8 fc ff ff 	add    $0xfffffffffffffca8,%rdi
     2bb:	49 ff cd             	dec    %r13
     2be:	48 83 c5 d8          	add    $0xffffffffffffffd8,%rbp
     2c2:	48 81 ff f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%rdi
     2c9:	0f 84 80 1c 00 00    	je     1f4f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1f4f>
     2cf:	c6 84 2e a7 02 00 00 	movb   $0x1,0x2a7(%rsi,%rbp,1)
     2d6:	01 
     2d7:	f2 0f 11 84 2e 90 02 	movsd  %xmm0,0x290(%rsi,%rbp,1)
     2de:	00 00 
     2e0:	48 85 ff             	test   %rdi,%rdi
     2e3:	74 1b                	je     300 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x300>
     2e5:	f2 42 0f 10 44 ee 18 	movsd  0x18(%rsi,%r13,8),%xmm0
     2ec:	f2 41 0f c2 c6 04    	cmpneqsd %xmm14,%xmm0
     2f2:	66 48 0f 7e c0       	movq   %xmm0,%rax
     2f7:	83 e0 01             	and    $0x1,%eax
     2fa:	eb 06                	jmp    302 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x302>
     2fc:	0f 1f 40 00          	nopl   0x0(%rax)
     300:	31 c0                	xor    %eax,%eax
     302:	48 8d 1c 2e          	lea    (%rsi,%rbp,1),%rbx
     306:	48 81 c3 80 02 00 00 	add    $0x280,%rbx
     30d:	88 84 2e a6 02 00 00 	mov    %al,0x2a6(%rsi,%rbp,1)
     314:	f2 42 0f 10 04 ee    	movsd  (%rsi,%r13,8),%xmm0
     31a:	66 41 0f 2e c6       	ucomisd %xmm14,%xmm0
     31f:	75 7f                	jne    3a0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x3a0>
     321:	7a 7d                	jp     3a0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x3a0>
     323:	f2 42 0f 10 84 ec 10 	movsd  -0xbf0(%rsp,%r13,8),%xmm0
     32a:	f4 ff ff 
     32d:	66 41 0f 2e c6       	ucomisd %xmm14,%xmm0
     332:	75 6c                	jne    3a0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x3a0>
     334:	7a 6a                	jp     3a0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x3a0>
     336:	48 8b 84 2e 98 02 00 	mov    0x298(%rsi,%rbp,1),%rax
     33d:	00 
     33e:	48 3b 84 3e 20 0c 00 	cmp    0xc20(%rsi,%rdi,1),%rax
     345:	00 
     346:	0f 84 e4 09 00 00    	je     d30 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xd30>
     34c:	c6 84 3e a8 0c 00 00 	movb   $0x0,0xca8(%rsi,%rdi,1)
     353:	00 
     354:	0f b6 8c 2e a5 02 00 	movzbl 0x2a5(%rsi,%rbp,1),%ecx
     35b:	00 
     35c:	85 c9                	test   %ecx,%ecx
     35e:	0f 84 cc 09 00 00    	je     d30 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xd30>
     364:	83 f9 01             	cmp    $0x1,%ecx
     367:	0f 85 8c 07 00 00    	jne    af9 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xaf9>
     36d:	66 45 0f 11 bc 3f 60 	movupd %xmm15,-0x1a0(%r15,%rdi,1)
     374:	fe ff ff 
     377:	66 45 0f 11 bc 3f 50 	movupd %xmm15,-0x1b0(%r15,%rdi,1)
     37e:	fe ff ff 
     381:	66 45 0f 11 bc 3f 40 	movupd %xmm15,-0x1c0(%r15,%rdi,1)
     388:	fe ff ff 
     38b:	49 c7 84 3f 70 fe ff 	movq   $0x0,-0x190(%r15,%rdi,1)
     392:	ff 00 00 00 00 
     397:	e9 94 09 00 00       	jmp    d30 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xd30>
     39c:	0f 1f 40 00          	nopl   0x0(%rax)
     3a0:	48 8b 84 2e 98 02 00 	mov    0x298(%rsi,%rbp,1),%rax
     3a7:	00 
     3a8:	48 3b 84 3e 20 0c 00 	cmp    0xc20(%rsi,%rdi,1),%rax
     3af:	00 
     3b0:	0f 84 8a 02 00 00    	je     640 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x640>
     3b6:	c6 84 3e a8 0c 00 00 	movb   $0x0,0xca8(%rsi,%rdi,1)
     3bd:	00 
     3be:	0f b6 8c 2e a5 02 00 	movzbl 0x2a5(%rsi,%rbp,1),%ecx
     3c5:	00 
     3c6:	85 c9                	test   %ecx,%ecx
     3c8:	0f 84 72 02 00 00    	je     640 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x640>
     3ce:	83 f9 01             	cmp    $0x1,%ecx
     3d1:	75 2f                	jne    402 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x402>
     3d3:	66 45 0f 11 bc 3f 60 	movupd %xmm15,-0x1a0(%r15,%rdi,1)
     3da:	fe ff ff 
     3dd:	66 45 0f 11 bc 3f 50 	movupd %xmm15,-0x1b0(%r15,%rdi,1)
     3e4:	fe ff ff 
     3e7:	66 45 0f 11 bc 3f 40 	movupd %xmm15,-0x1c0(%r15,%rdi,1)
     3ee:	fe ff ff 
     3f1:	49 c7 84 3f 70 fe ff 	movq   $0x0,-0x190(%r15,%rdi,1)
     3f8:	ff 00 00 00 00 
     3fd:	e9 3e 02 00 00       	jmp    640 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x640>
     402:	49 8b 94 3f 08 ff ff 	mov    -0xf8(%r15,%rdi,1),%rdx
     409:	ff 
     40a:	4d 8b 8c 3f f0 fe ff 	mov    -0x110(%r15,%rdi,1),%r9
     411:	ff 
     412:	4d 8b 9c 3f f8 fe ff 	mov    -0x108(%r15,%rdi,1),%r11
     419:	ff 
     41a:	4d 89 de             	mov    %r11,%r14
     41d:	49 c1 e6 11          	shl    $0x11,%r14
     421:	49 8b 8c 3f 00 ff ff 	mov    -0x100(%r15,%rdi,1),%rcx
     428:	ff 
     429:	4c 31 c9             	xor    %r9,%rcx
     42c:	49 89 c8             	mov    %rcx,%r8
     42f:	4d 31 d8             	xor    %r11,%r8
     432:	49 31 d3             	xor    %rdx,%r11
     435:	4d 89 da             	mov    %r11,%r10
     438:	4d 31 ca             	xor    %r9,%r10
     43b:	4c 31 f1             	xor    %r14,%rcx
     43e:	49 c1 c3 2d          	rol    $0x2d,%r11
     442:	4d 89 c7             	mov    %r8,%r15
     445:	49 c1 e7 11          	shl    $0x11,%r15
     449:	4c 31 d1             	xor    %r10,%rcx
     44c:	49 89 ce             	mov    %rcx,%r14
     44f:	4d 31 c6             	xor    %r8,%r14
     452:	4d 31 d8             	xor    %r11,%r8
     455:	4c 31 f9             	xor    %r15,%rcx
     458:	4d 01 d3             	add    %r10,%r11
     45b:	4c 01 ca             	add    %r9,%rdx
     45e:	66 49 0f 6e c3       	movq   %r11,%xmm0
     463:	66 48 0f 6e ca       	movq   %rdx,%xmm1
     468:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     46c:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     471:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     476:	0f 57 c0             	xorps  %xmm0,%xmm0
     479:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
     47e:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     483:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     488:	0f 57 c9             	xorps  %xmm1,%xmm1
     48b:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
     490:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     494:	66 0f 28 15 00 00 00 	movapd 0x0(%rip),%xmm2        # 49c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x49c>
     49b:	00 
			498: IMAGE_REL_AMD64_REL32	__xmm@3ca00000000000003ca0000000000000
     49c:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     4a0:	48 8d 96 f0 0c 00 00 	lea    0xcf0(%rsi),%rdx
     4a7:	66 0f 11 84 3a 40 fe 	movupd %xmm0,-0x1c0(%rdx,%rdi,1)
     4ae:	ff ff 
     4b0:	4d 89 f3             	mov    %r14,%r11
     4b3:	49 c1 e3 11          	shl    $0x11,%r11
     4b7:	4d 31 c2             	xor    %r8,%r10
     4ba:	49 c1 c0 2d          	rol    $0x2d,%r8
     4be:	4c 31 d1             	xor    %r10,%rcx
     4c1:	48 89 ca             	mov    %rcx,%rdx
     4c4:	4c 31 f2             	xor    %r14,%rdx
     4c7:	4d 31 c6             	xor    %r8,%r14
     4ca:	4d 89 f1             	mov    %r14,%r9
     4cd:	4d 31 d1             	xor    %r10,%r9
     4d0:	4c 31 d9             	xor    %r11,%rcx
     4d3:	49 c1 c6 2d          	rol    $0x2d,%r14
     4d7:	49 89 d7             	mov    %rdx,%r15
     4da:	49 c1 e7 11          	shl    $0x11,%r15
     4de:	4c 31 c9             	xor    %r9,%rcx
     4e1:	49 89 cb             	mov    %rcx,%r11
     4e4:	49 31 d3             	xor    %rdx,%r11
     4e7:	4c 31 f2             	xor    %r14,%rdx
     4ea:	4c 31 f9             	xor    %r15,%rcx
     4ed:	4d 01 ce             	add    %r9,%r14
     4f0:	4d 01 d0             	add    %r10,%r8
     4f3:	66 49 0f 6e c6       	movq   %r14,%xmm0
     4f8:	66 49 0f 6e c8       	movq   %r8,%xmm1
     4fd:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     501:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     506:	66 49 0f 7e c8       	movq   %xmm1,%r8
     50b:	0f 57 c0             	xorps  %xmm0,%xmm0
     50e:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
     513:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     518:	66 49 0f 7e c8       	movq   %xmm1,%r8
     51d:	0f 57 c9             	xorps  %xmm1,%xmm1
     520:	f2 49 0f 2a c8       	cvtsi2sd %r8,%xmm1
     525:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     529:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     52d:	4c 8d 86 f0 0c 00 00 	lea    0xcf0(%rsi),%r8
     534:	66 41 0f 11 84 38 50 	movupd %xmm0,-0x1b0(%r8,%rdi,1)
     53b:	fe ff ff 
     53e:	4d 89 da             	mov    %r11,%r10
     541:	49 c1 e2 11          	shl    $0x11,%r10
     545:	49 31 d1             	xor    %rdx,%r9
     548:	48 c1 c2 2d          	rol    $0x2d,%rdx
     54c:	4c 31 c9             	xor    %r9,%rcx
     54f:	49 89 c8             	mov    %rcx,%r8
     552:	4d 31 d8             	xor    %r11,%r8
     555:	49 31 d3             	xor    %rdx,%r11
     558:	4d 89 df             	mov    %r11,%r15
     55b:	4d 31 cf             	xor    %r9,%r15
     55e:	4c 31 d1             	xor    %r10,%rcx
     561:	49 c1 c3 2d          	rol    $0x2d,%r11
     565:	4d 89 c4             	mov    %r8,%r12
     568:	49 c1 e4 11          	shl    $0x11,%r12
     56c:	4c 31 f9             	xor    %r15,%rcx
     56f:	49 89 ca             	mov    %rcx,%r10
     572:	4d 31 c2             	xor    %r8,%r10
     575:	4d 31 d8             	xor    %r11,%r8
     578:	4d 89 c6             	mov    %r8,%r14
     57b:	4d 31 fe             	xor    %r15,%r14
     57e:	4c 31 e1             	xor    %r12,%rcx
     581:	49 c1 c0 2d          	rol    $0x2d,%r8
     585:	4d 01 fb             	add    %r15,%r11
     588:	4c 8d be f0 0c 00 00 	lea    0xcf0(%rsi),%r15
     58f:	4c 01 ca             	add    %r9,%rdx
     592:	66 49 0f 6e c3       	movq   %r11,%xmm0
     597:	66 48 0f 6e ca       	movq   %rdx,%xmm1
     59c:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     5a0:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     5a5:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     5aa:	0f 57 c0             	xorps  %xmm0,%xmm0
     5ad:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
     5b2:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     5b7:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     5bc:	0f 57 c9             	xorps  %xmm1,%xmm1
     5bf:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
     5c4:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     5c8:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     5cc:	66 41 0f 11 84 3f 60 	movupd %xmm0,-0x1a0(%r15,%rdi,1)
     5d3:	fe ff ff 
     5d6:	4c 89 d2             	mov    %r10,%rdx
     5d9:	48 c1 e2 11          	shl    $0x11,%rdx
     5dd:	4c 31 f1             	xor    %r14,%rcx
     5e0:	49 89 c9             	mov    %rcx,%r9
     5e3:	4d 31 d1             	xor    %r10,%r9
     5e6:	4d 31 c2             	xor    %r8,%r10
     5e9:	4d 89 8c 3f f8 fe ff 	mov    %r9,-0x108(%r15,%rdi,1)
     5f0:	ff 
     5f1:	4d 89 d1             	mov    %r10,%r9
     5f4:	4d 31 f1             	xor    %r14,%r9
     5f7:	4d 89 8c 3f f0 fe ff 	mov    %r9,-0x110(%r15,%rdi,1)
     5fe:	ff 
     5ff:	48 31 d1             	xor    %rdx,%rcx
     602:	49 c1 c2 2d          	rol    $0x2d,%r10
     606:	49 89 8c 3f 00 ff ff 	mov    %rcx,-0x100(%r15,%rdi,1)
     60d:	ff 
     60e:	4d 89 94 3f 08 ff ff 	mov    %r10,-0xf8(%r15,%rdi,1)
     615:	ff 
     616:	4d 01 f0             	add    %r14,%r8
     619:	49 c1 e8 0b          	shr    $0xb,%r8
     61d:	0f 57 c0             	xorps  %xmm0,%xmm0
     620:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
     625:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     62a:	f2 41 0f 11 84 3f 70 	movsd  %xmm0,-0x190(%r15,%rdi,1)
     631:	fe ff ff 
     634:	4c 8d 64 24 50       	lea    0x50(%rsp),%r12
     639:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
     640:	4c 8d 34 3e          	lea    (%rsi,%rdi,1),%r14
     644:	49 81 c6 58 09 00 00 	add    $0x958,%r14
     64b:	48 89 84 3e 20 0c 00 	mov    %rax,0xc20(%rsi,%rdi,1)
     652:	00 
     653:	4c 89 f1             	mov    %r14,%rcx
     656:	48 89 da             	mov    %rbx,%rdx
     659:	66 0f 28 d6          	movapd %xmm6,%xmm2
     65d:	e8 00 00 00 00       	call   662 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x662>
			65e: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::refresh_frequency
     662:	0f b6 84 2e a4 02 00 	movzbl 0x2a4(%rsi,%rbp,1),%eax
     669:	00 
     66a:	85 c0                	test   %eax,%eax
     66c:	0f 84 fe 02 00 00    	je     970 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x970>
     672:	83 f8 04             	cmp    $0x4,%eax
     675:	0f 85 35 03 00 00    	jne    9b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x9b0>
     67b:	41 c6 44 3f b8 00    	movb   $0x0,-0x48(%r15,%rdi,1)
     681:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     688:	ff 
     689:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0xb0(%rsp)
     690:	00 00 00 
     693:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0xa0(%rsp)
     69a:	00 00 00 
     69d:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x90(%rsp)
     6a4:	00 00 00 
     6a7:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
     6ae:	00 00 00 00 00 
     6b3:	48 83 fa 08          	cmp    $0x8,%rdx
     6b7:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # 6bf <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x6bf>
     6be:	00 
			6bb: IMAGE_REL_AMD64_REL32	__real@bff0000000000000
     6bf:	0f 83 57 20 00 00    	jae    271c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x271c>
     6c5:	48 85 d2             	test   %rdx,%rdx
     6c8:	0f 84 38 02 00 00    	je     906 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x906>
     6ce:	49 8b 8c 3f 10 ff ff 	mov    -0xf0(%r15,%rdi,1),%rcx
     6d5:	ff 
     6d6:	49 8b 84 3f 18 ff ff 	mov    -0xe8(%r15,%rdi,1),%rax
     6dd:	ff 
     6de:	4d 8b 84 3f 28 ff ff 	mov    -0xd8(%r15,%rdi,1),%r8
     6e5:	ff 
     6e6:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     6ea:	49 89 c3             	mov    %rax,%r11
     6ed:	49 c1 e3 11          	shl    $0x11,%r11
     6f1:	4d 8b 8c 3f 20 ff ff 	mov    -0xe0(%r15,%rdi,1),%r9
     6f8:	ff 
     6f9:	49 31 c9             	xor    %rcx,%r9
     6fc:	49 31 c0             	xor    %rax,%r8
     6ff:	4c 31 c8             	xor    %r9,%rax
     702:	4c 31 c1             	xor    %r8,%rcx
     705:	4d 31 d9             	xor    %r11,%r9
     708:	49 c1 c0 2d          	rol    $0x2d,%r8
     70c:	49 c1 ea 0b          	shr    $0xb,%r10
     710:	0f 57 c0             	xorps  %xmm0,%xmm0
     713:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     718:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     71d:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     721:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     725:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
     72c:	00 00 
     72e:	48 83 fa 01          	cmp    $0x1,%rdx
     732:	0f 84 ae 01 00 00    	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     738:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     73c:	49 89 c3             	mov    %rax,%r11
     73f:	49 c1 e3 11          	shl    $0x11,%r11
     743:	49 31 c9             	xor    %rcx,%r9
     746:	49 31 c0             	xor    %rax,%r8
     749:	4c 31 c8             	xor    %r9,%rax
     74c:	4c 31 c1             	xor    %r8,%rcx
     74f:	4d 31 d9             	xor    %r11,%r9
     752:	49 c1 c0 2d          	rol    $0x2d,%r8
     756:	49 c1 ea 0b          	shr    $0xb,%r10
     75a:	0f 57 c0             	xorps  %xmm0,%xmm0
     75d:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     762:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     767:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     76b:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     76f:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
     776:	00 00 
     778:	48 83 fa 02          	cmp    $0x2,%rdx
     77c:	0f 84 64 01 00 00    	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     782:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     786:	49 89 c3             	mov    %rax,%r11
     789:	49 c1 e3 11          	shl    $0x11,%r11
     78d:	49 31 c9             	xor    %rcx,%r9
     790:	49 31 c0             	xor    %rax,%r8
     793:	4c 31 c8             	xor    %r9,%rax
     796:	4c 31 c1             	xor    %r8,%rcx
     799:	4d 31 d9             	xor    %r11,%r9
     79c:	49 c1 c0 2d          	rol    $0x2d,%r8
     7a0:	49 c1 ea 0b          	shr    $0xb,%r10
     7a4:	0f 57 c0             	xorps  %xmm0,%xmm0
     7a7:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     7ac:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     7b1:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     7b5:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     7b9:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
     7c0:	00 00 
     7c2:	48 83 fa 03          	cmp    $0x3,%rdx
     7c6:	0f 84 1a 01 00 00    	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     7cc:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     7d0:	49 89 c3             	mov    %rax,%r11
     7d3:	49 c1 e3 11          	shl    $0x11,%r11
     7d7:	49 31 c9             	xor    %rcx,%r9
     7da:	49 31 c0             	xor    %rax,%r8
     7dd:	4c 31 c8             	xor    %r9,%rax
     7e0:	4c 31 c1             	xor    %r8,%rcx
     7e3:	4d 31 d9             	xor    %r11,%r9
     7e6:	49 c1 c0 2d          	rol    $0x2d,%r8
     7ea:	49 c1 ea 0b          	shr    $0xb,%r10
     7ee:	0f 57 c0             	xorps  %xmm0,%xmm0
     7f1:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     7f6:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     7fb:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     7ff:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     803:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
     80a:	00 00 
     80c:	48 83 fa 04          	cmp    $0x4,%rdx
     810:	0f 84 d0 00 00 00    	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     816:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     81a:	49 89 c3             	mov    %rax,%r11
     81d:	49 c1 e3 11          	shl    $0x11,%r11
     821:	49 31 c9             	xor    %rcx,%r9
     824:	49 31 c0             	xor    %rax,%r8
     827:	4c 31 c8             	xor    %r9,%rax
     82a:	4c 31 c1             	xor    %r8,%rcx
     82d:	4d 31 d9             	xor    %r11,%r9
     830:	49 c1 c0 2d          	rol    $0x2d,%r8
     834:	49 c1 ea 0b          	shr    $0xb,%r10
     838:	0f 57 c0             	xorps  %xmm0,%xmm0
     83b:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     840:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     845:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     849:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     84d:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
     854:	00 00 
     856:	48 83 fa 05          	cmp    $0x5,%rdx
     85a:	0f 84 86 00 00 00    	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     860:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     864:	49 89 c3             	mov    %rax,%r11
     867:	49 c1 e3 11          	shl    $0x11,%r11
     86b:	49 31 c9             	xor    %rcx,%r9
     86e:	49 31 c0             	xor    %rax,%r8
     871:	4c 31 c8             	xor    %r9,%rax
     874:	4c 31 c1             	xor    %r8,%rcx
     877:	4d 31 d9             	xor    %r11,%r9
     87a:	49 c1 c0 2d          	rol    $0x2d,%r8
     87e:	49 c1 ea 0b          	shr    $0xb,%r10
     882:	0f 57 c0             	xorps  %xmm0,%xmm0
     885:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     88a:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     88f:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     893:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     897:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
     89e:	00 00 
     8a0:	48 83 fa 06          	cmp    $0x6,%rdx
     8a4:	74 40                	je     8e6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x8e6>
     8a6:	4e 8d 14 01          	lea    (%rcx,%r8,1),%r10
     8aa:	49 89 c3             	mov    %rax,%r11
     8ad:	49 c1 e3 11          	shl    $0x11,%r11
     8b1:	49 31 c9             	xor    %rcx,%r9
     8b4:	49 31 c0             	xor    %rax,%r8
     8b7:	4c 31 c8             	xor    %r9,%rax
     8ba:	4c 31 c1             	xor    %r8,%rcx
     8bd:	49 c1 c0 2d          	rol    $0x2d,%r8
     8c1:	4d 31 d9             	xor    %r11,%r9
     8c4:	49 c1 ea 0b          	shr    $0xb,%r10
     8c8:	0f 57 c0             	xorps  %xmm0,%xmm0
     8cb:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     8d0:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     8d5:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     8d9:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     8dd:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
     8e4:	00 00 
     8e6:	49 89 8c 3f 10 ff ff 	mov    %rcx,-0xf0(%r15,%rdi,1)
     8ed:	ff 
     8ee:	4d 89 84 3f 28 ff ff 	mov    %r8,-0xd8(%r15,%rdi,1)
     8f5:	ff 
     8f6:	49 89 84 3f 18 ff ff 	mov    %rax,-0xe8(%r15,%rdi,1)
     8fd:	ff 
     8fe:	4d 89 8c 3f 20 ff ff 	mov    %r9,-0xe0(%r15,%rdi,1)
     905:	ff 
     906:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
     90d:	00 
     90e:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
     915:	00 
     916:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
     91d:	00 00 
     91f:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
     926:	00 00 
     928:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
     92f:	00 00 
     931:	66 0f 29 54 24 70    	movapd %xmm2,0x70(%rsp)
     937:	66 0f 29 4c 24 60    	movapd %xmm1,0x60(%rsp)
     93d:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
     943:	48 89 94 24 88 00 00 	mov    %rdx,0x88(%rsp)
     94a:	00 
     94b:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     952:	ff 
     953:	48 83 fa 08          	cmp    $0x8,%rdx
     957:	0f 82 03 0c 00 00    	jb     1560 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1560>
     95d:	e9 8e 1d 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     962:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
     969:	1f 84 00 00 00 00 00 
     970:	80 bc 2e a6 02 00 00 	cmpb   $0x0,0x2a6(%rsi,%rbp,1)
     977:	00 
     978:	74 5b                	je     9d5 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x9d5>
     97a:	f2 0f 10 94 2e 90 02 	movsd  0x290(%rsi,%rbp,1),%xmm2
     981:	00 00 
     983:	4c 89 e1             	mov    %r12,%rcx
     986:	4c 89 f2             	mov    %r14,%rdx
     989:	e8 00 00 00 00       	call   98e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x98e>
			98a: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::generate_antialiased_sample::<true>
     98e:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     995:	ff 
     996:	48 83 fa 08          	cmp    $0x8,%rdx
     99a:	0f 82 c0 0b 00 00    	jb     1560 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1560>
     9a0:	e9 4b 1d 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     9a5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
     9ac:	00 00 00 00 
     9b0:	4c 89 e1             	mov    %r12,%rcx
     9b3:	4c 89 f2             	mov    %r14,%rdx
     9b6:	49 89 d8             	mov    %rbx,%r8
     9b9:	e8 00 00 00 00       	call   9be <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x9be>
			9ba: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::generate_bandlimited_sample::<true>
     9be:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     9c5:	ff 
     9c6:	48 83 fa 08          	cmp    $0x8,%rdx
     9ca:	0f 82 90 0b 00 00    	jb     1560 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1560>
     9d0:	e9 1b 1d 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     9d5:	48 8b 94 3e d8 0b 00 	mov    0xbd8(%rsi,%rdi,1),%rdx
     9dc:	00 
     9dd:	c6 84 3e a8 0c 00 00 	movb   $0x0,0xca8(%rsi,%rdi,1)
     9e4:	00 
     9e5:	f2 0f 10 ac 2e 90 02 	movsd  0x290(%rsi,%rbp,1),%xmm5
     9ec:	00 00 
     9ee:	66 0f e6 c5          	cvttpd2dq %xmm5,%xmm0
     9f2:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
     9f6:	f2 0f 5c e8          	subsd  %xmm0,%xmm5
     9fa:	66 41 0f 2e ee       	ucomisd %xmm14,%xmm5
     9ff:	41 b8 ff 03 00 00    	mov    $0x3ff,%r8d
     a05:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # a0c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xa0c>
			a08: IMAGE_REL_AMD64_REL32	voice_pair_win_after::oscillator::tables::SINE
     a0c:	0f 85 bc 06 00 00    	jne    10ce <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x10ce>
     a12:	0f 8a b6 06 00 00    	jp     10ce <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x10ce>
     a18:	48 83 fa 08          	cmp    $0x8,%rdx
     a1c:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # a25 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xa25>
     a23:	00 00 
			a21: IMAGE_REL_AMD64_REL32	__real@4010000000000000
     a25:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # a2d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xa2d>
     a2c:	00 
			a29: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
     a2d:	0f 83 ff 1c 00 00    	jae    2732 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2732>
     a33:	48 85 d2             	test   %rdx,%rdx
     a36:	0f 84 41 09 00 00    	je     137d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x137d>
     a3c:	f2 41 0f 10 84 3f 40 	movsd  -0x1c0(%r15,%rdi,1),%xmm0
     a43:	fe ff ff 
     a46:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     a4b:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
     a4f:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
     a53:	66 0f 28 d7          	movapd %xmm7,%xmm2
     a57:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
     a5b:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
     a60:	89 c1                	mov    %eax,%ecx
     a62:	0f 57 d2             	xorps  %xmm2,%xmm2
     a65:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
     a6a:	89 c1                	mov    %eax,%ecx
     a6c:	83 e1 01             	and    $0x1,%ecx
     a6f:	0f 57 c9             	xorps  %xmm1,%xmm1
     a72:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
     a76:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
     a7a:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
     a7e:	66 0f 28 2d 00 00 00 	movapd 0x0(%rip),%xmm5        # a86 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xa86>
     a85:	00 
			a82: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
     a86:	66 0f 54 d5          	andpd  %xmm5,%xmm2
     a8a:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # a93 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xa93>
     a91:	00 00 
			a8f: IMAGE_REL_AMD64_REL32	__real@4090000000000000
     a93:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
     a98:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
     a9c:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
     aa2:	41 0f 43 c8          	cmovae %r8d,%ecx
     aa6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
     aaa:	f2 41 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm0
     ab0:	f2 41 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm3
     ab7:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
     abb:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
     abf:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
     ac3:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
     ac7:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
     acb:	83 e0 02             	and    $0x2,%eax
     ace:	0f 57 db             	xorps  %xmm3,%xmm3
     ad1:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
     ad5:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
     ada:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
     ade:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
     ae2:	48 83 fa 01          	cmp    $0x1,%rdx
     ae6:	0f 85 b3 08 00 00    	jne    139f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x139f>
     aec:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
     af0:	66 0f 57 db          	xorpd  %xmm3,%xmm3
     af4:	e9 f0 09 00 00       	jmp    14e9 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x14e9>
     af9:	49 8b 94 3f 08 ff ff 	mov    -0xf8(%r15,%rdi,1),%rdx
     b00:	ff 
     b01:	4d 8b 8c 3f f0 fe ff 	mov    -0x110(%r15,%rdi,1),%r9
     b08:	ff 
     b09:	4d 8b 9c 3f f8 fe ff 	mov    -0x108(%r15,%rdi,1),%r11
     b10:	ff 
     b11:	4d 89 de             	mov    %r11,%r14
     b14:	49 c1 e6 11          	shl    $0x11,%r14
     b18:	49 8b 8c 3f 00 ff ff 	mov    -0x100(%r15,%rdi,1),%rcx
     b1f:	ff 
     b20:	4c 31 c9             	xor    %r9,%rcx
     b23:	49 89 c8             	mov    %rcx,%r8
     b26:	4d 31 d8             	xor    %r11,%r8
     b29:	49 31 d3             	xor    %rdx,%r11
     b2c:	4d 89 da             	mov    %r11,%r10
     b2f:	4d 31 ca             	xor    %r9,%r10
     b32:	4c 31 f1             	xor    %r14,%rcx
     b35:	49 c1 c3 2d          	rol    $0x2d,%r11
     b39:	4d 89 c7             	mov    %r8,%r15
     b3c:	49 c1 e7 11          	shl    $0x11,%r15
     b40:	4c 31 d1             	xor    %r10,%rcx
     b43:	49 89 ce             	mov    %rcx,%r14
     b46:	4d 31 c6             	xor    %r8,%r14
     b49:	4d 31 d8             	xor    %r11,%r8
     b4c:	4c 31 f9             	xor    %r15,%rcx
     b4f:	4d 01 d3             	add    %r10,%r11
     b52:	4c 01 ca             	add    %r9,%rdx
     b55:	66 49 0f 6e c3       	movq   %r11,%xmm0
     b5a:	66 48 0f 6e ca       	movq   %rdx,%xmm1
     b5f:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     b63:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     b68:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     b6d:	0f 57 c0             	xorps  %xmm0,%xmm0
     b70:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
     b75:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     b7a:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     b7f:	0f 57 c9             	xorps  %xmm1,%xmm1
     b82:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
     b87:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     b8b:	66 0f 28 15 00 00 00 	movapd 0x0(%rip),%xmm2        # b93 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xb93>
     b92:	00 
			b8f: IMAGE_REL_AMD64_REL32	__xmm@3ca00000000000003ca0000000000000
     b93:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     b97:	48 8d 96 f0 0c 00 00 	lea    0xcf0(%rsi),%rdx
     b9e:	66 0f 11 84 3a 40 fe 	movupd %xmm0,-0x1c0(%rdx,%rdi,1)
     ba5:	ff ff 
     ba7:	4d 89 f3             	mov    %r14,%r11
     baa:	49 c1 e3 11          	shl    $0x11,%r11
     bae:	4d 31 c2             	xor    %r8,%r10
     bb1:	49 c1 c0 2d          	rol    $0x2d,%r8
     bb5:	4c 31 d1             	xor    %r10,%rcx
     bb8:	48 89 ca             	mov    %rcx,%rdx
     bbb:	4c 31 f2             	xor    %r14,%rdx
     bbe:	4d 31 c6             	xor    %r8,%r14
     bc1:	4d 89 f1             	mov    %r14,%r9
     bc4:	4d 31 d1             	xor    %r10,%r9
     bc7:	4c 31 d9             	xor    %r11,%rcx
     bca:	49 c1 c6 2d          	rol    $0x2d,%r14
     bce:	49 89 d7             	mov    %rdx,%r15
     bd1:	49 c1 e7 11          	shl    $0x11,%r15
     bd5:	4c 31 c9             	xor    %r9,%rcx
     bd8:	49 89 cb             	mov    %rcx,%r11
     bdb:	49 31 d3             	xor    %rdx,%r11
     bde:	4c 31 f2             	xor    %r14,%rdx
     be1:	4c 31 f9             	xor    %r15,%rcx
     be4:	4d 01 ce             	add    %r9,%r14
     be7:	4d 01 d0             	add    %r10,%r8
     bea:	66 49 0f 6e c6       	movq   %r14,%xmm0
     bef:	66 49 0f 6e c8       	movq   %r8,%xmm1
     bf4:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     bf8:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     bfd:	66 49 0f 7e c8       	movq   %xmm1,%r8
     c02:	0f 57 c0             	xorps  %xmm0,%xmm0
     c05:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
     c0a:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     c0f:	66 49 0f 7e c8       	movq   %xmm1,%r8
     c14:	0f 57 c9             	xorps  %xmm1,%xmm1
     c17:	f2 49 0f 2a c8       	cvtsi2sd %r8,%xmm1
     c1c:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     c20:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     c24:	4c 8d 86 f0 0c 00 00 	lea    0xcf0(%rsi),%r8
     c2b:	66 41 0f 11 84 38 50 	movupd %xmm0,-0x1b0(%r8,%rdi,1)
     c32:	fe ff ff 
     c35:	4d 89 da             	mov    %r11,%r10
     c38:	49 c1 e2 11          	shl    $0x11,%r10
     c3c:	49 31 d1             	xor    %rdx,%r9
     c3f:	48 c1 c2 2d          	rol    $0x2d,%rdx
     c43:	4c 31 c9             	xor    %r9,%rcx
     c46:	49 89 c8             	mov    %rcx,%r8
     c49:	4d 31 d8             	xor    %r11,%r8
     c4c:	49 31 d3             	xor    %rdx,%r11
     c4f:	4d 89 df             	mov    %r11,%r15
     c52:	4d 31 cf             	xor    %r9,%r15
     c55:	4c 31 d1             	xor    %r10,%rcx
     c58:	49 c1 c3 2d          	rol    $0x2d,%r11
     c5c:	4d 89 c4             	mov    %r8,%r12
     c5f:	49 c1 e4 11          	shl    $0x11,%r12
     c63:	4c 31 f9             	xor    %r15,%rcx
     c66:	49 89 ca             	mov    %rcx,%r10
     c69:	4d 31 c2             	xor    %r8,%r10
     c6c:	4d 31 d8             	xor    %r11,%r8
     c6f:	4d 89 c6             	mov    %r8,%r14
     c72:	4d 31 fe             	xor    %r15,%r14
     c75:	4c 31 e1             	xor    %r12,%rcx
     c78:	49 c1 c0 2d          	rol    $0x2d,%r8
     c7c:	4d 01 fb             	add    %r15,%r11
     c7f:	4c 8d be f0 0c 00 00 	lea    0xcf0(%rsi),%r15
     c86:	4c 01 ca             	add    %r9,%rdx
     c89:	66 49 0f 6e c3       	movq   %r11,%xmm0
     c8e:	66 48 0f 6e ca       	movq   %rdx,%xmm1
     c93:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
     c97:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
     c9c:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     ca1:	0f 57 c0             	xorps  %xmm0,%xmm0
     ca4:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
     ca9:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
     cae:	66 48 0f 7e ca       	movq   %xmm1,%rdx
     cb3:	0f 57 c9             	xorps  %xmm1,%xmm1
     cb6:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
     cbb:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
     cbf:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
     cc3:	66 41 0f 11 84 3f 60 	movupd %xmm0,-0x1a0(%r15,%rdi,1)
     cca:	fe ff ff 
     ccd:	4c 89 d2             	mov    %r10,%rdx
     cd0:	48 c1 e2 11          	shl    $0x11,%rdx
     cd4:	4c 31 f1             	xor    %r14,%rcx
     cd7:	49 89 c9             	mov    %rcx,%r9
     cda:	4d 31 d1             	xor    %r10,%r9
     cdd:	4d 31 c2             	xor    %r8,%r10
     ce0:	4d 89 8c 3f f8 fe ff 	mov    %r9,-0x108(%r15,%rdi,1)
     ce7:	ff 
     ce8:	4d 89 d1             	mov    %r10,%r9
     ceb:	4d 31 f1             	xor    %r14,%r9
     cee:	4d 89 8c 3f f0 fe ff 	mov    %r9,-0x110(%r15,%rdi,1)
     cf5:	ff 
     cf6:	48 31 d1             	xor    %rdx,%rcx
     cf9:	49 c1 c2 2d          	rol    $0x2d,%r10
     cfd:	49 89 8c 3f 00 ff ff 	mov    %rcx,-0x100(%r15,%rdi,1)
     d04:	ff 
     d05:	4d 89 94 3f 08 ff ff 	mov    %r10,-0xf8(%r15,%rdi,1)
     d0c:	ff 
     d0d:	4d 01 f0             	add    %r14,%r8
     d10:	49 c1 e8 0b          	shr    $0xb,%r8
     d14:	0f 57 c0             	xorps  %xmm0,%xmm0
     d17:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
     d1c:	f2 41 0f 59 c5       	mulsd  %xmm13,%xmm0
     d21:	f2 41 0f 11 84 3f 70 	movsd  %xmm0,-0x190(%r15,%rdi,1)
     d28:	fe ff ff 
     d2b:	4c 8d 64 24 50       	lea    0x50(%rsp),%r12
     d30:	4c 8d 34 3e          	lea    (%rsi,%rdi,1),%r14
     d34:	49 81 c6 58 09 00 00 	add    $0x958,%r14
     d3b:	48 89 84 3e 20 0c 00 	mov    %rax,0xc20(%rsi,%rdi,1)
     d42:	00 
     d43:	4c 89 f1             	mov    %r14,%rcx
     d46:	48 89 da             	mov    %rbx,%rdx
     d49:	66 0f 28 d6          	movapd %xmm6,%xmm2
     d4d:	e8 00 00 00 00       	call   d52 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xd52>
			d4e: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::refresh_frequency
     d52:	0f b6 84 2e a4 02 00 	movzbl 0x2a4(%rsi,%rbp,1),%eax
     d59:	00 
     d5a:	85 c0                	test   %eax,%eax
     d5c:	0f 84 5f 01 00 00    	je     ec1 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xec1>
     d62:	83 f8 04             	cmp    $0x4,%eax
     d65:	0f 85 8b 01 00 00    	jne    ef6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xef6>
     d6b:	41 c6 44 3f b8 00    	movb   $0x0,-0x48(%r15,%rdi,1)
     d71:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     d78:	ff 
     d79:	48 83 fa 08          	cmp    $0x8,%rdx
     d7d:	0f 83 99 19 00 00    	jae    271c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x271c>
     d83:	48 85 d2             	test   %rdx,%rdx
     d86:	0f 84 87 01 00 00    	je     f13 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xf13>
     d8c:	49 8b 84 3f 10 ff ff 	mov    -0xf0(%r15,%rdi,1),%rax
     d93:	ff 
     d94:	49 8b 8c 3f 18 ff ff 	mov    -0xe8(%r15,%rdi,1),%rcx
     d9b:	ff 
     d9c:	49 89 ca             	mov    %rcx,%r10
     d9f:	49 c1 e2 11          	shl    $0x11,%r10
     da3:	4d 8b 84 3f 20 ff ff 	mov    -0xe0(%r15,%rdi,1),%r8
     daa:	ff 
     dab:	49 31 c0             	xor    %rax,%r8
     dae:	4d 89 c1             	mov    %r8,%r9
     db1:	49 31 c9             	xor    %rcx,%r9
     db4:	49 33 8c 3f 28 ff ff 	xor    -0xd8(%r15,%rdi,1),%rcx
     dbb:	ff 
     dbc:	48 31 c8             	xor    %rcx,%rax
     dbf:	4d 31 d0             	xor    %r10,%r8
     dc2:	48 c1 c1 2d          	rol    $0x2d,%rcx
     dc6:	48 83 fa 01          	cmp    $0x1,%rdx
     dca:	0f 84 be 00 00 00    	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     dd0:	4d 89 ca             	mov    %r9,%r10
     dd3:	49 c1 e2 11          	shl    $0x11,%r10
     dd7:	49 31 c0             	xor    %rax,%r8
     dda:	4c 31 c9             	xor    %r9,%rcx
     ddd:	4d 31 c1             	xor    %r8,%r9
     de0:	48 31 c8             	xor    %rcx,%rax
     de3:	4d 31 d0             	xor    %r10,%r8
     de6:	48 c1 c1 2d          	rol    $0x2d,%rcx
     dea:	48 83 fa 02          	cmp    $0x2,%rdx
     dee:	0f 84 9a 00 00 00    	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     df4:	4d 89 ca             	mov    %r9,%r10
     df7:	49 c1 e2 11          	shl    $0x11,%r10
     dfb:	49 31 c0             	xor    %rax,%r8
     dfe:	4c 31 c9             	xor    %r9,%rcx
     e01:	4d 31 c1             	xor    %r8,%r9
     e04:	48 31 c8             	xor    %rcx,%rax
     e07:	4d 31 d0             	xor    %r10,%r8
     e0a:	48 c1 c1 2d          	rol    $0x2d,%rcx
     e0e:	48 83 fa 03          	cmp    $0x3,%rdx
     e12:	74 7a                	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     e14:	4d 89 ca             	mov    %r9,%r10
     e17:	49 c1 e2 11          	shl    $0x11,%r10
     e1b:	49 31 c0             	xor    %rax,%r8
     e1e:	4c 31 c9             	xor    %r9,%rcx
     e21:	4d 31 c1             	xor    %r8,%r9
     e24:	48 31 c8             	xor    %rcx,%rax
     e27:	4d 31 d0             	xor    %r10,%r8
     e2a:	48 c1 c1 2d          	rol    $0x2d,%rcx
     e2e:	48 83 fa 04          	cmp    $0x4,%rdx
     e32:	74 5a                	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     e34:	4d 89 ca             	mov    %r9,%r10
     e37:	49 c1 e2 11          	shl    $0x11,%r10
     e3b:	49 31 c0             	xor    %rax,%r8
     e3e:	4c 31 c9             	xor    %r9,%rcx
     e41:	4d 31 c1             	xor    %r8,%r9
     e44:	48 31 c8             	xor    %rcx,%rax
     e47:	4d 31 d0             	xor    %r10,%r8
     e4a:	48 c1 c1 2d          	rol    $0x2d,%rcx
     e4e:	48 83 fa 05          	cmp    $0x5,%rdx
     e52:	74 3a                	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     e54:	4d 89 ca             	mov    %r9,%r10
     e57:	49 c1 e2 11          	shl    $0x11,%r10
     e5b:	49 31 c0             	xor    %rax,%r8
     e5e:	4c 31 c9             	xor    %r9,%rcx
     e61:	4d 31 c1             	xor    %r8,%r9
     e64:	48 31 c8             	xor    %rcx,%rax
     e67:	4d 31 d0             	xor    %r10,%r8
     e6a:	48 c1 c1 2d          	rol    $0x2d,%rcx
     e6e:	48 83 fa 06          	cmp    $0x6,%rdx
     e72:	74 1a                	je     e8e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xe8e>
     e74:	4c 89 ca             	mov    %r9,%rdx
     e77:	48 c1 e2 11          	shl    $0x11,%rdx
     e7b:	49 31 c0             	xor    %rax,%r8
     e7e:	4c 31 c9             	xor    %r9,%rcx
     e81:	4d 31 c1             	xor    %r8,%r9
     e84:	48 31 c8             	xor    %rcx,%rax
     e87:	49 31 d0             	xor    %rdx,%r8
     e8a:	48 c1 c1 2d          	rol    $0x2d,%rcx
     e8e:	49 89 84 3f 10 ff ff 	mov    %rax,-0xf0(%r15,%rdi,1)
     e95:	ff 
     e96:	49 89 8c 3f 28 ff ff 	mov    %rcx,-0xd8(%r15,%rdi,1)
     e9d:	ff 
     e9e:	4d 89 8c 3f 18 ff ff 	mov    %r9,-0xe8(%r15,%rdi,1)
     ea5:	ff 
     ea6:	4d 89 84 3f 20 ff ff 	mov    %r8,-0xe0(%r15,%rdi,1)
     ead:	ff 
     eae:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     eb5:	ff 
     eb6:	48 83 fa 08          	cmp    $0x8,%rdx
     eba:	72 69                	jb     f25 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xf25>
     ebc:	e9 2f 18 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     ec1:	80 bc 2e a6 02 00 00 	cmpb   $0x0,0x2a6(%rsi,%rbp,1)
     ec8:	00 
     ec9:	0f 84 e2 01 00 00    	je     10b1 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x10b1>
     ecf:	f2 0f 10 94 2e 90 02 	movsd  0x290(%rsi,%rbp,1),%xmm2
     ed6:	00 00 
     ed8:	4c 89 e1             	mov    %r12,%rcx
     edb:	4c 89 f2             	mov    %r14,%rdx
     ede:	e8 00 00 00 00       	call   ee3 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xee3>
			edf: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::generate_antialiased_sample::<false>
     ee3:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     eea:	ff 
     eeb:	48 83 fa 08          	cmp    $0x8,%rdx
     eef:	72 34                	jb     f25 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xf25>
     ef1:	e9 fa 17 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     ef6:	f2 0f 10 94 2e 90 02 	movsd  0x290(%rsi,%rbp,1),%xmm2
     efd:	00 00 
     eff:	44 0f b6 8c 2e a6 02 	movzbl 0x2a6(%rsi,%rbp,1),%r9d
     f06:	00 00 
     f08:	4c 89 e1             	mov    %r12,%rcx
     f0b:	4c 89 f2             	mov    %r14,%rdx
     f0e:	e8 00 00 00 00       	call   f13 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xf13>
			f0f: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::oscillator::Oscillator>::generate_bandlimited_sample::<false>
     f13:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
     f1a:	ff 
     f1b:	48 83 fa 08          	cmp    $0x8,%rdx
     f1f:	0f 83 cb 17 00 00    	jae    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
     f25:	48 85 d2             	test   %rdx,%rdx
     f28:	0f 84 82 f3 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
     f2e:	f2 41 0f 10 84 3f 40 	movsd  -0x1c0(%r15,%rdi,1),%xmm0
     f35:	fe ff ff 
     f38:	f2 41 0f 58 44 3f 80 	addsd  -0x80(%r15,%rdi,1),%xmm0
     f3f:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
     f44:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     f49:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
     f4e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     f52:	f2 41 0f 11 84 3f 40 	movsd  %xmm0,-0x1c0(%r15,%rdi,1)
     f59:	fe ff ff 
     f5c:	48 83 fa 01          	cmp    $0x1,%rdx
     f60:	0f 84 4a f3 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
     f66:	f2 41 0f 10 84 3f 48 	movsd  -0x1b8(%r15,%rdi,1),%xmm0
     f6d:	fe ff ff 
     f70:	f2 41 0f 58 44 3f 88 	addsd  -0x78(%r15,%rdi,1),%xmm0
     f77:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
     f7c:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     f81:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
     f86:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     f8a:	f2 41 0f 11 84 3f 48 	movsd  %xmm0,-0x1b8(%r15,%rdi,1)
     f91:	fe ff ff 
     f94:	48 83 fa 02          	cmp    $0x2,%rdx
     f98:	0f 84 12 f3 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
     f9e:	f2 41 0f 10 84 3f 50 	movsd  -0x1b0(%r15,%rdi,1),%xmm0
     fa5:	fe ff ff 
     fa8:	f2 41 0f 58 44 3f 90 	addsd  -0x70(%r15,%rdi,1),%xmm0
     faf:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
     fb4:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     fb9:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
     fbe:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     fc2:	f2 41 0f 11 84 3f 50 	movsd  %xmm0,-0x1b0(%r15,%rdi,1)
     fc9:	fe ff ff 
     fcc:	48 83 fa 03          	cmp    $0x3,%rdx
     fd0:	0f 84 da f2 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
     fd6:	f2 41 0f 10 84 3f 58 	movsd  -0x1a8(%r15,%rdi,1),%xmm0
     fdd:	fe ff ff 
     fe0:	f2 41 0f 58 44 3f 98 	addsd  -0x68(%r15,%rdi,1),%xmm0
     fe7:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
     fec:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     ff1:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
     ff6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     ffa:	f2 41 0f 11 84 3f 58 	movsd  %xmm0,-0x1a8(%r15,%rdi,1)
    1001:	fe ff ff 
    1004:	48 83 fa 04          	cmp    $0x4,%rdx
    1008:	0f 84 a2 f2 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
    100e:	f2 41 0f 10 84 3f 60 	movsd  -0x1a0(%r15,%rdi,1),%xmm0
    1015:	fe ff ff 
    1018:	f2 41 0f 58 44 3f a0 	addsd  -0x60(%r15,%rdi,1),%xmm0
    101f:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    1024:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1029:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    102e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1032:	f2 41 0f 11 84 3f 60 	movsd  %xmm0,-0x1a0(%r15,%rdi,1)
    1039:	fe ff ff 
    103c:	48 83 fa 05          	cmp    $0x5,%rdx
    1040:	0f 84 6a f2 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
    1046:	f2 41 0f 10 84 3f 68 	movsd  -0x198(%r15,%rdi,1),%xmm0
    104d:	fe ff ff 
    1050:	f2 41 0f 58 44 3f a8 	addsd  -0x58(%r15,%rdi,1),%xmm0
    1057:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    105c:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1061:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    1066:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    106a:	f2 41 0f 11 84 3f 68 	movsd  %xmm0,-0x198(%r15,%rdi,1)
    1071:	fe ff ff 
    1074:	48 83 fa 06          	cmp    $0x6,%rdx
    1078:	0f 84 32 f2 ff ff    	je     2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
    107e:	f2 41 0f 10 84 3f 70 	movsd  -0x190(%r15,%rdi,1),%xmm0
    1085:	fe ff ff 
    1088:	f2 41 0f 58 44 3f b0 	addsd  -0x50(%r15,%rdi,1),%xmm0
    108f:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    1094:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1099:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    109e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    10a2:	f2 41 0f 11 84 3f 70 	movsd  %xmm0,-0x190(%r15,%rdi,1)
    10a9:	fe ff ff 
    10ac:	e9 ff f1 ff ff       	jmp    2b0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b0>
    10b1:	41 c6 44 3f b8 00    	movb   $0x0,-0x48(%r15,%rdi,1)
    10b7:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
    10be:	ff 
    10bf:	48 83 fa 08          	cmp    $0x8,%rdx
    10c3:	0f 82 5c fe ff ff    	jb     f25 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0xf25>
    10c9:	e9 22 16 00 00       	jmp    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
    10ce:	48 83 fa 08          	cmp    $0x8,%rdx
    10d2:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 10db <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x10db>
    10d9:	00 00 
			10d7: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    10db:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # 10e3 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x10e3>
    10e2:	00 
			10df: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    10e3:	0f 83 5f 16 00 00    	jae    2748 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2748>
    10e9:	48 85 d2             	test   %rdx,%rdx
    10ec:	0f 84 8b 02 00 00    	je     137d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x137d>
    10f2:	f2 41 0f 10 84 3f 40 	movsd  -0x1c0(%r15,%rdi,1),%xmm0
    10f9:	fe ff ff 
    10fc:	f2 0f 58 c5          	addsd  %xmm5,%xmm0
    1100:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    1104:	66 0f 28 d8          	movapd %xmm0,%xmm3
    1108:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
    110d:	66 41 0f 54 da       	andpd  %xmm10,%xmm3
    1112:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
    1116:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
    111b:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
    1120:	66 41 0f 54 d2       	andpd  %xmm10,%xmm2
    1125:	f2 0f 5c da          	subsd  %xmm2,%xmm3
    1129:	f2 41 0f 59 dd       	mulsd  %xmm13,%xmm3
    112e:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    1132:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
    1136:	66 0f 28 d7          	movapd %xmm7,%xmm2
    113a:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
    113e:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
    1143:	89 c1                	mov    %eax,%ecx
    1145:	0f 57 d2             	xorps  %xmm2,%xmm2
    1148:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    114d:	89 c1                	mov    %eax,%ecx
    114f:	83 e1 01             	and    $0x1,%ecx
    1152:	0f 57 c0             	xorps  %xmm0,%xmm0
    1155:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
    1159:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
    115d:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
    1161:	66 0f 28 05 00 00 00 	movapd 0x0(%rip),%xmm0        # 1169 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1169>
    1168:	00 
			1165: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1169:	66 0f 54 d0          	andpd  %xmm0,%xmm2
    116d:	f2 0f 10 05 00 00 00 	movsd  0x0(%rip),%xmm0        # 1175 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1175>
    1174:	00 
			1171: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1175:	f2 0f 59 d0          	mulsd  %xmm0,%xmm2
    1179:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    117d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1183:	41 0f 43 c8          	cmovae %r8d,%ecx
    1187:	f2 41 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm0
    118d:	f2 41 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm3
    1194:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
    1198:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    119c:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
    11a0:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
    11a4:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
    11a8:	83 e0 02             	and    $0x2,%eax
    11ab:	0f 57 db             	xorps  %xmm3,%xmm3
    11ae:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
    11b2:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
    11b7:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
    11bb:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
    11bf:	48 83 fa 01          	cmp    $0x1,%rdx
    11c3:	0f 84 bc 01 00 00    	je     1385 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1385>
    11c9:	f2 41 0f 10 8c 3f 48 	movsd  -0x1b8(%r15,%rdi,1),%xmm1
    11d0:	fe ff ff 
    11d3:	f2 0f 58 cd          	addsd  %xmm5,%xmm1
    11d7:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    11db:	66 0f 28 e1          	movapd %xmm1,%xmm4
    11df:	f2 0f c2 e2 01       	cmpltsd %xmm2,%xmm4
    11e4:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
    11e9:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
    11ed:	66 41 0f 28 da       	movapd %xmm10,%xmm3
    11f2:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
    11f7:	66 41 0f 54 da       	andpd  %xmm10,%xmm3
    11fc:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
    1200:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
    1205:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    1209:	f2 0f 5f cc          	maxsd  %xmm4,%xmm1
    120d:	66 0f 28 df          	movapd %xmm7,%xmm3
    1211:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
    1215:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
    121a:	89 c1                	mov    %eax,%ecx
    121c:	0f 57 db             	xorps  %xmm3,%xmm3
    121f:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
    1224:	89 c1                	mov    %eax,%ecx
    1226:	83 e1 01             	and    $0x1,%ecx
    1229:	0f 57 c9             	xorps  %xmm1,%xmm1
    122c:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
    1230:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
    1234:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
    1238:	66 0f 54 1d 00 00 00 	andpd  0x0(%rip),%xmm3        # 1240 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1240>
    123f:	00 
			123c: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1240:	f2 0f 59 1d 00 00 00 	mulsd  0x0(%rip),%xmm3        # 1248 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1248>
    1247:	00 
			1244: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1248:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
    124c:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1252:	41 0f 43 c8          	cmovae %r8d,%ecx
    1256:	f2 41 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm1
    125c:	f2 41 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm4
    1263:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
    1267:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
    126b:	f2 0f 5c df          	subsd  %xmm7,%xmm3
    126f:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
    1273:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
    1277:	83 e0 02             	and    $0x2,%eax
    127a:	0f 57 e4             	xorps  %xmm4,%xmm4
    127d:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
    1281:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    1286:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
    128a:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
    128e:	48 83 fa 02          	cmp    $0x2,%rdx
    1292:	0f 84 f1 00 00 00    	je     1389 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1389>
    1298:	66 44 0f 29 5c 24 20 	movapd %xmm11,0x20(%rsp)
    129f:	f2 41 0f 10 94 3f 50 	movsd  -0x1b0(%r15,%rdi,1),%xmm2
    12a6:	fe ff ff 
    12a9:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
    12ad:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    12b1:	66 0f 28 fa          	movapd %xmm2,%xmm7
    12b5:	f2 0f c2 fb 01       	cmpltsd %xmm3,%xmm7
    12ba:	66 41 0f 54 fa       	andpd  %xmm10,%xmm7
    12bf:	f2 0f 58 fa          	addsd  %xmm2,%xmm7
    12c3:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
    12c8:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
    12cd:	66 41 0f 54 e2       	andpd  %xmm10,%xmm4
    12d2:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
    12d6:	f2 41 0f 59 fd       	mulsd  %xmm13,%xmm7
    12db:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    12df:	f2 0f 5f d7          	maxsd  %xmm7,%xmm2
    12e3:	f2 0f 10 25 00 00 00 	movsd  0x0(%rip),%xmm4        # 12eb <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x12eb>
    12ea:	00 
			12e7: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    12eb:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
    12ef:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
    12f4:	89 c1                	mov    %eax,%ecx
    12f6:	0f 57 e4             	xorps  %xmm4,%xmm4
    12f9:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
    12fe:	89 c1                	mov    %eax,%ecx
    1300:	83 e1 01             	and    $0x1,%ecx
    1303:	0f 57 d2             	xorps  %xmm2,%xmm2
    1306:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
    130a:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
    130e:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
    1312:	66 0f 54 25 00 00 00 	andpd  0x0(%rip),%xmm4        # 131a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x131a>
    1319:	00 
			1316: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    131a:	f2 0f 59 25 00 00 00 	mulsd  0x0(%rip),%xmm4        # 1322 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1322>
    1321:	00 
			131e: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1322:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
    1326:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    132c:	41 0f 43 c8          	cmovae %r8d,%ecx
    1330:	f2 41 0f 10 14 c9    	movsd  (%r9,%rcx,8),%xmm2
    1336:	f2 41 0f 10 7c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm7
    133d:	f2 0f 5c fa          	subsd  %xmm2,%xmm7
    1341:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    1346:	f2 41 0f 5c e3       	subsd  %xmm11,%xmm4
    134b:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
    134f:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
    1353:	83 e0 02             	and    $0x2,%eax
    1356:	0f 57 ff             	xorps  %xmm7,%xmm7
    1359:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
    135d:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
    1362:	f2 0f 5c d7          	subsd  %xmm7,%xmm2
    1366:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
    136a:	48 83 fa 03          	cmp    $0x3,%rdx
    136e:	0f 85 a8 05 00 00    	jne    191c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x191c>
    1374:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    1378:	e9 7f 06 00 00       	jmp    19fc <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x19fc>
    137d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    1381:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    1385:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    1389:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    138d:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    1391:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    1396:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    139a:	e9 5e 01 00 00       	jmp    14fd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x14fd>
    139f:	f2 41 0f 10 8c 3f 48 	movsd  -0x1b8(%r15,%rdi,1),%xmm1
    13a6:	fe ff ff 
    13a9:	f2 41 0f 59 cd       	mulsd  %xmm13,%xmm1
    13ae:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    13b2:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
    13b6:	66 0f 28 df          	movapd %xmm7,%xmm3
    13ba:	f2 0f 5d da          	minsd  %xmm2,%xmm3
    13be:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
    13c3:	89 c1                	mov    %eax,%ecx
    13c5:	0f 57 db             	xorps  %xmm3,%xmm3
    13c8:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
    13cd:	89 c1                	mov    %eax,%ecx
    13cf:	83 e1 01             	and    $0x1,%ecx
    13d2:	0f 57 d2             	xorps  %xmm2,%xmm2
    13d5:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
    13d9:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
    13dd:	f2 0f 58 da          	addsd  %xmm2,%xmm3
    13e1:	66 0f 54 dd          	andpd  %xmm5,%xmm3
    13e5:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
    13ea:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
    13ee:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    13f4:	41 0f 43 c8          	cmovae %r8d,%ecx
    13f8:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    13fc:	f2 41 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm1
    1402:	f2 41 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm4
    1409:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
    140d:	0f 57 ed             	xorps  %xmm5,%xmm5
    1410:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    1414:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
    1418:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
    141c:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
    1420:	83 e0 02             	and    $0x2,%eax
    1423:	0f 57 e4             	xorps  %xmm4,%xmm4
    1426:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
    142a:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    142f:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
    1433:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
    1437:	48 83 fa 02          	cmp    $0x2,%rdx
    143b:	75 09                	jne    1446 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1446>
    143d:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    1441:	e9 a3 00 00 00       	jmp    14e9 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x14e9>
    1446:	f2 41 0f 10 94 3f 50 	movsd  -0x1b0(%r15,%rdi,1),%xmm2
    144d:	fe ff ff 
    1450:	f2 41 0f 59 d5       	mulsd  %xmm13,%xmm2
    1455:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    1459:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
    145d:	66 0f 28 e7          	movapd %xmm7,%xmm4
    1461:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
    1465:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
    146a:	89 c1                	mov    %eax,%ecx
    146c:	0f 57 e4             	xorps  %xmm4,%xmm4
    146f:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
    1474:	89 c1                	mov    %eax,%ecx
    1476:	83 e1 01             	and    $0x1,%ecx
    1479:	0f 57 db             	xorps  %xmm3,%xmm3
    147c:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
    1480:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
    1484:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
    1488:	66 0f 54 25 00 00 00 	andpd  0x0(%rip),%xmm4        # 1490 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1490>
    148f:	00 
			148c: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1490:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
    1495:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
    1499:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    149f:	41 0f 43 c8          	cmovae %r8d,%ecx
    14a3:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    14a7:	f2 41 0f 10 14 c9    	movsd  (%r9,%rcx,8),%xmm2
    14ad:	f2 41 0f 10 6c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm5
    14b4:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
    14b8:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
    14bc:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
    14c0:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
    14c4:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
    14c8:	83 e0 02             	and    $0x2,%eax
    14cb:	0f 57 ed             	xorps  %xmm5,%xmm5
    14ce:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
    14d2:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
    14d7:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
    14db:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
    14df:	48 83 fa 03          	cmp    $0x3,%rdx
    14e3:	0f 85 79 03 00 00    	jne    1862 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1862>
    14e9:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    14ed:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    14f2:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    14f6:	66 44 0f 28 44 24 30 	movapd 0x30(%rsp),%xmm8
    14fd:	f2 0f 11 44 24 50    	movsd  %xmm0,0x50(%rsp)
    1503:	f2 0f 11 4c 24 58    	movsd  %xmm1,0x58(%rsp)
    1509:	f2 0f 11 54 24 60    	movsd  %xmm2,0x60(%rsp)
    150f:	f2 0f 11 5c 24 68    	movsd  %xmm3,0x68(%rsp)
    1515:	f2 0f 11 64 24 70    	movsd  %xmm4,0x70(%rsp)
    151b:	f2 44 0f 11 6c 24 78 	movsd  %xmm13,0x78(%rsp)
    1522:	f2 0f 11 bc 24 80 00 	movsd  %xmm7,0x80(%rsp)
    1529:	00 00 
    152b:	48 89 94 24 88 00 00 	mov    %rdx,0x88(%rsp)
    1532:	00 
    1533:	66 0f 28 bc 24 40 01 	movapd 0x140(%rsp),%xmm7
    153a:	00 00 
    153c:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 1545 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1545>
    1543:	00 00 
			1541: IMAGE_REL_AMD64_REL32	__real@3ca0000000000000
    1545:	49 8b 94 3f e8 fe ff 	mov    -0x118(%r15,%rdi,1),%rdx
    154c:	ff 
    154d:	48 83 fa 08          	cmp    $0x8,%rdx
    1551:	0f 83 99 11 00 00    	jae    26f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f0>
    1557:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
    155e:	00 00 
    1560:	48 85 d2             	test   %rdx,%rdx
    1563:	0f 84 77 01 00 00    	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    1569:	f2 41 0f 10 84 3f 40 	movsd  -0x1c0(%r15,%rdi,1),%xmm0
    1570:	fe ff ff 
    1573:	f2 41 0f 58 44 3f 80 	addsd  -0x80(%r15,%rdi,1),%xmm0
    157a:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    157f:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1584:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    1589:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    158d:	f2 41 0f 11 84 3f 40 	movsd  %xmm0,-0x1c0(%r15,%rdi,1)
    1594:	fe ff ff 
    1597:	48 83 fa 01          	cmp    $0x1,%rdx
    159b:	0f 84 3f 01 00 00    	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    15a1:	f2 41 0f 10 84 3f 48 	movsd  -0x1b8(%r15,%rdi,1),%xmm0
    15a8:	fe ff ff 
    15ab:	f2 41 0f 58 44 3f 88 	addsd  -0x78(%r15,%rdi,1),%xmm0
    15b2:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    15b7:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    15bc:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    15c1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    15c5:	f2 41 0f 11 84 3f 48 	movsd  %xmm0,-0x1b8(%r15,%rdi,1)
    15cc:	fe ff ff 
    15cf:	48 83 fa 02          	cmp    $0x2,%rdx
    15d3:	0f 84 07 01 00 00    	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    15d9:	f2 41 0f 10 84 3f 50 	movsd  -0x1b0(%r15,%rdi,1),%xmm0
    15e0:	fe ff ff 
    15e3:	f2 41 0f 58 44 3f 90 	addsd  -0x70(%r15,%rdi,1),%xmm0
    15ea:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    15ef:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    15f4:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    15f9:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    15fd:	f2 41 0f 11 84 3f 50 	movsd  %xmm0,-0x1b0(%r15,%rdi,1)
    1604:	fe ff ff 
    1607:	48 83 fa 03          	cmp    $0x3,%rdx
    160b:	0f 84 cf 00 00 00    	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    1611:	f2 41 0f 10 84 3f 58 	movsd  -0x1a8(%r15,%rdi,1),%xmm0
    1618:	fe ff ff 
    161b:	f2 41 0f 58 44 3f 98 	addsd  -0x68(%r15,%rdi,1),%xmm0
    1622:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    1627:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    162c:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    1631:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1635:	f2 41 0f 11 84 3f 58 	movsd  %xmm0,-0x1a8(%r15,%rdi,1)
    163c:	fe ff ff 
    163f:	48 83 fa 04          	cmp    $0x4,%rdx
    1643:	0f 84 97 00 00 00    	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    1649:	f2 41 0f 10 84 3f 60 	movsd  -0x1a0(%r15,%rdi,1),%xmm0
    1650:	fe ff ff 
    1653:	f2 41 0f 58 44 3f a0 	addsd  -0x60(%r15,%rdi,1),%xmm0
    165a:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    165f:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1664:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    1669:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    166d:	f2 41 0f 11 84 3f 60 	movsd  %xmm0,-0x1a0(%r15,%rdi,1)
    1674:	fe ff ff 
    1677:	48 83 fa 05          	cmp    $0x5,%rdx
    167b:	74 63                	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    167d:	f2 41 0f 10 84 3f 68 	movsd  -0x198(%r15,%rdi,1),%xmm0
    1684:	fe ff ff 
    1687:	f2 41 0f 58 44 3f a8 	addsd  -0x58(%r15,%rdi,1),%xmm0
    168e:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    1693:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1698:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    169d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    16a1:	f2 41 0f 11 84 3f 68 	movsd  %xmm0,-0x198(%r15,%rdi,1)
    16a8:	fe ff ff 
    16ab:	48 83 fa 06          	cmp    $0x6,%rdx
    16af:	74 2f                	je     16e0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x16e0>
    16b1:	f2 41 0f 10 84 3f 70 	movsd  -0x190(%r15,%rdi,1),%xmm0
    16b8:	fe ff ff 
    16bb:	f2 41 0f 58 44 3f b0 	addsd  -0x50(%r15,%rdi,1),%xmm0
    16c2:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    16c7:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    16cc:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
    16d1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    16d5:	f2 41 0f 11 84 3f 70 	movsd  %xmm0,-0x190(%r15,%rdi,1)
    16dc:	fe ff ff 
    16df:	90                   	nop
    16e0:	f2 0f 10 44 24 50    	movsd  0x50(%rsp),%xmm0
    16e6:	f2 42 0f 59 84 ec 10 	mulsd  -0xbf0(%rsp,%r13,8),%xmm0
    16ed:	f4 ff ff 
    16f0:	f2 42 0f 10 0c ee    	movsd  (%rsi,%r13,8),%xmm1
    16f6:	66 41 0f 2e ce       	ucomisd %xmm14,%xmm1
    16fb:	75 06                	jne    1703 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1703>
    16fd:	0f 8b b1 eb ff ff    	jnp    2b4 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b4>
    1703:	48 8b 94 24 88 00 00 	mov    0x88(%rsp),%rdx
    170a:	00 
    170b:	48 83 fa 08          	cmp    $0x8,%rdx
    170f:	0f 83 f1 0f 00 00    	jae    2706 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2706>
    1715:	48 85 d2             	test   %rdx,%rdx
    1718:	0f 84 2e 01 00 00    	je     184c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x184c>
    171e:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
    1723:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    172a:	74 04                	je     1730 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1730>
    172c:	66 0f 28 df          	movapd %xmm7,%xmm3
    1730:	f2 0f 12 54 24 50    	movddup 0x50(%rsp),%xmm2
    1736:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
    173a:	66 41 0f 58 d7       	addpd  %xmm15,%xmm2
    173f:	48 83 fa 01          	cmp    $0x1,%rdx
    1743:	0f 84 07 01 00 00    	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    1749:	66 41 0f 28 db       	movapd %xmm11,%xmm3
    174e:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    1755:	74 04                	je     175b <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x175b>
    1757:	66 0f 28 df          	movapd %xmm7,%xmm3
    175b:	f2 0f 12 64 24 58    	movddup 0x58(%rsp),%xmm4
    1761:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    1765:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    1769:	48 83 fa 02          	cmp    $0x2,%rdx
    176d:	0f 84 dd 00 00 00    	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    1773:	66 0f 28 9c 24 30 01 	movapd 0x130(%rsp),%xmm3
    177a:	00 00 
    177c:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    1783:	74 04                	je     1789 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1789>
    1785:	66 0f 28 df          	movapd %xmm7,%xmm3
    1789:	f2 0f 12 64 24 60    	movddup 0x60(%rsp),%xmm4
    178f:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    1793:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    1797:	48 83 fa 03          	cmp    $0x3,%rdx
    179b:	0f 84 af 00 00 00    	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    17a1:	66 0f 28 9c 24 20 01 	movapd 0x120(%rsp),%xmm3
    17a8:	00 00 
    17aa:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    17b1:	74 04                	je     17b7 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x17b7>
    17b3:	66 0f 28 df          	movapd %xmm7,%xmm3
    17b7:	f2 0f 12 64 24 68    	movddup 0x68(%rsp),%xmm4
    17bd:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    17c1:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    17c5:	48 83 fa 04          	cmp    $0x4,%rdx
    17c9:	0f 84 81 00 00 00    	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    17cf:	66 0f 28 9c 24 10 01 	movapd 0x110(%rsp),%xmm3
    17d6:	00 00 
    17d8:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    17df:	74 04                	je     17e5 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x17e5>
    17e1:	66 0f 28 df          	movapd %xmm7,%xmm3
    17e5:	f2 0f 12 64 24 70    	movddup 0x70(%rsp),%xmm4
    17eb:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    17ef:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    17f3:	48 83 fa 05          	cmp    $0x5,%rdx
    17f7:	74 57                	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    17f9:	66 0f 28 9c 24 00 01 	movapd 0x100(%rsp),%xmm3
    1800:	00 00 
    1802:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    1809:	74 04                	je     180f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x180f>
    180b:	66 0f 28 df          	movapd %xmm7,%xmm3
    180f:	f2 0f 12 64 24 78    	movddup 0x78(%rsp),%xmm4
    1815:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    1819:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    181d:	48 83 fa 06          	cmp    $0x6,%rdx
    1821:	74 2d                	je     1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    1823:	66 0f 28 9c 24 f0 00 	movapd 0xf0(%rsp),%xmm3
    182a:	00 00 
    182c:	48 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rdi
    1833:	74 04                	je     1839 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1839>
    1835:	66 0f 28 df          	movapd %xmm7,%xmm3
    1839:	f2 0f 12 a4 24 80 00 	movddup 0x80(%rsp),%xmm4
    1840:	00 00 
    1842:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
    1846:	66 0f 58 d4          	addpd  %xmm4,%xmm2
    184a:	eb 04                	jmp    1850 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1850>
    184c:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    1850:	f2 0f 12 c9          	movddup %xmm1,%xmm1
    1854:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
    1858:	66 44 0f 58 c9       	addpd  %xmm1,%xmm9
    185d:	e9 52 ea ff ff       	jmp    2b4 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2b4>
    1862:	66 44 0f 29 5c 24 20 	movapd %xmm11,0x20(%rsp)
    1869:	f2 41 0f 10 9c 3f 58 	movsd  -0x1a8(%r15,%rdi,1),%xmm3
    1870:	fe ff ff 
    1873:	f2 41 0f 59 dd       	mulsd  %xmm13,%xmm3
    1878:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    187c:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
    1880:	f2 0f 10 2d 00 00 00 	movsd  0x0(%rip),%xmm5        # 1888 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1888>
    1887:	00 
			1884: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1888:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
    188c:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
    1891:	89 c1                	mov    %eax,%ecx
    1893:	0f 57 ed             	xorps  %xmm5,%xmm5
    1896:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    189b:	89 c1                	mov    %eax,%ecx
    189d:	83 e1 01             	and    $0x1,%ecx
    18a0:	0f 57 e4             	xorps  %xmm4,%xmm4
    18a3:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    18a7:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
    18ab:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
    18af:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 18b7 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x18b7>
    18b6:	00 
			18b3: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    18b7:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
    18bc:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    18c0:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    18c6:	41 0f 43 c8          	cmovae %r8d,%ecx
    18ca:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    18ce:	f2 41 0f 10 1c c9    	movsd  (%r9,%rcx,8),%xmm3
    18d4:	f2 41 0f 10 7c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm7
    18db:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
    18df:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    18e4:	f2 41 0f 5c eb       	subsd  %xmm11,%xmm5
    18e9:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
    18ed:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
    18f1:	83 e0 02             	and    $0x2,%eax
    18f4:	0f 57 ff             	xorps  %xmm7,%xmm7
    18f7:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
    18fb:	66 41 0f 28 da       	movapd %xmm10,%xmm3
    1900:	f2 0f 5c df          	subsd  %xmm7,%xmm3
    1904:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
    1908:	48 83 fa 04          	cmp    $0x4,%rdx
    190c:	0f 85 f8 00 00 00    	jne    1a0a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1a0a>
    1912:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    1917:	e9 9c 01 00 00       	jmp    1ab8 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ab8>
    191c:	f2 41 0f 10 9c 3f 58 	movsd  -0x1a8(%r15,%rdi,1),%xmm3
    1923:	fe ff ff 
    1926:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
    192a:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    192e:	66 44 0f 28 db       	movapd %xmm3,%xmm11
    1933:	f2 44 0f c2 dc 01    	cmpltsd %xmm4,%xmm11
    1939:	66 45 0f 54 da       	andpd  %xmm10,%xmm11
    193e:	f2 44 0f 58 db       	addsd  %xmm3,%xmm11
    1943:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
    1948:	f2 0f c2 fb 02       	cmplesd %xmm3,%xmm7
    194d:	66 41 0f 54 fa       	andpd  %xmm10,%xmm7
    1952:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
    1957:	f2 45 0f 59 dd       	mulsd  %xmm13,%xmm11
    195c:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    1960:	f2 41 0f 5f db       	maxsd  %xmm11,%xmm3
    1965:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # 196d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x196d>
    196c:	00 
			1969: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    196d:	f2 0f 5d fb          	minsd  %xmm3,%xmm7
    1971:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
    1976:	89 c1                	mov    %eax,%ecx
    1978:	0f 57 ff             	xorps  %xmm7,%xmm7
    197b:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
    1980:	89 c1                	mov    %eax,%ecx
    1982:	83 e1 01             	and    $0x1,%ecx
    1985:	0f 57 db             	xorps  %xmm3,%xmm3
    1988:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
    198c:	f2 41 0f 5c fb       	subsd  %xmm11,%xmm7
    1991:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
    1995:	66 0f 54 3d 00 00 00 	andpd  0x0(%rip),%xmm7        # 199d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x199d>
    199c:	00 
			1999: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    199d:	f2 0f 59 3d 00 00 00 	mulsd  0x0(%rip),%xmm7        # 19a5 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x19a5>
    19a4:	00 
			19a1: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    19a5:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
    19a9:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    19af:	41 0f 43 c8          	cmovae %r8d,%ecx
    19b3:	f2 41 0f 10 1c c9    	movsd  (%r9,%rcx,8),%xmm3
    19b9:	f2 45 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm11
    19c0:	f2 44 0f 5c db       	subsd  %xmm3,%xmm11
    19c5:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    19ca:	f2 41 0f 5c fd       	subsd  %xmm13,%xmm7
    19cf:	f2 41 0f 59 fb       	mulsd  %xmm11,%xmm7
    19d4:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
    19d8:	83 e0 02             	and    $0x2,%eax
    19db:	45 0f 57 db          	xorps  %xmm11,%xmm11
    19df:	f2 44 0f 2a d8       	cvtsi2sd %eax,%xmm11
    19e4:	66 41 0f 28 da       	movapd %xmm10,%xmm3
    19e9:	f2 41 0f 5c db       	subsd  %xmm11,%xmm3
    19ee:	f2 0f 59 df          	mulsd  %xmm7,%xmm3
    19f2:	48 83 fa 04          	cmp    $0x4,%rdx
    19f6:	0f 85 cc 00 00 00    	jne    1ac8 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ac8>
    19fc:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    1a01:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    1a05:	e9 65 04 00 00       	jmp    1e6f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e6f>
    1a0a:	f2 41 0f 10 a4 3f 60 	movsd  -0x1a0(%r15,%rdi,1),%xmm4
    1a11:	fe ff ff 
    1a14:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
    1a19:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1a1d:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
    1a21:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # 1a29 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1a29>
    1a28:	00 
			1a25: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1a29:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
    1a2d:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
    1a32:	89 c1                	mov    %eax,%ecx
    1a34:	0f 57 ed             	xorps  %xmm5,%xmm5
    1a37:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    1a3c:	89 c1                	mov    %eax,%ecx
    1a3e:	83 e1 01             	and    $0x1,%ecx
    1a41:	0f 57 ff             	xorps  %xmm7,%xmm7
    1a44:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
    1a48:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
    1a4c:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
    1a50:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 1a58 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1a58>
    1a57:	00 
			1a54: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1a58:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
    1a5d:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    1a61:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1a67:	41 0f 43 c8          	cmovae %r8d,%ecx
    1a6b:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    1a70:	f2 41 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm4
    1a76:	f2 41 0f 10 7c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm7
    1a7d:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
    1a81:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1a85:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    1a8a:	f2 41 0f 5c eb       	subsd  %xmm11,%xmm5
    1a8f:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
    1a93:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
    1a97:	83 e0 02             	and    $0x2,%eax
    1a9a:	0f 57 ff             	xorps  %xmm7,%xmm7
    1a9d:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
    1aa1:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
    1aa6:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
    1aaa:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
    1aae:	48 83 fa 05          	cmp    $0x5,%rdx
    1ab2:	0f 85 05 01 00 00    	jne    1bbd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1bbd>
    1ab8:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    1abc:	66 44 0f 28 5c 24 20 	movapd 0x20(%rsp),%xmm11
    1ac3:	e9 2e fa ff ff       	jmp    14f6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x14f6>
    1ac8:	66 44 0f 29 64 24 40 	movapd %xmm12,0x40(%rsp)
    1acf:	f2 41 0f 10 a4 3f 60 	movsd  -0x1a0(%r15,%rdi,1),%xmm4
    1ad6:	fe ff ff 
    1ad9:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
    1add:	66 45 0f 57 ed       	xorpd  %xmm13,%xmm13
    1ae2:	66 44 0f 28 dc       	movapd %xmm4,%xmm11
    1ae7:	f2 45 0f c2 dd 01    	cmpltsd %xmm13,%xmm11
    1aed:	66 45 0f 54 da       	andpd  %xmm10,%xmm11
    1af2:	f2 44 0f 58 dc       	addsd  %xmm4,%xmm11
    1af7:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
    1afc:	f2 0f c2 fc 02       	cmplesd %xmm4,%xmm7
    1b01:	66 41 0f 54 fa       	andpd  %xmm10,%xmm7
    1b06:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
    1b0b:	f2 44 0f 59 1d 00 00 	mulsd  0x0(%rip),%xmm11        # 1b14 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1b14>
    1b12:	00 00 
			1b10: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1b14:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    1b18:	f2 41 0f 5f e3       	maxsd  %xmm11,%xmm4
    1b1d:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # 1b25 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1b25>
    1b24:	00 
			1b21: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1b25:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
    1b29:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
    1b2e:	89 c1                	mov    %eax,%ecx
    1b30:	0f 57 ff             	xorps  %xmm7,%xmm7
    1b33:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
    1b38:	89 c1                	mov    %eax,%ecx
    1b3a:	83 e1 01             	and    $0x1,%ecx
    1b3d:	0f 57 e4             	xorps  %xmm4,%xmm4
    1b40:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    1b44:	f2 41 0f 5c fb       	subsd  %xmm11,%xmm7
    1b49:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
    1b4d:	66 0f 54 3d 00 00 00 	andpd  0x0(%rip),%xmm7        # 1b55 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1b55>
    1b54:	00 
			1b51: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1b55:	f2 0f 59 3d 00 00 00 	mulsd  0x0(%rip),%xmm7        # 1b5d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1b5d>
    1b5c:	00 
			1b59: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1b5d:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
    1b61:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1b67:	41 0f 43 c8          	cmovae %r8d,%ecx
    1b6b:	f2 41 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm4
    1b71:	f2 45 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm11
    1b78:	f2 44 0f 5c dc       	subsd  %xmm4,%xmm11
    1b7d:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1b82:	f2 41 0f 5c fc       	subsd  %xmm12,%xmm7
    1b87:	f2 41 0f 59 fb       	mulsd  %xmm11,%xmm7
    1b8c:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
    1b90:	83 e0 02             	and    $0x2,%eax
    1b93:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1b97:	f2 44 0f 2a d8       	cvtsi2sd %eax,%xmm11
    1b9c:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
    1ba1:	f2 41 0f 5c e3       	subsd  %xmm11,%xmm4
    1ba6:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
    1baa:	48 83 fa 05          	cmp    $0x5,%rdx
    1bae:	0f 85 d8 00 00 00    	jne    1c8c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1c8c>
    1bb4:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    1bb8:	e9 ab 02 00 00       	jmp    1e68 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e68>
    1bbd:	66 44 0f 29 64 24 40 	movapd %xmm12,0x40(%rsp)
    1bc4:	f2 41 0f 10 bc 3f 68 	movsd  -0x198(%r15,%rdi,1),%xmm7
    1bcb:	fe ff ff 
    1bce:	f2 0f 59 3d 00 00 00 	mulsd  0x0(%rip),%xmm7        # 1bd6 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1bd6>
    1bd5:	00 
			1bd2: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1bd6:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1bda:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
    1bde:	f2 44 0f 10 1d 00 00 	movsd  0x0(%rip),%xmm11        # 1be7 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1be7>
    1be5:	00 00 
			1be3: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1be7:	f2 44 0f 5d dd       	minsd  %xmm5,%xmm11
    1bec:	f2 49 0f 2c c3       	cvttsd2si %xmm11,%rax
    1bf1:	89 c1                	mov    %eax,%ecx
    1bf3:	0f 57 ed             	xorps  %xmm5,%xmm5
    1bf6:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    1bfb:	89 c1                	mov    %eax,%ecx
    1bfd:	83 e1 01             	and    $0x1,%ecx
    1c00:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1c04:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    1c09:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
    1c0d:	f2 41 0f 58 eb       	addsd  %xmm11,%xmm5
    1c12:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 1c1a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1c1a>
    1c19:	00 
			1c16: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1c1a:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
    1c1f:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    1c23:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1c29:	41 0f 43 c8          	cmovae %r8d,%ecx
    1c2d:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    1c31:	f2 45 0f 10 1c c9    	movsd  (%r9,%rcx,8),%xmm11
    1c37:	f2 45 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm12
    1c3e:	f2 45 0f 5c e3       	subsd  %xmm11,%xmm12
    1c43:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    1c47:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    1c4c:	f2 41 0f 5c ed       	subsd  %xmm13,%xmm5
    1c51:	f2 41 0f 59 ec       	mulsd  %xmm12,%xmm5
    1c56:	f2 41 0f 58 eb       	addsd  %xmm11,%xmm5
    1c5b:	83 e0 02             	and    $0x2,%eax
    1c5e:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1c62:	f2 44 0f 2a d8       	cvtsi2sd %eax,%xmm11
    1c67:	66 45 0f 28 ea       	movapd %xmm10,%xmm13
    1c6c:	f2 45 0f 5c eb       	subsd  %xmm11,%xmm13
    1c71:	f2 44 0f 59 ed       	mulsd  %xmm5,%xmm13
    1c76:	48 83 fa 06          	cmp    $0x6,%rdx
    1c7a:	0f 85 fb 01 00 00    	jne    1e7b <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e7b>
    1c80:	66 44 0f 28 64 24 40 	movapd 0x40(%rsp),%xmm12
    1c87:	e9 30 fe ff ff       	jmp    1abc <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1abc>
    1c8c:	f2 45 0f 10 9c 3f 68 	movsd  -0x198(%r15,%rdi,1),%xmm11
    1c93:	fe ff ff 
    1c96:	f2 44 0f 58 dd       	addsd  %xmm5,%xmm11
    1c9b:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
    1c9f:	66 45 0f 28 e3       	movapd %xmm11,%xmm12
    1ca4:	f2 44 0f c2 e7 01    	cmpltsd %xmm7,%xmm12
    1caa:	66 45 0f 54 e2       	andpd  %xmm10,%xmm12
    1caf:	f2 45 0f 58 e3       	addsd  %xmm11,%xmm12
    1cb4:	66 45 0f 28 ea       	movapd %xmm10,%xmm13
    1cb9:	f2 45 0f c2 eb 02    	cmplesd %xmm11,%xmm13
    1cbf:	66 45 0f 54 ea       	andpd  %xmm10,%xmm13
    1cc4:	f2 45 0f 5c e5       	subsd  %xmm13,%xmm12
    1cc9:	f2 44 0f 59 25 00 00 	mulsd  0x0(%rip),%xmm12        # 1cd2 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1cd2>
    1cd0:	00 00 
			1cce: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1cd2:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
    1cd7:	f2 45 0f 5f dc       	maxsd  %xmm12,%xmm11
    1cdc:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 1ce5 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ce5>
    1ce3:	00 00 
			1ce1: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1ce5:	f2 45 0f 5d eb       	minsd  %xmm11,%xmm13
    1cea:	f2 49 0f 2c c5       	cvttsd2si %xmm13,%rax
    1cef:	89 c1                	mov    %eax,%ecx
    1cf1:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1cf5:	f2 4c 0f 2a d9       	cvtsi2sd %rcx,%xmm11
    1cfa:	89 c1                	mov    %eax,%ecx
    1cfc:	83 e1 01             	and    $0x1,%ecx
    1cff:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    1d03:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    1d08:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
    1d0d:	f2 45 0f 58 dd       	addsd  %xmm13,%xmm11
    1d12:	66 44 0f 54 1d 00 00 	andpd  0x0(%rip),%xmm11        # 1d1b <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1d1b>
    1d19:	00 00 
			1d17: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1d1b:	f2 44 0f 59 1d 00 00 	mulsd  0x0(%rip),%xmm11        # 1d24 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1d24>
    1d22:	00 00 
			1d20: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1d24:	f2 41 0f 2c cb       	cvttsd2si %xmm11,%ecx
    1d29:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1d2f:	41 0f 43 c8          	cmovae %r8d,%ecx
    1d33:	f2 45 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm12
    1d39:	f2 44 0f 11 a4 24 c8 	movsd  %xmm12,0xc8(%rsp)
    1d40:	00 00 00 
    1d43:	f2 45 0f 10 6c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm13
    1d4a:	f2 45 0f 5c ec       	subsd  %xmm12,%xmm13
    1d4f:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1d53:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1d58:	f2 45 0f 5c dc       	subsd  %xmm12,%xmm11
    1d5d:	f2 45 0f 59 dd       	mulsd  %xmm13,%xmm11
    1d62:	f2 44 0f 58 9c 24 c8 	addsd  0xc8(%rsp),%xmm11
    1d69:	00 00 00 
    1d6c:	83 e0 02             	and    $0x2,%eax
    1d6f:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1d73:	f2 44 0f 2a e0       	cvtsi2sd %eax,%xmm12
    1d78:	66 45 0f 28 ea       	movapd %xmm10,%xmm13
    1d7d:	f2 45 0f 5c ec       	subsd  %xmm12,%xmm13
    1d82:	f2 45 0f 59 eb       	mulsd  %xmm11,%xmm13
    1d87:	48 83 fa 06          	cmp    $0x6,%rdx
    1d8b:	0f 84 d7 00 00 00    	je     1e68 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e68>
    1d91:	f2 41 0f 58 ac 3f 70 	addsd  -0x190(%r15,%rdi,1),%xmm5
    1d98:	fe ff ff 
    1d9b:	66 0f 28 fd          	movapd %xmm5,%xmm7
    1d9f:	f2 41 0f c2 fe 01    	cmpltsd %xmm14,%xmm7
    1da5:	66 41 0f 54 fa       	andpd  %xmm10,%xmm7
    1daa:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
    1dae:	66 45 0f 28 da       	movapd %xmm10,%xmm11
    1db3:	f2 44 0f c2 dd 02    	cmplesd %xmm5,%xmm11
    1db9:	66 45 0f 54 da       	andpd  %xmm10,%xmm11
    1dbe:	f2 41 0f 5c fb       	subsd  %xmm11,%xmm7
    1dc3:	f2 0f 59 3d 00 00 00 	mulsd  0x0(%rip),%xmm7        # 1dcb <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1dcb>
    1dca:	00 
			1dc7: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1dcb:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1dcf:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
    1dd3:	f2 44 0f 10 1d 00 00 	movsd  0x0(%rip),%xmm11        # 1ddc <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ddc>
    1dda:	00 00 
			1dd8: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1ddc:	f2 44 0f 5d dd       	minsd  %xmm5,%xmm11
    1de1:	f2 49 0f 2c c3       	cvttsd2si %xmm11,%rax
    1de6:	89 c1                	mov    %eax,%ecx
    1de8:	0f 57 ed             	xorps  %xmm5,%xmm5
    1deb:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    1df0:	89 c1                	mov    %eax,%ecx
    1df2:	83 e1 01             	and    $0x1,%ecx
    1df5:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1df9:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    1dfe:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
    1e02:	f2 41 0f 58 eb       	addsd  %xmm11,%xmm5
    1e07:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 1e0f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e0f>
    1e0e:	00 
			1e0b: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1e0f:	f2 0f 59 2d 00 00 00 	mulsd  0x0(%rip),%xmm5        # 1e17 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e17>
    1e16:	00 
			1e13: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1e17:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    1e1b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1e21:	41 0f 43 c8          	cmovae %r8d,%ecx
    1e25:	f2 41 0f 10 3c c9    	movsd  (%r9,%rcx,8),%xmm7
    1e2b:	f2 45 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm11
    1e32:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
    1e37:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1e3b:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1e40:	f2 41 0f 5c ec       	subsd  %xmm12,%xmm5
    1e45:	f2 41 0f 59 eb       	mulsd  %xmm11,%xmm5
    1e4a:	83 e0 02             	and    $0x2,%eax
    1e4d:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1e51:	f2 44 0f 2a d8       	cvtsi2sd %eax,%xmm11
    1e56:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
    1e5a:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
    1e5f:	f2 41 0f 5c fb       	subsd  %xmm11,%xmm7
    1e64:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
    1e68:	66 44 0f 28 64 24 40 	movapd 0x40(%rsp),%xmm12
    1e6f:	66 44 0f 28 5c 24 20 	movapd 0x20(%rsp),%xmm11
    1e76:	e9 82 f6 ff ff       	jmp    14fd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x14fd>
    1e7b:	f2 41 0f 10 bc 3f 70 	movsd  -0x190(%r15,%rdi,1),%xmm7
    1e82:	fe ff ff 
    1e85:	f2 0f 59 3d 00 00 00 	mulsd  0x0(%rip),%xmm7        # 1e8d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e8d>
    1e8c:	00 
			1e89: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1e8d:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1e91:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
    1e95:	f2 44 0f 10 1d 00 00 	movsd  0x0(%rip),%xmm11        # 1e9e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1e9e>
    1e9c:	00 00 
			1e9a: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1e9e:	f2 44 0f 5d dd       	minsd  %xmm5,%xmm11
    1ea3:	f2 49 0f 2c c3       	cvttsd2si %xmm11,%rax
    1ea8:	89 c1                	mov    %eax,%ecx
    1eaa:	0f 57 ed             	xorps  %xmm5,%xmm5
    1ead:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    1eb2:	89 c1                	mov    %eax,%ecx
    1eb4:	83 e1 01             	and    $0x1,%ecx
    1eb7:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1ebb:	f2 44 0f 2a d9       	cvtsi2sd %ecx,%xmm11
    1ec0:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
    1ec4:	f2 41 0f 58 eb       	addsd  %xmm11,%xmm5
    1ec9:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 1ed1 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1ed1>
    1ed0:	00 
			1ecd: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1ed1:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
    1ed6:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    1eda:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1ee0:	41 0f 43 c8          	cmovae %r8d,%ecx
    1ee4:	f2 41 0f 10 3c c9    	movsd  (%r9,%rcx,8),%xmm7
    1eea:	f2 45 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm11
    1ef1:	f2 44 0f 5c df       	subsd  %xmm7,%xmm11
    1ef6:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1efa:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1eff:	f2 41 0f 5c ec       	subsd  %xmm12,%xmm5
    1f04:	f2 41 0f 59 eb       	mulsd  %xmm11,%xmm5
    1f09:	83 e0 02             	and    $0x2,%eax
    1f0c:	45 0f 57 db          	xorps  %xmm11,%xmm11
    1f10:	f2 44 0f 2a d8       	cvtsi2sd %eax,%xmm11
    1f15:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
    1f19:	66 41 0f 28 fa       	movapd %xmm10,%xmm7
    1f1e:	f2 41 0f 5c fb       	subsd  %xmm11,%xmm7
    1f23:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
    1f27:	66 44 0f 28 64 24 40 	movapd 0x40(%rsp),%xmm12
    1f2e:	e9 89 fb ff ff       	jmp    1abc <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1abc>
    1f33:	c6 86 57 02 00 00 00 	movb   $0x0,0x257(%rsi)
    1f3a:	c6 86 7f 02 00 00 00 	movb   $0x0,0x27f(%rsi)
    1f41:	c6 86 a7 02 00 00 00 	movb   $0x0,0x2a7(%rsi)
    1f48:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1f4d:	eb 08                	jmp    1f57 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1f57>
    1f4f:	4c 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%r15
    1f56:	00 
    1f57:	f2 41 0f 12 fc       	movddup %xmm12,%xmm7
    1f5c:	66 41 0f 59 f9       	mulpd  %xmm9,%xmm7
    1f61:	48 8d 86 88 00 00 00 	lea    0x88(%rsi),%rax
    1f68:	0f b6 9e e5 0d 00 00 	movzbl 0xde5(%rsi),%ebx
    1f6f:	48 85 db             	test   %rbx,%rbx
    1f72:	0f 84 a4 02 00 00    	je     221c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x221c>
    1f78:	f2 44 0f 10 86 38 02 	movsd  0x238(%rsi),%xmm8
    1f7f:	00 00 
    1f81:	f2 44 0f 59 86 88 0d 	mulsd  0xd88(%rsi),%xmm8
    1f88:	00 00 
    1f8a:	f2 44 0f 59 86 d0 0d 	mulsd  0xdd0(%rsi),%xmm8
    1f91:	00 00 
    1f93:	f2 44 0f 5d 05 00 00 	minsd  0x0(%rip),%xmm8        # 1f9c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x1f9c>
    1f9a:	00 00 
			1f98: IMAGE_REL_AMD64_REL32	__real@7fefffffffffffff
    1f9c:	66 48 0f 7e f9       	movq   %xmm7,%rcx
    1fa1:	48 c1 e9 34          	shr    $0x34,%rcx
    1fa5:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
    1fab:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
    1fb1:	0f 92 c2             	setb   %dl
    1fb4:	66 4c 0f 7e c1       	movq   %xmm8,%rcx
    1fb9:	48 c1 e9 34          	shr    $0x34,%rcx
    1fbd:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
    1fc3:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
    1fc9:	0f 92 c1             	setb   %cl
    1fcc:	49 c1 ef 34          	shr    $0x34,%r15
    1fd0:	41 81 e7 ff 07 00 00 	and    $0x7ff,%r15d
    1fd7:	41 81 ff ff 07 00 00 	cmp    $0x7ff,%r15d
    1fde:	41 0f 92 c0          	setb   %r8b
    1fe2:	66 0f 6f cf          	movdqa %xmm7,%xmm1
    1fe6:	66 0f 6d cf          	punpckhqdq %xmm7,%xmm1
    1fea:	66 49 0f 7e c9       	movq   %xmm1,%r9
    1fef:	49 c1 e9 34          	shr    $0x34,%r9
    1ff3:	41 81 e1 ff 07 00 00 	and    $0x7ff,%r9d
    1ffa:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    1ffe:	41 81 f9 fe 07 00 00 	cmp    $0x7fe,%r9d
    2005:	0f 87 f3 03 00 00    	ja     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    200b:	66 0f 2e 35 00 00 00 	ucomisd 0x0(%rip),%xmm6        # 2013 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2013>
    2012:	00 
			200f: IMAGE_REL_AMD64_REL32	__real@40e5888000000000
    2013:	0f 82 e5 03 00 00    	jb     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2019:	45 84 c0             	test   %r8b,%r8b
    201c:	0f 84 dc 03 00 00    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2022:	84 d2                	test   %dl,%dl
    2024:	0f 84 d4 03 00 00    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    202a:	f2 44 0f 10 8e 90 0d 	movsd  0xd90(%rsi),%xmm9
    2031:	00 00 
    2033:	66 44 0f 2e 0d 00 00 	ucomisd 0x0(%rip),%xmm9        # 203c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x203c>
    203a:	00 00 
			2038: IMAGE_REL_AMD64_REL32	__real@3fe0000000000000
    203c:	0f 82 bc 03 00 00    	jb     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2042:	f2 0f 10 15 00 00 00 	movsd  0x0(%rip),%xmm2        # 204a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x204a>
    2049:	00 
			2046: IMAGE_REL_AMD64_REL32	__real@4024000000000000
    204a:	66 41 0f 2e d1       	ucomisd %xmm9,%xmm2
    204f:	0f 82 a9 03 00 00    	jb     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2055:	84 c9                	test   %cl,%cl
    2057:	0f 84 a1 03 00 00    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    205d:	48 ff cb             	dec    %rbx
    2060:	89 df                	mov    %ebx,%edi
    2062:	83 e7 01             	and    $0x1,%edi
    2065:	f6 c3 01             	test   $0x1,%bl
    2068:	75 14                	jne    207e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x207e>
    206a:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    206e:	66 0f 11 96 08 01 00 	movupd %xmm2,0x108(%rsi)
    2075:	00 
    2076:	66 0f 11 96 98 01 00 	movupd %xmm2,0x198(%rsi)
    207d:	00 
    207e:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    2082:	66 0f 2e fa          	ucomisd %xmm2,%xmm7
    2086:	0f 85 b4 00 00 00    	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    208c:	0f 8a ae 00 00 00    	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    2092:	66 0f 2e ca          	ucomisd %xmm2,%xmm1
    2096:	0f 85 a4 00 00 00    	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    209c:	0f 8a 9e 00 00 00    	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20a2:	f2 0f 10 96 c0 00 00 	movsd  0xc0(%rsi),%xmm2
    20a9:	00 
    20aa:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    20ae:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    20b2:	0f 85 88 00 00 00    	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20b8:	0f 8a 82 00 00 00    	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20be:	f2 0f 10 96 c8 00 00 	movsd  0xc8(%rsi),%xmm2
    20c5:	00 
    20c6:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    20ca:	75 74                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20cc:	7a 72                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20ce:	48 85 ff             	test   %rdi,%rdi
    20d1:	74 20                	je     20f3 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x20f3>
    20d3:	f2 0f 10 96 08 01 00 	movsd  0x108(%rsi),%xmm2
    20da:	00 
    20db:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    20df:	75 5f                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20e1:	7a 5d                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20e3:	f2 0f 10 96 10 01 00 	movsd  0x110(%rsi),%xmm2
    20ea:	00 
    20eb:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    20ef:	75 4f                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20f1:	7a 4d                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    20f3:	f2 0f 10 96 50 01 00 	movsd  0x150(%rsi),%xmm2
    20fa:	00 
    20fb:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    20ff:	75 3f                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    2101:	7a 3d                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    2103:	f2 0f 10 96 58 01 00 	movsd  0x158(%rsi),%xmm2
    210a:	00 
    210b:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    210f:	75 2f                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    2111:	7a 2d                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    2113:	48 85 ff             	test   %rdi,%rdi
    2116:	0f 84 e2 02 00 00    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    211c:	f2 0f 10 96 98 01 00 	movsd  0x198(%rsi),%xmm2
    2123:	00 
    2124:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    2128:	75 16                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    212a:	7a 14                	jp     2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    212c:	f2 0f 10 96 a0 01 00 	movsd  0x1a0(%rsi),%xmm2
    2133:	00 
    2134:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
    2138:	75 06                	jne    2140 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2140>
    213a:	0f 8b be 02 00 00    	jnp    23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2140:	48 d1 eb             	shr    %rbx
    2143:	83 38 01             	cmpl   $0x1,(%rax)
    2146:	0f 85 1d 01 00 00    	jne    2269 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2269>
    214c:	f2 0f 10 a6 90 00 00 	movsd  0x90(%rsi),%xmm4
    2153:	00 
    2154:	f2 0f 10 9e 98 00 00 	movsd  0x98(%rsi),%xmm3
    215b:	00 
    215c:	f2 0f 10 8e a0 00 00 	movsd  0xa0(%rsi),%xmm1
    2163:	00 
    2164:	f2 0f 10 86 a8 00 00 	movsd  0xa8(%rsi),%xmm0
    216b:	00 
    216c:	66 0f 10 96 b0 00 00 	movupd 0xb0(%rsi),%xmm2
    2173:	00 
    2174:	66 41 0f 2e e0       	ucomisd %xmm8,%xmm4
    2179:	75 17                	jne    2192 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2192>
    217b:	7a 15                	jp     2192 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2192>
    217d:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
    2182:	75 0e                	jne    2192 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2192>
    2184:	7a 0c                	jp     2192 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2192>
    2186:	66 0f 2e ce          	ucomisd %xmm6,%xmm1
    218a:	75 06                	jne    2192 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2192>
    218c:	0f 8b 6b 01 00 00    	jnp    22fd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x22fd>
    2192:	66 0f 2e ce          	ucomisd %xmm6,%xmm1
    2196:	f2 0f 10 2d 00 00 00 	movsd  0x0(%rip),%xmm5        # 219e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x219e>
    219d:	00 
			219a: IMAGE_REL_AMD64_REL32	__real@4034000000000000
    219e:	66 44 0f 28 dd       	movapd %xmm5,%xmm11
    21a3:	f2 45 0f 5f d8       	maxsd  %xmm8,%xmm11
    21a8:	f2 44 0f 10 15 00 00 	movsd  0x0(%rip),%xmm10        # 21b1 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x21b1>
    21af:	00 00 
			21ad: IMAGE_REL_AMD64_REL32	__real@40d3880000000000
    21b1:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
    21b6:	f2 41 0f 5d cb       	minsd  %xmm11,%xmm1
    21bb:	0f 85 c1 00 00 00    	jne    2282 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2282>
    21c1:	0f 8a bb 00 00 00    	jp     2282 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2282>
    21c7:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
    21cb:	f2 44 0f 5d d5       	minsd  %xmm5,%xmm10
    21d0:	66 44 0f 2e d1       	ucomisd %xmm1,%xmm10
    21d5:	0f 85 a7 00 00 00    	jne    2282 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2282>
    21db:	0f 8a a1 00 00 00    	jp     2282 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2282>
    21e1:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
    21e6:	0f 85 ab 00 00 00    	jne    2297 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2297>
    21ec:	0f 8a a5 00 00 00    	jp     2297 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2297>
    21f2:	48 c7 86 88 00 00 00 	movq   $0x1,0x88(%rsi)
    21f9:	01 00 00 00 
    21fd:	f2 44 0f 11 86 90 00 	movsd  %xmm8,0x90(%rsi)
    2204:	00 00 
    2206:	f2 44 0f 11 8e 98 00 	movsd  %xmm9,0x98(%rsi)
    220d:	00 00 
    220f:	f2 0f 11 b6 a0 00 00 	movsd  %xmm6,0xa0(%rsi)
    2216:	00 
    2217:	e9 e1 00 00 00       	jmp    22fd <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x22fd>
    221c:	31 c9                	xor    %ecx,%ecx
    221e:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    2222:	45 31 c0             	xor    %r8d,%r8d
    2225:	eb 13                	jmp    223a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x223a>
    2227:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
    222e:	00 00 
    2230:	66 41 0f 11 40 38    	movupd %xmm0,0x38(%r8)
    2236:	49 83 c0 48          	add    $0x48,%r8
    223a:	4d 85 c0             	test   %r8,%r8
    223d:	74 05                	je     2244 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2244>
    223f:	49 39 d0             	cmp    %rdx,%r8
    2242:	75 ec                	jne    2230 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2230>
    2244:	48 81 f9 20 01 00 00 	cmp    $0x120,%rcx
    224b:	0f 84 a9 01 00 00    	je     23fa <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fa>
    2251:	4c 8d 04 08          	lea    (%rax,%rcx,1),%r8
    2255:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
    2259:	48 81 c2 90 00 00 00 	add    $0x90,%rdx
    2260:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
    2267:	eb c7                	jmp    2230 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2230>
    2269:	f2 0f 10 05 00 00 00 	movsd  0x0(%rip),%xmm0        # 2271 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2271>
    2270:	00 
			226d: IMAGE_REL_AMD64_REL32	__real@4034000000000000
    2271:	f2 41 0f 5f c0       	maxsd  %xmm8,%xmm0
    2276:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # 227e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x227e>
    227d:	00 
			227a: IMAGE_REL_AMD64_REL32	__real@40d3880000000000
    227e:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
    2282:	f2 0f 5e ce          	divsd  %xmm6,%xmm1
    2286:	f2 0f 59 0d 00 00 00 	mulsd  0x0(%rip),%xmm1        # 228e <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x228e>
    228d:	00 
			228a: IMAGE_REL_AMD64_REL32	__real@400921fb54442d18
    228e:	66 0f 28 c1          	movapd %xmm1,%xmm0
    2292:	e8 00 00 00 00       	call   2297 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2297>
			2293: IMAGE_REL_AMD64_REL32	tan
    2297:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # 229f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x229f>
    229e:	00 
			229b: IMAGE_REL_AMD64_REL32	__real@3ff0000000000000
    229f:	66 0f 28 d1          	movapd %xmm1,%xmm2
    22a3:	f2 41 0f 5e d1       	divsd  %xmm9,%xmm2
    22a8:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
    22ac:	66 0f 28 d8          	movapd %xmm0,%xmm3
    22b0:	f2 0f 59 da          	mulsd  %xmm2,%xmm3
    22b4:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
    22b8:	f2 0f 5e cb          	divsd  %xmm3,%xmm1
    22bc:	48 c7 86 88 00 00 00 	movq   $0x1,0x88(%rsi)
    22c3:	01 00 00 00 
    22c7:	f2 44 0f 11 86 90 00 	movsd  %xmm8,0x90(%rsi)
    22ce:	00 00 
    22d0:	f2 44 0f 11 8e 98 00 	movsd  %xmm9,0x98(%rsi)
    22d7:	00 00 
    22d9:	f2 0f 11 b6 a0 00 00 	movsd  %xmm6,0xa0(%rsi)
    22e0:	00 
    22e1:	f2 0f 11 86 a8 00 00 	movsd  %xmm0,0xa8(%rsi)
    22e8:	00 
    22e9:	f2 0f 11 96 b0 00 00 	movsd  %xmm2,0xb0(%rsi)
    22f0:	00 
    22f1:	f2 0f 11 8e b8 00 00 	movsd  %xmm1,0xb8(%rsi)
    22f8:	00 
    22f9:	66 0f 14 d1          	unpcklpd %xmm1,%xmm2
    22fd:	f2 0f 12 c8          	movddup %xmm0,%xmm1
    2301:	f2 0f 12 da          	movddup %xmm2,%xmm3
    2305:	66 0f 15 d2          	unpckhpd %xmm2,%xmm2
    2309:	48 83 fb 01          	cmp    $0x1,%rbx
    230d:	0f 84 5f 01 00 00    	je     2472 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2472>
    2313:	48 85 db             	test   %rbx,%rbx
    2316:	0f 85 6d 02 00 00    	jne    2589 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2589>
    231c:	48 29 df             	sub    %rbx,%rdi
    231f:	48 ff c7             	inc    %rdi
    2322:	48 8d 04 db          	lea    (%rbx,%rbx,8),%rax
    2326:	48 8d 04 c6          	lea    (%rsi,%rax,8),%rax
    232a:	48 05 c0 00 00 00    	add    $0xc0,%rax
    2330:	66 0f 28 05 00 00 00 	movapd 0x0(%rip),%xmm0        # 2338 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2338>
    2337:	00 
			2334: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    2338:	66 0f 28 25 00 00 00 	movapd 0x0(%rip),%xmm4        # 2340 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2340>
    233f:	00 
			233c: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    2340:	f2 0f 10 30          	movsd  (%rax),%xmm6
    2344:	66 0f 16 b0 90 00 00 	movhpd 0x90(%rax),%xmm6
    234b:	00 
    234c:	f2 44 0f 10 40 08    	movsd  0x8(%rax),%xmm8
    2352:	66 44 0f 16 80 98 00 	movhpd 0x98(%rax),%xmm8
    2359:	00 00 
    235b:	66 0f 28 eb          	movapd %xmm3,%xmm5
    235f:	66 0f 59 ee          	mulpd  %xmm6,%xmm5
    2363:	66 0f 5c fd          	subpd  %xmm5,%xmm7
    2367:	66 41 0f 5c f8       	subpd  %xmm8,%xmm7
    236c:	66 0f 59 fa          	mulpd  %xmm2,%xmm7
    2370:	66 0f 59 f9          	mulpd  %xmm1,%xmm7
    2374:	66 0f 58 fe          	addpd  %xmm6,%xmm7
    2378:	66 0f 28 e9          	movapd %xmm1,%xmm5
    237c:	66 0f 59 ef          	mulpd  %xmm7,%xmm5
    2380:	66 41 0f 58 e8       	addpd  %xmm8,%xmm5
    2385:	66 0f 58 ff          	addpd  %xmm7,%xmm7
    2389:	66 0f 5c fe          	subpd  %xmm6,%xmm7
    238d:	66 0f 28 f5          	movapd %xmm5,%xmm6
    2391:	66 0f 58 f5          	addpd  %xmm5,%xmm6
    2395:	66 41 0f 5c f0       	subpd  %xmm8,%xmm6
    239a:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    239f:	66 44 0f 54 c0       	andpd  %xmm0,%xmm8
    23a4:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
    23aa:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
    23af:	66 44 0f 54 c8       	andpd  %xmm0,%xmm9
    23b4:	66 44 0f c2 cc 02    	cmplepd %xmm4,%xmm9
    23ba:	66 45 0f 54 c8       	andpd  %xmm8,%xmm9
    23bf:	66 41 0f 54 f9       	andpd  %xmm9,%xmm7
    23c4:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
    23c9:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    23ce:	66 44 0f 14 c6       	unpcklpd %xmm6,%xmm8
    23d3:	66 44 0f 11 00       	movupd %xmm8,(%rax)
    23d8:	66 0f 15 fe          	unpckhpd %xmm6,%xmm7
    23dc:	66 0f 11 b8 90 00 00 	movupd %xmm7,0x90(%rax)
    23e3:	00 
    23e4:	66 41 0f 28 f9       	movapd %xmm9,%xmm7
    23e9:	66 0f 54 fd          	andpd  %xmm5,%xmm7
    23ed:	48 83 c0 48          	add    $0x48,%rax
    23f1:	48 ff cf             	dec    %rdi
    23f4:	0f 85 46 ff ff ff    	jne    2340 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2340>
    23fa:	66 0f 28 c7          	movapd %xmm7,%xmm0
    23fe:	66 0f 28 c8          	movapd %xmm0,%xmm1
    2402:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
    2406:	0f 28 b4 24 50 01 00 	movaps 0x150(%rsp),%xmm6
    240d:	00 
    240e:	0f 28 bc 24 60 01 00 	movaps 0x160(%rsp),%xmm7
    2415:	00 
    2416:	44 0f 28 84 24 70 01 	movaps 0x170(%rsp),%xmm8
    241d:	00 00 
    241f:	44 0f 28 8c 24 80 01 	movaps 0x180(%rsp),%xmm9
    2426:	00 00 
    2428:	44 0f 28 94 24 90 01 	movaps 0x190(%rsp),%xmm10
    242f:	00 00 
    2431:	44 0f 28 9c 24 a0 01 	movaps 0x1a0(%rsp),%xmm11
    2438:	00 00 
    243a:	44 0f 28 a4 24 b0 01 	movaps 0x1b0(%rsp),%xmm12
    2441:	00 00 
    2443:	44 0f 28 ac 24 c0 01 	movaps 0x1c0(%rsp),%xmm13
    244a:	00 00 
    244c:	44 0f 28 b4 24 d0 01 	movaps 0x1d0(%rsp),%xmm14
    2453:	00 00 
    2455:	44 0f 28 bc 24 e0 01 	movaps 0x1e0(%rsp),%xmm15
    245c:	00 00 
    245e:	48 81 c4 f8 01 00 00 	add    $0x1f8,%rsp
    2465:	5b                   	pop    %rbx
    2466:	5d                   	pop    %rbp
    2467:	5f                   	pop    %rdi
    2468:	5e                   	pop    %rsi
    2469:	41 5c                	pop    %r12
    246b:	41 5d                	pop    %r13
    246d:	41 5e                	pop    %r14
    246f:	41 5f                	pop    %r15
    2471:	c3                   	ret
    2472:	f2 0f 10 86 c0 00 00 	movsd  0xc0(%rsi),%xmm0
    2479:	00 
    247a:	66 0f 16 86 50 01 00 	movhpd 0x150(%rsi),%xmm0
    2481:	00 
    2482:	f2 0f 10 a6 c8 00 00 	movsd  0xc8(%rsi),%xmm4
    2489:	00 
    248a:	66 0f 16 a6 58 01 00 	movhpd 0x158(%rsi),%xmm4
    2491:	00 
    2492:	66 0f 28 eb          	movapd %xmm3,%xmm5
    2496:	66 0f 59 e8          	mulpd  %xmm0,%xmm5
    249a:	66 0f 5c fd          	subpd  %xmm5,%xmm7
    249e:	66 0f 5c fc          	subpd  %xmm4,%xmm7
    24a2:	66 0f 59 fa          	mulpd  %xmm2,%xmm7
    24a6:	66 0f 28 f1          	movapd %xmm1,%xmm6
    24aa:	66 0f 59 f7          	mulpd  %xmm7,%xmm6
    24ae:	66 0f 58 f0          	addpd  %xmm0,%xmm6
    24b2:	66 44 0f 28 c1       	movapd %xmm1,%xmm8
    24b7:	66 44 0f 59 c6       	mulpd  %xmm6,%xmm8
    24bc:	66 44 0f 58 c4       	addpd  %xmm4,%xmm8
    24c1:	66 0f 58 f6          	addpd  %xmm6,%xmm6
    24c5:	66 0f 5c f0          	subpd  %xmm0,%xmm6
    24c9:	66 45 0f 58 c0       	addpd  %xmm8,%xmm8
    24ce:	66 44 0f 5c c4       	subpd  %xmm4,%xmm8
    24d3:	66 0f 28 25 00 00 00 	movapd 0x0(%rip),%xmm4        # 24db <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x24db>
    24da:	00 
			24d7: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    24db:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
    24e0:	66 44 0f 54 cc       	andpd  %xmm4,%xmm9
    24e5:	66 0f 28 2d 00 00 00 	movapd 0x0(%rip),%xmm5        # 24ed <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x24ed>
    24ec:	00 
			24e9: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    24ed:	66 44 0f c2 cd 02    	cmplepd %xmm5,%xmm9
    24f3:	66 41 0f 28 c0       	movapd %xmm8,%xmm0
    24f8:	66 0f 54 c4          	andpd  %xmm4,%xmm0
    24fc:	66 0f c2 c5 02       	cmplepd %xmm5,%xmm0
    2501:	66 41 0f 54 c1       	andpd  %xmm9,%xmm0
    2506:	66 0f 54 f0          	andpd  %xmm0,%xmm6
    250a:	66 44 0f 54 c0       	andpd  %xmm0,%xmm8
    250f:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
    2514:	66 45 0f 14 c8       	unpcklpd %xmm8,%xmm9
    2519:	66 44 0f 11 8e c0 00 	movupd %xmm9,0xc0(%rsi)
    2520:	00 00 
    2522:	66 41 0f 15 f0       	unpckhpd %xmm8,%xmm6
    2527:	66 0f 11 b6 50 01 00 	movupd %xmm6,0x150(%rsi)
    252e:	00 
    252f:	66 0f 54 c7          	andpd  %xmm7,%xmm0
    2533:	48 85 ff             	test   %rdi,%rdi
    2536:	0f 84 c2 fe ff ff    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    253c:	f2 0f 10 b6 08 01 00 	movsd  0x108(%rsi),%xmm6
    2543:	00 
    2544:	f2 0f 10 be 10 01 00 	movsd  0x110(%rsi),%xmm7
    254b:	00 
    254c:	66 0f 16 b6 98 01 00 	movhpd 0x198(%rsi),%xmm6
    2553:	00 
    2554:	66 0f 16 be a0 01 00 	movhpd 0x1a0(%rsi),%xmm7
    255b:	00 
    255c:	66 0f 59 de          	mulpd  %xmm6,%xmm3
    2560:	66 0f 5c c3          	subpd  %xmm3,%xmm0
    2564:	66 0f 5c c7          	subpd  %xmm7,%xmm0
    2568:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
    256c:	66 0f 28 c1          	movapd %xmm1,%xmm0
    2570:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
    2574:	66 0f 58 c6          	addpd  %xmm6,%xmm0
    2578:	66 0f 59 c8          	mulpd  %xmm0,%xmm1
    257c:	66 0f 58 cf          	addpd  %xmm7,%xmm1
    2580:	66 0f 58 c0          	addpd  %xmm0,%xmm0
    2584:	e9 10 01 00 00       	jmp    2699 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2699>
    2589:	f2 0f 10 86 c0 00 00 	movsd  0xc0(%rsi),%xmm0
    2590:	00 
    2591:	66 0f 16 86 50 01 00 	movhpd 0x150(%rsi),%xmm0
    2598:	00 
    2599:	f2 0f 10 a6 c8 00 00 	movsd  0xc8(%rsi),%xmm4
    25a0:	00 
    25a1:	66 0f 16 a6 58 01 00 	movhpd 0x158(%rsi),%xmm4
    25a8:	00 
    25a9:	66 0f 28 eb          	movapd %xmm3,%xmm5
    25ad:	66 0f 59 e8          	mulpd  %xmm0,%xmm5
    25b1:	66 0f 5c fd          	subpd  %xmm5,%xmm7
    25b5:	66 0f 5c fc          	subpd  %xmm4,%xmm7
    25b9:	66 0f 59 fa          	mulpd  %xmm2,%xmm7
    25bd:	66 0f 59 f9          	mulpd  %xmm1,%xmm7
    25c1:	66 0f 58 f8          	addpd  %xmm0,%xmm7
    25c5:	66 0f 28 f1          	movapd %xmm1,%xmm6
    25c9:	66 0f 59 f7          	mulpd  %xmm7,%xmm6
    25cd:	66 0f 58 f4          	addpd  %xmm4,%xmm6
    25d1:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    25d6:	66 44 0f 58 c7       	addpd  %xmm7,%xmm8
    25db:	66 44 0f 5c c0       	subpd  %xmm0,%xmm8
    25e0:	66 0f 58 f6          	addpd  %xmm6,%xmm6
    25e4:	66 0f 5c f4          	subpd  %xmm4,%xmm6
    25e8:	66 0f 28 25 00 00 00 	movapd 0x0(%rip),%xmm4        # 25f0 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x25f0>
    25ef:	00 
			25ec: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    25f0:	66 45 0f 28 c8       	movapd %xmm8,%xmm9
    25f5:	66 44 0f 54 cc       	andpd  %xmm4,%xmm9
    25fa:	66 0f 28 2d 00 00 00 	movapd 0x0(%rip),%xmm5        # 2602 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2602>
    2601:	00 
			25fe: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    2602:	66 44 0f c2 cd 02    	cmplepd %xmm5,%xmm9
    2608:	66 0f 28 c6          	movapd %xmm6,%xmm0
    260c:	66 0f 54 c4          	andpd  %xmm4,%xmm0
    2610:	66 0f c2 c5 02       	cmplepd %xmm5,%xmm0
    2615:	66 41 0f 54 c1       	andpd  %xmm9,%xmm0
    261a:	66 44 0f 54 c0       	andpd  %xmm0,%xmm8
    261f:	66 0f 54 f0          	andpd  %xmm0,%xmm6
    2623:	66 45 0f 28 c8       	movapd %xmm8,%xmm9
    2628:	66 44 0f 14 ce       	unpcklpd %xmm6,%xmm9
    262d:	66 44 0f 11 8e c0 00 	movupd %xmm9,0xc0(%rsi)
    2634:	00 00 
    2636:	66 44 0f 15 c6       	unpckhpd %xmm6,%xmm8
    263b:	66 44 0f 11 86 50 01 	movupd %xmm8,0x150(%rsi)
    2642:	00 00 
    2644:	66 0f 54 c7          	andpd  %xmm7,%xmm0
    2648:	48 85 ff             	test   %rdi,%rdi
    264b:	0f 84 ad fd ff ff    	je     23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    2651:	f2 0f 10 b6 08 01 00 	movsd  0x108(%rsi),%xmm6
    2658:	00 
    2659:	f2 0f 10 be 10 01 00 	movsd  0x110(%rsi),%xmm7
    2660:	00 
    2661:	66 0f 16 b6 98 01 00 	movhpd 0x198(%rsi),%xmm6
    2668:	00 
    2669:	66 0f 16 be a0 01 00 	movhpd 0x1a0(%rsi),%xmm7
    2670:	00 
    2671:	66 0f 59 de          	mulpd  %xmm6,%xmm3
    2675:	66 0f 5c c3          	subpd  %xmm3,%xmm0
    2679:	66 0f 5c c7          	subpd  %xmm7,%xmm0
    267d:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
    2681:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
    2685:	66 0f 58 d6          	addpd  %xmm6,%xmm2
    2689:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
    268d:	66 0f 58 cf          	addpd  %xmm7,%xmm1
    2691:	66 0f 28 c2          	movapd %xmm2,%xmm0
    2695:	66 0f 58 c2          	addpd  %xmm2,%xmm0
    2699:	66 0f 5c c6          	subpd  %xmm6,%xmm0
    269d:	66 0f 58 c9          	addpd  %xmm1,%xmm1
    26a1:	66 0f 5c cf          	subpd  %xmm7,%xmm1
    26a5:	66 0f 28 d8          	movapd %xmm0,%xmm3
    26a9:	66 0f 54 dc          	andpd  %xmm4,%xmm3
    26ad:	66 0f c2 dd 02       	cmplepd %xmm5,%xmm3
    26b2:	66 0f 54 e1          	andpd  %xmm1,%xmm4
    26b6:	66 0f c2 e5 02       	cmplepd %xmm5,%xmm4
    26bb:	66 0f 54 e3          	andpd  %xmm3,%xmm4
    26bf:	66 0f 54 c4          	andpd  %xmm4,%xmm0
    26c3:	66 0f 54 cc          	andpd  %xmm4,%xmm1
    26c7:	66 0f 28 d8          	movapd %xmm0,%xmm3
    26cb:	66 0f 14 d9          	unpcklpd %xmm1,%xmm3
    26cf:	66 0f 11 9e 08 01 00 	movupd %xmm3,0x108(%rsi)
    26d6:	00 
    26d7:	66 0f 15 c1          	unpckhpd %xmm1,%xmm0
    26db:	66 0f 11 86 98 01 00 	movupd %xmm0,0x198(%rsi)
    26e2:	00 
    26e3:	66 0f 54 e2          	andpd  %xmm2,%xmm4
    26e7:	66 0f 28 c4          	movapd %xmm4,%xmm0
    26eb:	e9 0e fd ff ff       	jmp    23fe <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x23fe>
    26f0:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 26f7 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x26f7>
			26f3: IMAGE_REL_AMD64_REL32	anon.9f1d45c330808dcd7bf63d9e9409cf47.123
    26f7:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    26fd:	31 c9                	xor    %ecx,%ecx
    26ff:	e8 00 00 00 00       	call   2704 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2704>
			2700: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    2704:	0f 0b                	ud2
    2706:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 270d <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x270d>
			2709: IMAGE_REL_AMD64_REL32	anon.9f1d45c330808dcd7bf63d9e9409cf47.1
    270d:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    2713:	31 c9                	xor    %ecx,%ecx
    2715:	e8 00 00 00 00       	call   271a <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x271a>
			2716: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    271a:	0f 0b                	ud2
    271c:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 2723 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2723>
			271f: IMAGE_REL_AMD64_REL32	anon.9f1d45c330808dcd7bf63d9e9409cf47.7
    2723:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    2729:	31 c9                	xor    %ecx,%ecx
    272b:	e8 00 00 00 00       	call   2730 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2730>
			272c: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    2730:	0f 0b                	ud2
    2732:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 2739 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2739>
			2735: IMAGE_REL_AMD64_REL32	anon.9f1d45c330808dcd7bf63d9e9409cf47.4
    2739:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    273f:	31 c9                	xor    %ecx,%ecx
    2741:	e8 00 00 00 00       	call   2746 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2746>
			2742: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    2746:	0f 0b                	ud2
    2748:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 274f <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x274f>
			274b: IMAGE_REL_AMD64_REL32	anon.9f1d45c330808dcd7bf63d9e9409cf47.3
    274f:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    2755:	31 c9                	xor    %ecx,%ecx
    2757:	e8 00 00 00 00       	call   275c <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x275c>
			2758: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    275c:	0f 0b                	ud2
    275e:	48 89 f1             	mov    %rsi,%rcx
    2761:	e8 00 00 00 00       	call   2766 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2766>
			2762: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::apply_note_change
    2766:	e9 e7 d9 ff ff       	jmp    152 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x152>
    276b:	4c 89 f1             	mov    %r14,%rcx
    276e:	e8 00 00 00 00       	call   2773 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x2773>
			276f: IMAGE_REL_AMD64_REL32	<voice_pair_win_after::envelope::Envelope>::apply_note_change
    2773:	e9 10 da ff ff       	jmp    188 <<voice_pair_win_after::voice::Voice>::generate_pair_sample+0x188>

Disassembly of section .text:
