
@EXPERIMENT_ROOT@/experiments/layout/align64/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b050 <<standard_flanger::synth::Synthesizer>::new>:
 2f6b050:	push   %rbp
 2f6b051:	mov    %rsp,%rbp
 2f6b054:	push   %r14
 2f6b056:	push   %rbx
 2f6b057:	and    $0xffffffffffffffc0,%rsp
 2f6b05b:	sub    $0x40,%rsp
 2f6b05f:	movq   $0x0,(%rsp)
 2f6b067:	mov    %rsp,%r11
 2f6b06a:	sub    $0x1c000,%r11
 2f6b071:	sub    $0x1000,%rsp
 2f6b078:	movq   $0x0,(%rsp)
 2f6b080:	cmp    %r11,%rsp
 2f6b083:	jne    2f6b071 <<standard_flanger::synth::Synthesizer>::new+0x21>
 2f6b085:	sub    $0xb00,%rsp
 2f6b08c:	lea    0x1bd38(%rsp),%rbx
 2f6b094:	mov    %rbx,%rdi
 2f6b097:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b09c:	mov    %rsp,%rdi
 2f6b09f:	mov    0x501ea(%rip),%r14        # 2fbb290 <memcpy@GLIBC_2.14>
 2f6b0a6:	mov    $0xde8,%edx
 2f6b0ab:	mov    %rbx,%rsi
 2f6b0ae:	call   *%r14
 2f6b0b1:	mov    %rbx,%rdi
 2f6b0b4:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b0b9:	lea    0xde8(%rsp),%rdi
 2f6b0c1:	mov    $0xde8,%edx
 2f6b0c6:	mov    %rbx,%rsi
 2f6b0c9:	call   *%r14
 2f6b0cc:	mov    %rbx,%rdi
 2f6b0cf:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b0d4:	lea    0x1bd0(%rsp),%rdi
 2f6b0dc:	mov    $0xde8,%edx
 2f6b0e1:	mov    %rbx,%rsi
 2f6b0e4:	call   *%r14
 2f6b0e7:	mov    %rbx,%rdi
 2f6b0ea:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b0ef:	lea    0x29b8(%rsp),%rdi
 2f6b0f7:	mov    $0xde8,%edx
 2f6b0fc:	mov    %rbx,%rsi
 2f6b0ff:	call   *%r14
 2f6b102:	mov    %rbx,%rdi
 2f6b105:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b10a:	lea    0x37a0(%rsp),%rdi
 2f6b112:	mov    $0xde8,%edx
 2f6b117:	mov    %rbx,%rsi
 2f6b11a:	call   *%r14
 2f6b11d:	mov    %rbx,%rdi
 2f6b120:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b125:	lea    0x4588(%rsp),%rdi
 2f6b12d:	mov    $0xde8,%edx
 2f6b132:	mov    %rbx,%rsi
 2f6b135:	call   *%r14
 2f6b138:	mov    %rbx,%rdi
 2f6b13b:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b140:	lea    0x5370(%rsp),%rdi
 2f6b148:	mov    $0xde8,%edx
 2f6b14d:	mov    %rbx,%rsi
 2f6b150:	call   *%r14
 2f6b153:	mov    %rbx,%rdi
 2f6b156:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b15b:	lea    0x6158(%rsp),%rdi
 2f6b163:	mov    $0xde8,%edx
 2f6b168:	mov    %rbx,%rsi
 2f6b16b:	call   *%r14
 2f6b16e:	mov    %rbx,%rdi
 2f6b171:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b176:	lea    0x6f40(%rsp),%rdi
 2f6b17e:	mov    $0xde8,%edx
 2f6b183:	mov    %rbx,%rsi
 2f6b186:	call   *%r14
 2f6b189:	mov    %rbx,%rdi
 2f6b18c:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b191:	lea    0x7d28(%rsp),%rdi
 2f6b199:	mov    $0xde8,%edx
 2f6b19e:	mov    %rbx,%rsi
 2f6b1a1:	call   *%r14
 2f6b1a4:	mov    %rbx,%rdi
 2f6b1a7:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b1ac:	lea    0x8b10(%rsp),%rdi
 2f6b1b4:	mov    $0xde8,%edx
 2f6b1b9:	mov    %rbx,%rsi
 2f6b1bc:	call   *%r14
 2f6b1bf:	mov    %rbx,%rdi
 2f6b1c2:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b1c7:	lea    0x98f8(%rsp),%rdi
 2f6b1cf:	mov    $0xde8,%edx
 2f6b1d4:	mov    %rbx,%rsi
 2f6b1d7:	call   *%r14
 2f6b1da:	mov    %rbx,%rdi
 2f6b1dd:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b1e2:	lea    0xa6e0(%rsp),%rdi
 2f6b1ea:	mov    $0xde8,%edx
 2f6b1ef:	mov    %rbx,%rsi
 2f6b1f2:	call   *%r14
 2f6b1f5:	mov    %rbx,%rdi
 2f6b1f8:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b1fd:	lea    0xb4c8(%rsp),%rdi
 2f6b205:	mov    $0xde8,%edx
 2f6b20a:	mov    %rbx,%rsi
 2f6b20d:	call   *%r14
 2f6b210:	mov    %rbx,%rdi
 2f6b213:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b218:	lea    0xc2b0(%rsp),%rdi
 2f6b220:	mov    $0xde8,%edx
 2f6b225:	mov    %rbx,%rsi
 2f6b228:	call   *%r14
 2f6b22b:	mov    %rbx,%rdi
 2f6b22e:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b233:	lea    0xd098(%rsp),%rdi
 2f6b23b:	mov    $0xde8,%edx
 2f6b240:	mov    %rbx,%rsi
 2f6b243:	call   *%r14
 2f6b246:	mov    %rbx,%rdi
 2f6b249:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b24e:	lea    0xde80(%rsp),%rdi
 2f6b256:	mov    $0xde8,%edx
 2f6b25b:	mov    %rbx,%rsi
 2f6b25e:	call   *%r14
 2f6b261:	mov    %rbx,%rdi
 2f6b264:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b269:	lea    0xec68(%rsp),%rdi
 2f6b271:	mov    $0xde8,%edx
 2f6b276:	mov    %rbx,%rsi
 2f6b279:	call   *%r14
 2f6b27c:	mov    %rbx,%rdi
 2f6b27f:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b284:	lea    0xfa50(%rsp),%rdi
 2f6b28c:	mov    $0xde8,%edx
 2f6b291:	mov    %rbx,%rsi
 2f6b294:	call   *%r14
 2f6b297:	mov    %rbx,%rdi
 2f6b29a:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b29f:	lea    0x10838(%rsp),%rdi
 2f6b2a7:	mov    $0xde8,%edx
 2f6b2ac:	mov    %rbx,%rsi
 2f6b2af:	call   *%r14
 2f6b2b2:	mov    %rbx,%rdi
 2f6b2b5:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b2ba:	lea    0x11620(%rsp),%rdi
 2f6b2c2:	mov    $0xde8,%edx
 2f6b2c7:	mov    %rbx,%rsi
 2f6b2ca:	call   *%r14
 2f6b2cd:	mov    %rbx,%rdi
 2f6b2d0:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b2d5:	lea    0x12408(%rsp),%rdi
 2f6b2dd:	mov    $0xde8,%edx
 2f6b2e2:	mov    %rbx,%rsi
 2f6b2e5:	call   *%r14
 2f6b2e8:	mov    %rbx,%rdi
 2f6b2eb:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b2f0:	lea    0x131f0(%rsp),%rdi
 2f6b2f8:	mov    $0xde8,%edx
 2f6b2fd:	mov    %rbx,%rsi
 2f6b300:	call   *%r14
 2f6b303:	mov    %rbx,%rdi
 2f6b306:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b30b:	lea    0x13fd8(%rsp),%rdi
 2f6b313:	mov    $0xde8,%edx
 2f6b318:	mov    %rbx,%rsi
 2f6b31b:	call   *%r14
 2f6b31e:	mov    %rbx,%rdi
 2f6b321:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b326:	lea    0x14dc0(%rsp),%rdi
 2f6b32e:	mov    $0xde8,%edx
 2f6b333:	mov    %rbx,%rsi
 2f6b336:	call   *%r14
 2f6b339:	mov    %rbx,%rdi
 2f6b33c:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b341:	lea    0x15ba8(%rsp),%rdi
 2f6b349:	mov    $0xde8,%edx
 2f6b34e:	mov    %rbx,%rsi
 2f6b351:	call   *%r14
 2f6b354:	mov    %rbx,%rdi
 2f6b357:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b35c:	lea    0x16990(%rsp),%rdi
 2f6b364:	mov    $0xde8,%edx
 2f6b369:	mov    %rbx,%rsi
 2f6b36c:	call   *%r14
 2f6b36f:	mov    %rbx,%rdi
 2f6b372:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b377:	lea    0x17778(%rsp),%rdi
 2f6b37f:	mov    $0xde8,%edx
 2f6b384:	mov    %rbx,%rsi
 2f6b387:	call   *%r14
 2f6b38a:	mov    %rbx,%rdi
 2f6b38d:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b392:	lea    0x18560(%rsp),%rdi
 2f6b39a:	mov    $0xde8,%edx
 2f6b39f:	mov    %rbx,%rsi
 2f6b3a2:	call   *%r14
 2f6b3a5:	mov    %rbx,%rdi
 2f6b3a8:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b3ad:	lea    0x19348(%rsp),%rdi
 2f6b3b5:	mov    $0xde8,%edx
 2f6b3ba:	mov    %rbx,%rsi
 2f6b3bd:	call   *%r14
 2f6b3c0:	mov    %rbx,%rdi
 2f6b3c3:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b3c8:	lea    0x1a130(%rsp),%rdi
 2f6b3d0:	mov    $0xde8,%edx
 2f6b3d5:	mov    %rbx,%rsi
 2f6b3d8:	call   *%r14
 2f6b3db:	mov    %rbx,%rdi
 2f6b3de:	call   2f65d20 <<standard_flanger::voice::Voice>::new>
 2f6b3e3:	lea    0x1af18(%rsp),%rdi
 2f6b3eb:	mov    $0xde8,%edx
 2f6b3f0:	mov    %rbx,%rsi
 2f6b3f3:	call   *%r14
 2f6b3f6:	call   *0x4fe84(%rip)        # 2fbb280 <_DYNAMIC+0x248>
 2f6b3fc:	mov    $0x2000,%edi
 2f6b401:	mov    $0x8,%esi
 2f6b406:	call   *0x4feec(%rip)        # 2fbb2f8 <_DYNAMIC+0x2c0>
 2f6b40c:	test   %rax,%rax
 2f6b40f:	je     2f6b6bc <<standard_flanger::synth::Synthesizer>::new+0x66c>
 2f6b415:	mov    %rax,%r14
 2f6b418:	call   *0x4fe62(%rip)        # 2fbb280 <_DYNAMIC+0x248>
 2f6b41e:	mov    $0x1bfc0,%edi
 2f6b423:	mov    $0x40,%esi
 2f6b428:	call   *0x4fe5a(%rip)        # 2fbb288 <_DYNAMIC+0x250>
 2f6b42e:	test   %rax,%rax
 2f6b431:	je     2f6b6ac <<standard_flanger::synth::Synthesizer>::new+0x65c>
 2f6b437:	mov    %rsp,%rsi
 2f6b43a:	mov    $0x1bd00,%edx
 2f6b43f:	mov    %rax,%rdi
 2f6b442:	mov    %rax,%rbx
 2f6b445:	call   *0x4fe45(%rip)        # 2fbb290 <memcpy@GLIBC_2.14>
 2f6b44b:	movq   $0x200,0x1bd00(%rbx)
 2f6b456:	mov    %r14,0x1bd08(%rbx)
 2f6b45d:	movq   $0x200,0x1bd10(%rbx)
 2f6b468:	movaps -0x2f64dff(%rip),%xmm0        # 6670 <__abi_tag+0x6374>
 2f6b46f:	movups %xmm0,0x1bd18(%rbx)
 2f6b476:	movaps -0x2f648cd(%rip),%xmm0        # 6bb0 <__abi_tag+0x68b4>
 2f6b47d:	movups %xmm0,0x1bd28(%rbx)
 2f6b484:	movabs $0x3fe0000000000000,%rax
 2f6b48e:	mov    %rax,0x1bd38(%rbx)
 2f6b495:	movb   $0x0,0x1bd40(%rbx)
 2f6b49c:	xorps  %xmm0,%xmm0
 2f6b49f:	movups %xmm0,0x1bd48(%rbx)
 2f6b4a6:	movaps -0x2f6485d(%rip),%xmm1        # 6c50 <__abi_tag+0x6954>
 2f6b4ad:	movups %xmm1,0x1bd58(%rbx)
 2f6b4b4:	movaps -0x2f64a5b(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f6b4bb:	movups %xmm1,0x1bd68(%rbx)
 2f6b4c2:	movq   $0x0,0x1bd78(%rbx)
 2f6b4cd:	movaps -0x2f649e4(%rip),%xmm1        # 6af0 <__abi_tag+0x67f4>
 2f6b4d4:	movaps %xmm1,0x1bd80(%rbx)
 2f6b4db:	movaps -0x2f64c12(%rip),%xmm1        # 68d0 <__abi_tag+0x65d4>
 2f6b4e2:	movaps %xmm1,0x1bd90(%rbx)
 2f6b4e9:	movaps -0x2f649d0(%rip),%xmm1        # 6b20 <__abi_tag+0x6824>
 2f6b4f0:	movaps %xmm1,0x1bda0(%rbx)
 2f6b4f7:	movb   $0x0,0x1bdb0(%rbx)
 2f6b4fe:	movq   $0x0,0x1bdb8(%rbx)
 2f6b509:	movq   $0x1,0x1bdc0(%rbx)
 2f6b514:	movq   $0x0,0x1bdc8(%rbx)
 2f6b51f:	movsd  -0x2f6483f(%rip),%xmm2        # 6ce8 <__abi_tag+0x69ec>
 2f6b527:	movaps %xmm2,0x1bdd0(%rbx)
 2f6b52e:	movsd  -0x2f647e6(%rip),%xmm2        # 6d50 <__abi_tag+0x6a54>
 2f6b536:	movaps %xmm2,0x1bde0(%rbx)
 2f6b53d:	movaps -0x2f64eb4(%rip),%xmm2        # 6690 <__abi_tag+0x6394>
 2f6b544:	movaps %xmm2,0x1bdf0(%rbx)
 2f6b54b:	movabs $0x3fe00a36e71a2cb0,%rcx
 2f6b555:	mov    %rcx,0x1be00(%rbx)
 2f6b55c:	movups %xmm0,0x1be08(%rbx)
 2f6b563:	movq   $0x0,0x1be18(%rbx)
 2f6b56e:	movaps -0x2f64c35(%rip),%xmm2        # 6940 <__abi_tag+0x6644>
 2f6b575:	movaps %xmm2,0x1be20(%rbx)
 2f6b57c:	movsd  -0x2f645ac(%rip),%xmm2        # 6fd8 <__abi_tag+0x6cdc>
 2f6b584:	movaps %xmm2,0x1be30(%rbx)
 2f6b58b:	movaps -0x2f64ba2(%rip),%xmm2        # 69f0 <__abi_tag+0x66f4>
 2f6b592:	movaps %xmm2,0x1be40(%rbx)
 2f6b599:	xorps  %xmm2,%xmm2
 2f6b59c:	movhps -0x2f646db(%rip),%xmm2        # 6ec8 <__abi_tag+0x6bcc>
 2f6b5a3:	movaps %xmm2,0x1be50(%rbx)
 2f6b5aa:	movaps -0x2f64fd1(%rip),%xmm2        # 65e0 <__abi_tag+0x62e4>
 2f6b5b1:	movaps %xmm2,0x1be60(%rbx)
 2f6b5b8:	movsd  -0x2f64738(%rip),%xmm2        # 6e88 <__abi_tag+0x6b8c>
 2f6b5c0:	movaps %xmm2,0x1be70(%rbx)
 2f6b5c7:	movaps -0x2f64bce(%rip),%xmm2        # 6a00 <__abi_tag+0x6704>
 2f6b5ce:	xorps  %xmm3,%xmm3
 2f6b5d1:	movhps -0x2f64750(%rip),%xmm3        # 6e88 <__abi_tag+0x6b8c>
 2f6b5d8:	movaps %xmm2,0x1be80(%rbx)
 2f6b5df:	movaps %xmm3,0x1be90(%rbx)
 2f6b5e6:	movaps %xmm0,0x1bea0(%rbx)
 2f6b5ed:	mov    %rax,0x1beb0(%rbx)
 2f6b5f4:	movups %xmm0,0x1beb8(%rbx)
 2f6b5fb:	movups %xmm0,0x1bec8(%rbx)
 2f6b602:	movq   $0x0,0x1bed8(%rbx)
 2f6b60d:	movsd  -0x2f647fd(%rip),%xmm2        # 6e18 <__abi_tag+0x6b1c>
 2f6b615:	movaps %xmm2,0x1bee0(%rbx)
 2f6b61c:	movaps -0x2f64ab3(%rip),%xmm2        # 6b70 <__abi_tag+0x6874>
 2f6b623:	movaps %xmm2,0x1bef0(%rbx)
 2f6b62a:	movaps -0x2f64f91(%rip),%xmm2        # 66a0 <__abi_tag+0x63a4>
 2f6b631:	movaps %xmm2,0x1bf00(%rbx)
 2f6b638:	movaps -0x2f6497f(%rip),%xmm2        # 6cc0 <__abi_tag+0x69c4>
 2f6b63f:	movaps %xmm2,0x1bf10(%rbx)
 2f6b646:	movaps %xmm1,0x1bf20(%rbx)
 2f6b64d:	movaps %xmm1,0x1bf30(%rbx)
 2f6b654:	movaps %xmm1,0x1bf40(%rbx)
 2f6b65b:	movaps %xmm1,0x1bf50(%rbx)
 2f6b662:	movaps %xmm1,0x1bf60(%rbx)
 2f6b669:	movaps %xmm1,0x1bf70(%rbx)
 2f6b670:	movaps %xmm1,0x1bf80(%rbx)
 2f6b677:	movaps %xmm1,0x1bf90(%rbx)
 2f6b67e:	movaps %xmm0,0x1bfa0(%rbx)
 2f6b685:	movabs $0x3ff0000000000000,%rax
 2f6b68f:	mov    %rax,0x1bfb0(%rbx)
 2f6b696:	movl   $0x0,0x1bfb8(%rbx)
 2f6b6a0:	mov    %rbx,%rax
 2f6b6a3:	lea    -0x10(%rbp),%rsp
 2f6b6a7:	pop    %rbx
 2f6b6a8:	pop    %r14
 2f6b6aa:	pop    %rbp
 2f6b6ab:	ret
 2f6b6ac:	mov    $0x40,%edi
 2f6b6b1:	mov    $0x1bfc0,%esi
 2f6b6b6:	call   *0x4fbf4(%rip)        # 2fbb2b0 <_DYNAMIC+0x278>
 2f6b6bc:	mov    $0x8,%edi
 2f6b6c1:	mov    $0x2000,%esi
 2f6b6c6:	call   *0x4fbf4(%rip)        # 2fbb2c0 <_DYNAMIC+0x288>
