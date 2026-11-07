
@EXPERIMENT_ROOT@/round1/standard-after/standard-flanger:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b040 <<standard_flanger::synth::Synthesizer>::new>:
 2f6b040:	push   %r14
 2f6b042:	push   %rbx
 2f6b043:	mov    %rsp,%r11
 2f6b046:	sub    $0x1c000,%r11
 2f6b04d:	sub    $0x1000,%rsp
 2f6b054:	movq   $0x0,(%rsp)
 2f6b05c:	cmp    %r11,%rsp
 2f6b05f:	jne    2f6b04d <<standard_flanger::synth::Synthesizer>::new+0xd>
 2f6b061:	sub    $0xae8,%rsp
 2f6b068:	lea    0x1bd00(%rsp),%rbx
 2f6b070:	mov    %rbx,%rdi
 2f6b073:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b078:	mov    %rsp,%rdi
 2f6b07b:	mov    0x501ee(%rip),%r14        # 2fbb270 <memcpy@GLIBC_2.14>
 2f6b082:	mov    $0xde8,%edx
 2f6b087:	mov    %rbx,%rsi
 2f6b08a:	call   *%r14
 2f6b08d:	mov    %rbx,%rdi
 2f6b090:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b095:	lea    0xde8(%rsp),%rdi
 2f6b09d:	mov    $0xde8,%edx
 2f6b0a2:	mov    %rbx,%rsi
 2f6b0a5:	call   *%r14
 2f6b0a8:	mov    %rbx,%rdi
 2f6b0ab:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b0b0:	lea    0x1bd0(%rsp),%rdi
 2f6b0b8:	mov    $0xde8,%edx
 2f6b0bd:	mov    %rbx,%rsi
 2f6b0c0:	call   *%r14
 2f6b0c3:	mov    %rbx,%rdi
 2f6b0c6:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b0cb:	lea    0x29b8(%rsp),%rdi
 2f6b0d3:	mov    $0xde8,%edx
 2f6b0d8:	mov    %rbx,%rsi
 2f6b0db:	call   *%r14
 2f6b0de:	mov    %rbx,%rdi
 2f6b0e1:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b0e6:	lea    0x37a0(%rsp),%rdi
 2f6b0ee:	mov    $0xde8,%edx
 2f6b0f3:	mov    %rbx,%rsi
 2f6b0f6:	call   *%r14
 2f6b0f9:	mov    %rbx,%rdi
 2f6b0fc:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b101:	lea    0x4588(%rsp),%rdi
 2f6b109:	mov    $0xde8,%edx
 2f6b10e:	mov    %rbx,%rsi
 2f6b111:	call   *%r14
 2f6b114:	mov    %rbx,%rdi
 2f6b117:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b11c:	lea    0x5370(%rsp),%rdi
 2f6b124:	mov    $0xde8,%edx
 2f6b129:	mov    %rbx,%rsi
 2f6b12c:	call   *%r14
 2f6b12f:	mov    %rbx,%rdi
 2f6b132:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b137:	lea    0x6158(%rsp),%rdi
 2f6b13f:	mov    $0xde8,%edx
 2f6b144:	mov    %rbx,%rsi
 2f6b147:	call   *%r14
 2f6b14a:	mov    %rbx,%rdi
 2f6b14d:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b152:	lea    0x6f40(%rsp),%rdi
 2f6b15a:	mov    $0xde8,%edx
 2f6b15f:	mov    %rbx,%rsi
 2f6b162:	call   *%r14
 2f6b165:	mov    %rbx,%rdi
 2f6b168:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b16d:	lea    0x7d28(%rsp),%rdi
 2f6b175:	mov    $0xde8,%edx
 2f6b17a:	mov    %rbx,%rsi
 2f6b17d:	call   *%r14
 2f6b180:	mov    %rbx,%rdi
 2f6b183:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b188:	lea    0x8b10(%rsp),%rdi
 2f6b190:	mov    $0xde8,%edx
 2f6b195:	mov    %rbx,%rsi
 2f6b198:	call   *%r14
 2f6b19b:	mov    %rbx,%rdi
 2f6b19e:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b1a3:	lea    0x98f8(%rsp),%rdi
 2f6b1ab:	mov    $0xde8,%edx
 2f6b1b0:	mov    %rbx,%rsi
 2f6b1b3:	call   *%r14
 2f6b1b6:	mov    %rbx,%rdi
 2f6b1b9:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b1be:	lea    0xa6e0(%rsp),%rdi
 2f6b1c6:	mov    $0xde8,%edx
 2f6b1cb:	mov    %rbx,%rsi
 2f6b1ce:	call   *%r14
 2f6b1d1:	mov    %rbx,%rdi
 2f6b1d4:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b1d9:	lea    0xb4c8(%rsp),%rdi
 2f6b1e1:	mov    $0xde8,%edx
 2f6b1e6:	mov    %rbx,%rsi
 2f6b1e9:	call   *%r14
 2f6b1ec:	mov    %rbx,%rdi
 2f6b1ef:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b1f4:	lea    0xc2b0(%rsp),%rdi
 2f6b1fc:	mov    $0xde8,%edx
 2f6b201:	mov    %rbx,%rsi
 2f6b204:	call   *%r14
 2f6b207:	mov    %rbx,%rdi
 2f6b20a:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b20f:	lea    0xd098(%rsp),%rdi
 2f6b217:	mov    $0xde8,%edx
 2f6b21c:	mov    %rbx,%rsi
 2f6b21f:	call   *%r14
 2f6b222:	mov    %rbx,%rdi
 2f6b225:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b22a:	lea    0xde80(%rsp),%rdi
 2f6b232:	mov    $0xde8,%edx
 2f6b237:	mov    %rbx,%rsi
 2f6b23a:	call   *%r14
 2f6b23d:	mov    %rbx,%rdi
 2f6b240:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b245:	lea    0xec68(%rsp),%rdi
 2f6b24d:	mov    $0xde8,%edx
 2f6b252:	mov    %rbx,%rsi
 2f6b255:	call   *%r14
 2f6b258:	mov    %rbx,%rdi
 2f6b25b:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b260:	lea    0xfa50(%rsp),%rdi
 2f6b268:	mov    $0xde8,%edx
 2f6b26d:	mov    %rbx,%rsi
 2f6b270:	call   *%r14
 2f6b273:	mov    %rbx,%rdi
 2f6b276:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b27b:	lea    0x10838(%rsp),%rdi
 2f6b283:	mov    $0xde8,%edx
 2f6b288:	mov    %rbx,%rsi
 2f6b28b:	call   *%r14
 2f6b28e:	mov    %rbx,%rdi
 2f6b291:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b296:	lea    0x11620(%rsp),%rdi
 2f6b29e:	mov    $0xde8,%edx
 2f6b2a3:	mov    %rbx,%rsi
 2f6b2a6:	call   *%r14
 2f6b2a9:	mov    %rbx,%rdi
 2f6b2ac:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b2b1:	lea    0x12408(%rsp),%rdi
 2f6b2b9:	mov    $0xde8,%edx
 2f6b2be:	mov    %rbx,%rsi
 2f6b2c1:	call   *%r14
 2f6b2c4:	mov    %rbx,%rdi
 2f6b2c7:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b2cc:	lea    0x131f0(%rsp),%rdi
 2f6b2d4:	mov    $0xde8,%edx
 2f6b2d9:	mov    %rbx,%rsi
 2f6b2dc:	call   *%r14
 2f6b2df:	mov    %rbx,%rdi
 2f6b2e2:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b2e7:	lea    0x13fd8(%rsp),%rdi
 2f6b2ef:	mov    $0xde8,%edx
 2f6b2f4:	mov    %rbx,%rsi
 2f6b2f7:	call   *%r14
 2f6b2fa:	mov    %rbx,%rdi
 2f6b2fd:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b302:	lea    0x14dc0(%rsp),%rdi
 2f6b30a:	mov    $0xde8,%edx
 2f6b30f:	mov    %rbx,%rsi
 2f6b312:	call   *%r14
 2f6b315:	mov    %rbx,%rdi
 2f6b318:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b31d:	lea    0x15ba8(%rsp),%rdi
 2f6b325:	mov    $0xde8,%edx
 2f6b32a:	mov    %rbx,%rsi
 2f6b32d:	call   *%r14
 2f6b330:	mov    %rbx,%rdi
 2f6b333:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b338:	lea    0x16990(%rsp),%rdi
 2f6b340:	mov    $0xde8,%edx
 2f6b345:	mov    %rbx,%rsi
 2f6b348:	call   *%r14
 2f6b34b:	mov    %rbx,%rdi
 2f6b34e:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b353:	lea    0x17778(%rsp),%rdi
 2f6b35b:	mov    $0xde8,%edx
 2f6b360:	mov    %rbx,%rsi
 2f6b363:	call   *%r14
 2f6b366:	mov    %rbx,%rdi
 2f6b369:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b36e:	lea    0x18560(%rsp),%rdi
 2f6b376:	mov    $0xde8,%edx
 2f6b37b:	mov    %rbx,%rsi
 2f6b37e:	call   *%r14
 2f6b381:	mov    %rbx,%rdi
 2f6b384:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b389:	lea    0x19348(%rsp),%rdi
 2f6b391:	mov    $0xde8,%edx
 2f6b396:	mov    %rbx,%rsi
 2f6b399:	call   *%r14
 2f6b39c:	mov    %rbx,%rdi
 2f6b39f:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b3a4:	lea    0x1a130(%rsp),%rdi
 2f6b3ac:	mov    $0xde8,%edx
 2f6b3b1:	mov    %rbx,%rsi
 2f6b3b4:	call   *%r14
 2f6b3b7:	mov    %rbx,%rdi
 2f6b3ba:	call   2f65d10 <<standard_flanger::voice::Voice>::new>
 2f6b3bf:	lea    0x1af18(%rsp),%rdi
 2f6b3c7:	mov    $0xde8,%edx
 2f6b3cc:	mov    %rbx,%rsi
 2f6b3cf:	call   *%r14
 2f6b3d2:	call   *0x4fe88(%rip)        # 2fbb260 <_DYNAMIC+0x248>
 2f6b3d8:	mov    $0x2000,%edi
 2f6b3dd:	mov    $0x8,%esi
 2f6b3e2:	call   *0x4fef0(%rip)        # 2fbb2d8 <_DYNAMIC+0x2c0>
 2f6b3e8:	test   %rax,%rax
 2f6b3eb:	je     2f6b69a <<standard_flanger::synth::Synthesizer>::new+0x65a>
 2f6b3f1:	mov    %rax,%r14
 2f6b3f4:	call   *0x4fe66(%rip)        # 2fbb260 <_DYNAMIC+0x248>
 2f6b3fa:	mov    $0x1bfc0,%edi
 2f6b3ff:	mov    $0x8,%esi
 2f6b404:	call   *0x4fe5e(%rip)        # 2fbb268 <_DYNAMIC+0x250>
 2f6b40a:	test   %rax,%rax
 2f6b40d:	je     2f6b68a <<standard_flanger::synth::Synthesizer>::new+0x64a>
 2f6b413:	mov    %rsp,%rsi
 2f6b416:	mov    $0x1bd00,%edx
 2f6b41b:	mov    %rax,%rdi
 2f6b41e:	mov    %rax,%rbx
 2f6b421:	call   *0x4fe49(%rip)        # 2fbb270 <memcpy@GLIBC_2.14>
 2f6b427:	movq   $0x200,0x1bd00(%rbx)
 2f6b432:	mov    %r14,0x1bd08(%rbx)
 2f6b439:	movq   $0x200,0x1bd10(%rbx)
 2f6b444:	movaps -0x2f64ddb(%rip),%xmm0        # 6670 <__abi_tag+0x6374>
 2f6b44b:	movups %xmm0,0x1bd18(%rbx)
 2f6b452:	movaps -0x2f648a9(%rip),%xmm0        # 6bb0 <__abi_tag+0x68b4>
 2f6b459:	movups %xmm0,0x1bd28(%rbx)
 2f6b460:	movabs $0x3fe0000000000000,%rax
 2f6b46a:	mov    %rax,0x1bd38(%rbx)
 2f6b471:	movb   $0x0,0x1bd40(%rbx)
 2f6b478:	xorps  %xmm0,%xmm0
 2f6b47b:	movups %xmm0,0x1bd48(%rbx)
 2f6b482:	movaps -0x2f64839(%rip),%xmm1        # 6c50 <__abi_tag+0x6954>
 2f6b489:	movups %xmm1,0x1bd58(%rbx)
 2f6b490:	movaps -0x2f64a37(%rip),%xmm1        # 6a60 <__abi_tag+0x6764>
 2f6b497:	movups %xmm1,0x1bd68(%rbx)
 2f6b49e:	movq   $0x0,0x1bd78(%rbx)
 2f6b4a9:	movaps -0x2f649c0(%rip),%xmm1        # 6af0 <__abi_tag+0x67f4>
 2f6b4b0:	movups %xmm1,0x1bd80(%rbx)
 2f6b4b7:	movaps -0x2f64bee(%rip),%xmm1        # 68d0 <__abi_tag+0x65d4>
 2f6b4be:	movups %xmm1,0x1bd90(%rbx)
 2f6b4c5:	movaps -0x2f649ac(%rip),%xmm1        # 6b20 <__abi_tag+0x6824>
 2f6b4cc:	movups %xmm1,0x1bda0(%rbx)
 2f6b4d3:	movb   $0x0,0x1bdb0(%rbx)
 2f6b4da:	movq   $0x0,0x1bdb8(%rbx)
 2f6b4e5:	movq   $0x1,0x1bdc0(%rbx)
 2f6b4f0:	movq   $0x0,0x1bdc8(%rbx)
 2f6b4fb:	movsd  -0x2f6481b(%rip),%xmm2        # 6ce8 <__abi_tag+0x69ec>
 2f6b503:	movups %xmm2,0x1bdd0(%rbx)
 2f6b50a:	movsd  -0x2f647c2(%rip),%xmm2        # 6d50 <__abi_tag+0x6a54>
 2f6b512:	movups %xmm2,0x1bde0(%rbx)
 2f6b519:	movaps -0x2f64e90(%rip),%xmm2        # 6690 <__abi_tag+0x6394>
 2f6b520:	movups %xmm2,0x1bdf0(%rbx)
 2f6b527:	movabs $0x3fe00a36e71a2cb0,%rcx
 2f6b531:	mov    %rcx,0x1be00(%rbx)
 2f6b538:	movups %xmm0,0x1be08(%rbx)
 2f6b53f:	movq   $0x0,0x1be18(%rbx)
 2f6b54a:	movaps -0x2f64c11(%rip),%xmm2        # 6940 <__abi_tag+0x6644>
 2f6b551:	movups %xmm2,0x1be20(%rbx)
 2f6b558:	movsd  -0x2f64588(%rip),%xmm2        # 6fd8 <__abi_tag+0x6cdc>
 2f6b560:	movups %xmm2,0x1be30(%rbx)
 2f6b567:	movaps -0x2f64b7e(%rip),%xmm2        # 69f0 <__abi_tag+0x66f4>
 2f6b56e:	movups %xmm2,0x1be40(%rbx)
 2f6b575:	xorps  %xmm2,%xmm2
 2f6b578:	movhps -0x2f646b7(%rip),%xmm2        # 6ec8 <__abi_tag+0x6bcc>
 2f6b57f:	movups %xmm2,0x1be50(%rbx)
 2f6b586:	movaps -0x2f64fad(%rip),%xmm2        # 65e0 <__abi_tag+0x62e4>
 2f6b58d:	movups %xmm2,0x1be60(%rbx)
 2f6b594:	movsd  -0x2f64714(%rip),%xmm2        # 6e88 <__abi_tag+0x6b8c>
 2f6b59c:	movups %xmm2,0x1be70(%rbx)
 2f6b5a3:	movaps -0x2f64baa(%rip),%xmm2        # 6a00 <__abi_tag+0x6704>
 2f6b5aa:	xorps  %xmm3,%xmm3
 2f6b5ad:	movhps -0x2f6472c(%rip),%xmm3        # 6e88 <__abi_tag+0x6b8c>
 2f6b5b4:	movups %xmm2,0x1be80(%rbx)
 2f6b5bb:	movups %xmm3,0x1be90(%rbx)
 2f6b5c2:	movups %xmm0,0x1bea0(%rbx)
 2f6b5c9:	mov    %rax,0x1beb0(%rbx)
 2f6b5d0:	movups %xmm0,0x1beb8(%rbx)
 2f6b5d7:	movups %xmm0,0x1bec8(%rbx)
 2f6b5de:	movq   $0x0,0x1bed8(%rbx)
 2f6b5e9:	movsd  -0x2f647d9(%rip),%xmm2        # 6e18 <__abi_tag+0x6b1c>
 2f6b5f1:	movups %xmm2,0x1bee0(%rbx)
 2f6b5f8:	movaps -0x2f64a8f(%rip),%xmm2        # 6b70 <__abi_tag+0x6874>
 2f6b5ff:	movups %xmm2,0x1bef0(%rbx)
 2f6b606:	movaps -0x2f64f6d(%rip),%xmm2        # 66a0 <__abi_tag+0x63a4>
 2f6b60d:	movups %xmm2,0x1bf00(%rbx)
 2f6b614:	movaps -0x2f6495b(%rip),%xmm2        # 6cc0 <__abi_tag+0x69c4>
 2f6b61b:	movups %xmm2,0x1bf10(%rbx)
 2f6b622:	movups %xmm1,0x1bf20(%rbx)
 2f6b629:	movups %xmm1,0x1bf30(%rbx)
 2f6b630:	movups %xmm1,0x1bf40(%rbx)
 2f6b637:	movups %xmm1,0x1bf50(%rbx)
 2f6b63e:	movups %xmm1,0x1bf60(%rbx)
 2f6b645:	movups %xmm1,0x1bf70(%rbx)
 2f6b64c:	movups %xmm1,0x1bf80(%rbx)
 2f6b653:	movups %xmm1,0x1bf90(%rbx)
 2f6b65a:	movups %xmm0,0x1bfa0(%rbx)
 2f6b661:	movabs $0x3ff0000000000000,%rax
 2f6b66b:	mov    %rax,0x1bfb0(%rbx)
 2f6b672:	movl   $0x0,0x1bfb8(%rbx)
 2f6b67c:	mov    %rbx,%rax
 2f6b67f:	add    $0x1cae8,%rsp
 2f6b686:	pop    %rbx
 2f6b687:	pop    %r14
 2f6b689:	ret
 2f6b68a:	mov    $0x8,%edi
 2f6b68f:	mov    $0x1bfc0,%esi
 2f6b694:	call   *0x4fbf6(%rip)        # 2fbb290 <_DYNAMIC+0x278>
 2f6b69a:	mov    $0x8,%edi
 2f6b69f:	mov    $0x2000,%esi
 2f6b6a4:	call   *0x4fbf6(%rip)        # 2fbb2a0 <_DYNAMIC+0x288>
