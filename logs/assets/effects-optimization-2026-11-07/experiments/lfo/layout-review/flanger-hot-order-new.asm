
@EXPERIMENT_ROOT@/experiments/layout/hot-order/flanger/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6b060 <<standard_flanger::synth::Synthesizer>::new>:
 2f6b060:	push   %r14
 2f6b062:	push   %rbx
 2f6b063:	mov    %rsp,%r11
 2f6b066:	sub    $0x1c000,%r11
 2f6b06d:	sub    $0x1000,%rsp
 2f6b074:	movq   $0x0,(%rsp)
 2f6b07c:	cmp    %r11,%rsp
 2f6b07f:	jne    2f6b06d <<standard_flanger::synth::Synthesizer>::new+0xd>
 2f6b081:	sub    $0xae8,%rsp
 2f6b088:	mov    %rsp,%rbx
 2f6b08b:	mov    %rbx,%rdi
 2f6b08e:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b093:	lea    0xde8(%rsp),%rdi
 2f6b09b:	mov    0x5022e(%rip),%r14        # 2fbb2d0 <memcpy@GLIBC_2.14>
 2f6b0a2:	mov    $0xde8,%edx
 2f6b0a7:	mov    %rbx,%rsi
 2f6b0aa:	call   *%r14
 2f6b0ad:	mov    %rbx,%rdi
 2f6b0b0:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0b5:	lea    0x1bd0(%rsp),%rdi
 2f6b0bd:	mov    $0xde8,%edx
 2f6b0c2:	mov    %rbx,%rsi
 2f6b0c5:	call   *%r14
 2f6b0c8:	mov    %rbx,%rdi
 2f6b0cb:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0d0:	lea    0x29b8(%rsp),%rdi
 2f6b0d8:	mov    $0xde8,%edx
 2f6b0dd:	mov    %rbx,%rsi
 2f6b0e0:	call   *%r14
 2f6b0e3:	mov    %rbx,%rdi
 2f6b0e6:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b0eb:	lea    0x37a0(%rsp),%rdi
 2f6b0f3:	mov    $0xde8,%edx
 2f6b0f8:	mov    %rbx,%rsi
 2f6b0fb:	call   *%r14
 2f6b0fe:	mov    %rbx,%rdi
 2f6b101:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b106:	lea    0x4588(%rsp),%rdi
 2f6b10e:	mov    $0xde8,%edx
 2f6b113:	mov    %rbx,%rsi
 2f6b116:	call   *%r14
 2f6b119:	mov    %rbx,%rdi
 2f6b11c:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b121:	lea    0x5370(%rsp),%rdi
 2f6b129:	mov    $0xde8,%edx
 2f6b12e:	mov    %rbx,%rsi
 2f6b131:	call   *%r14
 2f6b134:	mov    %rbx,%rdi
 2f6b137:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b13c:	lea    0x6158(%rsp),%rdi
 2f6b144:	mov    $0xde8,%edx
 2f6b149:	mov    %rbx,%rsi
 2f6b14c:	call   *%r14
 2f6b14f:	mov    %rbx,%rdi
 2f6b152:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b157:	lea    0x6f40(%rsp),%rdi
 2f6b15f:	mov    $0xde8,%edx
 2f6b164:	mov    %rbx,%rsi
 2f6b167:	call   *%r14
 2f6b16a:	mov    %rbx,%rdi
 2f6b16d:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b172:	lea    0x7d28(%rsp),%rdi
 2f6b17a:	mov    $0xde8,%edx
 2f6b17f:	mov    %rbx,%rsi
 2f6b182:	call   *%r14
 2f6b185:	mov    %rbx,%rdi
 2f6b188:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b18d:	lea    0x8b10(%rsp),%rdi
 2f6b195:	mov    $0xde8,%edx
 2f6b19a:	mov    %rbx,%rsi
 2f6b19d:	call   *%r14
 2f6b1a0:	mov    %rbx,%rdi
 2f6b1a3:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1a8:	lea    0x98f8(%rsp),%rdi
 2f6b1b0:	mov    $0xde8,%edx
 2f6b1b5:	mov    %rbx,%rsi
 2f6b1b8:	call   *%r14
 2f6b1bb:	mov    %rbx,%rdi
 2f6b1be:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1c3:	lea    0xa6e0(%rsp),%rdi
 2f6b1cb:	mov    $0xde8,%edx
 2f6b1d0:	mov    %rbx,%rsi
 2f6b1d3:	call   *%r14
 2f6b1d6:	mov    %rbx,%rdi
 2f6b1d9:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1de:	lea    0xb4c8(%rsp),%rdi
 2f6b1e6:	mov    $0xde8,%edx
 2f6b1eb:	mov    %rbx,%rsi
 2f6b1ee:	call   *%r14
 2f6b1f1:	mov    %rbx,%rdi
 2f6b1f4:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b1f9:	lea    0xc2b0(%rsp),%rdi
 2f6b201:	mov    $0xde8,%edx
 2f6b206:	mov    %rbx,%rsi
 2f6b209:	call   *%r14
 2f6b20c:	mov    %rbx,%rdi
 2f6b20f:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b214:	lea    0xd098(%rsp),%rdi
 2f6b21c:	mov    $0xde8,%edx
 2f6b221:	mov    %rbx,%rsi
 2f6b224:	call   *%r14
 2f6b227:	mov    %rbx,%rdi
 2f6b22a:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b22f:	lea    0xde80(%rsp),%rdi
 2f6b237:	mov    $0xde8,%edx
 2f6b23c:	mov    %rbx,%rsi
 2f6b23f:	call   *%r14
 2f6b242:	mov    %rbx,%rdi
 2f6b245:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b24a:	lea    0xec68(%rsp),%rdi
 2f6b252:	mov    $0xde8,%edx
 2f6b257:	mov    %rbx,%rsi
 2f6b25a:	call   *%r14
 2f6b25d:	mov    %rbx,%rdi
 2f6b260:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b265:	lea    0xfa50(%rsp),%rdi
 2f6b26d:	mov    $0xde8,%edx
 2f6b272:	mov    %rbx,%rsi
 2f6b275:	call   *%r14
 2f6b278:	mov    %rbx,%rdi
 2f6b27b:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b280:	lea    0x10838(%rsp),%rdi
 2f6b288:	mov    $0xde8,%edx
 2f6b28d:	mov    %rbx,%rsi
 2f6b290:	call   *%r14
 2f6b293:	mov    %rbx,%rdi
 2f6b296:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b29b:	lea    0x11620(%rsp),%rdi
 2f6b2a3:	mov    $0xde8,%edx
 2f6b2a8:	mov    %rbx,%rsi
 2f6b2ab:	call   *%r14
 2f6b2ae:	mov    %rbx,%rdi
 2f6b2b1:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2b6:	lea    0x12408(%rsp),%rdi
 2f6b2be:	mov    $0xde8,%edx
 2f6b2c3:	mov    %rbx,%rsi
 2f6b2c6:	call   *%r14
 2f6b2c9:	mov    %rbx,%rdi
 2f6b2cc:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2d1:	lea    0x131f0(%rsp),%rdi
 2f6b2d9:	mov    $0xde8,%edx
 2f6b2de:	mov    %rbx,%rsi
 2f6b2e1:	call   *%r14
 2f6b2e4:	mov    %rbx,%rdi
 2f6b2e7:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b2ec:	lea    0x13fd8(%rsp),%rdi
 2f6b2f4:	mov    $0xde8,%edx
 2f6b2f9:	mov    %rbx,%rsi
 2f6b2fc:	call   *%r14
 2f6b2ff:	mov    %rbx,%rdi
 2f6b302:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b307:	lea    0x14dc0(%rsp),%rdi
 2f6b30f:	mov    $0xde8,%edx
 2f6b314:	mov    %rbx,%rsi
 2f6b317:	call   *%r14
 2f6b31a:	mov    %rbx,%rdi
 2f6b31d:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b322:	lea    0x15ba8(%rsp),%rdi
 2f6b32a:	mov    $0xde8,%edx
 2f6b32f:	mov    %rbx,%rsi
 2f6b332:	call   *%r14
 2f6b335:	mov    %rbx,%rdi
 2f6b338:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b33d:	lea    0x16990(%rsp),%rdi
 2f6b345:	mov    $0xde8,%edx
 2f6b34a:	mov    %rbx,%rsi
 2f6b34d:	call   *%r14
 2f6b350:	mov    %rbx,%rdi
 2f6b353:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b358:	lea    0x17778(%rsp),%rdi
 2f6b360:	mov    $0xde8,%edx
 2f6b365:	mov    %rbx,%rsi
 2f6b368:	call   *%r14
 2f6b36b:	mov    %rbx,%rdi
 2f6b36e:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b373:	lea    0x18560(%rsp),%rdi
 2f6b37b:	mov    $0xde8,%edx
 2f6b380:	mov    %rbx,%rsi
 2f6b383:	call   *%r14
 2f6b386:	mov    %rbx,%rdi
 2f6b389:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b38e:	lea    0x19348(%rsp),%rdi
 2f6b396:	mov    $0xde8,%edx
 2f6b39b:	mov    %rbx,%rsi
 2f6b39e:	call   *%r14
 2f6b3a1:	mov    %rbx,%rdi
 2f6b3a4:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3a9:	lea    0x1a130(%rsp),%rdi
 2f6b3b1:	mov    $0xde8,%edx
 2f6b3b6:	mov    %rbx,%rsi
 2f6b3b9:	call   *%r14
 2f6b3bc:	mov    %rbx,%rdi
 2f6b3bf:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3c4:	lea    0x1af18(%rsp),%rdi
 2f6b3cc:	mov    $0xde8,%edx
 2f6b3d1:	mov    %rbx,%rsi
 2f6b3d4:	call   *%r14
 2f6b3d7:	mov    %rbx,%rdi
 2f6b3da:	call   2f65d30 <<standard_flanger::voice::Voice>::new>
 2f6b3df:	lea    0x1bd00(%rsp),%rdi
 2f6b3e7:	mov    $0xde8,%edx
 2f6b3ec:	mov    %rbx,%rsi
 2f6b3ef:	call   *%r14
 2f6b3f2:	call   *0x4fec8(%rip)        # 2fbb2c0 <_DYNAMIC+0x248>
 2f6b3f8:	mov    $0x2000,%edi
 2f6b3fd:	mov    $0x8,%esi
 2f6b402:	call   *0x4ff30(%rip)        # 2fbb338 <_DYNAMIC+0x2c0>
 2f6b408:	test   %rax,%rax
 2f6b40b:	je     2f6b6fd <<standard_flanger::synth::Synthesizer>::new+0x69d>
 2f6b411:	mov    %rax,%rbx
 2f6b414:	xorps  %xmm0,%xmm0
 2f6b417:	movups %xmm0,0x4(%rsp)
 2f6b41c:	call   *0x4fe9e(%rip)        # 2fbb2c0 <_DYNAMIC+0x248>
 2f6b422:	mov    $0x1bfc0,%edi
 2f6b427:	mov    $0x8,%esi
 2f6b42c:	call   *0x4fe96(%rip)        # 2fbb2c8 <_DYNAMIC+0x250>
 2f6b432:	test   %rax,%rax
 2f6b435:	je     2f6b6ed <<standard_flanger::synth::Synthesizer>::new+0x68d>
 2f6b43b:	lea    0xde8(%rsp),%rsi
 2f6b443:	mov    $0x1bd00,%edx
 2f6b448:	mov    %rax,%rdi
 2f6b44b:	mov    %rax,%r14
 2f6b44e:	call   *0x4fe7c(%rip)        # 2fbb2d0 <memcpy@GLIBC_2.14>
 2f6b454:	movq   $0x0,0x1bd00(%r14)
 2f6b45f:	movq   $0x1,0x1bd08(%r14)
 2f6b46a:	movq   $0x0,0x1bd10(%r14)
 2f6b475:	movsd  -0x2f64795(%rip),%xmm0        # 6ce8 <__abi_tag+0x69ec>
 2f6b47d:	movups %xmm0,0x1bd18(%r14)
 2f6b485:	movsd  -0x2f6473d(%rip),%xmm0        # 6d50 <__abi_tag+0x6a54>
 2f6b48d:	movups %xmm0,0x1bd28(%r14)
 2f6b495:	movaps -0x2f64e0c(%rip),%xmm0        # 6690 <__abi_tag+0x6394>
 2f6b49c:	movups %xmm0,0x1bd38(%r14)
 2f6b4a4:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b4ae:	mov    %rax,0x1bd48(%r14)
 2f6b4b5:	xorps  %xmm2,%xmm2
 2f6b4b8:	movups %xmm2,0x1bd50(%r14)
 2f6b4c0:	movq   $0x0,0x1bd60(%r14)
 2f6b4cb:	movaps -0x2f64b92(%rip),%xmm0        # 6940 <__abi_tag+0x6644>
 2f6b4d2:	movups %xmm0,0x1bd68(%r14)
 2f6b4da:	movsd  -0x2f6450a(%rip),%xmm0        # 6fd8 <__abi_tag+0x6cdc>
 2f6b4e2:	movups %xmm0,0x1bd78(%r14)
 2f6b4ea:	movaps -0x2f64b01(%rip),%xmm0        # 69f0 <__abi_tag+0x66f4>
 2f6b4f1:	xorps  %xmm1,%xmm1
 2f6b4f4:	movhps -0x2f64633(%rip),%xmm1        # 6ec8 <__abi_tag+0x6bcc>
 2f6b4fb:	movups %xmm0,0x1bd88(%r14)
 2f6b503:	movups %xmm1,0x1bd98(%r14)
 2f6b50b:	movaps -0x2f64f32(%rip),%xmm0        # 65e0 <__abi_tag+0x62e4>
 2f6b512:	movups %xmm0,0x1bda8(%r14)
 2f6b51a:	movsd  -0x2f6469a(%rip),%xmm0        # 6e88 <__abi_tag+0x6b8c>
 2f6b522:	movups %xmm0,0x1bdb8(%r14)
 2f6b52a:	movaps -0x2f64b31(%rip),%xmm0        # 6a00 <__abi_tag+0x6704>
 2f6b531:	movups %xmm0,0x1bdc8(%r14)
 2f6b539:	xorps  %xmm0,%xmm0
 2f6b53c:	movhps -0x2f646bb(%rip),%xmm0        # 6e88 <__abi_tag+0x6b8c>
 2f6b543:	movups %xmm0,0x1bdd8(%r14)
 2f6b54b:	movups %xmm2,0x1bde8(%r14)
 2f6b553:	movabs $0x3fe0000000000000,%rax
 2f6b55d:	mov    %rax,0x1bdf8(%r14)
 2f6b564:	movups %xmm2,0x1be10(%r14)
 2f6b56c:	movups %xmm2,0x1be00(%r14)
 2f6b574:	movq   $0x0,0x1be20(%r14)
 2f6b57f:	movsd  -0x2f6476f(%rip),%xmm0        # 6e18 <__abi_tag+0x6b1c>
 2f6b587:	movups %xmm0,0x1be28(%r14)
 2f6b58f:	movaps -0x2f64a26(%rip),%xmm0        # 6b70 <__abi_tag+0x6874>
 2f6b596:	movups %xmm0,0x1be38(%r14)
 2f6b59e:	movaps -0x2f64f05(%rip),%xmm0        # 66a0 <__abi_tag+0x63a4>
 2f6b5a5:	movups %xmm0,0x1be48(%r14)
 2f6b5ad:	movaps -0x2f648f4(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b5b4:	movups %xmm0,0x1be58(%r14)
 2f6b5bc:	movaps -0x2f64aa3(%rip),%xmm0        # 6b20 <__abi_tag+0x6824>
 2f6b5c3:	movups %xmm0,0x1be68(%r14)
 2f6b5cb:	movups %xmm0,0x1be78(%r14)
 2f6b5d3:	movups %xmm0,0x1be88(%r14)
 2f6b5db:	movups %xmm0,0x1be98(%r14)
 2f6b5e3:	movups %xmm0,0x1bea8(%r14)
 2f6b5eb:	movups %xmm0,0x1beb8(%r14)
 2f6b5f3:	movups %xmm0,0x1bec8(%r14)
 2f6b5fb:	movups %xmm0,0x1bed8(%r14)
 2f6b603:	movl   $0x0,0x1bee8(%r14)
 2f6b60e:	movups (%rsp),%xmm1
 2f6b612:	movups %xmm1,0x1beec(%r14)
 2f6b61a:	mov    0x10(%rsp),%ecx
 2f6b61e:	mov    %ecx,0x1befc(%r14)
 2f6b625:	movups %xmm0,0x1bf00(%r14)
 2f6b62d:	movabs $0x3ff0000000000000,%rcx
 2f6b637:	mov    %rcx,0x1bf10(%r14)
 2f6b63e:	movb   $0x0,0x1bf18(%r14)
 2f6b646:	movq   $0x200,0x1bf20(%r14)
 2f6b651:	mov    %rbx,0x1bf28(%r14)
 2f6b658:	movq   $0x200,0x1bf30(%r14)
 2f6b663:	movaps -0x2f64ffa(%rip),%xmm0        # 6670 <__abi_tag+0x6374>
 2f6b66a:	movups %xmm0,0x1bf38(%r14)
 2f6b672:	movaps -0x2f64ac9(%rip),%xmm0        # 6bb0 <__abi_tag+0x68b4>
 2f6b679:	movups %xmm0,0x1bf48(%r14)
 2f6b681:	mov    %rax,0x1bf58(%r14)
 2f6b688:	movb   $0x0,0x1bf60(%r14)
 2f6b690:	movups %xmm2,0x1bf68(%r14)
 2f6b698:	movaps -0x2f64a4f(%rip),%xmm0        # 6c50 <__abi_tag+0x6954>
 2f6b69f:	movups %xmm0,0x1bf78(%r14)
 2f6b6a7:	movaps -0x2f64c4e(%rip),%xmm0        # 6a60 <__abi_tag+0x6764>
 2f6b6ae:	movups %xmm0,0x1bf88(%r14)
 2f6b6b6:	movq   $0x0,0x1bf98(%r14)
 2f6b6c1:	movaps -0x2f64bd8(%rip),%xmm0        # 6af0 <__abi_tag+0x67f4>
 2f6b6c8:	movups %xmm0,0x1bfa0(%r14)
 2f6b6d0:	movaps -0x2f64e07(%rip),%xmm0        # 68d0 <__abi_tag+0x65d4>
 2f6b6d7:	movups %xmm0,0x1bfb0(%r14)
 2f6b6df:	mov    %r14,%rax
 2f6b6e2:	add    $0x1cae8,%rsp
 2f6b6e9:	pop    %rbx
 2f6b6ea:	pop    %r14
 2f6b6ec:	ret
 2f6b6ed:	mov    $0x8,%edi
 2f6b6f2:	mov    $0x1bfc0,%esi
 2f6b6f7:	call   *0x4fbf3(%rip)        # 2fbb2f0 <_DYNAMIC+0x278>
 2f6b6fd:	mov    $0x8,%edi
 2f6b702:	mov    $0x2000,%esi
 2f6b707:	call   *0x4fbf3(%rip)        # 2fbb300 <_DYNAMIC+0x288>
