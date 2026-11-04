0000000002f5f970 <<standard::voice::Voice>::generate_pair_sample>:
 2f5f970:	55                   	push   %rbp
 2f5f971:	41 57                	push   %r15
 2f5f973:	41 56                	push   %r14
 2f5f975:	41 55                	push   %r13
 2f5f977:	41 54                	push   %r12
 2f5f979:	53                   	push   %rbx
 2f5f97a:	48 81 ec 48 01 00 00 	sub    $0x148,%rsp
 2f5f981:	49 89 d7             	mov    %rdx,%r15
 2f5f984:	49 89 f5             	mov    %rsi,%r13
 2f5f987:	48 89 fb             	mov    %rdi,%rbx
 2f5f98a:	66 0f 2e 87 10 0d 00 	ucomisd 0xd10(%rdi),%xmm0
 2f5f991:	00 
 2f5f992:	66 49 0f 7e c6       	movq   %xmm0,%r14
 2f5f997:	f2 0f 11 04 24       	movsd  %xmm0,(%rsp)
 2f5f99c:	75 06                	jne    2f5f9a4 <<standard::voice::Voice>::generate_pair_sample+0x34>
 2f5f99e:	0f 8b 96 00 00 00    	jnp    2f5fa3a <<standard::voice::Voice>::generate_pair_sample+0xca>
 2f5f9a4:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f5f9a8:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffffffff,%rax
 2f5f9af:	ff ff 7f 
 2f5f9b2:	4c 21 f0             	and    %r14,%rax
 2f5f9b5:	48 b9 00 00 00 00 00 	movabs $0xfff0000000000000,%rcx
 2f5f9bc:	00 f0 ff 
 2f5f9bf:	48 01 c1             	add    %rax,%rcx
 2f5f9c2:	48 c1 e9 35          	shr    $0x35,%rcx
 2f5f9c6:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f5f9cc:	0f 92 c0             	setb   %al
 2f5f9cf:	4d 85 f6             	test   %r14,%r14
 2f5f9d2:	0f 99 c1             	setns  %cl
 2f5f9d5:	20 c1                	and    %al,%cl
 2f5f9d7:	49 8d 46 ff          	lea    -0x1(%r14),%rax
 2f5f9db:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffff,%rdx
 2f5f9e2:	ff 0f 00 
 2f5f9e5:	48 39 d0             	cmp    %rdx,%rax
 2f5f9e8:	0f 92 c0             	setb   %al
 2f5f9eb:	08 c8                	or     %cl,%al
 2f5f9ed:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5f9f1:	0f 84 e3 24 00 00    	je     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f5f9f7:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5f9fb:	f2 0f 11 8b 10 0d 00 	movsd  %xmm1,0xd10(%rbx)
 2f5fa02:	00 
 2f5fa03:	48 8d b3 20 0d 00 00 	lea    0xd20(%rbx),%rsi
 2f5fa0a:	f2 0f 10 8b 18 0d 00 	movsd  0xd18(%rbx),%xmm1
 2f5fa11:	00 
 2f5fa12:	48 89 df             	mov    %rbx,%rdi
 2f5fa15:	e8 66 f8 00 00       	call   2f6f280 <<standard::envelope::Envelope>::set_input>
 2f5fa1a:	48 8d bb a8 01 00 00 	lea    0x1a8(%rbx),%rdi
 2f5fa21:	48 8d b3 98 0d 00 00 	lea    0xd98(%rbx),%rsi
 2f5fa28:	f2 0f 10 0d 48 70 0a 	movsd  -0x2f58fb8(%rip),%xmm1        # 6a78 <__abi_tag+0x677c>
 2f5fa2f:	fd 
 2f5fa30:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
 2f5fa35:	e8 46 f8 00 00       	call   2f6f280 <<standard::envelope::Envelope>::set_input>
 2f5fa3a:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fa3e:	48 83 3b 00          	cmpq   $0x0,(%rbx)
 2f5fa42:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fa46:	74 25                	je     2f5fa6d <<standard::voice::Voice>::generate_pair_sample+0xfd>
 2f5fa48:	80 bb 82 00 00 00 00 	cmpb   $0x0,0x82(%rbx)
 2f5fa4f:	0f 85 03 25 00 00    	jne    2f61f58 <<standard::voice::Voice>::generate_pair_sample+0x25e8>
 2f5fa55:	48 83 7b 68 00       	cmpq   $0x0,0x68(%rbx)
 2f5fa5a:	75 0c                	jne    2f5fa68 <<standard::voice::Voice>::generate_pair_sample+0xf8>
 2f5fa5c:	48 89 df             	mov    %rbx,%rdi
 2f5fa5f:	e8 ac f0 00 00       	call   2f6eb10 <<standard::envelope::Envelope>::refresh_value>
 2f5fa64:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fa68:	f2 0f 10 43 50       	movsd  0x50(%rbx),%xmm0
 2f5fa6d:	4c 8d a3 a8 01 00 00 	lea    0x1a8(%rbx),%r12
 2f5fa74:	48 83 bb a8 01 00 00 	cmpq   $0x0,0x1a8(%rbx)
 2f5fa7b:	00 
 2f5fa7c:	66 0f 29 44 24 20    	movapd %xmm0,0x20(%rsp)
 2f5fa82:	74 27                	je     2f5faab <<standard::voice::Voice>::generate_pair_sample+0x13b>
 2f5fa84:	80 bb 2a 02 00 00 00 	cmpb   $0x0,0x22a(%rbx)
 2f5fa8b:	0f 85 d4 24 00 00    	jne    2f61f65 <<standard::voice::Voice>::generate_pair_sample+0x25f5>
 2f5fa91:	48 83 bb 10 02 00 00 	cmpq   $0x0,0x210(%rbx)
 2f5fa98:	00 
 2f5fa99:	75 08                	jne    2f5faa3 <<standard::voice::Voice>::generate_pair_sample+0x133>
 2f5fa9b:	4c 89 e7             	mov    %r12,%rdi
 2f5fa9e:	e8 6d f0 00 00       	call   2f6eb10 <<standard::envelope::Envelope>::refresh_value>
 2f5faa3:	f2 0f 10 8b f8 01 00 	movsd  0x1f8(%rbx),%xmm1
 2f5faaa:	00 
 2f5faab:	4c 89 6c 24 08       	mov    %r13,0x8(%rsp)
 2f5fab0:	80 bb e5 0d 00 00 00 	cmpb   $0x0,0xde5(%rbx)
 2f5fab7:	74 42                	je     2f5fafb <<standard::voice::Voice>::generate_pair_sample+0x18b>
 2f5fab9:	f2 0f 59 8b c0 0d 00 	mulsd  0xdc0(%rbx),%xmm1
 2f5fac0:	00 
 2f5fac1:	66 0f 2e 8b c8 0d 00 	ucomisd 0xdc8(%rbx),%xmm1
 2f5fac8:	00 
 2f5fac9:	75 02                	jne    2f5facd <<standard::voice::Voice>::generate_pair_sample+0x15d>
 2f5facb:	7b 2e                	jnp    2f5fafb <<standard::voice::Voice>::generate_pair_sample+0x18b>
 2f5facd:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f5fad1:	f2 0f 5e 05 57 70 0a 	divsd  -0x2f58fa9(%rip),%xmm0        # 6b30 <__abi_tag+0x6834>
 2f5fad8:	fd 
 2f5fad9:	f2 0f 11 4c 24 10    	movsd  %xmm1,0x10(%rsp)
 2f5fadf:	ff 15 cb 64 05 00    	call   *0x564cb(%rip)        # 2fb5fb0 <exp2@GLIBC_2.29>
 2f5fae5:	f2 0f 10 4c 24 10    	movsd  0x10(%rsp),%xmm1
 2f5faeb:	f2 0f 11 8b c8 0d 00 	movsd  %xmm1,0xdc8(%rbx)
 2f5faf2:	00 
 2f5faf3:	f2 0f 11 83 d0 0d 00 	movsd  %xmm0,0xdd0(%rbx)
 2f5fafa:	00 
 2f5fafb:	0f b6 ab 80 00 00 00 	movzbl 0x80(%rbx),%ebp
 2f5fb02:	48 89 df             	mov    %rbx,%rdi
 2f5fb05:	e8 56 f5 00 00       	call   2f6f060 <<standard::envelope::Envelope>::update_sample>
 2f5fb0a:	4c 89 e7             	mov    %r12,%rdi
 2f5fb0d:	e8 4e f5 00 00       	call   2f6f060 <<standard::envelope::Envelope>::update_sample>
 2f5fb12:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb16:	0f 29 84 24 d0 00 00 	movaps %xmm0,0xd0(%rsp)
 2f5fb1d:	00 
 2f5fb1e:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb22:	0f 29 84 24 e0 00 00 	movaps %xmm0,0xe0(%rsp)
 2f5fb29:	00 
 2f5fb2a:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb2e:	0f 29 84 24 f0 00 00 	movaps %xmm0,0xf0(%rsp)
 2f5fb35:	00 
 2f5fb36:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb3a:	0f 29 84 24 00 01 00 	movaps %xmm0,0x100(%rsp)
 2f5fb41:	00 
 2f5fb42:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb46:	0f 29 84 24 10 01 00 	movaps %xmm0,0x110(%rsp)
 2f5fb4d:	00 
 2f5fb4e:	41 0f 10 07          	movups (%r15),%xmm0
 2f5fb52:	0f 29 84 24 20 01 00 	movaps %xmm0,0x120(%rsp)
 2f5fb59:	00 
 2f5fb5a:	66 41 0f 10 07       	movupd (%r15),%xmm0
 2f5fb5f:	66 0f 29 84 24 30 01 	movapd %xmm0,0x130(%rsp)
 2f5fb66:	00 00 
 2f5fb68:	40 84 ed             	test   %bpl,%bpl
 2f5fb6b:	0f 84 b9 1b 00 00    	je     2f6172a <<standard::voice::Voice>::generate_pair_sample+0x1dba>
 2f5fb71:	4c 89 b4 24 b0 00 00 	mov    %r14,0xb0(%rsp)
 2f5fb78:	00 
 2f5fb79:	48 c7 84 24 b8 00 00 	movq   $0x0,0xb8(%rsp)
 2f5fb80:	00 00 00 00 00 
 2f5fb85:	66 0f 10 83 e0 0c 00 	movupd 0xce0(%rbx),%xmm0
 2f5fb8c:	00 
 2f5fb8d:	66 0f 11 84 24 c0 00 	movupd %xmm0,0xc0(%rsp)
 2f5fb94:	00 00 
 2f5fb96:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f5fb9d:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f5fba1:	bd 9b 01 00 00       	mov    $0x19b,%ebp
 2f5fba6:	45 31 f6             	xor    %r14d,%r14d
 2f5fba9:	45 31 ff             	xor    %r15d,%r15d
 2f5fbac:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fbb0:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f5fbb4:	66 0f 29 4c 24 10    	movapd %xmm1,0x10(%rsp)
 2f5fbba:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f5fbc0:	eb 2d                	jmp    2f5fbef <<standard::voice::Voice>::generate_pair_sample+0x27f>
 2f5fbc2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f5fbc9:	1f 84 00 00 00 00 00 
 2f5fbd0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f5fbd4:	49 81 c7 a8 fc ff ff 	add    $0xfffffffffffffca8,%r15
 2f5fbdb:	48 ff cd             	dec    %rbp
 2f5fbde:	49 83 c6 d8          	add    $0xffffffffffffffd8,%r14
 2f5fbe2:	49 81 ff f8 f5 ff ff 	cmp    $0xfffffffffffff5f8,%r15
 2f5fbe9:	0f 84 5c 1b 00 00    	je     2f6174b <<standard::voice::Voice>::generate_pair_sample+0x1ddb>
 2f5fbef:	42 c6 84 33 a7 02 00 	movb   $0x1,0x2a7(%rbx,%r14,1)
 2f5fbf6:	00 01 
 2f5fbf8:	f2 42 0f 11 84 33 90 	movsd  %xmm0,0x290(%rbx,%r14,1)
 2f5fbff:	02 00 00 
 2f5fc02:	4d 85 ff             	test   %r15,%r15
 2f5fc05:	74 19                	je     2f5fc20 <<standard::voice::Voice>::generate_pair_sample+0x2b0>
 2f5fc07:	f2 0f 10 44 eb 18    	movsd  0x18(%rbx,%rbp,8),%xmm0
 2f5fc0d:	f2 0f c2 c5 04       	cmpneqsd %xmm5,%xmm0
 2f5fc12:	66 48 0f 7e c0       	movq   %xmm0,%rax
 2f5fc17:	83 e0 01             	and    $0x1,%eax
 2f5fc1a:	eb 06                	jmp    2f5fc22 <<standard::voice::Voice>::generate_pair_sample+0x2b2>
 2f5fc1c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f5fc20:	31 c0                	xor    %eax,%eax
 2f5fc22:	4b 8d 0c 3a          	lea    (%r10,%r15,1),%rcx
 2f5fc26:	48 81 c1 40 fe ff ff 	add    $0xfffffffffffffe40,%rcx
 2f5fc2d:	4e 8d 24 33          	lea    (%rbx,%r14,1),%r12
 2f5fc31:	49 81 c4 80 02 00 00 	add    $0x280,%r12
 2f5fc38:	42 88 84 33 a6 02 00 	mov    %al,0x2a6(%rbx,%r14,1)
 2f5fc3f:	00 
 2f5fc40:	f2 0f 10 04 eb       	movsd  (%rbx,%rbp,8),%xmm0
 2f5fc45:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5fc49:	0f 85 c1 02 00 00    	jne    2f5ff10 <<standard::voice::Voice>::generate_pair_sample+0x5a0>
 2f5fc4f:	0f 8a bb 02 00 00    	jp     2f5ff10 <<standard::voice::Voice>::generate_pair_sample+0x5a0>
 2f5fc55:	f2 0f 10 84 ec f0 f3 	movsd  -0xc10(%rsp,%rbp,8),%xmm0
 2f5fc5c:	ff ff 
 2f5fc5e:	66 0f 2e c5          	ucomisd %xmm5,%xmm0
 2f5fc62:	0f 85 a8 02 00 00    	jne    2f5ff10 <<standard::voice::Voice>::generate_pair_sample+0x5a0>
 2f5fc68:	0f 8a a2 02 00 00    	jp     2f5ff10 <<standard::voice::Voice>::generate_pair_sample+0x5a0>
 2f5fc6e:	4a 8b 84 33 98 02 00 	mov    0x298(%rbx,%r14,1),%rax
 2f5fc75:	00 
 2f5fc76:	4a 3b 84 3b 20 0c 00 	cmp    0xc20(%rbx,%r15,1),%rax
 2f5fc7d:	00 
 2f5fc7e:	0f 84 8c 0d 00 00    	je     2f60a10 <<standard::voice::Voice>::generate_pair_sample+0x10a0>
 2f5fc84:	42 c6 84 3b a8 0c 00 	movb   $0x0,0xca8(%rbx,%r15,1)
 2f5fc8b:	00 00 
 2f5fc8d:	42 0f b6 94 33 a5 02 	movzbl 0x2a5(%rbx,%r14,1),%edx
 2f5fc94:	00 00 
 2f5fc96:	85 d2                	test   %edx,%edx
 2f5fc98:	0f 84 72 0d 00 00    	je     2f60a10 <<standard::voice::Voice>::generate_pair_sample+0x10a0>
 2f5fc9e:	83 fa 02             	cmp    $0x2,%edx
 2f5fca1:	0f 85 4c 0d 00 00    	jne    2f609f3 <<standard::voice::Voice>::generate_pair_sample+0x1083>
 2f5fca7:	4b 8b 94 3a 08 ff ff 	mov    -0xf8(%r10,%r15,1),%rdx
 2f5fcae:	ff 
 2f5fcaf:	4b 8b bc 3a f0 fe ff 	mov    -0x110(%r10,%r15,1),%rdi
 2f5fcb6:	ff 
 2f5fcb7:	4f 8b 8c 3a f8 fe ff 	mov    -0x108(%r10,%r15,1),%r9
 2f5fcbe:	ff 
 2f5fcbf:	4d 89 ca             	mov    %r9,%r10
 2f5fcc2:	49 c1 e2 11          	shl    $0x11,%r10
 2f5fcc6:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f5fccd:	4a 8b 8c 39 00 ff ff 	mov    -0x100(%rcx,%r15,1),%rcx
 2f5fcd4:	ff 
 2f5fcd5:	48 31 f9             	xor    %rdi,%rcx
 2f5fcd8:	48 89 ce             	mov    %rcx,%rsi
 2f5fcdb:	4c 31 ce             	xor    %r9,%rsi
 2f5fcde:	49 31 d1             	xor    %rdx,%r9
 2f5fce1:	4d 89 c8             	mov    %r9,%r8
 2f5fce4:	49 31 f8             	xor    %rdi,%r8
 2f5fce7:	4c 31 d1             	xor    %r10,%rcx
 2f5fcea:	49 c1 c1 2d          	rol    $0x2d,%r9
 2f5fcee:	49 89 f3             	mov    %rsi,%r11
 2f5fcf1:	49 c1 e3 11          	shl    $0x11,%r11
 2f5fcf5:	4c 31 c1             	xor    %r8,%rcx
 2f5fcf8:	49 89 ca             	mov    %rcx,%r10
 2f5fcfb:	49 31 f2             	xor    %rsi,%r10
 2f5fcfe:	4c 31 ce             	xor    %r9,%rsi
 2f5fd01:	4c 31 d9             	xor    %r11,%rcx
 2f5fd04:	4d 01 c1             	add    %r8,%r9
 2f5fd07:	48 01 fa             	add    %rdi,%rdx
 2f5fd0a:	66 49 0f 6e c1       	movq   %r9,%xmm0
 2f5fd0f:	66 48 0f 6e ca       	movq   %rdx,%xmm1
 2f5fd14:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f5fd18:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f5fd1d:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5fd22:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5fd25:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
 2f5fd2a:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f5fd2f:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5fd34:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5fd37:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
 2f5fd3c:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f5fd40:	66 0f 28 15 68 69 0a 	movapd -0x2f59698(%rip),%xmm2        # 66b0 <__abi_tag+0x63b4>
 2f5fd47:	fd 
 2f5fd48:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5fd4c:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f5fd53:	66 42 0f 11 84 3a 40 	movupd %xmm0,-0x1c0(%rdx,%r15,1)
 2f5fd5a:	fe ff ff 
 2f5fd5d:	4d 89 d1             	mov    %r10,%r9
 2f5fd60:	49 c1 e1 11          	shl    $0x11,%r9
 2f5fd64:	49 31 f0             	xor    %rsi,%r8
 2f5fd67:	48 c1 c6 2d          	rol    $0x2d,%rsi
 2f5fd6b:	4c 31 c1             	xor    %r8,%rcx
 2f5fd6e:	48 89 ca             	mov    %rcx,%rdx
 2f5fd71:	4c 31 d2             	xor    %r10,%rdx
 2f5fd74:	49 31 f2             	xor    %rsi,%r10
 2f5fd77:	4c 89 d7             	mov    %r10,%rdi
 2f5fd7a:	4c 31 c7             	xor    %r8,%rdi
 2f5fd7d:	4c 31 c9             	xor    %r9,%rcx
 2f5fd80:	49 c1 c2 2d          	rol    $0x2d,%r10
 2f5fd84:	49 89 d3             	mov    %rdx,%r11
 2f5fd87:	49 c1 e3 11          	shl    $0x11,%r11
 2f5fd8b:	48 31 f9             	xor    %rdi,%rcx
 2f5fd8e:	49 89 c9             	mov    %rcx,%r9
 2f5fd91:	49 31 d1             	xor    %rdx,%r9
 2f5fd94:	4c 31 d2             	xor    %r10,%rdx
 2f5fd97:	4c 31 d9             	xor    %r11,%rcx
 2f5fd9a:	49 01 fa             	add    %rdi,%r10
 2f5fd9d:	4c 01 c6             	add    %r8,%rsi
 2f5fda0:	66 49 0f 6e c2       	movq   %r10,%xmm0
 2f5fda5:	66 48 0f 6e ce       	movq   %rsi,%xmm1
 2f5fdaa:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f5fdae:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f5fdb3:	66 48 0f 7e ce       	movq   %xmm1,%rsi
 2f5fdb8:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5fdbb:	f2 48 0f 2a c6       	cvtsi2sd %rsi,%xmm0
 2f5fdc0:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f5fdc5:	66 48 0f 7e ce       	movq   %xmm1,%rsi
 2f5fdca:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5fdcd:	f2 48 0f 2a ce       	cvtsi2sd %rsi,%xmm1
 2f5fdd2:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f5fdd6:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5fdda:	48 8d b3 f0 0c 00 00 	lea    0xcf0(%rbx),%rsi
 2f5fde1:	66 42 0f 11 84 3e 50 	movupd %xmm0,-0x1b0(%rsi,%r15,1)
 2f5fde8:	fe ff ff 
 2f5fdeb:	4d 89 c8             	mov    %r9,%r8
 2f5fdee:	49 c1 e0 11          	shl    $0x11,%r8
 2f5fdf2:	48 31 d7             	xor    %rdx,%rdi
 2f5fdf5:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f5fdf9:	48 31 f9             	xor    %rdi,%rcx
 2f5fdfc:	48 89 ce             	mov    %rcx,%rsi
 2f5fdff:	4c 31 ce             	xor    %r9,%rsi
 2f5fe02:	49 31 d1             	xor    %rdx,%r9
 2f5fe05:	4d 89 cb             	mov    %r9,%r11
 2f5fe08:	49 31 fb             	xor    %rdi,%r11
 2f5fe0b:	4c 31 c1             	xor    %r8,%rcx
 2f5fe0e:	49 c1 c1 2d          	rol    $0x2d,%r9
 2f5fe12:	49 89 f5             	mov    %rsi,%r13
 2f5fe15:	49 c1 e5 11          	shl    $0x11,%r13
 2f5fe19:	4c 31 d9             	xor    %r11,%rcx
 2f5fe1c:	49 89 c8             	mov    %rcx,%r8
 2f5fe1f:	49 31 f0             	xor    %rsi,%r8
 2f5fe22:	4c 31 ce             	xor    %r9,%rsi
 2f5fe25:	49 89 f2             	mov    %rsi,%r10
 2f5fe28:	4d 31 da             	xor    %r11,%r10
 2f5fe2b:	4c 31 e9             	xor    %r13,%rcx
 2f5fe2e:	48 c1 c6 2d          	rol    $0x2d,%rsi
 2f5fe32:	4d 01 d9             	add    %r11,%r9
 2f5fe35:	48 01 fa             	add    %rdi,%rdx
 2f5fe38:	66 49 0f 6e c1       	movq   %r9,%xmm0
 2f5fe3d:	66 48 0f 6e ca       	movq   %rdx,%xmm1
 2f5fe42:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f5fe46:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f5fe4b:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5fe50:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5fe53:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
 2f5fe58:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f5fe5d:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5fe62:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5fe65:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
 2f5fe6a:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f5fe6e:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5fe72:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f5fe79:	66 42 0f 11 84 3a 60 	movupd %xmm0,-0x1a0(%rdx,%r15,1)
 2f5fe80:	fe ff ff 
 2f5fe83:	4c 89 c2             	mov    %r8,%rdx
 2f5fe86:	48 c1 e2 11          	shl    $0x11,%rdx
 2f5fe8a:	4c 31 d1             	xor    %r10,%rcx
 2f5fe8d:	48 89 cf             	mov    %rcx,%rdi
 2f5fe90:	4c 31 c7             	xor    %r8,%rdi
 2f5fe93:	49 31 f0             	xor    %rsi,%r8
 2f5fe96:	4c 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%r9
 2f5fe9d:	4b 89 bc 39 f8 fe ff 	mov    %rdi,-0x108(%r9,%r15,1)
 2f5fea4:	ff 
 2f5fea5:	4c 89 c7             	mov    %r8,%rdi
 2f5fea8:	4c 31 d7             	xor    %r10,%rdi
 2f5feab:	4c 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%r9
 2f5feb2:	4b 89 bc 39 f0 fe ff 	mov    %rdi,-0x110(%r9,%r15,1)
 2f5feb9:	ff 
 2f5feba:	48 31 d1             	xor    %rdx,%rcx
 2f5febd:	49 c1 c0 2d          	rol    $0x2d,%r8
 2f5fec1:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f5fec8:	4a 89 8c 3a 00 ff ff 	mov    %rcx,-0x100(%rdx,%r15,1)
 2f5fecf:	ff 
 2f5fed0:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f5fed7:	4e 89 84 39 08 ff ff 	mov    %r8,-0xf8(%rcx,%r15,1)
 2f5fede:	ff 
 2f5fedf:	4c 01 d6             	add    %r10,%rsi
 2f5fee2:	48 c1 ee 0b          	shr    $0xb,%rsi
 2f5fee6:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5fee9:	f2 48 0f 2a c6       	cvtsi2sd %rsi,%xmm0
 2f5feee:	f2 0f 59 05 8a 6b 0a 	mulsd  -0x2f59476(%rip),%xmm0        # 6a80 <__abi_tag+0x6784>
 2f5fef5:	fd 
 2f5fef6:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f5fefd:	f2 42 0f 11 84 39 70 	movsd  %xmm0,-0x190(%rcx,%r15,1)
 2f5ff04:	fe ff ff 
 2f5ff07:	e9 04 0b 00 00       	jmp    2f60a10 <<standard::voice::Voice>::generate_pair_sample+0x10a0>
 2f5ff0c:	0f 1f 40 00          	nopl   0x0(%rax)
 2f5ff10:	4a 8b 84 33 98 02 00 	mov    0x298(%rbx,%r14,1),%rax
 2f5ff17:	00 
 2f5ff18:	4a 3b 84 3b 20 0c 00 	cmp    0xc20(%rbx,%r15,1),%rax
 2f5ff1f:	00 
 2f5ff20:	0f 84 aa 02 00 00    	je     2f601d0 <<standard::voice::Voice>::generate_pair_sample+0x860>
 2f5ff26:	42 c6 84 3b a8 0c 00 	movb   $0x0,0xca8(%rbx,%r15,1)
 2f5ff2d:	00 00 
 2f5ff2f:	42 0f b6 94 33 a5 02 	movzbl 0x2a5(%rbx,%r14,1),%edx
 2f5ff36:	00 00 
 2f5ff38:	85 d2                	test   %edx,%edx
 2f5ff3a:	0f 84 90 02 00 00    	je     2f601d0 <<standard::voice::Voice>::generate_pair_sample+0x860>
 2f5ff40:	83 fa 02             	cmp    $0x2,%edx
 2f5ff43:	0f 85 62 02 00 00    	jne    2f601ab <<standard::voice::Voice>::generate_pair_sample+0x83b>
 2f5ff49:	4b 8b 94 3a 08 ff ff 	mov    -0xf8(%r10,%r15,1),%rdx
 2f5ff50:	ff 
 2f5ff51:	4b 8b bc 3a f0 fe ff 	mov    -0x110(%r10,%r15,1),%rdi
 2f5ff58:	ff 
 2f5ff59:	4f 8b 8c 3a f8 fe ff 	mov    -0x108(%r10,%r15,1),%r9
 2f5ff60:	ff 
 2f5ff61:	4d 89 ca             	mov    %r9,%r10
 2f5ff64:	49 c1 e2 11          	shl    $0x11,%r10
 2f5ff68:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f5ff6f:	4a 8b 8c 39 00 ff ff 	mov    -0x100(%rcx,%r15,1),%rcx
 2f5ff76:	ff 
 2f5ff77:	48 31 f9             	xor    %rdi,%rcx
 2f5ff7a:	48 89 ce             	mov    %rcx,%rsi
 2f5ff7d:	4c 31 ce             	xor    %r9,%rsi
 2f5ff80:	49 31 d1             	xor    %rdx,%r9
 2f5ff83:	4d 89 c8             	mov    %r9,%r8
 2f5ff86:	49 31 f8             	xor    %rdi,%r8
 2f5ff89:	4c 31 d1             	xor    %r10,%rcx
 2f5ff8c:	49 c1 c1 2d          	rol    $0x2d,%r9
 2f5ff90:	49 89 f3             	mov    %rsi,%r11
 2f5ff93:	49 c1 e3 11          	shl    $0x11,%r11
 2f5ff97:	4c 31 c1             	xor    %r8,%rcx
 2f5ff9a:	49 89 ca             	mov    %rcx,%r10
 2f5ff9d:	49 31 f2             	xor    %rsi,%r10
 2f5ffa0:	4c 31 ce             	xor    %r9,%rsi
 2f5ffa3:	4c 31 d9             	xor    %r11,%rcx
 2f5ffa6:	4d 01 c1             	add    %r8,%r9
 2f5ffa9:	48 01 fa             	add    %rdi,%rdx
 2f5ffac:	66 49 0f 6e c1       	movq   %r9,%xmm0
 2f5ffb1:	66 48 0f 6e ca       	movq   %rdx,%xmm1
 2f5ffb6:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f5ffba:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f5ffbf:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5ffc4:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f5ffc7:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
 2f5ffcc:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f5ffd1:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f5ffd6:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f5ffd9:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
 2f5ffde:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f5ffe2:	66 0f 28 15 c6 66 0a 	movapd -0x2f5993a(%rip),%xmm2        # 66b0 <__abi_tag+0x63b4>
 2f5ffe9:	fd 
 2f5ffea:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f5ffee:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f5fff5:	66 42 0f 11 84 3a 40 	movupd %xmm0,-0x1c0(%rdx,%r15,1)
 2f5fffc:	fe ff ff 
 2f5ffff:	4d 89 d1             	mov    %r10,%r9
 2f60002:	49 c1 e1 11          	shl    $0x11,%r9
 2f60006:	49 31 f0             	xor    %rsi,%r8
 2f60009:	48 c1 c6 2d          	rol    $0x2d,%rsi
 2f6000d:	4c 31 c1             	xor    %r8,%rcx
 2f60010:	48 89 ca             	mov    %rcx,%rdx
 2f60013:	4c 31 d2             	xor    %r10,%rdx
 2f60016:	49 31 f2             	xor    %rsi,%r10
 2f60019:	4c 89 d7             	mov    %r10,%rdi
 2f6001c:	4c 31 c7             	xor    %r8,%rdi
 2f6001f:	4c 31 c9             	xor    %r9,%rcx
 2f60022:	49 c1 c2 2d          	rol    $0x2d,%r10
 2f60026:	49 89 d3             	mov    %rdx,%r11
 2f60029:	49 c1 e3 11          	shl    $0x11,%r11
 2f6002d:	48 31 f9             	xor    %rdi,%rcx
 2f60030:	49 89 c9             	mov    %rcx,%r9
 2f60033:	49 31 d1             	xor    %rdx,%r9
 2f60036:	4c 31 d2             	xor    %r10,%rdx
 2f60039:	4c 31 d9             	xor    %r11,%rcx
 2f6003c:	49 01 fa             	add    %rdi,%r10
 2f6003f:	4c 01 c6             	add    %r8,%rsi
 2f60042:	66 49 0f 6e c2       	movq   %r10,%xmm0
 2f60047:	66 48 0f 6e ce       	movq   %rsi,%xmm1
 2f6004c:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f60050:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f60055:	66 48 0f 7e ce       	movq   %xmm1,%rsi
 2f6005a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6005d:	f2 48 0f 2a c6       	cvtsi2sd %rsi,%xmm0
 2f60062:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f60067:	66 48 0f 7e ce       	movq   %xmm1,%rsi
 2f6006c:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f6006f:	f2 48 0f 2a ce       	cvtsi2sd %rsi,%xmm1
 2f60074:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f60078:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f6007c:	48 8d b3 f0 0c 00 00 	lea    0xcf0(%rbx),%rsi
 2f60083:	66 42 0f 11 84 3e 50 	movupd %xmm0,-0x1b0(%rsi,%r15,1)
 2f6008a:	fe ff ff 
 2f6008d:	4d 89 c8             	mov    %r9,%r8
 2f60090:	49 c1 e0 11          	shl    $0x11,%r8
 2f60094:	48 31 d7             	xor    %rdx,%rdi
 2f60097:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f6009b:	48 31 f9             	xor    %rdi,%rcx
 2f6009e:	48 89 ce             	mov    %rcx,%rsi
 2f600a1:	4c 31 ce             	xor    %r9,%rsi
 2f600a4:	49 31 d1             	xor    %rdx,%r9
 2f600a7:	4d 89 cb             	mov    %r9,%r11
 2f600aa:	49 31 fb             	xor    %rdi,%r11
 2f600ad:	4c 31 c1             	xor    %r8,%rcx
 2f600b0:	49 c1 c1 2d          	rol    $0x2d,%r9
 2f600b4:	49 89 f5             	mov    %rsi,%r13
 2f600b7:	49 c1 e5 11          	shl    $0x11,%r13
 2f600bb:	4c 31 d9             	xor    %r11,%rcx
 2f600be:	49 89 c8             	mov    %rcx,%r8
 2f600c1:	49 31 f0             	xor    %rsi,%r8
 2f600c4:	4c 31 ce             	xor    %r9,%rsi
 2f600c7:	49 89 f2             	mov    %rsi,%r10
 2f600ca:	4d 31 da             	xor    %r11,%r10
 2f600cd:	4c 31 e9             	xor    %r13,%rcx
 2f600d0:	48 c1 c6 2d          	rol    $0x2d,%rsi
 2f600d4:	4d 01 d9             	add    %r11,%r9
 2f600d7:	48 01 fa             	add    %rdi,%rdx
 2f600da:	66 49 0f 6e c1       	movq   %r9,%xmm0
 2f600df:	66 48 0f 6e ca       	movq   %rdx,%xmm1
 2f600e4:	66 0f 6c c8          	punpcklqdq %xmm0,%xmm1
 2f600e8:	66 0f 73 d1 0b       	psrlq  $0xb,%xmm1
 2f600ed:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f600f2:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f600f5:	f2 48 0f 2a c2       	cvtsi2sd %rdx,%xmm0
 2f600fa:	66 0f 70 c9 ee       	pshufd $0xee,%xmm1,%xmm1
 2f600ff:	66 48 0f 7e ca       	movq   %xmm1,%rdx
 2f60104:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f60107:	f2 48 0f 2a ca       	cvtsi2sd %rdx,%xmm1
 2f6010c:	66 0f 14 c1          	unpcklpd %xmm1,%xmm0
 2f60110:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f60114:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f6011b:	66 42 0f 11 84 3a 60 	movupd %xmm0,-0x1a0(%rdx,%r15,1)
 2f60122:	fe ff ff 
 2f60125:	4c 89 c2             	mov    %r8,%rdx
 2f60128:	48 c1 e2 11          	shl    $0x11,%rdx
 2f6012c:	4c 31 d1             	xor    %r10,%rcx
 2f6012f:	48 89 cf             	mov    %rcx,%rdi
 2f60132:	4c 31 c7             	xor    %r8,%rdi
 2f60135:	49 31 f0             	xor    %rsi,%r8
 2f60138:	4c 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%r9
 2f6013f:	4b 89 bc 39 f8 fe ff 	mov    %rdi,-0x108(%r9,%r15,1)
 2f60146:	ff 
 2f60147:	4c 89 c7             	mov    %r8,%rdi
 2f6014a:	4c 31 d7             	xor    %r10,%rdi
 2f6014d:	4c 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%r9
 2f60154:	4b 89 bc 39 f0 fe ff 	mov    %rdi,-0x110(%r9,%r15,1)
 2f6015b:	ff 
 2f6015c:	48 31 d1             	xor    %rdx,%rcx
 2f6015f:	49 c1 c0 2d          	rol    $0x2d,%r8
 2f60163:	48 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%rdx
 2f6016a:	4a 89 8c 3a 00 ff ff 	mov    %rcx,-0x100(%rdx,%r15,1)
 2f60171:	ff 
 2f60172:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f60179:	4e 89 84 39 08 ff ff 	mov    %r8,-0xf8(%rcx,%r15,1)
 2f60180:	ff 
 2f60181:	4c 01 d6             	add    %r10,%rsi
 2f60184:	48 c1 ee 0b          	shr    $0xb,%rsi
 2f60188:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6018b:	f2 48 0f 2a c6       	cvtsi2sd %rsi,%xmm0
 2f60190:	f2 0f 59 05 e8 68 0a 	mulsd  -0x2f59718(%rip),%xmm0        # 6a80 <__abi_tag+0x6784>
 2f60197:	fd 
 2f60198:	48 8d 8b f0 0c 00 00 	lea    0xcf0(%rbx),%rcx
 2f6019f:	f2 42 0f 11 84 39 70 	movsd  %xmm0,-0x190(%rcx,%r15,1)
 2f601a6:	fe ff ff 
 2f601a9:	eb 25                	jmp    2f601d0 <<standard::voice::Voice>::generate_pair_sample+0x860>
 2f601ab:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f601af:	66 0f 11 41 20       	movupd %xmm0,0x20(%rcx)
 2f601b4:	66 0f 11 41 10       	movupd %xmm0,0x10(%rcx)
 2f601b9:	66 0f 11 01          	movupd %xmm0,(%rcx)
 2f601bd:	48 c7 41 30 00 00 00 	movq   $0x0,0x30(%rcx)
 2f601c4:	00 
 2f601c5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f601cc:	00 00 00 00 
 2f601d0:	4e 8d 2c 3b          	lea    (%rbx,%r15,1),%r13
 2f601d4:	49 81 c5 58 09 00 00 	add    $0x958,%r13
 2f601db:	4a 89 84 3b 20 0c 00 	mov    %rax,0xc20(%rbx,%r15,1)
 2f601e2:	00 
 2f601e3:	4c 89 ef             	mov    %r13,%rdi
 2f601e6:	4c 89 e6             	mov    %r12,%rsi
 2f601e9:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f601ee:	e8 7d 2b 00 00       	call   2f62d70 <<standard::oscillator::Oscillator>::refresh_frequency>
 2f601f3:	42 0f b6 84 33 a4 02 	movzbl 0x2a4(%rbx,%r14,1),%eax
 2f601fa:	00 00 
 2f601fc:	85 c0                	test   %eax,%eax
 2f601fe:	0f 84 ec 02 00 00    	je     2f604f0 <<standard::voice::Voice>::generate_pair_sample+0xb80>
 2f60204:	83 f8 04             	cmp    $0x4,%eax
 2f60207:	0f 85 03 03 00 00    	jne    2f60510 <<standard::voice::Voice>::generate_pair_sample+0xba0>
 2f6020d:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f60214:	43 c6 44 3a b8 00    	movb   $0x0,-0x48(%r10,%r15,1)
 2f6021a:	4b 8b b4 3a e8 fe ff 	mov    -0x118(%r10,%r15,1),%rsi
 2f60221:	ff 
 2f60222:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60226:	66 0f 29 84 24 90 00 	movapd %xmm0,0x90(%rsp)
 2f6022d:	00 00 
 2f6022f:	66 0f 29 84 24 80 00 	movapd %xmm0,0x80(%rsp)
 2f60236:	00 00 
 2f60238:	66 0f 29 44 24 70    	movapd %xmm0,0x70(%rsp)
 2f6023e:	48 c7 84 24 a0 00 00 	movq   $0x0,0xa0(%rsp)
 2f60245:	00 00 00 00 00 
 2f6024a:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6024e:	f2 0f 10 0d 2a 68 0a 	movsd  -0x2f597d6(%rip),%xmm1        # 6a80 <__abi_tag+0x6784>
 2f60255:	fd 
 2f60256:	f2 0f 10 15 52 67 0a 	movsd  -0x2f598ae(%rip),%xmm2        # 69b0 <__abi_tag+0x66b4>
 2f6025d:	fd 
 2f6025e:	0f 83 b8 1c 00 00    	jae    2f61f1c <<standard::voice::Voice>::generate_pair_sample+0x25ac>
 2f60264:	48 85 f6             	test   %rsi,%rsi
 2f60267:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f6026d:	f2 44 0f 10 2d 02 68 	movsd  -0x2f597fe(%rip),%xmm13        # 6a78 <__abi_tag+0x677c>
 2f60274:	0a fd 
 2f60276:	0f 84 2b 02 00 00    	je     2f604a7 <<standard::voice::Voice>::generate_pair_sample+0xb37>
 2f6027c:	4b 8b 8c 3a 10 ff ff 	mov    -0xf0(%r10,%r15,1),%rcx
 2f60283:	ff 
 2f60284:	4b 8b 84 3a 18 ff ff 	mov    -0xe8(%r10,%r15,1),%rax
 2f6028b:	ff 
 2f6028c:	4b 8b 94 3a 28 ff ff 	mov    -0xd8(%r10,%r15,1),%rdx
 2f60293:	ff 
 2f60294:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60298:	49 89 c1             	mov    %rax,%r9
 2f6029b:	49 c1 e1 11          	shl    $0x11,%r9
 2f6029f:	4b 8b bc 3a 20 ff ff 	mov    -0xe0(%r10,%r15,1),%rdi
 2f602a6:	ff 
 2f602a7:	48 31 cf             	xor    %rcx,%rdi
 2f602aa:	48 31 c2             	xor    %rax,%rdx
 2f602ad:	48 31 f8             	xor    %rdi,%rax
 2f602b0:	48 31 d1             	xor    %rdx,%rcx
 2f602b3:	4c 31 cf             	xor    %r9,%rdi
 2f602b6:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f602ba:	49 c1 e8 0b          	shr    $0xb,%r8
 2f602be:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f602c1:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f602c6:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f602ca:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f602ce:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f602d2:	f2 0f 11 44 24 70    	movsd  %xmm0,0x70(%rsp)
 2f602d8:	48 83 fe 01          	cmp    $0x1,%rsi
 2f602dc:	0f 84 a5 01 00 00    	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f602e2:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f602e6:	49 89 c1             	mov    %rax,%r9
 2f602e9:	49 c1 e1 11          	shl    $0x11,%r9
 2f602ed:	48 31 cf             	xor    %rcx,%rdi
 2f602f0:	48 31 c2             	xor    %rax,%rdx
 2f602f3:	48 31 f8             	xor    %rdi,%rax
 2f602f6:	48 31 d1             	xor    %rdx,%rcx
 2f602f9:	4c 31 cf             	xor    %r9,%rdi
 2f602fc:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60300:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60304:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60307:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f6030c:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f60310:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60314:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f60318:	f2 0f 11 44 24 78    	movsd  %xmm0,0x78(%rsp)
 2f6031e:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60322:	0f 84 5f 01 00 00    	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f60328:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6032c:	49 89 c1             	mov    %rax,%r9
 2f6032f:	49 c1 e1 11          	shl    $0x11,%r9
 2f60333:	48 31 cf             	xor    %rcx,%rdi
 2f60336:	48 31 c2             	xor    %rax,%rdx
 2f60339:	48 31 f8             	xor    %rdi,%rax
 2f6033c:	48 31 d1             	xor    %rdx,%rcx
 2f6033f:	4c 31 cf             	xor    %r9,%rdi
 2f60342:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60346:	49 c1 e8 0b          	shr    $0xb,%r8
 2f6034a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6034d:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60352:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f60356:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f6035a:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f6035e:	f2 0f 11 84 24 80 00 	movsd  %xmm0,0x80(%rsp)
 2f60365:	00 00 
 2f60367:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6036b:	0f 84 16 01 00 00    	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f60371:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60375:	49 89 c1             	mov    %rax,%r9
 2f60378:	49 c1 e1 11          	shl    $0x11,%r9
 2f6037c:	48 31 cf             	xor    %rcx,%rdi
 2f6037f:	48 31 c2             	xor    %rax,%rdx
 2f60382:	48 31 f8             	xor    %rdi,%rax
 2f60385:	48 31 d1             	xor    %rdx,%rcx
 2f60388:	4c 31 cf             	xor    %r9,%rdi
 2f6038b:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f6038f:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60393:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60396:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f6039b:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f6039f:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f603a3:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f603a7:	f2 0f 11 84 24 88 00 	movsd  %xmm0,0x88(%rsp)
 2f603ae:	00 00 
 2f603b0:	48 83 fe 04          	cmp    $0x4,%rsi
 2f603b4:	0f 84 cd 00 00 00    	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f603ba:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f603be:	49 89 c1             	mov    %rax,%r9
 2f603c1:	49 c1 e1 11          	shl    $0x11,%r9
 2f603c5:	48 31 cf             	xor    %rcx,%rdi
 2f603c8:	48 31 c2             	xor    %rax,%rdx
 2f603cb:	48 31 f8             	xor    %rdi,%rax
 2f603ce:	48 31 d1             	xor    %rdx,%rcx
 2f603d1:	4c 31 cf             	xor    %r9,%rdi
 2f603d4:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f603d8:	49 c1 e8 0b          	shr    $0xb,%r8
 2f603dc:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f603df:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f603e4:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f603e8:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f603ec:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f603f0:	f2 0f 11 84 24 90 00 	movsd  %xmm0,0x90(%rsp)
 2f603f7:	00 00 
 2f603f9:	48 83 fe 05          	cmp    $0x5,%rsi
 2f603fd:	0f 84 84 00 00 00    	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f60403:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f60407:	49 89 c1             	mov    %rax,%r9
 2f6040a:	49 c1 e1 11          	shl    $0x11,%r9
 2f6040e:	48 31 cf             	xor    %rcx,%rdi
 2f60411:	48 31 c2             	xor    %rax,%rdx
 2f60414:	48 31 f8             	xor    %rdi,%rax
 2f60417:	48 31 d1             	xor    %rdx,%rcx
 2f6041a:	4c 31 cf             	xor    %r9,%rdi
 2f6041d:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60421:	49 c1 e8 0b          	shr    $0xb,%r8
 2f60425:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60428:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f6042d:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f60431:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f60435:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f60439:	f2 0f 11 84 24 98 00 	movsd  %xmm0,0x98(%rsp)
 2f60440:	00 00 
 2f60442:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60446:	74 3f                	je     2f60487 <<standard::voice::Voice>::generate_pair_sample+0xb17>
 2f60448:	4c 8d 04 11          	lea    (%rcx,%rdx,1),%r8
 2f6044c:	49 89 c1             	mov    %rax,%r9
 2f6044f:	49 c1 e1 11          	shl    $0x11,%r9
 2f60453:	48 31 cf             	xor    %rcx,%rdi
 2f60456:	48 31 c2             	xor    %rax,%rdx
 2f60459:	48 31 f8             	xor    %rdi,%rax
 2f6045c:	48 31 d1             	xor    %rdx,%rcx
 2f6045f:	48 c1 c2 2d          	rol    $0x2d,%rdx
 2f60463:	4c 31 cf             	xor    %r9,%rdi
 2f60466:	49 c1 e8 0b          	shr    $0xb,%r8
 2f6046a:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f6046d:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
 2f60472:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 2f60476:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
 2f6047a:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f6047e:	f2 0f 11 84 24 a0 00 	movsd  %xmm0,0xa0(%rsp)
 2f60485:	00 00 
 2f60487:	4b 89 8c 3a 10 ff ff 	mov    %rcx,-0xf0(%r10,%r15,1)
 2f6048e:	ff 
 2f6048f:	4b 89 94 3a 28 ff ff 	mov    %rdx,-0xd8(%r10,%r15,1)
 2f60496:	ff 
 2f60497:	4b 89 84 3a 18 ff ff 	mov    %rax,-0xe8(%r10,%r15,1)
 2f6049e:	ff 
 2f6049f:	4b 89 bc 3a 20 ff ff 	mov    %rdi,-0xe0(%r10,%r15,1)
 2f604a6:	ff 
 2f604a7:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
 2f604ae:	00 
 2f604af:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
 2f604b4:	66 0f 28 44 24 70    	movapd 0x70(%rsp),%xmm0
 2f604ba:	66 0f 28 8c 24 80 00 	movapd 0x80(%rsp),%xmm1
 2f604c1:	00 00 
 2f604c3:	66 0f 28 94 24 90 00 	movapd 0x90(%rsp),%xmm2
 2f604ca:	00 00 
 2f604cc:	66 0f 29 54 24 50    	movapd %xmm2,0x50(%rsp)
 2f604d2:	66 0f 29 4c 24 40    	movapd %xmm1,0x40(%rsp)
 2f604d8:	66 0f 29 44 24 30    	movapd %xmm0,0x30(%rsp)
 2f604de:	e9 d9 0a 00 00       	jmp    2f60fbc <<standard::voice::Voice>::generate_pair_sample+0x164c>
 2f604e3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f604ea:	84 00 00 00 00 00 
 2f604f0:	42 80 bc 33 a6 02 00 	cmpb   $0x0,0x2a6(%rbx,%r14,1)
 2f604f7:	00 00 
 2f604f9:	74 40                	je     2f6053b <<standard::voice::Voice>::generate_pair_sample+0xbcb>
 2f604fb:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60500:	4c 89 ee             	mov    %r13,%rsi
 2f60503:	4c 89 e2             	mov    %r12,%rdx
 2f60506:	e8 25 9b 00 00       	call   2f6a030 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<true>>
 2f6050b:	eb 13                	jmp    2f60520 <<standard::voice::Voice>::generate_pair_sample+0xbb0>
 2f6050d:	0f 1f 00             	nopl   (%rax)
 2f60510:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60515:	4c 89 ee             	mov    %r13,%rsi
 2f60518:	4c 89 e2             	mov    %r12,%rdx
 2f6051b:	e8 b0 a7 00 00       	call   2f6acd0 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true>>
 2f60520:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f60526:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f6052d:	f2 44 0f 10 2d 42 65 	movsd  -0x2f59abe(%rip),%xmm13        # 6a78 <__abi_tag+0x677c>
 2f60534:	0a fd 
 2f60536:	e9 86 0a 00 00       	jmp    2f60fc1 <<standard::voice::Voice>::generate_pair_sample+0x1651>
 2f6053b:	4a 8d 04 33          	lea    (%rbx,%r14,1),%rax
 2f6053f:	4a 8b b4 3b d8 0b 00 	mov    0xbd8(%rbx,%r15,1),%rsi
 2f60546:	00 
 2f60547:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f6054e:	43 c6 44 3a b8 00    	movb   $0x0,-0x48(%r10,%r15,1)
 2f60554:	f2 0f 10 a8 90 02 00 	movsd  0x290(%rax),%xmm5
 2f6055b:	00 
 2f6055c:	66 0f e6 c5          	cvttpd2dq %xmm5,%xmm0
 2f60560:	f3 0f e6 c0          	cvtdq2pd %xmm0,%xmm0
 2f60564:	f2 0f 5c e8          	subsd  %xmm0,%xmm5
 2f60568:	66 45 0f 57 e4       	xorpd  %xmm12,%xmm12
 2f6056d:	66 41 0f 2e ec       	ucomisd %xmm12,%xmm5
 2f60572:	66 44 0f 28 0d f5 5d 	movapd -0x2f5a20b(%rip),%xmm9        # 6370 <__abi_tag+0x6074>
 2f60579:	0a fd 
 2f6057b:	f2 44 0f 10 05 54 66 	movsd  -0x2f599ac(%rip),%xmm8        # 6bd8 <__abi_tag+0x68dc>
 2f60582:	0a fd 
 2f60584:	0f 85 0c 08 00 00    	jne    2f60d96 <<standard::voice::Voice>::generate_pair_sample+0x1426>
 2f6058a:	0f 8a 06 08 00 00    	jp     2f60d96 <<standard::voice::Voice>::generate_pair_sample+0x1426>
 2f60590:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60594:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f6059a:	f2 44 0f 10 2d d5 64 	movsd  -0x2f59b2b(%rip),%xmm13        # 6a78 <__abi_tag+0x677c>
 2f605a1:	0a fd 
 2f605a3:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f605a8:	48 8d 3d 91 e8 82 ff 	lea    -0x7d176f(%rip),%rdi        # 278ee40 <standard::oscillator::tables::SINE>
 2f605af:	0f 83 7b 19 00 00    	jae    2f61f30 <<standard::voice::Voice>::generate_pair_sample+0x25c0>
 2f605b5:	48 85 f6             	test   %rsi,%rsi
 2f605b8:	0f 84 e8 08 00 00    	je     2f60ea6 <<standard::voice::Voice>::generate_pair_sample+0x1536>
 2f605be:	f2 43 0f 10 84 3a 40 	movsd  -0x1c0(%r10,%r15,1),%xmm0
 2f605c5:	fe ff ff 
 2f605c8:	f2 44 0f 10 15 ef 63 	movsd  -0x2f59c11(%rip),%xmm10        # 69c0 <__abi_tag+0x66c4>
 2f605cf:	0a fd 
 2f605d1:	f2 41 0f 59 c2       	mulsd  %xmm10,%xmm0
 2f605d6:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f605da:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
 2f605de:	f2 0f 10 2d fa 63 0a 	movsd  -0x2f59c06(%rip),%xmm5        # 69e0 <__abi_tag+0x66e4>
 2f605e5:	fd 
 2f605e6:	66 0f 28 d5          	movapd %xmm5,%xmm2
 2f605ea:	f2 0f 5d d1          	minsd  %xmm1,%xmm2
 2f605ee:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f605f3:	89 c1                	mov    %eax,%ecx
 2f605f5:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f605f8:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f605fd:	89 c1                	mov    %eax,%ecx
 2f605ff:	83 e1 01             	and    $0x1,%ecx
 2f60602:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f60605:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f60609:	f2 0f 5c d0          	subsd  %xmm0,%xmm2
 2f6060d:	f2 0f 58 d1          	addsd  %xmm1,%xmm2
 2f60611:	66 41 0f 54 d1       	andpd  %xmm9,%xmm2
 2f60616:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f6061b:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f6061f:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60625:	0f 43 ca             	cmovae %edx,%ecx
 2f60628:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f6062c:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f60631:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f60637:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f6063b:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f6063f:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f60643:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f60647:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f6064b:	83 e0 02             	and    $0x2,%eax
 2f6064e:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60651:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f60655:	66 41 0f 28 c5       	movapd %xmm13,%xmm0
 2f6065a:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f6065e:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f60662:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60666:	0f 84 2d 08 00 00    	je     2f60e99 <<standard::voice::Voice>::generate_pair_sample+0x1529>
 2f6066c:	f2 43 0f 10 8c 3a 48 	movsd  -0x1b8(%r10,%r15,1),%xmm1
 2f60673:	fe ff ff 
 2f60676:	f2 41 0f 59 ca       	mulsd  %xmm10,%xmm1
 2f6067b:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6067f:	f2 0f 5f d1          	maxsd  %xmm1,%xmm2
 2f60683:	66 0f 28 dd          	movapd %xmm5,%xmm3
 2f60687:	f2 0f 5d da          	minsd  %xmm2,%xmm3
 2f6068b:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f60690:	89 c1                	mov    %eax,%ecx
 2f60692:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60695:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f6069a:	89 c1                	mov    %eax,%ecx
 2f6069c:	83 e1 01             	and    $0x1,%ecx
 2f6069f:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f606a2:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f606a6:	f2 0f 5c d9          	subsd  %xmm1,%xmm3
 2f606aa:	f2 0f 58 da          	addsd  %xmm2,%xmm3
 2f606ae:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f606b3:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f606b8:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f606bc:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f606c2:	0f 43 ca             	cmovae %edx,%ecx
 2f606c5:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f606c9:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f606ce:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f606d4:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f606d8:	66 44 0f 28 e5       	movapd %xmm5,%xmm12
 2f606dd:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f606e0:	f2 0f 2a e9          	cvtsi2sd %ecx,%xmm5
 2f606e4:	f2 0f 5c dd          	subsd  %xmm5,%xmm3
 2f606e8:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f606ec:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f606f0:	83 e0 02             	and    $0x2,%eax
 2f606f3:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f606f6:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f606fa:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f606ff:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f60703:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f60707:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6070b:	0f 84 71 08 00 00    	je     2f60f82 <<standard::voice::Voice>::generate_pair_sample+0x1612>
 2f60711:	f2 43 0f 10 94 3a 50 	movsd  -0x1b0(%r10,%r15,1),%xmm2
 2f60718:	fe ff ff 
 2f6071b:	f2 41 0f 59 d2       	mulsd  %xmm10,%xmm2
 2f60720:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60724:	f2 0f 5f da          	maxsd  %xmm2,%xmm3
 2f60728:	66 41 0f 28 e4       	movapd %xmm12,%xmm4
 2f6072d:	f2 0f 5d e3          	minsd  %xmm3,%xmm4
 2f60731:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f60736:	89 c1                	mov    %eax,%ecx
 2f60738:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6073b:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f60740:	89 c1                	mov    %eax,%ecx
 2f60742:	83 e1 01             	and    $0x1,%ecx
 2f60745:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60748:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f6074c:	f2 0f 5c e2          	subsd  %xmm2,%xmm4
 2f60750:	f2 0f 58 e3          	addsd  %xmm3,%xmm4
 2f60754:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f60759:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f6075e:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f60762:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60768:	0f 43 ca             	cmovae %edx,%ecx
 2f6076b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6076f:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f60774:	f2 0f 10 6c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm5
 2f6077a:	f2 0f 5c ea          	subsd  %xmm2,%xmm5
 2f6077e:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f60782:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f60786:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f6078a:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f6078e:	83 e0 02             	and    $0x2,%eax
 2f60791:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f60794:	f2 0f 2a e8          	cvtsi2sd %eax,%xmm5
 2f60798:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f6079d:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f607a1:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f607a5:	48 83 fe 03          	cmp    $0x3,%rsi
 2f607a9:	0f 84 d7 07 00 00    	je     2f60f86 <<standard::voice::Voice>::generate_pair_sample+0x1616>
 2f607af:	f2 43 0f 10 9c 3a 58 	movsd  -0x1a8(%r10,%r15,1),%xmm3
 2f607b6:	fe ff ff 
 2f607b9:	f2 41 0f 59 da       	mulsd  %xmm10,%xmm3
 2f607be:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f607c2:	f2 0f 5f e3          	maxsd  %xmm3,%xmm4
 2f607c6:	66 41 0f 28 ec       	movapd %xmm12,%xmm5
 2f607cb:	f2 0f 5d ec          	minsd  %xmm4,%xmm5
 2f607cf:	f2 48 0f 2c c5       	cvttsd2si %xmm5,%rax
 2f607d4:	89 c1                	mov    %eax,%ecx
 2f607d6:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f607d9:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f607de:	89 c1                	mov    %eax,%ecx
 2f607e0:	83 e1 01             	and    $0x1,%ecx
 2f607e3:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f607e6:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f607ea:	f2 0f 5c eb          	subsd  %xmm3,%xmm5
 2f607ee:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f607f2:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f607f7:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f607fc:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f60800:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60806:	0f 43 ca             	cmovae %edx,%ecx
 2f60809:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f6080d:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f60812:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f60818:	f2 0f 5c f3          	subsd  %xmm3,%xmm6
 2f6081c:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f60820:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f60824:	f2 0f 59 ee          	mulsd  %xmm6,%xmm5
 2f60828:	f2 0f 58 eb          	addsd  %xmm3,%xmm5
 2f6082c:	83 e0 02             	and    $0x2,%eax
 2f6082f:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f60832:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f60836:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f6083b:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f6083f:	f2 0f 59 dd          	mulsd  %xmm5,%xmm3
 2f60843:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60847:	0f 84 3d 07 00 00    	je     2f60f8a <<standard::voice::Voice>::generate_pair_sample+0x161a>
 2f6084d:	f2 43 0f 10 a4 3a 60 	movsd  -0x1a0(%r10,%r15,1),%xmm4
 2f60854:	fe ff ff 
 2f60857:	f2 41 0f 59 e2       	mulsd  %xmm10,%xmm4
 2f6085c:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60860:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f60864:	66 41 0f 28 f4       	movapd %xmm12,%xmm6
 2f60869:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f6086d:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f60872:	89 c1                	mov    %eax,%ecx
 2f60874:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f60877:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f6087c:	89 c1                	mov    %eax,%ecx
 2f6087e:	83 e1 01             	and    $0x1,%ecx
 2f60881:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f60884:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f60888:	f2 0f 5c ec          	subsd  %xmm4,%xmm5
 2f6088c:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f60890:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f60895:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f6089a:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f6089e:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f608a4:	0f 43 ca             	cmovae %edx,%ecx
 2f608a7:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f608ab:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f608b0:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f608b6:	f2 0f 5c fc          	subsd  %xmm4,%xmm7
 2f608ba:	66 45 0f 28 f8       	movapd %xmm8,%xmm15
 2f608bf:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f608c4:	f2 41 0f 5c e8       	subsd  %xmm8,%xmm5
 2f608c9:	f2 0f 59 ef          	mulsd  %xmm7,%xmm5
 2f608cd:	f2 0f 58 ec          	addsd  %xmm4,%xmm5
 2f608d1:	83 e0 02             	and    $0x2,%eax
 2f608d4:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f608d7:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f608db:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f608e0:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f608e4:	f2 0f 59 e5          	mulsd  %xmm5,%xmm4
 2f608e8:	48 83 fe 05          	cmp    $0x5,%rsi
 2f608ec:	0f 84 9c 06 00 00    	je     2f60f8e <<standard::voice::Voice>::generate_pair_sample+0x161e>
 2f608f2:	f2 43 0f 10 b4 3a 68 	movsd  -0x198(%r10,%r15,1),%xmm6
 2f608f9:	fe ff ff 
 2f608fc:	f2 41 0f 59 f2       	mulsd  %xmm10,%xmm6
 2f60901:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60905:	f2 0f 5f ee          	maxsd  %xmm6,%xmm5
 2f60909:	66 41 0f 28 fc       	movapd %xmm12,%xmm7
 2f6090e:	f2 0f 5d fd          	minsd  %xmm5,%xmm7
 2f60912:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f60917:	89 c1                	mov    %eax,%ecx
 2f60919:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f6091c:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f60921:	89 c1                	mov    %eax,%ecx
 2f60923:	83 e1 01             	and    $0x1,%ecx
 2f60926:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f60929:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f6092d:	f2 0f 5c ee          	subsd  %xmm6,%xmm5
 2f60931:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f60935:	66 41 0f 54 e9       	andpd  %xmm9,%xmm5
 2f6093a:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f6093f:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f60943:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60949:	0f 43 ca             	cmovae %edx,%ecx
 2f6094c:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60950:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f60955:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f6095c:	f2 44 0f 5c c6       	subsd  %xmm6,%xmm8
 2f60961:	66 45 0f 28 f1       	movapd %xmm9,%xmm14
 2f60966:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f6096b:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f60970:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f60975:	f2 0f 58 ee          	addsd  %xmm6,%xmm5
 2f60979:	83 e0 02             	and    $0x2,%eax
 2f6097c:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f60980:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f60985:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f6098a:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f6098f:	f2 0f 59 f5          	mulsd  %xmm5,%xmm6
 2f60993:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60997:	0f 84 f5 05 00 00    	je     2f60f92 <<standard::voice::Voice>::generate_pair_sample+0x1622>
 2f6099d:	f2 43 0f 10 bc 3a 70 	movsd  -0x190(%r10,%r15,1),%xmm7
 2f609a4:	fe ff ff 
 2f609a7:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f609ac:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f609b0:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f609b4:	66 45 0f 28 c4       	movapd %xmm12,%xmm8
 2f609b9:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f609be:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f609c3:	89 c1                	mov    %eax,%ecx
 2f609c5:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f609c8:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f609cd:	89 c1                	mov    %eax,%ecx
 2f609cf:	83 e1 01             	and    $0x1,%ecx
 2f609d2:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f609d6:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f609db:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f609df:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f609e4:	66 41 0f 54 ee       	andpd  %xmm14,%xmm5
 2f609e9:	f2 41 0f 59 ef       	mulsd  %xmm15,%xmm5
 2f609ee:	e9 e3 0c 00 00       	jmp    2f616d6 <<standard::voice::Voice>::generate_pair_sample+0x1d66>
 2f609f3:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f609f7:	66 0f 11 41 20       	movupd %xmm0,0x20(%rcx)
 2f609fc:	66 0f 11 41 10       	movupd %xmm0,0x10(%rcx)
 2f60a01:	66 0f 11 01          	movupd %xmm0,(%rcx)
 2f60a05:	48 c7 41 30 00 00 00 	movq   $0x0,0x30(%rcx)
 2f60a0c:	00 
 2f60a0d:	0f 1f 00             	nopl   (%rax)
 2f60a10:	4e 8d 2c 3b          	lea    (%rbx,%r15,1),%r13
 2f60a14:	49 81 c5 58 09 00 00 	add    $0x958,%r13
 2f60a1b:	4a 89 84 3b 20 0c 00 	mov    %rax,0xc20(%rbx,%r15,1)
 2f60a22:	00 
 2f60a23:	4c 89 ef             	mov    %r13,%rdi
 2f60a26:	4c 89 e6             	mov    %r12,%rsi
 2f60a29:	66 41 0f 28 c3       	movapd %xmm11,%xmm0
 2f60a2e:	e8 3d 23 00 00       	call   2f62d70 <<standard::oscillator::Oscillator>::refresh_frequency>
 2f60a33:	42 0f b6 84 33 a4 02 	movzbl 0x2a4(%rbx,%r14,1),%eax
 2f60a3a:	00 00 
 2f60a3c:	85 c0                	test   %eax,%eax
 2f60a3e:	0f 84 67 01 00 00    	je     2f60bab <<standard::voice::Voice>::generate_pair_sample+0x123b>
 2f60a44:	83 f8 04             	cmp    $0x4,%eax
 2f60a47:	0f 85 7b 01 00 00    	jne    2f60bc8 <<standard::voice::Voice>::generate_pair_sample+0x1258>
 2f60a4d:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f60a54:	43 c6 44 3a b8 00    	movb   $0x0,-0x48(%r10,%r15,1)
 2f60a5a:	4b 8b b4 3a e8 fe ff 	mov    -0x118(%r10,%r15,1),%rsi
 2f60a61:	ff 
 2f60a62:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60a66:	0f 83 b0 14 00 00    	jae    2f61f1c <<standard::voice::Voice>::generate_pair_sample+0x25ac>
 2f60a6c:	48 85 f6             	test   %rsi,%rsi
 2f60a6f:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f60a75:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60a79:	f2 0f 10 15 f7 5f 0a 	movsd  -0x2f5a009(%rip),%xmm2        # 6a78 <__abi_tag+0x677c>
 2f60a80:	fd 
 2f60a81:	0f 84 7f 01 00 00    	je     2f60c06 <<standard::voice::Voice>::generate_pair_sample+0x1296>
 2f60a87:	4b 8b 84 3a 10 ff ff 	mov    -0xf0(%r10,%r15,1),%rax
 2f60a8e:	ff 
 2f60a8f:	4b 8b 8c 3a 18 ff ff 	mov    -0xe8(%r10,%r15,1),%rcx
 2f60a96:	ff 
 2f60a97:	49 89 c8             	mov    %rcx,%r8
 2f60a9a:	49 c1 e0 11          	shl    $0x11,%r8
 2f60a9e:	4b 8b 94 3a 20 ff ff 	mov    -0xe0(%r10,%r15,1),%rdx
 2f60aa5:	ff 
 2f60aa6:	48 31 c2             	xor    %rax,%rdx
 2f60aa9:	48 89 d7             	mov    %rdx,%rdi
 2f60aac:	48 31 cf             	xor    %rcx,%rdi
 2f60aaf:	4b 33 8c 3a 28 ff ff 	xor    -0xd8(%r10,%r15,1),%rcx
 2f60ab6:	ff 
 2f60ab7:	48 31 c8             	xor    %rcx,%rax
 2f60aba:	4c 31 c2             	xor    %r8,%rdx
 2f60abd:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60ac1:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60ac5:	0f 84 be 00 00 00    	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60acb:	49 89 f8             	mov    %rdi,%r8
 2f60ace:	49 c1 e0 11          	shl    $0x11,%r8
 2f60ad2:	48 31 c2             	xor    %rax,%rdx
 2f60ad5:	48 31 f9             	xor    %rdi,%rcx
 2f60ad8:	48 31 d7             	xor    %rdx,%rdi
 2f60adb:	48 31 c8             	xor    %rcx,%rax
 2f60ade:	4c 31 c2             	xor    %r8,%rdx
 2f60ae1:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60ae5:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60ae9:	0f 84 9a 00 00 00    	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60aef:	49 89 f8             	mov    %rdi,%r8
 2f60af2:	49 c1 e0 11          	shl    $0x11,%r8
 2f60af6:	48 31 c2             	xor    %rax,%rdx
 2f60af9:	48 31 f9             	xor    %rdi,%rcx
 2f60afc:	48 31 d7             	xor    %rdx,%rdi
 2f60aff:	48 31 c8             	xor    %rcx,%rax
 2f60b02:	4c 31 c2             	xor    %r8,%rdx
 2f60b05:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60b09:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60b0d:	74 7a                	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60b0f:	49 89 f8             	mov    %rdi,%r8
 2f60b12:	49 c1 e0 11          	shl    $0x11,%r8
 2f60b16:	48 31 c2             	xor    %rax,%rdx
 2f60b19:	48 31 f9             	xor    %rdi,%rcx
 2f60b1c:	48 31 d7             	xor    %rdx,%rdi
 2f60b1f:	48 31 c8             	xor    %rcx,%rax
 2f60b22:	4c 31 c2             	xor    %r8,%rdx
 2f60b25:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60b29:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60b2d:	74 5a                	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60b2f:	49 89 f8             	mov    %rdi,%r8
 2f60b32:	49 c1 e0 11          	shl    $0x11,%r8
 2f60b36:	48 31 c2             	xor    %rax,%rdx
 2f60b39:	48 31 f9             	xor    %rdi,%rcx
 2f60b3c:	48 31 d7             	xor    %rdx,%rdi
 2f60b3f:	48 31 c8             	xor    %rcx,%rax
 2f60b42:	4c 31 c2             	xor    %r8,%rdx
 2f60b45:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60b49:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60b4d:	74 3a                	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60b4f:	49 89 f8             	mov    %rdi,%r8
 2f60b52:	49 c1 e0 11          	shl    $0x11,%r8
 2f60b56:	48 31 c2             	xor    %rax,%rdx
 2f60b59:	48 31 f9             	xor    %rdi,%rcx
 2f60b5c:	48 31 d7             	xor    %rdx,%rdi
 2f60b5f:	48 31 c8             	xor    %rcx,%rax
 2f60b62:	4c 31 c2             	xor    %r8,%rdx
 2f60b65:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60b69:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60b6d:	74 1a                	je     2f60b89 <<standard::voice::Voice>::generate_pair_sample+0x1219>
 2f60b6f:	48 89 fe             	mov    %rdi,%rsi
 2f60b72:	48 c1 e6 11          	shl    $0x11,%rsi
 2f60b76:	48 31 c2             	xor    %rax,%rdx
 2f60b79:	48 31 f9             	xor    %rdi,%rcx
 2f60b7c:	48 31 d7             	xor    %rdx,%rdi
 2f60b7f:	48 31 c8             	xor    %rcx,%rax
 2f60b82:	48 31 f2             	xor    %rsi,%rdx
 2f60b85:	48 c1 c1 2d          	rol    $0x2d,%rcx
 2f60b89:	4b 89 84 3a 10 ff ff 	mov    %rax,-0xf0(%r10,%r15,1)
 2f60b90:	ff 
 2f60b91:	4b 89 8c 3a 28 ff ff 	mov    %rcx,-0xd8(%r10,%r15,1)
 2f60b98:	ff 
 2f60b99:	4b 89 bc 3a 18 ff ff 	mov    %rdi,-0xe8(%r10,%r15,1)
 2f60ba0:	ff 
 2f60ba1:	4b 89 94 3a 20 ff ff 	mov    %rdx,-0xe0(%r10,%r15,1)
 2f60ba8:	ff 
 2f60ba9:	eb 5b                	jmp    2f60c06 <<standard::voice::Voice>::generate_pair_sample+0x1296>
 2f60bab:	42 80 bc 33 a6 02 00 	cmpb   $0x0,0x2a6(%rbx,%r14,1)
 2f60bb2:	00 00 
 2f60bb4:	74 31                	je     2f60be7 <<standard::voice::Voice>::generate_pair_sample+0x1277>
 2f60bb6:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60bbb:	4c 89 ee             	mov    %r13,%rsi
 2f60bbe:	4c 89 e2             	mov    %r12,%rdx
 2f60bc1:	e8 5a 91 00 00       	call   2f69d20 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>
 2f60bc6:	eb 10                	jmp    2f60bd8 <<standard::voice::Voice>::generate_pair_sample+0x1268>
 2f60bc8:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
 2f60bcd:	4c 89 ee             	mov    %r13,%rsi
 2f60bd0:	4c 89 e2             	mov    %r12,%rdx
 2f60bd3:	e8 b8 a0 00 00       	call   2f6ac90 <<standard::oscillator::Oscillator>::generate_bandlimited_sample::<false>>
 2f60bd8:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f60bde:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f60be5:	eb 13                	jmp    2f60bfa <<standard::voice::Voice>::generate_pair_sample+0x128a>
 2f60be7:	4c 8d 93 f0 0c 00 00 	lea    0xcf0(%rbx),%r10
 2f60bee:	43 c6 44 3a b8 00    	movb   $0x0,-0x48(%r10,%r15,1)
 2f60bf4:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f60bfa:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f60bfe:	f2 0f 10 15 72 5e 0a 	movsd  -0x2f5a18e(%rip),%xmm2        # 6a78 <__abi_tag+0x677c>
 2f60c05:	fd 
 2f60c06:	4b 8b b4 3a e8 fe ff 	mov    -0x118(%r10,%r15,1),%rsi
 2f60c0d:	ff 
 2f60c0e:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60c12:	0f 83 dc 12 00 00    	jae    2f61ef4 <<standard::voice::Voice>::generate_pair_sample+0x2584>
 2f60c18:	48 85 f6             	test   %rsi,%rsi
 2f60c1b:	0f 84 af ef ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60c21:	f2 43 0f 10 84 3a 40 	movsd  -0x1c0(%r10,%r15,1),%xmm0
 2f60c28:	fe ff ff 
 2f60c2b:	f2 43 0f 58 44 3a 80 	addsd  -0x80(%r10,%r15,1),%xmm0
 2f60c32:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60c36:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60c3b:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60c3f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60c43:	f2 43 0f 11 84 3a 40 	movsd  %xmm0,-0x1c0(%r10,%r15,1)
 2f60c4a:	fe ff ff 
 2f60c4d:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60c51:	0f 84 79 ef ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60c57:	f2 43 0f 10 84 3a 48 	movsd  -0x1b8(%r10,%r15,1),%xmm0
 2f60c5e:	fe ff ff 
 2f60c61:	f2 43 0f 58 44 3a 88 	addsd  -0x78(%r10,%r15,1),%xmm0
 2f60c68:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60c6c:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60c71:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60c75:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60c79:	f2 43 0f 11 84 3a 48 	movsd  %xmm0,-0x1b8(%r10,%r15,1)
 2f60c80:	fe ff ff 
 2f60c83:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60c87:	0f 84 43 ef ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60c8d:	f2 43 0f 10 84 3a 50 	movsd  -0x1b0(%r10,%r15,1),%xmm0
 2f60c94:	fe ff ff 
 2f60c97:	f2 43 0f 58 44 3a 90 	addsd  -0x70(%r10,%r15,1),%xmm0
 2f60c9e:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60ca2:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60ca7:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60cab:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60caf:	f2 43 0f 11 84 3a 50 	movsd  %xmm0,-0x1b0(%r10,%r15,1)
 2f60cb6:	fe ff ff 
 2f60cb9:	48 83 fe 03          	cmp    $0x3,%rsi
 2f60cbd:	0f 84 0d ef ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60cc3:	f2 43 0f 10 84 3a 58 	movsd  -0x1a8(%r10,%r15,1),%xmm0
 2f60cca:	fe ff ff 
 2f60ccd:	f2 43 0f 58 44 3a 98 	addsd  -0x68(%r10,%r15,1),%xmm0
 2f60cd4:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60cd8:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60cdd:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60ce1:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60ce5:	f2 43 0f 11 84 3a 58 	movsd  %xmm0,-0x1a8(%r10,%r15,1)
 2f60cec:	fe ff ff 
 2f60cef:	48 83 fe 04          	cmp    $0x4,%rsi
 2f60cf3:	0f 84 d7 ee ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60cf9:	f2 43 0f 10 84 3a 60 	movsd  -0x1a0(%r10,%r15,1),%xmm0
 2f60d00:	fe ff ff 
 2f60d03:	f2 43 0f 58 44 3a a0 	addsd  -0x60(%r10,%r15,1),%xmm0
 2f60d0a:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60d0e:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d13:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60d17:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d1b:	f2 43 0f 11 84 3a 60 	movsd  %xmm0,-0x1a0(%r10,%r15,1)
 2f60d22:	fe ff ff 
 2f60d25:	48 83 fe 05          	cmp    $0x5,%rsi
 2f60d29:	0f 84 a1 ee ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60d2f:	f2 43 0f 10 84 3a 68 	movsd  -0x198(%r10,%r15,1),%xmm0
 2f60d36:	fe ff ff 
 2f60d39:	f2 43 0f 58 44 3a a8 	addsd  -0x58(%r10,%r15,1),%xmm0
 2f60d40:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60d44:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d49:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60d4d:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d51:	f2 43 0f 11 84 3a 68 	movsd  %xmm0,-0x198(%r10,%r15,1)
 2f60d58:	fe ff ff 
 2f60d5b:	48 83 fe 06          	cmp    $0x6,%rsi
 2f60d5f:	0f 84 6b ee ff ff    	je     2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60d65:	f2 43 0f 10 84 3a 70 	movsd  -0x190(%r10,%r15,1),%xmm0
 2f60d6c:	fe ff ff 
 2f60d6f:	f2 43 0f 58 44 3a b0 	addsd  -0x50(%r10,%r15,1),%xmm0
 2f60d76:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f60d7a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60d7f:	66 0f 54 ca          	andpd  %xmm2,%xmm1
 2f60d83:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f60d87:	f2 43 0f 11 84 3a 70 	movsd  %xmm0,-0x190(%r10,%r15,1)
 2f60d8e:	fe ff ff 
 2f60d91:	e9 3a ee ff ff       	jmp    2f5fbd0 <<standard::voice::Voice>::generate_pair_sample+0x260>
 2f60d96:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60d9a:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f60da0:	f2 44 0f 10 2d cf 5c 	movsd  -0x2f5a331(%rip),%xmm13        # 6a78 <__abi_tag+0x677c>
 2f60da7:	0a fd 
 2f60da9:	ba ff 03 00 00       	mov    $0x3ff,%edx
 2f60dae:	48 8d 3d 8b e0 82 ff 	lea    -0x7d1f75(%rip),%rdi        # 278ee40 <standard::oscillator::tables::SINE>
 2f60db5:	0f 83 89 11 00 00    	jae    2f61f44 <<standard::voice::Voice>::generate_pair_sample+0x25d4>
 2f60dbb:	48 85 f6             	test   %rsi,%rsi
 2f60dbe:	0f 84 e2 00 00 00    	je     2f60ea6 <<standard::voice::Voice>::generate_pair_sample+0x1536>
 2f60dc4:	f2 43 0f 10 84 3a 40 	movsd  -0x1c0(%r10,%r15,1),%xmm0
 2f60dcb:	fe ff ff 
 2f60dce:	f2 0f 58 c5          	addsd  %xmm5,%xmm0
 2f60dd2:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60dd6:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f60dda:	f2 0f c2 d9 01       	cmpltsd %xmm1,%xmm3
 2f60ddf:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f60de4:	f2 0f 58 d8          	addsd  %xmm0,%xmm3
 2f60de8:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f60ded:	f2 0f c2 d0 02       	cmplesd %xmm0,%xmm2
 2f60df2:	66 41 0f 54 d5       	andpd  %xmm13,%xmm2
 2f60df7:	f2 0f 5c da          	subsd  %xmm2,%xmm3
 2f60dfb:	f2 44 0f 10 35 bc 5b 	movsd  -0x2f5a444(%rip),%xmm14        # 69c0 <__abi_tag+0x66c4>
 2f60e02:	0a fd 
 2f60e04:	f2 41 0f 59 de       	mulsd  %xmm14,%xmm3
 2f60e09:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60e0d:	f2 0f 5f c3          	maxsd  %xmm3,%xmm0
 2f60e11:	f2 44 0f 10 3d c6 5b 	movsd  -0x2f5a43a(%rip),%xmm15        # 69e0 <__abi_tag+0x66e4>
 2f60e18:	0a fd 
 2f60e1a:	66 41 0f 28 d7       	movapd %xmm15,%xmm2
 2f60e1f:	f2 0f 5d d0          	minsd  %xmm0,%xmm2
 2f60e23:	f2 48 0f 2c c2       	cvttsd2si %xmm2,%rax
 2f60e28:	89 c1                	mov    %eax,%ecx
 2f60e2a:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f60e2d:	f2 48 0f 2a d1       	cvtsi2sd %rcx,%xmm2
 2f60e32:	89 c1                	mov    %eax,%ecx
 2f60e34:	83 e1 01             	and    $0x1,%ecx
 2f60e37:	0f 57 c0             	xorps  %xmm0,%xmm0
 2f60e3a:	f2 0f 2a c1          	cvtsi2sd %ecx,%xmm0
 2f60e3e:	f2 0f 5c d3          	subsd  %xmm3,%xmm2
 2f60e42:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f60e46:	66 41 0f 54 d1       	andpd  %xmm9,%xmm2
 2f60e4b:	f2 41 0f 59 d0       	mulsd  %xmm8,%xmm2
 2f60e50:	f2 0f 2c ca          	cvttsd2si %xmm2,%ecx
 2f60e54:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60e5a:	0f 43 ca             	cmovae %edx,%ecx
 2f60e5d:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
 2f60e62:	f2 0f 10 5c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm3
 2f60e68:	f2 0f 5c d8          	subsd  %xmm0,%xmm3
 2f60e6c:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f60e70:	f2 0f 5c d4          	subsd  %xmm4,%xmm2
 2f60e74:	f2 0f 59 d3          	mulsd  %xmm3,%xmm2
 2f60e78:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f60e7c:	83 e0 02             	and    $0x2,%eax
 2f60e7f:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60e82:	f2 0f 2a d8          	cvtsi2sd %eax,%xmm3
 2f60e86:	66 41 0f 28 c5       	movapd %xmm13,%xmm0
 2f60e8b:	f2 0f 5c c3          	subsd  %xmm3,%xmm0
 2f60e8f:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
 2f60e93:	48 83 fe 01          	cmp    $0x1,%rsi
 2f60e97:	75 22                	jne    2f60ebb <<standard::voice::Voice>::generate_pair_sample+0x154b>
 2f60e99:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60e9d:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60ea1:	e9 e0 00 00 00       	jmp    2f60f86 <<standard::voice::Voice>::generate_pair_sample+0x1616>
 2f60ea6:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f60eaa:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60eae:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60eb2:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60eb6:	e9 cb 00 00 00       	jmp    2f60f86 <<standard::voice::Voice>::generate_pair_sample+0x1616>
 2f60ebb:	f2 43 0f 10 8c 3a 48 	movsd  -0x1b8(%r10,%r15,1),%xmm1
 2f60ec2:	fe ff ff 
 2f60ec5:	f2 0f 58 cd          	addsd  %xmm5,%xmm1
 2f60ec9:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f60ecd:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f60ed1:	f2 0f c2 e2 01       	cmpltsd %xmm2,%xmm4
 2f60ed6:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f60edb:	f2 0f 58 e1          	addsd  %xmm1,%xmm4
 2f60edf:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f60ee4:	f2 0f c2 d9 02       	cmplesd %xmm1,%xmm3
 2f60ee9:	66 41 0f 54 dd       	andpd  %xmm13,%xmm3
 2f60eee:	f2 0f 5c e3          	subsd  %xmm3,%xmm4
 2f60ef2:	f2 41 0f 59 e6       	mulsd  %xmm14,%xmm4
 2f60ef7:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f60efb:	f2 0f 5f cc          	maxsd  %xmm4,%xmm1
 2f60eff:	66 41 0f 28 df       	movapd %xmm15,%xmm3
 2f60f04:	f2 0f 5d d9          	minsd  %xmm1,%xmm3
 2f60f08:	f2 48 0f 2c c3       	cvttsd2si %xmm3,%rax
 2f60f0d:	89 c1                	mov    %eax,%ecx
 2f60f0f:	0f 57 db             	xorps  %xmm3,%xmm3
 2f60f12:	f2 48 0f 2a d9       	cvtsi2sd %rcx,%xmm3
 2f60f17:	89 c1                	mov    %eax,%ecx
 2f60f19:	83 e1 01             	and    $0x1,%ecx
 2f60f1c:	0f 57 c9             	xorps  %xmm1,%xmm1
 2f60f1f:	f2 0f 2a c9          	cvtsi2sd %ecx,%xmm1
 2f60f23:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f60f27:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f60f2b:	66 41 0f 54 d9       	andpd  %xmm9,%xmm3
 2f60f30:	f2 41 0f 59 d8       	mulsd  %xmm8,%xmm3
 2f60f35:	f2 0f 2c cb          	cvttsd2si %xmm3,%ecx
 2f60f39:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f60f3f:	0f 43 ca             	cmovae %edx,%ecx
 2f60f42:	f2 0f 10 0c cf       	movsd  (%rdi,%rcx,8),%xmm1
 2f60f47:	f2 0f 10 64 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm4
 2f60f4d:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f60f51:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f60f55:	f2 0f 5c de          	subsd  %xmm6,%xmm3
 2f60f59:	f2 0f 59 dc          	mulsd  %xmm4,%xmm3
 2f60f5d:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f60f61:	83 e0 02             	and    $0x2,%eax
 2f60f64:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f60f67:	f2 0f 2a e0          	cvtsi2sd %eax,%xmm4
 2f60f6b:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f60f70:	f2 0f 5c cc          	subsd  %xmm4,%xmm1
 2f60f74:	f2 0f 59 cb          	mulsd  %xmm3,%xmm1
 2f60f78:	48 83 fe 02          	cmp    $0x2,%rsi
 2f60f7c:	0f 85 8b 03 00 00    	jne    2f6130d <<standard::voice::Voice>::generate_pair_sample+0x199d>
 2f60f82:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f60f86:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f60f8a:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f60f8e:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f60f92:	f2 0f 11 44 24 30    	movsd  %xmm0,0x30(%rsp)
 2f60f98:	f2 0f 11 4c 24 38    	movsd  %xmm1,0x38(%rsp)
 2f60f9e:	f2 0f 11 54 24 40    	movsd  %xmm2,0x40(%rsp)
 2f60fa4:	f2 0f 11 5c 24 48    	movsd  %xmm3,0x48(%rsp)
 2f60faa:	f2 0f 11 64 24 50    	movsd  %xmm4,0x50(%rsp)
 2f60fb0:	f2 0f 11 74 24 58    	movsd  %xmm6,0x58(%rsp)
 2f60fb6:	f2 0f 11 7c 24 60    	movsd  %xmm7,0x60(%rsp)
 2f60fbc:	48 89 74 24 68       	mov    %rsi,0x68(%rsp)
 2f60fc1:	48 8d 94 24 d0 00 00 	lea    0xd0(%rsp),%rdx
 2f60fc8:	00 
 2f60fc9:	4b 8b b4 3a e8 fe ff 	mov    -0x118(%r10,%r15,1),%rsi
 2f60fd0:	ff 
 2f60fd1:	48 83 fe 08          	cmp    $0x8,%rsi
 2f60fd5:	0f 83 19 0f 00 00    	jae    2f61ef4 <<standard::voice::Voice>::generate_pair_sample+0x2584>
 2f60fdb:	48 85 f6             	test   %rsi,%rsi
 2f60fde:	0f 84 7c 01 00 00    	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f60fe4:	f2 43 0f 10 84 3a 40 	movsd  -0x1c0(%r10,%r15,1),%xmm0
 2f60feb:	fe ff ff 
 2f60fee:	f2 43 0f 58 44 3a 80 	addsd  -0x80(%r10,%r15,1),%xmm0
 2f60ff5:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f60ffa:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f60fff:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f61004:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61008:	f2 43 0f 11 84 3a 40 	movsd  %xmm0,-0x1c0(%r10,%r15,1)
 2f6100f:	fe ff ff 
 2f61012:	48 83 fe 01          	cmp    $0x1,%rsi
 2f61016:	0f 84 44 01 00 00    	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f6101c:	f2 43 0f 10 84 3a 48 	movsd  -0x1b8(%r10,%r15,1),%xmm0
 2f61023:	fe ff ff 
 2f61026:	f2 43 0f 58 44 3a 88 	addsd  -0x78(%r10,%r15,1),%xmm0
 2f6102d:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f61032:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61037:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f6103c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61040:	f2 43 0f 11 84 3a 48 	movsd  %xmm0,-0x1b8(%r10,%r15,1)
 2f61047:	fe ff ff 
 2f6104a:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6104e:	0f 84 0c 01 00 00    	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f61054:	f2 43 0f 10 84 3a 50 	movsd  -0x1b0(%r10,%r15,1),%xmm0
 2f6105b:	fe ff ff 
 2f6105e:	f2 43 0f 58 44 3a 90 	addsd  -0x70(%r10,%r15,1),%xmm0
 2f61065:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f6106a:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f6106f:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f61074:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61078:	f2 43 0f 11 84 3a 50 	movsd  %xmm0,-0x1b0(%r10,%r15,1)
 2f6107f:	fe ff ff 
 2f61082:	48 83 fe 03          	cmp    $0x3,%rsi
 2f61086:	0f 84 d4 00 00 00    	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f6108c:	f2 43 0f 10 84 3a 58 	movsd  -0x1a8(%r10,%r15,1),%xmm0
 2f61093:	fe ff ff 
 2f61096:	f2 43 0f 58 44 3a 98 	addsd  -0x68(%r10,%r15,1),%xmm0
 2f6109d:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f610a2:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f610a7:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f610ac:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f610b0:	f2 43 0f 11 84 3a 58 	movsd  %xmm0,-0x1a8(%r10,%r15,1)
 2f610b7:	fe ff ff 
 2f610ba:	48 83 fe 04          	cmp    $0x4,%rsi
 2f610be:	0f 84 9c 00 00 00    	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f610c4:	f2 43 0f 10 84 3a 60 	movsd  -0x1a0(%r10,%r15,1),%xmm0
 2f610cb:	fe ff ff 
 2f610ce:	f2 43 0f 58 44 3a a0 	addsd  -0x60(%r10,%r15,1),%xmm0
 2f610d5:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f610da:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f610df:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f610e4:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f610e8:	f2 43 0f 11 84 3a 60 	movsd  %xmm0,-0x1a0(%r10,%r15,1)
 2f610ef:	fe ff ff 
 2f610f2:	48 83 fe 05          	cmp    $0x5,%rsi
 2f610f6:	74 68                	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f610f8:	f2 43 0f 10 84 3a 68 	movsd  -0x198(%r10,%r15,1),%xmm0
 2f610ff:	fe ff ff 
 2f61102:	f2 43 0f 58 44 3a a8 	addsd  -0x58(%r10,%r15,1),%xmm0
 2f61109:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f6110e:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61113:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f61118:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f6111c:	f2 43 0f 11 84 3a 68 	movsd  %xmm0,-0x198(%r10,%r15,1)
 2f61123:	fe ff ff 
 2f61126:	48 83 fe 06          	cmp    $0x6,%rsi
 2f6112a:	74 34                	je     2f61160 <<standard::voice::Voice>::generate_pair_sample+0x17f0>
 2f6112c:	f2 43 0f 10 84 3a 70 	movsd  -0x190(%r10,%r15,1),%xmm0
 2f61133:	fe ff ff 
 2f61136:	f2 43 0f 58 44 3a b0 	addsd  -0x50(%r10,%r15,1),%xmm0
 2f6113d:	66 41 0f 28 cd       	movapd %xmm13,%xmm1
 2f61142:	f2 0f c2 c8 02       	cmplesd %xmm0,%xmm1
 2f61147:	66 41 0f 54 cd       	andpd  %xmm13,%xmm1
 2f6114c:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
 2f61150:	f2 43 0f 11 84 3a 70 	movsd  %xmm0,-0x190(%r10,%r15,1)
 2f61157:	fe ff ff 
 2f6115a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 2f61160:	f2 0f 10 44 24 30    	movsd  0x30(%rsp),%xmm0
 2f61166:	f2 0f 59 84 ec f0 f3 	mulsd  -0xc10(%rsp,%rbp,8),%xmm0
 2f6116d:	ff ff 
 2f6116f:	f2 0f 10 0c eb       	movsd  (%rbx,%rbp,8),%xmm1
 2f61174:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f61178:	66 0f 2e cd          	ucomisd %xmm5,%xmm1
 2f6117c:	75 06                	jne    2f61184 <<standard::voice::Voice>::generate_pair_sample+0x1814>
 2f6117e:	0f 8b 50 ea ff ff    	jnp    2f5fbd4 <<standard::voice::Voice>::generate_pair_sample+0x264>
 2f61184:	48 8b 74 24 68       	mov    0x68(%rsp),%rsi
 2f61189:	48 83 fe 08          	cmp    $0x8,%rsi
 2f6118d:	0f 83 75 0d 00 00    	jae    2f61f08 <<standard::voice::Voice>::generate_pair_sample+0x2598>
 2f61193:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f6119a:	48 89 d0             	mov    %rdx,%rax
 2f6119d:	48 0f 44 44 24 08    	cmove  0x8(%rsp),%rax
 2f611a3:	48 83 fe 07          	cmp    $0x7,%rsi
 2f611a7:	b9 07 00 00 00       	mov    $0x7,%ecx
 2f611ac:	48 0f 43 f1          	cmovae %rcx,%rsi
 2f611b0:	48 85 f6             	test   %rsi,%rsi
 2f611b3:	0f 84 33 01 00 00    	je     2f612ec <<standard::voice::Voice>::generate_pair_sample+0x197c>
 2f611b9:	66 0f 10 18          	movupd (%rax),%xmm3
 2f611bd:	f2 0f 10 54 24 30    	movsd  0x30(%rsp),%xmm2
 2f611c3:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
 2f611c7:	66 0f 59 d3          	mulpd  %xmm3,%xmm2
 2f611cb:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f611cf:	66 0f 58 d3          	addpd  %xmm3,%xmm2
 2f611d3:	48 83 fe 01          	cmp    $0x1,%rsi
 2f611d7:	0f 84 13 01 00 00    	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f611dd:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f611e4:	48 89 d0             	mov    %rdx,%rax
 2f611e7:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
 2f611ec:	48 0f 44 c1          	cmove  %rcx,%rax
 2f611f0:	66 0f 10 58 10       	movupd 0x10(%rax),%xmm3
 2f611f5:	f2 0f 10 64 24 38    	movsd  0x38(%rsp),%xmm4
 2f611fb:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f611ff:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61203:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61207:	48 83 fe 02          	cmp    $0x2,%rsi
 2f6120b:	0f 84 df 00 00 00    	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f61211:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f61218:	48 89 d0             	mov    %rdx,%rax
 2f6121b:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6121f:	66 0f 10 58 20       	movupd 0x20(%rax),%xmm3
 2f61224:	f2 0f 10 64 24 40    	movsd  0x40(%rsp),%xmm4
 2f6122a:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6122e:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61232:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61236:	48 83 fe 03          	cmp    $0x3,%rsi
 2f6123a:	0f 84 b0 00 00 00    	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f61240:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f61247:	48 89 d0             	mov    %rdx,%rax
 2f6124a:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6124e:	66 0f 10 58 30       	movupd 0x30(%rax),%xmm3
 2f61253:	f2 0f 10 64 24 48    	movsd  0x48(%rsp),%xmm4
 2f61259:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6125d:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61261:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61265:	48 83 fe 04          	cmp    $0x4,%rsi
 2f61269:	0f 84 81 00 00 00    	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f6126f:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f61276:	48 89 d0             	mov    %rdx,%rax
 2f61279:	48 0f 44 c1          	cmove  %rcx,%rax
 2f6127d:	66 0f 10 58 40       	movupd 0x40(%rax),%xmm3
 2f61282:	f2 0f 10 64 24 50    	movsd  0x50(%rsp),%xmm4
 2f61288:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f6128c:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f61290:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f61294:	48 83 fe 05          	cmp    $0x5,%rsi
 2f61298:	74 56                	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f6129a:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f612a1:	48 89 d0             	mov    %rdx,%rax
 2f612a4:	48 0f 44 c1          	cmove  %rcx,%rax
 2f612a8:	66 0f 10 58 50       	movupd 0x50(%rax),%xmm3
 2f612ad:	f2 0f 10 64 24 58    	movsd  0x58(%rsp),%xmm4
 2f612b3:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f612b7:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f612bb:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f612bf:	48 83 fe 06          	cmp    $0x6,%rsi
 2f612c3:	74 2b                	je     2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f612c5:	49 81 ff 50 f9 ff ff 	cmp    $0xfffffffffffff950,%r15
 2f612cc:	48 89 d0             	mov    %rdx,%rax
 2f612cf:	48 0f 44 c1          	cmove  %rcx,%rax
 2f612d3:	66 0f 10 58 60       	movupd 0x60(%rax),%xmm3
 2f612d8:	f2 0f 10 64 24 60    	movsd  0x60(%rsp),%xmm4
 2f612de:	66 0f 14 e4          	unpcklpd %xmm4,%xmm4
 2f612e2:	66 0f 59 e3          	mulpd  %xmm3,%xmm4
 2f612e6:	66 0f 58 d4          	addpd  %xmm4,%xmm2
 2f612ea:	eb 04                	jmp    2f612f0 <<standard::voice::Voice>::generate_pair_sample+0x1980>
 2f612ec:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f612f0:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
 2f612f4:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f612f8:	66 0f 28 54 24 10    	movapd 0x10(%rsp),%xmm2
 2f612fe:	66 0f 58 d1          	addpd  %xmm1,%xmm2
 2f61302:	66 0f 29 54 24 10    	movapd %xmm2,0x10(%rsp)
 2f61308:	e9 c7 e8 ff ff       	jmp    2f5fbd4 <<standard::voice::Voice>::generate_pair_sample+0x264>
 2f6130d:	f2 43 0f 10 94 3a 50 	movsd  -0x1b0(%r10,%r15,1),%xmm2
 2f61314:	fe ff ff 
 2f61317:	f2 0f 58 d5          	addsd  %xmm5,%xmm2
 2f6131b:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f6131f:	66 0f 28 f2          	movapd %xmm2,%xmm6
 2f61323:	f2 0f c2 f3 01       	cmpltsd %xmm3,%xmm6
 2f61328:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f6132d:	f2 0f 58 f2          	addsd  %xmm2,%xmm6
 2f61331:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f61336:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f6133b:	66 41 0f 54 e5       	andpd  %xmm13,%xmm4
 2f61340:	f2 0f 5c f4          	subsd  %xmm4,%xmm6
 2f61344:	f2 41 0f 59 f6       	mulsd  %xmm14,%xmm6
 2f61349:	66 0f 57 d2          	xorpd  %xmm2,%xmm2
 2f6134d:	f2 0f 5f d6          	maxsd  %xmm6,%xmm2
 2f61351:	66 41 0f 28 e7       	movapd %xmm15,%xmm4
 2f61356:	f2 0f 5d e2          	minsd  %xmm2,%xmm4
 2f6135a:	f2 48 0f 2c c4       	cvttsd2si %xmm4,%rax
 2f6135f:	89 c1                	mov    %eax,%ecx
 2f61361:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f61364:	f2 48 0f 2a e1       	cvtsi2sd %rcx,%xmm4
 2f61369:	89 c1                	mov    %eax,%ecx
 2f6136b:	83 e1 01             	and    $0x1,%ecx
 2f6136e:	0f 57 d2             	xorps  %xmm2,%xmm2
 2f61371:	f2 0f 2a d1          	cvtsi2sd %ecx,%xmm2
 2f61375:	f2 0f 5c e6          	subsd  %xmm6,%xmm4
 2f61379:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f6137d:	66 41 0f 54 e1       	andpd  %xmm9,%xmm4
 2f61382:	f2 41 0f 59 e0       	mulsd  %xmm8,%xmm4
 2f61387:	f2 0f 2c cc          	cvttsd2si %xmm4,%ecx
 2f6138b:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61391:	0f 43 ca             	cmovae %edx,%ecx
 2f61394:	f2 0f 10 14 cf       	movsd  (%rdi,%rcx,8),%xmm2
 2f61399:	f2 0f 10 74 cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm6
 2f6139f:	f2 0f 5c f2          	subsd  %xmm2,%xmm6
 2f613a3:	f2 0f 2a f9          	cvtsi2sd %ecx,%xmm7
 2f613a7:	f2 0f 5c e7          	subsd  %xmm7,%xmm4
 2f613ab:	f2 0f 59 e6          	mulsd  %xmm6,%xmm4
 2f613af:	f2 0f 58 e2          	addsd  %xmm2,%xmm4
 2f613b3:	83 e0 02             	and    $0x2,%eax
 2f613b6:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f613b9:	f2 0f 2a f0          	cvtsi2sd %eax,%xmm6
 2f613bd:	66 41 0f 28 d5       	movapd %xmm13,%xmm2
 2f613c2:	f2 0f 5c d6          	subsd  %xmm6,%xmm2
 2f613c6:	f2 0f 59 d4          	mulsd  %xmm4,%xmm2
 2f613ca:	48 83 fe 03          	cmp    $0x3,%rsi
 2f613ce:	0f 84 b2 fb ff ff    	je     2f60f86 <<standard::voice::Voice>::generate_pair_sample+0x1616>
 2f613d4:	f2 43 0f 10 9c 3a 58 	movsd  -0x1a8(%r10,%r15,1),%xmm3
 2f613db:	fe ff ff 
 2f613de:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f613e2:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f613e6:	66 0f 28 fb          	movapd %xmm3,%xmm7
 2f613ea:	f2 0f c2 fc 01       	cmpltsd %xmm4,%xmm7
 2f613ef:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f613f4:	f2 0f 58 fb          	addsd  %xmm3,%xmm7
 2f613f8:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f613fd:	f2 0f c2 f3 02       	cmplesd %xmm3,%xmm6
 2f61402:	66 41 0f 54 f5       	andpd  %xmm13,%xmm6
 2f61407:	f2 0f 5c fe          	subsd  %xmm6,%xmm7
 2f6140b:	f2 41 0f 59 fe       	mulsd  %xmm14,%xmm7
 2f61410:	66 0f 57 db          	xorpd  %xmm3,%xmm3
 2f61414:	f2 0f 5f df          	maxsd  %xmm7,%xmm3
 2f61418:	66 41 0f 28 f7       	movapd %xmm15,%xmm6
 2f6141d:	f2 0f 5d f3          	minsd  %xmm3,%xmm6
 2f61421:	f2 48 0f 2c c6       	cvttsd2si %xmm6,%rax
 2f61426:	89 c1                	mov    %eax,%ecx
 2f61428:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f6142b:	f2 48 0f 2a f1       	cvtsi2sd %rcx,%xmm6
 2f61430:	89 c1                	mov    %eax,%ecx
 2f61432:	83 e1 01             	and    $0x1,%ecx
 2f61435:	0f 57 db             	xorps  %xmm3,%xmm3
 2f61438:	f2 0f 2a d9          	cvtsi2sd %ecx,%xmm3
 2f6143c:	f2 0f 5c f7          	subsd  %xmm7,%xmm6
 2f61440:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f61444:	66 41 0f 54 f1       	andpd  %xmm9,%xmm6
 2f61449:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f6144e:	f2 0f 2c ce          	cvttsd2si %xmm6,%ecx
 2f61452:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f61458:	0f 43 ca             	cmovae %edx,%ecx
 2f6145b:	f2 0f 10 1c cf       	movsd  (%rdi,%rcx,8),%xmm3
 2f61460:	f2 0f 10 7c cf 08    	movsd  0x8(%rdi,%rcx,8),%xmm7
 2f61466:	f2 0f 5c fb          	subsd  %xmm3,%xmm7
 2f6146a:	66 45 0f 28 d0       	movapd %xmm8,%xmm10
 2f6146f:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f61474:	f2 41 0f 5c f0       	subsd  %xmm8,%xmm6
 2f61479:	f2 0f 59 f7          	mulsd  %xmm7,%xmm6
 2f6147d:	f2 0f 58 f3          	addsd  %xmm3,%xmm6
 2f61481:	83 e0 02             	and    $0x2,%eax
 2f61484:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f61487:	f2 0f 2a f8          	cvtsi2sd %eax,%xmm7
 2f6148b:	66 41 0f 28 dd       	movapd %xmm13,%xmm3
 2f61490:	f2 0f 5c df          	subsd  %xmm7,%xmm3
 2f61494:	f2 0f 59 de          	mulsd  %xmm6,%xmm3
 2f61498:	48 83 fe 04          	cmp    $0x4,%rsi
 2f6149c:	0f 84 e8 fa ff ff    	je     2f60f8a <<standard::voice::Voice>::generate_pair_sample+0x161a>
 2f614a2:	f2 43 0f 10 a4 3a 60 	movsd  -0x1a0(%r10,%r15,1),%xmm4
 2f614a9:	fe ff ff 
 2f614ac:	f2 0f 58 e5          	addsd  %xmm5,%xmm4
 2f614b0:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f614b4:	66 44 0f 28 c4       	movapd %xmm4,%xmm8
 2f614b9:	f2 44 0f c2 c6 01    	cmpltsd %xmm6,%xmm8
 2f614bf:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f614c4:	f2 44 0f 58 c4       	addsd  %xmm4,%xmm8
 2f614c9:	66 41 0f 28 fd       	movapd %xmm13,%xmm7
 2f614ce:	f2 0f c2 fc 02       	cmplesd %xmm4,%xmm7
 2f614d3:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f614d8:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f614dd:	f2 45 0f 59 c6       	mulsd  %xmm14,%xmm8
 2f614e2:	66 0f 57 e4          	xorpd  %xmm4,%xmm4
 2f614e6:	f2 41 0f 5f e0       	maxsd  %xmm8,%xmm4
 2f614eb:	66 41 0f 28 ff       	movapd %xmm15,%xmm7
 2f614f0:	f2 0f 5d fc          	minsd  %xmm4,%xmm7
 2f614f4:	f2 48 0f 2c c7       	cvttsd2si %xmm7,%rax
 2f614f9:	89 c1                	mov    %eax,%ecx
 2f614fb:	0f 57 ff             	xorps  %xmm7,%xmm7
 2f614fe:	f2 48 0f 2a f9       	cvtsi2sd %rcx,%xmm7
 2f61503:	89 c1                	mov    %eax,%ecx
 2f61505:	83 e1 01             	and    $0x1,%ecx
 2f61508:	0f 57 e4             	xorps  %xmm4,%xmm4
 2f6150b:	f2 0f 2a e1          	cvtsi2sd %ecx,%xmm4
 2f6150f:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f61514:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f61518:	66 41 0f 54 f9       	andpd  %xmm9,%xmm7
 2f6151d:	f2 41 0f 59 fa       	mulsd  %xmm10,%xmm7
 2f61522:	f2 0f 2c cf          	cvttsd2si %xmm7,%ecx
 2f61526:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6152c:	0f 43 ca             	cmovae %edx,%ecx
 2f6152f:	f2 0f 10 24 cf       	movsd  (%rdi,%rcx,8),%xmm4
 2f61534:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f6153b:	f2 44 0f 5c c4       	subsd  %xmm4,%xmm8
 2f61540:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f61545:	f2 41 0f 5c f9       	subsd  %xmm9,%xmm7
 2f6154a:	f2 41 0f 59 f8       	mulsd  %xmm8,%xmm7
 2f6154f:	f2 0f 58 fc          	addsd  %xmm4,%xmm7
 2f61553:	83 e0 02             	and    $0x2,%eax
 2f61556:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6155a:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f6155f:	66 41 0f 28 e5       	movapd %xmm13,%xmm4
 2f61564:	f2 41 0f 5c e0       	subsd  %xmm8,%xmm4
 2f61569:	f2 0f 59 e7          	mulsd  %xmm7,%xmm4
 2f6156d:	48 83 fe 05          	cmp    $0x5,%rsi
 2f61571:	0f 84 17 fa ff ff    	je     2f60f8e <<standard::voice::Voice>::generate_pair_sample+0x161e>
 2f61577:	f2 43 0f 10 b4 3a 68 	movsd  -0x198(%r10,%r15,1),%xmm6
 2f6157e:	fe ff ff 
 2f61581:	f2 0f 58 f5          	addsd  %xmm5,%xmm6
 2f61585:	66 0f 57 ff          	xorpd  %xmm7,%xmm7
 2f61589:	66 44 0f 28 ce       	movapd %xmm6,%xmm9
 2f6158e:	f2 44 0f c2 cf 01    	cmpltsd %xmm7,%xmm9
 2f61594:	66 45 0f 54 cd       	andpd  %xmm13,%xmm9
 2f61599:	f2 44 0f 58 ce       	addsd  %xmm6,%xmm9
 2f6159e:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f615a3:	f2 44 0f c2 c6 02    	cmplesd %xmm6,%xmm8
 2f615a9:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f615ae:	f2 45 0f 5c c8       	subsd  %xmm8,%xmm9
 2f615b3:	f2 45 0f 59 ce       	mulsd  %xmm14,%xmm9
 2f615b8:	66 0f 57 f6          	xorpd  %xmm6,%xmm6
 2f615bc:	f2 41 0f 5f f1       	maxsd  %xmm9,%xmm6
 2f615c1:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f615c6:	f2 44 0f 5d c6       	minsd  %xmm6,%xmm8
 2f615cb:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f615d0:	89 c1                	mov    %eax,%ecx
 2f615d2:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f615d6:	f2 4c 0f 2a c1       	cvtsi2sd %rcx,%xmm8
 2f615db:	89 c1                	mov    %eax,%ecx
 2f615dd:	83 e1 01             	and    $0x1,%ecx
 2f615e0:	0f 57 f6             	xorps  %xmm6,%xmm6
 2f615e3:	f2 0f 2a f1          	cvtsi2sd %ecx,%xmm6
 2f615e7:	f2 45 0f 5c c1       	subsd  %xmm9,%xmm8
 2f615ec:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f615f1:	66 44 0f 54 05 76 4d 	andpd  -0x2f5b28a(%rip),%xmm8        # 6370 <__abi_tag+0x6074>
 2f615f8:	0a fd 
 2f615fa:	f2 45 0f 59 c2       	mulsd  %xmm10,%xmm8
 2f615ff:	f2 41 0f 2c c8       	cvttsd2si %xmm8,%ecx
 2f61604:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f6160a:	0f 43 ca             	cmovae %edx,%ecx
 2f6160d:	f2 0f 10 34 cf       	movsd  (%rdi,%rcx,8),%xmm6
 2f61612:	f2 44 0f 10 4c cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm9
 2f61619:	f2 44 0f 5c ce       	subsd  %xmm6,%xmm9
 2f6161e:	f2 44 0f 2a d1       	cvtsi2sd %ecx,%xmm10
 2f61623:	f2 45 0f 5c c2       	subsd  %xmm10,%xmm8
 2f61628:	f2 45 0f 59 c1       	mulsd  %xmm9,%xmm8
 2f6162d:	f2 44 0f 58 c6       	addsd  %xmm6,%xmm8
 2f61632:	83 e0 02             	and    $0x2,%eax
 2f61635:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f61639:	f2 44 0f 2a c8       	cvtsi2sd %eax,%xmm9
 2f6163e:	66 41 0f 28 f5       	movapd %xmm13,%xmm6
 2f61643:	f2 41 0f 5c f1       	subsd  %xmm9,%xmm6
 2f61648:	f2 41 0f 59 f0       	mulsd  %xmm8,%xmm6
 2f6164d:	48 83 fe 06          	cmp    $0x6,%rsi
 2f61651:	0f 84 3b f9 ff ff    	je     2f60f92 <<standard::voice::Voice>::generate_pair_sample+0x1622>
 2f61657:	f2 43 0f 58 ac 3a 70 	addsd  -0x190(%r10,%r15,1),%xmm5
 2f6165e:	fe ff ff 
 2f61661:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f61665:	f2 41 0f c2 fc 01    	cmpltsd %xmm12,%xmm7
 2f6166b:	66 41 0f 54 fd       	andpd  %xmm13,%xmm7
 2f61670:	f2 0f 58 fd          	addsd  %xmm5,%xmm7
 2f61674:	66 45 0f 28 c5       	movapd %xmm13,%xmm8
 2f61679:	f2 44 0f c2 c5 02    	cmplesd %xmm5,%xmm8
 2f6167f:	66 45 0f 54 c5       	andpd  %xmm13,%xmm8
 2f61684:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f61689:	f2 41 0f 59 fe       	mulsd  %xmm14,%xmm7
 2f6168e:	66 0f 57 ed          	xorpd  %xmm5,%xmm5
 2f61692:	f2 0f 5f ef          	maxsd  %xmm7,%xmm5
 2f61696:	66 45 0f 28 c7       	movapd %xmm15,%xmm8
 2f6169b:	f2 44 0f 5d c5       	minsd  %xmm5,%xmm8
 2f616a0:	f2 49 0f 2c c0       	cvttsd2si %xmm8,%rax
 2f616a5:	89 c1                	mov    %eax,%ecx
 2f616a7:	0f 57 ed             	xorps  %xmm5,%xmm5
 2f616aa:	f2 48 0f 2a e9       	cvtsi2sd %rcx,%xmm5
 2f616af:	89 c1                	mov    %eax,%ecx
 2f616b1:	83 e1 01             	and    $0x1,%ecx
 2f616b4:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f616b8:	f2 44 0f 2a c1       	cvtsi2sd %ecx,%xmm8
 2f616bd:	f2 0f 5c ef          	subsd  %xmm7,%xmm5
 2f616c1:	f2 41 0f 58 e8       	addsd  %xmm8,%xmm5
 2f616c6:	66 0f 54 2d a2 4c 0a 	andpd  -0x2f5b35e(%rip),%xmm5        # 6370 <__abi_tag+0x6074>
 2f616cd:	fd 
 2f616ce:	f2 0f 59 2d 02 55 0a 	mulsd  -0x2f5aafe(%rip),%xmm5        # 6bd8 <__abi_tag+0x68dc>
 2f616d5:	fd 
 2f616d6:	f2 0f 2c cd          	cvttsd2si %xmm5,%ecx
 2f616da:	81 f9 ff 03 00 00    	cmp    $0x3ff,%ecx
 2f616e0:	0f 43 ca             	cmovae %edx,%ecx
 2f616e3:	f2 0f 10 3c cf       	movsd  (%rdi,%rcx,8),%xmm7
 2f616e8:	f2 44 0f 10 44 cf 08 	movsd  0x8(%rdi,%rcx,8),%xmm8
 2f616ef:	f2 44 0f 5c c7       	subsd  %xmm7,%xmm8
 2f616f4:	45 0f 57 c9          	xorps  %xmm9,%xmm9
 2f616f8:	f2 44 0f 2a c9       	cvtsi2sd %ecx,%xmm9
 2f616fd:	f2 41 0f 5c e9       	subsd  %xmm9,%xmm5
 2f61702:	f2 41 0f 59 e8       	mulsd  %xmm8,%xmm5
 2f61707:	83 e0 02             	and    $0x2,%eax
 2f6170a:	45 0f 57 c0          	xorps  %xmm8,%xmm8
 2f6170e:	f2 44 0f 2a c0       	cvtsi2sd %eax,%xmm8
 2f61713:	f2 0f 58 ef          	addsd  %xmm7,%xmm5
 2f61717:	66 41 0f 28 fd       	movapd %xmm13,%xmm7
 2f6171c:	f2 41 0f 5c f8       	subsd  %xmm8,%xmm7
 2f61721:	f2 0f 59 fd          	mulsd  %xmm5,%xmm7
 2f61725:	e9 68 f8 ff ff       	jmp    2f60f92 <<standard::voice::Voice>::generate_pair_sample+0x1622>
 2f6172a:	c6 83 57 02 00 00 00 	movb   $0x0,0x257(%rbx)
 2f61731:	c6 83 7f 02 00 00 00 	movb   $0x0,0x27f(%rbx)
 2f61738:	c6 83 a7 02 00 00 00 	movb   $0x0,0x2a7(%rbx)
 2f6173f:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f61743:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f61749:	eb 0e                	jmp    2f61759 <<standard::voice::Voice>::generate_pair_sample+0x1de9>
 2f6174b:	4c 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%r14
 2f61752:	00 
 2f61753:	66 0f 28 4c 24 10    	movapd 0x10(%rsp),%xmm1
 2f61759:	66 0f 28 44 24 20    	movapd 0x20(%rsp),%xmm0
 2f6175f:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f61763:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f61767:	48 8d 83 88 00 00 00 	lea    0x88(%rbx),%rax
 2f6176e:	44 0f b6 bb e5 0d 00 	movzbl 0xde5(%rbx),%r15d
 2f61775:	00 
 2f61776:	4d 85 ff             	test   %r15,%r15
 2f61779:	0f 84 98 02 00 00    	je     2f61a17 <<standard::voice::Voice>::generate_pair_sample+0x20a7>
 2f6177f:	f2 44 0f 10 83 38 02 	movsd  0x238(%rbx),%xmm8
 2f61786:	00 00 
 2f61788:	f2 44 0f 59 83 88 0d 	mulsd  0xd88(%rbx),%xmm8
 2f6178f:	00 00 
 2f61791:	f2 44 0f 59 83 d0 0d 	mulsd  0xdd0(%rbx),%xmm8
 2f61798:	00 00 
 2f6179a:	f2 44 0f 5d 05 55 52 	minsd  -0x2f5adab(%rip),%xmm8        # 69f8 <__abi_tag+0x66fc>
 2f617a1:	0a fd 
 2f617a3:	66 48 0f 7e c1       	movq   %xmm0,%rcx
 2f617a8:	48 c1 e9 34          	shr    $0x34,%rcx
 2f617ac:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f617b2:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f617b8:	0f 92 c2             	setb   %dl
 2f617bb:	66 4c 0f 7e c1       	movq   %xmm8,%rcx
 2f617c0:	48 c1 e9 34          	shr    $0x34,%rcx
 2f617c4:	81 e1 ff 07 00 00    	and    $0x7ff,%ecx
 2f617ca:	81 f9 ff 07 00 00    	cmp    $0x7ff,%ecx
 2f617d0:	0f 92 c1             	setb   %cl
 2f617d3:	49 c1 ee 34          	shr    $0x34,%r14
 2f617d7:	41 81 e6 ff 07 00 00 	and    $0x7ff,%r14d
 2f617de:	41 81 fe ff 07 00 00 	cmp    $0x7ff,%r14d
 2f617e5:	40 0f 92 c6          	setb   %sil
 2f617e9:	0f 29 44 24 20       	movaps %xmm0,0x20(%rsp)
 2f617ee:	66 0f 6d c0          	punpckhqdq %xmm0,%xmm0
 2f617f2:	66 48 0f 7e c7       	movq   %xmm0,%rdi
 2f617f7:	48 c1 ef 34          	shr    $0x34,%rdi
 2f617fb:	81 e7 ff 07 00 00    	and    $0x7ff,%edi
 2f61801:	66 0f ef c0          	pxor   %xmm0,%xmm0
 2f61805:	81 ff fe 07 00 00    	cmp    $0x7fe,%edi
 2f6180b:	0f 87 c9 06 00 00    	ja     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61811:	66 44 0f 2e 1d 56 51 	ucomisd -0x2f5aeaa(%rip),%xmm11        # 6970 <__abi_tag+0x6674>
 2f61818:	0a fd 
 2f6181a:	0f 82 ba 06 00 00    	jb     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61820:	40 84 f6             	test   %sil,%sil
 2f61823:	0f 84 b1 06 00 00    	je     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61829:	84 d2                	test   %dl,%dl
 2f6182b:	0f 84 a9 06 00 00    	je     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61831:	f2 44 0f 10 8b 90 0d 	movsd  0xd90(%rbx),%xmm9
 2f61838:	00 00 
 2f6183a:	66 44 0f 2e 0d 95 52 	ucomisd -0x2f5ad6b(%rip),%xmm9        # 6ad8 <__abi_tag+0x67dc>
 2f61841:	0a fd 
 2f61843:	0f 82 91 06 00 00    	jb     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61849:	f2 0f 10 0d 5f 52 0a 	movsd  -0x2f5ada1(%rip),%xmm1        # 6ab0 <__abi_tag+0x67b4>
 2f61850:	fd 
 2f61851:	66 41 0f 2e c9       	ucomisd %xmm9,%xmm1
 2f61856:	0f 82 7e 06 00 00    	jb     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f6185c:	84 c9                	test   %cl,%cl
 2f6185e:	0f 84 76 06 00 00    	je     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61864:	49 ff cf             	dec    %r15
 2f61867:	45 89 fe             	mov    %r15d,%r14d
 2f6186a:	41 83 e6 01          	and    $0x1,%r14d
 2f6186e:	41 f6 c7 01          	test   $0x1,%r15b
 2f61872:	75 10                	jne    2f61884 <<standard::voice::Voice>::generate_pair_sample+0x1f14>
 2f61874:	f3 0f 7f 83 08 01 00 	movdqu %xmm0,0x108(%rbx)
 2f6187b:	00 
 2f6187c:	f3 0f 7f 83 98 01 00 	movdqu %xmm0,0x198(%rbx)
 2f61883:	00 
 2f61884:	66 0f c2 44 24 20 00 	cmpeqpd 0x20(%rsp),%xmm0
 2f6188b:	66 0f 50 c8          	movmskpd %xmm0,%ecx
 2f6188f:	83 f9 03             	cmp    $0x3,%ecx
 2f61892:	0f 85 a6 00 00 00    	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f61898:	f2 0f 10 8b c0 00 00 	movsd  0xc0(%rbx),%xmm1
 2f6189f:	00 
 2f618a0:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f618a4:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f618a8:	0f 85 90 00 00 00    	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618ae:	0f 8a 8a 00 00 00    	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618b4:	f2 0f 10 8b c8 00 00 	movsd  0xc8(%rbx),%xmm1
 2f618bb:	00 
 2f618bc:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f618c0:	75 7c                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618c2:	7a 7a                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618c4:	4d 85 f6             	test   %r14,%r14
 2f618c7:	74 20                	je     2f618e9 <<standard::voice::Voice>::generate_pair_sample+0x1f79>
 2f618c9:	f2 0f 10 8b 08 01 00 	movsd  0x108(%rbx),%xmm1
 2f618d0:	00 
 2f618d1:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f618d5:	75 67                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618d7:	7a 65                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618d9:	f2 0f 10 8b 10 01 00 	movsd  0x110(%rbx),%xmm1
 2f618e0:	00 
 2f618e1:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f618e5:	75 57                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618e7:	7a 55                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618e9:	f2 0f 10 8b 50 01 00 	movsd  0x150(%rbx),%xmm1
 2f618f0:	00 
 2f618f1:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f618f5:	75 47                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618f7:	7a 45                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f618f9:	f2 0f 10 8b 58 01 00 	movsd  0x158(%rbx),%xmm1
 2f61900:	00 
 2f61901:	66 0f 2e c8          	ucomisd %xmm0,%xmm1
 2f61905:	75 37                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f61907:	7a 35                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f61909:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f6190d:	4d 85 f6             	test   %r14,%r14
 2f61910:	0f 84 c4 05 00 00    	je     2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61916:	f2 0f 10 93 98 01 00 	movsd  0x198(%rbx),%xmm2
 2f6191d:	00 
 2f6191e:	66 0f 57 c9          	xorpd  %xmm1,%xmm1
 2f61922:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
 2f61926:	75 16                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f61928:	7a 14                	jp     2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f6192a:	f2 0f 10 93 a0 01 00 	movsd  0x1a0(%rbx),%xmm2
 2f61931:	00 
 2f61932:	66 0f 2e d1          	ucomisd %xmm1,%xmm2
 2f61936:	75 06                	jne    2f6193e <<standard::voice::Voice>::generate_pair_sample+0x1fce>
 2f61938:	0f 8b 9c 05 00 00    	jnp    2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f6193e:	49 d1 ef             	shr    %r15
 2f61941:	83 38 01             	cmpl   $0x1,(%rax)
 2f61944:	0f 85 23 01 00 00    	jne    2f61a6d <<standard::voice::Voice>::generate_pair_sample+0x20fd>
 2f6194a:	f2 0f 10 a3 90 00 00 	movsd  0x90(%rbx),%xmm4
 2f61951:	00 
 2f61952:	f2 0f 10 9b 98 00 00 	movsd  0x98(%rbx),%xmm3
 2f61959:	00 
 2f6195a:	f2 0f 10 8b a0 00 00 	movsd  0xa0(%rbx),%xmm1
 2f61961:	00 
 2f61962:	f2 0f 10 83 a8 00 00 	movsd  0xa8(%rbx),%xmm0
 2f61969:	00 
 2f6196a:	66 0f 10 93 b0 00 00 	movupd 0xb0(%rbx),%xmm2
 2f61971:	00 
 2f61972:	66 41 0f 2e e0       	ucomisd %xmm8,%xmm4
 2f61977:	75 18                	jne    2f61991 <<standard::voice::Voice>::generate_pair_sample+0x2021>
 2f61979:	7a 16                	jp     2f61991 <<standard::voice::Voice>::generate_pair_sample+0x2021>
 2f6197b:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f61980:	75 0f                	jne    2f61991 <<standard::voice::Voice>::generate_pair_sample+0x2021>
 2f61982:	7a 0d                	jp     2f61991 <<standard::voice::Voice>::generate_pair_sample+0x2021>
 2f61984:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f61989:	75 06                	jne    2f61991 <<standard::voice::Voice>::generate_pair_sample+0x2021>
 2f6198b:	0f 8b 95 01 00 00    	jnp    2f61b26 <<standard::voice::Voice>::generate_pair_sample+0x21b6>
 2f61991:	66 41 0f 2e cb       	ucomisd %xmm11,%xmm1
 2f61996:	f2 0f 10 2d 7a 52 0a 	movsd  -0x2f5ad86(%rip),%xmm5        # 6c18 <__abi_tag+0x691c>
 2f6199d:	fd 
 2f6199e:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f619a2:	f2 41 0f 5f f8       	maxsd  %xmm8,%xmm7
 2f619a7:	f2 0f 10 35 b1 50 0a 	movsd  -0x2f5af4f(%rip),%xmm6        # 6a60 <__abi_tag+0x6764>
 2f619ae:	fd 
 2f619af:	66 0f 28 ce          	movapd %xmm6,%xmm1
 2f619b3:	f2 0f 5d cf          	minsd  %xmm7,%xmm1
 2f619b7:	0f 85 c9 00 00 00    	jne    2f61a86 <<standard::voice::Voice>::generate_pair_sample+0x2116>
 2f619bd:	0f 8a c3 00 00 00    	jp     2f61a86 <<standard::voice::Voice>::generate_pair_sample+0x2116>
 2f619c3:	f2 0f 5f ec          	maxsd  %xmm4,%xmm5
 2f619c7:	f2 0f 5d f5          	minsd  %xmm5,%xmm6
 2f619cb:	66 0f 2e f1          	ucomisd %xmm1,%xmm6
 2f619cf:	0f 85 b1 00 00 00    	jne    2f61a86 <<standard::voice::Voice>::generate_pair_sample+0x2116>
 2f619d5:	0f 8a ab 00 00 00    	jp     2f61a86 <<standard::voice::Voice>::generate_pair_sample+0x2116>
 2f619db:	66 41 0f 2e d9       	ucomisd %xmm9,%xmm3
 2f619e0:	0f 85 d9 00 00 00    	jne    2f61abf <<standard::voice::Voice>::generate_pair_sample+0x214f>
 2f619e6:	0f 8a d3 00 00 00    	jp     2f61abf <<standard::voice::Voice>::generate_pair_sample+0x214f>
 2f619ec:	48 c7 83 88 00 00 00 	movq   $0x1,0x88(%rbx)
 2f619f3:	01 00 00 00 
 2f619f7:	f2 44 0f 11 83 90 00 	movsd  %xmm8,0x90(%rbx)
 2f619fe:	00 00 
 2f61a00:	f2 44 0f 11 8b 98 00 	movsd  %xmm9,0x98(%rbx)
 2f61a07:	00 00 
 2f61a09:	f2 44 0f 11 9b a0 00 	movsd  %xmm11,0xa0(%rbx)
 2f61a10:	00 00 
 2f61a12:	e9 0f 01 00 00       	jmp    2f61b26 <<standard::voice::Voice>::generate_pair_sample+0x21b6>
 2f61a17:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61a1b:	31 c9                	xor    %ecx,%ecx
 2f61a1d:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f61a21:	31 f6                	xor    %esi,%esi
 2f61a23:	eb 14                	jmp    2f61a39 <<standard::voice::Voice>::generate_pair_sample+0x20c9>
 2f61a25:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 2f61a2c:	00 00 00 00 
 2f61a30:	66 0f 11 46 38       	movupd %xmm0,0x38(%rsi)
 2f61a35:	48 83 c6 48          	add    $0x48,%rsi
 2f61a39:	48 85 f6             	test   %rsi,%rsi
 2f61a3c:	74 05                	je     2f61a43 <<standard::voice::Voice>::generate_pair_sample+0x20d3>
 2f61a3e:	48 39 d6             	cmp    %rdx,%rsi
 2f61a41:	75 ed                	jne    2f61a30 <<standard::voice::Voice>::generate_pair_sample+0x20c0>
 2f61a43:	48 81 f9 20 01 00 00 	cmp    $0x120,%rcx
 2f61a4a:	74 18                	je     2f61a64 <<standard::voice::Voice>::generate_pair_sample+0x20f4>
 2f61a4c:	48 8d 34 08          	lea    (%rax,%rcx,1),%rsi
 2f61a50:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
 2f61a54:	48 81 c2 90 00 00 00 	add    $0x90,%rdx
 2f61a5b:	48 81 c1 90 00 00 00 	add    $0x90,%rcx
 2f61a62:	eb cc                	jmp    2f61a30 <<standard::voice::Voice>::generate_pair_sample+0x20c0>
 2f61a64:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f61a68:	e9 6d 04 00 00       	jmp    2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61a6d:	f2 0f 10 05 a3 51 0a 	movsd  -0x2f5ae5d(%rip),%xmm0        # 6c18 <__abi_tag+0x691c>
 2f61a74:	fd 
 2f61a75:	f2 41 0f 5f c0       	maxsd  %xmm8,%xmm0
 2f61a7a:	f2 0f 10 0d de 4f 0a 	movsd  -0x2f5b022(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f61a81:	fd 
 2f61a82:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
 2f61a86:	f2 41 0f 5e cb       	divsd  %xmm11,%xmm1
 2f61a8b:	f2 0f 59 0d b5 51 0a 	mulsd  -0x2f5ae4b(%rip),%xmm1        # 6c48 <__abi_tag+0x694c>
 2f61a92:	fd 
 2f61a93:	66 0f 28 c1          	movapd %xmm1,%xmm0
 2f61a97:	f2 44 0f 11 44 24 10 	movsd  %xmm8,0x10(%rsp)
 2f61a9e:	f2 44 0f 11 4c 24 08 	movsd  %xmm9,0x8(%rsp)
 2f61aa5:	ff 15 0d 45 05 00    	call   *0x5450d(%rip)        # 2fb5fb8 <tan@GLIBC_2.2.5>
 2f61aab:	f2 44 0f 10 4c 24 08 	movsd  0x8(%rsp),%xmm9
 2f61ab2:	f2 44 0f 10 44 24 10 	movsd  0x10(%rsp),%xmm8
 2f61ab9:	f2 44 0f 10 1c 24    	movsd  (%rsp),%xmm11
 2f61abf:	f2 0f 10 0d b1 4f 0a 	movsd  -0x2f5b04f(%rip),%xmm1        # 6a78 <__abi_tag+0x677c>
 2f61ac6:	fd 
 2f61ac7:	66 0f 28 d1          	movapd %xmm1,%xmm2
 2f61acb:	f2 41 0f 5e d1       	divsd  %xmm9,%xmm2
 2f61ad0:	f2 0f 58 d0          	addsd  %xmm0,%xmm2
 2f61ad4:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f61ad8:	f2 0f 59 da          	mulsd  %xmm2,%xmm3
 2f61adc:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f61ae0:	f2 0f 5e cb          	divsd  %xmm3,%xmm1
 2f61ae4:	48 c7 83 88 00 00 00 	movq   $0x1,0x88(%rbx)
 2f61aeb:	01 00 00 00 
 2f61aef:	f2 44 0f 11 83 90 00 	movsd  %xmm8,0x90(%rbx)
 2f61af6:	00 00 
 2f61af8:	f2 44 0f 11 8b 98 00 	movsd  %xmm9,0x98(%rbx)
 2f61aff:	00 00 
 2f61b01:	f2 44 0f 11 9b a0 00 	movsd  %xmm11,0xa0(%rbx)
 2f61b08:	00 00 
 2f61b0a:	f2 0f 11 83 a8 00 00 	movsd  %xmm0,0xa8(%rbx)
 2f61b11:	00 
 2f61b12:	f2 0f 11 93 b0 00 00 	movsd  %xmm2,0xb0(%rbx)
 2f61b19:	00 
 2f61b1a:	f2 0f 11 8b b8 00 00 	movsd  %xmm1,0xb8(%rbx)
 2f61b21:	00 
 2f61b22:	66 0f 14 d1          	unpcklpd %xmm1,%xmm2
 2f61b26:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
 2f61b2a:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f61b2e:	66 0f 14 ca          	unpcklpd %xmm2,%xmm1
 2f61b32:	66 0f 15 d2          	unpckhpd %xmm2,%xmm2
 2f61b36:	49 83 ff 01          	cmp    $0x1,%r15
 2f61b3a:	0f 84 06 01 00 00    	je     2f61c46 <<standard::voice::Voice>::generate_pair_sample+0x22d6>
 2f61b40:	4d 85 ff             	test   %r15,%r15
 2f61b43:	0f 85 1c 02 00 00    	jne    2f61d65 <<standard::voice::Voice>::generate_pair_sample+0x23f5>
 2f61b49:	4d 29 fe             	sub    %r15,%r14
 2f61b4c:	49 ff c6             	inc    %r14
 2f61b4f:	4b 8d 04 ff          	lea    (%r15,%r15,8),%rax
 2f61b53:	48 8d 04 c3          	lea    (%rbx,%rax,8),%rax
 2f61b57:	48 05 c0 00 00 00    	add    $0xc0,%rax
 2f61b5d:	66 0f 28 1d 0b 48 0a 	movapd -0x2f5b7f5(%rip),%xmm3        # 6370 <__abi_tag+0x6074>
 2f61b64:	fd 
 2f61b65:	66 0f 28 25 53 48 0a 	movapd -0x2f5b7ad(%rip),%xmm4        # 63c0 <__abi_tag+0x60c4>
 2f61b6c:	fd 
 2f61b6d:	66 44 0f 28 4c 24 20 	movapd 0x20(%rsp),%xmm9
 2f61b74:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f61b7b:	00 00 00 00 00 
 2f61b80:	f2 0f 10 30          	movsd  (%rax),%xmm6
 2f61b84:	66 0f 16 b0 90 00 00 	movhpd 0x90(%rax),%xmm6
 2f61b8b:	00 
 2f61b8c:	f2 0f 10 78 08       	movsd  0x8(%rax),%xmm7
 2f61b91:	66 0f 16 b8 98 00 00 	movhpd 0x98(%rax),%xmm7
 2f61b98:	00 
 2f61b99:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f61b9d:	66 0f 59 ee          	mulpd  %xmm6,%xmm5
 2f61ba1:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f61ba6:	66 44 0f 5c cf       	subpd  %xmm7,%xmm9
 2f61bab:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f61bb0:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f61bb5:	66 44 0f 58 ce       	addpd  %xmm6,%xmm9
 2f61bba:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61bbe:	66 41 0f 59 e9       	mulpd  %xmm9,%xmm5
 2f61bc3:	66 0f 58 ef          	addpd  %xmm7,%xmm5
 2f61bc7:	66 45 0f 58 c9       	addpd  %xmm9,%xmm9
 2f61bcc:	66 44 0f 5c ce       	subpd  %xmm6,%xmm9
 2f61bd1:	66 0f 28 f5          	movapd %xmm5,%xmm6
 2f61bd5:	66 0f 58 f5          	addpd  %xmm5,%xmm6
 2f61bd9:	66 0f 5c f7          	subpd  %xmm7,%xmm6
 2f61bdd:	66 41 0f 28 f9       	movapd %xmm9,%xmm7
 2f61be2:	66 0f 54 fb          	andpd  %xmm3,%xmm7
 2f61be6:	66 0f c2 fc 02       	cmplepd %xmm4,%xmm7
 2f61beb:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f61bf0:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f61bf5:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f61bfb:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
 2f61c00:	66 45 0f 54 c8       	andpd  %xmm8,%xmm9
 2f61c05:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f61c0a:	66 41 0f 28 f9       	movapd %xmm9,%xmm7
 2f61c0f:	66 0f 14 fe          	unpcklpd %xmm6,%xmm7
 2f61c13:	66 0f 11 38          	movupd %xmm7,(%rax)
 2f61c17:	66 44 0f 15 ce       	unpckhpd %xmm6,%xmm9
 2f61c1c:	66 44 0f 11 88 90 00 	movupd %xmm9,0x90(%rax)
 2f61c23:	00 00 
 2f61c25:	66 45 0f 28 c8       	movapd %xmm8,%xmm9
 2f61c2a:	66 44 0f 54 cd       	andpd  %xmm5,%xmm9
 2f61c2f:	48 83 c0 48          	add    $0x48,%rax
 2f61c33:	49 ff ce             	dec    %r14
 2f61c36:	0f 85 44 ff ff ff    	jne    2f61b80 <<standard::voice::Voice>::generate_pair_sample+0x2210>
 2f61c3c:	66 41 0f 28 c1       	movapd %xmm9,%xmm0
 2f61c41:	e9 94 02 00 00       	jmp    2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61c46:	f2 0f 10 9b c0 00 00 	movsd  0xc0(%rbx),%xmm3
 2f61c4d:	00 
 2f61c4e:	66 0f 16 9b 50 01 00 	movhpd 0x150(%rbx),%xmm3
 2f61c55:	00 
 2f61c56:	f2 0f 10 a3 c8 00 00 	movsd  0xc8(%rbx),%xmm4
 2f61c5d:	00 
 2f61c5e:	66 0f 16 a3 58 01 00 	movhpd 0x158(%rbx),%xmm4
 2f61c65:	00 
 2f61c66:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f61c6a:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f61c6e:	66 44 0f 28 4c 24 20 	movapd 0x20(%rsp),%xmm9
 2f61c75:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f61c7a:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f61c7f:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f61c84:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61c88:	66 41 0f 59 e9       	mulpd  %xmm9,%xmm5
 2f61c8d:	66 0f 58 eb          	addpd  %xmm3,%xmm5
 2f61c91:	66 0f 28 f0          	movapd %xmm0,%xmm6
 2f61c95:	66 0f 59 f5          	mulpd  %xmm5,%xmm6
 2f61c99:	66 0f 58 f4          	addpd  %xmm4,%xmm6
 2f61c9d:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f61ca1:	66 0f 5c eb          	subpd  %xmm3,%xmm5
 2f61ca5:	66 0f 58 f6          	addpd  %xmm6,%xmm6
 2f61ca9:	66 0f 5c f4          	subpd  %xmm4,%xmm6
 2f61cad:	66 0f 28 1d bb 46 0a 	movapd -0x2f5b945(%rip),%xmm3        # 6370 <__abi_tag+0x6074>
 2f61cb4:	fd 
 2f61cb5:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f61cb9:	66 0f 54 fb          	andpd  %xmm3,%xmm7
 2f61cbd:	66 0f 28 25 fb 46 0a 	movapd -0x2f5b905(%rip),%xmm4        # 63c0 <__abi_tag+0x60c4>
 2f61cc4:	fd 
 2f61cc5:	66 0f c2 fc 02       	cmplepd %xmm4,%xmm7
 2f61cca:	66 44 0f 28 c6       	movapd %xmm6,%xmm8
 2f61ccf:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f61cd4:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f61cda:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
 2f61cdf:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f61ce4:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f61ce9:	66 0f 28 fd          	movapd %xmm5,%xmm7
 2f61ced:	66 0f 14 fe          	unpcklpd %xmm6,%xmm7
 2f61cf1:	66 0f 11 bb c0 00 00 	movupd %xmm7,0xc0(%rbx)
 2f61cf8:	00 
 2f61cf9:	66 0f 15 ee          	unpckhpd %xmm6,%xmm5
 2f61cfd:	66 0f 11 ab 50 01 00 	movupd %xmm5,0x150(%rbx)
 2f61d04:	00 
 2f61d05:	66 45 0f 54 c1       	andpd  %xmm9,%xmm8
 2f61d0a:	66 41 0f 28 e8       	movapd %xmm8,%xmm5
 2f61d0f:	4d 85 f6             	test   %r14,%r14
 2f61d12:	0f 84 1f 01 00 00    	je     2f61e37 <<standard::voice::Voice>::generate_pair_sample+0x24c7>
 2f61d18:	f2 0f 10 b3 08 01 00 	movsd  0x108(%rbx),%xmm6
 2f61d1f:	00 
 2f61d20:	f2 0f 10 bb 10 01 00 	movsd  0x110(%rbx),%xmm7
 2f61d27:	00 
 2f61d28:	66 0f 16 b3 98 01 00 	movhpd 0x198(%rbx),%xmm6
 2f61d2f:	00 
 2f61d30:	66 0f 16 bb a0 01 00 	movhpd 0x1a0(%rbx),%xmm7
 2f61d37:	00 
 2f61d38:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f61d3c:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f61d40:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f61d44:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f61d48:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61d4c:	66 0f 59 ca          	mulpd  %xmm2,%xmm1
 2f61d50:	66 0f 58 ce          	addpd  %xmm6,%xmm1
 2f61d54:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
 2f61d58:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f61d5c:	66 0f 58 c9          	addpd  %xmm1,%xmm1
 2f61d60:	e9 23 01 00 00       	jmp    2f61e88 <<standard::voice::Voice>::generate_pair_sample+0x2518>
 2f61d65:	f2 0f 10 9b c0 00 00 	movsd  0xc0(%rbx),%xmm3
 2f61d6c:	00 
 2f61d6d:	66 0f 16 9b 50 01 00 	movhpd 0x150(%rbx),%xmm3
 2f61d74:	00 
 2f61d75:	f2 0f 10 a3 c8 00 00 	movsd  0xc8(%rbx),%xmm4
 2f61d7c:	00 
 2f61d7d:	66 0f 16 a3 58 01 00 	movhpd 0x158(%rbx),%xmm4
 2f61d84:	00 
 2f61d85:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f61d89:	66 0f 59 eb          	mulpd  %xmm3,%xmm5
 2f61d8d:	66 44 0f 28 4c 24 20 	movapd 0x20(%rsp),%xmm9
 2f61d94:	66 44 0f 5c cd       	subpd  %xmm5,%xmm9
 2f61d99:	66 44 0f 5c cc       	subpd  %xmm4,%xmm9
 2f61d9e:	66 44 0f 59 ca       	mulpd  %xmm2,%xmm9
 2f61da3:	66 44 0f 59 c8       	mulpd  %xmm0,%xmm9
 2f61da8:	66 44 0f 58 cb       	addpd  %xmm3,%xmm9
 2f61dad:	66 0f 28 e8          	movapd %xmm0,%xmm5
 2f61db1:	66 41 0f 59 e9       	mulpd  %xmm9,%xmm5
 2f61db6:	66 0f 58 ec          	addpd  %xmm4,%xmm5
 2f61dba:	66 41 0f 28 f1       	movapd %xmm9,%xmm6
 2f61dbf:	66 41 0f 58 f1       	addpd  %xmm9,%xmm6
 2f61dc4:	66 0f 5c f3          	subpd  %xmm3,%xmm6
 2f61dc8:	66 0f 58 ed          	addpd  %xmm5,%xmm5
 2f61dcc:	66 0f 5c ec          	subpd  %xmm4,%xmm5
 2f61dd0:	66 0f 28 1d 98 45 0a 	movapd -0x2f5ba68(%rip),%xmm3        # 6370 <__abi_tag+0x6074>
 2f61dd7:	fd 
 2f61dd8:	66 0f 28 fe          	movapd %xmm6,%xmm7
 2f61ddc:	66 0f 54 fb          	andpd  %xmm3,%xmm7
 2f61de0:	66 0f 28 25 d8 45 0a 	movapd -0x2f5ba28(%rip),%xmm4        # 63c0 <__abi_tag+0x60c4>
 2f61de7:	fd 
 2f61de8:	66 0f c2 fc 02       	cmplepd %xmm4,%xmm7
 2f61ded:	66 44 0f 28 c5       	movapd %xmm5,%xmm8
 2f61df2:	66 44 0f 54 c3       	andpd  %xmm3,%xmm8
 2f61df7:	66 44 0f c2 c4 02    	cmplepd %xmm4,%xmm8
 2f61dfd:	66 44 0f 54 c7       	andpd  %xmm7,%xmm8
 2f61e02:	66 41 0f 54 f0       	andpd  %xmm8,%xmm6
 2f61e07:	66 41 0f 54 e8       	andpd  %xmm8,%xmm5
 2f61e0c:	66 0f 28 fe          	movapd %xmm6,%xmm7
 2f61e10:	66 0f 14 fd          	unpcklpd %xmm5,%xmm7
 2f61e14:	66 0f 11 bb c0 00 00 	movupd %xmm7,0xc0(%rbx)
 2f61e1b:	00 
 2f61e1c:	66 0f 15 f5          	unpckhpd %xmm5,%xmm6
 2f61e20:	66 0f 11 b3 50 01 00 	movupd %xmm6,0x150(%rbx)
 2f61e27:	00 
 2f61e28:	66 45 0f 54 c1       	andpd  %xmm9,%xmm8
 2f61e2d:	66 41 0f 28 e8       	movapd %xmm8,%xmm5
 2f61e32:	4d 85 f6             	test   %r14,%r14
 2f61e35:	75 09                	jne    2f61e40 <<standard::voice::Voice>::generate_pair_sample+0x24d0>
 2f61e37:	66 0f 28 c5          	movapd %xmm5,%xmm0
 2f61e3b:	e9 9a 00 00 00       	jmp    2f61eda <<standard::voice::Voice>::generate_pair_sample+0x256a>
 2f61e40:	f2 0f 10 b3 08 01 00 	movsd  0x108(%rbx),%xmm6
 2f61e47:	00 
 2f61e48:	f2 0f 10 bb 10 01 00 	movsd  0x110(%rbx),%xmm7
 2f61e4f:	00 
 2f61e50:	66 0f 16 b3 98 01 00 	movhpd 0x198(%rbx),%xmm6
 2f61e57:	00 
 2f61e58:	66 0f 16 bb a0 01 00 	movhpd 0x1a0(%rbx),%xmm7
 2f61e5f:	00 
 2f61e60:	66 0f 59 ce          	mulpd  %xmm6,%xmm1
 2f61e64:	66 0f 5c e9          	subpd  %xmm1,%xmm5
 2f61e68:	66 0f 5c ef          	subpd  %xmm7,%xmm5
 2f61e6c:	66 0f 59 d5          	mulpd  %xmm5,%xmm2
 2f61e70:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
 2f61e74:	66 0f 58 d6          	addpd  %xmm6,%xmm2
 2f61e78:	66 0f 59 c2          	mulpd  %xmm2,%xmm0
 2f61e7c:	66 0f 58 c7          	addpd  %xmm7,%xmm0
 2f61e80:	66 0f 28 ca          	movapd %xmm2,%xmm1
 2f61e84:	66 0f 58 ca          	addpd  %xmm2,%xmm1
 2f61e88:	66 0f 5c ce          	subpd  %xmm6,%xmm1
 2f61e8c:	66 0f 58 c0          	addpd  %xmm0,%xmm0
 2f61e90:	66 0f 5c c7          	subpd  %xmm7,%xmm0
 2f61e94:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f61e98:	66 0f 54 eb          	andpd  %xmm3,%xmm5
 2f61e9c:	66 0f c2 ec 02       	cmplepd %xmm4,%xmm5
 2f61ea1:	66 0f 54 d8          	andpd  %xmm0,%xmm3
 2f61ea5:	66 0f c2 dc 02       	cmplepd %xmm4,%xmm3
 2f61eaa:	66 0f 54 dd          	andpd  %xmm5,%xmm3
 2f61eae:	66 0f 54 cb          	andpd  %xmm3,%xmm1
 2f61eb2:	66 0f 54 c3          	andpd  %xmm3,%xmm0
 2f61eb6:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f61eba:	66 0f 14 e0          	unpcklpd %xmm0,%xmm4
 2f61ebe:	66 0f 11 a3 08 01 00 	movupd %xmm4,0x108(%rbx)
 2f61ec5:	00 
 2f61ec6:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f61eca:	66 0f 11 8b 98 01 00 	movupd %xmm1,0x198(%rbx)
 2f61ed1:	00 
 2f61ed2:	66 0f 54 da          	andpd  %xmm2,%xmm3
 2f61ed6:	66 0f 28 c3          	movapd %xmm3,%xmm0
 2f61eda:	66 0f 28 c8          	movapd %xmm0,%xmm1
 2f61ede:	66 0f 15 c8          	unpckhpd %xmm0,%xmm1
 2f61ee2:	48 81 c4 48 01 00 00 	add    $0x148,%rsp
 2f61ee9:	5b                   	pop    %rbx
 2f61eea:	41 5c                	pop    %r12
 2f61eec:	41 5d                	pop    %r13
 2f61eee:	41 5e                	pop    %r14
 2f61ef0:	41 5f                	pop    %r15
 2f61ef2:	5d                   	pop    %rbp
 2f61ef3:	c3                   	ret
 2f61ef4:	48 8d 0d 3d 19 05 00 	lea    0x5193d(%rip),%rcx        # 2fb3838 <anon.fa87ef9d1408aba02e18f28da21d035b.8.llvm.9413999033592661185>
 2f61efb:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61f00:	31 ff                	xor    %edi,%edi
 2f61f02:	ff 15 88 40 05 00    	call   *0x54088(%rip)        # 2fb5f90 <_DYNAMIC+0x308>
 2f61f08:	48 8d 0d 41 16 05 00 	lea    0x51641(%rip),%rcx        # 2fb3550 <__frame_dummy_init_array_entry+0x210>
 2f61f0f:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61f14:	31 ff                	xor    %edi,%edi
 2f61f16:	ff 15 74 40 05 00    	call   *0x54074(%rip)        # 2fb5f90 <_DYNAMIC+0x308>
 2f61f1c:	48 8d 0d 75 16 05 00 	lea    0x51675(%rip),%rcx        # 2fb3598 <__frame_dummy_init_array_entry+0x258>
 2f61f23:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61f28:	31 ff                	xor    %edi,%edi
 2f61f2a:	ff 15 60 40 05 00    	call   *0x54060(%rip)        # 2fb5f90 <_DYNAMIC+0x308>
 2f61f30:	48 8d 0d 49 16 05 00 	lea    0x51649(%rip),%rcx        # 2fb3580 <__frame_dummy_init_array_entry+0x240>
 2f61f37:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61f3c:	31 ff                	xor    %edi,%edi
 2f61f3e:	ff 15 4c 40 05 00    	call   *0x5404c(%rip)        # 2fb5f90 <_DYNAMIC+0x308>
 2f61f44:	48 8d 0d 1d 16 05 00 	lea    0x5161d(%rip),%rcx        # 2fb3568 <__frame_dummy_init_array_entry+0x228>
 2f61f4b:	ba 07 00 00 00       	mov    $0x7,%edx
 2f61f50:	31 ff                	xor    %edi,%edi
 2f61f52:	ff 15 38 40 05 00    	call   *0x54038(%rip)        # 2fb5f90 <_DYNAMIC+0x308>
 2f61f58:	48 89 df             	mov    %rbx,%rdi
 2f61f5b:	e8 50 d2 00 00       	call   2f6f1b0 <<standard::envelope::Envelope>::apply_note_change>
 2f61f60:	e9 ff da ff ff       	jmp    2f5fa64 <<standard::voice::Voice>::generate_pair_sample+0xf4>
 2f61f65:	4c 89 e7             	mov    %r12,%rdi
 2f61f68:	e8 43 d2 00 00       	call   2f6f1b0 <<standard::envelope::Envelope>::apply_note_change>
 2f61f6d:	e9 31 db ff ff       	jmp    2f5faa3 <<standard::voice::Voice>::generate_pair_sample+0x133>
 2f61f72:	cc                   	int3
 2f61f73:	cc                   	int3
 2f61f74:	cc                   	int3
 2f61f75:	cc                   	int3
 2f61f76:	cc                   	int3
 2f61f77:	cc                   	int3
 2f61f78:	cc                   	int3
 2f61f79:	cc                   	int3
 2f61f7a:	cc                   	int3
 2f61f7b:	cc                   	int3
 2f61f7c:	cc                   	int3
 2f61f7d:	cc                   	int3
 2f61f7e:	cc                   	int3
 2f61f7f:	cc                   	int3
