
@EXPERIMENT_ROOT@/experiments/layout/hot-order-align64/chorus/standard:     file format elf64-x86-64


Disassembly of section .text:

0000000002f6ad70 <<standard_chorus::synth::Synthesizer>::new>:
 2f6ad70:	push   %rbp
 2f6ad71:	mov    %rsp,%rbp
 2f6ad74:	push   %r14
 2f6ad76:	push   %rbx
 2f6ad77:	and    $0xffffffffffffffc0,%rsp
 2f6ad7b:	sub    $0x40,%rsp
 2f6ad7f:	movq   $0x0,(%rsp)
 2f6ad87:	mov    %rsp,%r11
 2f6ad8a:	sub    $0x1c000,%r11
 2f6ad91:	sub    $0x1000,%rsp
 2f6ad98:	movq   $0x0,(%rsp)
 2f6ada0:	cmp    %r11,%rsp
 2f6ada3:	jne    2f6ad91 <<standard_chorus::synth::Synthesizer>::new+0x21>
 2f6ada5:	sub    $0xb00,%rsp
 2f6adac:	lea    0x18(%rsp),%rbx
 2f6adb1:	mov    %rbx,%rdi
 2f6adb4:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6adb9:	lea    0xe00(%rsp),%rdi
 2f6adc1:	mov    0x50458(%rip),%r14        # 2fbb220 <memcpy@GLIBC_2.14>
 2f6adc8:	mov    $0xde8,%edx
 2f6adcd:	mov    %rbx,%rsi
 2f6add0:	call   *%r14
 2f6add3:	mov    %rbx,%rdi
 2f6add6:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6addb:	lea    0x1be8(%rsp),%rdi
 2f6ade3:	mov    $0xde8,%edx
 2f6ade8:	mov    %rbx,%rsi
 2f6adeb:	call   *%r14
 2f6adee:	mov    %rbx,%rdi
 2f6adf1:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6adf6:	lea    0x29d0(%rsp),%rdi
 2f6adfe:	mov    $0xde8,%edx
 2f6ae03:	mov    %rbx,%rsi
 2f6ae06:	call   *%r14
 2f6ae09:	mov    %rbx,%rdi
 2f6ae0c:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae11:	lea    0x37b8(%rsp),%rdi
 2f6ae19:	mov    $0xde8,%edx
 2f6ae1e:	mov    %rbx,%rsi
 2f6ae21:	call   *%r14
 2f6ae24:	mov    %rbx,%rdi
 2f6ae27:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae2c:	lea    0x45a0(%rsp),%rdi
 2f6ae34:	mov    $0xde8,%edx
 2f6ae39:	mov    %rbx,%rsi
 2f6ae3c:	call   *%r14
 2f6ae3f:	mov    %rbx,%rdi
 2f6ae42:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae47:	lea    0x5388(%rsp),%rdi
 2f6ae4f:	mov    $0xde8,%edx
 2f6ae54:	mov    %rbx,%rsi
 2f6ae57:	call   *%r14
 2f6ae5a:	mov    %rbx,%rdi
 2f6ae5d:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae62:	lea    0x6170(%rsp),%rdi
 2f6ae6a:	mov    $0xde8,%edx
 2f6ae6f:	mov    %rbx,%rsi
 2f6ae72:	call   *%r14
 2f6ae75:	mov    %rbx,%rdi
 2f6ae78:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae7d:	lea    0x6f58(%rsp),%rdi
 2f6ae85:	mov    $0xde8,%edx
 2f6ae8a:	mov    %rbx,%rsi
 2f6ae8d:	call   *%r14
 2f6ae90:	mov    %rbx,%rdi
 2f6ae93:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6ae98:	lea    0x7d40(%rsp),%rdi
 2f6aea0:	mov    $0xde8,%edx
 2f6aea5:	mov    %rbx,%rsi
 2f6aea8:	call   *%r14
 2f6aeab:	mov    %rbx,%rdi
 2f6aeae:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aeb3:	lea    0x8b28(%rsp),%rdi
 2f6aebb:	mov    $0xde8,%edx
 2f6aec0:	mov    %rbx,%rsi
 2f6aec3:	call   *%r14
 2f6aec6:	mov    %rbx,%rdi
 2f6aec9:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aece:	lea    0x9910(%rsp),%rdi
 2f6aed6:	mov    $0xde8,%edx
 2f6aedb:	mov    %rbx,%rsi
 2f6aede:	call   *%r14
 2f6aee1:	mov    %rbx,%rdi
 2f6aee4:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aee9:	lea    0xa6f8(%rsp),%rdi
 2f6aef1:	mov    $0xde8,%edx
 2f6aef6:	mov    %rbx,%rsi
 2f6aef9:	call   *%r14
 2f6aefc:	mov    %rbx,%rdi
 2f6aeff:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af04:	lea    0xb4e0(%rsp),%rdi
 2f6af0c:	mov    $0xde8,%edx
 2f6af11:	mov    %rbx,%rsi
 2f6af14:	call   *%r14
 2f6af17:	mov    %rbx,%rdi
 2f6af1a:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af1f:	lea    0xc2c8(%rsp),%rdi
 2f6af27:	mov    $0xde8,%edx
 2f6af2c:	mov    %rbx,%rsi
 2f6af2f:	call   *%r14
 2f6af32:	mov    %rbx,%rdi
 2f6af35:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af3a:	lea    0xd0b0(%rsp),%rdi
 2f6af42:	mov    $0xde8,%edx
 2f6af47:	mov    %rbx,%rsi
 2f6af4a:	call   *%r14
 2f6af4d:	mov    %rbx,%rdi
 2f6af50:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af55:	lea    0xde98(%rsp),%rdi
 2f6af5d:	mov    $0xde8,%edx
 2f6af62:	mov    %rbx,%rsi
 2f6af65:	call   *%r14
 2f6af68:	mov    %rbx,%rdi
 2f6af6b:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af70:	lea    0xec80(%rsp),%rdi
 2f6af78:	mov    $0xde8,%edx
 2f6af7d:	mov    %rbx,%rsi
 2f6af80:	call   *%r14
 2f6af83:	mov    %rbx,%rdi
 2f6af86:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6af8b:	lea    0xfa68(%rsp),%rdi
 2f6af93:	mov    $0xde8,%edx
 2f6af98:	mov    %rbx,%rsi
 2f6af9b:	call   *%r14
 2f6af9e:	mov    %rbx,%rdi
 2f6afa1:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afa6:	lea    0x10850(%rsp),%rdi
 2f6afae:	mov    $0xde8,%edx
 2f6afb3:	mov    %rbx,%rsi
 2f6afb6:	call   *%r14
 2f6afb9:	mov    %rbx,%rdi
 2f6afbc:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afc1:	lea    0x11638(%rsp),%rdi
 2f6afc9:	mov    $0xde8,%edx
 2f6afce:	mov    %rbx,%rsi
 2f6afd1:	call   *%r14
 2f6afd4:	mov    %rbx,%rdi
 2f6afd7:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6afdc:	lea    0x12420(%rsp),%rdi
 2f6afe4:	mov    $0xde8,%edx
 2f6afe9:	mov    %rbx,%rsi
 2f6afec:	call   *%r14
 2f6afef:	mov    %rbx,%rdi
 2f6aff2:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6aff7:	lea    0x13208(%rsp),%rdi
 2f6afff:	mov    $0xde8,%edx
 2f6b004:	mov    %rbx,%rsi
 2f6b007:	call   *%r14
 2f6b00a:	mov    %rbx,%rdi
 2f6b00d:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b012:	lea    0x13ff0(%rsp),%rdi
 2f6b01a:	mov    $0xde8,%edx
 2f6b01f:	mov    %rbx,%rsi
 2f6b022:	call   *%r14
 2f6b025:	mov    %rbx,%rdi
 2f6b028:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b02d:	lea    0x14dd8(%rsp),%rdi
 2f6b035:	mov    $0xde8,%edx
 2f6b03a:	mov    %rbx,%rsi
 2f6b03d:	call   *%r14
 2f6b040:	mov    %rbx,%rdi
 2f6b043:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b048:	lea    0x15bc0(%rsp),%rdi
 2f6b050:	mov    $0xde8,%edx
 2f6b055:	mov    %rbx,%rsi
 2f6b058:	call   *%r14
 2f6b05b:	mov    %rbx,%rdi
 2f6b05e:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b063:	lea    0x169a8(%rsp),%rdi
 2f6b06b:	mov    $0xde8,%edx
 2f6b070:	mov    %rbx,%rsi
 2f6b073:	call   *%r14
 2f6b076:	mov    %rbx,%rdi
 2f6b079:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b07e:	lea    0x17790(%rsp),%rdi
 2f6b086:	mov    $0xde8,%edx
 2f6b08b:	mov    %rbx,%rsi
 2f6b08e:	call   *%r14
 2f6b091:	mov    %rbx,%rdi
 2f6b094:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b099:	lea    0x18578(%rsp),%rdi
 2f6b0a1:	mov    $0xde8,%edx
 2f6b0a6:	mov    %rbx,%rsi
 2f6b0a9:	call   *%r14
 2f6b0ac:	mov    %rbx,%rdi
 2f6b0af:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0b4:	lea    0x19360(%rsp),%rdi
 2f6b0bc:	mov    $0xde8,%edx
 2f6b0c1:	mov    %rbx,%rsi
 2f6b0c4:	call   *%r14
 2f6b0c7:	mov    %rbx,%rdi
 2f6b0ca:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0cf:	lea    0x1a148(%rsp),%rdi
 2f6b0d7:	mov    $0xde8,%edx
 2f6b0dc:	mov    %rbx,%rsi
 2f6b0df:	call   *%r14
 2f6b0e2:	mov    %rbx,%rdi
 2f6b0e5:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b0ea:	lea    0x1af30(%rsp),%rdi
 2f6b0f2:	mov    $0xde8,%edx
 2f6b0f7:	mov    %rbx,%rsi
 2f6b0fa:	call   *%r14
 2f6b0fd:	mov    %rbx,%rdi
 2f6b100:	call   2f65cb0 <<standard_chorus::voice::Voice>::new>
 2f6b105:	lea    0x1bd18(%rsp),%rdi
 2f6b10d:	mov    $0xde8,%edx
 2f6b112:	mov    %rbx,%rsi
 2f6b115:	call   *%r14
 2f6b118:	call   *0x500f2(%rip)        # 2fbb210 <_DYNAMIC+0x248>
 2f6b11e:	mov    $0x8000,%edi
 2f6b123:	mov    $0x8,%esi
 2f6b128:	call   *0x5015a(%rip)        # 2fbb288 <_DYNAMIC+0x2c0>
 2f6b12e:	test   %rax,%rax
 2f6b131:	je     2f6b42e <<standard_chorus::synth::Synthesizer>::new+0x6be>
 2f6b137:	mov    %rax,%rbx
 2f6b13a:	xorps  %xmm0,%xmm0
 2f6b13d:	movups %xmm0,0x1c(%rsp)
 2f6b142:	call   *0x500c8(%rip)        # 2fbb210 <_DYNAMIC+0x248>
 2f6b148:	mov    $0x1c000,%edi
 2f6b14d:	mov    $0x40,%esi
 2f6b152:	call   *0x500c0(%rip)        # 2fbb218 <_DYNAMIC+0x250>
 2f6b158:	test   %rax,%rax
 2f6b15b:	je     2f6b41e <<standard_chorus::synth::Synthesizer>::new+0x6ae>
 2f6b161:	lea    0xe00(%rsp),%rsi
 2f6b169:	mov    $0x1bd00,%edx
 2f6b16e:	mov    %rax,%rdi
 2f6b171:	mov    %rax,%r14
 2f6b174:	call   *0x500a6(%rip)        # 2fbb220 <memcpy@GLIBC_2.14>
 2f6b17a:	movq   $0x0,0x1bd00(%r14)
 2f6b185:	movq   $0x1,0x1bd08(%r14)
 2f6b190:	movq   $0x0,0x1bd10(%r14)
 2f6b19b:	movsd  -0x2f644bb(%rip),%xmm0        # 6ce8 <__abi_tag+0x69ec>
 2f6b1a3:	movups %xmm0,0x1bd18(%r14)
 2f6b1ab:	movsd  -0x2f64463(%rip),%xmm0        # 6d50 <__abi_tag+0x6a54>
 2f6b1b3:	movups %xmm0,0x1bd28(%r14)
 2f6b1bb:	movaps -0x2f64b32(%rip),%xmm0        # 6690 <__abi_tag+0x6394>
 2f6b1c2:	movups %xmm0,0x1bd38(%r14)
 2f6b1ca:	movabs $0x3fe00a36e71a2cb0,%rax
 2f6b1d4:	mov    %rax,0x1bd48(%r14)
 2f6b1db:	xorps  %xmm2,%xmm2
 2f6b1de:	movaps %xmm2,0x1bd50(%r14)
 2f6b1e6:	movq   $0x0,0x1bd60(%r14)
 2f6b1f1:	movaps -0x2f648a8(%rip),%xmm0        # 6950 <__abi_tag+0x6654>
 2f6b1f8:	movups %xmm0,0x1bd68(%r14)
 2f6b200:	movsd  -0x2f64238(%rip),%xmm0        # 6fd0 <__abi_tag+0x6cd4>
 2f6b208:	movups %xmm0,0x1bd78(%r14)
 2f6b210:	movaps -0x2f64807(%rip),%xmm0        # 6a10 <__abi_tag+0x6714>
 2f6b217:	movups %xmm0,0x1bd88(%r14)
 2f6b21f:	xorps  %xmm0,%xmm0
 2f6b222:	movhps -0x2f64379(%rip),%xmm0        # 6eb0 <__abi_tag+0x6bb4>
 2f6b229:	movups %xmm0,0x1bd98(%r14)
 2f6b231:	movaps -0x2f64c48(%rip),%xmm0        # 65f0 <__abi_tag+0x62f4>
 2f6b238:	movups %xmm0,0x1bda8(%r14)
 2f6b240:	movsd  -0x2f643d8(%rip),%xmm0        # 6e70 <__abi_tag+0x6b74>
 2f6b248:	movups %xmm0,0x1bdb8(%r14)
 2f6b250:	movaps -0x2f64837(%rip),%xmm0        # 6a20 <__abi_tag+0x6724>
 2f6b257:	xorps  %xmm1,%xmm1
 2f6b25a:	movhps -0x2f643f1(%rip),%xmm1        # 6e70 <__abi_tag+0x6b74>
 2f6b261:	movups %xmm0,0x1bdc8(%r14)
 2f6b269:	movups %xmm1,0x1bdd8(%r14)
 2f6b271:	movups %xmm2,0x1bde8(%r14)
 2f6b279:	movabs $0x3fe0000000000000,%rax
 2f6b283:	mov    %rax,0x1bdf8(%r14)
 2f6b28a:	movaps %xmm2,0x1be10(%r14)
 2f6b292:	movaps %xmm2,0x1be00(%r14)
 2f6b29a:	movq   $0x0,0x1be20(%r14)
 2f6b2a5:	movsd  -0x2f644ad(%rip),%xmm0        # 6e00 <__abi_tag+0x6b04>
 2f6b2ad:	movups %xmm0,0x1be28(%r14)
 2f6b2b5:	movaps -0x2f64b3c(%rip),%xmm0        # 6780 <__abi_tag+0x6484>
 2f6b2bc:	movups %xmm0,0x1be38(%r14)
 2f6b2c4:	movaps -0x2f6470b(%rip),%xmm0        # 6bc0 <__abi_tag+0x68c4>
 2f6b2cb:	movups %xmm0,0x1be48(%r14)
 2f6b2d3:	movaps -0x2f6478a(%rip),%xmm0        # 6b50 <__abi_tag+0x6854>
 2f6b2da:	movups %xmm0,0x1be58(%r14)
 2f6b2e2:	movups %xmm0,0x1be68(%r14)
 2f6b2ea:	movups %xmm0,0x1be78(%r14)
 2f6b2f2:	movups %xmm0,0x1be88(%r14)
 2f6b2fa:	movups %xmm0,0x1be98(%r14)
 2f6b302:	movups %xmm0,0x1bea8(%r14)
 2f6b30a:	movups %xmm0,0x1beb8(%r14)
 2f6b312:	movups %xmm0,0x1bec8(%r14)
 2f6b31a:	movabs $0x3ff0000000000000,%rax
 2f6b324:	mov    %rax,0x1bed8(%r14)
 2f6b32b:	movl   $0x0,0x1bee0(%r14)
 2f6b336:	movups 0x18(%rsp),%xmm1
 2f6b33b:	movups %xmm1,0x1bee4(%r14)
 2f6b343:	mov    0x28(%rsp),%ecx
 2f6b347:	mov    %ecx,0x1bef4(%r14)
 2f6b34e:	movups %xmm0,0x1bef8(%r14)
 2f6b356:	mov    %rax,0x1bf08(%r14)
 2f6b35d:	movb   $0x0,0x1bf10(%r14)
 2f6b365:	movq   $0x800,0x1bf18(%r14)
 2f6b370:	mov    %rbx,0x1bf20(%r14)
 2f6b377:	movq   $0x800,0x1bf28(%r14)
 2f6b382:	movaps -0x2f64d69(%rip),%xmm0        # 6620 <__abi_tag+0x6324>
 2f6b389:	movaps %xmm0,0x1bf30(%r14)
 2f6b391:	movaps -0x2f646d8(%rip),%xmm0        # 6cc0 <__abi_tag+0x69c4>
 2f6b398:	movaps %xmm0,0x1bf40(%r14)
 2f6b3a0:	movb   $0x0,0x1bf50(%r14)
 2f6b3a8:	movups %xmm2,0x1bf58(%r14)
 2f6b3b0:	movaps -0x2f64767(%rip),%xmm0        # 6c50 <__abi_tag+0x6954>
 2f6b3b7:	movups %xmm0,0x1bf68(%r14)
 2f6b3bf:	movaps -0x2f64ba6(%rip),%xmm0        # 6820 <__abi_tag+0x6524>
 2f6b3c6:	movups %xmm0,0x1bf78(%r14)
 2f6b3ce:	movups %xmm2,0x1bf88(%r14)
 2f6b3d6:	movaps -0x2f6492d(%rip),%xmm0        # 6ab0 <__abi_tag+0x67b4>
 2f6b3dd:	movups %xmm0,0x1bf98(%r14)
 2f6b3e5:	movaps -0x2f64a3c(%rip),%xmm0        # 69b0 <__abi_tag+0x66b4>
 2f6b3ec:	movups %xmm0,0x1bfa8(%r14)
 2f6b3f4:	movaps -0x2f6493b(%rip),%xmm0        # 6ac0 <__abi_tag+0x67c4>
 2f6b3fb:	movups %xmm0,0x1bfb8(%r14)
 2f6b403:	movaps -0x2f6493a(%rip),%xmm0        # 6ad0 <__abi_tag+0x67d4>
 2f6b40a:	movups %xmm0,0x1bfc8(%r14)
 2f6b412:	mov    %r14,%rax
 2f6b415:	lea    -0x10(%rbp),%rsp
 2f6b419:	pop    %rbx
 2f6b41a:	pop    %r14
 2f6b41c:	pop    %rbp
 2f6b41d:	ret
 2f6b41e:	mov    $0x40,%edi
 2f6b423:	mov    $0x1c000,%esi
 2f6b428:	call   *0x4fe12(%rip)        # 2fbb240 <_DYNAMIC+0x278>
 2f6b42e:	mov    $0x8,%edi
 2f6b433:	mov    $0x8000,%esi
 2f6b438:	call   *0x4fe12(%rip)        # 2fbb250 <_DYNAMIC+0x288>
