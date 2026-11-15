0000000002f60060 <<standard::voice::Voice>::generate_samples>:
 2f60060:	55                   	push   %rbp
 2f60061:	41 57                	push   %r15
 2f60063:	41 56                	push   %r14
 2f60065:	41 55                	push   %r13
 2f60067:	41 54                	push   %r12
 2f60069:	53                   	push   %rbx
 2f6006a:	48 81 ec 98 01 00 00 	sub    $0x198,%rsp
 2f60071:	48 89 94 24 c0 00 00 	mov    %rdx,0xc0(%rsp)
 2f60078:	00 
 2f60079:	4d 85 c0             	test   %r8,%r8
 2f6007c:	74 4b                	je     2f600c9 <<standard::voice::Voice>::generate_samples+0x69>
 2f6007e:	4d 89 c4             	mov    %r8,%r12
 2f60081:	49 89 ce             	mov    %rcx,%r14
 2f60084:	48 89 f3             	mov    %rsi,%rbx
 2f60087:	49 89 fd             	mov    %rdi,%r13
 2f6008a:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
 2f60091:	00 
 2f60092:	4c 89 ee             	mov    %r13,%rsi
 2f60095:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
 2f6009b:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f600a1:	48 89 da             	mov    %rbx,%rdx
 2f600a4:	48 8b 8c 24 c0 00 00 	mov    0xc0(%rsp),%rcx
 2f600ab:	00 
 2f600ac:	e8 df d7 ff ff       	call   2f5d890 <<standard::voice::Voice>::generate_sample>
 2f600b1:	0f 10 84 24 20 01 00 	movups 0x120(%rsp),%xmm0
 2f600b8:	00 
 2f600b9:	41 0f 11 06          	movups %xmm0,(%r14)
 2f600bd:	f3 0f 7e 44 24 08    	movq   0x8(%rsp),%xmm0
 2f600c3:	49 83 fc 01          	cmp    $0x1,%r12
 2f600c7:	75 12                	jne    2f600db <<standard::voice::Voice>::generate_samples+0x7b>
 2f600c9:	48 81 c4 98 01 00 00 	add    $0x198,%rsp
 2f600d0:	5b                   	pop    %rbx
 2f600d1:	41 5c                	pop    %r12
 2f600d3:	41 5d                	pop    %r13
 2f600d5:	41 5e                	pop    %r14
 2f600d7:	41 5f                	pop    %r15
 2f600d9:	5d                   	pop    %rbp
 2f600da:	c3                   	ret
 2f600db:	49 c1 e4 04          	shl    $0x4,%r12
 2f600df:	4d 01 f4             	add    %r14,%r12
 2f600e2:	49 83 c6 10          	add    $0x10,%r14
 2f600e6:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f600eb:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rcx
 2f600f2:	ff ff 7f 
 2f600f5:	48 21 c1             	and    %rax,%rcx
 2f600f8:	48 ba 00 00 00 00 00 	movabs $0xfff0000000000000,%rdx
 2f600ff:	00 f0 ff 
 2f60102:	48 01 ca             	add    %rcx,%rdx
 2f60105:	48 c1 ea 35          	shr    $0x35,%rdx
 2f60109:	81 fa ff 03 00 00    	cmp    $0x3ff,%edx
 2f6010f:	0f 92 c1             	setb   %cl
 2f60112:	48 85 c0             	test   %rax,%rax
 2f60115:	0f 99 c2             	setns  %dl
 2f60118:	20 ca                	and    %cl,%dl
 2f6011a:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
 2f6011e:	48 be ff ff ff ff ff 	movabs $0xfffffffffffff,%rsi
 2f60125:	ff 0f 00 
 2f60128:	48 39 f1             	cmp    %rsi,%rcx
 2f6012b:	0f 92 c1             	setb   %cl
 2f6012e:	08 d1                	or     %dl,%cl
 2f60130:	88 4c 24 07          	mov    %cl,0x7(%rsp)
 2f60134:	48 c1 e8 34          	shr    $0x34,%rax
 2f60138:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f6013d:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f60142:	0f 92 c0             	setb   %al
 2f60145:	66 0f 2e 05 23 68 0a 	ucomisd -0x2f597dd(%rip),%xmm0        # 6970 <__abi_tag+0x6674>
 2f6014c:	fd 
 2f6014d:	0f 93 c1             	setae  %cl
 2f60150:	20 c1                	and    %al,%cl
 2f60152:	88 4c 24 06          	mov    %cl,0x6(%rsp)
 2f60156:	49 8d ad e0 0c 00 00 	lea    0xce0(%r13),%rbp
 2f6015d:	f2 44 0f 10 15 12 69 	movsd  -0x2f596ee(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60164:	0a fd 
 2f60166:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f6016b:	f2 44 0f 10 0d 4c 68 	movsd  -0x2f597b4(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f60172:	0a fd 
 2f60174:	f2 44 0f 10 25 63 68 	movsd  -0x2f5979d(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f6017b:	0a fd 
 2f6017d:	66 44 0f 28 2d ea 61 	movapd -0x2f59e16(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60184:	0a fd 
 2f60186:	f2 44 0f 10 35 49 6a 	movsd  -0x2f595b7(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f6018d:	0a fd 
 2f6018f:	f2 44 0f 10 3d e8 68 	movsd  -0x2f59718(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60196:	0a fd 
 2f60198:	f2 44 0f 10 05 0f 68 	movsd  -0x2f597f1(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6019f:	0a fd 
 2f601a1:	66 0f 28 3d 17 62 0a 	movapd -0x2f59de9(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f601a8:	fd 
 2f601a9:	4c 89 a4 24 00 01 00 	mov    %r12,0x100(%rsp)
 2f601b0:	00 
 2f601b1:	48 89 9c 24 c8 00 00 	mov    %rbx,0xc8(%rsp)
 2f601b8:	00 
 2f601b9:	eb 3d                	jmp    2f601f8 <<standard::voice::Voice>::generate_samples+0x198>
 2f601bb:	48 ff c8             	dec    %rax
 2f601be:	49 89 85 00 02 00 00 	mov    %rax,0x200(%r13)
 2f601c5:	f2 41 0f 10 85 f8 01 	movsd  0x1f8(%r13),%xmm0
 2f601cc:	00 00 
 2f601ce:	f2 41 0f 58 85 f0 01 	addsd  0x1f0(%r13),%xmm0
 2f601d5:	00 00 
 2f601d7:	f2 41 0f 11 85 f0 01 	movsd  %xmm0,0x1f0(%r13)
 2f601de:	00 00 
 2f601e0:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f601e6:	66 41 0f 11 36       	movupd %xmm6,(%r14)
 2f601eb:	49 83 c6 10          	add    $0x10,%r14
 2f601ef:	4d 39 e6             	cmp    %r12,%r14
 2f601f2:	0f 84 d1 fe ff ff    	je     2f600c9 <<standard::voice::Voice>::generate_samples+0x69>
 2f601f8:	66 41 0f 2e 85 00 0d 	ucomisd 0xd00(%r13),%xmm0
 2f601ff:	00 00 
 2f60201:	75 06                	jne    2f60209 <<standard::voice::Voice>::generate_samples+0x1a9>
 2f60203:	0f 8b 9f 00 00 00    	jnp    2f602a8 <<standard::voice::Voice>::generate_samples+0x248>
 2f60209:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6020d:	80 7c 24 07 00       	cmpb   $0x0,0x7(%rsp)
 2f60212:	74 d2                	je     2f601e6 <<standard::voice::Voice>::generate_samples+0x186>
 2f60214:	f2 41 0f 11 85 00 0d 	movsd  %xmm0,0xd00(%r13)
 2f6021b:	00 00 
 2f6021d:	f2 41 0f 10 8d 08 0d 	movsd  0xd08(%r13),%xmm1
 2f60224:	00 00 
 2f60226:	4c 89 ef             	mov    %r13,%rdi
 2f60229:	49 8d b5 10 0d 00 00 	lea    0xd10(%r13),%rsi
 2f60230:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f60236:	e8 b5 f0 00 00       	call   2f6f2f0 <<standard::envelope::Envelope>::set_input>
 2f6023b:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f60242:	49 8d b5 88 0d 00 00 	lea    0xd88(%r13),%rsi
 2f60249:	f2 0f 10 44 24 08    	movsd  0x8(%rsp),%xmm0
 2f6024f:	f2 0f 10 0d 21 68 0a 	movsd  -0x2f597df(%rip),%xmm1        # 6a78 <__abi_tag+0x677c>
 2f60256:	fd 
 2f60257:	e8 94 f0 00 00       	call   2f6f2f0 <<standard::envelope::Envelope>::set_input>
 2f6025c:	66 0f 28 3d 5c 61 0a 	movapd -0x2f59ea4(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60263:	fd 
 2f60264:	f2 44 0f 10 05 43 67 	movsd  -0x2f598bd(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6026b:	0a fd 
 2f6026d:	f2 44 0f 10 3d 0a 68 	movsd  -0x2f597f6(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60274:	0a fd 
 2f60276:	f2 44 0f 10 35 59 69 	movsd  -0x2f596a7(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f6027d:	0a fd 
 2f6027f:	66 44 0f 28 2d e8 60 	movapd -0x2f59f18(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60286:	0a fd 
 2f60288:	f2 44 0f 10 25 4f 67 	movsd  -0x2f598b1(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f6028f:	0a fd 
 2f60291:	f2 44 0f 10 0d 26 67 	movsd  -0x2f598da(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f60298:	0a fd 
 2f6029a:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f6029f:	f2 44 0f 10 15 d0 67 	movsd  -0x2f59830(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f602a6:	0a fd 
 2f602a8:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f602ac:	49 83 7d 00 00       	cmpq   $0x0,0x0(%r13)
 2f602b1:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f602b5:	74 70                	je     2f60327 <<standard::voice::Voice>::generate_samples+0x2c7>
 2f602b7:	41 80 7d 79 00       	cmpb   $0x0,0x79(%r13)
 2f602bc:	0f 85 1d 1e 00 00    	jne    2f620df <<standard::voice::Voice>::generate_samples+0x207f>
 2f602c2:	49 83 7d 60 00       	cmpq   $0x0,0x60(%r13)
 2f602c7:	75 58                	jne    2f60321 <<standard::voice::Voice>::generate_samples+0x2c1>
 2f602c9:	4c 89 ef             	mov    %r13,%rdi
 2f602cc:	e8 9f e9 00 00       	call   2f6ec70 <<standard::envelope::Envelope>::refresh_value>
 2f602d1:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f602d5:	66 0f 28 3d e3 60 0a 	movapd -0x2f59f1d(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f602dc:	fd 
 2f602dd:	f2 44 0f 10 05 ca 66 	movsd  -0x2f59936(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f602e4:	0a fd 
 2f602e6:	f2 44 0f 10 3d 91 67 	movsd  -0x2f5986f(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f602ed:	0a fd 
 2f602ef:	f2 44 0f 10 35 e0 68 	movsd  -0x2f59720(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f602f6:	0a fd 
 2f602f8:	66 44 0f 28 2d 6f 60 	movapd -0x2f59f91(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f602ff:	0a fd 
 2f60301:	f2 44 0f 10 25 d6 66 	movsd  -0x2f5992a(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f60308:	0a fd 
 2f6030a:	f2 44 0f 10 0d ad 66 	movsd  -0x2f59953(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f60311:	0a fd 
 2f60313:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60318:	f2 44 0f 10 15 57 67 	movsd  -0x2f598a9(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6031f:	0a fd 
 2f60321:	f2 41 0f 10 45 50    	movsd  0x50(%r13),%xmm0
 2f60327:	49 8d 85 a0 01 00 00 	lea    0x1a0(%r13),%rax
 2f6032e:	48 83 38 00          	cmpq   $0x0,(%rax)
 2f60332:	66 0f 29 44 24 70    	movapd %xmm0,0x70(%rsp)
 2f60338:	74 79                	je     2f603b3 <<standard::voice::Voice>::generate_samples+0x353>
 2f6033a:	41 80 bd 19 02 00 00 	cmpb   $0x0,0x219(%r13)
 2f60341:	00 
 2f60342:	0f 85 a4 1d 00 00    	jne    2f620ec <<standard::voice::Voice>::generate_samples+0x208c>
 2f60348:	49 83 bd 00 02 00 00 	cmpq   $0x0,0x200(%r13)
 2f6034f:	00 
 2f60350:	75 58                	jne    2f603aa <<standard::voice::Voice>::generate_samples+0x34a>
 2f60352:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f60359:	e8 12 e9 00 00       	call   2f6ec70 <<standard::envelope::Envelope>::refresh_value>
 2f6035e:	66 0f 28 3d 5a 60 0a 	movapd -0x2f59fa6(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60365:	fd 
 2f60366:	f2 44 0f 10 05 41 66 	movsd  -0x2f599bf(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6036d:	0a fd 
 2f6036f:	f2 44 0f 10 3d 08 67 	movsd  -0x2f598f8(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60376:	0a fd 
 2f60378:	f2 44 0f 10 35 57 68 	movsd  -0x2f597a9(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f6037f:	0a fd 
 2f60381:	66 44 0f 28 2d e6 5f 	movapd -0x2f5a01a(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60388:	0a fd 
 2f6038a:	f2 44 0f 10 25 4d 66 	movsd  -0x2f599b3(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f60391:	0a fd 
 2f60393:	f2 44 0f 10 0d 24 66 	movsd  -0x2f599dc(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f6039a:	0a fd 
 2f6039c:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f603a1:	f2 44 0f 10 15 ce 66 	movsd  -0x2f59932(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f603a8:	0a fd 
 2f603aa:	f2 41 0f 10 8d f0 01 	movsd  0x1f0(%r13),%xmm1
 2f603b1:	00 00 
 2f603b3:	41 0f b6 9d d5 0d 00 	movzbl 0xdd5(%r13),%ebx
 2f603ba:	00 
 2f603bb:	84 db                	test   %bl,%bl
 2f603bd:	0f 84 92 00 00 00    	je     2f60455 <<standard::voice::Voice>::generate_samples+0x3f5>
 2f603c3:	f2 41 0f 59 8d b0 0d 	mulsd  0xdb0(%r13),%xmm1
 2f603ca:	00 00 
 2f603cc:	66 41 0f 2e 8d b8 0d 	ucomisd 0xdb8(%r13),%xmm1
 2f603d3:	00 00 
 2f603d5:	75 02                	jne    2f603d9 <<standard::voice::Voice>::generate_samples+0x379>
 2f603d7:	7b 7c                	jnp    2f60455 <<standard::voice::Voice>::generate_samples+0x3f5>
 2f603d9:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f603dd:	f2 0f 5e 05 4b 67 0a 	divsd  -0x2f598b5(%rip),%xmm0        # 6b30 <__abi_tag+0x6834>
 2f603e4:	fd 
 2f603e5:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f603eb:	ff 15 2f 5c 05 00    	call   *0x55c2f(%rip)        # 2fb6020 <exp2@GLIBC_2.29>
 2f603f1:	66 0f 28 3d c7 5f 0a 	movapd -0x2f5a039(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f603f8:	fd 
 2f603f9:	f2 44 0f 10 05 ae 65 	movsd  -0x2f59a52(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60400:	0a fd 
 2f60402:	f2 44 0f 10 3d 75 66 	movsd  -0x2f5998b(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60409:	0a fd 
 2f6040b:	f2 44 0f 10 35 c4 67 	movsd  -0x2f5983c(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f60412:	0a fd 
 2f60414:	66 44 0f 28 2d 53 5f 	movapd -0x2f5a0ad(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f6041b:	0a fd 
 2f6041d:	f2 44 0f 10 25 ba 65 	movsd  -0x2f59a46(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f60424:	0a fd 
 2f60426:	f2 44 0f 10 0d 91 65 	movsd  -0x2f59a6f(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f6042d:	0a fd 
 2f6042f:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60434:	f2 44 0f 10 15 3b 66 	movsd  -0x2f599c5(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6043b:	0a fd 
 2f6043d:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f60443:	f2 41 0f 11 8d b8 0d 	movsd  %xmm1,0xdb8(%r13)
 2f6044a:	00 00 
 2f6044c:	f2 41 0f 11 85 c0 0d 	movsd  %xmm0,0xdc0(%r13)
 2f60453:	00 00 
 2f60455:	41 80 7d 78 00       	cmpb   $0x0,0x78(%r13)
 2f6045a:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
 2f60461:	00 
 2f60462:	0f 10 00             	movups (%rax),%xmm0
 2f60465:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
 2f6046c:	00 
 2f6046d:	0f 10 00             	movups (%rax),%xmm0
 2f60470:	48 8d 8c 24 30 01 00 	lea    0x130(%rsp),%rcx
 2f60477:	00 
 2f60478:	0f 11 01             	movups %xmm0,(%rcx)
 2f6047b:	0f 10 00             	movups (%rax),%xmm0
 2f6047e:	0f 11 41 10          	movups %xmm0,0x10(%rcx)
 2f60482:	0f 10 00             	movups (%rax),%xmm0
 2f60485:	0f 11 41 20          	movups %xmm0,0x20(%rcx)
 2f60489:	0f 10 00             	movups (%rax),%xmm0
 2f6048c:	0f 11 41 30          	movups %xmm0,0x30(%rcx)
 2f60490:	0f 10 00             	movups (%rax),%xmm0
 2f60493:	0f 11 41 40          	movups %xmm0,0x40(%rcx)
 2f60497:	66 0f 10 00          	movupd (%rax),%xmm0
 2f6049b:	66 0f 11 41 50       	movupd %xmm0,0x50(%rcx)
 2f604a0:	0f 84 8a 12 00 00    	je     2f61730 <<standard::voice::Voice>::generate_samples+0x16d0>
 2f604a6:	48 c7 84 24 08 01 00 	movq   $0x0,0x108(%rsp)
 2f604ad:	00 00 00 00 00 
 2f604b2:	66 41 0f 10 85 d0 0c 	movupd 0xcd0(%r13),%xmm0
 2f604b9:	00 00 
 2f604bb:	66 0f 11 84 24 10 01 	movupd %xmm0,0x110(%rsp)
 2f604c2:	00 00 
 2f604c4:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f604c8:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f604cc:	41 bf 99 01 00 00    	mov    $0x199,%r15d
 2f604d2:	41 bc 97 02 00 00    	mov    $0x297,%r12d
 2f604d8:	31 db                	xor    %ebx,%ebx
 2f604da:	eb 43                	jmp    2f6051f <<standard::voice::Voice>::generate_samples+0x4bf>
 2f604dc:	0f 1f 40 00          	nopl   0x0(%rax)
 2f604e0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f604e4:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f604e9:	f2 44 0f 10 0d ce 64 	movsd  -0x2f59b32(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f604f0:	0a fd 
 2f604f2:	f2 44 0f 10 25 e5 64 	movsd  -0x2f59b1b(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f604f9:	0a fd 
 2f604fb:	f2 44 0f 10 35 d4 66 	movsd  -0x2f5992c(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f60502:	0a fd 
 2f60504:	48 81 c3 a8 fc ff ff 	add    $0xfffffffffffffca8,%rbx
 2f6050b:	49 ff cf             	dec    %r15
 2f6050e:	49 83 c4 d8          	add    $0xffffffffffffffd8,%r12
 2f60512:	48 81 fb f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%rbx
 2f60519:	0f 84 31 12 00 00    	je     2f61750 <<standard::voice::Voice>::generate_samples+0x16f0>
 2f6051f:	43 c6 44 25 00 01    	movb   $0x1,0x0(%r13,%r12,1)
 2f60525:	f2 43 0f 11 44 25 e9 	movsd  %xmm0,-0x17(%r13,%r12,1)
 2f6052c:	48 85 db             	test   %rbx,%rbx
 2f6052f:	74 1f                	je     2f60550 <<standard::voice::Voice>::generate_samples+0x4f0>
 2f60531:	f2 43 0f 10 4c fd 18 	movsd  0x18(%r13,%r15,8),%xmm1
 2f60538:	f2 41 0f c2 cb 04    	cmpneqsd %xmm11,%xmm1
 2f6053e:	66 48 0f 7e c8       	movq   %xmm1,%rax
 2f60543:	83 e0 01             	and    $0x1,%eax
 2f60546:	eb 0a                	jmp    2f60552 <<standard::voice::Voice>::generate_samples+0x4f2>
 2f60548:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 2f6054f:	00 
 2f60550:	31 c0                	xor    %eax,%eax
 2f60552:	43 88 44 25 ff       	mov    %al,-0x1(%r13,%r12,1)
 2f60557:	f2 43 0f 10 4c fd 00 	movsd  0x0(%r13,%r15,8),%xmm1
 2f6055e:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f60563:	0f 85 27 02 00 00    	jne    2f60790 <<standard::voice::Voice>::generate_samples+0x730>
 2f60569:	0f 8a 21 02 00 00    	jp     2f60790 <<standard::voice::Voice>::generate_samples+0x730>
 2f6056f:	f2 42 0f 10 8c fc 50 	movsd  -0xbb0(%rsp,%r15,8),%xmm1
 2f60576:	f4 ff ff 
 2f60579:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f6057e:	0f 85 0c 02 00 00    	jne    2f60790 <<standard::voice::Voice>::generate_samples+0x730>
 2f60584:	0f 8a 06 02 00 00    	jp     2f60790 <<standard::voice::Voice>::generate_samples+0x730>
 2f6058a:	84 c0                	test   %al,%al
 2f6058c:	75 04                	jne    2f60592 <<standard::voice::Voice>::generate_samples+0x532>
 2f6058e:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60592:	4a 8d 34 2b          	lea    (%rbx,%r13,1),%rsi
 2f60596:	48 81 c6 48 09 00 00 	add    $0x948,%rsi
 2f6059d:	43 0f b6 4c 25 fd    	movzbl -0x3(%r13,%r12,1),%ecx
 2f605a3:	88 4c 24 54          	mov    %cl,0x54(%rsp)
 2f605a7:	43 0f b6 54 25 fe    	movzbl -0x2(%r13,%r12,1),%edx
 2f605ad:	88 54 24 55          	mov    %dl,0x55(%rsp)
 2f605b1:	43 8b 54 25 f9       	mov    -0x7(%r13,%r12,1),%edx
 2f605b6:	89 54 24 50          	mov    %edx,0x50(%rsp)
 2f605ba:	66 43 0f 10 4c 25 d9 	movupd -0x27(%r13,%r12,1),%xmm1
 2f605c1:	66 0f 29 4c 24 30    	movapd %xmm1,0x30(%rsp)
 2f605c7:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f605cd:	88 44 24 56          	mov    %al,0x56(%rsp)
 2f605d1:	c6 44 24 57 01       	movb   $0x1,0x57(%rsp)
 2f605d6:	4b 8b 54 25 f1       	mov    -0xf(%r13,%r12,1),%rdx
 2f605db:	48 89 54 24 48       	mov    %rdx,0x48(%rsp)
 2f605e0:	85 c9                	test   %ecx,%ecx
 2f605e2:	0f 84 0c 06 00 00    	je     2f60bf4 <<standard::voice::Voice>::generate_samples+0xb94>
 2f605e8:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f605ee:	83 f9 04             	cmp    $0x4,%ecx
 2f605f1:	0f 85 62 06 00 00    	jne    2f60c59 <<standard::voice::Voice>::generate_samples+0xbf9>
 2f605f7:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f605fc:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60603:	ff 
 2f60604:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60608:	0f 83 17 1b 00 00    	jae    2f62125 <<standard::voice::Voice>::generate_samples+0x20c5>
 2f6060e:	48 85 f6             	test   %rsi,%rsi
 2f60611:	f2 44 0f 10 15 5e 64 	movsd  -0x2f59ba2(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60618:	0a fd 
 2f6061a:	66 44 0f 28 2d 4d 5d 	movapd -0x2f5a2b3(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60621:	0a fd 
 2f60623:	f2 44 0f 10 3d 54 64 	movsd  -0x2f59bac(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f6062a:	0a fd 
 2f6062c:	f2 44 0f 10 05 7b 63 	movsd  -0x2f59c85(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60633:	0a fd 
 2f60635:	66 0f 28 3d 83 5d 0a 	movapd -0x2f5a27d(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f6063c:	fd 
 2f6063d:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60643:	0f 84 54 06 00 00    	je     2f60c9d <<standard::voice::Voice>::generate_samples+0xc3d>
 2f60649:	48 8b 84 1d 10 ff ff 	mov    -0xf0(%rbp,%rbx,1),%rax
 2f60650:	ff 
 2f60651:	48 8b 8c 1d 18 ff ff 	mov    -0xe8(%rbp,%rbx,1),%rcx
 2f60658:	ff 
 2f60659:	49 89 c8             	mov    %rcx,%r8
 2f6065c:	49 c1 e0 11          	shl    $0x11,%r8
 2f60660:	48 8b 94 1d 20 ff ff 	mov    -0xe0(%rbp,%rbx,1),%rdx
 2f60667:	ff 
 2f60668:	48 31 c2             	xor    %rax,%rdx
 2f6066b:	48 89 d7             	mov    %rdx,%rdi
 2f6066e:	48 31 cf             	xor    %rcx,%rdi
 2f60671:	48 33 8c 1d 28 ff ff 	xor    -0xd8(%rbp,%rbx,1),%rcx
 2f60678:	ff 
 2f60679:	48 31 c8             	xor    %rcx,%rax
 2f6067c:	4c 31 c2             	xor    %r8,%rdx
 2f6067f:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60683:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60687:	0f 84 be 00 00 00    	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f6068d:	49 89 f8             	mov    %rdi,%r8
 2f60690:	49 c1 e0 11          	shl    $0x11,%r8
 2f60694:	48 31 c2             	xor    %rax,%rdx
 2f60697:	48 31 f9             	xor    %rdi,%rcx
 2f6069a:	48 31 d7             	xor    %rdx,%rdi
 2f6069d:	48 31 c8             	xor    %rcx,%rax
 2f606a0:	4c 31 c2             	xor    %r8,%rdx
 2f606a3:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f606a7:	48 83 fe 02          	cmp    $0x2,%rsi
 2f606ab:	0f 84 9a 00 00 00    	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f606b1:	49 89 f8             	mov    %rdi,%r8
 2f606b4:	49 c1 e0 11          	shl    $0x11,%r8
 2f606b8:	48 31 c2             	xor    %rax,%rdx
 2f606bb:	48 31 f9             	xor    %rdi,%rcx
 2f606be:	48 31 d7             	xor    %rdx,%rdi
 2f606c1:	48 31 c8             	xor    %rcx,%rax
 2f606c4:	4c 31 c2             	xor    %r8,%rdx
 2f606c7:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f606cb:	48 83 fe 03          	cmp    $0x3,%rsi
 2f606cf:	74 7a                	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f606d1:	49 89 f8             	mov    %rdi,%r8
 2f606d4:	49 c1 e0 11          	shl    $0x11,%r8
 2f606d8:	48 31 c2             	xor    %rax,%rdx
 2f606db:	48 31 f9             	xor    %rdi,%rcx
 2f606de:	48 31 d7             	xor    %rdx,%rdi
 2f606e1:	48 31 c8             	xor    %rcx,%rax
 2f606e4:	4c 31 c2             	xor    %r8,%rdx
 2f606e7:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f606eb:	48 83 fe 04          	cmp    $0x4,%rsi
 2f606ef:	74 5a                	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f606f1:	49 89 f8             	mov    %rdi,%r8
 2f606f4:	49 c1 e0 11          	shl    $0x11,%r8
 2f606f8:	48 31 c2             	xor    %rax,%rdx
 2f606fb:	48 31 f9             	xor    %rdi,%rcx
 2f606fe:	48 31 d7             	xor    %rdx,%rdi
 2f60701:	48 31 c8             	xor    %rcx,%rax
 2f60704:	4c 31 c2             	xor    %r8,%rdx
 2f60707:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6070b:	48 83 fe 05          	cmp    $0x5,%rsi
 2f6070f:	74 3a                	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f60711:	49 89 f8             	mov    %rdi,%r8
 2f60714:	49 c1 e0 11          	shl    $0x11,%r8
 2f60718:	48 31 c2             	xor    %rax,%rdx
 2f6071b:	48 31 f9             	xor    %rdi,%rcx
 2f6071e:	48 31 d7             	xor    %rdx,%rdi
 2f60721:	48 31 c8             	xor    %rcx,%rax
 2f60724:	4c 31 c2             	xor    %r8,%rdx
 2f60727:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6072b:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6072f:	74 1a                	je     2f6074b <<standard::voice::Voice>::generate_samples+0x6eb>
 2f60731:	48 89 fe             	mov    %rdi,%rsi
 2f60734:	48 c1 e6 11          	shl    $0x11,%rsi
 2f60738:	48 31 c2             	xor    %rax,%rdx
 2f6073b:	48 31 f9             	xor    %rdi,%rcx
 2f6073e:	48 31 d7             	xor    %rdx,%rdi
 2f60741:	48 31 c8             	xor    %rcx,%rax
 2f60744:	48 31 f2             	xor    %rsi,%rdx
 2f60747:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f6074b:	48 89 84 1d 10 ff ff 	mov    %rax,-0xf0(%rbp,%rbx,1)
 2f60752:	ff 
 2f60753:	48 89 8c 1d 28 ff ff 	mov    %rcx,-0xd8(%rbp,%rbx,1)
 2f6075a:	ff 
 2f6075b:	48 89 bc 1d 18 ff ff 	mov    %rdi,-0xe8(%rbp,%rbx,1)
 2f60762:	ff 
 2f60763:	48 89 94 1d 20 ff ff 	mov    %rdx,-0xe0(%rbp,%rbx,1)
 2f6076a:	ff 
 2f6076b:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60772:	ff 
 2f60773:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60777:	0f 82 32 05 00 00    	jb     2f60caf <<standard::voice::Voice>::generate_samples+0xc4f>
 2f6077d:	e9 7b 19 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60782:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f60789:	1f 84 00 00 00 00 00 
 2f60790:	84 c0                	test   %al,%al
 2f60792:	75 04                	jne    2f60798 <<standard::voice::Voice>::generate_samples+0x738>
 2f60794:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60798:	4a 8d 34 2b          	lea    (%rbx,%r13,1),%rsi
 2f6079c:	48 81 c6 48 09 00 00 	add    $0x948,%rsi
 2f607a3:	43 0f b6 4c 25 fd    	movzbl -0x3(%r13,%r12,1),%ecx
 2f607a9:	88 8c 24 f4 00 00 00 	mov    %cl,0xf4(%rsp)
 2f607b0:	43 0f b6 54 25 fe    	movzbl -0x2(%r13,%r12,1),%edx
 2f607b6:	88 94 24 f5 00 00 00 	mov    %dl,0xf5(%rsp)
 2f607bd:	43 8b 54 25 f9       	mov    -0x7(%r13,%r12,1),%edx
 2f607c2:	89 94 24 f0 00 00 00 	mov    %edx,0xf0(%rsp)
 2f607c9:	66 43 0f 10 4c 25 d9 	movupd -0x27(%r13,%r12,1),%xmm1
 2f607d0:	66 0f 29 8c 24 d0 00 	movapd %xmm1,0xd0(%rsp)
 2f607d7:	00 00 
 2f607d9:	f2 0f 11 84 24 e0 00 	movsd  %xmm0,0xe0(%rsp)
 2f607e0:	00 00 
 2f607e2:	88 84 24 f6 00 00 00 	mov    %al,0xf6(%rsp)
 2f607e9:	c6 84 24 f7 00 00 00 	movb   $0x1,0xf7(%rsp)
 2f607f0:	01 
 2f607f1:	4b 8b 54 25 f1       	mov    -0xf(%r13,%r12,1),%rdx
 2f607f6:	48 89 94 24 e8 00 00 	mov    %rdx,0xe8(%rsp)
 2f607fd:	00 
 2f607fe:	85 c9                	test   %ecx,%ecx
 2f60800:	0f 84 da 02 00 00    	je     2f60ae0 <<standard::voice::Voice>::generate_samples+0xa80>
 2f60806:	83 f9 04             	cmp    $0x4,%ecx
 2f60809:	0f 85 61 03 00 00    	jne    2f60b70 <<standard::voice::Voice>::generate_samples+0xb10>
 2f6080f:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f60814:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f6081b:	ff 
 2f6081c:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60820:	66 0f 29 44 24 50    	movapd %xmm0,0x50(%rsp)
 2f60826:	66 0f 29 44 24 40    	movapd %xmm0,0x40(%rsp)
 2f6082c:	66 0f 29 44 24 30    	movapd %xmm0,0x30(%rsp)
 2f60832:	48 c7 44 24 60 00 00 	movq   $0x0,0x60(%rsp)
 2f60839:	00 00 
 2f6083b:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6083f:	0f 83 e0 18 00 00    	jae    2f62125 <<standard::voice::Voice>::generate_samples+0x20c5>
 2f60845:	48 85 f6             	test   %rsi,%rsi
 2f60848:	f2 44 0f 10 15 27 62 	movsd  -0x2f59dd9(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f6084f:	0a fd 
 2f60851:	0f 84 2a 02 00 00    	je     2f60a81 <<standard::voice::Voice>::generate_samples+0xa21>
 2f60857:	48 8b 8c 1d 10 ff ff 	mov    -0xf0(%rbp,%rbx,1),%rcx
 2f6085e:	ff 
 2f6085f:	48 8b 84 1d 18 ff ff 	mov    -0xe8(%rbp,%rbx,1),%rax
 2f60866:	ff 
 2f60867:	48 8b 94 1d 28 ff ff 	mov    -0xd8(%rbp,%rbx,1),%rdx
 2f6086e:	ff 
 2f6086f:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60873:	49 89 c1             	mov    %rax,%r9
 2f60876:	49 c1 e1 11          	shl    $0x11,%r9
 2f6087a:	48 8b bc 1d 20 ff ff 	mov    -0xe0(%rbp,%rbx,1),%rdi
 2f60881:	ff 
 2f60882:	48 31 cf             	xor    %rcx,%rdi
 2f60885:	48 31 c2             	xor    %rax,%rdx
 2f60888:	48 31 f8             	xor    %rdi,%rax
 2f6088b:	48 31 d1             	xor    %rdx,%rcx
 2f6088e:	4c 31 cf             	xor    %r9,%rdi
 2f60891:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60895:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60899:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6089c:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f608a1:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f608a6:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f608aa:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f608af:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f608b5:	48 83 fe 01          	cmp    $0x1,%rsi
 2f608b9:	0f 84 a2 01 00 00    	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f608bf:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f608c3:	49 89 c1             	mov    %rax,%r9
 2f608c6:	49 c1 e1 11          	shl    $0x11,%r9
 2f608ca:	48 31 cf             	xor    %rcx,%rdi
 2f608cd:	48 31 c2             	xor    %rax,%rdx
 2f608d0:	48 31 f8             	xor    %rdi,%rax
 2f608d3:	48 31 d1             	xor    %rdx,%rcx
 2f608d6:	4c 31 cf             	xor    %r9,%rdi
 2f608d9:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f608dd:	49 c1 e8 0b          	shr    $0xb,%r8
 2f608e1:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f608e4:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f608e9:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f608ee:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f608f2:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f608f7:	f2 0f 11 44 24 38    	movsd  %xmm0,0x38(%rsp)
 2f608fd:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60901:	0f 84 5a 01 00 00    	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f60907:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6090b:	49 89 c1             	mov    %rax,%r9
 2f6090e:	49 c1 e1 11          	shl    $0x11,%r9
 2f60912:	48 31 cf             	xor    %rcx,%rdi
 2f60915:	48 31 c2             	xor    %rax,%rdx
 2f60918:	48 31 f8             	xor    %rdi,%rax
 2f6091b:	48 31 d1             	xor    %rdx,%rcx
 2f6091e:	4c 31 cf             	xor    %r9,%rdi
 2f60921:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60925:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60929:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6092c:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60931:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f60936:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f6093a:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f6093f:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
 2f60945:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60949:	0f 84 12 01 00 00    	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f6094f:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60953:	49 89 c1             	mov    %rax,%r9
 2f60956:	49 c1 e1 11          	shl    $0x11,%r9
 2f6095a:	48 31 cf             	xor    %rcx,%rdi
 2f6095d:	48 31 c2             	xor    %rax,%rdx
 2f60960:	48 31 f8             	xor    %rdi,%rax
 2f60963:	48 31 d1             	xor    %rdx,%rcx
 2f60966:	4c 31 cf             	xor    %r9,%rdi
 2f60969:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f6096d:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60971:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60974:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60979:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f6097e:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60982:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60987:	f2 0f 11 44 24 48    	movsd  %xmm0,0x48(%rsp)
 2f6098d:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60991:	0f 84 ca 00 00 00    	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f60997:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6099b:	49 89 c1             	mov    %rax,%r9
 2f6099e:	49 c1 e1 11          	shl    $0x11,%r9
 2f609a2:	48 31 cf             	xor    %rcx,%rdi
 2f609a5:	48 31 c2             	xor    %rax,%rdx
 2f609a8:	48 31 f8             	xor    %rdi,%rax
 2f609ab:	48 31 d1             	xor    %rdx,%rcx
 2f609ae:	4c 31 cf             	xor    %r9,%rdi
 2f609b1:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f609b5:	49 c1 e8 0b          	shr    $0xb,%r8
 2f609b9:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f609bc:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f609c1:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f609c6:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f609ca:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f609cf:	f2 0f 11 44 24 50    	movsd  %xmm0,0x50(%rsp)
 2f609d5:	48 83 fe 05          	cmp    $0x5,%rsi
 2f609d9:	0f 84 82 00 00 00    	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f609df:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f609e3:	49 89 c1             	mov    %rax,%r9
 2f609e6:	49 c1 e1 11          	shl    $0x11,%r9
 2f609ea:	48 31 cf             	xor    %rcx,%rdi
 2f609ed:	48 31 c2             	xor    %rax,%rdx
 2f609f0:	48 31 f8             	xor    %rdi,%rax
 2f609f3:	48 31 d1             	xor    %rdx,%rcx
 2f609f6:	4c 31 cf             	xor    %r9,%rdi
 2f609f9:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f609fd:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60a01:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60a04:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60a09:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f60a0e:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60a12:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60a17:	f2 0f 11 44 24 58    	movsd  %xmm0,0x58(%rsp)
 2f60a1d:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60a21:	74 3e                	je     2f60a61 <<standard::voice::Voice>::generate_samples+0xa01>
 2f60a23:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60a27:	49 89 c1             	mov    %rax,%r9
 2f60a2a:	49 c1 e1 11          	shl    $0x11,%r9
 2f60a2e:	48 31 cf             	xor    %rcx,%rdi
 2f60a31:	48 31 c2             	xor    %rax,%rdx
 2f60a34:	48 31 f8             	xor    %rdi,%rax
 2f60a37:	48 31 d1             	xor    %rdx,%rcx
 2f60a3a:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60a3e:	4c 31 cf             	xor    %r9,%rdi
 2f60a41:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60a45:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60a48:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60a4d:	f2 41 0f 59 c7       	mulsd  %xmm15,%xmm0
 2f60a52:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60a56:	f2 41 0f 58 c0       	addsd  %xmm8,%xmm0
 2f60a5b:	f2 0f 11 44 24 60    	movsd  %xmm0,0x60(%rsp)
 2f60a61:	48 89 8c 1d 10 ff ff 	mov    %rcx,-0xf0(%rbp,%rbx,1)
 2f60a68:	ff 
 2f60a69:	48 89 94 1d 28 ff ff 	mov    %rdx,-0xd8(%rbp,%rbx,1)
 2f60a70:	ff 
 2f60a71:	48 89 84 1d 18 ff ff 	mov    %rax,-0xe8(%rbp,%rbx,1)
 2f60a78:	ff 
 2f60a79:	48 89 bc 1d 20 ff ff 	mov    %rdi,-0xe0(%rbp,%rbx,1)
 2f60a80:	ff 
 2f60a81:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
 2f60a86:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
 2f60a8d:	00 
 2f60a8e:	66 0f 28 44 24 30    	movapd 0x30(%rsp),%xmm0
 2f60a94:	66 0f 28 4c 24 40    	movapd 0x40(%rsp),%xmm1
 2f60a9a:	66 0f 28 54 24 50    	movapd 0x50(%rsp),%xmm2
 2f60aa0:	66 0f 29 94 24 a0 00 	movapd %xmm2,0xa0(%rsp)
 2f60aa7:	00 00 
 2f60aa9:	66 0f 29 8c 24 90 00 	movapd %xmm1,0x90(%rsp)
 2f60ab0:	00 00 
 2f60ab2:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f60ab9:	00 00 
 2f60abb:	48 89 b4 24 b8 00 00 	mov    %rsi,0xb8(%rsp)
 2f60ac2:	00 
 2f60ac3:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60aca:	ff 
 2f60acb:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60acf:	0f 82 3b 06 00 00    	jb     2f61110 <<standard::voice::Voice>::generate_samples+0x10b0>
 2f60ad5:	e9 23 16 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60ada:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f60ae0:	84 c0                	test   %al,%al
 2f60ae2:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60ae8:	0f 84 38 03 00 00    	je     2f60e26 <<standard::voice::Voice>::generate_samples+0xdc6>
 2f60aee:	48 8d bc 24 80 00 00 	lea    0x80(%rsp),%rdi
 2f60af5:	00 
 2f60af6:	48 8d 94 24 d0 00 00 	lea    0xd0(%rsp),%rdx
 2f60afd:	00 
 2f60afe:	e8 8d 96 00 00       	call   2f6a190 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f60b03:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60b09:	66 0f 28 3d af 58 0a 	movapd -0x2f5a751(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60b10:	fd 
 2f60b11:	f2 44 0f 10 35 be 60 	movsd  -0x2f59f42(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f60b18:	0a fd 
 2f60b1a:	66 44 0f 28 2d 4d 58 	movapd -0x2f5a7b3(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60b21:	0a fd 
 2f60b23:	f2 44 0f 10 25 b4 5e 	movsd  -0x2f5a14c(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f60b2a:	0a fd 
 2f60b2c:	f2 44 0f 10 0d 8b 5e 	movsd  -0x2f5a175(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f60b33:	0a fd 
 2f60b35:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60b3a:	f2 44 0f 10 15 35 5f 	movsd  -0x2f5a0cb(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60b41:	0a fd 
 2f60b43:	f2 44 0f 10 3d 34 5f 	movsd  -0x2f5a0cc(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60b4a:	0a fd 
 2f60b4c:	f2 44 0f 10 05 5b 5e 	movsd  -0x2f5a1a5(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60b53:	0a fd 
 2f60b55:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60b5c:	ff 
 2f60b5d:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60b61:	0f 82 a9 05 00 00    	jb     2f61110 <<standard::voice::Voice>::generate_samples+0x10b0>
 2f60b67:	e9 91 15 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60b6c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f60b70:	48 8d bc 24 80 00 00 	lea    0x80(%rsp),%rdi
 2f60b77:	00 
 2f60b78:	48 8d 94 24 d0 00 00 	lea    0xd0(%rsp),%rdx
 2f60b7f:	00 
 2f60b80:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60b86:	e8 a5 a2 00 00       	call   2f6ae30 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f60b8b:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60b91:	66 0f 28 3d 27 58 0a 	movapd -0x2f5a7d9(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60b98:	fd 
 2f60b99:	f2 44 0f 10 05 0e 5e 	movsd  -0x2f5a1f2(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60ba0:	0a fd 
 2f60ba2:	f2 44 0f 10 3d d5 5e 	movsd  -0x2f5a12b(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60ba9:	0a fd 
 2f60bab:	f2 44 0f 10 35 24 60 	movsd  -0x2f59fdc(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f60bb2:	0a fd 
 2f60bb4:	66 44 0f 28 2d b3 57 	movapd -0x2f5a84d(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60bbb:	0a fd 
 2f60bbd:	f2 44 0f 10 25 1a 5e 	movsd  -0x2f5a1e6(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f60bc4:	0a fd 
 2f60bc6:	f2 44 0f 10 0d f1 5d 	movsd  -0x2f5a20f(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f60bcd:	0a fd 
 2f60bcf:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f60bd4:	f2 44 0f 10 15 9b 5e 	movsd  -0x2f5a165(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60bdb:	0a fd 
 2f60bdd:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60be4:	ff 
 2f60be5:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60be9:	0f 82 21 05 00 00    	jb     2f61110 <<standard::voice::Voice>::generate_samples+0x10b0>
 2f60bef:	e9 09 15 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60bf4:	84 c0                	test   %al,%al
 2f60bf6:	0f 84 0e 03 00 00    	je     2f60f0a <<standard::voice::Voice>::generate_samples+0xeaa>
 2f60bfc:	48 8d bc 24 80 00 00 	lea    0x80(%rsp),%rdi
 2f60c03:	00 
 2f60c04:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
 2f60c09:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f60c0f:	e8 6c 92 00 00       	call   2f69e80 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f60c14:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60c1a:	66 0f 28 3d 9e 57 0a 	movapd -0x2f5a862(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60c21:	fd 
 2f60c22:	f2 44 0f 10 05 85 5d 	movsd  -0x2f5a27b(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60c29:	0a fd 
 2f60c2b:	f2 44 0f 10 3d 4c 5e 	movsd  -0x2f5a1b4(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60c32:	0a fd 
 2f60c34:	66 44 0f 28 2d 33 57 	movapd -0x2f5a8cd(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60c3b:	0a fd 
 2f60c3d:	f2 44 0f 10 15 32 5e 	movsd  -0x2f5a1ce(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60c44:	0a fd 
 2f60c46:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60c4d:	ff 
 2f60c4e:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60c52:	72 5b                	jb     2f60caf <<standard::voice::Voice>::generate_samples+0xc4f>
 2f60c54:	e9 a4 14 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60c59:	48 8d bc 24 80 00 00 	lea    0x80(%rsp),%rdi
 2f60c60:	00 
 2f60c61:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
 2f60c66:	e8 85 a1 00 00       	call   2f6adf0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f60c6b:	f2 44 0f 10 15 04 5e 	movsd  -0x2f5a1fc(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f60c72:	0a fd 
 2f60c74:	66 44 0f 28 2d f3 56 	movapd -0x2f5a90d(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f60c7b:	0a fd 
 2f60c7d:	f2 44 0f 10 3d fa 5d 	movsd  -0x2f5a206(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60c84:	0a fd 
 2f60c86:	f2 44 0f 10 05 21 5d 	movsd  -0x2f5a2df(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60c8d:	0a fd 
 2f60c8f:	66 0f 28 3d 29 57 0a 	movapd -0x2f5a8d7(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f60c96:	fd 
 2f60c97:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f60c9d:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60ca4:	ff 
 2f60ca5:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60ca9:	0f 83 4e 14 00 00    	jae    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60caf:	48 85 f6             	test   %rsi,%rsi
 2f60cb2:	0f 84 28 f8 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60cb8:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f60cbf:	ff ff 
 2f60cc1:	f2 0f 58 44 1d 80    	addsd  -0x80(%rbp,%rbx,1),%xmm0
 2f60cc7:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60ccc:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60cd1:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60cd6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60cda:	f2 0f 11 84 1d 40 fe 	movsd  %xmm0,-0x1c0(%rbp,%rbx,1)
 2f60ce1:	ff ff 
 2f60ce3:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60ce7:	0f 84 f3 f7 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60ced:	f2 0f 10 84 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm0
 2f60cf4:	ff ff 
 2f60cf6:	f2 0f 58 44 1d 88    	addsd  -0x78(%rbp,%rbx,1),%xmm0
 2f60cfc:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60d01:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d06:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60d0b:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d0f:	f2 0f 11 84 1d 48 fe 	movsd  %xmm0,-0x1b8(%rbp,%rbx,1)
 2f60d16:	ff ff 
 2f60d18:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60d1c:	0f 84 be f7 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60d22:	f2 0f 10 84 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm0
 2f60d29:	ff ff 
 2f60d2b:	f2 0f 58 44 1d 90    	addsd  -0x70(%rbp,%rbx,1),%xmm0
 2f60d31:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60d36:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d3b:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60d40:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d44:	f2 0f 11 84 1d 50 fe 	movsd  %xmm0,-0x1b0(%rbp,%rbx,1)
 2f60d4b:	ff ff 
 2f60d4d:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60d51:	0f 84 89 f7 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60d57:	f2 0f 10 84 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm0
 2f60d5e:	ff ff 
 2f60d60:	f2 0f 58 44 1d 98    	addsd  -0x68(%rbp,%rbx,1),%xmm0
 2f60d66:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60d6b:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d70:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60d75:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d79:	f2 0f 11 84 1d 58 fe 	movsd  %xmm0,-0x1a8(%rbp,%rbx,1)
 2f60d80:	ff ff 
 2f60d82:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60d86:	0f 84 54 f7 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60d8c:	f2 0f 10 84 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm0
 2f60d93:	ff ff 
 2f60d95:	f2 0f 58 44 1d a0    	addsd  -0x60(%rbp,%rbx,1),%xmm0
 2f60d9b:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60da0:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60da5:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60daa:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60dae:	f2 0f 11 84 1d 60 fe 	movsd  %xmm0,-0x1a0(%rbp,%rbx,1)
 2f60db5:	ff ff 
 2f60db7:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60dbb:	0f 84 1f f7 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60dc1:	f2 0f 10 84 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm0
 2f60dc8:	ff ff 
 2f60dca:	f2 0f 58 44 1d a8    	addsd  -0x58(%rbp,%rbx,1),%xmm0
 2f60dd0:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60dd5:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60dda:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60ddf:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60de3:	f2 0f 11 84 1d 68 fe 	movsd  %xmm0,-0x198(%rbp,%rbx,1)
 2f60dea:	ff ff 
 2f60dec:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60df0:	0f 84 ea f6 ff ff    	je     2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60df6:	f2 0f 10 84 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm0
 2f60dfd:	ff ff 
 2f60dff:	f2 0f 58 44 1d b0    	addsd  -0x50(%rbp,%rbx,1),%xmm0
 2f60e05:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60e0a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60e0f:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f60e14:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60e18:	f2 0f 11 84 1d 70 fe 	movsd  %xmm0,-0x190(%rbp,%rbx,1)
 2f60e1f:	ff ff 
 2f60e21:	e9 ba f6 ff ff       	jmp    2f604e0 <<standard::voice::Voice>::generate_samples+0x480>
 2f60e26:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60e2d:	ff 
 2f60e2e:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f60e33:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60e37:	0f 83 fc 12 00 00    	jae    2f62139 <<standard::voice::Voice>::generate_samples+0x20d9>
 2f60e3d:	48 85 f6             	test   %rsi,%rsi
 2f60e40:	0f 84 e0 00 00 00    	je     2f60f26 <<standard::voice::Voice>::generate_samples+0xec6>
 2f60e46:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f60e4d:	ff ff 
 2f60e4f:	f2 41 0f 59 c1       	mulsd  %xmm9,%xmm0
 2f60e54:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60e58:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f60e5c:	66 41 0f 28 d4       	movapd %xmm12,%xmm2
 2f60e61:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f60e65:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f60e6a:	89 c1                	mov    %eax,%ecx
 2f60e6c:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f60e6f:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f60e74:	89 c1                	mov    %eax,%ecx
 2f60e76:	83 e1 01             	and    $0x1,%ecx
 2f60e79:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f60e7c:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f60e80:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f60e84:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f60e88:	66 41 0f 54 d5       	andpd  %xmm13,%xmm2
 2f60e8d:	f2 41 0f 59 d6       	mulsd  %xmm14,%xmm2
 2f60e92:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f60e96:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60e9c:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f60ea1:	0f 43 ca             	cmovae %edx,%ecx
 2f60ea4:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60ea8:	48 8d 3d 91 df 82 ff 	lea    -0x7d206f(%rip),%rdi        # 278ee40 <standard::oscillator::tables::SINE>
 2f60eaf:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f60eb4:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f60eba:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f60ebe:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f60ec2:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f60ec6:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f60eca:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f60ece:	83 e0 02             	and    $0x2,%eax
 2f60ed1:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60ed4:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f60ed8:	66 41 0f 28 c2       	movapd %xmm10,%xmm0
 2f60edd:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f60ee1:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f60ee5:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60ee9:	f2 44 0f 10 3d 8e 5b 	movsd  -0x2f5a472(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60ef0:	0a fd 
 2f60ef2:	f2 44 0f 10 05 b5 5a 	movsd  -0x2f5a54b(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60ef9:	0a fd 
 2f60efb:	75 5c                	jne    2f60f59 <<standard::voice::Voice>::generate_samples+0xef9>
 2f60efd:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60f01:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60f05:	e9 8e 01 00 00       	jmp    2f61098 <<standard::voice::Voice>::generate_samples+0x1038>
 2f60f0a:	c6 44 1d b8 00       	movb   $0x0,-0x48(%rbp,%rbx,1)
 2f60f0f:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f60f16:	ff 
 2f60f17:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60f1b:	0f 82 8e fd ff ff    	jb     2f60caf <<standard::voice::Voice>::generate_samples+0xc4f>
 2f60f21:	e9 d7 11 00 00       	jmp    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f60f26:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60f2a:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60f2e:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60f32:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60f36:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f60f3a:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60f3e:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60f42:	f2 44 0f 10 3d 35 5b 	movsd  -0x2f5a4cb(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f60f49:	0a fd 
 2f60f4b:	f2 44 0f 10 05 5c 5a 	movsd  -0x2f5a5a4(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f60f52:	0a fd 
 2f60f54:	e9 4b 01 00 00       	jmp    2f610a4 <<standard::voice::Voice>::generate_samples+0x1044>
 2f60f59:	f2 0f 10 8c 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm1
 2f60f60:	ff ff 
 2f60f62:	f2 41 0f 59 c9       	mulsd  %xmm9,%xmm1
 2f60f67:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60f6b:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f60f6f:	66 41 0f 28 dc       	movapd %xmm12,%xmm3
 2f60f74:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f60f78:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f60f7d:	89 c1                	mov    %eax,%ecx
 2f60f7f:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60f82:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f60f87:	89 c1                	mov    %eax,%ecx
 2f60f89:	83 e1 01             	and    $0x1,%ecx
 2f60f8c:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f60f8f:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f60f93:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f60f97:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f60f9b:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f60fa0:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f60fa5:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f60fa9:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60faf:	0f 43 ca             	cmovae %edx,%ecx
 2f60fb2:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60fb6:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f60fbb:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f60fc1:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f60fc5:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f60fc9:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f60fcd:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f60fd1:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f60fd5:	83 e0 02             	and    $0x2,%eax
 2f60fd8:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f60fdb:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f60fdf:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f60fe4:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f60fe8:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f60fec:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60ff0:	75 09                	jne    2f60ffb <<standard::voice::Voice>::generate_samples+0xf9b>
 2f60ff2:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60ff6:	e9 9d 00 00 00       	jmp    2f61098 <<standard::voice::Voice>::generate_samples+0x1038>
 2f60ffb:	f2 0f 10 94 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm2
 2f61002:	ff ff 
 2f61004:	f2 41 0f 59 d1       	mulsd  %xmm9,%xmm2
 2f61009:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6100d:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f61011:	66 41 0f 28 e4       	movapd %xmm12,%xmm4
 2f61016:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f6101a:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f6101f:	89 c1                	mov    %eax,%ecx
 2f61021:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f61024:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f61029:	89 c1                	mov    %eax,%ecx
 2f6102b:	83 e1 01             	and    $0x1,%ecx
 2f6102e:	0f 57 db             	xorps  %xmm3,%xmm3
 2f61031:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f61035:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f61039:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f6103d:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f61042:	f2 41 0f 59 e6       	mulsd  %xmm14,%xmm4
 2f61047:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f6104b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61051:	0f 43 ca             	cmovae %edx,%ecx
 2f61054:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f61058:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f6105d:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f61063:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f61067:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f6106b:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f6106f:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f61073:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f61077:	83 e0 02             	and    $0x2,%eax
 2f6107a:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f6107d:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f61081:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f61086:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f6108a:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f6108e:	48 83 fe 03          	cmp    $0x3,%rsi
 2f61092:	0f 85 b7 03 00 00    	jne    2f6144f <<standard::voice::Voice>::generate_samples+0x13ef>
 2f61098:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6109c:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f610a0:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f610a4:	f2 0f 11 84 24 80 00 	movsd  %xmm0,0x80(%rsp)
 2f610ab:	00 00 
 2f610ad:	f2 0f 11 8c 24 88 00 	movsd  %xmm1,0x88(%rsp)
 2f610b4:	00 00 
 2f610b6:	f2 0f 11 94 24 90 00 	movsd  %xmm2,0x90(%rsp)
 2f610bd:	00 00 
 2f610bf:	f2 0f 11 9c 24 98 00 	movsd  %xmm3,0x98(%rsp)
 2f610c6:	00 00 
 2f610c8:	f2 0f 11 a4 24 a0 00 	movsd  %xmm4,0xa0(%rsp)
 2f610cf:	00 00 
 2f610d1:	f2 0f 11 ac 24 a8 00 	movsd  %xmm5,0xa8(%rsp)
 2f610d8:	00 00 
 2f610da:	f2 0f 11 b4 24 b0 00 	movsd  %xmm6,0xb0(%rsp)
 2f610e1:	00 00 
 2f610e3:	48 89 b4 24 b8 00 00 	mov    %rsi,0xb8(%rsp)
 2f610ea:	00 
 2f610eb:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f610f1:	48 8b b4 1d e8 fe ff 	mov    -0x118(%rbp,%rbx,1),%rsi
 2f610f8:	ff 
 2f610f9:	48 83 fe 08          	cmp    $0x8,%rsi
 2f610fd:	0f 83 fa 0f 00 00    	jae    2f620fd <<standard::voice::Voice>::generate_samples+0x209d>
 2f61103:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6110a:	84 00 00 00 00 00 
 2f61110:	48 85 f6             	test   %rsi,%rsi
 2f61113:	0f 84 67 01 00 00    	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f61119:	f2 0f 10 84 1d 40 fe 	movsd  -0x1c0(%rbp,%rbx,1),%xmm0
 2f61120:	ff ff 
 2f61122:	f2 0f 58 44 1d 80    	addsd  -0x80(%rbp,%rbx,1),%xmm0
 2f61128:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f6112d:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61132:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f61137:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6113b:	f2 0f 11 84 1d 40 fe 	movsd  %xmm0,-0x1c0(%rbp,%rbx,1)
 2f61142:	ff ff 
 2f61144:	48 83 fe 01          	cmp    $0x1,%rsi
 2f61148:	0f 84 32 01 00 00    	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f6114e:	f2 0f 10 84 1d 48 fe 	movsd  -0x1b8(%rbp,%rbx,1),%xmm0
 2f61155:	ff ff 
 2f61157:	f2 0f 58 44 1d 88    	addsd  -0x78(%rbp,%rbx,1),%xmm0
 2f6115d:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61162:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61167:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f6116c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61170:	f2 0f 11 84 1d 48 fe 	movsd  %xmm0,-0x1b8(%rbp,%rbx,1)
 2f61177:	ff ff 
 2f61179:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6117d:	0f 84 fd 00 00 00    	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f61183:	f2 0f 10 84 1d 50 fe 	movsd  -0x1b0(%rbp,%rbx,1),%xmm0
 2f6118a:	ff ff 
 2f6118c:	f2 0f 58 44 1d 90    	addsd  -0x70(%rbp,%rbx,1),%xmm0
 2f61192:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61197:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f6119c:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f611a1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f611a5:	f2 0f 11 84 1d 50 fe 	movsd  %xmm0,-0x1b0(%rbp,%rbx,1)
 2f611ac:	ff ff 
 2f611ae:	48 83 fe 03          	cmp    $0x3,%rsi
 2f611b2:	0f 84 c8 00 00 00    	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f611b8:	f2 0f 10 84 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm0
 2f611bf:	ff ff 
 2f611c1:	f2 0f 58 44 1d 98    	addsd  -0x68(%rbp,%rbx,1),%xmm0
 2f611c7:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f611cc:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f611d1:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f611d6:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f611da:	f2 0f 11 84 1d 58 fe 	movsd  %xmm0,-0x1a8(%rbp,%rbx,1)
 2f611e1:	ff ff 
 2f611e3:	48 83 fe 04          	cmp    $0x4,%rsi
 2f611e7:	0f 84 93 00 00 00    	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f611ed:	f2 0f 10 84 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm0
 2f611f4:	ff ff 
 2f611f6:	f2 0f 58 44 1d a0    	addsd  -0x60(%rbp,%rbx,1),%xmm0
 2f611fc:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61201:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61206:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f6120b:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6120f:	f2 0f 11 84 1d 60 fe 	movsd  %xmm0,-0x1a0(%rbp,%rbx,1)
 2f61216:	ff ff 
 2f61218:	48 83 fe 05          	cmp    $0x5,%rsi
 2f6121c:	74 62                	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f6121e:	f2 0f 10 84 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm0
 2f61225:	ff ff 
 2f61227:	f2 0f 58 44 1d a8    	addsd  -0x58(%rbp,%rbx,1),%xmm0
 2f6122d:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61232:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61237:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f6123c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61240:	f2 0f 11 84 1d 68 fe 	movsd  %xmm0,-0x198(%rbp,%rbx,1)
 2f61247:	ff ff 
 2f61249:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6124d:	74 31                	je     2f61280 <<standard::voice::Voice>::generate_samples+0x1220>
 2f6124f:	f2 0f 10 84 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm0
 2f61256:	ff ff 
 2f61258:	f2 0f 58 44 1d b0    	addsd  -0x50(%rbp,%rbx,1),%xmm0
 2f6125e:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f61263:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61268:	66 41 0f 54 ca       	andpd  %xmm10,%xmm1
 2f6126d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61271:	f2 0f 11 84 1d 70 fe 	movsd  %xmm0,-0x190(%rbp,%rbx,1)
 2f61278:	ff ff 
 2f6127a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f61280:	f2 0f 10 84 24 80 00 	movsd  0x80(%rsp),%xmm0
 2f61287:	00 00 
 2f61289:	f2 42 0f 59 84 fc 50 	mulsd  -0xbb0(%rsp,%r15,8),%xmm0
 2f61290:	f4 ff ff 
 2f61293:	f2 43 0f 10 4c fd 00 	movsd  0x0(%r13,%r15,8),%xmm1
 2f6129a:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f6129f:	75 06                	jne    2f612a7 <<standard::voice::Voice>::generate_samples+0x1247>
 2f612a1:	0f 8b 5d f2 ff ff    	jnp    2f60504 <<standard::voice::Voice>::generate_samples+0x4a4>
 2f612a7:	48 8b b4 24 b8 00 00 	mov    0xb8(%rsp),%rsi
 2f612ae:	00 
 2f612af:	48 83 fe 08          	cmp    $0x8,%rsi
 2f612b3:	0f 83 58 0e 00 00    	jae    2f62111 <<standard::voice::Voice>::generate_samples+0x20b1>
 2f612b9:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f612c0:	48 8d 84 24 20 01 00 	lea    0x120(%rsp),%rax
 2f612c7:	00 
 2f612c8:	48 0f 44 84 24 c8 00 	cmove  0xc8(%rsp),%rax
 2f612cf:	00 00 
 2f612d1:	48 83 fe 07          	cmp    $0x7,%rsi
 2f612d5:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f612da:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f612de:	48 85 f6             	test   %rsi,%rsi
 2f612e1:	0f 84 53 01 00 00    	je     2f6143a <<standard::voice::Voice>::generate_samples+0x13da>
 2f612e7:	66 0f 10 18          	movupd (%rax),%xmm3
 2f612eb:	f2 0f 10 94 24 80 00 	movsd  0x80(%rsp),%xmm2
 2f612f2:	00 00 
 2f612f4:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f612f8:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
 2f612fc:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f61300:	66 0f 58 d3          	addpd  %xmm3,%xmm2
 2f61304:	48 83 fe 01          	cmp    $0x1,%rsi
 2f61308:	0f 84 30 01 00 00    	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f6130e:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61315:	48 8d 94 24 20 01 00 	lea    0x120(%rsp),%rdx
 2f6131c:	00 
 2f6131d:	48 89 d0             	mov    %rdx,%rax
 2f61320:	48 8b 8c 24 c8 00 00 	mov    0xc8(%rsp),%rcx
 2f61327:	00 
 2f61328:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6132c:	66 0f 10 58 10       	movupd 0x10(%rax),%xmm3
 2f61331:	f2 0f 10 a4 24 88 00 	movsd  0x88(%rsp),%xmm4
 2f61338:	00 00 
 2f6133a:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6133e:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61342:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61346:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6134a:	0f 84 ee 00 00 00    	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f61350:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61357:	48 89 d0             	mov    %rdx,%rax
 2f6135a:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6135e:	66 0f 10 58 20       	movupd 0x20(%rax),%xmm3
 2f61363:	f2 0f 10 a4 24 90 00 	movsd  0x90(%rsp),%xmm4
 2f6136a:	00 00 
 2f6136c:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f61370:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61374:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61378:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6137c:	0f 84 bc 00 00 00    	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f61382:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61389:	48 89 d0             	mov    %rdx,%rax
 2f6138c:	48 0f 44 c1          	cmove  %rcx,%rax
 2f61390:	66 0f 10 58 30       	movupd 0x30(%rax),%xmm3
 2f61395:	f2 0f 10 a4 24 98 00 	movsd  0x98(%rsp),%xmm4
 2f6139c:	00 00 
 2f6139e:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f613a2:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f613a6:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f613aa:	48 83 fe 04          	cmp    $0x4,%rsi
 2f613ae:	0f 84 8a 00 00 00    	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f613b4:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f613bb:	48 89 d0             	mov    %rdx,%rax
 2f613be:	48 0f 44 c1          	cmove  %rcx,%rax
 2f613c2:	66 0f 10 58 40       	movupd 0x40(%rax),%xmm3
 2f613c7:	f2 0f 10 a4 24 a0 00 	movsd  0xa0(%rsp),%xmm4
 2f613ce:	00 00 
 2f613d0:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f613d4:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f613d8:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f613dc:	48 83 fe 05          	cmp    $0x5,%rsi
 2f613e0:	74 5c                	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f613e2:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f613e9:	48 89 d0             	mov    %rdx,%rax
 2f613ec:	48 0f 44 c1          	cmove  %rcx,%rax
 2f613f0:	66 0f 10 58 50       	movupd 0x50(%rax),%xmm3
 2f613f5:	f2 0f 10 a4 24 a8 00 	movsd  0xa8(%rsp),%xmm4
 2f613fc:	00 00 
 2f613fe:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f61402:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61406:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f6140a:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6140e:	74 2e                	je     2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f61410:	48 81 fb 50 f9 ff ff 	cmp    $0xfffffffffffff950,%rbx
 2f61417:	48 89 d0             	mov    %rdx,%rax
 2f6141a:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6141e:	66 0f 10 58 60       	movupd 0x60(%rax),%xmm3
 2f61423:	f2 0f 10 a4 24 b0 00 	movsd  0xb0(%rsp),%xmm4
 2f6142a:	00 00 
 2f6142c:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f61430:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61434:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61438:	eb 04                	jmp    2f6143e <<standard::voice::Voice>::generate_samples+0x13de>
 2f6143a:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6143e:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f61442:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f61446:	66 0f 58 e9          	addpd  %xmm1,%xmm5
 2f6144a:	e9 b5 f0 ff ff       	jmp    2f60504 <<standard::voice::Voice>::generate_samples+0x4a4>
 2f6144f:	f2 0f 10 9c 1d 58 fe 	movsd  -0x1a8(%rbp,%rbx,1),%xmm3
 2f61456:	ff ff 
 2f61458:	f2 41 0f 59 d9       	mulsd  %xmm9,%xmm3
 2f6145d:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f61461:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f61465:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f6146a:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f6146e:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f61473:	89 c1                	mov    %eax,%ecx
 2f61475:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f61478:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f6147d:	89 c1                	mov    %eax,%ecx
 2f6147f:	83 e1 01             	and    $0x1,%ecx
 2f61482:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f61485:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f61489:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f6148d:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f61491:	66 41 0f 54 ed       	andpd  %xmm13,%xmm5
 2f61496:	f2 41 0f 59 ee       	mulsd  %xmm14,%xmm5
 2f6149b:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f6149f:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f614a5:	0f 43 ca             	cmovae %edx,%ecx
 2f614a8:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f614ac:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f614b1:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f614b7:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f614bb:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f614bf:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f614c3:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f614c7:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f614cb:	83 e0 02             	and    $0x2,%eax
 2f614ce:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f614d1:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f614d5:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f614da:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f614de:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f614e2:	48 83 fe 04          	cmp    $0x4,%rsi
 2f614e6:	75 15                	jne    2f614fd <<standard::voice::Voice>::generate_samples+0x149d>
 2f614e8:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f614ec:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f614f0:	66 0f 28 3d c8 4e 0a 	movapd -0x2f5b138(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f614f7:	fd 
 2f614f8:	e9 a7 fb ff ff       	jmp    2f610a4 <<standard::voice::Voice>::generate_samples+0x1044>
 2f614fd:	f2 0f 10 a4 1d 60 fe 	movsd  -0x1a0(%rbp,%rbx,1),%xmm4
 2f61504:	ff ff 
 2f61506:	f2 41 0f 59 e1       	mulsd  %xmm9,%xmm4
 2f6150b:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6150f:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f61513:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f61518:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f6151c:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f61521:	89 c1                	mov    %eax,%ecx
 2f61523:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f61526:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f6152b:	89 c1                	mov    %eax,%ecx
 2f6152d:	83 e1 01             	and    $0x1,%ecx
 2f61530:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f61533:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f61537:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f6153b:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f6153f:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f61544:	f2 41 0f 59 f6       	mulsd  %xmm14,%xmm6
 2f61549:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f6154d:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61553:	0f 43 ca             	cmovae %edx,%ecx
 2f61556:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6155a:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f6155f:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f61565:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f61569:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f6156e:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f61573:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f61577:	f2 0f 58 f4          	addsd  %xmm4,%xmm6
 2f6157b:	83 e0 02             	and    $0x2,%eax
 2f6157e:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f61581:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f61585:	66 41 0f 28 e2       	movapd %xmm10,%xmm4
 2f6158a:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f6158e:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f61592:	48 83 fe 05          	cmp    $0x5,%rsi
 2f61596:	75 09                	jne    2f615a1 <<standard::voice::Voice>::generate_samples+0x1541>
 2f61598:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6159c:	e9 75 01 00 00       	jmp    2f61716 <<standard::voice::Voice>::generate_samples+0x16b6>
 2f615a1:	f2 0f 10 ac 1d 68 fe 	movsd  -0x198(%rbp,%rbx,1),%xmm5
 2f615a8:	ff ff 
 2f615aa:	f2 41 0f 59 e9       	mulsd  %xmm9,%xmm5
 2f615af:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f615b3:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f615b7:	66 41 0f 28 fc       	movapd %xmm12,%xmm7
 2f615bc:	f2 0f 5d fe          	minsd  %xmm6,%xmm7
 2f615c0:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f615c5:	89 c1                	mov    %eax,%ecx
 2f615c7:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f615ca:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f615cf:	89 c1                	mov    %eax,%ecx
 2f615d1:	83 e1 01             	and    $0x1,%ecx
 2f615d4:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f615d7:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f615db:	f2 0f 5c fd          	subsd  %xmm5,%xmm7
 2f615df:	f2 0f 58 fe          	addsd  %xmm6,%xmm7
 2f615e3:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f615e8:	f2 41 0f 59 fe       	mulsd  %xmm14,%xmm7
 2f615ed:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f615f1:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f615f7:	0f 43 ca             	cmovae %edx,%ecx
 2f615fa:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f615fe:	f2 0f 10 2c cf       	movsd  (%rdi,%rcx,8),%xmm5
 2f61603:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f6160a:	f2 44 0f 5c c5       	subsd  %xmm5,%xmm8
 2f6160f:	66 45 0f 28 fe       	movapd %xmm14,%xmm15
 2f61614:	66 45 0f 28 f5       	movapd %xmm13,%xmm14
 2f61619:	66 45 0f 28 ec       	movapd %xmm12,%xmm13
 2f6161e:	66 45 0f 28 e1       	movapd %xmm9,%xmm12
 2f61623:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f61628:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f6162d:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f61632:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f61636:	83 e0 02             	and    $0x2,%eax
 2f61639:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6163d:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f61642:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f61647:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f6164c:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f61650:	48 83 fe 06          	cmp    $0x6,%rsi
 2f61654:	0f 84 9f 00 00 00    	je     2f616f9 <<standard::voice::Voice>::generate_samples+0x1699>
 2f6165a:	f2 0f 10 b4 1d 70 fe 	movsd  -0x190(%rbp,%rbx,1),%xmm6
 2f61661:	ff ff 
 2f61663:	f2 41 0f 59 f4       	mulsd  %xmm12,%xmm6
 2f61668:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f6166c:	f2 0f 5f fe          	maxsd  %xmm6,%xmm7
 2f61670:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f61675:	f2 44 0f 5d c7       	minsd  %xmm7,%xmm8
 2f6167a:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f6167f:	89 c1                	mov    %eax,%ecx
 2f61681:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f61684:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f61689:	89 c1                	mov    %eax,%ecx
 2f6168b:	83 e1 01             	and    $0x1,%ecx
 2f6168e:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f61692:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f61697:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f6169b:	f2 41 0f 58 f8       	addsd  %xmm8,%xmm7
 2f616a0:	66 41 0f 54 fe       	andpd  %xmm14,%xmm7
 2f616a5:	f2 41 0f 59 ff       	mulsd  %xmm15,%xmm7
 2f616aa:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f616ae:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f616b4:	0f 43 ca             	cmovae %edx,%ecx
 2f616b7:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f616bc:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f616c3:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f616c8:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f616cc:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f616d1:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f616d6:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f616db:	83 e0 02             	and    $0x2,%eax
 2f616de:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f616e2:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f616e7:	f2 0f 58 fe          	addsd  %xmm6,%xmm7
 2f616eb:	66 41 0f 28 f2       	movapd %xmm10,%xmm6
 2f616f0:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f616f5:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f616f9:	66 45 0f 28 cc       	movapd %xmm12,%xmm9
 2f616fe:	66 45 0f 28 e5       	movapd %xmm13,%xmm12
 2f61703:	66 45 0f 28 ee       	movapd %xmm14,%xmm13
 2f61708:	66 45 0f 28 f7       	movapd %xmm15,%xmm14
 2f6170d:	f2 44 0f 10 3d 6a 53 	movsd  -0x2f5ac96(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f61714:	0a fd 
 2f61716:	f2 44 0f 10 05 91 52 	movsd  -0x2f5ad6f(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6171d:	0a fd 
 2f6171f:	66 0f 28 3d 99 4c 0a 	movapd -0x2f5b367(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61726:	fd 
 2f61727:	e9 78 f9 ff ff       	jmp    2f610a4 <<standard::voice::Voice>::generate_samples+0x1044>
 2f6172c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f61730:	41 c6 85 47 02 00 00 	movb   $0x0,0x247(%r13)
 2f61737:	00 
 2f61738:	41 c6 85 6f 02 00 00 	movb   $0x0,0x26f(%r13)
 2f6173f:	00 
 2f61740:	41 c6 85 97 02 00 00 	movb   $0x0,0x297(%r13)
 2f61747:	00 
 2f61748:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f6174c:	eb 12                	jmp    2f61760 <<standard::voice::Voice>::generate_samples+0x1700>
 2f6174e:	66 90                	xchg   %ax,%ax
 2f61750:	41 0f b6 9d d5 0d 00 	movzbl 0xdd5(%r13),%ebx
 2f61757:	00 
 2f61758:	4c 8b a4 24 00 01 00 	mov    0x100(%rsp),%r12
 2f6175f:	00 
 2f61760:	66 0f 28 44 24 70    	movapd 0x70(%rsp),%xmm0
 2f61766:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f6176a:	66 0f 59 c5          	mulpd  %xmm5,%xmm0
 2f6176e:	f2 41 0f 10 a5 28 02 	movsd  0x228(%r13),%xmm4
 2f61775:	00 00 
 2f61777:	f2 41 0f 59 a5 78 0d 	mulsd  0xd78(%r13),%xmm4
 2f6177e:	00 00 
 2f61780:	f2 41 0f 59 a5 c0 0d 	mulsd  0xdc0(%r13),%xmm4
 2f61787:	00 00 
 2f61789:	f2 0f 5d 25 67 52 0a 	minsd  -0x2f5ad99(%rip),%xmm4        # 69f8 <__abi_tag+0x66fc>
 2f61790:	fd 
 2f61791:	84 db                	test   %bl,%bl
 2f61793:	0f 84 a7 02 00 00    	je     2f61a40 <<standard::voice::Voice>::generate_samples+0x19e0>
 2f61799:	f2 41 0f 10 ad 80 0d 	movsd  0xd80(%r13),%xmm5
 2f617a0:	00 00 
 2f617a2:	66 48 0f 7e e0       	movq   %xmm4,%rax
 2f617a7:	48 c1 e8 34          	shr    $0x34,%rax
 2f617ab:	25 ff 07 00 00       	and    $0x7ff,%eax
 2f617b0:	3d ff 07 00 00       	cmp    $0x7ff,%eax
 2f617b5:	0f 92 c0             	setb   %al
 2f617b8:	66 0f 29 44 24 70    	movapd %xmm0,0x70(%rsp)
 2f617be:	66 41 0f 54 c5       	andpd  %xmm13,%xmm0
 2f617c3:	66 0f 28 0d 65 4e 0a 	movapd -0x2f5b19b(%rip),%xmm1        # 6630 <__abi_tag+0x6334>
 2f617ca:	fd 
 2f617cb:	f2 0f 10 cd          	movsd  %xmm5,%xmm1
 2f617cf:	66 0f 28 15 e9 4f 0a 	movapd -0x2f5b017(%rip),%xmm2        # 67c0 <__abi_tag+0x64c4>
 2f617d6:	fd 
 2f617d7:	66 0f 14 d5          	unpcklpd %xmm5,%xmm2
 2f617db:	66 0f c2 ca 02       	cmplepd %xmm2,%xmm1
 2f617e0:	66 0f 28 1d 88 50 0a 	movapd -0x2f5af78(%rip),%xmm3        # 6870 <__abi_tag+0x6574>
 2f617e7:	fd 
 2f617e8:	66 0f 28 d3          	movapd %xmm3,%xmm2
 2f617ec:	66 0f c2 d0 04       	cmpneqpd %xmm0,%xmm2
 2f617f1:	66 0f c2 c3 07       	cmpordpd %xmm3,%xmm0
 2f617f6:	66 0f 54 c2          	andpd  %xmm2,%xmm0
 2f617fa:	0f c6 c1 88          	shufps $0x88,%xmm1,%xmm0
 2f617fe:	0f 50 c8             	movmskps %xmm0,%ecx
 2f61801:	83 f9 0f             	cmp    $0xf,%ecx
 2f61804:	0f 94 c1             	sete   %cl
 2f61807:	20 c1                	and    %al,%cl
 2f61809:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f6180d:	84 4c 24 06          	test   %cl,0x6(%rsp)
 2f61811:	0f 84 36 07 00 00    	je     2f61f4d <<standard::voice::Voice>::generate_samples+0x1eed>
 2f61817:	44 0f b6 fb          	movzbl %bl,%r15d
 2f6181b:	49 ff cf             	dec    %r15
 2f6181e:	41 f6 c7 01          	test   $0x1,%r15b
 2f61822:	75 17                	jne    2f6183b <<standard::voice::Voice>::generate_samples+0x17db>
 2f61824:	49 8d 85 00 01 00 00 	lea    0x100(%r13),%rax
 2f6182b:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6182e:	0f 11 00             	movups %xmm0,(%rax)
 2f61831:	49 8d 85 90 01 00 00 	lea    0x190(%r13),%rax
 2f61838:	0f 11 00             	movups %xmm0,(%rax)
 2f6183b:	44 89 fb             	mov    %r15d,%ebx
 2f6183e:	83 e3 01             	and    $0x1,%ebx
 2f61841:	66 0f 28 44 24 70    	movapd 0x70(%rsp),%xmm0
 2f61847:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6184b:	66 0f c2 c1 00       	cmpeqpd %xmm1,%xmm0
 2f61850:	66 0f 50 c0          	movmskpd %xmm0,%eax
 2f61854:	83 f8 03             	cmp    $0x3,%eax
 2f61857:	0f 85 ae 00 00 00    	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f6185d:	f2 41 0f 10 85 b8 00 	movsd  0xb8(%r13),%xmm0
 2f61864:	00 00 
 2f61866:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f6186b:	0f 85 9a 00 00 00    	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f61871:	0f 8a 94 00 00 00    	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f61877:	f2 41 0f 10 85 c0 00 	movsd  0xc0(%r13),%xmm0
 2f6187e:	00 00 
 2f61880:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f61885:	0f 85 80 00 00 00    	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f6188b:	7a 7e                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f6188d:	48 85 db             	test   %rbx,%rbx
 2f61890:	74 24                	je     2f618b6 <<standard::voice::Voice>::generate_samples+0x1856>
 2f61892:	f2 41 0f 10 85 00 01 	movsd  0x100(%r13),%xmm0
 2f61899:	00 00 
 2f6189b:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f618a0:	75 69                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618a2:	7a 67                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618a4:	f2 41 0f 10 85 08 01 	movsd  0x108(%r13),%xmm0
 2f618ab:	00 00 
 2f618ad:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f618b2:	75 57                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618b4:	7a 55                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618b6:	f2 41 0f 10 85 48 01 	movsd  0x148(%r13),%xmm0
 2f618bd:	00 00 
 2f618bf:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f618c4:	75 45                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618c6:	7a 43                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618c8:	f2 41 0f 10 85 50 01 	movsd  0x150(%r13),%xmm0
 2f618cf:	00 00 
 2f618d1:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f618d6:	75 33                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618d8:	7a 31                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618da:	48 85 db             	test   %rbx,%rbx
 2f618dd:	0f 84 6a 06 00 00    	je     2f61f4d <<standard::voice::Voice>::generate_samples+0x1eed>
 2f618e3:	f2 41 0f 10 85 90 01 	movsd  0x190(%r13),%xmm0
 2f618ea:	00 00 
 2f618ec:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f618f1:	75 18                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618f3:	7a 16                	jp     2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f618f5:	f2 41 0f 10 85 98 01 	movsd  0x198(%r13),%xmm0
 2f618fc:	00 00 
 2f618fe:	66 41 0f 2e c3       	ucomisd %xmm11,%xmm0
 2f61903:	75 06                	jne    2f6190b <<standard::voice::Voice>::generate_samples+0x18ab>
 2f61905:	0f 8b 42 06 00 00    	jnp    2f61f4d <<standard::voice::Voice>::generate_samples+0x1eed>
 2f6190b:	66 0f 29 6c 24 10    	movapd %xmm5,0x10(%rsp)
 2f61911:	49 8d 85 80 00 00 00 	lea    0x80(%r13),%rax
 2f61918:	83 38 01             	cmpl   $0x1,(%rax)
 2f6191b:	f2 0f 11 64 24 28    	movsd  %xmm4,0x28(%rsp)
 2f61921:	0f 85 6f 01 00 00    	jne    2f61a96 <<standard::voice::Voice>::generate_samples+0x1a36>
 2f61927:	f2 41 0f 10 ad 88 00 	movsd  0x88(%r13),%xmm5
 2f6192e:	00 00 
 2f61930:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f61934:	f2 41 0f 10 a5 90 00 	movsd  0x90(%r13),%xmm4
 2f6193b:	00 00 
 2f6193d:	f2 41 0f 10 8d 98 00 	movsd  0x98(%r13),%xmm1
 2f61944:	00 00 
 2f61946:	f2 41 0f 10 85 a0 00 	movsd  0xa0(%r13),%xmm0
 2f6194d:	00 00 
 2f6194f:	f2 41 0f 10 9d a8 00 	movsd  0xa8(%r13),%xmm3
 2f61956:	00 00 
 2f61958:	f2 41 0f 10 95 b0 00 	movsd  0xb0(%r13),%xmm2
 2f6195f:	00 00 
 2f61961:	66 0f 2e ee          	ucomisd %xmm6,%xmm5
 2f61965:	75 1a                	jne    2f61981 <<standard::voice::Voice>::generate_samples+0x1921>
 2f61967:	7a 18                	jp     2f61981 <<standard::voice::Voice>::generate_samples+0x1921>
 2f61969:	66 0f 2e 64 24 10    	ucomisd 0x10(%rsp),%xmm4
 2f6196f:	75 10                	jne    2f61981 <<standard::voice::Voice>::generate_samples+0x1921>
 2f61971:	7a 0e                	jp     2f61981 <<standard::voice::Voice>::generate_samples+0x1921>
 2f61973:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f61979:	75 06                	jne    2f61981 <<standard::voice::Voice>::generate_samples+0x1921>
 2f6197b:	0f 8b fe 01 00 00    	jnp    2f61b7f <<standard::voice::Voice>::generate_samples+0x1b1f>
 2f61981:	66 0f 2e 4c 24 08    	ucomisd 0x8(%rsp),%xmm1
 2f61987:	f2 0f 10 3d 89 52 0a 	movsd  -0x2f5ad77(%rip),%xmm7        # 6c18 <__abi_tag+0x691c>
 2f6198e:	fd 
 2f6198f:	66 0f 28 f7          	movapd %xmm7,%xmm6
 2f61993:	f2 0f 5f 74 24 28    	maxsd  0x28(%rsp),%xmm6
 2f61999:	f2 44 0f 10 15 be 50 	movsd  -0x2f5af42(%rip),%xmm10        # 6a60 <__abi_tag+0x6764>
 2f619a0:	0a fd 
 2f619a2:	66 41 0f 28 ca       	movapd %xmm10,%xmm1
 2f619a7:	f2 0f 5d ce          	minsd  %xmm6,%xmm1
 2f619ab:	0f 85 fd 00 00 00    	jne    2f61aae <<standard::voice::Voice>::generate_samples+0x1a4e>
 2f619b1:	0f 8a f7 00 00 00    	jp     2f61aae <<standard::voice::Voice>::generate_samples+0x1a4e>
 2f619b7:	66 0f 28 f7          	movapd %xmm7,%xmm6
 2f619bb:	f2 0f 5f f5          	maxsd  %xmm5,%xmm6
 2f619bf:	66 41 0f 28 ea       	movapd %xmm10,%xmm5
 2f619c4:	f2 0f 5d ee          	minsd  %xmm6,%xmm5
 2f619c8:	66 0f 2e e9          	ucomisd %xmm1,%xmm5
 2f619cc:	0f 85 dc 00 00 00    	jne    2f61aae <<standard::voice::Voice>::generate_samples+0x1a4e>
 2f619d2:	0f 8a d6 00 00 00    	jp     2f61aae <<standard::voice::Voice>::generate_samples+0x1a4e>
 2f619d8:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f619de:	66 0f 2e e5          	ucomisd %xmm5,%xmm4
 2f619e2:	0f 85 d5 06 00 00    	jne    2f620bd <<standard::voice::Voice>::generate_samples+0x205d>
 2f619e8:	0f 8a cf 06 00 00    	jp     2f620bd <<standard::voice::Voice>::generate_samples+0x205d>
 2f619ee:	49 c7 85 80 00 00 00 	movq   $0x1,0x80(%r13)
 2f619f5:	01 00 00 00 
 2f619f9:	f2 0f 10 4c 24 28    	movsd  0x28(%rsp),%xmm1
 2f619ff:	f2 41 0f 11 8d 88 00 	movsd  %xmm1,0x88(%r13)
 2f61a06:	00 00 
 2f61a08:	f2 41 0f 11 ad 90 00 	movsd  %xmm5,0x90(%r13)
 2f61a0f:	00 00 
 2f61a11:	f2 0f 10 4c 24 08    	movsd  0x8(%rsp),%xmm1
 2f61a17:	f2 41 0f 11 8d 98 00 	movsd  %xmm1,0x98(%r13)
 2f61a1e:	00 00 
 2f61a20:	f2 44 0f 10 15 4f 50 	movsd  -0x2f5afb1(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61a27:	0a fd 
 2f61a29:	66 0f 28 3d 8f 49 0a 	movapd -0x2f5b671(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61a30:	fd 
 2f61a31:	e9 49 01 00 00       	jmp    2f61b7f <<standard::voice::Voice>::generate_samples+0x1b1f>
 2f61a36:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 2f61a3d:	00 00 00 
 2f61a40:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61a44:	31 d2                	xor    %edx,%edx
 2f61a46:	31 c0                	xor    %eax,%eax
 2f61a48:	49 8d b5 80 00 00 00 	lea    0x80(%r13),%rsi
 2f61a4f:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f61a53:	eb 14                	jmp    2f61a69 <<standard::voice::Voice>::generate_samples+0x1a09>
 2f61a55:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f61a5c:	00 00 00 00 
 2f61a60:	66 0f 11 42 38       	movupd %xmm0,0x38(%rdx)
 2f61a65:	48 83 c2 48          	add    $0x48,%rdx
 2f61a69:	48 85 d2             	test   %rdx,%rdx
 2f61a6c:	74 05                	je     2f61a73 <<standard::voice::Voice>::generate_samples+0x1a13>
 2f61a6e:	48 39 ca             	cmp    %rcx,%rdx
 2f61a71:	75 ed                	jne    2f61a60 <<standard::voice::Voice>::generate_samples+0x1a00>
 2f61a73:	48 3d 20 01 00 00    	cmp    $0x120,%rax
 2f61a79:	0f 84 ce 04 00 00    	je     2f61f4d <<standard::voice::Voice>::generate_samples+0x1eed>
 2f61a7f:	48 8d 14 06          	lea    (%rsi,%rax,1),%rdx
 2f61a83:	48 8d 0c 06          	lea    (%rsi,%rax,1),%rcx
 2f61a87:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f61a8e:	48 05 90 00 00 00    	add    $0x90,%rax
 2f61a94:	eb ca                	jmp    2f61a60 <<standard::voice::Voice>::generate_samples+0x1a00>
 2f61a96:	f2 0f 10 05 7a 51 0a 	movsd  -0x2f5ae86(%rip),%xmm0        # 6c18 <__abi_tag+0x691c>
 2f61a9d:	fd 
 2f61a9e:	f2 0f 5f c4          	maxsd  %xmm4,%xmm0
 2f61aa2:	f2 0f 10 0d b6 4f 0a 	movsd  -0x2f5b04a(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f61aa9:	fd 
 2f61aaa:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f61aae:	f2 0f 5e 4c 24 08    	divsd  0x8(%rsp),%xmm1
 2f61ab4:	f2 0f 59 0d 8c 51 0a 	mulsd  -0x2f5ae74(%rip),%xmm1        # 6c48 <__abi_tag+0x694c>
 2f61abb:	fd 
 2f61abc:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f61ac0:	ff 15 62 45 05 00    	call   *0x54562(%rip)        # 2fb6028 <tan@GLIBC_2.2.5>
 2f61ac6:	f2 0f 10 74 24 08    	movsd  0x8(%rsp),%xmm6
 2f61acc:	f2 44 0f 10 05 db 4e 	movsd  -0x2f5b125(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f61ad3:	0a fd 
 2f61ad5:	f2 44 0f 10 3d a2 4f 	movsd  -0x2f5b05e(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f61adc:	0a fd 
 2f61ade:	f2 44 0f 10 35 f1 50 	movsd  -0x2f5af0f(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f61ae5:	0a fd 
 2f61ae7:	66 44 0f 28 2d 80 48 	movapd -0x2f5b780(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f61aee:	0a fd 
 2f61af0:	f2 44 0f 10 25 e7 4e 	movsd  -0x2f5b119(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f61af7:	0a fd 
 2f61af9:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f61afe:	f2 44 0f 10 15 71 4f 	movsd  -0x2f5b08f(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f61b05:	0a fd 
 2f61b07:	66 0f 28 3d b1 48 0a 	movapd -0x2f5b74f(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f61b0e:	fd 
 2f61b0f:	f2 0f 10 64 24 28    	movsd  0x28(%rsp),%xmm4
 2f61b15:	66 0f 28 6c 24 10    	movapd 0x10(%rsp),%xmm5
 2f61b1b:	66 41 0f 28 da       	movapd %xmm10,%xmm3
 2f61b20:	f2 0f 5e dd          	divsd  %xmm5,%xmm3
 2f61b24:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f61b28:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61b2c:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f61b30:	f2 41 0f 58 ca       	addsd  %xmm10,%xmm1
 2f61b35:	66 41 0f 28 d2       	movapd %xmm10,%xmm2
 2f61b3a:	f2 0f 5e d1          	divsd  %xmm1,%xmm2
 2f61b3e:	49 c7 85 80 00 00 00 	movq   $0x1,0x80(%r13)
 2f61b45:	01 00 00 00 
 2f61b49:	f2 41 0f 11 a5 88 00 	movsd  %xmm4,0x88(%r13)
 2f61b50:	00 00 
 2f61b52:	f2 41 0f 11 ad 90 00 	movsd  %xmm5,0x90(%r13)
 2f61b59:	00 00 
 2f61b5b:	f2 41 0f 11 b5 98 00 	movsd  %xmm6,0x98(%r13)
 2f61b62:	00 00 
 2f61b64:	f2 41 0f 11 85 a0 00 	movsd  %xmm0,0xa0(%r13)
 2f61b6b:	00 00 
 2f61b6d:	f2 41 0f 11 9d a8 00 	movsd  %xmm3,0xa8(%r13)
 2f61b74:	00 00 
 2f61b76:	f2 41 0f 11 95 b0 00 	movsd  %xmm2,0xb0(%r13)
 2f61b7d:	00 00 
 2f61b7f:	49 d1 ef             	shr    %r15
 2f61b82:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f61b86:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
 2f61b8a:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f61b8e:	49 83 ff 01          	cmp    $0x1,%r15
 2f61b92:	0f 84 dd 00 00 00    	je     2f61c75 <<standard::voice::Voice>::generate_samples+0x1c15>
 2f61b98:	4d 85 ff             	test   %r15,%r15
 2f61b9b:	0f 85 3a 02 00 00    	jne    2f61ddb <<standard::voice::Voice>::generate_samples+0x1d7b>
 2f61ba1:	4c 29 fb             	sub    %r15,%rbx
 2f61ba4:	48 ff c3             	inc    %rbx
 2f61ba7:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
 2f61bab:	49 8d 8d b8 00 00 00 	lea    0xb8(%r13),%rcx
 2f61bb2:	48 8d 04 c1          	lea    (%rcx,%rax,8),%rax
 2f61bb6:	66 0f 28 74 24 70    	movapd 0x70(%rsp),%xmm6
 2f61bbc:	0f 1f 40 00          	nopl   0x0(%rax)
 2f61bc0:	f2 0f 10 20          	movsd  (%rax),%xmm4
 2f61bc4:	66 0f 16 a0 90 00 00 	movhpd 0x90(%rax),%xmm4
 2f61bcb:	00 
 2f61bcc:	f2 0f 10 68 08       	movsd  0x8(%rax),%xmm5
 2f61bd1:	66 0f 16 a8 98 00 00 	movhpd 0x98(%rax),%xmm5
 2f61bd8:	00 
 2f61bd9:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61bdd:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f61be1:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f61be5:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f61be9:	66 0f 59 f2          	mulpd  %xmm2,%xmm6
 2f61bed:	66 0f 59 f0          	mulpd  %xmm0,%xmm6
 2f61bf1:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f61bf5:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61bf9:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f61bfd:	66 0f 58 cd          	addpd  %xmm5,%xmm1
 2f61c01:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f61c05:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f61c09:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61c0d:	66 0f 58 e1          	addpd  %xmm1,%xmm4
 2f61c11:	66 0f 5c e5          	subpd  %xmm5,%xmm4
 2f61c15:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61c19:	66 41 0f 54 ed       	andpd  %xmm13,%xmm5
 2f61c1e:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61c23:	66 44 0f 28 cc       	movapd %xmm4,%xmm9
 2f61c28:	66 45 0f 54 cd       	andpd  %xmm13,%xmm9
 2f61c2d:	66 44 0f c2 cf 02    	cmplepd %xmm7,%xmm9
 2f61c33:	66 44 0f 54 cd       	andpd  %xmm5,%xmm9
 2f61c38:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f61c3d:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f61c42:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61c46:	66 0f 14 ec          	unpcklpd %xmm4,%xmm5
 2f61c4a:	66 0f 11 28          	movupd %xmm5,(%rax)
 2f61c4e:	66 0f 15 f4          	unpckhpd %xmm4,%xmm6
 2f61c52:	66 0f 11 b0 90 00 00 	movupd %xmm6,0x90(%rax)
 2f61c59:	00 
 2f61c5a:	66 41 0f 28 f1       	movapd %xmm9,%xmm6
 2f61c5f:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f61c63:	48 83 c0 48          	add    $0x48,%rax
 2f61c67:	48 ff cb             	dec    %rbx
 2f61c6a:	0f 85 50 ff ff ff    	jne    2f61bc0 <<standard::voice::Voice>::generate_samples+0x1b60>
 2f61c70:	e9 cf 02 00 00       	jmp    2f61f44 <<standard::voice::Voice>::generate_samples+0x1ee4>
 2f61c75:	f2 41 0f 10 a5 b8 00 	movsd  0xb8(%r13),%xmm4
 2f61c7c:	00 00 
 2f61c7e:	f2 41 0f 10 ad c0 00 	movsd  0xc0(%r13),%xmm5
 2f61c85:	00 00 
 2f61c87:	66 41 0f 16 a5 48 01 	movhpd 0x148(%r13),%xmm4
 2f61c8e:	00 00 
 2f61c90:	66 41 0f 16 ad 50 01 	movhpd 0x150(%r13),%xmm5
 2f61c97:	00 00 
 2f61c99:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61c9d:	66 0f 59 cc          	mulpd  %xmm4,%xmm1
 2f61ca1:	66 44 0f 28 4c 24 70 	movapd 0x70(%rsp),%xmm9
 2f61ca8:	66 44 0f 5c c9       	subpd  %xmm1,%xmm9
 2f61cad:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f61cb2:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f61cb7:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61cbb:	66 41 0f 59 c9       	mulpd  %xmm9,%xmm1
 2f61cc0:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f61cc4:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61cc8:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
 2f61ccc:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f61cd0:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f61cd4:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f61cd8:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f61cdc:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f61ce0:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61ce4:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f61ce9:	66 0f c2 e7 02       	cmplepd %xmm7,%xmm4
 2f61cee:	66 0f 28 ee          	movapd %xmm6,%xmm5
 2f61cf2:	66 41 0f 54 ed       	andpd  %xmm13,%xmm5
 2f61cf7:	66 0f c2 ef 02       	cmplepd %xmm7,%xmm5
 2f61cfc:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f61d00:	66 0f 54 cd          	andpd  %xmm5,%xmm1
 2f61d04:	66 0f 54 f5          	andpd  %xmm5,%xmm6
 2f61d08:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61d0c:	66 0f 14 e6          	unpcklpd %xmm6,%xmm4
 2f61d10:	66 41 0f 11 a5 b8 00 	movupd %xmm4,0xb8(%r13)
 2f61d17:	00 00 
 2f61d19:	66 0f 15 ce          	unpckhpd %xmm6,%xmm1
 2f61d1d:	66 0f 28 f5          	movapd %xmm5,%xmm6
 2f61d21:	66 41 0f 11 8d 48 01 	movupd %xmm1,0x148(%r13)
 2f61d28:	00 00 
 2f61d2a:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f61d2f:	48 85 db             	test   %rbx,%rbx
 2f61d32:	0f 84 0c 02 00 00    	je     2f61f44 <<standard::voice::Voice>::generate_samples+0x1ee4>
 2f61d38:	f2 41 0f 10 a5 00 01 	movsd  0x100(%r13),%xmm4
 2f61d3f:	00 00 
 2f61d41:	f2 41 0f 10 ad 08 01 	movsd  0x108(%r13),%xmm5
 2f61d48:	00 00 
 2f61d4a:	66 41 0f 16 a5 90 01 	movhpd 0x190(%r13),%xmm4
 2f61d51:	00 00 
 2f61d53:	66 41 0f 16 ad 98 01 	movhpd 0x198(%r13),%xmm5
 2f61d5a:	00 00 
 2f61d5c:	66 0f 59 dc          	mulpd  %xmm4,%xmm3
 2f61d60:	66 0f 5c f3          	subpd  %xmm3,%xmm6
 2f61d64:	66 0f 5c f5          	subpd  %xmm5,%xmm6
 2f61d68:	66 0f 59 d6          	mulpd  %xmm6,%xmm2
 2f61d6c:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61d70:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f61d74:	66 0f 58 cc          	addpd  %xmm4,%xmm1
 2f61d78:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f61d7c:	66 0f 58 c5          	addpd  %xmm5,%xmm0
 2f61d80:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f61d84:	66 0f 5c cc          	subpd  %xmm4,%xmm1
 2f61d88:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f61d8c:	66 0f 5c c5          	subpd  %xmm5,%xmm0
 2f61d90:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f61d94:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f61d99:	66 0f c2 df 02       	cmplepd %xmm7,%xmm3
 2f61d9e:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61da2:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f61da7:	66 0f c2 f7 02       	cmplepd %xmm7,%xmm6
 2f61dac:	66 0f 54 f3          	andpd  %xmm3,%xmm6
 2f61db0:	66 0f 54 ce          	andpd  %xmm6,%xmm1
 2f61db4:	66 0f 54 c6          	andpd  %xmm6,%xmm0
 2f61db8:	66 0f 28 d9          	movapd %xmm1,%xmm3
 2f61dbc:	66 0f 14 d8          	unpcklpd %xmm0,%xmm3
 2f61dc0:	66 41 0f 11 9d 00 01 	movupd %xmm3,0x100(%r13)
 2f61dc7:	00 00 
 2f61dc9:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f61dcd:	66 41 0f 11 8d 90 01 	movupd %xmm1,0x190(%r13)
 2f61dd4:	00 00 
 2f61dd6:	e9 65 01 00 00       	jmp    2f61f40 <<standard::voice::Voice>::generate_samples+0x1ee0>
 2f61ddb:	f2 41 0f 10 8d b8 00 	movsd  0xb8(%r13),%xmm1
 2f61de2:	00 00 
 2f61de4:	f2 41 0f 10 a5 c0 00 	movsd  0xc0(%r13),%xmm4
 2f61deb:	00 00 
 2f61ded:	66 41 0f 16 8d 48 01 	movhpd 0x148(%r13),%xmm1
 2f61df4:	00 00 
 2f61df6:	66 41 0f 16 a5 50 01 	movhpd 0x150(%r13),%xmm4
 2f61dfd:	00 00 
 2f61dff:	66 0f 28 eb          	movapd %xmm3,%xmm5
 2f61e03:	66 0f 59 e9          	mulpd  %xmm1,%xmm5
 2f61e07:	66 44 0f 28 4c 24 70 	movapd 0x70(%rsp),%xmm9
 2f61e0e:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f61e13:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f61e18:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f61e1d:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f61e22:	66 44 0f 58 c9       	addpd  %xmm1,%xmm9
 2f61e27:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61e2b:	66 41 0f 59 e9       	mulpd  %xmm9,%xmm5
 2f61e30:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f61e34:	66 41 0f 28 f1       	movapd %xmm9,%xmm6
 2f61e39:	66 41 0f 58 f1       	addpd  %xmm9,%xmm6
 2f61e3e:	66 0f 5c f1          	subpd  %xmm1,%xmm6
 2f61e42:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f61e46:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f61e4a:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f61e4e:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f61e53:	66 0f c2 cf 02       	cmplepd %xmm7,%xmm1
 2f61e58:	66 0f 28 e5          	movapd %xmm5,%xmm4
 2f61e5c:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f61e61:	66 0f c2 e7 02       	cmplepd %xmm7,%xmm4
 2f61e66:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f61e6a:	66 0f 54 f4          	andpd  %xmm4,%xmm6
 2f61e6e:	66 0f 54 ec          	andpd  %xmm4,%xmm5
 2f61e72:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f61e76:	66 0f 14 cd          	unpcklpd %xmm5,%xmm1
 2f61e7a:	66 41 0f 11 8d b8 00 	movupd %xmm1,0xb8(%r13)
 2f61e81:	00 00 
 2f61e83:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f61e87:	66 41 0f 11 b5 48 01 	movupd %xmm6,0x148(%r13)
 2f61e8e:	00 00 
 2f61e90:	66 0f 28 f4          	movapd %xmm4,%xmm6
 2f61e94:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f61e99:	48 85 db             	test   %rbx,%rbx
 2f61e9c:	0f 84 a2 00 00 00    	je     2f61f44 <<standard::voice::Voice>::generate_samples+0x1ee4>
 2f61ea2:	f2 41 0f 10 8d 00 01 	movsd  0x100(%r13),%xmm1
 2f61ea9:	00 00 
 2f61eab:	f2 41 0f 10 a5 08 01 	movsd  0x108(%r13),%xmm4
 2f61eb2:	00 00 
 2f61eb4:	66 41 0f 16 8d 90 01 	movhpd 0x190(%r13),%xmm1
 2f61ebb:	00 00 
 2f61ebd:	66 41 0f 16 a5 98 01 	movhpd 0x198(%r13),%xmm4
 2f61ec4:	00 00 
 2f61ec6:	66 0f 59 d9          	mulpd  %xmm1,%xmm3
 2f61eca:	66 0f 5c f3          	subpd  %xmm3,%xmm6
 2f61ece:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f61ed2:	66 0f 59 d6          	mulpd  %xmm6,%xmm2
 2f61ed6:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f61eda:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f61ede:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f61ee2:	66 0f 58 c4          	addpd  %xmm4,%xmm0
 2f61ee6:	66 0f 28 da          	movapd %xmm2,%xmm3
 2f61eea:	66 0f 58 da          	addpd  %xmm2,%xmm3
 2f61eee:	66 0f 5c d9          	subpd  %xmm1,%xmm3
 2f61ef2:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f61ef6:	66 0f 5c c4          	subpd  %xmm4,%xmm0
 2f61efa:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61efe:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f61f03:	66 0f c2 cf 02       	cmplepd %xmm7,%xmm1
 2f61f08:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61f0c:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f61f11:	66 0f c2 f7 02       	cmplepd %xmm7,%xmm6
 2f61f16:	66 0f 54 f1          	andpd  %xmm1,%xmm6
 2f61f1a:	66 0f 54 de          	andpd  %xmm6,%xmm3
 2f61f1e:	66 0f 54 c6          	andpd  %xmm6,%xmm0
 2f61f22:	66 0f 28 cb          	movapd %xmm3,%xmm1
 2f61f26:	66 0f 14 c8          	unpcklpd %xmm0,%xmm1
 2f61f2a:	66 41 0f 11 8d 00 01 	movupd %xmm1,0x100(%r13)
 2f61f31:	00 00 
 2f61f33:	66 0f 15 d8          	unpckhpd %xmm0,%xmm3
 2f61f37:	66 41 0f 11 9d 90 01 	movupd %xmm3,0x190(%r13)
 2f61f3e:	00 00 
 2f61f40:	66 0f 54 f2          	andpd  %xmm2,%xmm6
 2f61f44:	f2 44 0f 10 0d 73 4a 	movsd  -0x2f5b58d(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f61f4b:	0a fd 
 2f61f4d:	41 80 7d 78 01       	cmpb   $0x1,0x78(%r13)
 2f61f52:	75 44                	jne    2f61f98 <<standard::voice::Voice>::generate_samples+0x1f38>
 2f61f54:	49 83 7d 00 00       	cmpq   $0x0,0x0(%r13)
 2f61f59:	74 3d                	je     2f61f98 <<standard::voice::Voice>::generate_samples+0x1f38>
 2f61f5b:	49 8b 45 60          	mov    0x60(%r13),%rax
 2f61f5f:	49 8b 4d 70          	mov    0x70(%r13),%rcx
 2f61f63:	48 ff c1             	inc    %rcx
 2f61f66:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
 2f61f6d:	48 0f 44 ca          	cmove  %rdx,%rcx
 2f61f71:	49 89 4d 70          	mov    %rcx,0x70(%r13)
 2f61f75:	48 83 f8 01          	cmp    $0x1,%rax
 2f61f79:	0f 86 cb 00 00 00    	jbe    2f6204a <<standard::voice::Voice>::generate_samples+0x1fea>
 2f61f7f:	48 ff c8             	dec    %rax
 2f61f82:	49 89 45 60          	mov    %rax,0x60(%r13)
 2f61f86:	f2 41 0f 10 45 58    	movsd  0x58(%r13),%xmm0
 2f61f8c:	f2 41 0f 58 45 50    	addsd  0x50(%r13),%xmm0
 2f61f92:	f2 41 0f 11 45 50    	movsd  %xmm0,0x50(%r13)
 2f61f98:	41 80 bd 18 02 00 00 	cmpb   $0x1,0x218(%r13)
 2f61f9f:	01 
 2f61fa0:	0f 85 3a e2 ff ff    	jne    2f601e0 <<standard::voice::Voice>::generate_samples+0x180>
 2f61fa6:	49 83 bd a0 01 00 00 	cmpq   $0x0,0x1a0(%r13)
 2f61fad:	00 
 2f61fae:	0f 84 2c e2 ff ff    	je     2f601e0 <<standard::voice::Voice>::generate_samples+0x180>
 2f61fb4:	49 8b 85 00 02 00 00 	mov    0x200(%r13),%rax
 2f61fbb:	49 8b 8d 10 02 00 00 	mov    0x210(%r13),%rcx
 2f61fc2:	48 ff c1             	inc    %rcx
 2f61fc5:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
 2f61fcc:	48 0f 44 ca          	cmove  %rdx,%rcx
 2f61fd0:	49 89 8d 10 02 00 00 	mov    %rcx,0x210(%r13)
 2f61fd7:	48 83 f8 01          	cmp    $0x1,%rax
 2f61fdb:	0f 87 da e1 ff ff    	ja     2f601bb <<standard::voice::Voice>::generate_samples+0x15b>
 2f61fe1:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f61fe8:	66 0f 29 74 24 10    	movapd %xmm6,0x10(%rsp)
 2f61fee:	e8 7d cc 00 00       	call   2f6ec70 <<standard::envelope::Envelope>::refresh_value>
 2f61ff3:	66 0f 28 74 24 10    	movapd 0x10(%rsp),%xmm6
 2f61ff9:	66 0f 28 3d bf 43 0a 	movapd -0x2f5bc41(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f62000:	fd 
 2f62001:	f2 44 0f 10 05 a6 49 	movsd  -0x2f5b65a(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f62008:	0a fd 
 2f6200a:	f2 44 0f 10 3d 6d 4a 	movsd  -0x2f5b593(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f62011:	0a fd 
 2f62013:	f2 44 0f 10 35 bc 4b 	movsd  -0x2f5b444(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f6201a:	0a fd 
 2f6201c:	66 44 0f 28 2d 4b 43 	movapd -0x2f5bcb5(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f62023:	0a fd 
 2f62025:	f2 44 0f 10 25 b2 49 	movsd  -0x2f5b64e(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f6202c:	0a fd 
 2f6202e:	f2 44 0f 10 0d 89 49 	movsd  -0x2f5b677(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f62035:	0a fd 
 2f62037:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f6203c:	f2 44 0f 10 15 33 4a 	movsd  -0x2f5b5cd(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f62043:	0a fd 
 2f62045:	e9 96 e1 ff ff       	jmp    2f601e0 <<standard::voice::Voice>::generate_samples+0x180>
 2f6204a:	4c 89 ef             	mov    %r13,%rdi
 2f6204d:	66 0f 29 74 24 10    	movapd %xmm6,0x10(%rsp)
 2f62053:	e8 18 cc 00 00       	call   2f6ec70 <<standard::envelope::Envelope>::refresh_value>
 2f62058:	66 0f 28 74 24 10    	movapd 0x10(%rsp),%xmm6
 2f6205e:	66 0f 28 3d 5a 43 0a 	movapd -0x2f5bca6(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f62065:	fd 
 2f62066:	f2 44 0f 10 05 41 49 	movsd  -0x2f5b6bf(%rip),%xmm8        # 69b0 <__abi_tag+0x66b4>
 2f6206d:	0a fd 
 2f6206f:	f2 44 0f 10 3d 08 4a 	movsd  -0x2f5b5f8(%rip),%xmm15        # 6a80 <__abi_tag+0x6784>
 2f62076:	0a fd 
 2f62078:	f2 44 0f 10 35 57 4b 	movsd  -0x2f5b4a9(%rip),%xmm14        # 6bd8 <__abi_tag+0x68dc>
 2f6207f:	0a fd 
 2f62081:	66 44 0f 28 2d e6 42 	movapd -0x2f5bd1a(%rip),%xmm13        # 6370 <__abi_tag+0x6074>
 2f62088:	0a fd 
 2f6208a:	f2 44 0f 10 25 4d 49 	movsd  -0x2f5b6b3(%rip),%xmm12        # 69e0 <__abi_tag+0x66e4>
 2f62091:	0a fd 
 2f62093:	f2 44 0f 10 0d 24 49 	movsd  -0x2f5b6dc(%rip),%xmm9        # 69c0 <__abi_tag+0x66c4>
 2f6209a:	0a fd 
 2f6209c:	66 45 0f 57 db       	xorpd  %xmm11,%xmm11
 2f620a1:	f2 44 0f 10 15 ce 49 	movsd  -0x2f5b632(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f620a8:	0a fd 
 2f620aa:	41 80 bd 18 02 00 00 	cmpb   $0x1,0x218(%r13)
 2f620b1:	01 
 2f620b2:	0f 84 ee fe ff ff    	je     2f61fa6 <<standard::voice::Voice>::generate_samples+0x1f46>
 2f620b8:	e9 23 e1 ff ff       	jmp    2f601e0 <<standard::voice::Voice>::generate_samples+0x180>
 2f620bd:	f2 0f 10 74 24 08    	movsd  0x8(%rsp),%xmm6
 2f620c3:	f2 44 0f 10 15 ac 49 	movsd  -0x2f5b654(%rip),%xmm10        # 6a78 <__abi_tag+0x677c>
 2f620ca:	0a fd 
 2f620cc:	66 0f 28 3d ec 42 0a 	movapd -0x2f5bd14(%rip),%xmm7        # 63c0 <__abi_tag+0x60c4>
 2f620d3:	fd 
 2f620d4:	f2 0f 10 64 24 28    	movsd  0x28(%rsp),%xmm4
 2f620da:	e9 3c fa ff ff       	jmp    2f61b1b <<standard::voice::Voice>::generate_samples+0x1abb>
 2f620df:	4c 89 ef             	mov    %r13,%rdi
 2f620e2:	e8 49 d1 00 00       	call   2f6f230 <<standard::envelope::Envelope>::apply_note_change>
 2f620e7:	e9 e5 e1 ff ff       	jmp    2f602d1 <<standard::voice::Voice>::generate_samples+0x271>
 2f620ec:	49 8d bd a0 01 00 00 	lea    0x1a0(%r13),%rdi
 2f620f3:	e8 38 d1 00 00       	call   2f6f230 <<standard::envelope::Envelope>::apply_note_change>
 2f620f8:	e9 61 e2 ff ff       	jmp    2f6035e <<standard::voice::Voice>::generate_samples+0x2fe>
 2f620fd:	48 8d 0d a4 17 05 00 	lea    0x517a4(%rip),%rcx        # 2fb38a8 <anon.fa87ef9d1408aba02e18f28da21d035b.8.llvm.1649602869094724433>
 2f62104:	ba 07 00 00 00       	mov    $0x7,%edx
 2f62109:	31 ff                	xor    %edi,%edi
 2f6210b:	ff 15 ef 3e 05 00    	call   *0x53eef(%rip)        # 2fb6000 <_DYNAMIC+0x308>
 2f62111:	48 8d 0d a8 14 05 00 	lea    0x514a8(%rip),%rcx        # 2fb35c0 <__frame_dummy_init_array_entry+0x210>
 2f62118:	ba 07 00 00 00       	mov    $0x7,%edx
 2f6211d:	31 ff                	xor    %edi,%edi
 2f6211f:	ff 15 db 3e 05 00    	call   *0x53edb(%rip)        # 2fb6000 <_DYNAMIC+0x308>
 2f62125:	48 8d 0d dc 14 05 00 	lea    0x514dc(%rip),%rcx        # 2fb3608 <__frame_dummy_init_array_entry+0x258>
 2f6212c:	ba 07 00 00 00       	mov    $0x7,%edx
 2f62131:	31 ff                	xor    %edi,%edi
 2f62133:	ff 15 c7 3e 05 00    	call   *0x53ec7(%rip)        # 2fb6000 <_DYNAMIC+0x308>
 2f62139:	48 8d 0d b0 14 05 00 	lea    0x514b0(%rip),%rcx        # 2fb35f0 <__frame_dummy_init_array_entry+0x240>
 2f62140:	ba 07 00 00 00       	mov    $0x7,%edx
 2f62145:	31 ff                	xor    %edi,%edi
 2f62147:	ff 15 b3 3e 05 00    	call   *0x53eb3(%rip)        # 2fb6000 <_DYNAMIC+0x308>
 2f6214d:	cc                   	int3
 2f6214e:	cc                   	int3
 2f6214f:	cc                   	int3
