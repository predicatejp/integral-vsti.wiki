0000000000000000 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples>:
       0:	41 57                	push   %r15
       2:	41 56                	push   %r14
       4:	41 55                	push   %r13
       6:	41 54                	push   %r12
       8:	56                   	push   %rsi
       9:	57                   	push   %rdi
       a:	55                   	push   %rbp
       b:	53                   	push   %rbx
       c:	48 81 ec 98 05 00 00 	sub    $0x598,%rsp
      13:	66 44 0f 29 bc 24 80 	movapd %xmm15,0x580(%rsp)
      1a:	05 00 00 
      1d:	66 44 0f 29 b4 24 70 	movapd %xmm14,0x570(%rsp)
      24:	05 00 00 
      27:	66 44 0f 29 ac 24 60 	movapd %xmm13,0x560(%rsp)
      2e:	05 00 00 
      31:	66 44 0f 29 a4 24 50 	movapd %xmm12,0x550(%rsp)
      38:	05 00 00 
      3b:	66 44 0f 29 9c 24 40 	movapd %xmm11,0x540(%rsp)
      42:	05 00 00 
      45:	66 44 0f 29 94 24 30 	movapd %xmm10,0x530(%rsp)
      4c:	05 00 00 
      4f:	66 44 0f 29 8c 24 20 	movapd %xmm9,0x520(%rsp)
      56:	05 00 00 
      59:	66 44 0f 29 84 24 10 	movapd %xmm8,0x510(%rsp)
      60:	05 00 00 
      63:	66 0f 29 bc 24 00 05 	movapd %xmm7,0x500(%rsp)
      6a:	00 00 
      6c:	66 0f 29 b4 24 f0 04 	movapd %xmm6,0x4f0(%rsp)
      73:	00 00 
      75:	4c 89 c7             	mov    %r8,%rdi
      78:	48 89 cb             	mov    %rcx,%rbx
      7b:	66 48 0f 7e c8       	movq   %xmm1,%rax
      80:	4c 8b 84 24 08 06 00 	mov    0x608(%rsp),%r8
      87:	00 
      88:	4c 8b a4 24 00 06 00 	mov    0x600(%rsp),%r12
      8f:	00 
      90:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rcx
      97:	ff ff 7f 
      9a:	48 21 c1             	and    %rax,%rcx
      9d:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
      a4:	00 f0 ff 
      a7:	48 01 ca             	add    %rcx,%rdx
      aa:	48 c1 ea 35          	shr    $0x35,%rdx
      ae:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
      b4:	0f 93 c1             	setae  %cl
      b7:	48 85 c0             	test   %rax,%rax
      ba:	0f 98 c2             	sets   %dl
      bd:	08 ca                	or     %cl,%dl
      bf:	48 ff c8             	dec    %rax
      c2:	48 b9 fe ff ff ff ff 	movabs $0xffffffffffffe,%rcx
      c9:	ff 0f 00 
      cc:	48 39 c8             	cmp    %rcx,%rax
      cf:	0f 97 c0             	seta   %al
      d2:	84 d0                	test   %dl,%al
      d4:	0f 85 b8 00 00 00    	jne    192 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x192>
      da:	4d 85 c0             	test   %r8,%r8
      dd:	0f 84 2d 01 00 00    	je     210 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x210>
      e3:	4c 89 ce             	mov    %r9,%rsi
      e6:	66 44 0f 6f e1       	movdqa %xmm1,%xmm12
      eb:	4c 8d b3 a0 01 00 00 	lea    0x1a0(%rbx),%r14
      f2:	0f 10 07             	movups (%rdi),%xmm0
      f5:	0f 29 84 24 c0 01 00 	movaps %xmm0,0x1c0(%rsp)
      fc:	00 
      fd:	0f 10 47 10          	movups 0x10(%rdi),%xmm0
     101:	0f 29 84 24 b0 01 00 	movaps %xmm0,0x1b0(%rsp)
     108:	00 
     109:	0f 10 47 20          	movups 0x20(%rdi),%xmm0
     10d:	0f 29 84 24 a0 01 00 	movaps %xmm0,0x1a0(%rsp)
     114:	00 
     115:	0f 10 47 30          	movups 0x30(%rdi),%xmm0
     119:	0f 29 84 24 90 01 00 	movaps %xmm0,0x190(%rsp)
     120:	00 
     121:	41 0f 10 01          	movups (%r9),%xmm0
     125:	0f 29 84 24 50 01 00 	movaps %xmm0,0x150(%rsp)
     12c:	00 
     12d:	0f 10 47 40          	movups 0x40(%rdi),%xmm0
     131:	0f 29 84 24 80 01 00 	movaps %xmm0,0x180(%rsp)
     138:	00 
     139:	0f 10 47 50          	movups 0x50(%rdi),%xmm0
     13d:	0f 29 84 24 70 01 00 	movaps %xmm0,0x170(%rsp)
     144:	00 
     145:	66 0f 10 47 60       	movupd 0x60(%rdi),%xmm0
     14a:	66 0f 29 84 24 60 01 	movapd %xmm0,0x160(%rsp)
     151:	00 00 
     153:	66 45 0f 57 ff       	xorpd  %xmm15,%xmm15
     158:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
     15d:	f2 0f 10 3d 00 00 00 	movsd  0x0(%rip),%xmm7        # 165 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x165>
     164:	00 
			161: IMAGE_REL_AMD64_REL32	__real@3ff0000000000000
     165:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 16e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x16e>
     16c:	00 00 
			16a: IMAGE_REL_AMD64_REL32	__real@3ca0000000000000
     16e:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 177 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x177>
     175:	00 00 
			173: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
     177:	4c 89 8c 24 e8 00 00 	mov    %r9,0xe8(%rsp)
     17e:	00 
     17f:	48 89 bc 24 e0 00 00 	mov    %rdi,0xe0(%rsp)
     186:	00 
     187:	66 0f d6 4c 24 28    	movq   %xmm1,0x28(%rsp)
     18d:	e9 23 01 00 00       	jmp    2b5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2b5>
     192:	4d 85 c0             	test   %r8,%r8
     195:	74 79                	je     210 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x210>
     197:	49 c1 e0 04          	shl    $0x4,%r8
     19b:	49 8d 48 f0          	lea    -0x10(%r8),%rcx
     19f:	89 ca                	mov    %ecx,%edx
     1a1:	c1 ea 04             	shr    $0x4,%edx
     1a4:	ff c2                	inc    %edx
     1a6:	4c 89 e0             	mov    %r12,%rax
     1a9:	83 e2 07             	and    $0x7,%edx
     1ac:	74 20                	je     1ce <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1ce>
     1ae:	c1 e2 04             	shl    $0x4,%edx
     1b1:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     1b5:	4c 89 e0             	mov    %r12,%rax
     1b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
     1bf:	00 
     1c0:	66 0f 11 00          	movupd %xmm0,(%rax)
     1c4:	48 83 c0 10          	add    $0x10,%rax
     1c8:	48 83 c2 f0          	add    $0xfffffffffffffff0,%rdx
     1cc:	75 f2                	jne    1c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1c0>
     1ce:	48 83 f9 70          	cmp    $0x70,%rcx
     1d2:	72 3c                	jb     210 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x210>
     1d4:	4d 01 c4             	add    %r8,%r12
     1d7:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     1db:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
     1e0:	66 0f 11 00          	movupd %xmm0,(%rax)
     1e4:	66 0f 11 40 10       	movupd %xmm0,0x10(%rax)
     1e9:	66 0f 11 40 20       	movupd %xmm0,0x20(%rax)
     1ee:	66 0f 11 40 30       	movupd %xmm0,0x30(%rax)
     1f3:	66 0f 11 40 40       	movupd %xmm0,0x40(%rax)
     1f8:	66 0f 11 40 50       	movupd %xmm0,0x50(%rax)
     1fd:	66 0f 11 40 60       	movupd %xmm0,0x60(%rax)
     202:	66 0f 11 40 70       	movupd %xmm0,0x70(%rax)
     207:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
     20b:	4c 39 e0             	cmp    %r12,%rax
     20e:	75 d0                	jne    1e0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1e0>
     210:	0f 28 b4 24 f0 04 00 	movaps 0x4f0(%rsp),%xmm6
     217:	00 
     218:	0f 28 bc 24 00 05 00 	movaps 0x500(%rsp),%xmm7
     21f:	00 
     220:	44 0f 28 84 24 10 05 	movaps 0x510(%rsp),%xmm8
     227:	00 00 
     229:	44 0f 28 8c 24 20 05 	movaps 0x520(%rsp),%xmm9
     230:	00 00 
     232:	44 0f 28 94 24 30 05 	movaps 0x530(%rsp),%xmm10
     239:	00 00 
     23b:	44 0f 28 9c 24 40 05 	movaps 0x540(%rsp),%xmm11
     242:	00 00 
     244:	44 0f 28 a4 24 50 05 	movaps 0x550(%rsp),%xmm12
     24b:	00 00 
     24d:	44 0f 28 ac 24 60 05 	movaps 0x560(%rsp),%xmm13
     254:	00 00 
     256:	44 0f 28 b4 24 70 05 	movaps 0x570(%rsp),%xmm14
     25d:	00 00 
     25f:	44 0f 28 bc 24 80 05 	movaps 0x580(%rsp),%xmm15
     266:	00 00 
     268:	48 81 c4 98 05 00 00 	add    $0x598,%rsp
     26f:	5b                   	pop    %rbx
     270:	5d                   	pop    %rbp
     271:	5f                   	pop    %rdi
     272:	5e                   	pop    %rsi
     273:	41 5c                	pop    %r12
     275:	41 5d                	pop    %r13
     277:	41 5e                	pop    %r14
     279:	41 5f                	pop    %r15
     27b:	c3                   	ret
     27c:	0f 1f 40 00          	nopl   0x0(%rax)
     280:	48 8b b4 24 e8 00 00 	mov    0xe8(%rsp),%rsi
     287:	00 
     288:	48 8b bc 24 e0 00 00 	mov    0xe0(%rsp),%rdi
     28f:	00 
     290:	4c 8d b3 a0 01 00 00 	lea    0x1a0(%rbx),%r14
     297:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
     29c:	89 c8                	mov    %ecx,%eax
     29e:	c1 e0 04             	shl    $0x4,%eax
     2a1:	49 01 c4             	add    %rax,%r12
     2a4:	4c 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%r8
     2ab:	00 
     2ac:	49 29 c8             	sub    %rcx,%r8
     2af:	0f 84 5b ff ff ff    	je     210 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x210>
     2b5:	49 83 f8 20          	cmp    $0x20,%r8
     2b9:	41 bd 20 00 00 00    	mov    $0x20,%r13d
     2bf:	4c 89 84 24 d0 00 00 	mov    %r8,0xd0(%rsp)
     2c6:	00 
     2c7:	4d 0f 42 e8          	cmovb  %r8,%r13
     2cb:	48 89 74 24 20       	mov    %rsi,0x20(%rsp)
     2d0:	48 8d 8c 24 f0 01 00 	lea    0x1f0(%rsp),%rcx
     2d7:	00 
     2d8:	48 89 da             	mov    %rbx,%rdx
     2db:	66 41 0f 6f d4       	movdqa %xmm12,%xmm2
     2e0:	49 89 f9             	mov    %rdi,%r9
     2e3:	e8 00 00 00 00       	call   2e8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2e8>
			2e4: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::voice::Voice>::generate_sample
     2e8:	4c 89 6c 24 48       	mov    %r13,0x48(%rsp)
     2ed:	66 0f 10 84 24 f0 01 	movupd 0x1f0(%rsp),%xmm0
     2f4:	00 00 
     2f6:	66 41 0f 11 04 24    	movupd %xmm0,(%r12)
     2fc:	49 ff cd             	dec    %r13
     2ff:	74 96                	je     297 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x297>
     301:	4c 89 a4 24 f0 00 00 	mov    %r12,0xf0(%rsp)
     308:	00 
     309:	49 8d 44 24 10       	lea    0x10(%r12),%rax
     30e:	48 89 84 24 c8 00 00 	mov    %rax,0xc8(%rsp)
     315:	00 
     316:	66 44 0f 29 bc 24 e0 	movapd %xmm15,0x3e0(%rsp)
     31d:	03 00 00 
     320:	66 44 0f 29 bc 24 d0 	movapd %xmm15,0x3d0(%rsp)
     327:	03 00 00 
     32a:	66 44 0f 29 bc 24 c0 	movapd %xmm15,0x3c0(%rsp)
     331:	03 00 00 
     334:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0x3b0(%rsp)
     33b:	03 00 00 
     33e:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0x3a0(%rsp)
     345:	03 00 00 
     348:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x390(%rsp)
     34f:	03 00 00 
     352:	66 44 0f 29 bc 24 80 	movapd %xmm15,0x380(%rsp)
     359:	03 00 00 
     35c:	66 44 0f 29 bc 24 70 	movapd %xmm15,0x370(%rsp)
     363:	03 00 00 
     366:	66 44 0f 29 bc 24 60 	movapd %xmm15,0x360(%rsp)
     36d:	03 00 00 
     370:	66 44 0f 29 bc 24 50 	movapd %xmm15,0x350(%rsp)
     377:	03 00 00 
     37a:	66 44 0f 29 bc 24 40 	movapd %xmm15,0x340(%rsp)
     381:	03 00 00 
     384:	66 44 0f 29 bc 24 30 	movapd %xmm15,0x330(%rsp)
     38b:	03 00 00 
     38e:	66 44 0f 29 bc 24 20 	movapd %xmm15,0x320(%rsp)
     395:	03 00 00 
     398:	66 44 0f 29 bc 24 10 	movapd %xmm15,0x310(%rsp)
     39f:	03 00 00 
     3a2:	66 44 0f 29 bc 24 00 	movapd %xmm15,0x300(%rsp)
     3a9:	03 00 00 
     3ac:	66 44 0f 29 bc 24 f0 	movapd %xmm15,0x2f0(%rsp)
     3b3:	02 00 00 
     3b6:	66 44 0f 29 bc 24 e0 	movapd %xmm15,0x4e0(%rsp)
     3bd:	04 00 00 
     3c0:	66 44 0f 29 bc 24 d0 	movapd %xmm15,0x4d0(%rsp)
     3c7:	04 00 00 
     3ca:	66 44 0f 29 bc 24 c0 	movapd %xmm15,0x4c0(%rsp)
     3d1:	04 00 00 
     3d4:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0x4b0(%rsp)
     3db:	04 00 00 
     3de:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0x4a0(%rsp)
     3e5:	04 00 00 
     3e8:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x490(%rsp)
     3ef:	04 00 00 
     3f2:	66 44 0f 29 bc 24 80 	movapd %xmm15,0x480(%rsp)
     3f9:	04 00 00 
     3fc:	66 44 0f 29 bc 24 70 	movapd %xmm15,0x470(%rsp)
     403:	04 00 00 
     406:	66 44 0f 29 bc 24 60 	movapd %xmm15,0x460(%rsp)
     40d:	04 00 00 
     410:	66 44 0f 29 bc 24 50 	movapd %xmm15,0x450(%rsp)
     417:	04 00 00 
     41a:	66 44 0f 29 bc 24 40 	movapd %xmm15,0x440(%rsp)
     421:	04 00 00 
     424:	66 44 0f 29 bc 24 30 	movapd %xmm15,0x430(%rsp)
     42b:	04 00 00 
     42e:	66 44 0f 29 bc 24 20 	movapd %xmm15,0x420(%rsp)
     435:	04 00 00 
     438:	66 44 0f 29 bc 24 10 	movapd %xmm15,0x410(%rsp)
     43f:	04 00 00 
     442:	66 44 0f 29 bc 24 00 	movapd %xmm15,0x400(%rsp)
     449:	04 00 00 
     44c:	66 44 0f 29 bc 24 f0 	movapd %xmm15,0x3f0(%rsp)
     453:	03 00 00 
     456:	66 44 0f 29 bc 24 e0 	movapd %xmm15,0x2e0(%rsp)
     45d:	02 00 00 
     460:	66 44 0f 29 bc 24 d0 	movapd %xmm15,0x2d0(%rsp)
     467:	02 00 00 
     46a:	66 44 0f 29 bc 24 c0 	movapd %xmm15,0x2c0(%rsp)
     471:	02 00 00 
     474:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0x2b0(%rsp)
     47b:	02 00 00 
     47e:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0x2a0(%rsp)
     485:	02 00 00 
     488:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x290(%rsp)
     48f:	02 00 00 
     492:	66 44 0f 29 bc 24 80 	movapd %xmm15,0x280(%rsp)
     499:	02 00 00 
     49c:	66 44 0f 29 bc 24 70 	movapd %xmm15,0x270(%rsp)
     4a3:	02 00 00 
     4a6:	66 44 0f 29 bc 24 60 	movapd %xmm15,0x260(%rsp)
     4ad:	02 00 00 
     4b0:	66 44 0f 29 bc 24 50 	movapd %xmm15,0x250(%rsp)
     4b7:	02 00 00 
     4ba:	66 44 0f 29 bc 24 40 	movapd %xmm15,0x240(%rsp)
     4c1:	02 00 00 
     4c4:	66 44 0f 29 bc 24 30 	movapd %xmm15,0x230(%rsp)
     4cb:	02 00 00 
     4ce:	66 44 0f 29 bc 24 20 	movapd %xmm15,0x220(%rsp)
     4d5:	02 00 00 
     4d8:	66 44 0f 29 bc 24 10 	movapd %xmm15,0x210(%rsp)
     4df:	02 00 00 
     4e2:	66 44 0f 29 bc 24 00 	movapd %xmm15,0x200(%rsp)
     4e9:	02 00 00 
     4ec:	66 44 0f 29 bc 24 f0 	movapd %xmm15,0x1f0(%rsp)
     4f3:	01 00 00 
     4f6:	31 ff                	xor    %edi,%edi
     4f8:	45 31 d2             	xor    %r10d,%r10d
     4fb:	eb 35                	jmp    532 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x532>
     4fd:	0f 1f 00             	nopl   (%rax)
     500:	48 ff c8             	dec    %rax
     503:	48 89 83 00 02 00 00 	mov    %rax,0x200(%rbx)
     50a:	f2 0f 10 83 f8 01 00 	movsd  0x1f8(%rbx),%xmm0
     511:	00 
     512:	f2 0f 58 83 f0 01 00 	addsd  0x1f0(%rbx),%xmm0
     519:	00 
     51a:	f2 0f 11 83 f0 01 00 	movsd  %xmm0,0x1f0(%rbx)
     521:	00 
     522:	48 ff c7             	inc    %rdi
     525:	4e 8d 14 26          	lea    (%rsi,%r12,1),%r10
     529:	49 39 fd             	cmp    %rdi,%r13
     52c:	0f 84 8e 01 00 00    	je     6c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x6c0>
     532:	4c 89 d6             	mov    %r10,%rsi
     535:	48 83 3b 00          	cmpq   $0x0,(%rbx)
     539:	74 35                	je     570 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x570>
     53b:	80 7b 79 00          	cmpb   $0x0,0x79(%rbx)
     53f:	0f 85 51 01 00 00    	jne    696 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x696>
     545:	48 83 7b 60 00       	cmpq   $0x0,0x60(%rbx)
     54a:	75 08                	jne    554 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x554>
     54c:	48 89 d9             	mov    %rbx,%rcx
     54f:	e8 00 00 00 00       	call   554 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x554>
			550: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::refresh_value
     554:	f2 0f 10 43 50       	movsd  0x50(%rbx),%xmm0
     559:	48 83 ff 20          	cmp    $0x20,%rdi
     55d:	75 1f                	jne    57e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x57e>
     55f:	e9 a7 24 00 00       	jmp    2a0b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a0b>
     564:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
     56b:	00 00 00 00 00 
     570:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     574:	48 83 ff 20          	cmp    $0x20,%rdi
     578:	0f 84 8d 24 00 00    	je     2a0b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a0b>
     57e:	f2 0f 11 84 fc f0 02 	movsd  %xmm0,0x2f0(%rsp,%rdi,8)
     585:	00 00 
     587:	49 83 3e 00          	cmpq   $0x0,(%r14)
     58b:	74 33                	je     5c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x5c0>
     58d:	80 bb 19 02 00 00 00 	cmpb   $0x0,0x219(%rbx)
     594:	0f 85 18 01 00 00    	jne    6b2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x6b2>
     59a:	48 83 bb 00 02 00 00 	cmpq   $0x0,0x200(%rbx)
     5a1:	00 
     5a2:	75 08                	jne    5ac <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x5ac>
     5a4:	4c 89 f1             	mov    %r14,%rcx
     5a7:	e8 00 00 00 00       	call   5ac <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x5ac>
			5a8: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::refresh_value
     5ac:	f2 0f 10 83 f0 01 00 	movsd  0x1f0(%rbx),%xmm0
     5b3:	00 
     5b4:	eb 0e                	jmp    5c4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x5c4>
     5b6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
     5bd:	00 00 00 
     5c0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     5c4:	f2 0f 59 83 b0 0d 00 	mulsd  0xdb0(%rbx),%xmm0
     5cb:	00 
     5cc:	f2 0f 11 84 fc f0 03 	movsd  %xmm0,0x3f0(%rsp,%rdi,8)
     5d3:	00 00 
     5d5:	44 0f b6 63 78       	movzbl 0x78(%rbx),%r12d
     5da:	49 83 fc 01          	cmp    $0x1,%r12
     5de:	75 3c                	jne    61c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x61c>
     5e0:	48 83 3b 00          	cmpq   $0x0,(%rbx)
     5e4:	74 36                	je     61c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x61c>
     5e6:	48 8b 43 60          	mov    0x60(%rbx),%rax
     5ea:	48 8b 4b 70          	mov    0x70(%rbx),%rcx
     5ee:	48 ff c1             	inc    %rcx
     5f1:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
     5f8:	48 0f 44 ca          	cmove  %rdx,%rcx
     5fc:	48 89 4b 70          	mov    %rcx,0x70(%rbx)
     600:	48 83 f8 01          	cmp    $0x1,%rax
     604:	76 7a                	jbe    680 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x680>
     606:	48 ff c8             	dec    %rax
     609:	48 89 43 60          	mov    %rax,0x60(%rbx)
     60d:	f2 0f 10 43 58       	movsd  0x58(%rbx),%xmm0
     612:	f2 0f 58 43 50       	addsd  0x50(%rbx),%xmm0
     617:	f2 0f 11 43 50       	movsd  %xmm0,0x50(%rbx)
     61c:	80 bb 18 02 00 00 01 	cmpb   $0x1,0x218(%rbx)
     623:	0f 85 f9 fe ff ff    	jne    522 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x522>
     629:	48 83 bb a0 01 00 00 	cmpq   $0x0,0x1a0(%rbx)
     630:	00 
     631:	0f 84 eb fe ff ff    	je     522 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x522>
     637:	48 8b 83 00 02 00 00 	mov    0x200(%rbx),%rax
     63e:	48 8b 8b 10 02 00 00 	mov    0x210(%rbx),%rcx
     645:	48 ff c1             	inc    %rcx
     648:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
     64f:	48 0f 44 ca          	cmove  %rdx,%rcx
     653:	48 89 8b 10 02 00 00 	mov    %rcx,0x210(%rbx)
     65a:	48 83 f8 01          	cmp    $0x1,%rax
     65e:	0f 87 9c fe ff ff    	ja     500 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x500>
     664:	4c 89 f1             	mov    %r14,%rcx
     667:	e8 00 00 00 00       	call   66c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x66c>
			668: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::refresh_value
     66c:	e9 b1 fe ff ff       	jmp    522 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x522>
     671:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
     678:	0f 1f 84 00 00 00 00 
     67f:	00 
     680:	48 89 d9             	mov    %rbx,%rcx
     683:	e8 00 00 00 00       	call   688 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x688>
			684: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::refresh_value
     688:	80 bb 18 02 00 00 01 	cmpb   $0x1,0x218(%rbx)
     68f:	74 98                	je     629 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x629>
     691:	e9 8c fe ff ff       	jmp    522 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x522>
     696:	48 89 d9             	mov    %rbx,%rcx
     699:	e8 00 00 00 00       	call   69e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x69e>
			69a: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::apply_note_change
     69e:	f2 0f 10 43 50       	movsd  0x50(%rbx),%xmm0
     6a3:	48 83 ff 20          	cmp    $0x20,%rdi
     6a7:	0f 85 d1 fe ff ff    	jne    57e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x57e>
     6ad:	e9 59 23 00 00       	jmp    2a0b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a0b>
     6b2:	4c 89 f1             	mov    %r14,%rcx
     6b5:	e8 00 00 00 00       	call   6ba <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x6ba>
			6b6: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::envelope::Envelope>::apply_note_change
     6ba:	e9 ed fe ff ff       	jmp    5ac <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x5ac>
     6bf:	90                   	nop
     6c0:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
     6c5:	8d 48 ff             	lea    -0x1(%rax),%ecx
     6c8:	4c 8b 84 24 c8 00 00 	mov    0xc8(%rsp),%r8
     6cf:	00 
     6d0:	4c 89 c0             	mov    %r8,%rax
     6d3:	83 e1 07             	and    $0x7,%ecx
     6d6:	74 16                	je     6ee <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x6ee>
     6d8:	4c 89 c0             	mov    %r8,%rax
     6db:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
     6e0:	66 44 0f 11 38       	movupd %xmm15,(%rax)
     6e5:	48 83 c0 10          	add    $0x10,%rax
     6e9:	48 ff c9             	dec    %rcx
     6ec:	75 f2                	jne    6e0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x6e0>
     6ee:	48 b9 fe ff ff ff ff 	movabs $0xffffffffffffffe,%rcx
     6f5:	ff ff 0f 
     6f8:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
     6fd:	48 01 d1             	add    %rdx,%rcx
     700:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffffff,%rdx
     707:	ff ff 0f 
     70a:	48 21 d1             	and    %rdx,%rcx
     70d:	48 83 f9 07          	cmp    $0x7,%rcx
     711:	72 45                	jb     758 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x758>
     713:	4c 89 e9             	mov    %r13,%rcx
     716:	48 c1 e1 04          	shl    $0x4,%rcx
     71a:	4c 01 c1             	add    %r8,%rcx
     71d:	0f 1f 00             	nopl   (%rax)
     720:	66 44 0f 11 38       	movupd %xmm15,(%rax)
     725:	66 44 0f 11 78 10    	movupd %xmm15,0x10(%rax)
     72b:	66 44 0f 11 78 20    	movupd %xmm15,0x20(%rax)
     731:	66 44 0f 11 78 30    	movupd %xmm15,0x30(%rax)
     737:	66 44 0f 11 78 40    	movupd %xmm15,0x40(%rax)
     73d:	66 44 0f 11 78 50    	movupd %xmm15,0x50(%rax)
     743:	66 44 0f 11 78 60    	movupd %xmm15,0x60(%rax)
     749:	66 44 0f 11 78 70    	movupd %xmm15,0x70(%rax)
     74f:	48 83 e8 80          	sub    $0xffffffffffffff80,%rax
     753:	48 39 c8             	cmp    %rcx,%rax
     756:	75 c8                	jne    720 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x720>
     758:	44 89 e0             	mov    %r12d,%eax
     75b:	48 c7 84 24 38 01 00 	movq   $0x0,0x138(%rsp)
     762:	00 00 00 00 00 
     767:	66 0f 10 83 d0 0c 00 	movupd 0xcd0(%rbx),%xmm0
     76e:	00 
     76f:	66 0f 11 84 24 40 01 	movupd %xmm0,0x140(%rsp)
     776:	00 00 
     778:	49 01 f4             	add    %rsi,%r12
     77b:	0f b6 c0             	movzbl %al,%eax
     77e:	c1 e0 03             	shl    $0x3,%eax
     781:	48 8d 04 f0          	lea    (%rax,%rsi,8),%rax
     785:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
     78c:	00 
     78d:	b8 03 00 00 00       	mov    $0x3,%eax
     792:	eb 21                	jmp    7b5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7b5>
     794:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
     79b:	00 00 00 00 00 
     7a0:	4c 89 f0             	mov    %r14,%rax
     7a3:	4d 85 f6             	test   %r14,%r14
     7a6:	66 44 0f 28 1d 00 00 	movapd 0x0(%rip),%xmm11        # 7af <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7af>
     7ad:	00 00 
			7ab: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
     7af:	0f 84 db 19 00 00    	je     2190 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2190>
     7b5:	4c 8d 70 ff          	lea    -0x1(%rax),%r14
     7b9:	48 83 f8 03          	cmp    $0x3,%rax
     7bd:	75 11                	jne    7d0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7d0>
     7bf:	31 c9                	xor    %ecx,%ecx
     7c1:	eb 25                	jmp    7e8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7e8>
     7c3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
     7ca:	84 00 00 00 00 00 
     7d0:	f2 42 0f 10 84 f3 d0 	movsd  0xcd0(%rbx,%r14,8),%xmm0
     7d7:	0c 00 00 
     7da:	f2 41 0f c2 c1 04    	cmpneqsd %xmm9,%xmm0
     7e0:	66 48 0f 7e c1       	movq   %xmm0,%rcx
     7e5:	83 e1 01             	and    $0x1,%ecx
     7e8:	f2 44 0f 10 b4 c3 b0 	movsd  0xcb0(%rbx,%rax,8),%xmm14
     7ef:	0c 00 00 
     7f2:	4b 8d 04 b6          	lea    (%r14,%r14,4),%rax
     7f6:	48 8d 93 20 02 00 00 	lea    0x220(%rbx),%rdx
     7fd:	4c 8d 3c c2          	lea    (%rdx,%rax,8),%r15
     801:	41 88 4f 26          	mov    %cl,0x26(%r15)
     805:	41 c6 47 27 01       	movb   $0x1,0x27(%r15)
     80a:	66 45 0f 2e f1       	ucomisd %xmm9,%xmm14
     80f:	0f 85 8b 05 00 00    	jne    da0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xda0>
     815:	0f 8a 85 05 00 00    	jp     da0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xda0>
     81b:	f2 42 0f 10 84 f4 38 	movsd  0x138(%rsp,%r14,8),%xmm0
     822:	01 00 00 
     825:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
     82a:	0f 85 70 05 00 00    	jne    da0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xda0>
     830:	0f 8a 6a 05 00 00    	jp     da0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xda0>
     836:	49 83 fa 21          	cmp    $0x21,%r10
     83a:	0f 83 70 21 00 00    	jae    29b0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29b0>
     840:	4c 89 94 24 d8 00 00 	mov    %r10,0xd8(%rsp)
     847:	00 
     848:	4d 85 d2             	test   %r10,%r10
     84b:	0f 84 1f 19 00 00    	je     2170 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2170>
     851:	49 69 f6 58 03 00 00 	imul   $0x358,%r14,%rsi
     858:	48 8d 83 98 02 00 00 	lea    0x298(%rbx),%rax
     85f:	48 01 c6             	add    %rax,%rsi
     862:	31 ff                	xor    %edi,%edi
     864:	eb 2f                	jmp    895 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x895>
     866:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
     86d:	00 00 00 
     870:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
     877:	48 c7 84 3c f0 01 00 	movq   $0x0,0x1f0(%rsp,%rdi,1)
     87e:	00 00 00 00 00 
     883:	48 83 c7 08          	add    $0x8,%rdi
     887:	48 39 bc 24 f8 00 00 	cmp    %rdi,0xf8(%rsp)
     88e:	00 
     88f:	0f 84 db 18 00 00    	je     2170 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2170>
     895:	f2 0f 10 94 3c f0 01 	movsd  0x1f0(%rsp,%rdi,1),%xmm2
     89c:	00 00 
     89e:	f2 41 0f 11 57 10    	movsd  %xmm2,0x10(%r15)
     8a4:	41 80 7f 27 00       	cmpb   $0x0,0x27(%r15)
     8a9:	74 c5                	je     870 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x870>
     8ab:	41 0f b6 47 24       	movzbl 0x24(%r15),%eax
     8b0:	85 c0                	test   %eax,%eax
     8b2:	0f 84 17 01 00 00    	je     9cf <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9cf>
     8b8:	83 f8 04             	cmp    $0x4,%eax
     8bb:	0f 85 27 01 00 00    	jne    9e8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9e8>
     8c1:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
     8c8:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
     8cf:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0xb0(%rsp)
     8d6:	00 00 00 
     8d9:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0xa0(%rsp)
     8e0:	00 00 00 
     8e3:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x90(%rsp)
     8ea:	00 00 00 
     8ed:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
     8f4:	00 00 00 00 00 
     8f9:	48 83 fa 08          	cmp    $0x8,%rdx
     8fd:	0f 83 81 20 00 00    	jae    2984 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2984>
     903:	48 85 d2             	test   %rdx,%rdx
     906:	0f 84 9a 01 00 00    	je     aa6 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xaa6>
     90c:	48 8b 86 a8 02 00 00 	mov    0x2a8(%rsi),%rax
     913:	4c 8b 8e b0 02 00 00 	mov    0x2b0(%rsi),%r9
     91a:	4c 8b 96 c0 02 00 00 	mov    0x2c0(%rsi),%r10
     921:	4d 89 cb             	mov    %r9,%r11
     924:	49 c1 e3 11          	shl    $0x11,%r11
     928:	48 8b 8e b8 02 00 00 	mov    0x2b8(%rsi),%rcx
     92f:	48 31 c1             	xor    %rax,%rcx
     932:	49 89 c8             	mov    %rcx,%r8
     935:	4d 31 c8             	xor    %r9,%r8
     938:	4d 31 d1             	xor    %r10,%r9
     93b:	49 01 c2             	add    %rax,%r10
     93e:	4c 31 c8             	xor    %r9,%rax
     941:	4c 31 d9             	xor    %r11,%rcx
     944:	49 c1 c1 2d          	rol    $0x2d,%r9
     948:	49 c1 ea 0b          	shr    $0xb,%r10
     94c:	0f 57 c0             	xorps  %xmm0,%xmm0
     94f:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     954:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     959:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     95d:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # 965 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x965>
     964:	00 
			961: IMAGE_REL_AMD64_REL32	__real@bff0000000000000
     965:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     969:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
     970:	00 00 
     972:	48 83 fa 01          	cmp    $0x1,%rdx
     976:	0f 84 0e 01 00 00    	je     a8a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xa8a>
     97c:	4d 89 c3             	mov    %r8,%r11
     97f:	49 c1 e3 11          	shl    $0x11,%r11
     983:	48 31 c1             	xor    %rax,%rcx
     986:	49 89 ca             	mov    %rcx,%r10
     989:	4d 31 c2             	xor    %r8,%r10
     98c:	4d 31 c8             	xor    %r9,%r8
     98f:	49 01 c1             	add    %rax,%r9
     992:	4c 31 c0             	xor    %r8,%rax
     995:	4c 31 d9             	xor    %r11,%rcx
     998:	49 c1 e9 0b          	shr    $0xb,%r9
     99c:	0f 57 c0             	xorps  %xmm0,%xmm0
     99f:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     9a4:	4d 89 c1             	mov    %r8,%r9
     9a7:	49 c1 c1 2d          	rol    $0x2d,%r9
     9ab:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     9b0:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     9b4:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     9b8:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
     9bf:	00 00 
     9c1:	48 83 fa 02          	cmp    $0x2,%rdx
     9c5:	75 74                	jne    a3b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xa3b>
     9c7:	4d 89 d0             	mov    %r10,%r8
     9ca:	e9 bb 00 00 00       	jmp    a8a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xa8a>
     9cf:	41 80 7f 26 00       	cmpb   $0x0,0x26(%r15)
     9d4:	74 29                	je     9ff <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9ff>
     9d6:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
     9db:	48 89 f2             	mov    %rsi,%rdx
     9de:	e8 00 00 00 00       	call   9e3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9e3>
			9df: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::oscillator::Oscillator>::generate_antialiased_sample::<false>
     9e3:	e9 fb 00 00 00       	jmp    ae3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xae3>
     9e8:	45 0f b6 4f 26       	movzbl 0x26(%r15),%r9d
     9ed:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
     9f2:	48 89 f2             	mov    %rsi,%rdx
     9f5:	e8 00 00 00 00       	call   9fa <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9fa>
			9f6: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::oscillator::Oscillator>::generate_bandlimited_sample::<false>
     9fa:	e9 e4 00 00 00       	jmp    ae3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xae3>
     9ff:	48 8b 86 80 02 00 00 	mov    0x280(%rsi),%rax
     a06:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
     a0d:	66 44 0f 29 7c 24 70 	movapd %xmm15,0x70(%rsp)
     a14:	66 44 0f 29 7c 24 60 	movapd %xmm15,0x60(%rsp)
     a1b:	66 44 0f 29 7c 24 50 	movapd %xmm15,0x50(%rsp)
     a22:	48 c7 84 24 80 00 00 	movq   $0x0,0x80(%rsp)
     a29:	00 00 00 00 00 
     a2e:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
     a35:	00 
     a36:	e9 a8 00 00 00       	jmp    ae3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xae3>
     a3b:	4d 89 d3             	mov    %r10,%r11
     a3e:	49 c1 e3 11          	shl    $0x11,%r11
     a42:	48 31 c1             	xor    %rax,%rcx
     a45:	49 89 c8             	mov    %rcx,%r8
     a48:	4d 31 d0             	xor    %r10,%r8
     a4b:	4d 31 ca             	xor    %r9,%r10
     a4e:	49 01 c1             	add    %rax,%r9
     a51:	4c 31 d0             	xor    %r10,%rax
     a54:	4c 31 d9             	xor    %r11,%rcx
     a57:	49 c1 e9 0b          	shr    $0xb,%r9
     a5b:	0f 57 c0             	xorps  %xmm0,%xmm0
     a5e:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     a63:	4d 89 d1             	mov    %r10,%r9
     a66:	49 c1 c1 2d          	rol    $0x2d,%r9
     a6a:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     a6f:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     a73:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     a77:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
     a7e:	00 00 
     a80:	48 83 fa 03          	cmp    $0x3,%rdx
     a84:	0f 85 d3 01 00 00    	jne    c5d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xc5d>
     a8a:	48 89 86 a8 02 00 00 	mov    %rax,0x2a8(%rsi)
     a91:	4c 89 8e c0 02 00 00 	mov    %r9,0x2c0(%rsi)
     a98:	4c 89 86 b0 02 00 00 	mov    %r8,0x2b0(%rsi)
     a9f:	48 89 8e b8 02 00 00 	mov    %rcx,0x2b8(%rsi)
     aa6:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
     aad:	00 
     aae:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
     ab5:	00 
     ab6:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
     abd:	00 00 
     abf:	66 0f 6f 8c 24 a0 00 	movdqa 0xa0(%rsp),%xmm1
     ac6:	00 00 
     ac8:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
     acf:	00 00 
     ad1:	66 0f 29 54 24 70    	movapd %xmm2,0x70(%rsp)
     ad7:	66 0f 7f 4c 24 60    	movdqa %xmm1,0x60(%rsp)
     add:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
     ae3:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
     aea:	48 83 fa 08          	cmp    $0x8,%rdx
     aee:	0f 83 64 1e 00 00    	jae    2958 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2958>
     af4:	48 85 d2             	test   %rdx,%rdx
     af7:	0f 84 7a fd ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     afd:	f2 0f 10 86 d8 01 00 	movsd  0x1d8(%rsi),%xmm0
     b04:	00 
     b05:	f2 0f 58 86 18 03 00 	addsd  0x318(%rsi),%xmm0
     b0c:	00 
     b0d:	66 0f 28 cf          	movapd %xmm7,%xmm1
     b11:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     b16:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     b1a:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     b1e:	f2 0f 11 86 d8 01 00 	movsd  %xmm0,0x1d8(%rsi)
     b25:	00 
     b26:	48 83 fa 01          	cmp    $0x1,%rdx
     b2a:	0f 84 47 fd ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     b30:	f2 0f 10 86 e0 01 00 	movsd  0x1e0(%rsi),%xmm0
     b37:	00 
     b38:	f2 0f 58 86 20 03 00 	addsd  0x320(%rsi),%xmm0
     b3f:	00 
     b40:	66 0f 28 cf          	movapd %xmm7,%xmm1
     b44:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     b49:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     b4d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     b51:	f2 0f 11 86 e0 01 00 	movsd  %xmm0,0x1e0(%rsi)
     b58:	00 
     b59:	48 83 fa 02          	cmp    $0x2,%rdx
     b5d:	0f 84 14 fd ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     b63:	f2 0f 10 86 e8 01 00 	movsd  0x1e8(%rsi),%xmm0
     b6a:	00 
     b6b:	f2 0f 58 86 28 03 00 	addsd  0x328(%rsi),%xmm0
     b72:	00 
     b73:	66 0f 28 cf          	movapd %xmm7,%xmm1
     b77:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     b7c:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     b80:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     b84:	f2 0f 11 86 e8 01 00 	movsd  %xmm0,0x1e8(%rsi)
     b8b:	00 
     b8c:	48 83 fa 03          	cmp    $0x3,%rdx
     b90:	0f 84 e1 fc ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     b96:	f2 0f 10 86 f0 01 00 	movsd  0x1f0(%rsi),%xmm0
     b9d:	00 
     b9e:	f2 0f 58 86 30 03 00 	addsd  0x330(%rsi),%xmm0
     ba5:	00 
     ba6:	66 0f 28 cf          	movapd %xmm7,%xmm1
     baa:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     baf:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     bb3:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     bb7:	f2 0f 11 86 f0 01 00 	movsd  %xmm0,0x1f0(%rsi)
     bbe:	00 
     bbf:	48 83 fa 04          	cmp    $0x4,%rdx
     bc3:	0f 84 ae fc ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     bc9:	f2 0f 10 86 f8 01 00 	movsd  0x1f8(%rsi),%xmm0
     bd0:	00 
     bd1:	f2 0f 58 86 38 03 00 	addsd  0x338(%rsi),%xmm0
     bd8:	00 
     bd9:	66 0f 28 cf          	movapd %xmm7,%xmm1
     bdd:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     be2:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     be6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     bea:	f2 0f 11 86 f8 01 00 	movsd  %xmm0,0x1f8(%rsi)
     bf1:	00 
     bf2:	48 83 fa 05          	cmp    $0x5,%rdx
     bf6:	0f 84 7b fc ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     bfc:	f2 0f 10 86 00 02 00 	movsd  0x200(%rsi),%xmm0
     c03:	00 
     c04:	f2 0f 58 86 40 03 00 	addsd  0x340(%rsi),%xmm0
     c0b:	00 
     c0c:	66 0f 28 cf          	movapd %xmm7,%xmm1
     c10:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     c15:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     c19:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     c1d:	f2 0f 11 86 00 02 00 	movsd  %xmm0,0x200(%rsi)
     c24:	00 
     c25:	48 83 fa 06          	cmp    $0x6,%rdx
     c29:	0f 84 48 fc ff ff    	je     877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     c2f:	f2 0f 10 86 08 02 00 	movsd  0x208(%rsi),%xmm0
     c36:	00 
     c37:	f2 0f 58 86 48 03 00 	addsd  0x348(%rsi),%xmm0
     c3e:	00 
     c3f:	66 0f 28 cf          	movapd %xmm7,%xmm1
     c43:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
     c48:	66 0f 54 cf          	andpd  %xmm7,%xmm1
     c4c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
     c50:	f2 0f 11 86 08 02 00 	movsd  %xmm0,0x208(%rsi)
     c57:	00 
     c58:	e9 1a fc ff ff       	jmp    877 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x877>
     c5d:	4d 89 c3             	mov    %r8,%r11
     c60:	49 c1 e3 11          	shl    $0x11,%r11
     c64:	48 31 c1             	xor    %rax,%rcx
     c67:	49 89 ca             	mov    %rcx,%r10
     c6a:	4d 31 c2             	xor    %r8,%r10
     c6d:	4d 31 c8             	xor    %r9,%r8
     c70:	49 01 c1             	add    %rax,%r9
     c73:	4c 31 c0             	xor    %r8,%rax
     c76:	4c 31 d9             	xor    %r11,%rcx
     c79:	49 c1 e9 0b          	shr    $0xb,%r9
     c7d:	0f 57 c0             	xorps  %xmm0,%xmm0
     c80:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     c85:	4d 89 c1             	mov    %r8,%r9
     c88:	49 c1 c1 2d          	rol    $0x2d,%r9
     c8c:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     c91:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     c95:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     c99:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
     ca0:	00 00 
     ca2:	48 83 fa 04          	cmp    $0x4,%rdx
     ca6:	0f 84 1b fd ff ff    	je     9c7 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9c7>
     cac:	4d 89 d3             	mov    %r10,%r11
     caf:	49 c1 e3 11          	shl    $0x11,%r11
     cb3:	48 31 c1             	xor    %rax,%rcx
     cb6:	49 89 c8             	mov    %rcx,%r8
     cb9:	4d 31 d0             	xor    %r10,%r8
     cbc:	4d 31 ca             	xor    %r9,%r10
     cbf:	49 01 c1             	add    %rax,%r9
     cc2:	4c 31 d0             	xor    %r10,%rax
     cc5:	4c 31 d9             	xor    %r11,%rcx
     cc8:	49 c1 e9 0b          	shr    $0xb,%r9
     ccc:	0f 57 c0             	xorps  %xmm0,%xmm0
     ccf:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     cd4:	4d 89 d1             	mov    %r10,%r9
     cd7:	49 c1 c1 2d          	rol    $0x2d,%r9
     cdb:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     ce0:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     ce4:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     ce8:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
     cef:	00 00 
     cf1:	48 83 fa 05          	cmp    $0x5,%rdx
     cf5:	0f 84 8f fd ff ff    	je     a8a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xa8a>
     cfb:	4d 89 c3             	mov    %r8,%r11
     cfe:	49 c1 e3 11          	shl    $0x11,%r11
     d02:	48 31 c1             	xor    %rax,%rcx
     d05:	49 89 ca             	mov    %rcx,%r10
     d08:	4d 31 c2             	xor    %r8,%r10
     d0b:	4d 31 c8             	xor    %r9,%r8
     d0e:	49 01 c1             	add    %rax,%r9
     d11:	4c 31 c0             	xor    %r8,%rax
     d14:	4c 31 d9             	xor    %r11,%rcx
     d17:	49 c1 e9 0b          	shr    $0xb,%r9
     d1b:	0f 57 c0             	xorps  %xmm0,%xmm0
     d1e:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     d23:	4d 89 c1             	mov    %r8,%r9
     d26:	49 c1 c1 2d          	rol    $0x2d,%r9
     d2a:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     d2f:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     d33:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     d37:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
     d3e:	00 00 
     d40:	48 83 fa 06          	cmp    $0x6,%rdx
     d44:	0f 84 7d fc ff ff    	je     9c7 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x9c7>
     d4a:	4c 89 d2             	mov    %r10,%rdx
     d4d:	48 c1 e2 11          	shl    $0x11,%rdx
     d51:	48 31 c1             	xor    %rax,%rcx
     d54:	49 89 c8             	mov    %rcx,%r8
     d57:	4d 31 d0             	xor    %r10,%r8
     d5a:	4d 31 ca             	xor    %r9,%r10
     d5d:	49 01 c1             	add    %rax,%r9
     d60:	4c 31 d0             	xor    %r10,%rax
     d63:	48 31 d1             	xor    %rdx,%rcx
     d66:	49 c1 c2 2d          	rol    $0x2d,%r10
     d6a:	49 c1 e9 0b          	shr    $0xb,%r9
     d6e:	0f 57 c0             	xorps  %xmm0,%xmm0
     d71:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     d76:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     d7b:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     d7f:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     d83:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
     d8a:	00 00 
     d8c:	4d 89 d1             	mov    %r10,%r9
     d8f:	e9 f6 fc ff ff       	jmp    a8a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xa8a>
     d94:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
     d9b:	00 00 00 00 00 
     da0:	4c 89 94 24 d8 00 00 	mov    %r10,0xd8(%rsp)
     da7:	00 
     da8:	4d 85 d2             	test   %r10,%r10
     dab:	0f 84 bf 13 00 00    	je     2170 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2170>
     db1:	66 44 0f 28 9c 24 c0 	movapd 0x1c0(%rsp),%xmm11
     db8:	01 00 00 
     dbb:	66 0f 28 b4 24 b0 01 	movapd 0x1b0(%rsp),%xmm6
     dc2:	00 00 
     dc4:	0f 28 84 24 a0 01 00 	movaps 0x1a0(%rsp),%xmm0
     dcb:	00 
     dcc:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
     dd3:	00 
     dd4:	0f 28 84 24 90 01 00 	movaps 0x190(%rsp),%xmm0
     ddb:	00 
     ddc:	0f 29 84 24 10 01 00 	movaps %xmm0,0x110(%rsp)
     de3:	00 
     de4:	0f 28 84 24 80 01 00 	movaps 0x180(%rsp),%xmm0
     deb:	00 
     dec:	0f 29 84 24 00 01 00 	movaps %xmm0,0x100(%rsp)
     df3:	00 
     df4:	66 0f 28 8c 24 70 01 	movapd 0x170(%rsp),%xmm1
     dfb:	00 00 
     dfd:	66 0f 28 84 24 60 01 	movapd 0x160(%rsp),%xmm0
     e04:	00 00 
     e06:	4d 85 f6             	test   %r14,%r14
     e09:	74 31                	je     e3c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe3c>
     e0b:	66 0f 28 84 24 50 01 	movapd 0x150(%rsp),%xmm0
     e12:	00 00 
     e14:	66 44 0f 28 d8       	movapd %xmm0,%xmm11
     e19:	66 0f 28 f0          	movapd %xmm0,%xmm6
     e1d:	66 0f 29 84 24 20 01 	movapd %xmm0,0x120(%rsp)
     e24:	00 00 
     e26:	66 0f 29 84 24 10 01 	movapd %xmm0,0x110(%rsp)
     e2d:	00 00 
     e2f:	66 0f 29 84 24 00 01 	movapd %xmm0,0x100(%rsp)
     e36:	00 00 
     e38:	66 0f 28 c8          	movapd %xmm0,%xmm1
     e3c:	66 0f 29 84 24 d0 01 	movapd %xmm0,0x1d0(%rsp)
     e43:	00 00 
     e45:	66 0f 29 8c 24 e0 01 	movapd %xmm1,0x1e0(%rsp)
     e4c:	00 00 
     e4e:	49 69 f6 58 03 00 00 	imul   $0x358,%r14,%rsi
     e55:	48 8d 83 98 02 00 00 	lea    0x298(%rbx),%rax
     e5c:	48 01 c6             	add    %rax,%rsi
     e5f:	f2 45 0f 12 d6       	movddup %xmm14,%xmm10
     e64:	48 8b ac 24 c8 00 00 	mov    0xc8(%rsp),%rbp
     e6b:	00 
     e6c:	31 ff                	xor    %edi,%edi
     e6e:	eb 30                	jmp    ea0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xea0>
     e70:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
     e74:	4c 39 ef             	cmp    %r13,%rdi
     e77:	0f 83 7a 1b 00 00    	jae    29f7 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29f7>
     e7d:	66 41 0f 59 c2       	mulpd  %xmm10,%xmm0
     e82:	66 0f 10 4d 00       	movupd 0x0(%rbp),%xmm1
     e87:	66 0f 58 c8          	addpd  %xmm0,%xmm1
     e8b:	66 0f 11 4d 00       	movupd %xmm1,0x0(%rbp)
     e90:	48 ff c7             	inc    %rdi
     e93:	48 83 c5 10          	add    $0x10,%rbp
     e97:	49 39 fc             	cmp    %rdi,%r12
     e9a:	0f 84 d0 12 00 00    	je     2170 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2170>
     ea0:	48 83 ff 20          	cmp    $0x20,%rdi
     ea4:	0f 84 35 1b 00 00    	je     29df <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29df>
     eaa:	f2 0f 10 94 fc f0 01 	movsd  0x1f0(%rsp,%rdi,8),%xmm2
     eb1:	00 00 
     eb3:	f2 41 0f 11 57 10    	movsd  %xmm2,0x10(%r15)
     eb9:	41 80 7f 27 00       	cmpb   $0x0,0x27(%r15)
     ebe:	0f 84 2c 01 00 00    	je     ff0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xff0>
     ec4:	41 0f b6 47 24       	movzbl 0x24(%r15),%eax
     ec9:	85 c0                	test   %eax,%eax
     ecb:	0f 84 4a 01 00 00    	je     101b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x101b>
     ed1:	83 f8 04             	cmp    $0x4,%eax
     ed4:	0f 85 6b 01 00 00    	jne    1045 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1045>
     eda:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
     ee1:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
     ee8:	66 44 0f 29 bc 24 b0 	movapd %xmm15,0xb0(%rsp)
     eef:	00 00 00 
     ef2:	66 44 0f 29 bc 24 a0 	movapd %xmm15,0xa0(%rsp)
     ef9:	00 00 00 
     efc:	66 44 0f 29 bc 24 90 	movapd %xmm15,0x90(%rsp)
     f03:	00 00 00 
     f06:	48 c7 84 24 c0 00 00 	movq   $0x0,0xc0(%rsp)
     f0d:	00 00 00 00 00 
     f12:	48 83 fa 08          	cmp    $0x8,%rdx
     f16:	0f 83 68 1a 00 00    	jae    2984 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2984>
     f1c:	48 85 d2             	test   %rdx,%rdx
     f1f:	0f 84 99 06 00 00    	je     15be <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x15be>
     f25:	48 8b 86 a8 02 00 00 	mov    0x2a8(%rsi),%rax
     f2c:	4c 8b 8e b0 02 00 00 	mov    0x2b0(%rsi),%r9
     f33:	4c 8b 96 c0 02 00 00 	mov    0x2c0(%rsi),%r10
     f3a:	4d 89 cb             	mov    %r9,%r11
     f3d:	49 c1 e3 11          	shl    $0x11,%r11
     f41:	48 8b 8e b8 02 00 00 	mov    0x2b8(%rsi),%rcx
     f48:	48 31 c1             	xor    %rax,%rcx
     f4b:	49 89 c8             	mov    %rcx,%r8
     f4e:	4d 31 c8             	xor    %r9,%r8
     f51:	4d 31 d1             	xor    %r10,%r9
     f54:	49 01 c2             	add    %rax,%r10
     f57:	4c 31 c8             	xor    %r9,%rax
     f5a:	4c 31 d9             	xor    %r11,%rcx
     f5d:	49 c1 c1 2d          	rol    $0x2d,%r9
     f61:	49 c1 ea 0b          	shr    $0xb,%r10
     f65:	0f 57 c0             	xorps  %xmm0,%xmm0
     f68:	f2 49 0f 2a c2       	cvtsi2sd %r10,%xmm0
     f6d:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     f72:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     f76:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # f7e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xf7e>
     f7d:	00 
			f7a: IMAGE_REL_AMD64_REL32	__real@bff0000000000000
     f7e:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     f82:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
     f89:	00 00 
     f8b:	48 83 fa 01          	cmp    $0x1,%rdx
     f8f:	0f 84 0d 06 00 00    	je     15a2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x15a2>
     f95:	4d 89 c3             	mov    %r8,%r11
     f98:	49 c1 e3 11          	shl    $0x11,%r11
     f9c:	48 31 c1             	xor    %rax,%rcx
     f9f:	49 89 ca             	mov    %rcx,%r10
     fa2:	4d 31 c2             	xor    %r8,%r10
     fa5:	4d 31 c8             	xor    %r9,%r8
     fa8:	49 01 c1             	add    %rax,%r9
     fab:	4c 31 c0             	xor    %r8,%rax
     fae:	4c 31 d9             	xor    %r11,%rcx
     fb1:	49 c1 e9 0b          	shr    $0xb,%r9
     fb5:	0f 57 c0             	xorps  %xmm0,%xmm0
     fb8:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
     fbd:	4d 89 c1             	mov    %r8,%r9
     fc0:	49 c1 c1 2d          	rol    $0x2d,%r9
     fc4:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
     fc9:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
     fcd:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
     fd1:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
     fd8:	00 00 
     fda:	48 83 fa 02          	cmp    $0x2,%rdx
     fde:	0f 85 6f 05 00 00    	jne    1553 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1553>
     fe4:	4d 89 d0             	mov    %r10,%r8
     fe7:	e9 b6 05 00 00       	jmp    15a2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x15a2>
     fec:	0f 1f 40 00          	nopl   0x0(%rax)
     ff0:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
     ff7:	66 44 0f 29 bc 24 80 	movapd %xmm15,0x80(%rsp)
     ffe:	00 00 00 
    1001:	66 44 0f 29 7c 24 70 	movapd %xmm15,0x70(%rsp)
    1008:	66 44 0f 29 7c 24 60 	movapd %xmm15,0x60(%rsp)
    100f:	66 44 0f 29 7c 24 50 	movapd %xmm15,0x50(%rsp)
    1016:	e9 05 0b 00 00       	jmp    1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    101b:	41 80 7f 26 00       	cmpb   $0x0,0x26(%r15)
    1020:	74 49                	je     106b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x106b>
    1022:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
    1027:	48 89 f2             	mov    %rsi,%rdx
    102a:	e8 00 00 00 00       	call   102f <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x102f>
			102b: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::oscillator::Oscillator>::generate_antialiased_sample::<true>
    102f:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
    1036:	48 83 fa 08          	cmp    $0x8,%rdx
    103a:	0f 82 80 09 00 00    	jb     19c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x19c0>
    1040:	e9 13 19 00 00       	jmp    2958 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2958>
    1045:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
    104a:	48 89 f2             	mov    %rsi,%rdx
    104d:	4d 89 f8             	mov    %r15,%r8
    1050:	e8 00 00 00 00       	call   1055 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1055>
			1051: IMAGE_REL_AMD64_REL32	<mod_pipeline_windows::oscillator::Oscillator>::generate_bandlimited_sample::<true>
    1055:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
    105c:	48 83 fa 08          	cmp    $0x8,%rdx
    1060:	0f 82 5a 09 00 00    	jb     19c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x19c0>
    1066:	e9 ed 18 00 00       	jmp    2958 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2958>
    106b:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
    1072:	66 0f e6 c2          	cvttpd2dq %xmm2,%xmm0
    1076:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
    107a:	c6 86 50 03 00 00 00 	movb   $0x0,0x350(%rsi)
    1081:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
    1085:	66 41 0f 2e d1       	ucomisd %xmm9,%xmm2
    108a:	0f 85 fb 00 00 00    	jne    118b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x118b>
    1090:	0f 8a f5 00 00 00    	jp     118b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x118b>
    1096:	48 83 fa 08          	cmp    $0x8,%rdx
    109a:	f2 44 0f 10 0d 00 00 	movsd  0x0(%rip),%xmm9        # 10a3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x10a3>
    10a1:	00 00 
			109f: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    10a3:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 10ac <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x10ac>
    10aa:	00 00 
			10a8: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    10ac:	0f 83 e8 18 00 00    	jae    299a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x299a>
    10b2:	48 85 d2             	test   %rdx,%rdx
    10b5:	0f 84 75 04 00 00    	je     1530 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1530>
    10bb:	66 0f 29 74 24 30    	movapd %xmm6,0x30(%rsp)
    10c1:	f2 0f 10 86 d8 01 00 	movsd  0x1d8(%rsi),%xmm0
    10c8:	00 
    10c9:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
    10ce:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    10d2:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
    10d6:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
    10db:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
    10df:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
    10e4:	89 c1                	mov    %eax,%ecx
    10e6:	0f 57 d2             	xorps  %xmm2,%xmm2
    10e9:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    10ee:	89 c1                	mov    %eax,%ecx
    10f0:	83 e1 01             	and    $0x1,%ecx
    10f3:	0f 57 c9             	xorps  %xmm1,%xmm1
    10f6:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
    10fa:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
    10fe:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
    1102:	66 0f 28 2d 00 00 00 	movapd 0x0(%rip),%xmm5        # 110a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x110a>
    1109:	00 
			1106: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    110a:	66 0f 54 d5          	andpd  %xmm5,%xmm2
    110e:	f2 0f 10 35 00 00 00 	movsd  0x0(%rip),%xmm6        # 1116 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1116>
    1115:	00 
			1112: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1116:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    111a:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    111e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1124:	41 b8 ff 03 00 00    	mov    $0x3ff,%r8d
    112a:	41 0f 43 c8          	cmovae %r8d,%ecx
    112e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    1132:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 1139 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1139>
			1135: IMAGE_REL_AMD64_REL32	mod_pipeline_windows::oscillator::tables::SINE
    1139:	f2 41 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm0
    113f:	f2 41 0f 10 5c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm3
    1146:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
    114a:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    114e:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
    1152:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
    1156:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
    115a:	83 e0 02             	and    $0x2,%eax
    115d:	0f 57 db             	xorps  %xmm3,%xmm3
    1160:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
    1164:	66 0f 28 c7          	movapd %xmm7,%xmm0
    1168:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
    116c:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
    1170:	48 83 fa 01          	cmp    $0x1,%rdx
    1174:	0f 85 9f 04 00 00    	jne    1619 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1619>
    117a:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    117e:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    1182:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1186:	e9 c2 07 00 00       	jmp    194d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x194d>
    118b:	48 83 fa 08          	cmp    $0x8,%rdx
    118f:	f2 44 0f 10 0d 00 00 	movsd  0x0(%rip),%xmm9        # 1198 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1198>
    1196:	00 00 
			1194: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1198:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 11a1 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x11a1>
    119f:	00 00 
			119d: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    11a1:	0f 83 22 18 00 00    	jae    29c9 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29c9>
    11a7:	48 85 d2             	test   %rdx,%rdx
    11aa:	0f 84 80 03 00 00    	je     1530 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1530>
    11b0:	f2 0f 10 86 d8 01 00 	movsd  0x1d8(%rsi),%xmm0
    11b7:	00 
    11b8:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
    11bc:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    11c0:	66 0f 28 e0          	movapd %xmm0,%xmm4
    11c4:	f2 0f c2 e1 01       	cmpltsd %xmm1,%xmm4
    11c9:	66 0f 54 e7          	andpd  %xmm7,%xmm4
    11cd:	f2 0f 58 e0          	addsd  %xmm0,%xmm4
    11d1:	66 0f 28 df          	movapd %xmm7,%xmm3
    11d5:	f2 0f c2 d8 02       	cmplesd %xmm0,%xmm3
    11da:	66 0f 54 df          	andpd  %xmm7,%xmm3
    11de:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
    11e2:	f2 41 0f 59 e1       	mulsd  %xmm9,%xmm4
    11e7:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    11eb:	f2 0f 5f c4          	maxsd  %xmm4,%xmm0
    11ef:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
    11f4:	f2 0f 5d d8          	minsd  %xmm0,%xmm3
    11f8:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
    11fd:	89 c1                	mov    %eax,%ecx
    11ff:	0f 57 db             	xorps  %xmm3,%xmm3
    1202:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
    1207:	89 c1                	mov    %eax,%ecx
    1209:	83 e1 01             	and    $0x1,%ecx
    120c:	0f 57 c0             	xorps  %xmm0,%xmm0
    120f:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
    1213:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
    1217:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
    121b:	66 0f 28 05 00 00 00 	movapd 0x0(%rip),%xmm0        # 1223 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1223>
    1222:	00 
			121f: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1223:	66 0f 54 d8          	andpd  %xmm0,%xmm3
    1227:	f2 0f 10 05 00 00 00 	movsd  0x0(%rip),%xmm0        # 122f <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x122f>
    122e:	00 
			122b: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    122f:	f2 0f 59 d8          	mulsd  %xmm0,%xmm3
    1233:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
    1237:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    123d:	41 b8 ff 03 00 00    	mov    $0x3ff,%r8d
    1243:	41 0f 43 c8          	cmovae %r8d,%ecx
    1247:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 124e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x124e>
			124a: IMAGE_REL_AMD64_REL32	mod_pipeline_windows::oscillator::tables::SINE
    124e:	f2 41 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm0
    1254:	f2 41 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm4
    125b:	f2 0f 5c e0          	subsd  %xmm0,%xmm4
    125f:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    1263:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
    1267:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
    126b:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
    126f:	83 e0 02             	and    $0x2,%eax
    1272:	0f 57 e4             	xorps  %xmm4,%xmm4
    1275:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
    1279:	66 0f 28 c7          	movapd %xmm7,%xmm0
    127d:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
    1281:	f2 0f 59 c3          	mulsd  %xmm3,%xmm0
    1285:	48 83 fa 01          	cmp    $0x1,%rdx
    1289:	0f 84 a9 02 00 00    	je     1538 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1538>
    128f:	f2 0f 10 8e e0 01 00 	movsd  0x1e0(%rsi),%xmm1
    1296:	00 
    1297:	f2 0f 58 ca          	addsd  %xmm2,%xmm1
    129b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    129f:	66 0f 28 e9          	movapd %xmm1,%xmm5
    12a3:	f2 0f c2 eb 01       	cmpltsd %xmm3,%xmm5
    12a8:	66 0f 54 ef          	andpd  %xmm7,%xmm5
    12ac:	f2 0f 58 e9          	addsd  %xmm1,%xmm5
    12b0:	66 0f 28 e7          	movapd %xmm7,%xmm4
    12b4:	f2 0f c2 e1 02       	cmplesd %xmm1,%xmm4
    12b9:	66 0f 54 e7          	andpd  %xmm7,%xmm4
    12bd:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
    12c1:	f2 41 0f 59 e9       	mulsd  %xmm9,%xmm5
    12c6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    12ca:	f2 0f 5f cd          	maxsd  %xmm5,%xmm1
    12ce:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
    12d3:	f2 0f 5d e1          	minsd  %xmm1,%xmm4
    12d7:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
    12dc:	89 c1                	mov    %eax,%ecx
    12de:	0f 57 e4             	xorps  %xmm4,%xmm4
    12e1:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
    12e6:	89 c1                	mov    %eax,%ecx
    12e8:	83 e1 01             	and    $0x1,%ecx
    12eb:	0f 57 c9             	xorps  %xmm1,%xmm1
    12ee:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
    12f2:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
    12f6:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
    12fa:	66 0f 54 25 00 00 00 	andpd  0x0(%rip),%xmm4        # 1302 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1302>
    1301:	00 
			12fe: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1302:	f2 0f 59 25 00 00 00 	mulsd  0x0(%rip),%xmm4        # 130a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x130a>
    1309:	00 
			1306: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    130a:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
    130e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1314:	41 0f 43 c8          	cmovae %r8d,%ecx
    1318:	f2 41 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm1
    131e:	f2 41 0f 10 6c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm5
    1325:	f2 0f 5c e9          	subsd  %xmm1,%xmm5
    1329:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
    132e:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
    1333:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
    1337:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
    133b:	83 e0 02             	and    $0x2,%eax
    133e:	0f 57 ed             	xorps  %xmm5,%xmm5
    1341:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
    1345:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1349:	f2 0f 5c cd          	subsd  %xmm5,%xmm1
    134d:	f2 0f 59 cc          	mulsd  %xmm4,%xmm1
    1351:	48 83 fa 02          	cmp    $0x2,%rdx
    1355:	0f 84 e1 01 00 00    	je     153c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x153c>
    135b:	f2 0f 10 9e e8 01 00 	movsd  0x1e8(%rsi),%xmm3
    1362:	00 
    1363:	f2 0f 58 da          	addsd  %xmm2,%xmm3
    1367:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    136b:	66 44 0f 28 c3       	movapd %xmm3,%xmm8
    1370:	f2 44 0f c2 c4 01    	cmpltsd %xmm4,%xmm8
    1376:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
    137b:	f2 44 0f 58 c3       	addsd  %xmm3,%xmm8
    1380:	66 0f 28 ef          	movapd %xmm7,%xmm5
    1384:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
    1389:	66 0f 54 ef          	andpd  %xmm7,%xmm5
    138d:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
    1392:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
    1397:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    139b:	f2 41 0f 5f d8       	maxsd  %xmm8,%xmm3
    13a0:	f2 0f 10 2d 00 00 00 	movsd  0x0(%rip),%xmm5        # 13a8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x13a8>
    13a7:	00 
			13a4: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    13a8:	f2 0f 5d eb          	minsd  %xmm3,%xmm5
    13ac:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
    13b1:	89 c1                	mov    %eax,%ecx
    13b3:	0f 57 ed             	xorps  %xmm5,%xmm5
    13b6:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
    13bb:	89 c1                	mov    %eax,%ecx
    13bd:	83 e1 01             	and    $0x1,%ecx
    13c0:	0f 57 db             	xorps  %xmm3,%xmm3
    13c3:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
    13c7:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
    13cc:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
    13d0:	66 0f 54 2d 00 00 00 	andpd  0x0(%rip),%xmm5        # 13d8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x13d8>
    13d7:	00 
			13d4: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    13d8:	f2 0f 59 2d 00 00 00 	mulsd  0x0(%rip),%xmm5        # 13e0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x13e0>
    13df:	00 
			13dc: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    13e0:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
    13e4:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    13ea:	41 0f 43 c8          	cmovae %r8d,%ecx
    13ee:	f2 41 0f 10 1c c9    	movsd  (%r9,%rcx,8),%xmm3
    13f4:	f2 45 0f 10 44 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm8
    13fb:	f2 44 0f 5c c3       	subsd  %xmm3,%xmm8
    1400:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
    1405:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
    140a:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
    140f:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
    1413:	83 e0 02             	and    $0x2,%eax
    1416:	45 0f 57 c0          	xorps  %xmm8,%xmm8
    141a:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
    141f:	66 0f 28 df          	movapd %xmm7,%xmm3
    1423:	f2 41 0f 5c d8       	subsd  %xmm8,%xmm3
    1428:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
    142c:	48 83 fa 03          	cmp    $0x3,%rdx
    1430:	0f 84 0a 01 00 00    	je     1540 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1540>
    1436:	f2 0f 10 a6 f0 01 00 	movsd  0x1f0(%rsi),%xmm4
    143d:	00 
    143e:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
    1442:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1446:	66 44 0f 28 cc       	movapd %xmm4,%xmm9
    144b:	f2 44 0f c2 cd 01    	cmpltsd %xmm5,%xmm9
    1451:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
    1456:	f2 44 0f 58 cc       	addsd  %xmm4,%xmm9
    145b:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    1460:	f2 44 0f c2 c4 02    	cmplesd %xmm4,%xmm8
    1466:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
    146b:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
    1470:	f2 44 0f 59 0d 00 00 	mulsd  0x0(%rip),%xmm9        # 1479 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1479>
    1477:	00 00 
			1475: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1479:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    147d:	f2 41 0f 5f e1       	maxsd  %xmm9,%xmm4
    1482:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 148b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x148b>
    1489:	00 00 
			1487: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    148b:	f2 44 0f 5d c4       	minsd  %xmm4,%xmm8
    1490:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
    1495:	89 c1                	mov    %eax,%ecx
    1497:	45 0f 57 c0          	xorps  %xmm8,%xmm8
    149b:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
    14a0:	89 c1                	mov    %eax,%ecx
    14a2:	83 e1 01             	and    $0x1,%ecx
    14a5:	0f 57 e4             	xorps  %xmm4,%xmm4
    14a8:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    14ac:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
    14b1:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
    14b6:	66 44 0f 54 05 00 00 	andpd  0x0(%rip),%xmm8        # 14bf <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x14bf>
    14bd:	00 00 
			14bb: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    14bf:	f2 44 0f 59 05 00 00 	mulsd  0x0(%rip),%xmm8        # 14c8 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x14c8>
    14c6:	00 00 
			14c4: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    14c8:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
    14cd:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    14d3:	41 0f 43 c8          	cmovae %r8d,%ecx
    14d7:	f2 41 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm4
    14dd:	f2 45 0f 10 4c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm9
    14e4:	f2 44 0f 5c cc       	subsd  %xmm4,%xmm9
    14e9:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    14ee:	f2 45 0f 5c c5       	subsd  %xmm13,%xmm8
    14f3:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
    14f8:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
    14fd:	83 e0 02             	and    $0x2,%eax
    1500:	45 0f 57 c9          	xorps  %xmm9,%xmm9
    1504:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
    1509:	66 0f 28 e7          	movapd %xmm7,%xmm4
    150d:	f2 41 0f 5c e1       	subsd  %xmm9,%xmm4
    1512:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
    1517:	48 83 fa 04          	cmp    $0x4,%rdx
    151b:	0f 85 c5 07 00 00    	jne    1ce6 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1ce6>
    1521:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
    1526:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    152b:	e9 23 0c 00 00       	jmp    2153 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2153>
    1530:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
    1534:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
    1538:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    153c:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    1540:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1544:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
    1549:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    154e:	e9 0a 04 00 00       	jmp    195d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x195d>
    1553:	4d 89 d3             	mov    %r10,%r11
    1556:	49 c1 e3 11          	shl    $0x11,%r11
    155a:	48 31 c1             	xor    %rax,%rcx
    155d:	49 89 c8             	mov    %rcx,%r8
    1560:	4d 31 d0             	xor    %r10,%r8
    1563:	4d 31 ca             	xor    %r9,%r10
    1566:	49 01 c1             	add    %rax,%r9
    1569:	4c 31 d0             	xor    %r10,%rax
    156c:	4c 31 d9             	xor    %r11,%rcx
    156f:	49 c1 e9 0b          	shr    $0xb,%r9
    1573:	0f 57 c0             	xorps  %xmm0,%xmm0
    1576:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
    157b:	4d 89 d1             	mov    %r10,%r9
    157e:	49 c1 c1 2d          	rol    $0x2d,%r9
    1582:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
    1587:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
    158b:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
    158f:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
    1596:	00 00 
    1598:	48 83 fa 03          	cmp    $0x3,%rdx
    159c:	0f 85 23 01 00 00    	jne    16c5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x16c5>
    15a2:	48 89 86 a8 02 00 00 	mov    %rax,0x2a8(%rsi)
    15a9:	4c 89 8e c0 02 00 00 	mov    %r9,0x2c0(%rsi)
    15b0:	4c 89 86 b0 02 00 00 	mov    %r8,0x2b0(%rsi)
    15b7:	48 89 8e b8 02 00 00 	mov    %rcx,0x2b8(%rsi)
    15be:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
    15c5:	00 
    15c6:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
    15cd:	00 
    15ce:	66 0f 28 84 24 90 00 	movapd 0x90(%rsp),%xmm0
    15d5:	00 00 
    15d7:	66 0f 28 8c 24 a0 00 	movapd 0xa0(%rsp),%xmm1
    15de:	00 00 
    15e0:	66 0f 28 94 24 b0 00 	movapd 0xb0(%rsp),%xmm2
    15e7:	00 00 
    15e9:	66 0f 29 54 24 70    	movapd %xmm2,0x70(%rsp)
    15ef:	66 0f 29 4c 24 60    	movapd %xmm1,0x60(%rsp)
    15f5:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
    15fb:	48 89 94 24 88 00 00 	mov    %rdx,0x88(%rsp)
    1602:	00 
    1603:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
    160a:	48 83 fa 08          	cmp    $0x8,%rdx
    160e:	0f 82 ac 03 00 00    	jb     19c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x19c0>
    1614:	e9 3f 13 00 00       	jmp    2958 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2958>
    1619:	f2 0f 10 8e e0 01 00 	movsd  0x1e0(%rsi),%xmm1
    1620:	00 
    1621:	f2 41 0f 59 c9       	mulsd  %xmm9,%xmm1
    1626:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    162a:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
    162e:	66 41 0f 28 d8       	movapd %xmm8,%xmm3
    1633:	f2 0f 5d da          	minsd  %xmm2,%xmm3
    1637:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
    163c:	89 c1                	mov    %eax,%ecx
    163e:	0f 57 d2             	xorps  %xmm2,%xmm2
    1641:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    1646:	89 c1                	mov    %eax,%ecx
    1648:	83 e1 01             	and    $0x1,%ecx
    164b:	0f 57 db             	xorps  %xmm3,%xmm3
    164e:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
    1652:	f2 0f 5c d1          	subsd  %xmm1,%xmm2
    1656:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
    165a:	66 0f 54 d5          	andpd  %xmm5,%xmm2
    165e:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    1662:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    1666:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    166c:	41 0f 43 c8          	cmovae %r8d,%ecx
    1670:	66 0f 57 db          	xorpd  %xmm3,%xmm3
    1674:	f2 41 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm1
    167a:	f2 41 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm4
    1681:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
    1685:	0f 57 ed             	xorps  %xmm5,%xmm5
    1688:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    168c:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
    1690:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
    1694:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
    1698:	83 e0 02             	and    $0x2,%eax
    169b:	0f 57 e4             	xorps  %xmm4,%xmm4
    169e:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
    16a2:	66 0f 28 cf          	movapd %xmm7,%xmm1
    16a6:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
    16aa:	f2 0f 59 ca          	mulsd  %xmm2,%xmm1
    16ae:	48 83 fa 02          	cmp    $0x2,%rdx
    16b2:	0f 85 44 01 00 00    	jne    17fc <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x17fc>
    16b8:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    16bc:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    16c0:	e9 88 02 00 00       	jmp    194d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x194d>
    16c5:	4d 89 c3             	mov    %r8,%r11
    16c8:	49 c1 e3 11          	shl    $0x11,%r11
    16cc:	48 31 c1             	xor    %rax,%rcx
    16cf:	49 89 ca             	mov    %rcx,%r10
    16d2:	4d 31 c2             	xor    %r8,%r10
    16d5:	4d 31 c8             	xor    %r9,%r8
    16d8:	49 01 c1             	add    %rax,%r9
    16db:	4c 31 c0             	xor    %r8,%rax
    16de:	4c 31 d9             	xor    %r11,%rcx
    16e1:	49 c1 e9 0b          	shr    $0xb,%r9
    16e5:	0f 57 c0             	xorps  %xmm0,%xmm0
    16e8:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
    16ed:	4d 89 c1             	mov    %r8,%r9
    16f0:	49 c1 c1 2d          	rol    $0x2d,%r9
    16f4:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
    16f9:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
    16fd:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
    1701:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
    1708:	00 00 
    170a:	48 83 fa 04          	cmp    $0x4,%rdx
    170e:	0f 84 d0 f8 ff ff    	je     fe4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xfe4>
    1714:	4d 89 d3             	mov    %r10,%r11
    1717:	49 c1 e3 11          	shl    $0x11,%r11
    171b:	48 31 c1             	xor    %rax,%rcx
    171e:	49 89 c8             	mov    %rcx,%r8
    1721:	4d 31 d0             	xor    %r10,%r8
    1724:	4d 31 ca             	xor    %r9,%r10
    1727:	49 01 c1             	add    %rax,%r9
    172a:	4c 31 d0             	xor    %r10,%rax
    172d:	4c 31 d9             	xor    %r11,%rcx
    1730:	49 c1 e9 0b          	shr    $0xb,%r9
    1734:	0f 57 c0             	xorps  %xmm0,%xmm0
    1737:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
    173c:	4d 89 d1             	mov    %r10,%r9
    173f:	49 c1 c1 2d          	rol    $0x2d,%r9
    1743:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
    1748:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
    174c:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
    1750:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
    1757:	00 00 
    1759:	48 83 fa 05          	cmp    $0x5,%rdx
    175d:	0f 84 3f fe ff ff    	je     15a2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x15a2>
    1763:	4d 89 c3             	mov    %r8,%r11
    1766:	49 c1 e3 11          	shl    $0x11,%r11
    176a:	48 31 c1             	xor    %rax,%rcx
    176d:	49 89 ca             	mov    %rcx,%r10
    1770:	4d 31 c2             	xor    %r8,%r10
    1773:	4d 31 c8             	xor    %r9,%r8
    1776:	49 01 c1             	add    %rax,%r9
    1779:	4c 31 c0             	xor    %r8,%rax
    177c:	4c 31 d9             	xor    %r11,%rcx
    177f:	49 c1 e9 0b          	shr    $0xb,%r9
    1783:	0f 57 c0             	xorps  %xmm0,%xmm0
    1786:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
    178b:	4d 89 c1             	mov    %r8,%r9
    178e:	49 c1 c1 2d          	rol    $0x2d,%r9
    1792:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
    1797:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
    179b:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
    179f:	f2 0f 11 84 24 b8 00 	movsd  %xmm0,0xb8(%rsp)
    17a6:	00 00 
    17a8:	48 83 fa 06          	cmp    $0x6,%rdx
    17ac:	0f 84 32 f8 ff ff    	je     fe4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xfe4>
    17b2:	4d 89 d3             	mov    %r10,%r11
    17b5:	49 c1 e3 11          	shl    $0x11,%r11
    17b9:	48 31 c1             	xor    %rax,%rcx
    17bc:	49 89 c8             	mov    %rcx,%r8
    17bf:	4d 31 d0             	xor    %r10,%r8
    17c2:	4d 31 ca             	xor    %r9,%r10
    17c5:	49 01 c1             	add    %rax,%r9
    17c8:	4c 31 d0             	xor    %r10,%rax
    17cb:	4c 31 d9             	xor    %r11,%rcx
    17ce:	49 c1 c2 2d          	rol    $0x2d,%r10
    17d2:	49 c1 e9 0b          	shr    $0xb,%r9
    17d6:	0f 57 c0             	xorps  %xmm0,%xmm0
    17d9:	f2 49 0f 2a c1       	cvtsi2sd %r9,%xmm0
    17de:	f2 41 0f 59 c0       	mulsd  %xmm8,%xmm0
    17e3:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
    17e7:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
    17eb:	f2 0f 11 84 24 c0 00 	movsd  %xmm0,0xc0(%rsp)
    17f2:	00 00 
    17f4:	4d 89 d1             	mov    %r10,%r9
    17f7:	e9 a6 fd ff ff       	jmp    15a2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x15a2>
    17fc:	f2 0f 10 9e e8 01 00 	movsd  0x1e8(%rsi),%xmm3
    1803:	00 
    1804:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
    1809:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    180d:	f2 0f 5f d3          	maxsd  %xmm3,%xmm2
    1811:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
    1816:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
    181a:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
    181f:	89 c1                	mov    %eax,%ecx
    1821:	0f 57 d2             	xorps  %xmm2,%xmm2
    1824:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    1829:	89 c1                	mov    %eax,%ecx
    182b:	83 e1 01             	and    $0x1,%ecx
    182e:	0f 57 e4             	xorps  %xmm4,%xmm4
    1831:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
    1835:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
    1839:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
    183d:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 1845 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1845>
    1844:	00 
			1841: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1845:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    1849:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    184d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1853:	41 0f 43 c8          	cmovae %r8d,%ecx
    1857:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
    185b:	f2 41 0f 10 1c c9    	movsd  (%r9,%rcx,8),%xmm3
    1861:	f2 41 0f 10 6c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm5
    1868:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
    186c:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
    1871:	f2 41 0f 5c d0       	subsd  %xmm8,%xmm2
    1876:	f2 0f 59 d5          	mulsd  %xmm5,%xmm2
    187a:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
    187e:	83 e0 02             	and    $0x2,%eax
    1881:	0f 57 ed             	xorps  %xmm5,%xmm5
    1884:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
    1888:	66 0f 28 df          	movapd %xmm7,%xmm3
    188c:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
    1890:	f2 0f 59 da          	mulsd  %xmm2,%xmm3
    1894:	48 83 fa 03          	cmp    $0x3,%rdx
    1898:	75 09                	jne    18a3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x18a3>
    189a:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    189e:	e9 aa 00 00 00       	jmp    194d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x194d>
    18a3:	f2 0f 10 a6 f0 01 00 	movsd  0x1f0(%rsi),%xmm4
    18aa:	00 
    18ab:	f2 41 0f 59 e1       	mulsd  %xmm9,%xmm4
    18b0:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    18b4:	f2 0f 5f d4          	maxsd  %xmm4,%xmm2
    18b8:	f2 0f 10 2d 00 00 00 	movsd  0x0(%rip),%xmm5        # 18c0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x18c0>
    18bf:	00 
			18bc: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    18c0:	f2 0f 5d ea          	minsd  %xmm2,%xmm5
    18c4:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
    18c9:	89 c1                	mov    %eax,%ecx
    18cb:	0f 57 d2             	xorps  %xmm2,%xmm2
    18ce:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    18d3:	89 c1                	mov    %eax,%ecx
    18d5:	83 e1 01             	and    $0x1,%ecx
    18d8:	0f 57 ed             	xorps  %xmm5,%xmm5
    18db:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    18df:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
    18e3:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
    18e7:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 18ef <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x18ef>
    18ee:	00 
			18eb: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    18ef:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    18f3:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    18f7:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    18fd:	41 0f 43 c8          	cmovae %r8d,%ecx
    1901:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1905:	f2 41 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm4
    190b:	f2 45 0f 10 44 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm8
    1912:	f2 44 0f 5c c4       	subsd  %xmm4,%xmm8
    1917:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
    191c:	f2 41 0f 5c d1       	subsd  %xmm9,%xmm2
    1921:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
    1926:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
    192a:	83 e0 02             	and    $0x2,%eax
    192d:	45 0f 57 c0          	xorps  %xmm8,%xmm8
    1931:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
    1936:	66 0f 28 e7          	movapd %xmm7,%xmm4
    193a:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
    193f:	f2 0f 59 e2          	mulsd  %xmm2,%xmm4
    1943:	48 83 fa 04          	cmp    $0x4,%rdx
    1947:	0f 85 d5 02 00 00    	jne    1c22 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1c22>
    194d:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
    1952:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1957:	66 0f 28 74 24 30    	movapd 0x30(%rsp),%xmm6
    195d:	f2 0f 11 44 24 50    	movsd  %xmm0,0x50(%rsp)
    1963:	f2 0f 11 4c 24 58    	movsd  %xmm1,0x58(%rsp)
    1969:	f2 0f 11 5c 24 60    	movsd  %xmm3,0x60(%rsp)
    196f:	f2 0f 11 64 24 68    	movsd  %xmm4,0x68(%rsp)
    1975:	f2 0f 11 6c 24 70    	movsd  %xmm5,0x70(%rsp)
    197b:	f2 44 0f 11 44 24 78 	movsd  %xmm8,0x78(%rsp)
    1982:	f2 44 0f 11 8c 24 80 	movsd  %xmm9,0x80(%rsp)
    1989:	00 00 00 
    198c:	48 89 94 24 88 00 00 	mov    %rdx,0x88(%rsp)
    1993:	00 
    1994:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1999:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 19a2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x19a2>
    19a0:	00 00 
			199e: IMAGE_REL_AMD64_REL32	__real@3ca0000000000000
    19a2:	48 8b 96 80 02 00 00 	mov    0x280(%rsi),%rdx
    19a9:	48 83 fa 08          	cmp    $0x8,%rdx
    19ad:	0f 83 a5 0f 00 00    	jae    2958 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2958>
    19b3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
    19ba:	84 00 00 00 00 00 
    19c0:	48 85 d2             	test   %rdx,%rdx
    19c3:	0f 84 57 01 00 00    	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    19c9:	f2 0f 10 86 d8 01 00 	movsd  0x1d8(%rsi),%xmm0
    19d0:	00 
    19d1:	f2 0f 58 86 18 03 00 	addsd  0x318(%rsi),%xmm0
    19d8:	00 
    19d9:	66 0f 28 cf          	movapd %xmm7,%xmm1
    19dd:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    19e2:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    19e6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    19ea:	f2 0f 11 86 d8 01 00 	movsd  %xmm0,0x1d8(%rsi)
    19f1:	00 
    19f2:	48 83 fa 01          	cmp    $0x1,%rdx
    19f6:	0f 84 24 01 00 00    	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    19fc:	f2 0f 10 86 e0 01 00 	movsd  0x1e0(%rsi),%xmm0
    1a03:	00 
    1a04:	f2 0f 58 86 20 03 00 	addsd  0x320(%rsi),%xmm0
    1a0b:	00 
    1a0c:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1a10:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1a15:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1a19:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1a1d:	f2 0f 11 86 e0 01 00 	movsd  %xmm0,0x1e0(%rsi)
    1a24:	00 
    1a25:	48 83 fa 02          	cmp    $0x2,%rdx
    1a29:	0f 84 f1 00 00 00    	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    1a2f:	f2 0f 10 86 e8 01 00 	movsd  0x1e8(%rsi),%xmm0
    1a36:	00 
    1a37:	f2 0f 58 86 28 03 00 	addsd  0x328(%rsi),%xmm0
    1a3e:	00 
    1a3f:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1a43:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1a48:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1a4c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1a50:	f2 0f 11 86 e8 01 00 	movsd  %xmm0,0x1e8(%rsi)
    1a57:	00 
    1a58:	48 83 fa 03          	cmp    $0x3,%rdx
    1a5c:	0f 84 be 00 00 00    	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    1a62:	f2 0f 10 86 f0 01 00 	movsd  0x1f0(%rsi),%xmm0
    1a69:	00 
    1a6a:	f2 0f 58 86 30 03 00 	addsd  0x330(%rsi),%xmm0
    1a71:	00 
    1a72:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1a76:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1a7b:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1a7f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1a83:	f2 0f 11 86 f0 01 00 	movsd  %xmm0,0x1f0(%rsi)
    1a8a:	00 
    1a8b:	48 83 fa 04          	cmp    $0x4,%rdx
    1a8f:	0f 84 8b 00 00 00    	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    1a95:	f2 0f 10 86 f8 01 00 	movsd  0x1f8(%rsi),%xmm0
    1a9c:	00 
    1a9d:	f2 0f 58 86 38 03 00 	addsd  0x338(%rsi),%xmm0
    1aa4:	00 
    1aa5:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1aa9:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1aae:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1ab2:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1ab6:	f2 0f 11 86 f8 01 00 	movsd  %xmm0,0x1f8(%rsi)
    1abd:	00 
    1abe:	48 83 fa 05          	cmp    $0x5,%rdx
    1ac2:	74 5c                	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    1ac4:	f2 0f 10 86 00 02 00 	movsd  0x200(%rsi),%xmm0
    1acb:	00 
    1acc:	f2 0f 58 86 40 03 00 	addsd  0x340(%rsi),%xmm0
    1ad3:	00 
    1ad4:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1ad8:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1add:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1ae1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1ae5:	f2 0f 11 86 00 02 00 	movsd  %xmm0,0x200(%rsi)
    1aec:	00 
    1aed:	48 83 fa 06          	cmp    $0x6,%rdx
    1af1:	74 2d                	je     1b20 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b20>
    1af3:	f2 0f 10 86 08 02 00 	movsd  0x208(%rsi),%xmm0
    1afa:	00 
    1afb:	f2 0f 58 86 48 03 00 	addsd  0x348(%rsi),%xmm0
    1b02:	00 
    1b03:	66 0f 28 cf          	movapd %xmm7,%xmm1
    1b07:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
    1b0c:	66 0f 54 cf          	andpd  %xmm7,%xmm1
    1b10:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
    1b14:	f2 0f 11 86 08 02 00 	movsd  %xmm0,0x208(%rsi)
    1b1b:	00 
    1b1c:	0f 1f 40 00          	nopl   0x0(%rax)
    1b20:	66 45 0f 2e f1       	ucomisd %xmm9,%xmm14
    1b25:	f2 0f 10 44 24 50    	movsd  0x50(%rsp),%xmm0
    1b2b:	f2 42 0f 59 84 f4 38 	mulsd  0x138(%rsp,%r14,8),%xmm0
    1b32:	01 00 00 
    1b35:	f2 0f 11 84 fc f0 01 	movsd  %xmm0,0x1f0(%rsp,%rdi,8)
    1b3c:	00 00 
    1b3e:	75 06                	jne    1b46 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1b46>
    1b40:	0f 8b 4a f3 ff ff    	jnp    e90 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe90>
    1b46:	48 8b 94 24 88 00 00 	mov    0x88(%rsp),%rdx
    1b4d:	00 
    1b4e:	48 83 fa 08          	cmp    $0x8,%rdx
    1b52:	0f 83 16 0e 00 00    	jae    296e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x296e>
    1b58:	48 85 d2             	test   %rdx,%rdx
    1b5b:	0f 84 0f f3 ff ff    	je     e70 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe70>
    1b61:	f2 0f 12 44 24 50    	movddup 0x50(%rsp),%xmm0
    1b67:	66 41 0f 59 c3       	mulpd  %xmm11,%xmm0
    1b6c:	66 41 0f 58 c7       	addpd  %xmm15,%xmm0
    1b71:	48 83 fa 01          	cmp    $0x1,%rdx
    1b75:	0f 84 f9 f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1b7b:	f2 0f 12 4c 24 58    	movddup 0x58(%rsp),%xmm1
    1b81:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
    1b85:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1b89:	48 83 fa 02          	cmp    $0x2,%rdx
    1b8d:	0f 84 e1 f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1b93:	f2 0f 12 4c 24 60    	movddup 0x60(%rsp),%xmm1
    1b99:	66 0f 59 8c 24 20 01 	mulpd  0x120(%rsp),%xmm1
    1ba0:	00 00 
    1ba2:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1ba6:	48 83 fa 03          	cmp    $0x3,%rdx
    1baa:	0f 84 c4 f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1bb0:	f2 0f 12 4c 24 68    	movddup 0x68(%rsp),%xmm1
    1bb6:	66 0f 59 8c 24 10 01 	mulpd  0x110(%rsp),%xmm1
    1bbd:	00 00 
    1bbf:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1bc3:	48 83 fa 04          	cmp    $0x4,%rdx
    1bc7:	0f 84 a7 f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1bcd:	f2 0f 12 4c 24 70    	movddup 0x70(%rsp),%xmm1
    1bd3:	66 0f 59 8c 24 00 01 	mulpd  0x100(%rsp),%xmm1
    1bda:	00 00 
    1bdc:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1be0:	48 83 fa 05          	cmp    $0x5,%rdx
    1be4:	0f 84 8a f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1bea:	f2 0f 12 4c 24 78    	movddup 0x78(%rsp),%xmm1
    1bf0:	66 0f 59 8c 24 e0 01 	mulpd  0x1e0(%rsp),%xmm1
    1bf7:	00 00 
    1bf9:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1bfd:	48 83 fa 06          	cmp    $0x6,%rdx
    1c01:	0f 84 6d f2 ff ff    	je     e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1c07:	f2 0f 12 8c 24 80 00 	movddup 0x80(%rsp),%xmm1
    1c0e:	00 00 
    1c10:	66 0f 59 8c 24 d0 01 	mulpd  0x1d0(%rsp),%xmm1
    1c17:	00 00 
    1c19:	66 0f 58 c1          	addpd  %xmm1,%xmm0
    1c1d:	e9 52 f2 ff ff       	jmp    e74 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0xe74>
    1c22:	f2 0f 10 ae f8 01 00 	movsd  0x1f8(%rsi),%xmm5
    1c29:	00 
    1c2a:	f2 0f 59 2d 00 00 00 	mulsd  0x0(%rip),%xmm5        # 1c32 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1c32>
    1c31:	00 
			1c2e: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1c32:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    1c36:	f2 0f 5f d5          	maxsd  %xmm5,%xmm2
    1c3a:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 1c43 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1c43>
    1c41:	00 00 
			1c3f: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1c43:	f2 44 0f 5d c2       	minsd  %xmm2,%xmm8
    1c48:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
    1c4d:	89 c1                	mov    %eax,%ecx
    1c4f:	0f 57 d2             	xorps  %xmm2,%xmm2
    1c52:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    1c57:	89 c1                	mov    %eax,%ecx
    1c59:	83 e1 01             	and    $0x1,%ecx
    1c5c:	45 0f 57 c0          	xorps  %xmm8,%xmm8
    1c60:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
    1c65:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
    1c69:	f2 41 0f 58 d0       	addsd  %xmm8,%xmm2
    1c6e:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 1c76 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1c76>
    1c75:	00 
			1c72: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1c76:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    1c7a:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    1c7e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1c84:	41 0f 43 c8          	cmovae %r8d,%ecx
    1c88:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
    1c8d:	f2 41 0f 10 2c c9    	movsd  (%r9,%rcx,8),%xmm5
    1c93:	f2 45 0f 10 4c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm9
    1c9a:	f2 44 0f 5c cd       	subsd  %xmm5,%xmm9
    1c9f:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1ca4:	f2 41 0f 5c d4       	subsd  %xmm12,%xmm2
    1ca9:	f2 41 0f 59 d1       	mulsd  %xmm9,%xmm2
    1cae:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
    1cb2:	83 e0 02             	and    $0x2,%eax
    1cb5:	45 0f 57 c9          	xorps  %xmm9,%xmm9
    1cb9:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
    1cbe:	66 0f 28 ef          	movapd %xmm7,%xmm5
    1cc2:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
    1cc7:	f2 0f 59 ea          	mulsd  %xmm2,%xmm5
    1ccb:	48 83 fa 05          	cmp    $0x5,%rdx
    1ccf:	0f 85 19 01 00 00    	jne    1dee <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1dee>
    1cd5:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1cda:	f3 44 0f 7e 64 24 28 	movq   0x28(%rsp),%xmm12
    1ce1:	e9 71 fc ff ff       	jmp    1957 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1957>
    1ce6:	f2 0f 10 ae f8 01 00 	movsd  0x1f8(%rsi),%xmm5
    1ced:	00 
    1cee:	f2 0f 58 ea          	addsd  %xmm2,%xmm5
    1cf2:	66 45 0f 57 c0       	xorpd  %xmm8,%xmm8
    1cf7:	66 44 0f 28 ed       	movapd %xmm5,%xmm13
    1cfc:	f2 45 0f c2 e8 01    	cmpltsd %xmm8,%xmm13
    1d02:	66 44 0f 54 ef       	andpd  %xmm7,%xmm13
    1d07:	f2 44 0f 58 ed       	addsd  %xmm5,%xmm13
    1d0c:	66 44 0f 28 cf       	movapd %xmm7,%xmm9
    1d11:	f2 44 0f c2 cd 02    	cmplesd %xmm5,%xmm9
    1d17:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
    1d1c:	f2 45 0f 5c e9       	subsd  %xmm9,%xmm13
    1d21:	f2 44 0f 59 2d 00 00 	mulsd  0x0(%rip),%xmm13        # 1d2a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1d2a>
    1d28:	00 00 
			1d26: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1d2a:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
    1d2e:	f2 41 0f 5f ed       	maxsd  %xmm13,%xmm5
    1d33:	f2 44 0f 10 0d 00 00 	movsd  0x0(%rip),%xmm9        # 1d3c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1d3c>
    1d3a:	00 00 
			1d38: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1d3c:	f2 44 0f 5d cd       	minsd  %xmm5,%xmm9
    1d41:	f2 49 0f 2c c1       	cvttsd2si %xmm9,%rax
    1d46:	89 c1                	mov    %eax,%ecx
    1d48:	45 0f 57 c9          	xorps  %xmm9,%xmm9
    1d4c:	f2 4c 0f 2a c9       	cvtsi2sd %rcx,%xmm9
    1d51:	89 c1                	mov    %eax,%ecx
    1d53:	83 e1 01             	and    $0x1,%ecx
    1d56:	0f 57 ed             	xorps  %xmm5,%xmm5
    1d59:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    1d5d:	f2 45 0f 5c cd       	subsd  %xmm13,%xmm9
    1d62:	f2 44 0f 58 cd       	addsd  %xmm5,%xmm9
    1d67:	66 44 0f 54 0d 00 00 	andpd  0x0(%rip),%xmm9        # 1d70 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1d70>
    1d6e:	00 00 
			1d6c: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1d70:	f2 44 0f 59 0d 00 00 	mulsd  0x0(%rip),%xmm9        # 1d79 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1d79>
    1d77:	00 00 
			1d75: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    1d79:	f2 41 0f 2c c9       	cvttsd2si %xmm9,%ecx
    1d7e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1d84:	41 0f 43 c8          	cmovae %r8d,%ecx
    1d88:	f2 45 0f 10 24 c9    	movsd  (%r9,%rcx,8),%xmm12
    1d8e:	f2 45 0f 10 6c c9 08 	movsd  0x8(%r9,%rcx,8),%xmm13
    1d95:	f2 45 0f 5c ec       	subsd  %xmm12,%xmm13
    1d9a:	0f 57 ed             	xorps  %xmm5,%xmm5
    1d9d:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
    1da1:	f2 44 0f 5c cd       	subsd  %xmm5,%xmm9
    1da6:	f2 45 0f 59 cd       	mulsd  %xmm13,%xmm9
    1dab:	f2 45 0f 58 cc       	addsd  %xmm12,%xmm9
    1db0:	83 e0 02             	and    $0x2,%eax
    1db3:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    1db7:	f2 44 0f 2a e8       	cvtsi2sd %eax,%xmm13
    1dbc:	66 0f 28 ef          	movapd %xmm7,%xmm5
    1dc0:	f2 41 0f 5c ed       	subsd  %xmm13,%xmm5
    1dc5:	f2 41 0f 59 e9       	mulsd  %xmm9,%xmm5
    1dca:	48 83 fa 05          	cmp    $0x5,%rdx
    1dce:	0f 85 98 01 00 00    	jne    1f6c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1f6c>
    1dd4:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1dd9:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 1de2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1de2>
    1de0:	00 00 
			1dde: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    1de2:	f3 44 0f 7e 64 24 28 	movq   0x28(%rsp),%xmm12
    1de9:	e9 6f fb ff ff       	jmp    195d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x195d>
    1dee:	f2 44 0f 10 86 00 02 	movsd  0x200(%rsi),%xmm8
    1df5:	00 00 
    1df7:	f2 44 0f 59 05 00 00 	mulsd  0x0(%rip),%xmm8        # 1e00 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1e00>
    1dfe:	00 00 
			1dfc: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1e00:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    1e04:	f2 41 0f 5f d0       	maxsd  %xmm8,%xmm2
    1e09:	f2 44 0f 10 0d 00 00 	movsd  0x0(%rip),%xmm9        # 1e12 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1e12>
    1e10:	00 00 
			1e0e: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1e12:	f2 44 0f 5d ca       	minsd  %xmm2,%xmm9
    1e17:	f2 49 0f 2c c1       	cvttsd2si %xmm9,%rax
    1e1c:	89 c1                	mov    %eax,%ecx
    1e1e:	0f 57 d2             	xorps  %xmm2,%xmm2
    1e21:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    1e26:	89 c1                	mov    %eax,%ecx
    1e28:	83 e1 01             	and    $0x1,%ecx
    1e2b:	45 0f 57 c9          	xorps  %xmm9,%xmm9
    1e2f:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
    1e34:	f2 41 0f 5c d0       	subsd  %xmm8,%xmm2
    1e39:	f2 41 0f 58 d1       	addsd  %xmm9,%xmm2
    1e3e:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 1e46 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1e46>
    1e45:	00 
			1e42: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1e46:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    1e4a:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    1e4e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1e54:	41 0f 43 c8          	cmovae %r8d,%ecx
    1e58:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1e5d:	f2 45 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm8
    1e63:	f2 45 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm12
    1e6a:	f2 45 0f 5c e0       	subsd  %xmm8,%xmm12
    1e6f:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    1e74:	f2 41 0f 5c d5       	subsd  %xmm13,%xmm2
    1e79:	f2 41 0f 59 d4       	mulsd  %xmm12,%xmm2
    1e7e:	f2 41 0f 58 d0       	addsd  %xmm8,%xmm2
    1e83:	83 e0 02             	and    $0x2,%eax
    1e86:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1e8a:	f2 44 0f 2a e0       	cvtsi2sd %eax,%xmm12
    1e8f:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    1e94:	f2 45 0f 5c c4       	subsd  %xmm12,%xmm8
    1e99:	f2 44 0f 59 c2       	mulsd  %xmm2,%xmm8
    1e9e:	48 83 fa 06          	cmp    $0x6,%rdx
    1ea2:	0f 84 af 00 00 00    	je     1f57 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1f57>
    1ea8:	f2 44 0f 10 8e 08 02 	movsd  0x208(%rsi),%xmm9
    1eaf:	00 00 
    1eb1:	f2 44 0f 59 0d 00 00 	mulsd  0x0(%rip),%xmm9        # 1eba <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1eba>
    1eb8:	00 00 
			1eb6: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1eba:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    1ebe:	f2 41 0f 5f d1       	maxsd  %xmm9,%xmm2
    1ec3:	f2 44 0f 10 25 00 00 	movsd  0x0(%rip),%xmm12        # 1ecc <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1ecc>
    1eca:	00 00 
			1ec8: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1ecc:	f2 44 0f 5d e2       	minsd  %xmm2,%xmm12
    1ed1:	f2 49 0f 2c c4       	cvttsd2si %xmm12,%rax
    1ed6:	89 c1                	mov    %eax,%ecx
    1ed8:	0f 57 d2             	xorps  %xmm2,%xmm2
    1edb:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    1ee0:	89 c1                	mov    %eax,%ecx
    1ee2:	83 e1 01             	and    $0x1,%ecx
    1ee5:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1ee9:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1eee:	f2 41 0f 5c d1       	subsd  %xmm9,%xmm2
    1ef3:	f2 41 0f 58 d4       	addsd  %xmm12,%xmm2
    1ef8:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 1f00 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1f00>
    1eff:	00 
			1efc: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1f00:	f2 0f 59 d6          	mulsd  %xmm6,%xmm2
    1f04:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    1f08:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    1f0e:	41 0f 43 c8          	cmovae %r8d,%ecx
    1f12:	f2 45 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm9
    1f18:	f2 45 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm12
    1f1f:	f2 45 0f 5c e1       	subsd  %xmm9,%xmm12
    1f24:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    1f28:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    1f2d:	f2 41 0f 5c d5       	subsd  %xmm13,%xmm2
    1f32:	f2 41 0f 59 d4       	mulsd  %xmm12,%xmm2
    1f37:	83 e0 02             	and    $0x2,%eax
    1f3a:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1f3e:	f2 44 0f 2a e0       	cvtsi2sd %eax,%xmm12
    1f43:	f2 41 0f 58 d1       	addsd  %xmm9,%xmm2
    1f48:	66 44 0f 28 cf       	movapd %xmm7,%xmm9
    1f4d:	f2 45 0f 5c cc       	subsd  %xmm12,%xmm9
    1f52:	f2 44 0f 59 ca       	mulsd  %xmm2,%xmm9
    1f57:	f3 44 0f 7e 64 24 28 	movq   0x28(%rsp),%xmm12
    1f5e:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 1f67 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1f67>
    1f65:	00 00 
			1f63: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    1f67:	e9 eb f9 ff ff       	jmp    1957 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1957>
    1f6c:	f2 44 0f 10 ae 00 02 	movsd  0x200(%rsi),%xmm13
    1f73:	00 00 
    1f75:	f2 44 0f 58 ea       	addsd  %xmm2,%xmm13
    1f7a:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    1f7f:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
    1f84:	f2 45 0f c2 c1 01    	cmpltsd %xmm9,%xmm8
    1f8a:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
    1f8f:	f2 45 0f 58 c5       	addsd  %xmm13,%xmm8
    1f94:	66 44 0f 28 e7       	movapd %xmm7,%xmm12
    1f99:	f2 45 0f c2 e5 02    	cmplesd %xmm13,%xmm12
    1f9f:	66 44 0f 54 e7       	andpd  %xmm7,%xmm12
    1fa4:	f2 45 0f 5c c4       	subsd  %xmm12,%xmm8
    1fa9:	f2 44 0f 59 05 00 00 	mulsd  0x0(%rip),%xmm8        # 1fb2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1fb2>
    1fb0:	00 00 
			1fae: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    1fb2:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
    1fb7:	f2 45 0f 5f e0       	maxsd  %xmm8,%xmm12
    1fbc:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 1fc5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1fc5>
    1fc3:	00 00 
			1fc1: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    1fc5:	f2 45 0f 5d ec       	minsd  %xmm12,%xmm13
    1fca:	f2 49 0f 2c c5       	cvttsd2si %xmm13,%rax
    1fcf:	89 c1                	mov    %eax,%ecx
    1fd1:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    1fd5:	f2 4c 0f 2a e9       	cvtsi2sd %rcx,%xmm13
    1fda:	89 c1                	mov    %eax,%ecx
    1fdc:	83 e1 01             	and    $0x1,%ecx
    1fdf:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    1fe3:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    1fe8:	f2 45 0f 5c e8       	subsd  %xmm8,%xmm13
    1fed:	f2 45 0f 58 ec       	addsd  %xmm12,%xmm13
    1ff2:	66 44 0f 54 2d 00 00 	andpd  0x0(%rip),%xmm13        # 1ffb <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x1ffb>
    1ff9:	00 00 
			1ff7: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    1ffb:	f2 44 0f 59 2d 00 00 	mulsd  0x0(%rip),%xmm13        # 2004 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2004>
    2002:	00 00 
			2000: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    2004:	f2 41 0f 2c cd       	cvttsd2si %xmm13,%ecx
    2009:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    200f:	41 0f 43 c8          	cmovae %r8d,%ecx
    2013:	f2 45 0f 10 04 c9    	movsd  (%r9,%rcx,8),%xmm8
    2019:	f2 44 0f 11 44 24 30 	movsd  %xmm8,0x30(%rsp)
    2020:	f2 45 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm12
    2027:	f2 45 0f 5c e0       	subsd  %xmm8,%xmm12
    202c:	45 0f 57 c0          	xorps  %xmm8,%xmm8
    2030:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
    2035:	f2 45 0f 5c e8       	subsd  %xmm8,%xmm13
    203a:	f2 45 0f 59 ec       	mulsd  %xmm12,%xmm13
    203f:	f2 44 0f 58 6c 24 30 	addsd  0x30(%rsp),%xmm13
    2046:	83 e0 02             	and    $0x2,%eax
    2049:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    204d:	f2 44 0f 2a e0       	cvtsi2sd %eax,%xmm12
    2052:	66 44 0f 28 c7       	movapd %xmm7,%xmm8
    2057:	f2 45 0f 5c c4       	subsd  %xmm12,%xmm8
    205c:	f2 45 0f 59 c5       	mulsd  %xmm13,%xmm8
    2061:	48 83 fa 06          	cmp    $0x6,%rdx
    2065:	0f 84 e1 00 00 00    	je     214c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x214c>
    206b:	f2 0f 58 96 08 02 00 	addsd  0x208(%rsi),%xmm2
    2072:	00 
    2073:	66 44 0f 28 ca       	movapd %xmm2,%xmm9
    2078:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
    207d:	f2 45 0f c2 cc 01    	cmpltsd %xmm12,%xmm9
    2083:	66 44 0f 54 cf       	andpd  %xmm7,%xmm9
    2088:	f2 44 0f 58 ca       	addsd  %xmm2,%xmm9
    208d:	66 44 0f 28 e7       	movapd %xmm7,%xmm12
    2092:	f2 44 0f c2 e2 02    	cmplesd %xmm2,%xmm12
    2098:	66 44 0f 54 e7       	andpd  %xmm7,%xmm12
    209d:	f2 45 0f 5c cc       	subsd  %xmm12,%xmm9
    20a2:	f2 44 0f 59 0d 00 00 	mulsd  0x0(%rip),%xmm9        # 20ab <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x20ab>
    20a9:	00 00 
			20a7: IMAGE_REL_AMD64_REL32	__real@4010000000000000
    20ab:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    20af:	f2 41 0f 5f d1       	maxsd  %xmm9,%xmm2
    20b4:	f2 44 0f 10 25 00 00 	movsd  0x0(%rip),%xmm12        # 20bd <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x20bd>
    20bb:	00 00 
			20b9: IMAGE_REL_AMD64_REL32	__real@41efffffffe00000
    20bd:	f2 44 0f 5d e2       	minsd  %xmm2,%xmm12
    20c2:	f2 49 0f 2c c4       	cvttsd2si %xmm12,%rax
    20c7:	89 c1                	mov    %eax,%ecx
    20c9:	0f 57 d2             	xorps  %xmm2,%xmm2
    20cc:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
    20d1:	89 c1                	mov    %eax,%ecx
    20d3:	83 e1 01             	and    $0x1,%ecx
    20d6:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    20da:	f2 44 0f 2a e1       	cvtsi2sd %ecx,%xmm12
    20df:	f2 41 0f 5c d1       	subsd  %xmm9,%xmm2
    20e4:	f2 41 0f 58 d4       	addsd  %xmm12,%xmm2
    20e9:	66 0f 54 15 00 00 00 	andpd  0x0(%rip),%xmm2        # 20f1 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x20f1>
    20f0:	00 
			20ed: IMAGE_REL_AMD64_REL32	__xmm@7fffffffffffffff7fffffffffffffff
    20f1:	f2 0f 59 15 00 00 00 	mulsd  0x0(%rip),%xmm2        # 20f9 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x20f9>
    20f8:	00 
			20f5: IMAGE_REL_AMD64_REL32	__real@4090000000000000
    20f9:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
    20fd:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
    2103:	41 0f 43 c8          	cmovae %r8d,%ecx
    2107:	f2 45 0f 10 0c c9    	movsd  (%r9,%rcx,8),%xmm9
    210d:	f2 45 0f 10 64 c9 08 	movsd  0x8(%r9,%rcx,8),%xmm12
    2114:	f2 45 0f 5c e1       	subsd  %xmm9,%xmm12
    2119:	45 0f 57 ed          	xorps  %xmm13,%xmm13
    211d:	f2 44 0f 2a e9       	cvtsi2sd %ecx,%xmm13
    2122:	f2 41 0f 5c d5       	subsd  %xmm13,%xmm2
    2127:	f2 41 0f 59 d4       	mulsd  %xmm12,%xmm2
    212c:	83 e0 02             	and    $0x2,%eax
    212f:	45 0f 57 e4          	xorps  %xmm12,%xmm12
    2133:	f2 44 0f 2a e0       	cvtsi2sd %eax,%xmm12
    2138:	f2 41 0f 58 d1       	addsd  %xmm9,%xmm2
    213d:	66 44 0f 28 cf       	movapd %xmm7,%xmm9
    2142:	f2 45 0f 5c cc       	subsd  %xmm12,%xmm9
    2147:	f2 44 0f 59 ca       	mulsd  %xmm2,%xmm9
    214c:	f3 44 0f 7e 64 24 28 	movq   0x28(%rsp),%xmm12
    2153:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 215c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x215c>
    215a:	00 00 
			2158: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    215c:	e9 fc f7 ff ff       	jmp    195d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x195d>
    2161:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
    2168:	0f 1f 84 00 00 00 00 
    216f:	00 
    2170:	4c 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%r10
    2177:	00 
    2178:	4d 39 ea             	cmp    %r13,%r10
    217b:	0f 83 1f e6 ff ff    	jae    7a0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7a0>
    2181:	41 c6 47 27 00       	movb   $0x0,0x27(%r15)
    2186:	e9 15 e6 ff ff       	jmp    7a0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x7a0>
    218b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    2190:	48 83 bc 24 d0 00 00 	cmpq   $0x1,0xd0(%rsp)
    2197:	00 01 
    2199:	4c 8b a4 24 f0 00 00 	mov    0xf0(%rsp),%r12
    21a0:	00 
    21a1:	4c 8d ab 80 00 00 00 	lea    0x80(%rbx),%r13
    21a8:	48 8b ac 24 c8 00 00 	mov    0xc8(%rsp),%rbp
    21af:	00 
    21b0:	0f 84 ca e0 ff ff    	je     280 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x280>
    21b6:	48 8b 74 24 48       	mov    0x48(%rsp),%rsi
    21bb:	48 c1 e6 04          	shl    $0x4,%rsi
    21bf:	4c 01 e6             	add    %r12,%rsi
    21c2:	31 ff                	xor    %edi,%edi
    21c4:	eb 2c                	jmp    21f2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21f2>
    21c6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
    21cd:	00 00 00 
    21d0:	66 0f 28 d6          	movapd %xmm6,%xmm2
    21d4:	48 ff c7             	inc    %rdi
    21d7:	66 0f 11 55 00       	movupd %xmm2,0x0(%rbp)
    21dc:	48 83 c5 10          	add    $0x10,%rbp
    21e0:	48 39 f5             	cmp    %rsi,%rbp
    21e3:	f2 44 0f 10 05 00 00 	movsd  0x0(%rip),%xmm8        # 21ec <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21ec>
    21ea:	00 00 
			21e8: IMAGE_REL_AMD64_REL32	__real@3ca0000000000000
    21ec:	0f 84 8e e0 ff ff    	je     280 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x280>
    21f2:	48 83 ff 20          	cmp    $0x20,%rdi
    21f6:	0f 84 27 08 00 00    	je     2a23 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a23>
    21fc:	44 0f b6 bb d5 0d 00 	movzbl 0xdd5(%rbx),%r15d
    2203:	00 
    2204:	4d 85 ff             	test   %r15,%r15
    2207:	74 47                	je     2250 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2250>
    2209:	f2 0f 10 b4 fc f0 03 	movsd  0x3f0(%rsp,%rdi,8),%xmm6
    2210:	00 00 
    2212:	66 0f 2e b3 b8 0d 00 	ucomisd 0xdb8(%rbx),%xmm6
    2219:	00 
    221a:	75 02                	jne    221e <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x221e>
    221c:	7b 32                	jnp    2250 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2250>
    221e:	66 0f 28 c6          	movapd %xmm6,%xmm0
    2222:	f2 0f 5e 05 00 00 00 	divsd  0x0(%rip),%xmm0        # 222a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x222a>
    2229:	00 
			2226: IMAGE_REL_AMD64_REL32	__real@4092c00000000000
    222a:	e8 00 00 00 00       	call   222f <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x222f>
			222b: IMAGE_REL_AMD64_REL32	exp2
    222f:	f2 0f 11 b3 b8 0d 00 	movsd  %xmm6,0xdb8(%rbx)
    2236:	00 
    2237:	f2 0f 11 83 c0 0d 00 	movsd  %xmm0,0xdc0(%rbx)
    223e:	00 
    223f:	eb 17                	jmp    2258 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2258>
    2241:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
    2248:	0f 1f 84 00 00 00 00 
    224f:	00 
    2250:	f2 0f 10 83 c0 0d 00 	movsd  0xdc0(%rbx),%xmm0
    2257:	00 
    2258:	66 0f 10 4d 00       	movupd 0x0(%rbp),%xmm1
    225d:	f2 0f 12 b4 fc f0 02 	movddup 0x2f0(%rsp,%rdi,8),%xmm6
    2264:	00 00 
    2266:	f2 44 0f 10 83 28 02 	movsd  0x228(%rbx),%xmm8
    226d:	00 00 
    226f:	f2 44 0f 59 83 78 0d 	mulsd  0xd78(%rbx),%xmm8
    2276:	00 00 
    2278:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
    227c:	f2 44 0f 59 c0       	mulsd  %xmm0,%xmm8
    2281:	f2 44 0f 5d 05 00 00 	minsd  0x0(%rip),%xmm8        # 228a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x228a>
    2288:	00 00 
			2286: IMAGE_REL_AMD64_REL32	__real@7fefffffffffffff
    228a:	45 84 ff             	test   %r15b,%r15b
    228d:	0f 84 8d 02 00 00    	je     2520 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2520>
    2293:	f2 44 0f 10 93 80 0d 	movsd  0xd80(%rbx),%xmm10
    229a:	00 00 
    229c:	66 0f 28 c6          	movapd %xmm6,%xmm0
    22a0:	66 41 0f 54 c3       	andpd  %xmm11,%xmm0
    22a5:	66 4c 0f 7e c0       	movq   %xmm8,%rax
    22aa:	48 c1 e8 34          	shr    $0x34,%rax
    22ae:	25 ff 07 00 00       	and    $0x7ff,%eax
    22b3:	3d ff 07 00 00       	cmp    $0x7ff,%eax
    22b8:	0f 92 c0             	setb   %al
    22bb:	66 0f 28 0d 00 00 00 	movapd 0x0(%rip),%xmm1        # 22c3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x22c3>
    22c2:	00 
			22bf: IMAGE_REL_AMD64_REL32	__xmm@3fe00000000000000000000000000000
    22c3:	f2 41 0f 10 ca       	movsd  %xmm10,%xmm1
    22c8:	66 0f 28 15 00 00 00 	movapd 0x0(%rip),%xmm2        # 22d0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x22d0>
    22cf:	00 
			22cc: IMAGE_REL_AMD64_REL32	__xmm@00000000000000004024000000000000
    22d0:	66 41 0f 14 d2       	unpcklpd %xmm10,%xmm2
    22d5:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
    22da:	66 0f 28 1d 00 00 00 	movapd 0x0(%rip),%xmm3        # 22e2 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x22e2>
    22e1:	00 
			22de: IMAGE_REL_AMD64_REL32	__xmm@7ff00000000000007ff0000000000000
    22e2:	66 0f 28 d3          	movapd %xmm3,%xmm2
    22e6:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
    22eb:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
    22f0:	66 0f 54 c2          	andpd  %xmm2,%xmm0
    22f4:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
    22f8:	0f 50 c8             	movmskps %xmm0,%ecx
    22fb:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
    22ff:	83 f9 0f             	cmp    $0xf,%ecx
    2302:	0f 85 cc fe ff ff    	jne    21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    2308:	84 c0                	test   %al,%al
    230a:	0f 84 c4 fe ff ff    	je     21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    2310:	66 44 0f 2e 25 00 00 	ucomisd 0x0(%rip),%xmm12        # 2319 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2319>
    2317:	00 00 
			2315: IMAGE_REL_AMD64_REL32	__real@40e5888000000000
    2319:	0f 82 b5 fe ff ff    	jb     21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    231f:	49 ff cf             	dec    %r15
    2322:	41 f6 c7 01          	test   $0x1,%r15b
    2326:	75 18                	jne    2340 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2340>
    2328:	48 8d 83 00 01 00 00 	lea    0x100(%rbx),%rax
    232f:	66 44 0f 11 38       	movupd %xmm15,(%rax)
    2334:	48 8d 83 90 01 00 00 	lea    0x190(%rbx),%rax
    233b:	66 44 0f 11 38       	movupd %xmm15,(%rax)
    2340:	45 89 fe             	mov    %r15d,%r14d
    2343:	41 83 e6 01          	and    $0x1,%r14d
    2347:	66 41 0f 2e f1       	ucomisd %xmm9,%xmm6
    234c:	0f 85 ce 00 00 00    	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2352:	0f 8a c8 00 00 00    	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2358:	66 0f 28 c6          	movapd %xmm6,%xmm0
    235c:	66 0f 15 c6          	unpckhpd %xmm6,%xmm0
    2360:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    2365:	0f 85 b5 00 00 00    	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    236b:	0f 8a af 00 00 00    	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2371:	f2 0f 10 83 b8 00 00 	movsd  0xb8(%rbx),%xmm0
    2378:	00 
    2379:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    237e:	0f 85 9c 00 00 00    	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2384:	0f 8a 96 00 00 00    	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    238a:	f2 0f 10 83 c0 00 00 	movsd  0xc0(%rbx),%xmm0
    2391:	00 
    2392:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    2397:	0f 85 83 00 00 00    	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    239d:	0f 8a 7d 00 00 00    	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23a3:	4d 85 f6             	test   %r14,%r14
    23a6:	74 22                	je     23ca <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x23ca>
    23a8:	f2 0f 10 83 00 01 00 	movsd  0x100(%rbx),%xmm0
    23af:	00 
    23b0:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    23b5:	75 69                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23b7:	7a 67                	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23b9:	f2 0f 10 83 08 01 00 	movsd  0x108(%rbx),%xmm0
    23c0:	00 
    23c1:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    23c6:	75 58                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23c8:	7a 56                	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23ca:	f2 0f 10 83 48 01 00 	movsd  0x148(%rbx),%xmm0
    23d1:	00 
    23d2:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    23d7:	75 47                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23d9:	7a 45                	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23db:	f2 0f 10 83 50 01 00 	movsd  0x150(%rbx),%xmm0
    23e2:	00 
    23e3:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    23e8:	75 36                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23ea:	7a 34                	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    23ec:	4d 85 f6             	test   %r14,%r14
    23ef:	0f 84 df fd ff ff    	je     21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    23f5:	f2 0f 10 83 90 01 00 	movsd  0x190(%rbx),%xmm0
    23fc:	00 
    23fd:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    2402:	75 1c                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2404:	7a 1a                	jp     2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2406:	f2 0f 10 83 98 01 00 	movsd  0x198(%rbx),%xmm0
    240d:	00 
    240e:	66 41 0f 2e c1       	ucomisd %xmm9,%xmm0
    2413:	75 0b                	jne    2420 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2420>
    2415:	0f 8b b9 fd ff ff    	jnp    21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    241b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    2420:	41 83 7d 00 01       	cmpl   $0x1,0x0(%r13)
    2425:	0f 85 3c 01 00 00    	jne    2567 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2567>
    242b:	f2 0f 10 ab 88 00 00 	movsd  0x88(%rbx),%xmm5
    2432:	00 
    2433:	f2 0f 10 9b 90 00 00 	movsd  0x90(%rbx),%xmm3
    243a:	00 
    243b:	f2 0f 10 8b 98 00 00 	movsd  0x98(%rbx),%xmm1
    2442:	00 
    2443:	f2 0f 10 83 a0 00 00 	movsd  0xa0(%rbx),%xmm0
    244a:	00 
    244b:	f2 0f 10 93 a8 00 00 	movsd  0xa8(%rbx),%xmm2
    2452:	00 
    2453:	f2 0f 10 a3 b0 00 00 	movsd  0xb0(%rbx),%xmm4
    245a:	00 
    245b:	66 41 0f 2e e8       	ucomisd %xmm8,%xmm5
    2460:	75 18                	jne    247a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x247a>
    2462:	7a 16                	jp     247a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x247a>
    2464:	66 41 0f 2e da       	ucomisd %xmm10,%xmm3
    2469:	75 0f                	jne    247a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x247a>
    246b:	7a 0d                	jp     247a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x247a>
    246d:	66 41 0f 2e cc       	ucomisd %xmm12,%xmm1
    2472:	75 06                	jne    247a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x247a>
    2474:	0f 8b 7b 01 00 00    	jnp    25f5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x25f5>
    247a:	66 41 0f 2e cc       	ucomisd %xmm12,%xmm1
    247f:	f2 44 0f 10 35 00 00 	movsd  0x0(%rip),%xmm14        # 2488 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2488>
    2486:	00 00 
			2484: IMAGE_REL_AMD64_REL32	__real@4034000000000000
    2488:	66 45 0f 28 ce       	movapd %xmm14,%xmm9
    248d:	f2 45 0f 5f c8       	maxsd  %xmm8,%xmm9
    2492:	f2 44 0f 10 2d 00 00 	movsd  0x0(%rip),%xmm13        # 249b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x249b>
    2499:	00 00 
			2497: IMAGE_REL_AMD64_REL32	__real@40d3880000000000
    249b:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
    24a0:	f2 41 0f 5d c9       	minsd  %xmm9,%xmm1
    24a5:	0f 85 9a 04 00 00    	jne    2945 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2945>
    24ab:	0f 8a 94 04 00 00    	jp     2945 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2945>
    24b1:	66 45 0f 28 ce       	movapd %xmm14,%xmm9
    24b6:	f2 44 0f 5f cd       	maxsd  %xmm5,%xmm9
    24bb:	f2 45 0f 5d e9       	minsd  %xmm9,%xmm13
    24c0:	66 44 0f 2e e9       	ucomisd %xmm1,%xmm13
    24c5:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    24ca:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 24d3 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x24d3>
    24d1:	00 00 
			24cf: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    24d3:	0f 85 a7 00 00 00    	jne    2580 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2580>
    24d9:	0f 8a a1 00 00 00    	jp     2580 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2580>
    24df:	66 41 0f 2e da       	ucomisd %xmm10,%xmm3
    24e4:	0f 85 ac 00 00 00    	jne    2596 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2596>
    24ea:	0f 8a a6 00 00 00    	jp     2596 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2596>
    24f0:	48 c7 83 80 00 00 00 	movq   $0x1,0x80(%rbx)
    24f7:	01 00 00 00 
    24fb:	f2 44 0f 11 83 88 00 	movsd  %xmm8,0x88(%rbx)
    2502:	00 00 
    2504:	f2 44 0f 11 93 90 00 	movsd  %xmm10,0x90(%rbx)
    250b:	00 00 
    250d:	f2 44 0f 11 a3 98 00 	movsd  %xmm12,0x98(%rbx)
    2514:	00 00 
    2516:	e9 da 00 00 00       	jmp    25f5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x25f5>
    251b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    2520:	31 d2                	xor    %edx,%edx
    2522:	31 c0                	xor    %eax,%eax
    2524:	eb 14                	jmp    253a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x253a>
    2526:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
    252d:	00 00 00 
    2530:	66 44 0f 11 7a 38    	movupd %xmm15,0x38(%rdx)
    2536:	48 83 c2 48          	add    $0x48,%rdx
    253a:	48 85 d2             	test   %rdx,%rdx
    253d:	74 05                	je     2544 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2544>
    253f:	48 39 ca             	cmp    %rcx,%rdx
    2542:	75 ec                	jne    2530 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2530>
    2544:	48 3d 20 01 00 00    	cmp    $0x120,%rax
    254a:	0f 84 80 fc ff ff    	je     21d0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d0>
    2550:	4a 8d 14 28          	lea    (%rax,%r13,1),%rdx
    2554:	4a 8d 0c 28          	lea    (%rax,%r13,1),%rcx
    2558:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
    255f:	48 05 90 00 00 00    	add    $0x90,%rax
    2565:	eb c9                	jmp    2530 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2530>
    2567:	f2 0f 10 05 00 00 00 	movsd  0x0(%rip),%xmm0        # 256f <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x256f>
    256e:	00 
			256b: IMAGE_REL_AMD64_REL32	__real@4034000000000000
    256f:	f2 41 0f 5f c0       	maxsd  %xmm8,%xmm0
    2574:	f2 0f 10 0d 00 00 00 	movsd  0x0(%rip),%xmm1        # 257c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x257c>
    257b:	00 
			2578: IMAGE_REL_AMD64_REL32	__real@40d3880000000000
    257c:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
    2580:	f2 41 0f 5e cc       	divsd  %xmm12,%xmm1
    2585:	f2 0f 59 0d 00 00 00 	mulsd  0x0(%rip),%xmm1        # 258d <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x258d>
    258c:	00 
			2589: IMAGE_REL_AMD64_REL32	__real@400921fb54442d18
    258d:	66 0f 28 c1          	movapd %xmm1,%xmm0
    2591:	e8 00 00 00 00       	call   2596 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2596>
			2592: IMAGE_REL_AMD64_REL32	tan
    2596:	66 0f 28 d7          	movapd %xmm7,%xmm2
    259a:	f2 41 0f 5e d2       	divsd  %xmm10,%xmm2
    259f:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
    25a3:	66 0f 28 c8          	movapd %xmm0,%xmm1
    25a7:	f2 0f 59 ca          	mulsd  %xmm2,%xmm1
    25ab:	f2 0f 58 cf          	addsd  %xmm7,%xmm1
    25af:	66 0f 28 e7          	movapd %xmm7,%xmm4
    25b3:	f2 0f 5e e1          	divsd  %xmm1,%xmm4
    25b7:	48 c7 83 80 00 00 00 	movq   $0x1,0x80(%rbx)
    25be:	01 00 00 00 
    25c2:	f2 44 0f 11 83 88 00 	movsd  %xmm8,0x88(%rbx)
    25c9:	00 00 
    25cb:	f2 44 0f 11 93 90 00 	movsd  %xmm10,0x90(%rbx)
    25d2:	00 00 
    25d4:	f2 44 0f 11 a3 98 00 	movsd  %xmm12,0x98(%rbx)
    25db:	00 00 
    25dd:	f2 0f 11 83 a0 00 00 	movsd  %xmm0,0xa0(%rbx)
    25e4:	00 
    25e5:	f2 0f 11 93 a8 00 00 	movsd  %xmm2,0xa8(%rbx)
    25ec:	00 
    25ed:	f2 0f 11 a3 b0 00 00 	movsd  %xmm4,0xb0(%rbx)
    25f4:	00 
    25f5:	49 d1 ef             	shr    %r15
    25f8:	f2 0f 12 c8          	movddup %xmm0,%xmm1
    25fc:	f2 0f 12 da          	movddup %xmm2,%xmm3
    2600:	f2 0f 12 c4          	movddup %xmm4,%xmm0
    2604:	49 83 ff 01          	cmp    $0x1,%r15
    2608:	0f 84 d8 00 00 00    	je     26e6 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x26e6>
    260e:	4d 85 ff             	test   %r15,%r15
    2611:	0f 85 d4 01 00 00    	jne    27eb <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x27eb>
    2617:	4d 29 fe             	sub    %r15,%r14
    261a:	49 ff c6             	inc    %r14
    261d:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
    2621:	48 8d 8b b8 00 00 00 	lea    0xb8(%rbx),%rcx
    2628:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
    262c:	0f 1f 40 00          	nopl   0x0(%rax)
    2630:	f2 0f 10 20          	movsd  (%rax),%xmm4
    2634:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
    263b:	00 
    263c:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
    2641:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
    2648:	00 
    2649:	66 0f 28 d3          	movapd %xmm3,%xmm2
    264d:	66 0f 59 d4          	mulpd  %xmm4,%xmm2
    2651:	66 0f 5c f2          	subpd  %xmm2,%xmm6
    2655:	66 0f 5c f5          	subpd  %xmm5,%xmm6
    2659:	66 0f 59 f0          	mulpd  %xmm0,%xmm6
    265d:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
    2661:	66 0f 58 f4          	addpd  %xmm4,%xmm6
    2665:	66 0f 28 d1          	movapd %xmm1,%xmm2
    2669:	66 0f 59 d6          	mulpd  %xmm6,%xmm2
    266d:	66 0f 58 d5          	addpd  %xmm5,%xmm2
    2671:	66 0f 58 f6          	addpd  %xmm6,%xmm6
    2675:	66 0f 5c f4          	subpd  %xmm4,%xmm6
    2679:	66 0f 28 e2          	movapd %xmm2,%xmm4
    267d:	66 0f 58 e2          	addpd  %xmm2,%xmm4
    2681:	66 0f 5c e5          	subpd  %xmm5,%xmm4
    2685:	66 0f 28 ee          	movapd %xmm6,%xmm5
    2689:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
    268e:	66 41 0f c2 ed 02    	cmplepd %xmm13,%xmm5
    2694:	66 44 0f 28 c4       	movapd %xmm4,%xmm8
    2699:	66 45 0f 54 c3       	andpd  %xmm11,%xmm8
    269e:	66 45 0f c2 c5 02    	cmplepd %xmm13,%xmm8
    26a4:	66 44 0f 54 c5       	andpd  %xmm5,%xmm8
    26a9:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
    26ae:	66 41 0f 54 e0       	andpd  %xmm8,%xmm4
    26b3:	66 0f 28 ee          	movapd %xmm6,%xmm5
    26b7:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
    26bb:	66 0f 11 28          	movupd %xmm5,(%rax)
    26bf:	66 0f 15 f4          	unpckhpd %xmm4,%xmm6
    26c3:	66 0f 11 b0 90 00 00 	movupd %xmm6,0x90(%rax)
    26ca:	00 
    26cb:	66 41 0f 28 f0       	movapd %xmm8,%xmm6
    26d0:	66 0f 54 f2          	andpd  %xmm2,%xmm6
    26d4:	48 83 c0 48          	add    $0x48,%rax
    26d8:	49 ff ce             	dec    %r14
    26db:	0f 85 4f ff ff ff    	jne    2630 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2630>
    26e1:	e9 ea fa ff ff       	jmp    21d0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d0>
    26e6:	f2 0f 10 93 b8 00 00 	movsd  0xb8(%rbx),%xmm2
    26ed:	00 
    26ee:	f2 0f 10 ab c0 00 00 	movsd  0xc0(%rbx),%xmm5
    26f5:	00 
    26f6:	66 0f 16 93 48 01 00 	movhpd 0x148(%rbx),%xmm2
    26fd:	00 
    26fe:	66 0f 16 ab 50 01 00 	movhpd 0x150(%rbx),%xmm5
    2705:	00 
    2706:	66 0f 28 e3          	movapd %xmm3,%xmm4
    270a:	66 0f 59 e2          	mulpd  %xmm2,%xmm4
    270e:	66 0f 5c f4          	subpd  %xmm4,%xmm6
    2712:	66 0f 5c f5          	subpd  %xmm5,%xmm6
    2716:	66 0f 59 f0          	mulpd  %xmm0,%xmm6
    271a:	66 0f 28 e1          	movapd %xmm1,%xmm4
    271e:	66 0f 59 e6          	mulpd  %xmm6,%xmm4
    2722:	66 0f 58 e2          	addpd  %xmm2,%xmm4
    2726:	66 44 0f 28 c1       	movapd %xmm1,%xmm8
    272b:	66 44 0f 59 c4       	mulpd  %xmm4,%xmm8
    2730:	66 44 0f 58 c5       	addpd  %xmm5,%xmm8
    2735:	66 0f 58 e4          	addpd  %xmm4,%xmm4
    2739:	66 0f 5c e2          	subpd  %xmm2,%xmm4
    273d:	66 45 0f 58 c0       	addpd  %xmm8,%xmm8
    2742:	66 44 0f 5c c5       	subpd  %xmm5,%xmm8
    2747:	66 0f 28 ec          	movapd %xmm4,%xmm5
    274b:	66 41 0f 54 eb       	andpd  %xmm11,%xmm5
    2750:	66 41 0f c2 ed 02    	cmplepd %xmm13,%xmm5
    2756:	66 41 0f 28 d0       	movapd %xmm8,%xmm2
    275b:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
    2760:	66 41 0f c2 d5 02    	cmplepd %xmm13,%xmm2
    2766:	66 0f 54 d5          	andpd  %xmm5,%xmm2
    276a:	66 0f 54 e2          	andpd  %xmm2,%xmm4
    276e:	66 44 0f 54 c2       	andpd  %xmm2,%xmm8
    2773:	66 0f 28 ec          	movapd %xmm4,%xmm5
    2777:	66 41 0f 14 e8       	unpcklpd %xmm8,%xmm5
    277c:	66 0f 11 ab b8 00 00 	movupd %xmm5,0xb8(%rbx)
    2783:	00 
    2784:	66 41 0f 15 e0       	unpckhpd %xmm8,%xmm4
    2789:	66 0f 11 a3 48 01 00 	movupd %xmm4,0x148(%rbx)
    2790:	00 
    2791:	66 0f 54 d6          	andpd  %xmm6,%xmm2
    2795:	4d 85 f6             	test   %r14,%r14
    2798:	0f 84 36 fa ff ff    	je     21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    279e:	f2 0f 10 a3 00 01 00 	movsd  0x100(%rbx),%xmm4
    27a5:	00 
    27a6:	f2 0f 10 ab 08 01 00 	movsd  0x108(%rbx),%xmm5
    27ad:	00 
    27ae:	66 0f 16 a3 90 01 00 	movhpd 0x190(%rbx),%xmm4
    27b5:	00 
    27b6:	66 0f 16 ab 98 01 00 	movhpd 0x198(%rbx),%xmm5
    27bd:	00 
    27be:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
    27c2:	66 0f 5c d3          	subpd  %xmm3,%xmm2
    27c6:	66 0f 5c d5          	subpd  %xmm5,%xmm2
    27ca:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
    27ce:	66 0f 28 d9          	movapd %xmm1,%xmm3
    27d2:	66 0f 59 d8          	mulpd  %xmm0,%xmm3
    27d6:	66 0f 58 dc          	addpd  %xmm4,%xmm3
    27da:	66 0f 59 cb          	mulpd  %xmm3,%xmm1
    27de:	66 0f 58 cd          	addpd  %xmm5,%xmm1
    27e2:	66 0f 58 db          	addpd  %xmm3,%xmm3
    27e6:	e9 ff 00 00 00       	jmp    28ea <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x28ea>
    27eb:	f2 0f 10 93 b8 00 00 	movsd  0xb8(%rbx),%xmm2
    27f2:	00 
    27f3:	f2 0f 10 a3 c0 00 00 	movsd  0xc0(%rbx),%xmm4
    27fa:	00 
    27fb:	66 0f 16 93 48 01 00 	movhpd 0x148(%rbx),%xmm2
    2802:	00 
    2803:	66 0f 16 a3 50 01 00 	movhpd 0x150(%rbx),%xmm4
    280a:	00 
    280b:	66 0f 28 eb          	movapd %xmm3,%xmm5
    280f:	66 0f 59 ea          	mulpd  %xmm2,%xmm5
    2813:	66 0f 5c f5          	subpd  %xmm5,%xmm6
    2817:	66 0f 5c f4          	subpd  %xmm4,%xmm6
    281b:	66 0f 59 f0          	mulpd  %xmm0,%xmm6
    281f:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
    2823:	66 0f 58 f2          	addpd  %xmm2,%xmm6
    2827:	66 0f 28 e9          	movapd %xmm1,%xmm5
    282b:	66 0f 59 ee          	mulpd  %xmm6,%xmm5
    282f:	66 0f 58 ec          	addpd  %xmm4,%xmm5
    2833:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
    2838:	66 44 0f 58 c6       	addpd  %xmm6,%xmm8
    283d:	66 44 0f 5c c2       	subpd  %xmm2,%xmm8
    2842:	66 0f 58 ed          	addpd  %xmm5,%xmm5
    2846:	66 0f 5c ec          	subpd  %xmm4,%xmm5
    284a:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
    284f:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
    2854:	66 41 0f c2 e5 02    	cmplepd %xmm13,%xmm4
    285a:	66 0f 28 d5          	movapd %xmm5,%xmm2
    285e:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
    2863:	66 41 0f c2 d5 02    	cmplepd %xmm13,%xmm2
    2869:	66 0f 54 d4          	andpd  %xmm4,%xmm2
    286d:	66 44 0f 54 c2       	andpd  %xmm2,%xmm8
    2872:	66 0f 54 ea          	andpd  %xmm2,%xmm5
    2876:	66 41 0f 28 e0       	movapd %xmm8,%xmm4
    287b:	66 0f 14 e5          	unpcklpd %xmm5,%xmm4
    287f:	66 0f 11 a3 b8 00 00 	movupd %xmm4,0xb8(%rbx)
    2886:	00 
    2887:	66 44 0f 15 c5       	unpckhpd %xmm5,%xmm8
    288c:	66 44 0f 11 83 48 01 	movupd %xmm8,0x148(%rbx)
    2893:	00 00 
    2895:	66 0f 54 d6          	andpd  %xmm6,%xmm2
    2899:	4d 85 f6             	test   %r14,%r14
    289c:	0f 84 32 f9 ff ff    	je     21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    28a2:	f2 0f 10 a3 00 01 00 	movsd  0x100(%rbx),%xmm4
    28a9:	00 
    28aa:	f2 0f 10 ab 08 01 00 	movsd  0x108(%rbx),%xmm5
    28b1:	00 
    28b2:	66 0f 16 a3 90 01 00 	movhpd 0x190(%rbx),%xmm4
    28b9:	00 
    28ba:	66 0f 16 ab 98 01 00 	movhpd 0x198(%rbx),%xmm5
    28c1:	00 
    28c2:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
    28c6:	66 0f 5c d3          	subpd  %xmm3,%xmm2
    28ca:	66 0f 5c d5          	subpd  %xmm5,%xmm2
    28ce:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
    28d2:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
    28d6:	66 0f 58 c4          	addpd  %xmm4,%xmm0
    28da:	66 0f 59 c8          	mulpd  %xmm0,%xmm1
    28de:	66 0f 58 cd          	addpd  %xmm5,%xmm1
    28e2:	66 0f 28 d8          	movapd %xmm0,%xmm3
    28e6:	66 0f 58 d8          	addpd  %xmm0,%xmm3
    28ea:	66 0f 5c dc          	subpd  %xmm4,%xmm3
    28ee:	66 0f 58 c9          	addpd  %xmm1,%xmm1
    28f2:	66 0f 5c cd          	subpd  %xmm5,%xmm1
    28f6:	66 0f 28 e3          	movapd %xmm3,%xmm4
    28fa:	66 41 0f 54 e3       	andpd  %xmm11,%xmm4
    28ff:	66 41 0f c2 e5 02    	cmplepd %xmm13,%xmm4
    2905:	66 0f 28 d1          	movapd %xmm1,%xmm2
    2909:	66 41 0f 54 d3       	andpd  %xmm11,%xmm2
    290e:	66 41 0f c2 d5 02    	cmplepd %xmm13,%xmm2
    2914:	66 0f 54 d4          	andpd  %xmm4,%xmm2
    2918:	66 0f 54 da          	andpd  %xmm2,%xmm3
    291c:	66 0f 54 ca          	andpd  %xmm2,%xmm1
    2920:	66 0f 28 e3          	movapd %xmm3,%xmm4
    2924:	66 0f 14 e1          	unpcklpd %xmm1,%xmm4
    2928:	66 0f 11 a3 00 01 00 	movupd %xmm4,0x100(%rbx)
    292f:	00 
    2930:	66 0f 15 d9          	unpckhpd %xmm1,%xmm3
    2934:	66 0f 11 9b 90 01 00 	movupd %xmm3,0x190(%rbx)
    293b:	00 
    293c:	66 0f 54 d0          	andpd  %xmm0,%xmm2
    2940:	e9 8f f8 ff ff       	jmp    21d4 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x21d4>
    2945:	66 45 0f 57 c9       	xorpd  %xmm9,%xmm9
    294a:	66 44 0f 28 2d 00 00 	movapd 0x0(%rip),%xmm13        # 2953 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2953>
    2951:	00 00 
			294f: IMAGE_REL_AMD64_REL32	__xmm@7fefffffffffffff7fefffffffffffff
    2953:	e9 28 fc ff ff       	jmp    2580 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2580>
    2958:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 295f <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x295f>
			295b: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.129
    295f:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    2965:	31 c9                	xor    %ecx,%ecx
    2967:	e8 00 00 00 00       	call   296c <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x296c>
			2968: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    296c:	0f 0b                	ud2
    296e:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 2975 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2975>
			2971: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.109
    2975:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    297b:	31 c9                	xor    %ecx,%ecx
    297d:	e8 00 00 00 00       	call   2982 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2982>
			297e: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    2982:	0f 0b                	ud2
    2984:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 298b <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x298b>
			2987: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.7
    298b:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    2991:	31 c9                	xor    %ecx,%ecx
    2993:	e8 00 00 00 00       	call   2998 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2998>
			2994: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    2998:	0f 0b                	ud2
    299a:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 29a1 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29a1>
			299d: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.4
    29a1:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    29a7:	31 c9                	xor    %ecx,%ecx
    29a9:	e8 00 00 00 00       	call   29ae <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29ae>
			29aa: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    29ae:	0f 0b                	ud2
    29b0:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 29b7 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29b7>
			29b3: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.110
    29b7:	41 b8 20 00 00 00    	mov    $0x20,%r8d
    29bd:	31 c9                	xor    %ecx,%ecx
    29bf:	4c 89 d2             	mov    %r10,%rdx
    29c2:	e8 00 00 00 00       	call   29c7 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29c7>
			29c3: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    29c7:	0f 0b                	ud2
    29c9:	4c 8d 0d 00 00 00 00 	lea    0x0(%rip),%r9        # 29d0 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29d0>
			29cc: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.3
    29d0:	41 b8 07 00 00 00    	mov    $0x7,%r8d
    29d6:	31 c9                	xor    %ecx,%ecx
    29d8:	e8 00 00 00 00       	call   29dd <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29dd>
			29d9: IMAGE_REL_AMD64_REL32	core::slice::index::slice_index_fail
    29dd:	0f 0b                	ud2
    29df:	4c 8d 05 00 00 00 00 	lea    0x0(%rip),%r8        # 29e6 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29e6>
			29e2: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.107
    29e6:	b9 20 00 00 00       	mov    $0x20,%ecx
    29eb:	ba 20 00 00 00       	mov    $0x20,%edx
    29f0:	e8 00 00 00 00       	call   29f5 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29f5>
			29f1: IMAGE_REL_AMD64_REL32	core::panicking::panic_bounds_check
    29f5:	0f 0b                	ud2
    29f7:	4c 8d 05 00 00 00 00 	lea    0x0(%rip),%r8        # 29fe <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x29fe>
			29fa: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.108
    29fe:	48 89 f9             	mov    %rdi,%rcx
    2a01:	4c 89 ea             	mov    %r13,%rdx
    2a04:	e8 00 00 00 00       	call   2a09 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a09>
			2a05: IMAGE_REL_AMD64_REL32	core::panicking::panic_bounds_check
    2a09:	0f 0b                	ud2
    2a0b:	4c 8d 05 00 00 00 00 	lea    0x0(%rip),%r8        # 2a12 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a12>
			2a0e: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.111
    2a12:	b9 20 00 00 00       	mov    $0x20,%ecx
    2a17:	ba 20 00 00 00       	mov    $0x20,%edx
    2a1c:	e8 00 00 00 00       	call   2a21 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a21>
			2a1d: IMAGE_REL_AMD64_REL32	core::panicking::panic_bounds_check
    2a21:	0f 0b                	ud2
    2a23:	4c 8d 05 00 00 00 00 	lea    0x0(%rip),%r8        # 2a2a <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a2a>
			2a26: IMAGE_REL_AMD64_REL32	anon.e08d34439208e79f80423360dc75af39.106
    2a2a:	b9 20 00 00 00       	mov    $0x20,%ecx
    2a2f:	ba 20 00 00 00       	mov    $0x20,%edx
    2a34:	e8 00 00 00 00       	call   2a39 <<mod_pipeline_windows::voice::Voice>::generate_pipeline_samples+0x2a39>
			2a35: IMAGE_REL_AMD64_REL32	core::panicking::panic_bounds_check
    2a39:	0f 0b                	ud2

Disassembly of section .text:
