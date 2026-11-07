
@EXPERIMENT_ROOT@/experiments/layout/hot-order/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6ad70 <<standard_chorus::synth::Synthesizer>::new>:
 2f6ad70:	push   %r14
 2f6ad72:	push   %rbx
 2f6ad73:	mov    %rsp,%r11
 2f6ad76:	sub    $0x1c000,%r11
 2f6ad7d:	sub    $0x1000,%rsp
 2f6ad84:	movq   $0x0,(%rsp)
 2f6ad8c:	cmp    %r11,%rsp
 2f6ad8f:	jne    2f6ad7d <<standard_chorus::synth::Synthesizer>::new+0xd>
 2f6ad91:	sub    $0xae8,%rsp
 2f6ad98:	mov    %rsp,%rbx
 2f6ad9b:	mov    %rbx,%rdi
 2f6ad9e:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ada3:	lea    0xde8(%rsp),%rdi
 2f6adab:	mov    0x5045e(%rip),%r14        # 2fbb210 <memcpy@GLIBC_2.14>
 2f6adb2:	mov    $0xde8,%edx
 2f6adb7:	mov    %rbx,%rsi
 2f6adba:	call   *%r14
 2f6adbd:	mov    %rbx,%rdi
 2f6adc0:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6adc5:	lea    0x1bd0(%rsp),%rdi
 2f6adcd:	mov    $0xde8,%edx
 2f6add2:	mov    %rbx,%rsi
 2f6add5:	call   *%r14
 2f6add8:	mov    %rbx,%rdi
 2f6addb:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ade0:	lea    0x29b8(%rsp),%rdi
 2f6ade8:	mov    $0xde8,%edx
 2f6aded:	mov    %rbx,%rsi
 2f6adf0:	call   *%r14
 2f6adf3:	mov    %rbx,%rdi
 2f6adf6:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6adfb:	lea    0x37a0(%rsp),%rdi
 2f6ae03:	mov    $0xde8,%edx
 2f6ae08:	mov    %rbx,%rsi
 2f6ae0b:	call   *%r14
 2f6ae0e:	mov    %rbx,%rdi
 2f6ae11:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae16:	lea    0x4588(%rsp),%rdi
 2f6ae1e:	mov    $0xde8,%edx
 2f6ae23:	mov    %rbx,%rsi
 2f6ae26:	call   *%r14
 2f6ae29:	mov    %rbx,%rdi
 2f6ae2c:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae31:	lea    0x5370(%rsp),%rdi
 2f6ae39:	mov    $0xde8,%edx
 2f6ae3e:	mov    %rbx,%rsi
 2f6ae41:	call   *%r14
 2f6ae44:	mov    %rbx,%rdi
 2f6ae47:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae4c:	lea    0x6158(%rsp),%rdi
 2f6ae54:	mov    $0xde8,%edx
 2f6ae59:	mov    %rbx,%rsi
 2f6ae5c:	call   *%r14
 2f6ae5f:	mov    %rbx,%rdi
 2f6ae62:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae67:	lea    0x6f40(%rsp),%rdi
 2f6ae6f:	mov    $0xde8,%edx
 2f6ae74:	mov    %rbx,%rsi
 2f6ae77:	call   *%r14
 2f6ae7a:	mov    %rbx,%rdi
 2f6ae7d:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae82:	lea    0x7d28(%rsp),%rdi
 2f6ae8a:	mov    $0xde8,%edx
 2f6ae8f:	mov    %rbx,%rsi
 2f6ae92:	call   *%r14
 2f6ae95:	mov    %rbx,%rdi
 2f6ae98:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae9d:	lea    0x8b10(%rsp),%rdi
 2f6aea5:	mov    $0xde8,%edx
 2f6aeaa:	mov    %rbx,%rsi
 2f6aead:	call   *%r14
 2f6aeb0:	mov    %rbx,%rdi
 2f6aeb3:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aeb8:	lea    0x98f8(%rsp),%rdi
 2f6aec0:	mov    $0xde8,%edx
 2f6aec5:	mov    %rbx,%rsi
 2f6aec8:	call   *%r14
 2f6aecb:	mov    %rbx,%rdi
 2f6aece:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aed3:	lea    0xa6e0(%rsp),%rdi
 2f6aedb:	mov    $0xde8,%edx
 2f6aee0:	mov    %rbx,%rsi
 2f6aee3:	call   *%r14
 2f6aee6:	mov    %rbx,%rdi
 2f6aee9:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aeee:	lea    0xb4c8(%rsp),%rdi
 2f6aef6:	mov    $0xde8,%edx
 2f6aefb:	mov    %rbx,%rsi
 2f6aefe:	call   *%r14
 2f6af01:	mov    %rbx,%rdi
 2f6af04:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af09:	lea    0xc2b0(%rsp),%rdi
 2f6af11:	mov    $0xde8,%edx
 2f6af16:	mov    %rbx,%rsi
 2f6af19:	call   *%r14
 2f6af1c:	mov    %rbx,%rdi
 2f6af1f:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af24:	lea    0xd098(%rsp),%rdi
 2f6af2c:	mov    $0xde8,%edx
 2f6af31:	mov    %rbx,%rsi
 2f6af34:	call   *%r14
 2f6af37:	mov    %rbx,%rdi
 2f6af3a:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af3f:	lea    0xde80(%rsp),%rdi
 2f6af47:	mov    $0xde8,%edx
 2f6af4c:	mov    %rbx,%rsi
 2f6af4f:	call   *%r14
 2f6af52:	mov    %rbx,%rdi
 2f6af55:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af5a:	lea    0xec68(%rsp),%rdi
 2f6af62:	mov    $0xde8,%edx
 2f6af67:	mov    %rbx,%rsi
 2f6af6a:	call   *%r14
 2f6af6d:	mov    %rbx,%rdi
 2f6af70:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af75:	lea    0xfa50(%rsp),%rdi
 2f6af7d:	mov    $0xde8,%edx
 2f6af82:	mov    %rbx,%rsi
 2f6af85:	call   *%r14
 2f6af88:	mov    %rbx,%rdi
 2f6af8b:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af90:	lea    0x10838(%rsp),%rdi
 2f6af98:	mov    $0xde8,%edx
 2f6af9d:	mov    %rbx,%rsi
 2f6afa0:	call   *%r14
 2f6afa3:	mov    %rbx,%rdi
 2f6afa6:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afab:	lea    0x11620(%rsp),%rdi
 2f6afb3:	mov    $0xde8,%edx
 2f6afb8:	mov    %rbx,%rsi
 2f6afbb:	call   *%r14
 2f6afbe:	mov    %rbx,%rdi
 2f6afc1:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afc6:	lea    0x12408(%rsp),%rdi
 2f6afce:	mov    $0xde8,%edx
 2f6afd3:	mov    %rbx,%rsi
 2f6afd6:	call   *%r14
 2f6afd9:	mov    %rbx,%rdi
 2f6afdc:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afe1:	lea    0x131f0(%rsp),%rdi
 2f6afe9:	mov    $0xde8,%edx
 2f6afee:	mov    %rbx,%rsi
 2f6aff1:	call   *%r14
 2f6aff4:	mov    %rbx,%rdi
 2f6aff7:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6affc:	lea    0x13fd8(%rsp),%rdi
 2f6b004:	mov    $0xde8,%edx
 2f6b009:	mov    %rbx,%rsi
 2f6b00c:	call   *%r14
 2f6b00f:	mov    %rbx,%rdi
 2f6b012:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b017:	lea    0x14dc0(%rsp),%rdi
 2f6b01f:	mov    $0xde8,%edx
 2f6b024:	mov    %rbx,%rsi
 2f6b027:	call   *%r14
 2f6b02a:	mov    %rbx,%rdi
 2f6b02d:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b032:	lea    0x15ba8(%rsp),%rdi
 2f6b03a:	mov    $0xde8,%edx
 2f6b03f:	mov    %rbx,%rsi
 2f6b042:	call   *%r14
 2f6b045:	mov    %rbx,%rdi
 2f6b048:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b04d:	lea    0x16990(%rsp),%rdi
 2f6b055:	mov    $0xde8,%edx
 2f6b05a:	mov    %rbx,%rsi
 2f6b05d:	call   *%r14
 2f6b060:	mov    %rbx,%rdi
 2f6b063:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b068:	lea    0x17778(%rsp),%rdi
 2f6b070:	mov    $0xde8,%edx
 2f6b075:	mov    %rbx,%rsi
 2f6b078:	call   *%r14
 2f6b07b:	mov    %rbx,%rdi
 2f6b07e:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b083:	lea    0x18560(%rsp),%rdi
 2f6b08b:	mov    $0xde8,%edx
 2f6b090:	mov    %rbx,%rsi
 2f6b093:	call   *%r14
 2f6b096:	mov    %rbx,%rdi
 2f6b099:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b09e:	lea    0x19348(%rsp),%rdi
 2f6b0a6:	mov    $0xde8,%edx
 2f6b0ab:	mov    %rbx,%rsi
 2f6b0ae:	call   *%r14
 2f6b0b1:	mov    %rbx,%rdi
 2f6b0b4:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0b9:	lea    0x1a130(%rsp),%rdi
 2f6b0c1:	mov    $0xde8,%edx
 2f6b0c6:	mov    %rbx,%rsi
 2f6b0c9:	call   *%r14
 2f6b0cc:	mov    %rbx,%rdi
 2f6b0cf:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0d4:	lea    0x1af18(%rsp),%rdi
 2f6b0dc:	mov    $0xde8,%edx
 2f6b0e1:	mov    %rbx,%rsi
 2f6b0e4:	call   *%r14
 2f6b0e7:	mov    %rbx,%rdi
 2f6b0ea:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0ef:	lea    0x1bd00(%rsp),%rdi
 2f6b0f7:	mov    $0xde8,%edx
 2f6b0fc:	mov    %rbx,%rsi
 2f6b0ff:	call   *%r14
 2f6b102:	call   *0x500f8(%rip)        # 2fbb200 <_DYNAMIC+0x248>
 2f6b108:	mov    $0x8000,%edi
 2f6b10d:	mov    $0x8,%esi
 2f6b112:	call   *0x50160(%rip)        # 2fbb278 <_DYNAMIC+0x2c0>
 2f6b118:	test   %rax,%rax
 2f6b11b:	je     2f6b419 <<standard_chorus::synth::Synthesizer>::new+0x6a9>
 2f6b121:	mov    %rax,%rbx
 2f6b124:	xorps  %xmm0,%xmm0
 2f6b127:	movups %xmm0,0x4(%rsp)
 2f6b12c:	call   *0x500ce(%rip)        # 2fbb200 <_DYNAMIC+0x248>
 2f6b132:	mov    $0x1bfd8,%edi
 2f6b137:	mov    $0x8,%esi
 2f6b13c:	call   *0x500c6(%rip)        # 2fbb208 <_DYNAMIC+0x250>
 2f6b142:	test   %rax,%rax
 2f6b145:	je     2f6b409 <<standard_chorus::synth::Synthesizer>::new+0x699>
 2f6b14b:	lea    0xde8(%rsp),%rsi
 2f6b153:	mov    $0x1bd00,%edx
 2f6b158:	mov    %rax,%rdi
 2f6b15b:	mov    %rax,%r14
 2f6b15e:	call   *0x500ac(%rip)        # 2fbb210 <memcpy@GLIBC_2.14>
 2f6b164:	movq   $0x0,0x1bd00(%r14)
 2f6b16f:	movq   $0x1,0x1bd08(%r14)
 2f6b17a:	movq   $0x0,0x1bd10(%r14)
 2f6b185:	movsd  -0x2f644a5(%rip),%xmm0        # 6ce8 <__abi_tag+0x69ec>
 2f6b18d:	movups %xmm0,0x1bd18(%r14)
 2f6b195:	movsd  -0x2f6444d(%rip),%xmm0        # 6d50 <__abi_tag+0x6a54>
 2f6b19d:	movups %xmm0,0x1bd28(%r14)
 2f6b1a5:	movaps -0x2f64b1c(%rip),%xmm0        # 6690 <__abi_tag+0x6394>
 2f6b1ac:	movups %xmm0,0x1bd38(%r14)
 2f6b1b4:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b1be:	mov    %rax,0x1bd48(%r14)
 2f6b1c5:	xorps  %xmm2,%xmm2
 2f6b1c8:	movups %xmm2,0x1bd50(%r14)
 2f6b1d0:	movq   $0x0,0x1bd60(%r14)
 2f6b1db:	movaps -0x2f64892(%rip),%xmm0        # 6950 <__abi_tag+0x6654>
 2f6b1e2:	movups %xmm0,0x1bd68(%r14)
 2f6b1ea:	movsd  -0x2f64222(%rip),%xmm0        # 6fd0 <__abi_tag+0x6cd4>
 2f6b1f2:	movups %xmm0,0x1bd78(%r14)
 2f6b1fa:	movaps -0x2f647f1(%rip),%xmm0        # 6a10 <__abi_tag+0x6714>
 2f6b201:	movups %xmm0,0x1bd88(%r14)
 2f6b209:	xorps  %xmm0,%xmm0
 2f6b20c:	movhps -0x2f64363(%rip),%xmm0        # 6eb0 <__abi_tag+0x6bb4>
 2f6b213:	movups %xmm0,0x1bd98(%r14)
 2f6b21b:	movaps -0x2f64c32(%rip),%xmm0        # 65f0 <__abi_tag+0x62f4>
 2f6b222:	movups %xmm0,0x1bda8(%r14)
 2f6b22a:	movsd  -0x2f643c2(%rip),%xmm0        # 6e70 <__abi_tag+0x6b74>
 2f6b232:	movups %xmm0,0x1bdb8(%r14)
 2f6b23a:	movaps -0x2f64821(%rip),%xmm0        # 6a20 <__abi_tag+0x6724>
 2f6b241:	xorps  %xmm1,%xmm1
 2f6b244:	movhps -0x2f643db(%rip),%xmm1        # 6e70 <__abi_tag+0x6b74>
 2f6b24b:	movups %xmm0,0x1bdc8(%r14)
 2f6b253:	movups %xmm1,0x1bdd8(%r14)
 2f6b25b:	movups %xmm2,0x1bde8(%r14)
 2f6b263:	movabs $0x3fe0000000000000,%rax
 2f6b26d:	mov    %rax,0x1bdf8(%r14)
 2f6b274:	movups %xmm2,0x1be10(%r14)
 2f6b27c:	movups %xmm2,0x1be00(%r14)
 2f6b284:	movq   $0x0,0x1be20(%r14)
 2f6b28f:	movsd  -0x2f64497(%rip),%xmm0        # 6e00 <__abi_tag+0x6b04>
 2f6b297:	movups %xmm0,0x1be28(%r14)
 2f6b29f:	movaps -0x2f64b26(%rip),%xmm0        # 6780 <__abi_tag+0x6484>
 2f6b2a6:	movups %xmm0,0x1be38(%r14)
 2f6b2ae:	movaps -0x2f646f5(%rip),%xmm0        # 6bc0 <__abi_tag+0x68c4>
 2f6b2b5:	movups %xmm0,0x1be48(%r14)
 2f6b2bd:	movaps -0x2f64774(%rip),%xmm0        # 6b50 <__abi_tag+0x6854>
 2f6b2c4:	movups %xmm0,0x1be58(%r14)
 2f6b2cc:	movups %xmm0,0x1be68(%r14)
 2f6b2d4:	movups %xmm0,0x1be78(%r14)
 2f6b2dc:	movups %xmm0,0x1be88(%r14)
 2f6b2e4:	movups %xmm0,0x1be98(%r14)
 2f6b2ec:	movups %xmm0,0x1bea8(%r14)
 2f6b2f4:	movups %xmm0,0x1beb8(%r14)
 2f6b2fc:	movups %xmm0,0x1bec8(%r14)
 2f6b304:	movabs $0x3ff0000000000000,%rax
 2f6b30e:	mov    %rax,0x1bed8(%r14)
 2f6b315:	movl   $0x0,0x1bee0(%r14)
 2f6b320:	movups (%rsp),%xmm1
 2f6b324:	movups %xmm1,0x1bee4(%r14)
 2f6b32c:	mov    0x10(%rsp),%ecx
 2f6b330:	mov    %ecx,0x1bef4(%r14)
 2f6b337:	movups %xmm0,0x1bef8(%r14)
 2f6b33f:	mov    %rax,0x1bf08(%r14)
 2f6b346:	movb   $0x0,0x1bf10(%r14)
 2f6b34e:	movq   $0x800,0x1bf18(%r14)
 2f6b359:	mov    %rbx,0x1bf20(%r14)
 2f6b360:	movq   $0x800,0x1bf28(%r14)
 2f6b36b:	movaps -0x2f64d52(%rip),%xmm0        # 6620 <__abi_tag+0x6324>
 2f6b372:	movups %xmm0,0x1bf30(%r14)
 2f6b37a:	movaps -0x2f646c1(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b381:	movups %xmm0,0x1bf40(%r14)
 2f6b389:	movb   $0x0,0x1bf50(%r14)
 2f6b391:	movups %xmm2,0x1bf58(%r14)
 2f6b399:	movaps -0x2f64750(%rip),%xmm0        # 6c50 <__abi_tag+0x6954>
 2f6b3a0:	movups %xmm0,0x1bf68(%r14)
 2f6b3a8:	movaps -0x2f64b8f(%rip),%xmm0        # 6820 <__abi_tag+0x6524>
 2f6b3af:	movups %xmm0,0x1bf78(%r14)
 2f6b3b7:	movups %xmm2,0x1bf88(%r14)
 2f6b3bf:	movaps -0x2f64916(%rip),%xmm0        # 6ab0 <__abi_tag+0x67b4>
 2f6b3c6:	movups %xmm0,0x1bf98(%r14)
 2f6b3ce:	movaps -0x2f64a25(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b3d5:	movups %xmm0,0x1bfa8(%r14)
 2f6b3dd:	movaps -0x2f64924(%rip),%xmm0        # 6ac0 <__abi_tag+0x67c4>
 2f6b3e4:	movups %xmm0,0x1bfb8(%r14)
 2f6b3ec:	movaps -0x2f64923(%rip),%xmm0        # 6ad0 <__abi_tag+0x67d4>
 2f6b3f3:	movups %xmm0,0x1bfc8(%r14)
 2f6b3fb:	mov    %r14,%rax
 2f6b3fe:	add    $0x1cae8,%rsp
 2f6b405:	pop    %rbx
 2f6b406:	pop    %r14
 2f6b408:	ret
 2f6b409:	mov    $0x8,%edi
 2f6b40e:	mov    $0x1bfd8,%esi
 2f6b413:	call   *0x4fe17(%rip)        # 2fbb230 <_DYNAMIC+0x278>
 2f6b419:	mov    $0x8,%edi
 2f6b41e:	mov    $0x8000,%esi
 2f6b423:	call   *0x4fe17(%rip)        # 2fbb240 <_DYNAMIC+0x288>
