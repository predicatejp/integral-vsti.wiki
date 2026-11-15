
@EXPERIMENT_ROOT@/round1/standard-after/standard-chorus:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6ad60 <<standard_chorus::synth::Synthesizer>::new>:
 2f6ad60:	push   %r14
 2f6ad62:	push   %rbx
 2f6ad63:	mov    %rsp,%r11
 2f6ad66:	sub    $0x1c000,%r11
 2f6ad6d:	sub    $0x1000,%rsp
 2f6ad74:	movq   $0x0,(%rsp)
 2f6ad7c:	cmp    %r11,%rsp
 2f6ad7f:	jne    2f6ad6d <<standard_chorus::synth::Synthesizer>::new+0xd>
 2f6ad81:	sub    $0xae8,%rsp
 2f6ad88:	lea    0x1bd00(%rsp),%rbx
 2f6ad90:	mov    %rbx,%rdi
 2f6ad93:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ad98:	mov    %rsp,%rdi
 2f6ad9b:	mov    0x5041e(%rip),%r14        # 2fbb1c0 <memcpy@GLIBC_2.14>
 2f6ada2:	mov    $0xde8,%edx
 2f6ada7:	mov    %rbx,%rsi
 2f6adaa:	call   *%r14
 2f6adad:	mov    %rbx,%rdi
 2f6adb0:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6adb5:	lea    0xde8(%rsp),%rdi
 2f6adbd:	mov    $0xde8,%edx
 2f6adc2:	mov    %rbx,%rsi
 2f6adc5:	call   *%r14
 2f6adc8:	mov    %rbx,%rdi
 2f6adcb:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6add0:	lea    0x1bd0(%rsp),%rdi
 2f6add8:	mov    $0xde8,%edx
 2f6addd:	mov    %rbx,%rsi
 2f6ade0:	call   *%r14
 2f6ade3:	mov    %rbx,%rdi
 2f6ade6:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6adeb:	lea    0x29b8(%rsp),%rdi
 2f6adf3:	mov    $0xde8,%edx
 2f6adf8:	mov    %rbx,%rsi
 2f6adfb:	call   *%r14
 2f6adfe:	mov    %rbx,%rdi
 2f6ae01:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae06:	lea    0x37a0(%rsp),%rdi
 2f6ae0e:	mov    $0xde8,%edx
 2f6ae13:	mov    %rbx,%rsi
 2f6ae16:	call   *%r14
 2f6ae19:	mov    %rbx,%rdi
 2f6ae1c:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae21:	lea    0x4588(%rsp),%rdi
 2f6ae29:	mov    $0xde8,%edx
 2f6ae2e:	mov    %rbx,%rsi
 2f6ae31:	call   *%r14
 2f6ae34:	mov    %rbx,%rdi
 2f6ae37:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae3c:	lea    0x5370(%rsp),%rdi
 2f6ae44:	mov    $0xde8,%edx
 2f6ae49:	mov    %rbx,%rsi
 2f6ae4c:	call   *%r14
 2f6ae4f:	mov    %rbx,%rdi
 2f6ae52:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae57:	lea    0x6158(%rsp),%rdi
 2f6ae5f:	mov    $0xde8,%edx
 2f6ae64:	mov    %rbx,%rsi
 2f6ae67:	call   *%r14
 2f6ae6a:	mov    %rbx,%rdi
 2f6ae6d:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae72:	lea    0x6f40(%rsp),%rdi
 2f6ae7a:	mov    $0xde8,%edx
 2f6ae7f:	mov    %rbx,%rsi
 2f6ae82:	call   *%r14
 2f6ae85:	mov    %rbx,%rdi
 2f6ae88:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6ae8d:	lea    0x7d28(%rsp),%rdi
 2f6ae95:	mov    $0xde8,%edx
 2f6ae9a:	mov    %rbx,%rsi
 2f6ae9d:	call   *%r14
 2f6aea0:	mov    %rbx,%rdi
 2f6aea3:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aea8:	lea    0x8b10(%rsp),%rdi
 2f6aeb0:	mov    $0xde8,%edx
 2f6aeb5:	mov    %rbx,%rsi
 2f6aeb8:	call   *%r14
 2f6aebb:	mov    %rbx,%rdi
 2f6aebe:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aec3:	lea    0x98f8(%rsp),%rdi
 2f6aecb:	mov    $0xde8,%edx
 2f6aed0:	mov    %rbx,%rsi
 2f6aed3:	call   *%r14
 2f6aed6:	mov    %rbx,%rdi
 2f6aed9:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aede:	lea    0xa6e0(%rsp),%rdi
 2f6aee6:	mov    $0xde8,%edx
 2f6aeeb:	mov    %rbx,%rsi
 2f6aeee:	call   *%r14
 2f6aef1:	mov    %rbx,%rdi
 2f6aef4:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6aef9:	lea    0xb4c8(%rsp),%rdi
 2f6af01:	mov    $0xde8,%edx
 2f6af06:	mov    %rbx,%rsi
 2f6af09:	call   *%r14
 2f6af0c:	mov    %rbx,%rdi
 2f6af0f:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af14:	lea    0xc2b0(%rsp),%rdi
 2f6af1c:	mov    $0xde8,%edx
 2f6af21:	mov    %rbx,%rsi
 2f6af24:	call   *%r14
 2f6af27:	mov    %rbx,%rdi
 2f6af2a:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af2f:	lea    0xd098(%rsp),%rdi
 2f6af37:	mov    $0xde8,%edx
 2f6af3c:	mov    %rbx,%rsi
 2f6af3f:	call   *%r14
 2f6af42:	mov    %rbx,%rdi
 2f6af45:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af4a:	lea    0xde80(%rsp),%rdi
 2f6af52:	mov    $0xde8,%edx
 2f6af57:	mov    %rbx,%rsi
 2f6af5a:	call   *%r14
 2f6af5d:	mov    %rbx,%rdi
 2f6af60:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af65:	lea    0xec68(%rsp),%rdi
 2f6af6d:	mov    $0xde8,%edx
 2f6af72:	mov    %rbx,%rsi
 2f6af75:	call   *%r14
 2f6af78:	mov    %rbx,%rdi
 2f6af7b:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af80:	lea    0xfa50(%rsp),%rdi
 2f6af88:	mov    $0xde8,%edx
 2f6af8d:	mov    %rbx,%rsi
 2f6af90:	call   *%r14
 2f6af93:	mov    %rbx,%rdi
 2f6af96:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6af9b:	lea    0x10838(%rsp),%rdi
 2f6afa3:	mov    $0xde8,%edx
 2f6afa8:	mov    %rbx,%rsi
 2f6afab:	call   *%r14
 2f6afae:	mov    %rbx,%rdi
 2f6afb1:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afb6:	lea    0x11620(%rsp),%rdi
 2f6afbe:	mov    $0xde8,%edx
 2f6afc3:	mov    %rbx,%rsi
 2f6afc6:	call   *%r14
 2f6afc9:	mov    %rbx,%rdi
 2f6afcc:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afd1:	lea    0x12408(%rsp),%rdi
 2f6afd9:	mov    $0xde8,%edx
 2f6afde:	mov    %rbx,%rsi
 2f6afe1:	call   *%r14
 2f6afe4:	mov    %rbx,%rdi
 2f6afe7:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6afec:	lea    0x131f0(%rsp),%rdi
 2f6aff4:	mov    $0xde8,%edx
 2f6aff9:	mov    %rbx,%rsi
 2f6affc:	call   *%r14
 2f6afff:	mov    %rbx,%rdi
 2f6b002:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b007:	lea    0x13fd8(%rsp),%rdi
 2f6b00f:	mov    $0xde8,%edx
 2f6b014:	mov    %rbx,%rsi
 2f6b017:	call   *%r14
 2f6b01a:	mov    %rbx,%rdi
 2f6b01d:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b022:	lea    0x14dc0(%rsp),%rdi
 2f6b02a:	mov    $0xde8,%edx
 2f6b02f:	mov    %rbx,%rsi
 2f6b032:	call   *%r14
 2f6b035:	mov    %rbx,%rdi
 2f6b038:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b03d:	lea    0x15ba8(%rsp),%rdi
 2f6b045:	mov    $0xde8,%edx
 2f6b04a:	mov    %rbx,%rsi
 2f6b04d:	call   *%r14
 2f6b050:	mov    %rbx,%rdi
 2f6b053:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b058:	lea    0x16990(%rsp),%rdi
 2f6b060:	mov    $0xde8,%edx
 2f6b065:	mov    %rbx,%rsi
 2f6b068:	call   *%r14
 2f6b06b:	mov    %rbx,%rdi
 2f6b06e:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b073:	lea    0x17778(%rsp),%rdi
 2f6b07b:	mov    $0xde8,%edx
 2f6b080:	mov    %rbx,%rsi
 2f6b083:	call   *%r14
 2f6b086:	mov    %rbx,%rdi
 2f6b089:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b08e:	lea    0x18560(%rsp),%rdi
 2f6b096:	mov    $0xde8,%edx
 2f6b09b:	mov    %rbx,%rsi
 2f6b09e:	call   *%r14
 2f6b0a1:	mov    %rbx,%rdi
 2f6b0a4:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0a9:	lea    0x19348(%rsp),%rdi
 2f6b0b1:	mov    $0xde8,%edx
 2f6b0b6:	mov    %rbx,%rsi
 2f6b0b9:	call   *%r14
 2f6b0bc:	mov    %rbx,%rdi
 2f6b0bf:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0c4:	lea    0x1a130(%rsp),%rdi
 2f6b0cc:	mov    $0xde8,%edx
 2f6b0d1:	mov    %rbx,%rsi
 2f6b0d4:	call   *%r14
 2f6b0d7:	mov    %rbx,%rdi
 2f6b0da:	call   2f65ca0 <<standard_chorus::voice::Voice>::new>
 2f6b0df:	lea    0x1af18(%rsp),%rdi
 2f6b0e7:	mov    $0xde8,%edx
 2f6b0ec:	mov    %rbx,%rsi
 2f6b0ef:	call   *%r14
 2f6b0f2:	call   *0x500b8(%rip)        # 2fbb1b0 <_DYNAMIC+0x248>
 2f6b0f8:	mov    $0x8000,%edi
 2f6b0fd:	mov    $0x8,%esi
 2f6b102:	call   *0x50120(%rip)        # 2fbb228 <_DYNAMIC+0x2c0>
 2f6b108:	test   %rax,%rax
 2f6b10b:	je     2f6b3c4 <<standard_chorus::synth::Synthesizer>::new+0x664>
 2f6b111:	mov    %rax,%r14
 2f6b114:	call   *0x50096(%rip)        # 2fbb1b0 <_DYNAMIC+0x248>
 2f6b11a:	mov    $0x1bfd8,%edi
 2f6b11f:	mov    $0x8,%esi
 2f6b124:	call   *0x5008e(%rip)        # 2fbb1b8 <_DYNAMIC+0x250>
 2f6b12a:	test   %rax,%rax
 2f6b12d:	je     2f6b3b4 <<standard_chorus::synth::Synthesizer>::new+0x654>
 2f6b133:	mov    %rsp,%rsi
 2f6b136:	mov    $0x1bd00,%edx
 2f6b13b:	mov    %rax,%rdi
 2f6b13e:	mov    %rax,%rbx
 2f6b141:	call   *0x50079(%rip)        # 2fbb1c0 <memcpy@GLIBC_2.14>
 2f6b147:	movq   $0x800,0x1bd00(%rbx)
 2f6b152:	mov    %r14,0x1bd08(%rbx)
 2f6b159:	movq   $0x800,0x1bd10(%rbx)
 2f6b164:	movaps -0x2f64b4b(%rip),%xmm0        # 6620 <__abi_tag+0x6324>
 2f6b16b:	movups %xmm0,0x1bd18(%rbx)
 2f6b172:	movaps -0x2f644b9(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b179:	movups %xmm0,0x1bd28(%rbx)
 2f6b180:	movb   $0x0,0x1bd38(%rbx)
 2f6b187:	xorps  %xmm0,%xmm0
 2f6b18a:	movups %xmm0,0x1bd40(%rbx)
 2f6b191:	movaps -0x2f64548(%rip),%xmm1        # 6c50 <__abi_tag+0x6954>
 2f6b198:	movups %xmm1,0x1bd50(%rbx)
 2f6b19f:	movaps -0x2f64986(%rip),%xmm1        # 6820 <__abi_tag+0x6524>
 2f6b1a6:	movups %xmm1,0x1bd60(%rbx)
 2f6b1ad:	movups %xmm0,0x1bd70(%rbx)
 2f6b1b4:	movaps -0x2f6470b(%rip),%xmm1        # 6ab0 <__abi_tag+0x67b4>
 2f6b1bb:	movups %xmm1,0x1bd80(%rbx)
 2f6b1c2:	movaps -0x2f64819(%rip),%xmm1        # 69b0 <__abi_tag+0x66b4>
 2f6b1c9:	movups %xmm1,0x1bd90(%rbx)
 2f6b1d0:	movaps -0x2f64717(%rip),%xmm1        # 6ac0 <__abi_tag+0x67c4>
 2f6b1d7:	movups %xmm1,0x1bda0(%rbx)
 2f6b1de:	movaps -0x2f64715(%rip),%xmm1        # 6ad0 <__abi_tag+0x67d4>
 2f6b1e5:	movups %xmm1,0x1bdb0(%rbx)
 2f6b1ec:	movaps -0x2f646a3(%rip),%xmm1        # 6b50 <__abi_tag+0x6854>
 2f6b1f3:	movups %xmm1,0x1bdc0(%rbx)
 2f6b1fa:	movb   $0x0,0x1bdd0(%rbx)
 2f6b201:	movq   $0x0,0x1bdd8(%rbx)
 2f6b20c:	movq   $0x1,0x1bde0(%rbx)
 2f6b217:	movq   $0x0,0x1bde8(%rbx)
 2f6b222:	movsd  -0x2f64542(%rip),%xmm2        # 6ce8 <__abi_tag+0x69ec>
 2f6b22a:	movups %xmm2,0x1bdf0(%rbx)
 2f6b231:	movsd  -0x2f644e9(%rip),%xmm2        # 6d50 <__abi_tag+0x6a54>
 2f6b239:	movups %xmm2,0x1be00(%rbx)
 2f6b240:	movaps -0x2f64bb7(%rip),%xmm2        # 6690 <__abi_tag+0x6394>
 2f6b247:	movups %xmm2,0x1be10(%rbx)
 2f6b24e:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b258:	mov    %rax,0x1be20(%rbx)
 2f6b25f:	movups %xmm0,0x1be28(%rbx)
 2f6b266:	movq   $0x0,0x1be38(%rbx)
 2f6b271:	movaps -0x2f64928(%rip),%xmm2        # 6950 <__abi_tag+0x6654>
 2f6b278:	movups %xmm2,0x1be40(%rbx)
 2f6b27f:	movsd  -0x2f642b7(%rip),%xmm2        # 6fd0 <__abi_tag+0x6cd4>
 2f6b287:	movups %xmm2,0x1be50(%rbx)
 2f6b28e:	movaps -0x2f64885(%rip),%xmm2        # 6a10 <__abi_tag+0x6714>
 2f6b295:	movups %xmm2,0x1be60(%rbx)
 2f6b29c:	xorps  %xmm2,%xmm2
 2f6b29f:	movhps -0x2f643f6(%rip),%xmm2        # 6eb0 <__abi_tag+0x6bb4>
 2f6b2a6:	movups %xmm2,0x1be70(%rbx)
 2f6b2ad:	movaps -0x2f64cc4(%rip),%xmm2        # 65f0 <__abi_tag+0x62f4>
 2f6b2b4:	movups %xmm2,0x1be80(%rbx)
 2f6b2bb:	movsd  -0x2f64453(%rip),%xmm2        # 6e70 <__abi_tag+0x6b74>
 2f6b2c3:	movups %xmm2,0x1be90(%rbx)
 2f6b2ca:	movaps -0x2f648b1(%rip),%xmm2        # 6a20 <__abi_tag+0x6724>
 2f6b2d1:	xorps  %xmm3,%xmm3
 2f6b2d4:	movhps -0x2f6446b(%rip),%xmm3        # 6e70 <__abi_tag+0x6b74>
 2f6b2db:	movups %xmm2,0x1bea0(%rbx)
 2f6b2e2:	movups %xmm3,0x1beb0(%rbx)
 2f6b2e9:	movups %xmm0,0x1bec0(%rbx)
 2f6b2f0:	movabs $0x3fe0000000000000,%rax
 2f6b2fa:	mov    %rax,0x1bed0(%rbx)
 2f6b301:	movups %xmm0,0x1bed8(%rbx)
 2f6b308:	movups %xmm0,0x1bee8(%rbx)
 2f6b30f:	movq   $0x0,0x1bef8(%rbx)
 2f6b31a:	movsd  -0x2f64522(%rip),%xmm2        # 6e00 <__abi_tag+0x6b04>
 2f6b322:	movups %xmm2,0x1bf00(%rbx)
 2f6b329:	movaps -0x2f64bb0(%rip),%xmm2        # 6780 <__abi_tag+0x6484>
 2f6b330:	movups %xmm2,0x1bf10(%rbx)
 2f6b337:	movaps -0x2f6477e(%rip),%xmm2        # 6bc0 <__abi_tag+0x68c4>
 2f6b33e:	movups %xmm2,0x1bf20(%rbx)
 2f6b345:	movups %xmm1,0x1bf30(%rbx)
 2f6b34c:	movups %xmm1,0x1bf40(%rbx)
 2f6b353:	movups %xmm1,0x1bf50(%rbx)
 2f6b35a:	movups %xmm1,0x1bf60(%rbx)
 2f6b361:	movups %xmm1,0x1bf70(%rbx)
 2f6b368:	movups %xmm1,0x1bf80(%rbx)
 2f6b36f:	movups %xmm1,0x1bf90(%rbx)
 2f6b376:	movups %xmm1,0x1bfa0(%rbx)
 2f6b37d:	movabs $0x3ff0000000000000,%rax
 2f6b387:	mov    %rax,0x1bfb0(%rbx)
 2f6b38e:	movups %xmm0,0x1bfb8(%rbx)
 2f6b395:	mov    %rax,0x1bfc8(%rbx)
 2f6b39c:	movl   $0x0,0x1bfd0(%rbx)
 2f6b3a6:	mov    %rbx,%rax
 2f6b3a9:	add    $0x1cae8,%rsp
 2f6b3b0:	pop    %rbx
 2f6b3b1:	pop    %r14
 2f6b3b3:	ret
 2f6b3b4:	mov    $0x8,%edi
 2f6b3b9:	mov    $0x1bfd8,%esi
 2f6b3be:	call   *0x4fe1c(%rip)        # 2fbb1e0 <_DYNAMIC+0x278>
 2f6b3c4:	mov    $0x8,%edi
 2f6b3c9:	mov    $0x8000,%esi
 2f6b3ce:	call   *0x4fe1c(%rip)        # 2fbb1f0 <_DYNAMIC+0x288>
