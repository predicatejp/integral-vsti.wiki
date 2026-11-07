
@EXPERIMENT_ROOT@/experiments/layout/align64/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6ad60 <<standard_chorus::synth::Synthesizer>::new>:
 2f6ad60:	push   %rbp
 2f6ad61:	mov    %rsp,%rbp
 2f6ad64:	push   %r14
 2f6ad66:	push   %rbx
 2f6ad67:	and    $0xffffffffffffffc0,%rsp
 2f6ad6b:	sub    $0x40,%rsp
 2f6ad6f:	movq   $0x0,(%rsp)
 2f6ad77:	mov    %rsp,%r11
 2f6ad7a:	sub    $0x1c000,%r11
 2f6ad81:	sub    $0x1000,%rsp
 2f6ad88:	movq   $0x0,(%rsp)
 2f6ad90:	cmp    %r11,%rsp
 2f6ad93:	jne    2f6ad81 <<standard_chorus::synth::Synthesizer>::new+0x21>
 2f6ad95:	sub    $0xb00,%rsp
 2f6ad9c:	lea    0x1bd38(%rsp),%rbx
 2f6ada4:	mov    %rbx,%rdi
 2f6ada7:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6adac:	mov    %rsp,%rdi
 2f6adaf:	mov    0x5041a(%rip),%r14        # 2fbb1d0 <memcpy@GLIBC_2.14>
 2f6adb6:	mov    $0xde8,%edx
 2f6adbb:	mov    %rbx,%rsi
 2f6adbe:	call   *%r14
 2f6adc1:	mov    %rbx,%rdi
 2f6adc4:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6adc9:	lea    0xde8(%rsp),%rdi
 2f6add1:	mov    $0xde8,%edx
 2f6add6:	mov    %rbx,%rsi
 2f6add9:	call   *%r14
 2f6addc:	mov    %rbx,%rdi
 2f6addf:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ade4:	lea    0x1bd0(%rsp),%rdi
 2f6adec:	mov    $0xde8,%edx
 2f6adf1:	mov    %rbx,%rsi
 2f6adf4:	call   *%r14
 2f6adf7:	mov    %rbx,%rdi
 2f6adfa:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6adff:	lea    0x29b8(%rsp),%rdi
 2f6ae07:	mov    $0xde8,%edx
 2f6ae0c:	mov    %rbx,%rsi
 2f6ae0f:	call   *%r14
 2f6ae12:	mov    %rbx,%rdi
 2f6ae15:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae1a:	lea    0x37a0(%rsp),%rdi
 2f6ae22:	mov    $0xde8,%edx
 2f6ae27:	mov    %rbx,%rsi
 2f6ae2a:	call   *%r14
 2f6ae2d:	mov    %rbx,%rdi
 2f6ae30:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae35:	lea    0x4588(%rsp),%rdi
 2f6ae3d:	mov    $0xde8,%edx
 2f6ae42:	mov    %rbx,%rsi
 2f6ae45:	call   *%r14
 2f6ae48:	mov    %rbx,%rdi
 2f6ae4b:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae50:	lea    0x5370(%rsp),%rdi
 2f6ae58:	mov    $0xde8,%edx
 2f6ae5d:	mov    %rbx,%rsi
 2f6ae60:	call   *%r14
 2f6ae63:	mov    %rbx,%rdi
 2f6ae66:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae6b:	lea    0x6158(%rsp),%rdi
 2f6ae73:	mov    $0xde8,%edx
 2f6ae78:	mov    %rbx,%rsi
 2f6ae7b:	call   *%r14
 2f6ae7e:	mov    %rbx,%rdi
 2f6ae81:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae86:	lea    0x6f40(%rsp),%rdi
 2f6ae8e:	mov    $0xde8,%edx
 2f6ae93:	mov    %rbx,%rsi
 2f6ae96:	call   *%r14
 2f6ae99:	mov    %rbx,%rdi
 2f6ae9c:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aea1:	lea    0x7d28(%rsp),%rdi
 2f6aea9:	mov    $0xde8,%edx
 2f6aeae:	mov    %rbx,%rsi
 2f6aeb1:	call   *%r14
 2f6aeb4:	mov    %rbx,%rdi
 2f6aeb7:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aebc:	lea    0x8b10(%rsp),%rdi
 2f6aec4:	mov    $0xde8,%edx
 2f6aec9:	mov    %rbx,%rsi
 2f6aecc:	call   *%r14
 2f6aecf:	mov    %rbx,%rdi
 2f6aed2:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aed7:	lea    0x98f8(%rsp),%rdi
 2f6aedf:	mov    $0xde8,%edx
 2f6aee4:	mov    %rbx,%rsi
 2f6aee7:	call   *%r14
 2f6aeea:	mov    %rbx,%rdi
 2f6aeed:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aef2:	lea    0xa6e0(%rsp),%rdi
 2f6aefa:	mov    $0xde8,%edx
 2f6aeff:	mov    %rbx,%rsi
 2f6af02:	call   *%r14
 2f6af05:	mov    %rbx,%rdi
 2f6af08:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af0d:	lea    0xb4c8(%rsp),%rdi
 2f6af15:	mov    $0xde8,%edx
 2f6af1a:	mov    %rbx,%rsi
 2f6af1d:	call   *%r14
 2f6af20:	mov    %rbx,%rdi
 2f6af23:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af28:	lea    0xc2b0(%rsp),%rdi
 2f6af30:	mov    $0xde8,%edx
 2f6af35:	mov    %rbx,%rsi
 2f6af38:	call   *%r14
 2f6af3b:	mov    %rbx,%rdi
 2f6af3e:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af43:	lea    0xd098(%rsp),%rdi
 2f6af4b:	mov    $0xde8,%edx
 2f6af50:	mov    %rbx,%rsi
 2f6af53:	call   *%r14
 2f6af56:	mov    %rbx,%rdi
 2f6af59:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af5e:	lea    0xde80(%rsp),%rdi
 2f6af66:	mov    $0xde8,%edx
 2f6af6b:	mov    %rbx,%rsi
 2f6af6e:	call   *%r14
 2f6af71:	mov    %rbx,%rdi
 2f6af74:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af79:	lea    0xec68(%rsp),%rdi
 2f6af81:	mov    $0xde8,%edx
 2f6af86:	mov    %rbx,%rsi
 2f6af89:	call   *%r14
 2f6af8c:	mov    %rbx,%rdi
 2f6af8f:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af94:	lea    0xfa50(%rsp),%rdi
 2f6af9c:	mov    $0xde8,%edx
 2f6afa1:	mov    %rbx,%rsi
 2f6afa4:	call   *%r14
 2f6afa7:	mov    %rbx,%rdi
 2f6afaa:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afaf:	lea    0x10838(%rsp),%rdi
 2f6afb7:	mov    $0xde8,%edx
 2f6afbc:	mov    %rbx,%rsi
 2f6afbf:	call   *%r14
 2f6afc2:	mov    %rbx,%rdi
 2f6afc5:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afca:	lea    0x11620(%rsp),%rdi
 2f6afd2:	mov    $0xde8,%edx
 2f6afd7:	mov    %rbx,%rsi
 2f6afda:	call   *%r14
 2f6afdd:	mov    %rbx,%rdi
 2f6afe0:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afe5:	lea    0x12408(%rsp),%rdi
 2f6afed:	mov    $0xde8,%edx
 2f6aff2:	mov    %rbx,%rsi
 2f6aff5:	call   *%r14
 2f6aff8:	mov    %rbx,%rdi
 2f6affb:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b000:	lea    0x131f0(%rsp),%rdi
 2f6b008:	mov    $0xde8,%edx
 2f6b00d:	mov    %rbx,%rsi
 2f6b010:	call   *%r14
 2f6b013:	mov    %rbx,%rdi
 2f6b016:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b01b:	lea    0x13fd8(%rsp),%rdi
 2f6b023:	mov    $0xde8,%edx
 2f6b028:	mov    %rbx,%rsi
 2f6b02b:	call   *%r14
 2f6b02e:	mov    %rbx,%rdi
 2f6b031:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b036:	lea    0x14dc0(%rsp),%rdi
 2f6b03e:	mov    $0xde8,%edx
 2f6b043:	mov    %rbx,%rsi
 2f6b046:	call   *%r14
 2f6b049:	mov    %rbx,%rdi
 2f6b04c:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b051:	lea    0x15ba8(%rsp),%rdi
 2f6b059:	mov    $0xde8,%edx
 2f6b05e:	mov    %rbx,%rsi
 2f6b061:	call   *%r14
 2f6b064:	mov    %rbx,%rdi
 2f6b067:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b06c:	lea    0x16990(%rsp),%rdi
 2f6b074:	mov    $0xde8,%edx
 2f6b079:	mov    %rbx,%rsi
 2f6b07c:	call   *%r14
 2f6b07f:	mov    %rbx,%rdi
 2f6b082:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b087:	lea    0x17778(%rsp),%rdi
 2f6b08f:	mov    $0xde8,%edx
 2f6b094:	mov    %rbx,%rsi
 2f6b097:	call   *%r14
 2f6b09a:	mov    %rbx,%rdi
 2f6b09d:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0a2:	lea    0x18560(%rsp),%rdi
 2f6b0aa:	mov    $0xde8,%edx
 2f6b0af:	mov    %rbx,%rsi
 2f6b0b2:	call   *%r14
 2f6b0b5:	mov    %rbx,%rdi
 2f6b0b8:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0bd:	lea    0x19348(%rsp),%rdi
 2f6b0c5:	mov    $0xde8,%edx
 2f6b0ca:	mov    %rbx,%rsi
 2f6b0cd:	call   *%r14
 2f6b0d0:	mov    %rbx,%rdi
 2f6b0d3:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0d8:	lea    0x1a130(%rsp),%rdi
 2f6b0e0:	mov    $0xde8,%edx
 2f6b0e5:	mov    %rbx,%rsi
 2f6b0e8:	call   *%r14
 2f6b0eb:	mov    %rbx,%rdi
 2f6b0ee:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0f3:	lea    0x1af18(%rsp),%rdi
 2f6b0fb:	mov    $0xde8,%edx
 2f6b100:	mov    %rbx,%rsi
 2f6b103:	call   *%r14
 2f6b106:	call   *0x500b4(%rip)        # 2fbb1c0 <_DYNAMIC+0x248>
 2f6b10c:	mov    $0x8000,%edi
 2f6b111:	mov    $0x8,%esi
 2f6b116:	call   *0x5011c(%rip)        # 2fbb238 <_DYNAMIC+0x2c0>
 2f6b11c:	test   %rax,%rax
 2f6b11f:	je     2f6b3d6 <<standard_chorus::synth::Synthesizer>::new+0x676>
 2f6b125:	mov    %rax,%r14
 2f6b128:	call   *0x50092(%rip)        # 2fbb1c0 <_DYNAMIC+0x248>
 2f6b12e:	mov    $0x1c000,%edi
 2f6b133:	mov    $0x40,%esi
 2f6b138:	call   *0x5008a(%rip)        # 2fbb1c8 <_DYNAMIC+0x250>
 2f6b13e:	test   %rax,%rax
 2f6b141:	je     2f6b3c6 <<standard_chorus::synth::Synthesizer>::new+0x666>
 2f6b147:	mov    %rsp,%rsi
 2f6b14a:	mov    $0x1bd00,%edx
 2f6b14f:	mov    %rax,%rdi
 2f6b152:	mov    %rax,%rbx
 2f6b155:	call   *0x50075(%rip)        # 2fbb1d0 <memcpy@GLIBC_2.14>
 2f6b15b:	movq   $0x800,0x1bd00(%rbx)
 2f6b166:	mov    %r14,0x1bd08(%rbx)
 2f6b16d:	movq   $0x800,0x1bd10(%rbx)
 2f6b178:	movaps -0x2f64b5f(%rip),%xmm0        # 6620 <__abi_tag+0x6324>
 2f6b17f:	movups %xmm0,0x1bd18(%rbx)
 2f6b186:	movaps -0x2f644cd(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b18d:	movups %xmm0,0x1bd28(%rbx)
 2f6b194:	movb   $0x0,0x1bd38(%rbx)
 2f6b19b:	xorps  %xmm0,%xmm0
 2f6b19e:	movaps %xmm0,0x1bd40(%rbx)
 2f6b1a5:	movaps -0x2f6455c(%rip),%xmm1        # 6c50 <__abi_tag+0x6954>
 2f6b1ac:	movaps %xmm1,0x1bd50(%rbx)
 2f6b1b3:	movaps -0x2f6499a(%rip),%xmm1        # 6820 <__abi_tag+0x6524>
 2f6b1ba:	movaps %xmm1,0x1bd60(%rbx)
 2f6b1c1:	movaps %xmm0,0x1bd70(%rbx)
 2f6b1c8:	movaps -0x2f6471f(%rip),%xmm1        # 6ab0 <__abi_tag+0x67b4>
 2f6b1cf:	movaps %xmm1,0x1bd80(%rbx)
 2f6b1d6:	movaps -0x2f6482d(%rip),%xmm1        # 69b0 <__abi_tag+0x66b4>
 2f6b1dd:	movaps %xmm1,0x1bd90(%rbx)
 2f6b1e4:	movaps -0x2f6472b(%rip),%xmm1        # 6ac0 <__abi_tag+0x67c4>
 2f6b1eb:	movaps %xmm1,0x1bda0(%rbx)
 2f6b1f2:	movaps -0x2f64729(%rip),%xmm1        # 6ad0 <__abi_tag+0x67d4>
 2f6b1f9:	movaps %xmm1,0x1bdb0(%rbx)
 2f6b200:	movaps -0x2f646b7(%rip),%xmm1        # 6b50 <__abi_tag+0x6854>
 2f6b207:	movaps %xmm1,0x1bdc0(%rbx)
 2f6b20e:	movb   $0x0,0x1bdd0(%rbx)
 2f6b215:	movq   $0x0,0x1bdd8(%rbx)
 2f6b220:	movq   $0x1,0x1bde0(%rbx)
 2f6b22b:	movq   $0x0,0x1bde8(%rbx)
 2f6b236:	movsd  -0x2f64556(%rip),%xmm2        # 6ce8 <__abi_tag+0x69ec>
 2f6b23e:	movaps %xmm2,0x1bdf0(%rbx)
 2f6b245:	movsd  -0x2f644fd(%rip),%xmm2        # 6d50 <__abi_tag+0x6a54>
 2f6b24d:	movaps %xmm2,0x1be00(%rbx)
 2f6b254:	movaps -0x2f64bcb(%rip),%xmm2        # 6690 <__abi_tag+0x6394>
 2f6b25b:	movaps %xmm2,0x1be10(%rbx)
 2f6b262:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b26c:	mov    %rax,0x1be20(%rbx)
 2f6b273:	movups %xmm0,0x1be28(%rbx)
 2f6b27a:	movq   $0x0,0x1be38(%rbx)
 2f6b285:	movaps -0x2f6493c(%rip),%xmm2        # 6950 <__abi_tag+0x6654>
 2f6b28c:	movaps %xmm2,0x1be40(%rbx)
 2f6b293:	movsd  -0x2f642cb(%rip),%xmm2        # 6fd0 <__abi_tag+0x6cd4>
 2f6b29b:	movaps %xmm2,0x1be50(%rbx)
 2f6b2a2:	movaps -0x2f64899(%rip),%xmm2        # 6a10 <__abi_tag+0x6714>
 2f6b2a9:	movaps %xmm2,0x1be60(%rbx)
 2f6b2b0:	xorps  %xmm2,%xmm2
 2f6b2b3:	movhps -0x2f6440a(%rip),%xmm2        # 6eb0 <__abi_tag+0x6bb4>
 2f6b2ba:	movaps %xmm2,0x1be70(%rbx)
 2f6b2c1:	movaps -0x2f64cd8(%rip),%xmm2        # 65f0 <__abi_tag+0x62f4>
 2f6b2c8:	movaps %xmm2,0x1be80(%rbx)
 2f6b2cf:	movsd  -0x2f64467(%rip),%xmm2        # 6e70 <__abi_tag+0x6b74>
 2f6b2d7:	movaps %xmm2,0x1be90(%rbx)
 2f6b2de:	movaps -0x2f648c5(%rip),%xmm2        # 6a20 <__abi_tag+0x6724>
 2f6b2e5:	xorps  %xmm3,%xmm3
 2f6b2e8:	movhps -0x2f6447f(%rip),%xmm3        # 6e70 <__abi_tag+0x6b74>
 2f6b2ef:	movaps %xmm2,0x1bea0(%rbx)
 2f6b2f6:	movaps %xmm3,0x1beb0(%rbx)
 2f6b2fd:	movaps %xmm0,0x1bec0(%rbx)
 2f6b304:	movabs $0x3fe0000000000000,%rax
 2f6b30e:	mov    %rax,0x1bed0(%rbx)
 2f6b315:	movups %xmm0,0x1bed8(%rbx)
 2f6b31c:	movups %xmm0,0x1bee8(%rbx)
 2f6b323:	movq   $0x0,0x1bef8(%rbx)
 2f6b32e:	movsd  -0x2f64536(%rip),%xmm2        # 6e00 <__abi_tag+0x6b04>
 2f6b336:	movaps %xmm2,0x1bf00(%rbx)
 2f6b33d:	movaps -0x2f64bc4(%rip),%xmm2        # 6780 <__abi_tag+0x6484>
 2f6b344:	movaps %xmm2,0x1bf10(%rbx)
 2f6b34b:	movaps -0x2f64792(%rip),%xmm2        # 6bc0 <__abi_tag+0x68c4>
 2f6b352:	movaps %xmm2,0x1bf20(%rbx)
 2f6b359:	movaps %xmm1,0x1bf30(%rbx)
 2f6b360:	movaps %xmm1,0x1bf40(%rbx)
 2f6b367:	movaps %xmm1,0x1bf50(%rbx)
 2f6b36e:	movaps %xmm1,0x1bf60(%rbx)
 2f6b375:	movaps %xmm1,0x1bf70(%rbx)
 2f6b37c:	movaps %xmm1,0x1bf80(%rbx)
 2f6b383:	movaps %xmm1,0x1bf90(%rbx)
 2f6b38a:	movaps %xmm1,0x1bfa0(%rbx)
 2f6b391:	movabs $0x3ff0000000000000,%rax
 2f6b39b:	mov    %rax,0x1bfb0(%rbx)
 2f6b3a2:	movups %xmm0,0x1bfb8(%rbx)
 2f6b3a9:	mov    %rax,0x1bfc8(%rbx)
 2f6b3b0:	movl   $0x0,0x1bfd0(%rbx)
 2f6b3ba:	mov    %rbx,%rax
 2f6b3bd:	lea    -0x10(%rbp),%rsp
 2f6b3c1:	pop    %rbx
 2f6b3c2:	pop    %r14
 2f6b3c4:	pop    %rbp
 2f6b3c5:	ret
 2f6b3c6:	mov    $0x40,%edi
 2f6b3cb:	mov    $0x1c000,%esi
 2f6b3d0:	call   *0x4fe1a(%rip)        # 2fbb1f0 <_DYNAMIC+0x278>
 2f6b3d6:	mov    $0x8,%edi
 2f6b3db:	mov    $0x8000,%esi
 2f6b3e0:	call   *0x4fe1a(%rip)        # 2fbb200 <_DYNAMIC+0x288>
