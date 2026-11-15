
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b060 <<standard_flanger::synth::Synthesizer>::new>:
 2f6b060:	push   %rbp
 2f6b061:	mov    %rsp,%rbp
 2f6b064:	push   %r14
 2f6b066:	push   %rbx
 2f6b067:	and    $0xffffffffffffffc0,%rsp
 2f6b06b:	sub    $0x40,%rsp
 2f6b06f:	movq   $0x0,(%rsp)
 2f6b077:	mov    %rsp,%r11
 2f6b07a:	sub    $0x1c000,%r11
 2f6b081:	sub    $0x1000,%rsp
 2f6b088:	movq   $0x0,(%rsp)
 2f6b090:	cmp    %r11,%rsp
 2f6b093:	jne    2f6b081 <<standard_flanger::synth::Synthesizer>::new+0x21>
 2f6b095:	sub    $0xb00,%rsp
 2f6b09c:	lea    0x18(%rsp),%rbx
 2f6b0a1:	mov    %rbx,%rdi
 2f6b0a4:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0a9:	lea    0xe00(%rsp),%rdi
 2f6b0b1:	mov    0x50238(%rip),%r14        # 2fbb2f0 <memcpy@GLIBC_2.14>
 2f6b0b8:	mov    $0xde8,%edx
 2f6b0bd:	mov    %rbx,%rsi
 2f6b0c0:	call   *%r14
 2f6b0c3:	mov    %rbx,%rdi
 2f6b0c6:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0cb:	lea    0x1be8(%rsp),%rdi
 2f6b0d3:	mov    $0xde8,%edx
 2f6b0d8:	mov    %rbx,%rsi
 2f6b0db:	call   *%r14
 2f6b0de:	mov    %rbx,%rdi
 2f6b0e1:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0e6:	lea    0x29d0(%rsp),%rdi
 2f6b0ee:	mov    $0xde8,%edx
 2f6b0f3:	mov    %rbx,%rsi
 2f6b0f6:	call   *%r14
 2f6b0f9:	mov    %rbx,%rdi
 2f6b0fc:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b101:	lea    0x37b8(%rsp),%rdi
 2f6b109:	mov    $0xde8,%edx
 2f6b10e:	mov    %rbx,%rsi
 2f6b111:	call   *%r14
 2f6b114:	mov    %rbx,%rdi
 2f6b117:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b11c:	lea    0x45a0(%rsp),%rdi
 2f6b124:	mov    $0xde8,%edx
 2f6b129:	mov    %rbx,%rsi
 2f6b12c:	call   *%r14
 2f6b12f:	mov    %rbx,%rdi
 2f6b132:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b137:	lea    0x5388(%rsp),%rdi
 2f6b13f:	mov    $0xde8,%edx
 2f6b144:	mov    %rbx,%rsi
 2f6b147:	call   *%r14
 2f6b14a:	mov    %rbx,%rdi
 2f6b14d:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b152:	lea    0x6170(%rsp),%rdi
 2f6b15a:	mov    $0xde8,%edx
 2f6b15f:	mov    %rbx,%rsi
 2f6b162:	call   *%r14
 2f6b165:	mov    %rbx,%rdi
 2f6b168:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b16d:	lea    0x6f58(%rsp),%rdi
 2f6b175:	mov    $0xde8,%edx
 2f6b17a:	mov    %rbx,%rsi
 2f6b17d:	call   *%r14
 2f6b180:	mov    %rbx,%rdi
 2f6b183:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b188:	lea    0x7d40(%rsp),%rdi
 2f6b190:	mov    $0xde8,%edx
 2f6b195:	mov    %rbx,%rsi
 2f6b198:	call   *%r14
 2f6b19b:	mov    %rbx,%rdi
 2f6b19e:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1a3:	lea    0x8b28(%rsp),%rdi
 2f6b1ab:	mov    $0xde8,%edx
 2f6b1b0:	mov    %rbx,%rsi
 2f6b1b3:	call   *%r14
 2f6b1b6:	mov    %rbx,%rdi
 2f6b1b9:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1be:	lea    0x9910(%rsp),%rdi
 2f6b1c6:	mov    $0xde8,%edx
 2f6b1cb:	mov    %rbx,%rsi
 2f6b1ce:	call   *%r14
 2f6b1d1:	mov    %rbx,%rdi
 2f6b1d4:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1d9:	lea    0xa6f8(%rsp),%rdi
 2f6b1e1:	mov    $0xde8,%edx
 2f6b1e6:	mov    %rbx,%rsi
 2f6b1e9:	call   *%r14
 2f6b1ec:	mov    %rbx,%rdi
 2f6b1ef:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1f4:	lea    0xb4e0(%rsp),%rdi
 2f6b1fc:	mov    $0xde8,%edx
 2f6b201:	mov    %rbx,%rsi
 2f6b204:	call   *%r14
 2f6b207:	mov    %rbx,%rdi
 2f6b20a:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b20f:	lea    0xc2c8(%rsp),%rdi
 2f6b217:	mov    $0xde8,%edx
 2f6b21c:	mov    %rbx,%rsi
 2f6b21f:	call   *%r14
 2f6b222:	mov    %rbx,%rdi
 2f6b225:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b22a:	lea    0xd0b0(%rsp),%rdi
 2f6b232:	mov    $0xde8,%edx
 2f6b237:	mov    %rbx,%rsi
 2f6b23a:	call   *%r14
 2f6b23d:	mov    %rbx,%rdi
 2f6b240:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b245:	lea    0xde98(%rsp),%rdi
 2f6b24d:	mov    $0xde8,%edx
 2f6b252:	mov    %rbx,%rsi
 2f6b255:	call   *%r14
 2f6b258:	mov    %rbx,%rdi
 2f6b25b:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b260:	lea    0xec80(%rsp),%rdi
 2f6b268:	mov    $0xde8,%edx
 2f6b26d:	mov    %rbx,%rsi
 2f6b270:	call   *%r14
 2f6b273:	mov    %rbx,%rdi
 2f6b276:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b27b:	lea    0xfa68(%rsp),%rdi
 2f6b283:	mov    $0xde8,%edx
 2f6b288:	mov    %rbx,%rsi
 2f6b28b:	call   *%r14
 2f6b28e:	mov    %rbx,%rdi
 2f6b291:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b296:	lea    0x10850(%rsp),%rdi
 2f6b29e:	mov    $0xde8,%edx
 2f6b2a3:	mov    %rbx,%rsi
 2f6b2a6:	call   *%r14
 2f6b2a9:	mov    %rbx,%rdi
 2f6b2ac:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2b1:	lea    0x11638(%rsp),%rdi
 2f6b2b9:	mov    $0xde8,%edx
 2f6b2be:	mov    %rbx,%rsi
 2f6b2c1:	call   *%r14
 2f6b2c4:	mov    %rbx,%rdi
 2f6b2c7:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2cc:	lea    0x12420(%rsp),%rdi
 2f6b2d4:	mov    $0xde8,%edx
 2f6b2d9:	mov    %rbx,%rsi
 2f6b2dc:	call   *%r14
 2f6b2df:	mov    %rbx,%rdi
 2f6b2e2:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2e7:	lea    0x13208(%rsp),%rdi
 2f6b2ef:	mov    $0xde8,%edx
 2f6b2f4:	mov    %rbx,%rsi
 2f6b2f7:	call   *%r14
 2f6b2fa:	mov    %rbx,%rdi
 2f6b2fd:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b302:	lea    0x13ff0(%rsp),%rdi
 2f6b30a:	mov    $0xde8,%edx
 2f6b30f:	mov    %rbx,%rsi
 2f6b312:	call   *%r14
 2f6b315:	mov    %rbx,%rdi
 2f6b318:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b31d:	lea    0x14dd8(%rsp),%rdi
 2f6b325:	mov    $0xde8,%edx
 2f6b32a:	mov    %rbx,%rsi
 2f6b32d:	call   *%r14
 2f6b330:	mov    %rbx,%rdi
 2f6b333:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b338:	lea    0x15bc0(%rsp),%rdi
 2f6b340:	mov    $0xde8,%edx
 2f6b345:	mov    %rbx,%rsi
 2f6b348:	call   *%r14
 2f6b34b:	mov    %rbx,%rdi
 2f6b34e:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b353:	lea    0x169a8(%rsp),%rdi
 2f6b35b:	mov    $0xde8,%edx
 2f6b360:	mov    %rbx,%rsi
 2f6b363:	call   *%r14
 2f6b366:	mov    %rbx,%rdi
 2f6b369:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b36e:	lea    0x17790(%rsp),%rdi
 2f6b376:	mov    $0xde8,%edx
 2f6b37b:	mov    %rbx,%rsi
 2f6b37e:	call   *%r14
 2f6b381:	mov    %rbx,%rdi
 2f6b384:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b389:	lea    0x18578(%rsp),%rdi
 2f6b391:	mov    $0xde8,%edx
 2f6b396:	mov    %rbx,%rsi
 2f6b399:	call   *%r14
 2f6b39c:	mov    %rbx,%rdi
 2f6b39f:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3a4:	lea    0x19360(%rsp),%rdi
 2f6b3ac:	mov    $0xde8,%edx
 2f6b3b1:	mov    %rbx,%rsi
 2f6b3b4:	call   *%r14
 2f6b3b7:	mov    %rbx,%rdi
 2f6b3ba:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3bf:	lea    0x1a148(%rsp),%rdi
 2f6b3c7:	mov    $0xde8,%edx
 2f6b3cc:	mov    %rbx,%rsi
 2f6b3cf:	call   *%r14
 2f6b3d2:	mov    %rbx,%rdi
 2f6b3d5:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3da:	lea    0x1af30(%rsp),%rdi
 2f6b3e2:	mov    $0xde8,%edx
 2f6b3e7:	mov    %rbx,%rsi
 2f6b3ea:	call   *%r14
 2f6b3ed:	mov    %rbx,%rdi
 2f6b3f0:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3f5:	lea    0x1bd18(%rsp),%rdi
 2f6b3fd:	mov    $0xde8,%edx
 2f6b402:	mov    %rbx,%rsi
 2f6b405:	call   *%r14
 2f6b408:	call   *0x4fed2(%rip)        # 2fbb2e0 <_DYNAMIC+0x248>
 2f6b40e:	mov    $0x2000,%edi
 2f6b413:	mov    $0x8,%esi
 2f6b418:	call   *0x4ff3a(%rip)        # 2fbb358 <_DYNAMIC+0x2c0>
 2f6b41e:	test   %rax,%rax
 2f6b421:	je     2f6b712 <<standard_flanger::synth::Synthesizer>::new+0x6b2>
 2f6b427:	mov    %rax,%rbx
 2f6b42a:	xorps  %xmm0,%xmm0
 2f6b42d:	movups %xmm0,0x1c(%rsp)
 2f6b432:	call   *0x4fea8(%rip)        # 2fbb2e0 <_DYNAMIC+0x248>
 2f6b438:	mov    $0x1bfc0,%edi
 2f6b43d:	mov    $0x40,%esi
 2f6b442:	call   *0x4fea0(%rip)        # 2fbb2e8 <_DYNAMIC+0x250>
 2f6b448:	test   %rax,%rax
 2f6b44b:	je     2f6b702 <<standard_flanger::synth::Synthesizer>::new+0x6a2>
 2f6b451:	lea    0xe00(%rsp),%rsi
 2f6b459:	mov    $0x1bd00,%edx
 2f6b45e:	mov    %rax,%rdi
 2f6b461:	mov    %rax,%r14
 2f6b464:	call   *0x4fe86(%rip)        # 2fbb2f0 <memcpy@GLIBC_2.14>
 2f6b46a:	movq   $0x0,0x1bd00(%r14)
 2f6b475:	movq   $0x1,0x1bd08(%r14)
 2f6b480:	movq   $0x0,0x1bd10(%r14)
 2f6b48b:	movsd  -0x2f647ab(%rip),%xmm0        # 6ce8 <__abi_tag+0x69ec>
 2f6b493:	movups %xmm0,0x1bd18(%r14)
 2f6b49b:	movsd  -0x2f64753(%rip),%xmm0        # 6d50 <__abi_tag+0x6a54>
 2f6b4a3:	movups %xmm0,0x1bd28(%r14)
 2f6b4ab:	movaps -0x2f64e22(%rip),%xmm0        # 6690 <__abi_tag+0x6394>
 2f6b4b2:	movups %xmm0,0x1bd38(%r14)
 2f6b4ba:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b4c4:	mov    %rax,0x1bd48(%r14)
 2f6b4cb:	xorps  %xmm2,%xmm2
 2f6b4ce:	movaps %xmm2,0x1bd50(%r14)
 2f6b4d6:	movq   $0x0,0x1bd60(%r14)
 2f6b4e1:	movaps -0x2f64ba8(%rip),%xmm0        # 6940 <__abi_tag+0x6644>
 2f6b4e8:	movups %xmm0,0x1bd68(%r14)
 2f6b4f0:	movsd  -0x2f64520(%rip),%xmm0        # 6fd8 <__abi_tag+0x6cdc>
 2f6b4f8:	movups %xmm0,0x1bd78(%r14)
 2f6b500:	movaps -0x2f64b17(%rip),%xmm0        # 69f0 <__abi_tag+0x66f4>
 2f6b507:	xorps  %xmm1,%xmm1
 2f6b50a:	movhps -0x2f64649(%rip),%xmm1        # 6ec8 <__abi_tag+0x6bcc>
 2f6b511:	movups %xmm0,0x1bd88(%r14)
 2f6b519:	movups %xmm1,0x1bd98(%r14)
 2f6b521:	movaps -0x2f64f48(%rip),%xmm0        # 65e0 <__abi_tag+0x62e4>
 2f6b528:	movups %xmm0,0x1bda8(%r14)
 2f6b530:	movsd  -0x2f646b0(%rip),%xmm0        # 6e88 <__abi_tag+0x6b8c>
 2f6b538:	movups %xmm0,0x1bdb8(%r14)
 2f6b540:	movaps -0x2f64b47(%rip),%xmm0        # 6a00 <__abi_tag+0x6704>
 2f6b547:	movups %xmm0,0x1bdc8(%r14)
 2f6b54f:	xorps  %xmm0,%xmm0
 2f6b552:	movhps -0x2f646d1(%rip),%xmm0        # 6e88 <__abi_tag+0x6b8c>
 2f6b559:	movups %xmm0,0x1bdd8(%r14)
 2f6b561:	movups %xmm2,0x1bde8(%r14)
 2f6b569:	movabs $0x3fe0000000000000,%rax
 2f6b573:	mov    %rax,0x1bdf8(%r14)
 2f6b57a:	movaps %xmm2,0x1be10(%r14)
 2f6b582:	movaps %xmm2,0x1be00(%r14)
 2f6b58a:	movq   $0x0,0x1be20(%r14)
 2f6b595:	movsd  -0x2f64785(%rip),%xmm0        # 6e18 <__abi_tag+0x6b1c>
 2f6b59d:	movups %xmm0,0x1be28(%r14)
 2f6b5a5:	movaps -0x2f64a3c(%rip),%xmm0        # 6b70 <__abi_tag+0x6874>
 2f6b5ac:	movups %xmm0,0x1be38(%r14)
 2f6b5b4:	movaps -0x2f64f1b(%rip),%xmm0        # 66a0 <__abi_tag+0x63a4>
 2f6b5bb:	movups %xmm0,0x1be48(%r14)
 2f6b5c3:	movaps -0x2f6490a(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b5ca:	movups %xmm0,0x1be58(%r14)
 2f6b5d2:	movaps -0x2f64ab9(%rip),%xmm0        # 6b20 <__abi_tag+0x6824>
 2f6b5d9:	movups %xmm0,0x1be68(%r14)
 2f6b5e1:	movups %xmm0,0x1be78(%r14)
 2f6b5e9:	movups %xmm0,0x1be88(%r14)
 2f6b5f1:	movups %xmm0,0x1be98(%r14)
 2f6b5f9:	movups %xmm0,0x1bea8(%r14)
 2f6b601:	movups %xmm0,0x1beb8(%r14)
 2f6b609:	movups %xmm0,0x1bec8(%r14)
 2f6b611:	movups %xmm0,0x1bed8(%r14)
 2f6b619:	movl   $0x0,0x1bee8(%r14)
 2f6b624:	movups 0x18(%rsp),%xmm1
 2f6b629:	movups %xmm1,0x1beec(%r14)
 2f6b631:	mov    0x28(%rsp),%ecx
 2f6b635:	mov    %ecx,0x1befc(%r14)
 2f6b63c:	movaps %xmm0,0x1bf00(%r14)
 2f6b644:	movabs $0x3ff0000000000000,%rcx
 2f6b64e:	mov    %rcx,0x1bf10(%r14)
 2f6b655:	movb   $0x0,0x1bf18(%r14)
 2f6b65d:	movq   $0x200,0x1bf20(%r14)
 2f6b668:	mov    %rbx,0x1bf28(%r14)
 2f6b66f:	movq   $0x200,0x1bf30(%r14)
 2f6b67a:	movaps -0x2f65011(%rip),%xmm0        # 6670 <__abi_tag+0x6374>
 2f6b681:	movups %xmm0,0x1bf38(%r14)
 2f6b689:	movaps -0x2f64ae0(%rip),%xmm0        # 6bb0 <__abi_tag+0x68b4>
 2f6b690:	movups %xmm0,0x1bf48(%r14)
 2f6b698:	mov    %rax,0x1bf58(%r14)
 2f6b69f:	movb   $0x0,0x1bf60(%r14)
 2f6b6a7:	movups %xmm2,0x1bf68(%r14)
 2f6b6af:	movaps -0x2f64a66(%rip),%xmm0        # 6c50 <__abi_tag+0x6954>
 2f6b6b6:	movups %xmm0,0x1bf78(%r14)
 2f6b6be:	movaps -0x2f64c65(%rip),%xmm0        # 6a60 <__abi_tag+0x6764>
 2f6b6c5:	movups %xmm0,0x1bf88(%r14)
 2f6b6cd:	movq   $0x0,0x1bf98(%r14)
 2f6b6d8:	movaps -0x2f64bef(%rip),%xmm0        # 6af0 <__abi_tag+0x67f4>
 2f6b6df:	movaps %xmm0,0x1bfa0(%r14)
 2f6b6e7:	movaps -0x2f64e1e(%rip),%xmm0        # 68d0 <__abi_tag+0x65d4>
 2f6b6ee:	movaps %xmm0,0x1bfb0(%r14)
 2f6b6f6:	mov    %r14,%rax
 2f6b6f9:	lea    -0x10(%rbp),%rsp
 2f6b6fd:	pop    %rbx
 2f6b6fe:	pop    %r14
 2f6b700:	pop    %rbp
 2f6b701:	ret
 2f6b702:	mov    $0x40,%edi
 2f6b707:	mov    $0x1bfc0,%esi
 2f6b70c:	call   *0x4fbfe(%rip)        # 2fbb310 <_DYNAMIC+0x278>
 2f6b712:	mov    $0x8,%edi
 2f6b717:	mov    $0x2000,%esi
 2f6b71c:	call   *0x4fbfe(%rip)        # 2fbb320 <_DYNAMIC+0x288>
