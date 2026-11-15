0000000002f60060 <<standard::voice::Voice>::generate_samples>:
 2f60060:	55                   	push   %rbp
 2f60061:	41 57                	push   %r15
 2f60063:	41 56                	push   %r14
 2f60065:	41 55                	push   %r13
 2f60067:	41 54                	push   %r12
 2f60069:	53                   	push   %rbx
 2f6006a:	48 81 ec 58 01 00 00 	sub    $0x158,%rsp
 2f60071:	48 89 54 24 70       	mov    %rdx,0x70(%rsp)
 2f60076:	4d 85 c0             	test   %r8,%r8
 2f60079:	74 48                	je     2f600c3 <<standard::voice::Voice>::generate_samples+0x63>
 2f6007b:	4d 89 c4             	mov    %r8,%r12
 2f6007e:	49 89 ce             	mov    %rcx,%r14
 2f60081:	48 89 f3             	mov    %rsi,%rbx
 2f60084:	49 89 fd             	mov    %rdi,%r13
 2f60087:	48 8d bc 24 e0 00 00 	lea    0xe0(%rsp),%rdi
 2f6008e:	00 
 2f6008f:	4c 89 ee             	mov    %r13,%rsi
 2f60092:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f60098:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f6009e:	48 89 da             	mov    %rbx,%rdx
 2f600a1:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
 2f600a6:	e8 e5 d7 ff ff       	call   2f5d890 <<standard::voice::Voice>::generate_sample>
 2f600ab:	0f 10 84 24 e0 00 00 	movups 0xe0(%rsp),%xmm0
 2f600b2:	00 
 2f600b3:	41 0f 11 06          	movups %xmm0,(%r14)
 2f600b7:	f3 0f 7e 44 24 08    	movq   0x8(%rsp),%xmm0
 2f600bd:	49 83 fc 01          	cmp    $0x1,%r12
 2f600c1:	75 12                	jne    2f600d5 <<standard::voice::Voice>::generate_samples+0x75>
 2f600c3:	48 81 c4 58 01 00 00 	add    $0x158,%rsp
 2f600ca:	5b                   	pop    %rbx
 2f600cb:	41 5c                	pop    %r12
 2f600cd:	41 5d                	pop    %r13
 2f600cf:	41 5e                	pop    %r14
 2f600d1:	41 5f                	pop    %r15
 2f600d3:	5d                   	pop    %rbp
 2f600d4:	c3                   	ret
 2f600d5:	49 c1 e4 04          	shl    $0x4,%r12
 2f600d9:	4d 01 f4             	add    %r14,%r12
 2f600dc:	49 83 c6 10          	add    $0x10,%r14
 2f600e0:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f600e5:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rcx
 2f600ec:	ff ff 7f 
 2f600ef:	48 21 c1             	and    %rax,%rcx
 2f600f2:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f600f9:	00 f0 ff 
 2f600fc:	48 01 ca             	add    %rcx,%rdx
 2f600ff:	48 c1 ea 35          	shr    $0x35,%rdx
 2f60103:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f60109:	0f 92 c1             	setb   %cl
 2f6010c:	48 85 c0             	test   %rax,%rax
 2f6010f:	0f 99 c2             	setns  %dl
 2f60112:	20 ca                	and    %cl,%dl
 2f60114:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
 2f60118:	48 be ff ff ff ff ff 	movabs $0xfffffffffffff,%rsi
 2f6011f:	ff 0f 00 
 2f60122:	48 39 f1             	cmp    %rsi,%rcx
 2f60125:	0f 92 c1             	setb   %cl
 2f60128:	08 d1                	or     %dl,%cl
 2f6012a:	88 4c 24 07          	mov    %cl,0x7(%rsp)
 2f6012e:	48 c1 e8 34          	shr    $0x34,%rax
 2f60132:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f60137:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f6013c:	0f 92 c0             	setb   %al
 2f6013f:	66 0f 2e 05 29 68 0a 	ucomisd -0x2f597d7(%rip),%xmm0        # 6970 <__abi_tag+0x6674>
 2f60146:	fd 
 2f60147:	0f 93 c1             	setae  %cl
 2f6014a:	20 c1                	and    %al,%cl
 2f6014c:	88 4c 24 06          	mov    %cl,0x6(%rsp)
 2f60150:	49 8d ad e0 0c 00 00 	lea    0xce0(%r13),%rbp
 2f60157:	f2 44 0f 10 15 18 69 	movsd  -0x2f596e8(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6015e:	0a fd 
 2f60160:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60165:	f2 44 0f 10 25 52 68 	movsd  -0x2f597ae(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f6016c:	0a fd 
 2f6016e:	f2 0f 10 35 6a 68 0a 	movsd  -0x2f59796(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60175:	fd 
 2f60176:	66 44 0f 28 35 f1 61 	movapd -0x2f59e0f(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f6017d:	0a fd 
 2f6017f:	f2 44 0f 10 3d 50 6a 	movsd  -0x2f595b0(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60186:	0a fd 
 2f60188:	f2 44 0f 10 0d ef 68 	movsd  -0x2f59711(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f6018f:	0a fd 
 2f60191:	f2 44 0f 10 05 16 68 	movsd  -0x2f597ea(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60198:	0a fd 
 2f6019a:	66 0f 28 3d 1e 62 0a 	movapd -0x2f59de2(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f601a1:	fd 
 2f601a2:	4c 89 a4 24 c0 00 00 	mov    %r12,0xc0(%rsp)
 2f601a9:	00 
 2f601aa:	48 89 5c 24 78       	mov    %rbx,0x78(%rsp)
 2f601af:	eb 3d                	jmp    2f601ee <<standard::voice::Voice>::generate_samples+0x18e>
 2f601b1:	48 ff c8             	dec    %rax
 2f601b4:	49 89 85 00 02 00 00 	mov    %rax,0x200(%r13)
 2f601bb:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f601c2:	00 00 
 2f601c4:	f2 41 0f 58 85 f0 01 	addsd  0x1f0(%r13),%xmm0
 2f601cb:	00 00 
 2f601cd:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f601d4:	00 00 
 2f601d6:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f601dc:	66 41 0f 11 2e       	movupd %xmm5,(%r14)
 2f601e1:	49 83 c6 10          	add    $0x10,%r14
 2f601e5:	4d 39 e6             	cmp    %r12,%r14
 2f601e8:	0f 84 d5 fe ff ff    	je     2f600c3 <<standard::voice::Voice>::generate_samples+0x63>
 2f601ee:	66 41 0f 2e 85 00 0d 	ucomisd 0xd00(%r13),%xmm0
 2f601f5:	00 00 
 2f601f7:	75 06                	jne    2f601ff <<standard::voice::Voice>::generate_samples+0x19f>
 2f601f9:	0f 8b 9e 00 00 00    	jnp    2f6029d <<standard::voice::Voice>::generate_samples+0x23d>
 2f601ff:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60203:	80 7c 24 07 00       	cmpb   $0x0,0x7(%rsp)
 2f60208:	74 d2                	je     2f601dc <<standard::voice::Voice>::generate_samples+0x17c>
 2f6020a:	f2 41 0f 11 85 00 0d 	movsd  %xmm0,0xd00(%r13)
 2f60211:	00 00 
 2f60213:	f2 41 0f 10 8d 08 0d 	movsd  0xd08(%r13),%xmm1
 2f6021a:	00 00 
 2f6021c:	4c 89 ef             	mov    %r13,%rdi
 2f6021f:	49 8d b5 10 0d 00 00 	lea    0xd10(%r13),%rsi
 2f60226:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f6022c:	e8 0f f0 00 00       	call   2f6f240 <<standard::envelope::Envelope>::set_input>
 2f60231:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f60238:	49 8d b5 88 0d 00 00 	lea    0xd88(%r13),%rsi
 2f6023f:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f60245:	f2 0f 10 0d 2b 68 0a 	movsd  -0x2f597d5(%rip),%xmm1        # 6a78 <__abi_tag+0x677c>
 2f6024c:	fd 
 2f6024d:	e8 ee ef 00 00       	call   2f6f240 <<standard::envelope::Envelope>::set_input>
 2f60252:	66 0f 28 3d 66 61 0a 	movapd -0x2f59e9a(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60259:	fd 
 2f6025a:	f2 44 0f 10 05 4d 67 	movsd  -0x2f598b3(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60261:	0a fd 
 2f60263:	f2 44 0f 10 0d 14 68 	movsd  -0x2f597ec(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f6026a:	0a fd 
 2f6026c:	f2 44 0f 10 3d 63 69 	movsd  -0x2f5969d(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60273:	0a fd 
 2f60275:	66 44 0f 28 35 f2 60 	movapd -0x2f59f0e(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f6027c:	0a fd 
 2f6027e:	f2 0f 10 35 5a 67 0a 	movsd  -0x2f598a6(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60285:	fd 
 2f60286:	f2 44 0f 10 25 31 67 	movsd  -0x2f598cf(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f6028d:	0a fd 
 2f6028f:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60294:	f2 44 0f 10 15 db 67 	movsd  -0x2f59825(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6029b:	0a fd 
 2f6029d:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f602a1:	49 83 7d 00 00       	cmpq   $0x0,0x0(%r13)
 2f602a6:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f602aa:	74 6f                	je     2f6031b <<standard::voice::Voice>::generate_samples+0x2bb>
 2f602ac:	41 80 7d 79 00       	cmpb   $0x0,0x79(%r13)
 2f602b1:	0f 85 6e 1d 00 00    	jne    2f62025 <<standard::voice::Voice>::generate_samples+0x1fc5>
 2f602b7:	49 83 7d 60 00       	cmpq   $0x0,0x60(%r13)
 2f602bc:	75 57                	jne    2f60315 <<standard::voice::Voice>::generate_samples+0x2b5>
 2f602be:	4c 89 ef             	mov    %r13,%rdi
 2f602c1:	e8 fa e8 00 00       	call   2f6ebc0 <<standard::envelope::Envelope>::refresh_value>
 2f602c6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f602ca:	66 0f 28 3d ee 60 0a 	movapd -0x2f59f12(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f602d1:	fd 
 2f602d2:	f2 44 0f 10 05 d5 66 	movsd  -0x2f5992b(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f602d9:	0a fd 
 2f602db:	f2 44 0f 10 0d 9c 67 	movsd  -0x2f59864(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f602e2:	0a fd 
 2f602e4:	f2 44 0f 10 3d eb 68 	movsd  -0x2f59715(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f602eb:	0a fd 
 2f602ed:	66 44 0f 28 35 7a 60 	movapd -0x2f59f86(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f602f4:	0a fd 
 2f602f6:	f2 0f 10 35 e2 66 0a 	movsd  -0x2f5991e(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f602fd:	fd 
 2f602fe:	f2 44 0f 10 25 b9 66 	movsd  -0x2f59947(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f60305:	0a fd 
 2f60307:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f6030c:	f2 44 0f 10 15 63 67 	movsd  -0x2f5989d(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60313:	0a fd 
 2f60315:	f2 41 0f 10 45 50    	movsd  0x50(%r13),%xmm0
 2f6031b:	49 8d 85 a0 01 00 00 	lea    0x1a0(%r13),%rax
 2f60322:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f60326:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f6032c:	74 78                	je     2f603a6 <<standard::voice::Voice>::generate_samples+0x346>
 2f6032e:	41 80 bd 19 02 00 00 	cmpb   $0x0,0x219(%r13)
 2f60335:	00 
 2f60336:	0f 85 f6 1c 00 00    	jne    2f62032 <<standard::voice::Voice>::generate_samples+0x1fd2>
 2f6033c:	49 83 bd 00 02 00 00 	cmpq   $0x0,0x200(%r13)
 2f60343:	00 
 2f60344:	75 57                	jne    2f6039d <<standard::voice::Voice>::generate_samples+0x33d>
 2f60346:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f6034d:	e8 6e e8 00 00       	call   2f6ebc0 <<standard::envelope::Envelope>::refresh_value>
 2f60352:	66 0f 28 3d 66 60 0a 	movapd -0x2f59f9a(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60359:	fd 
 2f6035a:	f2 44 0f 10 05 4d 66 	movsd  -0x2f599b3(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60361:	0a fd 
 2f60363:	f2 44 0f 10 0d 14 67 	movsd  -0x2f598ec(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f6036a:	0a fd 
 2f6036c:	f2 44 0f 10 3d 63 68 	movsd  -0x2f5979d(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60373:	0a fd 
 2f60375:	66 44 0f 28 35 f2 5f 	movapd -0x2f5a00e(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f6037c:	0a fd 
 2f6037e:	f2 0f 10 35 5a 66 0a 	movsd  -0x2f599a6(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60385:	fd 
 2f60386:	f2 44 0f 10 25 31 66 	movsd  -0x2f599cf(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f6038d:	0a fd 
 2f6038f:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60394:	f2 44 0f 10 15 db 66 	movsd  -0x2f59925(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6039b:	0a fd 
 2f6039d:	f2 41 0f 10 8d f0 01 	movsd  0x1f0(%r13),%xmm1
 2f603a4:	00 00 
 2f603a6:	41 0f b6 9d d5 0d 00 	movzbl 0xdd5(%r13),%ebx
 2f603ad:	00 
 2f603ae:	84 db                	test   %bl,%bl
 2f603b0:	0f 84 91 00 00 00    	je     2f60447 <<standard::voice::Voice>::generate_samples+0x3e7>
 2f603b6:	f2 41 0f 59 8d b0 0d 	mulsd  0xdb0(%r13),%xmm1
 2f603bd:	00 00 
 2f603bf:	66 41 0f 2e 8d b8 0d 	ucomisd 0xdb8(%r13),%xmm1
 2f603c6:	00 00 
 2f603c8:	75 02                	jne    2f603cc <<standard::voice::Voice>::generate_samples+0x36c>
 2f603ca:	7b 7b                	jnp    2f60447 <<standard::voice::Voice>::generate_samples+0x3e7>
 2f603cc:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f603d0:	f2 0f 5e 05 58 67 0a 	divsd  -0x2f598a8(%rip),%xmm0        # 6b30 <__abi_tag+0x6834>
 2f603d7:	fd 
 2f603d8:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f603de:	ff 15 8c 5b 05 00    	call   *0x55b8c(%rip)        # 2fb5f70 <exp2@GLIBC_2.29>
 2f603e4:	66 0f 28 3d d4 5f 0a 	movapd -0x2f5a02c(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f603eb:	fd 
 2f603ec:	f2 44 0f 10 05 bb 65 	movsd  -0x2f59a45(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f603f3:	0a fd 
 2f603f5:	f2 44 0f 10 0d 82 66 	movsd  -0x2f5997e(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f603fc:	0a fd 
 2f603fe:	f2 44 0f 10 3d d1 67 	movsd  -0x2f5982f(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60405:	0a fd 
 2f60407:	66 44 0f 28 35 60 5f 	movapd -0x2f5a0a0(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f6040e:	0a fd 
 2f60410:	f2 0f 10 35 c8 65 0a 	movsd  -0x2f59a38(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60417:	fd 
 2f60418:	f2 44 0f 10 25 9f 65 	movsd  -0x2f59a61(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f6041f:	0a fd 
 2f60421:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60426:	f2 44 0f 10 15 49 66 	movsd  -0x2f599b7(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6042d:	0a fd 
 2f6042f:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f60435:	f2 41 0f 11 8d b8 0d 	movsd  %xmm1,0xdb8(%r13)
 2f6043c:	00 00 
 2f6043e:	f2 41 0f 11 85 c0 0d 	movsd  %xmm0,0xdc0(%r13)
 2f60445:	00 00 
 2f60447:	41 80 7d 78 00       	cmpb   $0x0,0x78(%r13)
 2f6044c:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
 2f60451:	0f 10 00             	movups (%rax),%xmm0
 2f60454:	0f 29 84 24 e0 00 00 	movaps %xmm0,0xe0(%rsp)
 2f6045b:	00 
 2f6045c:	0f 10 00             	movups (%rax),%xmm0
 2f6045f:	48 8d 8c 24 f0 00 00 	lea    0xf0(%rsp),%rcx
 2f60466:	00 
 2f60467:	0f 11 01             	movups %xmm0,(%rcx)
 2f6046a:	0f 10 00             	movups (%rax),%xmm0
 2f6046d:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f60471:	0f 10 00             	movups (%rax),%xmm0
 2f60474:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f60478:	0f 10 00             	movups (%rax),%xmm0
 2f6047b:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f6047f:	0f 10 00             	movups (%rax),%xmm0
 2f60482:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f60486:	66 0f 10 00          	movupd (%rax),%xmm0
 2f6048a:	66 0f 11 41 50       	movupd %xmm0,0x50(%rcx)
 2f6048f:	0f 84 ab 11 00 00    	je     2f61640 <<standard::voice::Voice>::generate_samples+0x15e0>
 2f60495:	48 c7 84 24 c8 00 00 	movq   $0x0,0xc8(%rsp)
 2f6049c:	00 00 00 00 00 
 2f604a1:	66 41 0f 10 85 d0 0c 	movupd 0xcd0(%r13),%xmm0
 2f604a8:	00 00 
 2f604aa:	66 0f 11 84 24 d0 00 	movupd %xmm0,0xd0(%rsp)
 2f604b1:	00 00 
 2f604b3:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f604b7:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f604bb:	41 bf 99 01 00 00    	mov    $0x199,%r15d
 2f604c1:	45 31 e4             	xor    %r12d,%r12d
 2f604c4:	31 db                	xor    %ebx,%ebx
 2f604c6:	eb 3e                	jmp    2f60506 <<standard::voice::Voice>::generate_samples+0x4a6>
 2f604c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f604cf:	00 
 2f604d0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f604d4:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f604d9:	f2 44 0f 10 0d 9e 65 	movsd  -0x2f59a62(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f604e0:	0a fd 
 2f604e2:	f2 44 0f 10 05 c5 64 	movsd  -0x2f59b3b(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f604e9:	0a fd 
 2f604eb:	48 81 c3 a8 fc ff ff 	add    $0xfffffffffffffca8,%rbx
 2f604f2:	49 ff cf             	dec    %r15
 2f604f5:	49 83 c4 d8          	add    $0xffffffffffffffd8,%r12
 2f604f9:	48 81 fb f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%rbx
 2f60500:	0f 84 5a 11 00 00    	je     2f61660 <<standard::voice::Voice>::generate_samples+0x1600>
 2f60506:	43 c6 84 25 97 02 00 	movb   $0x1,0x297(%r13,%r12,1)
 2f6050d:	00 01 
 2f6050f:	f2 43 0f 11 84 25 80 	movsd  %xmm0,0x280(%r13,%r12,1)
 2f60516:	02 00 00 
 2f60519:	48 85 db             	test   %rbx,%rbx
 2f6051c:	74 22                	je     2f60540 <<standard::voice::Voice>::generate_samples+0x4e0>
 2f6051e:	f2 43 0f 10 4c fd 18 	movsd  0x18(%r13,%r15,8),%xmm1
 2f60525:	f2 41 0f c2 cb 04    	cmpneqsd %xmm11,%xmm1
 2f6052b:	66 48 0f 7e c8       	movq   %xmm1,%rax
 2f60530:	83 e0 01             	and    $0x1,%eax
 2f60533:	eb 0d                	jmp    2f60542 <<standard::voice::Voice>::generate_samples+0x4e2>
 2f60535:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f6053c:	00 00 00 00 
 2f60540:	31 c0                	xor    %eax,%eax
 2f60542:	4b 8d 14 2c          	lea    (%r12,%r13,1),%rdx
 2f60546:	48 81 c2 70 02 00 00 	add    $0x270,%rdx
 2f6054d:	43 88 84 25 96 02 00 	mov    %al,0x296(%r13,%r12,1)
 2f60554:	00 
 2f60555:	f2 43 0f 10 4c fd 00 	movsd  0x0(%r13,%r15,8),%xmm1
 2f6055c:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f60561:	0f 85 a9 01 00 00    	jne    2f60710 <<standard::voice::Voice>::generate_samples+0x6b0>
 2f60567:	0f 8a a3 01 00 00    	jp     2f60710 <<standard::voice::Voice>::generate_samples+0x6b0>
 2f6056d:	f2 42 0f 10 8c fc 10 	movsd  -0xbf0(%rsp,%r15,8),%xmm1
 2f60574:	f4 ff ff 
 2f60577:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f6057c:	0f 85 8e 01 00 00    	jne    2f60710 <<standard::voice::Voice>::generate_samples+0x6b0>
 2f60582:	0f 8a 88 01 00 00    	jp     2f60710 <<standard::voice::Voice>::generate_samples+0x6b0>
 2f60588:	4a 8d 34 2b          	lea    (%rbx,%r13,1),%rsi
 2f6058c:	48 81 c6 48 09 00 00 	add    $0x948,%rsi
 2f60593:	43 0f b6 8c 25 94 02 	movzbl 0x294(%r13,%r12,1),%ecx
 2f6059a:	00 00 
 2f6059c:	85 c9                	test   %ecx,%ecx
 2f6059e:	0f 84 7c 05 00 00    	je     2f60b20 <<standard::voice::Voice>::generate_samples+0xac0>
 2f605a4:	83 f9 04             	cmp    $0x4,%ecx
 2f605a7:	0f 85 d8 05 00 00    	jne    2f60b85 <<standard::voice::Voice>::generate_samples+0xb25>
 2f605ad:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f605b2:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f605b9:	ff 
 2f605ba:	48 83 fe 08          	cmp    $0x8,%rsi
 2f605be:	0f 83 a7 1a 00 00    	jae    2f6206b <<standard::voice::Voice>::generate_samples+0x200b>
 2f605c4:	48 85 f6             	test   %rsi,%rsi
 2f605c7:	0f 84 0a 06 00 00    	je     2f60bd7 <<standard::voice::Voice>::generate_samples+0xb77>
 2f605cd:	48 8b 84 1d 10 ff ff 	mov    -0xf0(%rbp,%rbx,1),%rax
 2f605d4:	ff 
 2f605d5:	48 8b 8c 1d 18 ff ff 	mov    -0xe8(%rbp,%rbx,1),%rcx
 2f605dc:	ff 
 2f605dd:	49 89 c8             	mov    %rcx,%r8
 2f605e0:	49 c1 e0 11          	shl    $0x11,%r8
 2f605e4:	48 8b 94 1d 20 ff ff 	mov    -0xe0(%rbp,%rbx,1),%rdx
 2f605eb:	ff 
 2f605ec:	48 31 c2             	xor    %rax,%rdx
 2f605ef:	48 89 d7             	mov    %rdx,%rdi
 2f605f2:	48 31 cf             	xor    %rcx,%rdi
 2f605f5:	48 33 8c 1d 28 ff ff 	xor    -0xd8(%rbp,%rbx,1),%rcx
 2f605fc:	ff 
 2f605fd:	48 31 c8             	xor    %rcx,%rax
 2f60600:	4c 31 c2             	xor    %r8,%rdx
 2f60603:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60607:	48 83 fe 01          	cmp    $0x1,%rsi
 2f6060b:	0f 84 be 00 00 00    	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f60611:	49 89 f8             	mov    %rdi,%r8
 2f60614:	49 c1 e0 11          	shl    $0x11,%r8
 2f60618:	48 31 c2             	xor    %rax,%rdx
 2f6061b:	48 31 f9             	xor    %rdi,%rcx
 2f6061e:	48 31 d7             	xor    %rdx,%rdi
 2f60621:	48 31 c8             	xor    %rcx,%rax
 2f60624:	4c 31 c2             	xor    %r8,%rdx
 2f60627:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6062b:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6062f:	0f 84 9a 00 00 00    	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f60635:	49 89 f8             	mov    %rdi,%r8
 2f60638:	49 c1 e0 11          	shl    $0x11,%r8
 2f6063c:	48 31 c2             	xor    %rax,%rdx
 2f6063f:	48 31 f9             	xor    %rdi,%rcx
 2f60642:	48 31 d7             	xor    %rdx,%rdi
 2f60645:	48 31 c8             	xor    %rcx,%rax
 2f60648:	4c 31 c2             	xor    %r8,%rdx
 2f6064b:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6064f:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60653:	74 7a                	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f60655:	49 89 f8             	mov    %rdi,%r8
 2f60658:	49 c1 e0 11          	shl    $0x11,%r8
 2f6065c:	48 31 c2             	xor    %rax,%rdx
 2f6065f:	48 31 f9             	xor    %rdi,%rcx
 2f60662:	48 31 d7             	xor    %rdx,%rdi
 2f60665:	48 31 c8             	xor    %rcx,%rax
 2f60668:	4c 31 c2             	xor    %r8,%rdx
 2f6066b:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6066f:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60673:	74 5a                	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f60675:	49 89 f8             	mov    %rdi,%r8
 2f60678:	49 c1 e0 11          	shl    $0x11,%r8
 2f6067c:	48 31 c2             	xor    %rax,%rdx
 2f6067f:	48 31 f9             	xor    %rdi,%rcx
 2f60682:	48 31 d7             	xor    %rdx,%rdi
 2f60685:	48 31 c8             	xor    %rcx,%rax
 2f60688:	4c 31 c2             	xor    %r8,%rdx
 2f6068b:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6068f:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60693:	74 3a                	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f60695:	49 89 f8             	mov    %rdi,%r8
 2f60698:	49 c1 e0 11          	shl    $0x11,%r8
 2f6069c:	48 31 c2             	xor    %rax,%rdx
 2f6069f:	48 31 f9             	xor    %rdi,%rcx
 2f606a2:	48 31 d7             	xor    %rdx,%rdi
 2f606a5:	48 31 c8             	xor    %rcx,%rax
 2f606a8:	4c 31 c2             	xor    %r8,%rdx
 2f606ab:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f606af:	48 83 fe 06          	cmp    $0x6,%rsi
 2f606b3:	74 1a                	je     2f606cf <<standard::voice::Voice>::generate_samples+0x66f>
 2f606b5:	48 89 fe             	mov    %rdi,%rsi
 2f606b8:	48 c1 e6 11          	shl    $0x11,%rsi
 2f606bc:	48 31 c2             	xor    %rax,%rdx
 2f606bf:	48 31 f9             	xor    %rdi,%rcx
 2f606c2:	48 31 d7             	xor    %rdx,%rdi
 2f606c5:	48 31 c8             	xor    %rcx,%rax
 2f606c8:	48 31 f2             	xor    %rsi,%rdx
 2f606cb:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f606cf:	48 89 84 1d 10 ff ff 	mov    %rax,-0xf0(%rbp,%rbx,1)
 2f606d6:	ff 
 2f606d7:	48 89 8c 1d 28 ff ff 	mov    %rcx,-0xd8(%rbp,%rbx,1)
 2f606de:	ff 
 2f606df:	48 89 bc 1d 18 ff ff 	mov    %rdi,-0xe8(%rbp,%rbx,1)
 2f606e6:	ff 
 2f606e7:	48 89 94 1d 20 ff ff 	mov    %rdx,-0xe0(%rbp,%rbx,1)
 2f606ee:	ff 
 2f606ef:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f606f6:	ff 
 2f606f7:	48 83 fe 08          	cmp    $0x8,%rsi
 2f606fb:	0f 82 e8 04 00 00    	jb     2f60be9 <<standard::voice::Voice>::generate_samples+0xb89>
 2f60701:	e9 3d 19 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60706:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f6070d:	00 00 00 
 2f60710:	4a 8d 34 2b          	lea    (%rbx,%r13,1),%rsi
 2f60714:	48 81 c6 48 09 00 00 	add    $0x948,%rsi
 2f6071b:	43 0f b6 8c 25 94 02 	movzbl 0x294(%r13,%r12,1),%ecx
 2f60722:	00 00 
 2f60724:	85 c9                	test   %ecx,%ecx
 2f60726:	0f 84 f4 02 00 00    	je     2f60a20 <<standard::voice::Voice>::generate_samples+0x9c0>
 2f6072c:	83 f9 04             	cmp    $0x4,%ecx
 2f6072f:	0f 85 6b 03 00 00    	jne    2f60aa0 <<standard::voice::Voice>::generate_samples+0xa40>
 2f60735:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f6073a:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60741:	ff 
 2f60742:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60746:	66 0f 29 84 24 a0 00 	movapd %xmm0,0xa0(%rsp)
 2f6074d:	00 00 
 2f6074f:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f60756:	00 00 
 2f60758:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f6075f:	00 00 
 2f60761:	48 c7 84 24 b0 00 00 	movq   $0x0,0xb0(%rsp)
 2f60768:	00 00 00 00 00 
 2f6076d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60771:	0f 83 f4 18 00 00    	jae    2f6206b <<standard::voice::Voice>::generate_samples+0x200b>
 2f60777:	48 85 f6             	test   %rsi,%rsi
 2f6077a:	0f 84 3f 02 00 00    	je     2f609bf <<standard::voice::Voice>::generate_samples+0x95f>
 2f60780:	48 8b 8c 1d 10 ff ff 	mov    -0xf0(%rbp,%rbx,1),%rcx
 2f60787:	ff 
 2f60788:	48 8b 84 1d 18 ff ff 	mov    -0xe8(%rbp,%rbx,1),%rax
 2f6078f:	ff 
 2f60790:	48 8b 94 1d 28 ff ff 	mov    -0xd8(%rbp,%rbx,1),%rdx
 2f60797:	ff 
 2f60798:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6079c:	49 89 c1             	mov    %rax,%r9
 2f6079f:	49 c1 e1 11          	shl    $0x11,%r9
 2f607a3:	48 8b bc 1d 20 ff ff 	mov    -0xe0(%rbp,%rbx,1),%rdi
 2f607aa:	ff 
 2f607ab:	48 31 cf             	xor    %rcx,%rdi
 2f607ae:	48 31 c2             	xor    %rax,%rdx
 2f607b1:	48 31 f8             	xor    %rdi,%rax
 2f607b4:	48 31 d1             	xor    %rdx,%rcx
 2f607b7:	4c 31 cf             	xor    %r9,%rdi
 2f607ba:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f607be:	49 c1 e8 0b          	shr    $0xb,%r8
 2f607c2:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f607c5:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f607ca:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f607cf:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f607d3:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f607d8:	f2 0f 11 84 24 80 00 	movsd  %xmm0,0x80(%rsp)
 2f607df:	00 00 
 2f607e1:	48 83 fe 01          	cmp    $0x1,%rsi
 2f607e5:	0f 84 b4 01 00 00    	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f607eb:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f607ef:	49 89 c1             	mov    %rax,%r9
 2f607f2:	49 c1 e1 11          	shl    $0x11,%r9
 2f607f6:	48 31 cf             	xor    %rcx,%rdi
 2f607f9:	48 31 c2             	xor    %rax,%rdx
 2f607fc:	48 31 f8             	xor    %rdi,%rax
 2f607ff:	48 31 d1             	xor    %rdx,%rcx
 2f60802:	4c 31 cf             	xor    %r9,%rdi
 2f60805:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60809:	49 c1 e8 0b          	shr    $0xb,%r8
 2f6080d:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60810:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60815:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f6081a:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f6081e:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60823:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f6082a:	00 00 
 2f6082c:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60830:	0f 84 69 01 00 00    	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f60836:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6083a:	49 89 c1             	mov    %rax,%r9
 2f6083d:	49 c1 e1 11          	shl    $0x11,%r9
 2f60841:	48 31 cf             	xor    %rcx,%rdi
 2f60844:	48 31 c2             	xor    %rax,%rdx
 2f60847:	48 31 f8             	xor    %rdi,%rax
 2f6084a:	48 31 d1             	xor    %rdx,%rcx
 2f6084d:	4c 31 cf             	xor    %r9,%rdi
 2f60850:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60854:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60858:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6085b:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60860:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f60865:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60869:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f6086e:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f60875:	00 00 
 2f60877:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6087b:	0f 84 1e 01 00 00    	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f60881:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60885:	49 89 c1             	mov    %rax,%r9
 2f60888:	49 c1 e1 11          	shl    $0x11,%r9
 2f6088c:	48 31 cf             	xor    %rcx,%rdi
 2f6088f:	48 31 c2             	xor    %rax,%rdx
 2f60892:	48 31 f8             	xor    %rdi,%rax
 2f60895:	48 31 d1             	xor    %rdx,%rcx
 2f60898:	4c 31 cf             	xor    %r9,%rdi
 2f6089b:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f6089f:	49 c1 e8 0b          	shr    $0xb,%r8
 2f608a3:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f608a6:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f608ab:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f608b0:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f608b4:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f608b9:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f608c0:	00 00 
 2f608c2:	48 83 fe 04          	cmp    $0x4,%rsi
 2f608c6:	0f 84 d3 00 00 00    	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f608cc:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f608d0:	49 89 c1             	mov    %rax,%r9
 2f608d3:	49 c1 e1 11          	shl    $0x11,%r9
 2f608d7:	48 31 cf             	xor    %rcx,%rdi
 2f608da:	48 31 c2             	xor    %rax,%rdx
 2f608dd:	48 31 f8             	xor    %rdi,%rax
 2f608e0:	48 31 d1             	xor    %rdx,%rcx
 2f608e3:	4c 31 cf             	xor    %r9,%rdi
 2f608e6:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f608ea:	49 c1 e8 0b          	shr    $0xb,%r8
 2f608ee:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f608f1:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f608f6:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f608fb:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f608ff:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60904:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f6090b:	00 00 
 2f6090d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60911:	0f 84 88 00 00 00    	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f60917:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6091b:	49 89 c1             	mov    %rax,%r9
 2f6091e:	49 c1 e1 11          	shl    $0x11,%r9
 2f60922:	48 31 cf             	xor    %rcx,%rdi
 2f60925:	48 31 c2             	xor    %rax,%rdx
 2f60928:	48 31 f8             	xor    %rdi,%rax
 2f6092b:	48 31 d1             	xor    %rdx,%rcx
 2f6092e:	4c 31 cf             	xor    %r9,%rdi
 2f60931:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60935:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60939:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6093c:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60941:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f60946:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f6094a:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f6094f:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
 2f60956:	00 00 
 2f60958:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6095c:	74 41                	je     2f6099f <<standard::voice::Voice>::generate_samples+0x93f>
 2f6095e:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60962:	49 89 c1             	mov    %rax,%r9
 2f60965:	49 c1 e1 11          	shl    $0x11,%r9
 2f60969:	48 31 cf             	xor    %rcx,%rdi
 2f6096c:	48 31 c2             	xor    %rax,%rdx
 2f6096f:	48 31 f8             	xor    %rdi,%rax
 2f60972:	48 31 d1             	xor    %rdx,%rcx
 2f60975:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60979:	4c 31 cf             	xor    %r9,%rdi
 2f6097c:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60980:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60983:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60988:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f6098d:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60991:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60996:	f2 0f 11 84 24 b0 00 	movsd  %xmm0,0xb0(%rsp)
 2f6099d:	00 00 
 2f6099f:	48 89 8c 1d 10 ff ff 	mov    %rcx,-0xf0(%rbp,%rbx,1)
 2f609a6:	ff 
 2f609a7:	48 89 94 1d 28 ff ff 	mov    %rdx,-0xd8(%rbp,%rbx,1)
 2f609ae:	ff 
 2f609af:	48 89 84 1d 18 ff ff 	mov    %rax,-0xe8(%rbp,%rbx,1)
 2f609b6:	ff 
 2f609b7:	48 89 bc 1d 20 ff ff 	mov    %rdi,-0xe0(%rbp,%rbx,1)
 2f609be:	ff 
 2f609bf:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
 2f609c6:	00 
 2f609c7:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
 2f609cc:	66 0f 28 84 24 80 00 	movapd 0x80(%rsp),%xmm0
 2f609d3:	00 00 
 2f609d5:	66 0f 28 8c 24 90 00 	movapd 0x90(%rsp),%xmm1
 2f609dc:	00 00 
 2f609de:	66 0f 28 94 24 a0 00 	movapd 0xa0(%rsp),%xmm2
 2f609e5:	00 00 
 2f609e7:	66 0f 29 54 24 50    	movapd %xmm2,0x50(%rsp)
 2f609ed:	66 0f 29 4c 24 40    	movapd %xmm1,0x40(%rsp)
 2f609f3:	66 0f 29 44 24 30    	movapd %xmm0,0x30(%rsp)
 2f609f9:	48 89 74 24 68       	mov    %rsi,0x68(%rsp)
 2f609fe:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60a05:	ff 
 2f60a06:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60a0a:	0f 82 c0 04 00 00    	jb     2f60ed0 <<standard::voice::Voice>::generate_samples+0xe70>
 2f60a10:	e9 2e 16 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60a15:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f60a1c:	00 00 00 00 
 2f60a20:	84 c0                	test   %al,%al
 2f60a22:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60a28:	0f 84 32 03 00 00    	je     2f60d60 <<standard::voice::Voice>::generate_samples+0xd00>
 2f60a2e:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60a33:	e8 a8 96 00 00       	call   2f6a0e0 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f60a38:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60a3e:	66 0f 28 3d 7a 59 0a 	movapd -0x2f5a686(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60a45:	fd 
 2f60a46:	f2 44 0f 10 05 61 5f 	movsd  -0x2f5a09f(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60a4d:	0a fd 
 2f60a4f:	f2 44 0f 10 0d 28 60 	movsd  -0x2f59fd8(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f60a56:	0a fd 
 2f60a58:	f2 44 0f 10 3d 77 61 	movsd  -0x2f59e89(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60a5f:	0a fd 
 2f60a61:	66 44 0f 28 35 06 59 	movapd -0x2f5a6fa(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f60a68:	0a fd 
 2f60a6a:	f2 0f 10 35 6e 5f 0a 	movsd  -0x2f5a092(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60a71:	fd 
 2f60a72:	f2 44 0f 10 25 45 5f 	movsd  -0x2f5a0bb(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f60a79:	0a fd 
 2f60a7b:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60a80:	f2 44 0f 10 15 ef 5f 	movsd  -0x2f5a011(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60a87:	0a fd 
 2f60a89:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60a90:	ff 
 2f60a91:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60a95:	0f 82 35 04 00 00    	jb     2f60ed0 <<standard::voice::Voice>::generate_samples+0xe70>
 2f60a9b:	e9 a3 15 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60aa0:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60aa6:	84 c0                	test   %al,%al
 2f60aa8:	75 04                	jne    2f60aae <<standard::voice::Voice>::generate_samples+0xa4e>
 2f60aaa:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60aae:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60ab3:	e8 c8 a2 00 00       	call   2f6ad80 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f60ab8:	f2 44 0f 10 15 b7 5f 	movsd  -0x2f5a049(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60abf:	0a fd 
 2f60ac1:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60ac6:	f2 44 0f 10 25 f1 5e 	movsd  -0x2f5a10f(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f60acd:	0a fd 
 2f60acf:	f2 0f 10 35 09 5f 0a 	movsd  -0x2f5a0f7(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60ad6:	fd 
 2f60ad7:	66 44 0f 28 35 90 58 	movapd -0x2f5a770(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f60ade:	0a fd 
 2f60ae0:	f2 44 0f 10 3d ef 60 	movsd  -0x2f59f11(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60ae7:	0a fd 
 2f60ae9:	f2 44 0f 10 0d 8e 5f 	movsd  -0x2f5a072(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f60af0:	0a fd 
 2f60af2:	f2 44 0f 10 05 b5 5e 	movsd  -0x2f5a14b(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60af9:	0a fd 
 2f60afb:	66 0f 28 3d bd 58 0a 	movapd -0x2f5a743(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60b02:	fd 
 2f60b03:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60b09:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60b10:	ff 
 2f60b11:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60b15:	0f 82 b5 03 00 00    	jb     2f60ed0 <<standard::voice::Voice>::generate_samples+0xe70>
 2f60b1b:	e9 23 15 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60b20:	84 c0                	test   %al,%al
 2f60b22:	0f 84 14 03 00 00    	je     2f60e3c <<standard::voice::Voice>::generate_samples+0xddc>
 2f60b28:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60b2d:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60b33:	e8 98 92 00 00       	call   2f69dd0 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f60b38:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60b3e:	66 0f 28 3d 7a 58 0a 	movapd -0x2f5a786(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60b45:	fd 
 2f60b46:	f2 44 0f 10 3d 89 60 	movsd  -0x2f59f77(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60b4d:	0a fd 
 2f60b4f:	66 44 0f 28 35 18 58 	movapd -0x2f5a7e8(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f60b56:	0a fd 
 2f60b58:	f2 0f 10 35 80 5e 0a 	movsd  -0x2f5a180(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60b5f:	fd 
 2f60b60:	f2 44 0f 10 25 57 5e 	movsd  -0x2f5a1a9(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f60b67:	0a fd 
 2f60b69:	f2 44 0f 10 15 06 5f 	movsd  -0x2f5a0fa(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60b70:	0a fd 
 2f60b72:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60b79:	ff 
 2f60b7a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60b7e:	72 69                	jb     2f60be9 <<standard::voice::Voice>::generate_samples+0xb89>
 2f60b80:	e9 be 14 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60b85:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60b8b:	84 c0                	test   %al,%al
 2f60b8d:	75 04                	jne    2f60b93 <<standard::voice::Voice>::generate_samples+0xb33>
 2f60b8f:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60b93:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60b98:	e8 a3 a1 00 00       	call   2f6ad40 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f60b9d:	f2 44 0f 10 15 d2 5e 	movsd  -0x2f5a12e(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60ba4:	0a fd 
 2f60ba6:	f2 44 0f 10 25 11 5e 	movsd  -0x2f5a1ef(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f60bad:	0a fd 
 2f60baf:	f2 0f 10 35 29 5e 0a 	movsd  -0x2f5a1d7(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f60bb6:	fd 
 2f60bb7:	66 44 0f 28 35 b0 57 	movapd -0x2f5a850(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f60bbe:	0a fd 
 2f60bc0:	f2 44 0f 10 3d 0f 60 	movsd  -0x2f59ff1(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f60bc7:	0a fd 
 2f60bc9:	66 0f 28 3d ef 57 0a 	movapd -0x2f5a811(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60bd0:	fd 
 2f60bd1:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60bd7:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60bde:	ff 
 2f60bdf:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60be3:	0f 83 5a 14 00 00    	jae    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60be9:	48 85 f6             	test   %rsi,%rsi
 2f60bec:	0f 84 de f8 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60bf2:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f60bf9:	ff ff 
 2f60bfb:	f2 0f 58 44 1d 80    	addsd  -0x80(%rbp,%rbx,1),%xmm0
 2f60c01:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60c06:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60c0b:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60c10:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60c14:	f2 0f 11 84 1d 40 fe 	movsd  %xmm0,-0x1c0(%rbp,%rbx,1)
 2f60c1b:	ff ff 
 2f60c1d:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60c21:	0f 84 a9 f8 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60c27:	f2 0f 10 84 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm0
 2f60c2e:	ff ff 
 2f60c30:	f2 0f 58 44 1d 88    	addsd  -0x78(%rbp,%rbx,1),%xmm0
 2f60c36:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60c3b:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60c40:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60c45:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60c49:	f2 0f 11 84 1d 48 fe 	movsd  %xmm0,-0x1b8(%rbp,%rbx,1)
 2f60c50:	ff ff 
 2f60c52:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60c56:	0f 84 74 f8 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60c5c:	f2 0f 10 84 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm0
 2f60c63:	ff ff 
 2f60c65:	f2 0f 58 44 1d 90    	addsd  -0x70(%rbp,%rbx,1),%xmm0
 2f60c6b:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60c70:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60c75:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60c7a:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60c7e:	f2 0f 11 84 1d 50 fe 	movsd  %xmm0,-0x1b0(%rbp,%rbx,1)
 2f60c85:	ff ff 
 2f60c87:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60c8b:	0f 84 3f f8 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60c91:	f2 0f 10 84 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm0
 2f60c98:	ff ff 
 2f60c9a:	f2 0f 58 44 1d 98    	addsd  -0x68(%rbp,%rbx,1),%xmm0
 2f60ca0:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60ca5:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60caa:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60caf:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60cb3:	f2 0f 11 84 1d 58 fe 	movsd  %xmm0,-0x1a8(%rbp,%rbx,1)
 2f60cba:	ff ff 
 2f60cbc:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60cc0:	0f 84 0a f8 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60cc6:	f2 0f 10 84 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm0
 2f60ccd:	ff ff 
 2f60ccf:	f2 0f 58 44 1d a0    	addsd  -0x60(%rbp,%rbx,1),%xmm0
 2f60cd5:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60cda:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60cdf:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60ce4:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60ce8:	f2 0f 11 84 1d 60 fe 	movsd  %xmm0,-0x1a0(%rbp,%rbx,1)
 2f60cef:	ff ff 
 2f60cf1:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60cf5:	0f 84 d5 f7 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60cfb:	f2 0f 10 84 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm0
 2f60d02:	ff ff 
 2f60d04:	f2 0f 58 44 1d a8    	addsd  -0x58(%rbp,%rbx,1),%xmm0
 2f60d0a:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60d0f:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d14:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60d19:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d1d:	f2 0f 11 84 1d 68 fe 	movsd  %xmm0,-0x198(%rbp,%rbx,1)
 2f60d24:	ff ff 
 2f60d26:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60d2a:	0f 84 a0 f7 ff ff    	je     2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60d30:	f2 0f 10 84 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm0
 2f60d37:	ff ff 
 2f60d39:	f2 0f 58 44 1d b0    	addsd  -0x50(%rbp,%rbx,1),%xmm0
 2f60d3f:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60d44:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d49:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60d4e:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d52:	f2 0f 11 84 1d 70 fe 	movsd  %xmm0,-0x190(%rbp,%rbx,1)
 2f60d59:	ff ff 
 2f60d5b:	e9 70 f7 ff ff       	jmp    2f604d0 <<standard::voice::Voice>::generate_samples+0x470>
 2f60d60:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60d67:	ff 
 2f60d68:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f60d6d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60d71:	0f 83 08 13 00 00    	jae    2f6207f <<standard::voice::Voice>::generate_samples+0x201f>
 2f60d77:	48 85 f6             	test   %rsi,%rsi
 2f60d7a:	0f 84 d8 00 00 00    	je     2f60e58 <<standard::voice::Voice>::generate_samples+0xdf8>
 2f60d80:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f60d87:	ff ff 
 2f60d89:	f2 41 0f 59 c4       	mulsd  %xmm12,%xmm0
 2f60d8e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60d92:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f60d96:	66 0f 28 d6          	movapd %xmm6,%xmm2
 2f60d9a:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f60d9e:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f60da3:	89 c1                	mov    %eax,%ecx
 2f60da5:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f60da8:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f60dad:	89 c1                	mov    %eax,%ecx
 2f60daf:	83 e1 01             	and    $0x1,%ecx
 2f60db2:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f60db5:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f60db9:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f60dbd:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f60dc1:	66 41 0f 54 d6       	andpd  %xmm14,%xmm2
 2f60dc6:	f2 41 0f 59 d7       	mulsd  %xmm15,%xmm2
 2f60dcb:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f60dcf:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60dd5:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f60dda:	0f 43 ca             	cmovae %edx,%ecx
 2f60ddd:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60de1:	48 8d 3d 58 e0 82 ff 	lea    -0x7d1fa8(%rip),%rdi        # 278ee40 <standard::oscillator::tables::SINE>
 2f60de8:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f60ded:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f60df3:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f60df7:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f60dfa:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f60dfe:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f60e02:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f60e06:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f60e0a:	83 e0 02             	and    $0x2,%eax
 2f60e0d:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60e10:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f60e14:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f60e19:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f60e1d:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f60e21:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60e25:	66 45 0f 28 ec       	movapd %xmm12,%xmm13
 2f60e2a:	0f 85 be 03 00 00    	jne    2f611ee <<standard::voice::Voice>::generate_samples+0x118e>
 2f60e30:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f60e35:	66 44 0f 28 ee       	movapd %xmm6,%xmm13
 2f60e3a:	eb 29                	jmp    2f60e65 <<standard::voice::Voice>::generate_samples+0xe05>
 2f60e3c:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f60e41:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60e48:	ff 
 2f60e49:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60e4d:	0f 82 96 fd ff ff    	jb     2f60be9 <<standard::voice::Voice>::generate_samples+0xb89>
 2f60e53:	e9 eb 11 00 00       	jmp    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60e58:	66 44 0f 28 ee       	movapd %xmm6,%xmm13
 2f60e5d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60e61:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60e65:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60e69:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60e6d:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f60e71:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60e75:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60e79:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f60e7f:	f2 0f 11 4c 24 38    	movsd  %xmm1,0x38(%rsp)
 2f60e85:	f2 0f 11 54 24 40    	movsd  %xmm2,0x40(%rsp)
 2f60e8b:	f2 0f 11 5c 24 48    	movsd  %xmm3,0x48(%rsp)
 2f60e91:	f2 0f 11 64 24 50    	movsd  %xmm4,0x50(%rsp)
 2f60e97:	f2 0f 11 6c 24 58    	movsd  %xmm5,0x58(%rsp)
 2f60e9d:	f2 0f 11 74 24 60    	movsd  %xmm6,0x60(%rsp)
 2f60ea3:	48 89 74 24 68       	mov    %rsi,0x68(%rsp)
 2f60ea8:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60eae:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f60eb3:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60eba:	ff 
 2f60ebb:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60ebf:	0f 83 7e 11 00 00    	jae    2f62043 <<standard::voice::Voice>::generate_samples+0x1fe3>
 2f60ec5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f60ecc:	00 00 00 00 
 2f60ed0:	48 85 f6             	test   %rsi,%rsi
 2f60ed3:	0f 84 67 01 00 00    	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60ed9:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f60ee0:	ff ff 
 2f60ee2:	f2 0f 58 44 1d 80    	addsd  -0x80(%rbp,%rbx,1),%xmm0
 2f60ee8:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60eed:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60ef2:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60ef7:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60efb:	f2 0f 11 84 1d 40 fe 	movsd  %xmm0,-0x1c0(%rbp,%rbx,1)
 2f60f02:	ff ff 
 2f60f04:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60f08:	0f 84 32 01 00 00    	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60f0e:	f2 0f 10 84 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm0
 2f60f15:	ff ff 
 2f60f17:	f2 0f 58 44 1d 88    	addsd  -0x78(%rbp,%rbx,1),%xmm0
 2f60f1d:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60f22:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60f27:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60f2c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60f30:	f2 0f 11 84 1d 48 fe 	movsd  %xmm0,-0x1b8(%rbp,%rbx,1)
 2f60f37:	ff ff 
 2f60f39:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60f3d:	0f 84 fd 00 00 00    	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60f43:	f2 0f 10 84 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm0
 2f60f4a:	ff ff 
 2f60f4c:	f2 0f 58 44 1d 90    	addsd  -0x70(%rbp,%rbx,1),%xmm0
 2f60f52:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60f57:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60f5c:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60f61:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60f65:	f2 0f 11 84 1d 50 fe 	movsd  %xmm0,-0x1b0(%rbp,%rbx,1)
 2f60f6c:	ff ff 
 2f60f6e:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60f72:	0f 84 c8 00 00 00    	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60f78:	f2 0f 10 84 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm0
 2f60f7f:	ff ff 
 2f60f81:	f2 0f 58 44 1d 98    	addsd  -0x68(%rbp,%rbx,1),%xmm0
 2f60f87:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60f8c:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60f91:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60f96:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60f9a:	f2 0f 11 84 1d 58 fe 	movsd  %xmm0,-0x1a8(%rbp,%rbx,1)
 2f60fa1:	ff ff 
 2f60fa3:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60fa7:	0f 84 93 00 00 00    	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60fad:	f2 0f 10 84 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm0
 2f60fb4:	ff ff 
 2f60fb6:	f2 0f 58 44 1d a0    	addsd  -0x60(%rbp,%rbx,1),%xmm0
 2f60fbc:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60fc1:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60fc6:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60fcb:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60fcf:	f2 0f 11 84 1d 60 fe 	movsd  %xmm0,-0x1a0(%rbp,%rbx,1)
 2f60fd6:	ff ff 
 2f60fd8:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60fdc:	74 62                	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f60fde:	f2 0f 10 84 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm0
 2f60fe5:	ff ff 
 2f60fe7:	f2 0f 58 44 1d a8    	addsd  -0x58(%rbp,%rbx,1),%xmm0
 2f60fed:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60ff2:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60ff7:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60ffc:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61000:	f2 0f 11 84 1d 68 fe 	movsd  %xmm0,-0x198(%rbp,%rbx,1)
 2f61007:	ff ff 
 2f61009:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6100d:	74 31                	je     2f61040 <<standard::voice::Voice>::generate_samples+0xfe0>
 2f6100f:	f2 0f 10 84 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm0
 2f61016:	ff ff 
 2f61018:	f2 0f 58 44 1d b0    	addsd  -0x50(%rbp,%rbx,1),%xmm0
 2f6101e:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61023:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61028:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f6102d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61031:	f2 0f 11 84 1d 70 fe 	movsd  %xmm0,-0x190(%rbp,%rbx,1)
 2f61038:	ff ff 
 2f6103a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f61040:	f2 0f 10 44 24 30    	movsd  0x30(%rsp),%xmm0
 2f61046:	f2 42 0f 59 84 fc 10 	mulsd  -0xbf0(%rsp,%r15,8),%xmm0
 2f6104d:	f4 ff ff 
 2f61050:	f2 43 0f 10 4c fd 00 	movsd  0x0(%r13,%r15,8),%xmm1
 2f61057:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f6105c:	75 06                	jne    2f61064 <<standard::voice::Voice>::generate_samples+0x1004>
 2f6105e:	0f 8b 87 f4 ff ff    	jnp    2f604eb <<standard::voice::Voice>::generate_samples+0x48b>
 2f61064:	48 8b 74 24 68       	mov    0x68(%rsp),%rsi
 2f61069:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6106d:	0f 83 e4 0f 00 00    	jae    2f62057 <<standard::voice::Voice>::generate_samples+0x1ff7>
 2f61073:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f6107a:	48 8d 84 24 e0 00 00 	lea    0xe0(%rsp),%rax
 2f61081:	00 
 2f61082:	48 0f 44 44 24 78    	cmove  0x78(%rsp),%rax
 2f61088:	48 83 fe 07          	cmp    $0x7,%rsi
 2f6108c:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f61091:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f61095:	48 85 f6             	test   %rsi,%rsi
 2f61098:	0f 84 3b 01 00 00    	je     2f611d9 <<standard::voice::Voice>::generate_samples+0x1179>
 2f6109e:	66 0f 10 18          	movupd (%rax),%xmm3
 2f610a2:	f2 0f 10 54 24 30    	movsd  0x30(%rsp),%xmm2
 2f610a8:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f610ac:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
 2f610b0:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f610b4:	66 0f 58 d3          	addpd  %xmm3,%xmm2
 2f610b8:	48 83 fe 01          	cmp    $0x1,%rsi
 2f610bc:	0f 84 1b 01 00 00    	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f610c2:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f610c9:	48 8d 94 24 e0 00 00 	lea    0xe0(%rsp),%rdx
 2f610d0:	00 
 2f610d1:	48 89 d0             	mov    %rdx,%rax
 2f610d4:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
 2f610d9:	48 0f 44 c1          	cmove  %rcx,%rax
 2f610dd:	66 0f 10 58 10       	movupd 0x10(%rax),%xmm3
 2f610e2:	f2 0f 10 64 24 38    	movsd  0x38(%rsp),%xmm4
 2f610e8:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f610ec:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f610f0:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f610f4:	48 83 fe 02          	cmp    $0x2,%rsi
 2f610f8:	0f 84 df 00 00 00    	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f610fe:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61105:	48 89 d0             	mov    %rdx,%rax
 2f61108:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6110c:	66 0f 10 58 20       	movupd 0x20(%rax),%xmm3
 2f61111:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f61117:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6111b:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f6111f:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61123:	48 83 fe 03          	cmp    $0x3,%rsi
 2f61127:	0f 84 b0 00 00 00    	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f6112d:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61134:	48 89 d0             	mov    %rdx,%rax
 2f61137:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6113b:	66 0f 10 58 30       	movupd 0x30(%rax),%xmm3
 2f61140:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f61146:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6114a:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f6114e:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61152:	48 83 fe 04          	cmp    $0x4,%rsi
 2f61156:	0f 84 81 00 00 00    	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f6115c:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61163:	48 89 d0             	mov    %rdx,%rax
 2f61166:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6116a:	66 0f 10 58 40       	movupd 0x40(%rax),%xmm3
 2f6116f:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f61175:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f61179:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f6117d:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61181:	48 83 fe 05          	cmp    $0x5,%rsi
 2f61185:	74 56                	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f61187:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f6118e:	48 89 d0             	mov    %rdx,%rax
 2f61191:	48 0f 44 c1          	cmove  %rcx,%rax
 2f61195:	66 0f 10 58 50       	movupd 0x50(%rax),%xmm3
 2f6119a:	f2 0f 10 64 24 58    	movsd  0x58(%rsp),%xmm4
 2f611a0:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f611a4:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f611a8:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f611ac:	48 83 fe 06          	cmp    $0x6,%rsi
 2f611b0:	74 2b                	je     2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f611b2:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f611b9:	48 89 d0             	mov    %rdx,%rax
 2f611bc:	48 0f 44 c1          	cmove  %rcx,%rax
 2f611c0:	66 0f 10 58 60       	movupd 0x60(%rax),%xmm3
 2f611c5:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f611cb:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f611cf:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f611d3:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f611d7:	eb 04                	jmp    2f611dd <<standard::voice::Voice>::generate_samples+0x117d>
 2f611d9:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f611dd:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f611e1:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f611e5:	66 0f 58 e9          	addpd  %xmm1,%xmm5
 2f611e9:	e9 fd f2 ff ff       	jmp    2f604eb <<standard::voice::Voice>::generate_samples+0x48b>
 2f611ee:	f2 0f 10 8c 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm1
 2f611f5:	ff ff 
 2f611f7:	f2 41 0f 59 cd       	mulsd  %xmm13,%xmm1
 2f611fc:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f61200:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f61204:	66 0f 28 de          	movapd %xmm6,%xmm3
 2f61208:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f6120c:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f61211:	89 c1                	mov    %eax,%ecx
 2f61213:	0f 57 db             	xorps  %xmm3,%xmm3
 2f61216:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f6121b:	89 c1                	mov    %eax,%ecx
 2f6121d:	83 e1 01             	and    $0x1,%ecx
 2f61220:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f61223:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f61227:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f6122b:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f6122f:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f61234:	f2 41 0f 59 df       	mulsd  %xmm15,%xmm3
 2f61239:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f6123d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61243:	0f 43 ca             	cmovae %edx,%ecx
 2f61246:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6124a:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f6124f:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f61255:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f61259:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f6125d:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f61261:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f61265:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f61269:	83 e0 02             	and    $0x2,%eax
 2f6126c:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6126f:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f61273:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61278:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f6127c:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f61280:	48 83 fe 02          	cmp    $0x2,%rsi
 2f61284:	75 0f                	jne    2f61295 <<standard::voice::Voice>::generate_samples+0x1235>
 2f61286:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f6128b:	66 44 0f 28 ee       	movapd %xmm6,%xmm13
 2f61290:	e9 d4 fb ff ff       	jmp    2f60e69 <<standard::voice::Voice>::generate_samples+0xe09>
 2f61295:	f2 0f 10 94 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm2
 2f6129c:	ff ff 
 2f6129e:	f2 41 0f 59 d5       	mulsd  %xmm13,%xmm2
 2f612a3:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f612a7:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f612ab:	66 0f 28 e6          	movapd %xmm6,%xmm4
 2f612af:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f612b3:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f612b8:	89 c1                	mov    %eax,%ecx
 2f612ba:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f612bd:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f612c2:	89 c1                	mov    %eax,%ecx
 2f612c4:	83 e1 01             	and    $0x1,%ecx
 2f612c7:	0f 57 db             	xorps  %xmm3,%xmm3
 2f612ca:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f612ce:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f612d2:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f612d6:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f612db:	f2 41 0f 59 e7       	mulsd  %xmm15,%xmm4
 2f612e0:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f612e4:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f612ea:	0f 43 ca             	cmovae %edx,%ecx
 2f612ed:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f612f1:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f612f6:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f612fc:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f61300:	66 44 0f 28 e6       	movapd %xmm6,%xmm12
 2f61305:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f61309:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f6130d:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f61311:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f61315:	83 e0 02             	and    $0x2,%eax
 2f61318:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f6131b:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f6131f:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f61324:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f61328:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f6132c:	48 83 fe 03          	cmp    $0x3,%rsi
 2f61330:	75 14                	jne    2f61346 <<standard::voice::Voice>::generate_samples+0x12e6>
 2f61332:	66 41 0f 28 e4       	movapd %xmm12,%xmm4
 2f61337:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f6133c:	66 44 0f 28 ec       	movapd %xmm4,%xmm13
 2f61341:	e9 27 fb ff ff       	jmp    2f60e6d <<standard::voice::Voice>::generate_samples+0xe0d>
 2f61346:	f2 0f 10 9c 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm3
 2f6134d:	ff ff 
 2f6134f:	f2 41 0f 59 dd       	mulsd  %xmm13,%xmm3
 2f61354:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f61358:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f6135c:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f61361:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f61365:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f6136a:	89 c1                	mov    %eax,%ecx
 2f6136c:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f6136f:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f61374:	89 c1                	mov    %eax,%ecx
 2f61376:	83 e1 01             	and    $0x1,%ecx
 2f61379:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6137c:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f61380:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f61384:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f61388:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f6138d:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f61392:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f61396:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6139c:	0f 43 ca             	cmovae %edx,%ecx
 2f6139f:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f613a3:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f613a8:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f613ae:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f613b2:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f613b6:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f613ba:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f613be:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f613c2:	83 e0 02             	and    $0x2,%eax
 2f613c5:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f613c8:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f613cc:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f613d1:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f613d5:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f613d9:	48 83 fe 04          	cmp    $0x4,%rsi
 2f613dd:	75 1c                	jne    2f613fb <<standard::voice::Voice>::generate_samples+0x139b>
 2f613df:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f613e4:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f613e9:	66 44 0f 28 ed       	movapd %xmm5,%xmm13
 2f613ee:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f613f2:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f613f6:	e9 35 02 00 00       	jmp    2f61630 <<standard::voice::Voice>::generate_samples+0x15d0>
 2f613fb:	f2 0f 10 a4 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm4
 2f61402:	ff ff 
 2f61404:	f2 41 0f 59 e5       	mulsd  %xmm13,%xmm4
 2f61409:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6140d:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f61411:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f61416:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f6141a:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f6141f:	89 c1                	mov    %eax,%ecx
 2f61421:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f61424:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f61429:	89 c1                	mov    %eax,%ecx
 2f6142b:	83 e1 01             	and    $0x1,%ecx
 2f6142e:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f61431:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f61435:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f61439:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f6143d:	66 41 0f 54 f6       	andpd  %xmm14,%xmm6
 2f61442:	f2 41 0f 59 f7       	mulsd  %xmm15,%xmm6
 2f61447:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f6144b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61451:	0f 43 ca             	cmovae %edx,%ecx
 2f61454:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f61458:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f6145d:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f61463:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f61467:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f6146c:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f61471:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f61475:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f61479:	83 e0 02             	and    $0x2,%eax
 2f6147c:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f6147f:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f61483:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
 2f61488:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f6148c:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f61490:	48 83 fe 05          	cmp    $0x5,%rsi
 2f61494:	75 18                	jne    2f614ae <<standard::voice::Voice>::generate_samples+0x144e>
 2f61496:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f6149b:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f614a0:	66 44 0f 28 ee       	movapd %xmm6,%xmm13
 2f614a5:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f614a9:	e9 79 01 00 00       	jmp    2f61627 <<standard::voice::Voice>::generate_samples+0x15c7>
 2f614ae:	f2 0f 10 ac 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm5
 2f614b5:	ff ff 
 2f614b7:	f2 41 0f 59 ed       	mulsd  %xmm13,%xmm5
 2f614bc:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f614c0:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f614c4:	66 41 0f 28 fc       	movapd %xmm12,%xmm7
 2f614c9:	f2 0f 5d fe          	minsd  %xmm6,%xmm7
 2f614cd:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f614d2:	89 c1                	mov    %eax,%ecx
 2f614d4:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f614d7:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f614dc:	89 c1                	mov    %eax,%ecx
 2f614de:	83 e1 01             	and    $0x1,%ecx
 2f614e1:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f614e4:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f614e8:	f2 0f 5c fd          	subsd  %xmm5,%xmm7
 2f614ec:	f2 0f 58 fe          	addsd  %xmm6,%xmm7
 2f614f0:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f614f5:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f614fa:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f614fe:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61504:	0f 43 ca             	cmovae %edx,%ecx
 2f61507:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6150b:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f61510:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f61517:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
 2f6151c:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f61521:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f61526:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f6152b:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f6152f:	83 e0 02             	and    $0x2,%eax
 2f61532:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f61536:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f6153b:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f61540:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f61545:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f61549:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6154d:	66 45 0f 28 cf       	movapd %xmm15,%xmm9
 2f61552:	75 18                	jne    2f6156c <<standard::voice::Voice>::generate_samples+0x150c>
 2f61554:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f61559:	66 45 0f 28 f9       	movapd %xmm9,%xmm15
 2f6155e:	f2 44 0f 10 2d 79 54 	movsd  -0x2f5ab87(%rip),%xmm13        # 69e0 <__abi_tag+0x66e4>
 2f61565:	0a fd 
 2f61567:	e9 b2 00 00 00       	jmp    2f6161e <<standard::voice::Voice>::generate_samples+0x15be>
 2f6156c:	f2 0f 10 b4 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm6
 2f61573:	ff ff 
 2f61575:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f6157a:	f2 41 0f 59 f5       	mulsd  %xmm13,%xmm6
 2f6157f:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f61583:	f2 0f 5f fe          	maxsd  %xmm6,%xmm7
 2f61587:	f2 44 0f 10 05 50 54 	movsd  -0x2f5abb0(%rip),%xmm8        # 69e0 <__abi_tag+0x66e4>
 2f6158e:	0a fd 
 2f61590:	66 45 0f 28 e8       	movapd %xmm8,%xmm13
 2f61595:	f2 44 0f 5d c7       	minsd  %xmm7,%xmm8
 2f6159a:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f6159f:	89 c1                	mov    %eax,%ecx
 2f615a1:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f615a4:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f615a9:	89 c1                	mov    %eax,%ecx
 2f615ab:	83 e1 01             	and    $0x1,%ecx
 2f615ae:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f615b2:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f615b7:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f615bb:	f2 41 0f 58 f8       	addsd  %xmm8,%xmm7
 2f615c0:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f615c5:	66 45 0f 28 f9       	movapd %xmm9,%xmm15
 2f615ca:	f2 41 0f 59 f9       	mulsd  %xmm9,%xmm7
 2f615cf:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f615d3:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f615d9:	0f 43 ca             	cmovae %edx,%ecx
 2f615dc:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f615e1:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f615e8:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f615ed:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f615f1:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f615f6:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f615fb:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f61600:	83 e0 02             	and    $0x2,%eax
 2f61603:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f61607:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f6160c:	f2 0f 58 fe          	addsd  %xmm6,%xmm7
 2f61610:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f61615:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f6161a:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f6161e:	f2 44 0f 10 0d 59 54 	movsd  -0x2f5aba7(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f61625:	0a fd 
 2f61627:	f2 44 0f 10 05 80 53 	movsd  -0x2f5ac80(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6162e:	0a fd 
 2f61630:	66 0f 28 3d 88 4d 0a 	movapd -0x2f5b278(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61637:	fd 
 2f61638:	e9 3c f8 ff ff       	jmp    2f60e79 <<standard::voice::Voice>::generate_samples+0xe19>
 2f6163d:	0f 1f 00             	nopl   (%rax)
 2f61640:	41 c6 85 47 02 00 00 	movb   $0x0,0x247(%r13)
 2f61647:	00 
 2f61648:	41 c6 85 6f 02 00 00 	movb   $0x0,0x26f(%r13)
 2f6164f:	00 
 2f61650:	41 c6 85 97 02 00 00 	movb   $0x0,0x297(%r13)
 2f61657:	00 
 2f61658:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6165c:	eb 12                	jmp    2f61670 <<standard::voice::Voice>::generate_samples+0x1610>
 2f6165e:	66 90                	xchg   %ax,%ax
 2f61660:	41 0f b6 9d d5 0d 00 	movzbl 0xdd5(%r13),%ebx
 2f61667:	00 
 2f61668:	4c 8b a4 24 c0 00 00 	mov    0xc0(%rsp),%r12
 2f6166f:	00 
 2f61670:	66 0f 28 44 24 20    	movapd 0x20(%rsp),%xmm0
 2f61676:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f6167a:	66 0f 59 c5          	mulpd  %xmm5,%xmm0
 2f6167e:	f2 45 0f 10 ad 28 02 	movsd  0x228(%r13),%xmm13
 2f61685:	00 00 
 2f61687:	f2 45 0f 59 ad 78 0d 	mulsd  0xd78(%r13),%xmm13
 2f6168e:	00 00 
 2f61690:	f2 45 0f 59 ad c0 0d 	mulsd  0xdc0(%r13),%xmm13
 2f61697:	00 00 
 2f61699:	f2 44 0f 5d 2d 56 53 	minsd  -0x2f5acaa(%rip),%xmm13        # 69f8 <__abi_tag+0x66fc>
 2f616a0:	0a fd 
 2f616a2:	84 db                	test   %bl,%bl
 2f616a4:	0f 84 a6 02 00 00    	je     2f61950 <<standard::voice::Voice>::generate_samples+0x18f0>
 2f616aa:	f2 41 0f 10 a5 80 0d 	movsd  0xd80(%r13),%xmm4
 2f616b1:	00 00 
 2f616b3:	66 4c 0f 7e e8       	movq   %xmm13,%rax
 2f616b8:	48 c1 e8 34          	shr    $0x34,%rax
 2f616bc:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f616c1:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f616c6:	0f 92 c0             	setb   %al
 2f616c9:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f616cf:	66 41 0f 54 c6       	andpd  %xmm14,%xmm0
 2f616d4:	66 0f 28 0d 54 4f 0a 	movapd -0x2f5b0ac(%rip),%xmm1        # 6630 <__abi_tag+0x6334>
 2f616db:	fd 
 2f616dc:	f2 0f 10 cc          	movsd  %xmm4,%xmm1
 2f616e0:	66 0f 28 15 d8 50 0a 	movapd -0x2f5af28(%rip),%xmm2        # 67c0 <__abi_tag+0x64c4>
 2f616e7:	fd 
 2f616e8:	66 0f 14 d4          	unpcklpd %xmm4,%xmm2
 2f616ec:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f616f1:	66 0f 28 1d 77 51 0a 	movapd -0x2f5ae89(%rip),%xmm3        # 6870 <__abi_tag+0x6574>
 2f616f8:	fd 
 2f616f9:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f616fd:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f61702:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
 2f61707:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f6170b:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f6170f:	0f 50 c8             	movmskps %xmm0,%ecx
 2f61712:	83 f9 0f             	cmp    $0xf,%ecx
 2f61715:	0f 94 c1             	sete   %cl
 2f61718:	20 c1                	and    %al,%cl
 2f6171a:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6171e:	84 4c 24 06          	test   %cl,0x6(%rsp)
 2f61722:	0f 84 8c 02 00 00    	je     2f619b4 <<standard::voice::Voice>::generate_samples+0x1954>
 2f61728:	44 0f b6 fb          	movzbl %bl,%r15d
 2f6172c:	49 ff cf             	dec    %r15
 2f6172f:	41 f6 c7 01          	test   $0x1,%r15b
 2f61733:	75 17                	jne    2f6174c <<standard::voice::Voice>::generate_samples+0x16ec>
 2f61735:	49 8d 85 00 01 00 00 	lea    0x100(%r13),%rax
 2f6173c:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6173f:	0f 11 00             	movups %xmm0,(%rax)
 2f61742:	49 8d 85 90 01 00 00 	lea    0x190(%r13),%rax
 2f61749:	0f 11 00             	movups %xmm0,(%rax)
 2f6174c:	44 89 fb             	mov    %r15d,%ebx
 2f6174f:	83 e3 01             	and    $0x1,%ebx
 2f61752:	66 0f 28 44 24 20    	movapd 0x20(%rsp),%xmm0
 2f61758:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6175c:	66 0f c2 c1 00       	cmpeqpd %xmm1,%xmm0
 2f61761:	66 0f 50 c0          	movmskpd %xmm0,%eax
 2f61765:	83 f8 03             	cmp    $0x3,%eax
 2f61768:	0f 85 ae 00 00 00    	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f6176e:	f2 41 0f 10 85 b8 00 	movsd  0xb8(%r13),%xmm0
 2f61775:	00 00 
 2f61777:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f6177c:	0f 85 9a 00 00 00    	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f61782:	0f 8a 94 00 00 00    	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f61788:	f2 41 0f 10 85 c0 00 	movsd  0xc0(%r13),%xmm0
 2f6178f:	00 00 
 2f61791:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f61796:	0f 85 80 00 00 00    	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f6179c:	7a 7e                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f6179e:	48 85 db             	test   %rbx,%rbx
 2f617a1:	74 24                	je     2f617c7 <<standard::voice::Voice>::generate_samples+0x1767>
 2f617a3:	f2 41 0f 10 85 00 01 	movsd  0x100(%r13),%xmm0
 2f617aa:	00 00 
 2f617ac:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f617b1:	75 69                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617b3:	7a 67                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617b5:	f2 41 0f 10 85 08 01 	movsd  0x108(%r13),%xmm0
 2f617bc:	00 00 
 2f617be:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f617c3:	75 57                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617c5:	7a 55                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617c7:	f2 41 0f 10 85 48 01 	movsd  0x148(%r13),%xmm0
 2f617ce:	00 00 
 2f617d0:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f617d5:	75 45                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617d7:	7a 43                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617d9:	f2 41 0f 10 85 50 01 	movsd  0x150(%r13),%xmm0
 2f617e0:	00 00 
 2f617e2:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f617e7:	75 33                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617e9:	7a 31                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f617eb:	48 85 db             	test   %rbx,%rbx
 2f617ee:	0f 84 c0 01 00 00    	je     2f619b4 <<standard::voice::Voice>::generate_samples+0x1954>
 2f617f4:	f2 41 0f 10 85 90 01 	movsd  0x190(%r13),%xmm0
 2f617fb:	00 00 
 2f617fd:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f61802:	75 18                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f61804:	7a 16                	jp     2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f61806:	f2 41 0f 10 85 98 01 	movsd  0x198(%r13),%xmm0
 2f6180d:	00 00 
 2f6180f:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f61814:	75 06                	jne    2f6181c <<standard::voice::Voice>::generate_samples+0x17bc>
 2f61816:	0f 8b 98 01 00 00    	jnp    2f619b4 <<standard::voice::Voice>::generate_samples+0x1954>
 2f6181c:	66 0f 29 64 24 10    	movapd %xmm4,0x10(%rsp)
 2f61822:	49 8d 85 80 00 00 00 	lea    0x80(%r13),%rax
 2f61829:	83 38 01             	cmpl   $0x1,(%rax)
 2f6182c:	0f 85 92 01 00 00    	jne    2f619c4 <<standard::voice::Voice>::generate_samples+0x1964>
 2f61832:	f2 41 0f 10 ad 88 00 	movsd  0x88(%r13),%xmm5
 2f61839:	00 00 
 2f6183b:	f2 41 0f 10 a5 90 00 	movsd  0x90(%r13),%xmm4
 2f61842:	00 00 
 2f61844:	f2 41 0f 10 8d 98 00 	movsd  0x98(%r13),%xmm1
 2f6184b:	00 00 
 2f6184d:	f2 41 0f 10 85 a0 00 	movsd  0xa0(%r13),%xmm0
 2f61854:	00 00 
 2f61856:	f2 41 0f 10 9d a8 00 	movsd  0xa8(%r13),%xmm3
 2f6185d:	00 00 
 2f6185f:	f2 41 0f 10 95 b0 00 	movsd  0xb0(%r13),%xmm2
 2f61866:	00 00 
 2f61868:	66 41 0f 2e ed       	ucomisd %xmm13,%xmm5
 2f6186d:	75 1a                	jne    2f61889 <<standard::voice::Voice>::generate_samples+0x1829>
 2f6186f:	7a 18                	jp     2f61889 <<standard::voice::Voice>::generate_samples+0x1829>
 2f61871:	66 0f 2e 64 24 10    	ucomisd 0x10(%rsp),%xmm4
 2f61877:	75 10                	jne    2f61889 <<standard::voice::Voice>::generate_samples+0x1829>
 2f61879:	7a 0e                	jp     2f61889 <<standard::voice::Voice>::generate_samples+0x1829>
 2f6187b:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f61881:	75 06                	jne    2f61889 <<standard::voice::Voice>::generate_samples+0x1829>
 2f61883:	0f 8b 32 02 00 00    	jnp    2f61abb <<standard::voice::Voice>::generate_samples+0x1a5b>
 2f61889:	66 44 0f 28 e6       	movapd %xmm6,%xmm12
 2f6188e:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f61894:	f2 0f 10 3d 7c 53 0a 	movsd  -0x2f5ac84(%rip),%xmm7        # 6c18 <__abi_tag+0x691c>
 2f6189b:	fd 
 2f6189c:	66 0f 28 f7          	movapd %xmm7,%xmm6
 2f618a0:	f2 41 0f 5f f5       	maxsd  %xmm13,%xmm6
 2f618a5:	f2 44 0f 10 15 b2 51 	movsd  -0x2f5ae4e(%rip),%xmm10        # 6a60 <__abi_tag+0x6764>
 2f618ac:	0a fd 
 2f618ae:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f618b3:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f618b7:	0f 85 20 01 00 00    	jne    2f619dd <<standard::voice::Voice>::generate_samples+0x197d>
 2f618bd:	0f 8a 1a 01 00 00    	jp     2f619dd <<standard::voice::Voice>::generate_samples+0x197d>
 2f618c3:	66 0f 28 f7          	movapd %xmm7,%xmm6
 2f618c7:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f618cb:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f618d0:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f618d4:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f618d8:	0f 85 ff 00 00 00    	jne    2f619dd <<standard::voice::Voice>::generate_samples+0x197d>
 2f618de:	0f 8a f9 00 00 00    	jp     2f619dd <<standard::voice::Voice>::generate_samples+0x197d>
 2f618e4:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f618ea:	66 0f 2e e1          	ucomisd %xmm1,%xmm4
 2f618ee:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f618f2:	0f 85 0c 07 00 00    	jne    2f62004 <<standard::voice::Voice>::generate_samples+0x1fa4>
 2f618f8:	0f 8a 06 07 00 00    	jp     2f62004 <<standard::voice::Voice>::generate_samples+0x1fa4>
 2f618fe:	49 c7 85 80 00 00 00 	movq   $0x1,0x80(%r13)
 2f61905:	01 00 00 00 
 2f61909:	f2 45 0f 11 ad 88 00 	movsd  %xmm13,0x88(%r13)
 2f61910:	00 00 
 2f61912:	f2 41 0f 11 a5 90 00 	movsd  %xmm4,0x90(%r13)
 2f61919:	00 00 
 2f6191b:	f2 0f 10 4c 24 08    	movsd  0x8(%rsp),%xmm1
 2f61921:	f2 41 0f 11 8d 98 00 	movsd  %xmm1,0x98(%r13)
 2f61928:	00 00 
 2f6192a:	f2 44 0f 10 15 45 51 	movsd  -0x2f5aebb(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61931:	0a fd 
 2f61933:	66 0f 28 3d 85 4a 0a 	movapd -0x2f5b57b(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f6193a:	fd 
 2f6193b:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f61940:	e9 76 01 00 00       	jmp    2f61abb <<standard::voice::Voice>::generate_samples+0x1a5b>
 2f61945:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f6194c:	00 00 00 00 
 2f61950:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61954:	31 d2                	xor    %edx,%edx
 2f61956:	31 c0                	xor    %eax,%eax
 2f61958:	49 8d b5 80 00 00 00 	lea    0x80(%r13),%rsi
 2f6195f:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f61963:	eb 14                	jmp    2f61979 <<standard::voice::Voice>::generate_samples+0x1919>
 2f61965:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f6196c:	00 00 00 00 
 2f61970:	66 0f 11 42 38       	movupd %xmm0,0x38(%rdx)
 2f61975:	48 83 c2 48          	add    $0x48,%rdx
 2f61979:	48 85 d2             	test   %rdx,%rdx
 2f6197c:	74 05                	je     2f61983 <<standard::voice::Voice>::generate_samples+0x1923>
 2f6197e:	48 39 ca             	cmp    %rcx,%rdx
 2f61981:	75 ed                	jne    2f61970 <<standard::voice::Voice>::generate_samples+0x1910>
 2f61983:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f61989:	74 25                	je     2f619b0 <<standard::voice::Voice>::generate_samples+0x1950>
 2f6198b:	48 8d 14 06          	lea    (%rsi,%rax,1),%rdx
 2f6198f:	48 8d 0c 06          	lea    (%rsi,%rax,1),%rcx
 2f61993:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f6199a:	48 05 90 00 00 00    	add    $0x90,%rax
 2f619a0:	eb ce                	jmp    2f61970 <<standard::voice::Voice>::generate_samples+0x1910>
 2f619a2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f619a9:	1f 84 00 00 00 00 00 
 2f619b0:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f619b4:	41 80 7d 78 01       	cmpb   $0x1,0x78(%r13)
 2f619b9:	0f 84 de 04 00 00    	je     2f61e9d <<standard::voice::Voice>::generate_samples+0x1e3d>
 2f619bf:	e9 1d 05 00 00       	jmp    2f61ee1 <<standard::voice::Voice>::generate_samples+0x1e81>
 2f619c4:	f2 0f 10 05 4c 52 0a 	movsd  -0x2f5adb4(%rip),%xmm0        # 6c18 <__abi_tag+0x691c>
 2f619cb:	fd 
 2f619cc:	f2 41 0f 5f c5       	maxsd  %xmm13,%xmm0
 2f619d1:	f2 0f 10 0d 87 50 0a 	movsd  -0x2f5af79(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f619d8:	fd 
 2f619d9:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f619dd:	f2 0f 5e 4c 24 08    	divsd  0x8(%rsp),%xmm1
 2f619e3:	f2 0f 59 0d 5d 52 0a 	mulsd  -0x2f5ada3(%rip),%xmm1        # 6c48 <__abi_tag+0x694c>
 2f619ea:	fd 
 2f619eb:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f619ef:	f2 44 0f 11 ac 24 b8 	movsd  %xmm13,0xb8(%rsp)
 2f619f6:	00 00 00 
 2f619f9:	ff 15 79 45 05 00    	call   *0x54579(%rip)        # 2fb5f78 <tan@GLIBC_2.2.5>
 2f619ff:	f2 0f 10 6c 24 08    	movsd  0x8(%rsp),%xmm5
 2f61a05:	f2 44 0f 10 05 a2 4f 	movsd  -0x2f5b05e(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f61a0c:	0a fd 
 2f61a0e:	f2 44 0f 10 0d 69 50 	movsd  -0x2f5af97(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f61a15:	0a fd 
 2f61a17:	f2 44 0f 10 3d b8 51 	movsd  -0x2f5ae48(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f61a1e:	0a fd 
 2f61a20:	66 44 0f 28 35 47 49 	movapd -0x2f5b6b9(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f61a27:	0a fd 
 2f61a29:	f2 0f 10 35 af 4f 0a 	movsd  -0x2f5b051(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f61a30:	fd 
 2f61a31:	f2 44 0f 10 ac 24 b8 	movsd  0xb8(%rsp),%xmm13
 2f61a38:	00 00 00 
 2f61a3b:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f61a40:	f2 44 0f 10 15 2f 50 	movsd  -0x2f5afd1(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61a47:	0a fd 
 2f61a49:	66 0f 28 3d 6f 49 0a 	movapd -0x2f5b691(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61a50:	fd 
 2f61a51:	66 0f 28 64 24 10    	movapd 0x10(%rsp),%xmm4
 2f61a57:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f61a5c:	f2 0f 5e dc          	divsd  %xmm4,%xmm3
 2f61a60:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f61a64:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61a68:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f61a6c:	f2 41 0f 58 ca       	addsd  %xmm10,%xmm1
 2f61a71:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f61a76:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f61a7a:	49 c7 85 80 00 00 00 	movq   $0x1,0x80(%r13)
 2f61a81:	01 00 00 00 
 2f61a85:	f2 45 0f 11 ad 88 00 	movsd  %xmm13,0x88(%r13)
 2f61a8c:	00 00 
 2f61a8e:	f2 41 0f 11 a5 90 00 	movsd  %xmm4,0x90(%r13)
 2f61a95:	00 00 
 2f61a97:	f2 41 0f 11 ad 98 00 	movsd  %xmm5,0x98(%r13)
 2f61a9e:	00 00 
 2f61aa0:	f2 41 0f 11 85 a0 00 	movsd  %xmm0,0xa0(%r13)
 2f61aa7:	00 00 
 2f61aa9:	f2 41 0f 11 9d a8 00 	movsd  %xmm3,0xa8(%r13)
 2f61ab0:	00 00 
 2f61ab2:	f2 41 0f 11 95 b0 00 	movsd  %xmm2,0xb0(%r13)
 2f61ab9:	00 00 
 2f61abb:	49 d1 ef             	shr    %r15
 2f61abe:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f61ac2:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f61ac6:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f61aca:	66 44 0f 28 ee       	movapd %xmm6,%xmm13
 2f61acf:	49 83 ff 01          	cmp    $0x1,%r15
 2f61ad3:	0f 84 e0 00 00 00    	je     2f61bb9 <<standard::voice::Voice>::generate_samples+0x1b59>
 2f61ad9:	4d 85 ff             	test   %r15,%r15
 2f61adc:	0f 85 3d 02 00 00    	jne    2f61d1f <<standard::voice::Voice>::generate_samples+0x1cbf>
 2f61ae2:	4c 29 fb             	sub    %r15,%rbx
 2f61ae5:	48 ff c3             	inc    %rbx
 2f61ae8:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
 2f61aec:	49 8d 8d b8 00 00 00 	lea    0xb8(%r13),%rcx
 2f61af3:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f61af7:	66 0f 28 74 24 20    	movapd 0x20(%rsp),%xmm6
 2f61afd:	0f 1f 00             	nopl   (%rax)
 2f61b00:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f61b04:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f61b0b:	00 
 2f61b0c:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f61b11:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f61b18:	00 
 2f61b19:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61b1d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f61b21:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f61b25:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f61b29:	66 0f 59 f2          	mulpd  %xmm2,%xmm6
 2f61b2d:	66 0f 59 f0          	mulpd  %xmm0,%xmm6
 2f61b31:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f61b35:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61b39:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f61b3d:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f61b41:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f61b45:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f61b49:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61b4d:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f61b51:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f61b55:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61b59:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f61b5e:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61b63:	66 44 0f 28 e4       	movapd %xmm4,%xmm12
 2f61b68:	66 45 0f 54 e6       	andpd  %xmm14,%xmm12
 2f61b6d:	66 44 0f c2 e7 02    	cmplepd %xmm7,%xmm12
 2f61b73:	66 44 0f 54 e5       	andpd  %xmm5,%xmm12
 2f61b78:	66 41 0f 54 f4       	andpd  %xmm12,%xmm6
 2f61b7d:	66 41 0f 54 e4       	andpd  %xmm12,%xmm4
 2f61b82:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61b86:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f61b8a:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f61b8e:	66 0f 15 f4          	unpckhpd %xmm4,%xmm6
 2f61b92:	66 0f 11 b0 90 00 00 	movupd %xmm6,0x90(%rax)
 2f61b99:	00 
 2f61b9a:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f61b9f:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f61ba3:	48 83 c0 48          	add    $0x48,%rax
 2f61ba7:	48 ff cb             	dec    %rbx
 2f61baa:	0f 85 50 ff ff ff    	jne    2f61b00 <<standard::voice::Voice>::generate_samples+0x1aa0>
 2f61bb0:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61bb4:	e9 cf 02 00 00       	jmp    2f61e88 <<standard::voice::Voice>::generate_samples+0x1e28>
 2f61bb9:	f2 41 0f 10 a5 b8 00 	movsd  0xb8(%r13),%xmm4
 2f61bc0:	00 00 
 2f61bc2:	f2 41 0f 10 ad c0 00 	movsd  0xc0(%r13),%xmm5
 2f61bc9:	00 00 
 2f61bcb:	66 41 0f 16 a5 48 01 	movhpd 0x148(%r13),%xmm4
 2f61bd2:	00 00 
 2f61bd4:	66 41 0f 16 ad 50 01 	movhpd 0x150(%r13),%xmm5
 2f61bdb:	00 00 
 2f61bdd:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61be1:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f61be5:	66 44 0f 28 64 24 20 	movapd 0x20(%rsp),%xmm12
 2f61bec:	66 44 0f 5c e1       	subpd  %xmm1,%xmm12
 2f61bf1:	66 44 0f 5c e5       	subpd  %xmm5,%xmm12
 2f61bf6:	66 44 0f 59 e2       	mulpd  %xmm2,%xmm12
 2f61bfb:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61bff:	66 41 0f 59 cc       	mulpd  %xmm12,%xmm1
 2f61c04:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f61c08:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61c0c:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
 2f61c10:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f61c14:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f61c18:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f61c1c:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f61c20:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f61c24:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61c28:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f61c2d:	66 0f c2 e7 02       	cmplepd %xmm7,%xmm4
 2f61c32:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61c36:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f61c3b:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61c40:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f61c44:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f61c48:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f61c4c:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61c50:	66 0f 14 e6          	unpcklpd %xmm6,%xmm4
 2f61c54:	66 41 0f 11 a5 b8 00 	movupd %xmm4,0xb8(%r13)
 2f61c5b:	00 00 
 2f61c5d:	66 0f 15 ce          	unpckhpd %xmm6,%xmm1
 2f61c61:	66 41 0f 11 8d 48 01 	movupd %xmm1,0x148(%r13)
 2f61c68:	00 00 
 2f61c6a:	66 41 0f 54 ec       	andpd  %xmm12,%xmm5
 2f61c6f:	48 85 db             	test   %rbx,%rbx
 2f61c72:	0f 84 10 02 00 00    	je     2f61e88 <<standard::voice::Voice>::generate_samples+0x1e28>
 2f61c78:	f2 41 0f 10 a5 00 01 	movsd  0x100(%r13),%xmm4
 2f61c7f:	00 00 
 2f61c81:	66 0f 28 cd          	movapd %xmm5,%xmm1
 2f61c85:	f2 41 0f 10 ad 08 01 	movsd  0x108(%r13),%xmm5
 2f61c8c:	00 00 
 2f61c8e:	66 41 0f 16 a5 90 01 	movhpd 0x190(%r13),%xmm4
 2f61c95:	00 00 
 2f61c97:	66 41 0f 16 ad 98 01 	movhpd 0x198(%r13),%xmm5
 2f61c9e:	00 00 
 2f61ca0:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f61ca4:	66 0f 5c cb          	subpd  %xmm3,%xmm1
 2f61ca8:	66 0f 5c cd          	subpd  %xmm5,%xmm1
 2f61cac:	66 0f 59 d1          	mulpd  %xmm1,%xmm2
 2f61cb0:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61cb4:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f61cb8:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f61cbc:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f61cc0:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f61cc4:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f61cc8:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f61ccc:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f61cd0:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f61cd4:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f61cd8:	66 41 0f 54 de       	andpd  %xmm14,%xmm3
 2f61cdd:	66 0f c2 df 02       	cmplepd %xmm7,%xmm3
 2f61ce2:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61ce6:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f61ceb:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61cf0:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f61cf4:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f61cf8:	66 0f 54 c5          	andpd  %xmm5,%xmm0
 2f61cfc:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f61d00:	66 0f 14 d8          	unpcklpd %xmm0,%xmm3
 2f61d04:	66 41 0f 11 9d 00 01 	movupd %xmm3,0x100(%r13)
 2f61d0b:	00 00 
 2f61d0d:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f61d11:	66 41 0f 11 8d 90 01 	movupd %xmm1,0x190(%r13)
 2f61d18:	00 00 
 2f61d1a:	e9 65 01 00 00       	jmp    2f61e84 <<standard::voice::Voice>::generate_samples+0x1e24>
 2f61d1f:	f2 41 0f 10 8d b8 00 	movsd  0xb8(%r13),%xmm1
 2f61d26:	00 00 
 2f61d28:	f2 41 0f 10 a5 c0 00 	movsd  0xc0(%r13),%xmm4
 2f61d2f:	00 00 
 2f61d31:	66 41 0f 16 8d 48 01 	movhpd 0x148(%r13),%xmm1
 2f61d38:	00 00 
 2f61d3a:	66 41 0f 16 a5 50 01 	movhpd 0x150(%r13),%xmm4
 2f61d41:	00 00 
 2f61d43:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f61d47:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f61d4b:	66 44 0f 28 64 24 20 	movapd 0x20(%rsp),%xmm12
 2f61d52:	66 44 0f 5c e5       	subpd  %xmm5,%xmm12
 2f61d57:	66 44 0f 5c e4       	subpd  %xmm4,%xmm12
 2f61d5c:	66 44 0f 59 e2       	mulpd  %xmm2,%xmm12
 2f61d61:	66 44 0f 59 e0       	mulpd  %xmm0,%xmm12
 2f61d66:	66 44 0f 58 e1       	addpd  %xmm1,%xmm12
 2f61d6b:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61d6f:	66 41 0f 59 ec       	mulpd  %xmm12,%xmm5
 2f61d74:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f61d78:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f61d7d:	66 41 0f 58 f4       	addpd  %xmm12,%xmm6
 2f61d82:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f61d86:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f61d8a:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f61d8e:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f61d92:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f61d97:	66 0f c2 cf 02       	cmplepd %xmm7,%xmm1
 2f61d9c:	66 0f 28 e5          	movapd %xmm5,%xmm4
 2f61da0:	66 41 0f 54 e6       	andpd  %xmm14,%xmm4
 2f61da5:	66 0f c2 e7 02       	cmplepd %xmm7,%xmm4
 2f61daa:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f61dae:	66 0f 54 f4          	andpd  %xmm4,%xmm6
 2f61db2:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f61db6:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f61dba:	66 0f 14 cd          	unpcklpd %xmm5,%xmm1
 2f61dbe:	66 41 0f 11 8d b8 00 	movupd %xmm1,0xb8(%r13)
 2f61dc5:	00 00 
 2f61dc7:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f61dcb:	66 0f 28 ec          	movapd %xmm4,%xmm5
 2f61dcf:	66 41 0f 11 b5 48 01 	movupd %xmm6,0x148(%r13)
 2f61dd6:	00 00 
 2f61dd8:	66 41 0f 54 ec       	andpd  %xmm12,%xmm5
 2f61ddd:	48 85 db             	test   %rbx,%rbx
 2f61de0:	0f 84 a2 00 00 00    	je     2f61e88 <<standard::voice::Voice>::generate_samples+0x1e28>
 2f61de6:	f2 41 0f 10 8d 00 01 	movsd  0x100(%r13),%xmm1
 2f61ded:	00 00 
 2f61def:	f2 41 0f 10 a5 08 01 	movsd  0x108(%r13),%xmm4
 2f61df6:	00 00 
 2f61df8:	66 41 0f 16 8d 90 01 	movhpd 0x190(%r13),%xmm1
 2f61dff:	00 00 
 2f61e01:	66 41 0f 16 a5 98 01 	movhpd 0x198(%r13),%xmm4
 2f61e08:	00 00 
 2f61e0a:	66 0f 59 d9          	mulpd  %xmm1,%xmm3
 2f61e0e:	66 0f 5c eb          	subpd  %xmm3,%xmm5
 2f61e12:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f61e16:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f61e1a:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f61e1e:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f61e22:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f61e26:	66 0f 58 c4          	addpd  %xmm4,%xmm0
 2f61e2a:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f61e2e:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f61e32:	66 0f 5c d9          	subpd  %xmm1,%xmm3
 2f61e36:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f61e3a:	66 0f 5c c4          	subpd  %xmm4,%xmm0
 2f61e3e:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61e42:	66 41 0f 54 ce       	andpd  %xmm14,%xmm1
 2f61e47:	66 0f c2 cf 02       	cmplepd %xmm7,%xmm1
 2f61e4c:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61e50:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f61e55:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61e5a:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f61e5e:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f61e62:	66 0f 54 c5          	andpd  %xmm5,%xmm0
 2f61e66:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61e6a:	66 0f 14 c8          	unpcklpd %xmm0,%xmm1
 2f61e6e:	66 41 0f 11 8d 00 01 	movupd %xmm1,0x100(%r13)
 2f61e75:	00 00 
 2f61e77:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f61e7b:	66 41 0f 11 9d 90 01 	movupd %xmm3,0x190(%r13)
 2f61e82:	00 00 
 2f61e84:	66 0f 54 ea          	andpd  %xmm2,%xmm5
 2f61e88:	f2 44 0f 10 25 2f 4b 	movsd  -0x2f5b4d1(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f61e8f:	0a fd 
 2f61e91:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f61e96:	41 80 7d 78 01       	cmpb   $0x1,0x78(%r13)
 2f61e9b:	75 44                	jne    2f61ee1 <<standard::voice::Voice>::generate_samples+0x1e81>
 2f61e9d:	49 83 7d 00 00       	cmpq   $0x0,0x0(%r13)
 2f61ea2:	74 3d                	je     2f61ee1 <<standard::voice::Voice>::generate_samples+0x1e81>
 2f61ea4:	49 8b 45 60          	mov    0x60(%r13),%rax
 2f61ea8:	49 8b 4d 70          	mov    0x70(%r13),%rcx
 2f61eac:	48 ff c1             	inc    %rcx
 2f61eaf:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
 2f61eb6:	48 0f 44 ca          	cmove  %rdx,%rcx
 2f61eba:	49 89 4d 70          	mov    %rcx,0x70(%r13)
 2f61ebe:	48 83 f8 01          	cmp    $0x1,%rax
 2f61ec2:	0f 86 ca 00 00 00    	jbe    2f61f92 <<standard::voice::Voice>::generate_samples+0x1f32>
 2f61ec8:	48 ff c8             	dec    %rax
 2f61ecb:	49 89 45 60          	mov    %rax,0x60(%r13)
 2f61ecf:	f2 41 0f 10 45 58    	movsd  0x58(%r13),%xmm0
 2f61ed5:	f2 41 0f 58 45 50    	addsd  0x50(%r13),%xmm0
 2f61edb:	f2 41 0f 11 45 50    	movsd  %xmm0,0x50(%r13)
 2f61ee1:	41 80 bd 18 02 00 00 	cmpb   $0x1,0x218(%r13)
 2f61ee8:	01 
 2f61ee9:	0f 85 e7 e2 ff ff    	jne    2f601d6 <<standard::voice::Voice>::generate_samples+0x176>
 2f61eef:	49 83 bd a0 01 00 00 	cmpq   $0x0,0x1a0(%r13)
 2f61ef6:	00 
 2f61ef7:	0f 84 d9 e2 ff ff    	je     2f601d6 <<standard::voice::Voice>::generate_samples+0x176>
 2f61efd:	49 8b 85 00 02 00 00 	mov    0x200(%r13),%rax
 2f61f04:	49 8b 8d 10 02 00 00 	mov    0x210(%r13),%rcx
 2f61f0b:	48 ff c1             	inc    %rcx
 2f61f0e:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
 2f61f15:	48 0f 44 ca          	cmove  %rdx,%rcx
 2f61f19:	49 89 8d 10 02 00 00 	mov    %rcx,0x210(%r13)
 2f61f20:	48 83 f8 01          	cmp    $0x1,%rax
 2f61f24:	0f 87 87 e2 ff ff    	ja     2f601b1 <<standard::voice::Voice>::generate_samples+0x151>
 2f61f2a:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f61f31:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f61f37:	e8 84 cc 00 00       	call   2f6ebc0 <<standard::envelope::Envelope>::refresh_value>
 2f61f3c:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f61f42:	66 0f 28 3d 76 44 0a 	movapd -0x2f5bb8a(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61f49:	fd 
 2f61f4a:	f2 44 0f 10 05 5d 4a 	movsd  -0x2f5b5a3(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f61f51:	0a fd 
 2f61f53:	f2 44 0f 10 0d 24 4b 	movsd  -0x2f5b4dc(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f61f5a:	0a fd 
 2f61f5c:	f2 44 0f 10 3d 73 4c 	movsd  -0x2f5b38d(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f61f63:	0a fd 
 2f61f65:	66 44 0f 28 35 02 44 	movapd -0x2f5bbfe(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f61f6c:	0a fd 
 2f61f6e:	f2 0f 10 35 6a 4a 0a 	movsd  -0x2f5b596(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f61f75:	fd 
 2f61f76:	f2 44 0f 10 25 41 4a 	movsd  -0x2f5b5bf(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f61f7d:	0a fd 
 2f61f7f:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f61f84:	f2 44 0f 10 15 eb 4a 	movsd  -0x2f5b515(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61f8b:	0a fd 
 2f61f8d:	e9 44 e2 ff ff       	jmp    2f601d6 <<standard::voice::Voice>::generate_samples+0x176>
 2f61f92:	4c 89 ef             	mov    %r13,%rdi
 2f61f95:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f61f9b:	e8 20 cc 00 00       	call   2f6ebc0 <<standard::envelope::Envelope>::refresh_value>
 2f61fa0:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f61fa6:	66 0f 28 3d 12 44 0a 	movapd -0x2f5bbee(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61fad:	fd 
 2f61fae:	f2 44 0f 10 05 f9 49 	movsd  -0x2f5b607(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f61fb5:	0a fd 
 2f61fb7:	f2 44 0f 10 0d c0 4a 	movsd  -0x2f5b540(%rip),%xmm9        # 6a80 <__abi_tag+0x6784>
 2f61fbe:	0a fd 
 2f61fc0:	f2 44 0f 10 3d 0f 4c 	movsd  -0x2f5b3f1(%rip),%xmm15        # 6bd8 <__abi_tag+0x68dc>
 2f61fc7:	0a fd 
 2f61fc9:	66 44 0f 28 35 9e 43 	movapd -0x2f5bc62(%rip),%xmm14        # 6370 <__abi_tag+0x6074>
 2f61fd0:	0a fd 
 2f61fd2:	f2 0f 10 35 06 4a 0a 	movsd  -0x2f5b5fa(%rip),%xmm6        # 69e0 <__abi_tag+0x66e4>
 2f61fd9:	fd 
 2f61fda:	f2 44 0f 10 25 dd 49 	movsd  -0x2f5b623(%rip),%xmm12        # 69c0 <__abi_tag+0x66c4>
 2f61fe1:	0a fd 
 2f61fe3:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f61fe8:	f2 44 0f 10 15 87 4a 	movsd  -0x2f5b579(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61fef:	0a fd 
 2f61ff1:	41 80 bd 18 02 00 00 	cmpb   $0x1,0x218(%r13)
 2f61ff8:	01 
 2f61ff9:	0f 84 f0 fe ff ff    	je     2f61eef <<standard::voice::Voice>::generate_samples+0x1e8f>
 2f61fff:	e9 d2 e1 ff ff       	jmp    2f601d6 <<standard::voice::Voice>::generate_samples+0x176>
 2f62004:	f2 0f 10 6c 24 08    	movsd  0x8(%rsp),%xmm5
 2f6200a:	f2 44 0f 10 15 65 4a 	movsd  -0x2f5b59b(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f62011:	0a fd 
 2f62013:	66 0f 28 3d a5 43 0a 	movapd -0x2f5bc5b(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f6201a:	fd 
 2f6201b:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f62020:	e9 32 fa ff ff       	jmp    2f61a57 <<standard::voice::Voice>::generate_samples+0x19f7>
 2f62025:	4c 89 ef             	mov    %r13,%rdi
 2f62028:	e8 53 d1 00 00       	call   2f6f180 <<standard::envelope::Envelope>::apply_note_change>
 2f6202d:	e9 94 e2 ff ff       	jmp    2f602c6 <<standard::voice::Voice>::generate_samples+0x266>
 2f62032:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f62039:	e8 42 d1 00 00       	call   2f6f180 <<standard::envelope::Envelope>::apply_note_change>
 2f6203e:	e9 0f e3 ff ff       	jmp    2f60352 <<standard::voice::Voice>::generate_samples+0x2f2>
 2f62043:	48 8d 0d ae 17 05 00 	lea    0x517ae(%rip),%rcx        # 2fb37f8 <anon.fa87ef9d1408aba02e18f28da21d035b.8.llvm.9590786084640953358>
 2f6204a:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6204f:	31 ff                	xor    %edi,%edi
 2f62051:	ff 15 f9 3e 05 00    	call   *0x53ef9(%rip)        # 2fb5f50 <_DYNAMIC+0x308>
 2f62057:	48 8d 0d b2 14 05 00 	lea    0x514b2(%rip),%rcx        # 2fb3510 <__frame_dummy_init_array_entry+0x210>
 2f6205e:	ba 07 00 00 00       	mov    $0x7,%edx
 2f62063:	31 ff                	xor    %edi,%edi
 2f62065:	ff 15 e5 3e 05 00    	call   *0x53ee5(%rip)        # 2fb5f50 <_DYNAMIC+0x308>
 2f6206b:	48 8d 0d e6 14 05 00 	lea    0x514e6(%rip),%rcx        # 2fb3558 <__frame_dummy_init_array_entry+0x258>
 2f62072:	ba 07 00 00 00       	mov    $0x7,%edx
 2f62077:	31 ff                	xor    %edi,%edi
 2f62079:	ff 15 d1 3e 05 00    	call   *0x53ed1(%rip)        # 2fb5f50 <_DYNAMIC+0x308>
 2f6207f:	48 8d 0d ba 14 05 00 	lea    0x514ba(%rip),%rcx        # 2fb3540 <__frame_dummy_init_array_entry+0x240>
 2f62086:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6208b:	31 ff                	xor    %edi,%edi
 2f6208d:	ff 15 bd 3e 05 00    	call   *0x53ebd(%rip)        # 2fb5f50 <_DYNAMIC+0x308>
 2f62093:	cc                   	int3
 2f62094:	cc                   	int3
 2f62095:	cc                   	int3
 2f62096:	cc                   	int3
 2f62097:	cc                   	int3
 2f62098:	cc                   	int3
 2f62099:	cc                   	int3
 2f6209a:	cc                   	int3
 2f6209b:	cc                   	int3
 2f6209c:	cc                   	int3
 2f6209d:	cc                   	int3
 2f6209e:	cc                   	int3
 2f6209f:	cc                   	int3
