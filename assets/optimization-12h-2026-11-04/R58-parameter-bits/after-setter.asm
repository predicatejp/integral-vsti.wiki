
after:     file format elf64-x86-64


Disassembly of section .text:

0000000002f658d0 <<standard::synth::Synthesizer>::set_parameters>:
 2f658d0:	push   %rbp
 2f658d1:	push   %r15
 2f658d3:	push   %r14
 2f658d5:	push   %r13
 2f658d7:	push   %r12
 2f658d9:	push   %rbx
 2f658da:	sub    $0x248,%rsp
 2f658e1:	mov    (%rdi),%r13
 2f658e4:	movdqu 0xc0(%rsi),%xmm14
 2f658ed:	movups 0xd8(%rsi),%xmm0
 2f658f4:	movaps %xmm0,0xf0(%rsp)
 2f658fc:	mov    0xe8(%rsi),%rbp
 2f65903:	movups 0xb0(%rsi),%xmm0
 2f6590a:	movaps %xmm0,(%rsp)
 2f6590e:	movups 0xa0(%rsi),%xmm0
 2f65915:	movaps %xmm0,0x10(%rsp)
 2f6591a:	movdqu 0x1bdd8(%r13),%xmm13
 2f65923:	movdqu 0x1be18(%r13),%xmm15
 2f6592c:	movdqu 0x1bd88(%r13),%xmm1
 2f65935:	movdqu 0x1bda8(%r13),%xmm3
 2f6593e:	movdqu 0x1bd98(%r13),%xmm4
 2f65947:	movdqu 0x1bd78(%r13),%xmm5
 2f65950:	movdqu 0x1bd38(%r13),%xmm6
 2f65959:	movdqu 0x1bd48(%r13),%xmm7
 2f65962:	movdqu 0x1bd58(%r13),%xmm8
 2f6596b:	movdqu 0x1bd68(%r13),%xmm9
 2f65974:	movdqu 0x1bdb8(%r13),%xmm10
 2f6597d:	movdqu 0x50(%rsi),%xmm0
 2f65982:	pxor   %xmm1,%xmm0
 2f65986:	movdqu 0x70(%rsi),%xmm2
 2f6598b:	pxor   %xmm3,%xmm2
 2f6598f:	movdqu 0x60(%rsi),%xmm3
 2f65994:	pxor   %xmm4,%xmm3
 2f65998:	movdqu 0x40(%rsi),%xmm11
 2f6599e:	pxor   %xmm5,%xmm11
 2f659a3:	movdqu (%rsi),%xmm12
 2f659a8:	pxor   %xmm6,%xmm12
 2f659ad:	movdqu 0x10(%rsi),%xmm1
 2f659b2:	pxor   %xmm7,%xmm1
 2f659b6:	movdqu 0x20(%rsi),%xmm5
 2f659bb:	pxor   %xmm8,%xmm5
 2f659c0:	movdqu 0x30(%rsi),%xmm4
 2f659c5:	pxor   %xmm9,%xmm4
 2f659ca:	movdqu 0x80(%rsi),%xmm6
 2f659d2:	pxor   %xmm10,%xmm6
 2f659d7:	movdqu 0x1bdf8(%r13),%xmm9
 2f659e0:	por    %xmm12,%xmm6
 2f659e5:	movdqa %xmm9,%xmm7
 2f659ea:	movdqa %xmm14,0x110(%rsp)
 2f659f4:	pxor   %xmm14,%xmm7
 2f659f9:	por    %xmm11,%xmm7
 2f659fe:	movdqa 0xf0(%rsp),%xmm11
 2f65a08:	pshufd $0xee,%xmm11,%xmm8
 2f65a0e:	por    %xmm6,%xmm7
 2f65a12:	movq   %rbp,%xmm12
 2f65a17:	punpcklqdq %xmm12,%xmm8
 2f65a1c:	movdqa %xmm15,0x50(%rsp)
 2f65a23:	pxor   %xmm15,%xmm8
 2f65a28:	por    %xmm3,%xmm8
 2f65a2d:	movdqa %xmm13,0x90(%rsp)
 2f65a37:	movdqa %xmm13,%xmm3
 2f65a3c:	pxor   0x10(%rsp),%xmm3
 2f65a42:	por    %xmm5,%xmm3
 2f65a46:	movdqu 0x1be28(%r13),%xmm10
 2f65a4f:	por    %xmm8,%xmm3
 2f65a54:	movdqu 0x1bde8(%r13),%xmm8
 2f65a5d:	por    %xmm7,%xmm3
 2f65a61:	movdqa %xmm8,%xmm5
 2f65a66:	movdqa (%rsp),%xmm6
 2f65a6b:	movdqa %xmm6,%xmm7
 2f65a6f:	pxor   %xmm6,%xmm5
 2f65a73:	por    %xmm4,%xmm5
 2f65a77:	movdqu 0xf0(%rsi),%xmm6
 2f65a7f:	movdqa %xmm10,%xmm4
 2f65a84:	movdqa %xmm6,0x1c0(%rsp)
 2f65a8d:	pxor   %xmm6,%xmm4
 2f65a91:	por    %xmm2,%xmm4
 2f65a95:	mov    0xd0(%rsi),%r15
 2f65a9c:	por    %xmm5,%xmm4
 2f65aa0:	movdqa %xmm11,%xmm5
 2f65aa5:	movq   %r15,%xmm6
 2f65aaa:	movdqa %xmm6,%xmm2
 2f65aae:	punpcklqdq %xmm11,%xmm2
 2f65ab3:	movdqu 0x1be08(%r13),%xmm13
 2f65abc:	pxor   %xmm13,%xmm2
 2f65ac1:	por    %xmm0,%xmm2
 2f65ac5:	movdqu 0x90(%rsi),%xmm11
 2f65ace:	movdqu 0x1bdc8(%r13),%xmm14
 2f65ad7:	movdqa %xmm14,%xmm0
 2f65adc:	pxor   %xmm11,%xmm0
 2f65ae1:	por    %xmm1,%xmm0
 2f65ae5:	por    %xmm2,%xmm0
 2f65ae9:	por    %xmm4,%xmm0
 2f65aed:	por    %xmm3,%xmm0
 2f65af1:	pshufd $0xee,%xmm0,%xmm1
 2f65af6:	por    %xmm0,%xmm1
 2f65afa:	movq   %xmm1,%rax
 2f65aff:	movdqu 0x100(%rsi),%xmm4
 2f65b07:	movdqu 0x1be38(%r13),%xmm0
 2f65b10:	pxor   %xmm4,%xmm0
 2f65b14:	movq   %xmm0,%rcx
 2f65b19:	pshufd $0xee,%xmm0,%xmm0
 2f65b1e:	movq   %xmm0,%rbx
 2f65b23:	or     %rcx,%rbx
 2f65b26:	or     %rax,%rbx
 2f65b29:	shl    %rbx
 2f65b2c:	test   %rbx,%rbx
 2f65b2f:	je     2f6878b <<standard::synth::Synthesizer>::set_parameters+0x2ebb>
 2f65b35:	mov    %rsi,%r14
 2f65b38:	lea    0x1bd38(%r13),%r12
 2f65b3f:	movsd  0x68(%rsi),%xmm1
 2f65b44:	ucomisd 0x1bda0(%r13),%xmm1
 2f65b4d:	jne    2f65b55 <<standard::synth::Synthesizer>::set_parameters+0x285>
 2f65b4f:	jnp    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65b55:	movupd 0x1be38(%r13),%xmm2
 2f65b5e:	pxor   %xmm0,%xmm0
 2f65b62:	ucomisd %xmm0,%xmm1
 2f65b66:	jne    2f65b6e <<standard::synth::Synthesizer>::set_parameters+0x29e>
 2f65b68:	jnp    2f65c52 <<standard::synth::Synthesizer>::set_parameters+0x382>
 2f65b6e:	mulsd  -0x2f5f4b6(%rip),%xmm1        # 66c0 <__abi_tag+0x63c4>
 2f65b76:	addsd  -0x2f5f516(%rip),%xmm1        # 6668 <__abi_tag+0x636c>
 2f65b7e:	divsd  -0x2f5f4ce(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f65b86:	movsd  -0x2f5f646(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f65b8e:	movdqa %xmm9,0x80(%rsp)
 2f65b98:	movdqa %xmm10,0x40(%rsp)
 2f65b9f:	movdqa %xmm6,0x30(%rsp)
 2f65ba5:	movdqa %xmm8,0xe0(%rsp)
 2f65baf:	movdqa %xmm11,0x70(%rsp)
 2f65bb6:	movdqa %xmm12,0x100(%rsp)
 2f65bc0:	movdqa %xmm13,0xb0(%rsp)
 2f65bca:	movdqa %xmm4,0xd0(%rsp)
 2f65bd3:	movdqa %xmm14,0xc0(%rsp)
 2f65bdd:	movapd %xmm2,0x120(%rsp)
 2f65be6:	call   *0x5333c(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f65bec:	movapd 0x120(%rsp),%xmm2
 2f65bf5:	movdqa 0xc0(%rsp),%xmm14
 2f65bff:	movdqa 0xd0(%rsp),%xmm4
 2f65c08:	movdqa 0xb0(%rsp),%xmm13
 2f65c12:	movdqa 0x100(%rsp),%xmm12
 2f65c1c:	movdqa 0x70(%rsp),%xmm11
 2f65c23:	movdqa 0xe0(%rsp),%xmm8
 2f65c2d:	movdqa 0x30(%rsp),%xmm6
 2f65c33:	movdqa 0x40(%rsp),%xmm10
 2f65c3a:	movdqa 0x80(%rsp),%xmm9
 2f65c44:	movdqa (%rsp),%xmm7
 2f65c49:	movdqa 0xf0(%rsp),%xmm5
 2f65c52:	movsd  %xmm0,0x1be48(%r13)
 2f65c5b:	movsd  (%r14),%xmm0
 2f65c60:	ucomisd 0x1bd38(%r13),%xmm0
 2f65c69:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65c6f:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65c75:	movsd  0x8(%r14),%xmm0
 2f65c7b:	ucomisd 0x1bd40(%r13),%xmm0
 2f65c84:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65c8a:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65c90:	movsd  0x10(%r14),%xmm0
 2f65c96:	ucomisd 0x1bd48(%r13),%xmm0
 2f65c9f:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65ca5:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cab:	movsd  0x18(%r14),%xmm0
 2f65cb1:	ucomisd 0x1bd50(%r13),%xmm0
 2f65cba:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cc0:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cc6:	movsd  0x20(%r14),%xmm0
 2f65ccc:	ucomisd 0x1bd58(%r13),%xmm0
 2f65cd5:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cdb:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65ce1:	movsd  0x28(%r14),%xmm0
 2f65ce7:	ucomisd 0x1bd60(%r13),%xmm0
 2f65cf0:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cf6:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65cfc:	movsd  0x30(%r14),%xmm0
 2f65d02:	ucomisd 0x1bd68(%r13),%xmm0
 2f65d0b:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d11:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d17:	movsd  0x38(%r14),%xmm0
 2f65d1d:	ucomisd 0x1bd70(%r13),%xmm0
 2f65d26:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d2c:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d32:	movsd  0x40(%r14),%xmm0
 2f65d38:	ucomisd 0x1bd78(%r13),%xmm0
 2f65d41:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d47:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d4d:	movsd  0x48(%r14),%xmm0
 2f65d53:	ucomisd 0x1bd80(%r13),%xmm0
 2f65d5c:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d62:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d68:	movsd  0x50(%r14),%xmm0
 2f65d6e:	ucomisd 0x1bd88(%r13),%xmm0
 2f65d77:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d7d:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d83:	movsd  0x58(%r14),%xmm0
 2f65d89:	ucomisd 0x1bd90(%r13),%xmm0
 2f65d92:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d98:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65d9e:	movsd  0x60(%r14),%xmm0
 2f65da4:	ucomisd 0x1bd98(%r13),%xmm0
 2f65dad:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65db3:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65db9:	movsd  0x70(%r14),%xmm0
 2f65dbf:	ucomisd 0x1bda8(%r13),%xmm0
 2f65dc8:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65dce:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65dd4:	movsd  0x78(%r14),%xmm0
 2f65dda:	ucomisd 0x1bdb0(%r13),%xmm0
 2f65de3:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65de9:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65def:	movsd  0x80(%r14),%xmm0
 2f65df8:	ucomisd 0x1bdb8(%r13),%xmm0
 2f65e01:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65e07:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65e0d:	pshufd $0xee,%xmm4,%xmm0
 2f65e12:	punpcklqdq %xmm0,%xmm4
 2f65e16:	movdqa 0x1c0(%rsp),%xmm0
 2f65e1f:	pshufd $0xee,%xmm0,%xmm1
 2f65e24:	cmpneqpd %xmm2,%xmm4
 2f65e29:	punpcklqdq %xmm1,%xmm0
 2f65e2d:	movdqa %xmm5,%xmm1
 2f65e31:	shufpd $0x1,%xmm12,%xmm1
 2f65e37:	pshufd $0xee,%xmm7,%xmm2
 2f65e3c:	punpcklqdq %xmm2,%xmm7
 2f65e40:	movdqa 0x10(%rsp),%xmm3
 2f65e46:	pshufd $0xee,%xmm3,%xmm2
 2f65e4b:	punpcklqdq %xmm2,%xmm3
 2f65e4f:	pshufd $0xee,%xmm11,%xmm2
 2f65e55:	punpcklqdq %xmm2,%xmm11
 2f65e5a:	cmpneqpd %xmm14,%xmm11
 2f65e60:	cmpneqpd 0x90(%rsp),%xmm3
 2f65e6a:	packssdw %xmm3,%xmm11
 2f65e6f:	cmpneqpd %xmm8,%xmm7
 2f65e75:	cmpneqpd 0x110(%rsp),%xmm9
 2f65e80:	packssdw %xmm9,%xmm7
 2f65e85:	packssdw %xmm7,%xmm11
 2f65e8a:	punpcklqdq %xmm5,%xmm6
 2f65e8e:	cmpneqpd %xmm13,%xmm6
 2f65e94:	cmpneqpd 0x50(%rsp),%xmm1
 2f65e9b:	packssdw %xmm1,%xmm6
 2f65e9f:	cmpneqpd %xmm10,%xmm0
 2f65ea5:	packssdw %xmm4,%xmm0
 2f65ea9:	packssdw %xmm0,%xmm6
 2f65ead:	packsswb %xmm6,%xmm11
 2f65eb2:	pmovmskb %xmm11,%eax
 2f65eb7:	test   %eax,%eax
 2f65eb9:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65ebb:	movsd  0x88(%r14),%xmm0
 2f65ec4:	ucomisd 0x1bdc0(%r13),%xmm0
 2f65ecd:	jne    2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65ecf:	jp     2f65ee7 <<standard::synth::Synthesizer>::set_parameters+0x617>
 2f65ed1:	mov    $0x110,%edx
 2f65ed6:	mov    %r12,%rdi
 2f65ed9:	mov    %r14,%rsi
 2f65edc:	call   *0x52f5e(%rip)        # 2fb8e40 <memcpy@GLIBC_2.14>
 2f65ee2:	jmp    2f6878b <<standard::synth::Synthesizer>::set_parameters+0x2ebb>
 2f65ee7:	mov    %r15,0x148(%rsp)
 2f65eef:	movsd  0x40(%r14),%xmm0
 2f65ef5:	movsd  0x1bd78(%r13),%xmm1
 2f65efe:	mov    $0x1,%cl
 2f65f00:	movsd  %xmm0,0xc0(%rsp)
 2f65f09:	movsd  %xmm1,0x68(%rsp)
 2f65f0f:	ucomisd %xmm1,%xmm0
 2f65f13:	mov    $0x1,%r15b
 2f65f16:	ja     2f66095 <<standard::synth::Synthesizer>::set_parameters+0x7c5>
 2f65f1c:	movsd  (%r14),%xmm0
 2f65f21:	mov    $0x1,%cl
 2f65f23:	ucomisd (%r12),%xmm0
 2f65f29:	mov    $0x1,%r15b
 2f65f2c:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f32:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f38:	movsd  0x8(%r14),%xmm0
 2f65f3e:	ucomisd 0x1bd40(%r13),%xmm0
 2f65f47:	mov    $0x1,%r15b
 2f65f4a:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f50:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f56:	movsd  0x10(%r14),%xmm0
 2f65f5c:	ucomisd 0x1bd48(%r13),%xmm0
 2f65f65:	mov    $0x1,%r15b
 2f65f68:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f6e:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f74:	movsd  0x18(%r14),%xmm0
 2f65f7a:	ucomisd 0x1bd50(%r13),%xmm0
 2f65f83:	mov    $0x1,%r15b
 2f65f86:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f88:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f8a:	movsd  0x20(%r14),%xmm0
 2f65f90:	ucomisd 0x1bd58(%r13),%xmm0
 2f65f99:	mov    $0x1,%r15b
 2f65f9c:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65f9e:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fa0:	movsd  0x28(%r14),%xmm0
 2f65fa6:	ucomisd 0x1bd60(%r13),%xmm0
 2f65faf:	mov    $0x1,%r15b
 2f65fb2:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fb4:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fb6:	movsd  0x30(%r14),%xmm0
 2f65fbc:	ucomisd 0x1bd68(%r13),%xmm0
 2f65fc5:	mov    $0x1,%r15b
 2f65fc8:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fca:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fcc:	movsd  0x38(%r14),%xmm0
 2f65fd2:	ucomisd 0x1bd70(%r13),%xmm0
 2f65fdb:	mov    $0x1,%r15b
 2f65fde:	jne    2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fe0:	jp     2f65ffb <<standard::synth::Synthesizer>::set_parameters+0x72b>
 2f65fe2:	movsd  0x1bd98(%r13),%xmm0
 2f65feb:	cmpneqsd 0x60(%r14),%xmm0
 2f65ff2:	movq   %xmm0,%r15
 2f65ff7:	and    $0x1,%r15d
 2f65ffb:	movsd  0x70(%r14),%xmm0
 2f66001:	ucomisd 0x1bda8(%r13),%xmm0
 2f6600a:	jne    2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f6600c:	jp     2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f6600e:	movsd  0x78(%r14),%xmm0
 2f66014:	ucomisd 0x1bdb0(%r13),%xmm0
 2f6601d:	jne    2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f6601f:	jp     2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f66021:	movsd  0x80(%r14),%xmm0
 2f6602a:	ucomisd 0x1bdb8(%r13),%xmm0
 2f66033:	jne    2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f66035:	jp     2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f66037:	movsd  0x88(%r14),%xmm0
 2f66040:	ucomisd 0x1bdc0(%r13),%xmm0
 2f66049:	jne    2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f6604b:	jp     2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f6604d:	movsd  0x90(%r14),%xmm0
 2f66056:	ucomisd 0x1bdc8(%r13),%xmm0
 2f6605f:	jne    2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f66061:	jp     2f6607e <<standard::synth::Synthesizer>::set_parameters+0x7ae>
 2f66063:	movsd  0x1bdd0(%r13),%xmm0
 2f6606c:	cmpneqsd 0x98(%r14),%xmm0
 2f66076:	movq   %xmm0,%rcx
 2f6607b:	and    $0x1,%ecx
 2f6607e:	movsd  0xc0(%rsp),%xmm0
 2f66087:	ucomisd 0x68(%rsp),%xmm0
 2f6608d:	jne    2f66095 <<standard::synth::Synthesizer>::set_parameters+0x7c5>
 2f6608f:	jnp    2f6628a <<standard::synth::Synthesizer>::set_parameters+0x9ba>
 2f66095:	mov    %rcx,%r12
 2f66098:	movsd  -0x2f5fb50(%rip),%xmm0        # 6550 <__abi_tag+0x6254>
 2f660a0:	mulsd  0xc0(%rsp),%xmm0
 2f660a9:	call   *0x52e81(%rip)        # 2fb8f30 <_DYNAMIC+0x348>
 2f660af:	minsd  -0x2f5fb37(%rip),%xmm0        # 6580 <__abi_tag+0x6284>
 2f660b7:	addsd  -0x2f5fba7(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f660bf:	cvttsd2si %xmm0,%rax
 2f660c4:	mov    %rax,%rcx
 2f660c7:	sar    $0x3f,%rcx
 2f660cb:	movapd %xmm0,%xmm1
 2f660cf:	subsd  -0x2f5fb9f(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f660d7:	cvttsd2si %xmm1,%rdx
 2f660dc:	and    %rcx,%rdx
 2f660df:	or     %rax,%rdx
 2f660e2:	xor    %eax,%eax
 2f660e4:	xorpd  %xmm1,%xmm1
 2f660e8:	ucomisd %xmm1,%xmm0
 2f660ec:	cmovae %rdx,%rax
 2f660f0:	ucomisd -0x2f5fcd8(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f660f8:	mov    $0xffffffffffffffff,%rdi
 2f660ff:	cmovbe %rax,%rdi
 2f66103:	mov    0x1bd20(%r13),%rax
 2f6610a:	cmp    %rax,%rdi
 2f6610d:	mov    %rax,%rsi
 2f66110:	cmova  %rdi,%rsi
 2f66114:	cmp    $0x21,%rsi
 2f66118:	jae    2f687f5 <<standard::synth::Synthesizer>::set_parameters+0x2f25>
 2f6611e:	cmp    %rax,%rdi
 2f66121:	jae    2f66230 <<standard::synth::Synthesizer>::set_parameters+0x960>
 2f66127:	imul   $0xde8,%rsi,%rax
 2f6612e:	add    %r13,%rax
 2f66131:	imul   $0xde8,%rdi,%rcx
 2f66138:	add    %r13,%rcx
 2f6613b:	xorpd  %xmm0,%xmm0
 2f6613f:	jmp    2f66195 <<standard::synth::Synthesizer>::set_parameters+0x8c5>
 2f66141:	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f66150:	movupd %xmm0,0xd78(%rcx)
 2f66158:	movupd %xmm0,0xd68(%rcx)
 2f66160:	movupd %xmm0,0xd58(%rcx)
 2f66168:	movupd %xmm0,0xd48(%rcx)
 2f66170:	movb   $0x0,0x257(%rcx)
 2f66177:	movb   $0x0,0x27f(%rcx)
 2f6617e:	movb   $0x0,0x2a7(%rcx)
 2f66185:	add    $0xde8,%rcx
 2f6618c:	cmp    %rax,%rcx
 2f6618f:	je     2f66229 <<standard::synth::Synthesizer>::set_parameters+0x959>
 2f66195:	movb   $0x0,0xde6(%rcx)
 2f6619c:	movb   $0x0,0xde4(%rcx)
 2f661a3:	movzbl 0x82(%rcx),%edx
 2f661aa:	movzbl 0x22a(%rcx),%esi
 2f661b1:	and    $0xf6,%dl
 2f661b4:	inc    %dl
 2f661b6:	mov    %dl,0x82(%rcx)
 2f661bc:	and    $0xf6,%sil
 2f661c0:	inc    %sil
 2f661c3:	mov    %sil,0x22a(%rcx)
 2f661ca:	movl   $0x0,0xdd8(%rcx)
 2f661d4:	lea    0x88(%rcx),%rdx
 2f661db:	xor    %r9d,%r9d
 2f661de:	xor    %esi,%esi
 2f661e0:	jmp    2f661fa <<standard::synth::Synthesizer>::set_parameters+0x92a>
 2f661e2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f661f0:	movupd %xmm0,0x38(%r9)
 2f661f6:	add    $0x48,%r9
 2f661fa:	test   %r9,%r9
 2f661fd:	je     2f66204 <<standard::synth::Synthesizer>::set_parameters+0x934>
 2f661ff:	cmp    %r8,%r9
 2f66202:	jne    2f661f0 <<standard::synth::Synthesizer>::set_parameters+0x920>
 2f66204:	cmp    $0x120,%rsi
 2f6620b:	je     2f66150 <<standard::synth::Synthesizer>::set_parameters+0x880>
 2f66211:	lea    (%rdx,%rsi,1),%r9
 2f66215:	lea    (%rdx,%rsi,1),%r8
 2f66219:	add    $0x90,%r8
 2f66220:	add    $0x90,%rsi
 2f66227:	jmp    2f661f0 <<standard::synth::Synthesizer>::set_parameters+0x920>
 2f66229:	mov    0x1bd20(%r13),%rax
 2f66230:	cmp    %rax,%rdi
 2f66233:	seta   %al
 2f66236:	or     %al,0x1bee1(%r13)
 2f6623d:	mov    %rdi,0x1bd20(%r13)
 2f66244:	mov    0x1bd28(%r13),%rax
 2f6624b:	cmp    %rax,%rdi
 2f6624e:	cmovb  %rdi,%rax
 2f66252:	mov    %rax,0x1bd28(%r13)
 2f66259:	test   %rdi,%rdi
 2f6625c:	je     2f68884 <<standard::synth::Synthesizer>::set_parameters+0x2fb4>
 2f66262:	mov    0x1bd18(%r13),%rax
 2f66269:	mov    %rax,%rcx
 2f6626c:	or     %rdi,%rcx
 2f6626f:	shr    $0x20,%rcx
 2f66273:	je     2f6627c <<standard::synth::Synthesizer>::set_parameters+0x9ac>
 2f66275:	xor    %edx,%edx
 2f66277:	div    %rdi
 2f6627a:	jmp    2f66280 <<standard::synth::Synthesizer>::set_parameters+0x9b0>
 2f6627c:	xor    %edx,%edx
 2f6627e:	div    %edi
 2f66280:	mov    %rdx,0x1bd18(%r13)
 2f66287:	mov    %r12,%rcx
 2f6628a:	mov    %rbp,0x138(%rsp)
 2f66292:	mov    %r14,0xa8(%rsp)
 2f6629a:	mov    %rbx,0x140(%rsp)
 2f662a2:	mov    %r15d,%eax
 2f662a5:	or     %cl,%al
 2f662a7:	je     2f672d0 <<standard::synth::Synthesizer>::set_parameters+0x1a00>
 2f662ad:	movupd 0xd20(%r13),%xmm5
 2f662b6:	movupd 0xd30(%r13),%xmm4
 2f662bf:	movsd  0xd40(%r13),%xmm6
 2f662c8:	movups 0xd98(%r13),%xmm0
 2f662d0:	movaps %xmm0,0x90(%rsp)
 2f662d8:	movupd 0xda8(%r13),%xmm3
 2f662e1:	movsd  0xdb8(%r13),%xmm0
 2f662ea:	movsd  %xmm0,0x80(%rsp)
 2f662f3:	movapd %xmm5,%xmm0
 2f662f7:	unpckhpd %xmm5,%xmm0
 2f662fb:	movapd %xmm0,0xd0(%rsp)
 2f66304:	movapd %xmm4,%xmm0
 2f66308:	unpckhpd %xmm4,%xmm0
 2f6630c:	movapd %xmm0,0x100(%rsp)
 2f66315:	test   %r15b,%r15b
 2f66318:	mov    %rcx,0x28(%rsp)
 2f6631d:	je     2f6643c <<standard::synth::Synthesizer>::set_parameters+0xb6c>
 2f66323:	movsd  -0x2f5fde3(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6632b:	movapd %xmm5,%xmm1
 2f6632f:	cmpneqpd %xmm0,%xmm1
 2f66334:	movapd %xmm4,%xmm0
 2f66338:	cmpneqpd -0x2f5fb21(%rip),%xmm0        # 6820 <__abi_tag+0x6524>
 2f66341:	shufps $0x88,%xmm0,%xmm1
 2f66345:	movmskps %xmm1,%eax
 2f66348:	mov    0xa8(%rsp),%rbx
 2f66350:	movsd  0x8(%rbx),%xmm2
 2f66355:	test   %eax,%eax
 2f66357:	jne    2f66449 <<standard::synth::Synthesizer>::set_parameters+0xb79>
 2f6635d:	ucomisd -0x2f5fded(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66365:	jne    2f66449 <<standard::synth::Synthesizer>::set_parameters+0xb79>
 2f6636b:	jp     2f66449 <<standard::synth::Synthesizer>::set_parameters+0xb79>
 2f66371:	movsd  0x10(%rbx),%xmm5
 2f66376:	movsd  0x18(%rbx),%xmm1
 2f6637b:	movsd  -0x2f5fe5b(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f66383:	ucomisd -0x2f5fe73(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f6638b:	movapd %xmm7,%xmm4
 2f6638f:	jne    2f6647b <<standard::synth::Synthesizer>::set_parameters+0xbab>
 2f66395:	jp     2f6647b <<standard::synth::Synthesizer>::set_parameters+0xbab>
 2f6639b:	ucomisd -0x2f5fe8b(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f663a3:	movapd %xmm7,0xd0(%rsp)
 2f663ac:	jne    2f66507 <<standard::synth::Synthesizer>::set_parameters+0xc37>
 2f663b2:	jp     2f66507 <<standard::synth::Synthesizer>::set_parameters+0xc37>
 2f663b8:	ucomisd -0x2f5fea8(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f663c0:	movapd %xmm7,%xmm5
 2f663c4:	jne    2f663cc <<standard::synth::Synthesizer>::set_parameters+0xafc>
 2f663c6:	jnp    2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f663cc:	mulsd  -0x2f5fd54(%rip),%xmm2        # 6680 <__abi_tag+0x6384>
 2f663d4:	movsd  -0x2f5fec4(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f663dc:	ucomisd %xmm2,%xmm0
 2f663e0:	jae    2f6661a <<standard::synth::Synthesizer>::set_parameters+0xd4a>
 2f663e6:	addsd  -0x2f5ffa6(%rip),%xmm2        # 6448 <__abi_tag+0x614c>
 2f663ee:	divsd  -0x2f5fe7e(%rip),%xmm2        # 6578 <__abi_tag+0x627c>
 2f663f6:	movsd  -0x2f5feb6(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f663fe:	movapd %xmm2,%xmm1
 2f66402:	movapd %xmm3,(%rsp)
 2f66407:	movapd %xmm4,0x30(%rsp)
 2f6640d:	call   *0x52b15(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66413:	movsd  -0x2f5fef3(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f6641b:	movapd 0x30(%rsp),%xmm4
 2f66421:	movapd (%rsp),%xmm3
 2f66426:	mov    0x28(%rsp),%rcx
 2f6642b:	movapd %xmm0,%xmm5
 2f6642f:	minsd  -0x2f5ff0f(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66437:	jmp    2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f6643c:	mov    0xa8(%rsp),%rbx
 2f66444:	jmp    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f66449:	ucomisd 0x1bd40(%r13),%xmm2
 2f66452:	jne    2f6645a <<standard::synth::Synthesizer>::set_parameters+0xb8a>
 2f66454:	jnp    2f666ce <<standard::synth::Synthesizer>::set_parameters+0xdfe>
 2f6645a:	ucomisd -0x2f5ff4a(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66462:	jne    2f665a0 <<standard::synth::Synthesizer>::set_parameters+0xcd0>
 2f66468:	jp     2f665a0 <<standard::synth::Synthesizer>::set_parameters+0xcd0>
 2f6646e:	movsd  -0x2f5ff4e(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66476:	jmp    2f666ce <<standard::synth::Synthesizer>::set_parameters+0xdfe>
 2f6647b:	mulsd  -0x2f5fe03(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66483:	movsd  -0x2f5ff73(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6648b:	ucomisd %xmm1,%xmm0
 2f6648f:	jae    2f66620 <<standard::synth::Synthesizer>::set_parameters+0xd50>
 2f66495:	addsd  -0x2f60055(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f6649d:	divsd  -0x2f5ff2d(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f664a5:	movsd  -0x2f5ff65(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f664ad:	movapd %xmm3,(%rsp)
 2f664b2:	movsd  %xmm2,0x10(%rsp)
 2f664b8:	movsd  %xmm5,0x50(%rsp)
 2f664be:	call   *0x52a64(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f664c4:	movsd  0x50(%rsp),%xmm5
 2f664ca:	movsd  -0x2f5ffaa(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f664d2:	movsd  0x10(%rsp),%xmm2
 2f664d8:	movapd (%rsp),%xmm3
 2f664dd:	mov    0x28(%rsp),%rcx
 2f664e2:	movapd %xmm0,%xmm4
 2f664e6:	minsd  -0x2f5ffc6(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f664ee:	ucomisd -0x2f5ffde(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f664f6:	movapd %xmm7,0xd0(%rsp)
 2f664ff:	jne    2f66507 <<standard::synth::Synthesizer>::set_parameters+0xc37>
 2f66501:	jnp    2f663b8 <<standard::synth::Synthesizer>::set_parameters+0xae8>
 2f66507:	mulsd  -0x2f5fe8f(%rip),%xmm5        # 6680 <__abi_tag+0x6384>
 2f6650f:	movsd  -0x2f5ffff(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66517:	ucomisd %xmm5,%xmm0
 2f6651b:	jae    2f66646 <<standard::synth::Synthesizer>::set_parameters+0xd76>
 2f66521:	addsd  -0x2f600e1(%rip),%xmm5        # 6448 <__abi_tag+0x614c>
 2f66529:	divsd  -0x2f5ffb9(%rip),%xmm5        # 6578 <__abi_tag+0x627c>
 2f66531:	movsd  -0x2f5fff1(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66539:	movapd %xmm5,%xmm1
 2f6653d:	movapd %xmm3,(%rsp)
 2f66542:	movapd %xmm4,0x30(%rsp)
 2f66548:	movsd  %xmm2,0x10(%rsp)
 2f6654e:	call   *0x529d4(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66554:	movsd  -0x2f60034(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f6655c:	movsd  0x10(%rsp),%xmm2
 2f66562:	movapd 0x30(%rsp),%xmm4
 2f66568:	movapd (%rsp),%xmm3
 2f6656d:	mov    0x28(%rsp),%rcx
 2f66572:	minsd  -0x2f60052(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f6657a:	movapd %xmm0,0xd0(%rsp)
 2f66583:	ucomisd -0x2f60073(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f6658b:	movapd %xmm7,%xmm5
 2f6658f:	jne    2f663cc <<standard::synth::Synthesizer>::set_parameters+0xafc>
 2f66595:	jnp    2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f6659b:	jmp    2f663cc <<standard::synth::Synthesizer>::set_parameters+0xafc>
 2f665a0:	mulsd  -0x2f5ff28(%rip),%xmm2        # 6680 <__abi_tag+0x6384>
 2f665a8:	movsd  -0x2f60098(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f665b0:	ucomisd %xmm2,%xmm0
 2f665b4:	jae    2f666ca <<standard::synth::Synthesizer>::set_parameters+0xdfa>
 2f665ba:	addsd  -0x2f6017a(%rip),%xmm2        # 6448 <__abi_tag+0x614c>
 2f665c2:	divsd  -0x2f60052(%rip),%xmm2        # 6578 <__abi_tag+0x627c>
 2f665ca:	movsd  -0x2f6008a(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f665d2:	movapd %xmm2,%xmm1
 2f665d6:	movapd %xmm3,(%rsp)
 2f665db:	movapd %xmm4,0x30(%rsp)
 2f665e1:	movsd  %xmm6,0xb0(%rsp)
 2f665ea:	call   *0x52938(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f665f0:	movsd  0xb0(%rsp),%xmm6
 2f665f9:	movapd 0x30(%rsp),%xmm4
 2f665ff:	movapd (%rsp),%xmm3
 2f66604:	mov    0x28(%rsp),%rcx
 2f66609:	movapd %xmm0,%xmm5
 2f6660d:	minsd  -0x2f600ed(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66615:	jmp    2f666ce <<standard::synth::Synthesizer>::set_parameters+0xdfe>
 2f6661a:	movapd %xmm2,%xmm5
 2f6661e:	jmp    2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f66620:	movapd %xmm1,%xmm4
 2f66624:	ucomisd -0x2f60114(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f6662c:	movapd %xmm7,0xd0(%rsp)
 2f66635:	jne    2f66507 <<standard::synth::Synthesizer>::set_parameters+0xc37>
 2f6663b:	jnp    2f663b8 <<standard::synth::Synthesizer>::set_parameters+0xae8>
 2f66641:	jmp    2f66507 <<standard::synth::Synthesizer>::set_parameters+0xc37>
 2f66646:	movapd %xmm5,0xd0(%rsp)
 2f6664f:	ucomisd -0x2f6013f(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66657:	movapd %xmm7,%xmm5
 2f6665b:	jne    2f663cc <<standard::synth::Synthesizer>::set_parameters+0xafc>
 2f66661:	jp     2f663cc <<standard::synth::Synthesizer>::set_parameters+0xafc>
 2f66667:	movsd  0x20(%rbx),%xmm0
 2f6666c:	movapd %xmm0,0x100(%rsp)
 2f66675:	movsd  0x28(%rbx),%xmm6
 2f6667a:	ucomisd -0x2f6016a(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f66682:	jne    2f6668f <<standard::synth::Synthesizer>::set_parameters+0xdbf>
 2f66684:	jp     2f6668f <<standard::synth::Synthesizer>::set_parameters+0xdbf>
 2f66686:	movapd %xmm7,%xmm6
 2f6668a:	jmp    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f6668f:	mulsd  -0x2f60017(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66697:	movsd  -0x2f60187(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6669f:	ucomisd %xmm6,%xmm0
 2f666a3:	jae    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f666a9:	addsd  -0x2f60269(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f666b1:	divsd  -0x2f60141(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f666b9:	movsd  -0x2f60179(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f666c1:	movapd %xmm6,%xmm1
 2f666c5:	jmp    2f668ca <<standard::synth::Synthesizer>::set_parameters+0xffa>
 2f666ca:	movapd %xmm2,%xmm5
 2f666ce:	movsd  0x10(%rbx),%xmm1
 2f666d3:	ucomisd 0x1bd48(%r13),%xmm1
 2f666dc:	jne    2f666e4 <<standard::synth::Synthesizer>::set_parameters+0xe14>
 2f666de:	jnp    2f6677c <<standard::synth::Synthesizer>::set_parameters+0xeac>
 2f666e4:	ucomisd -0x2f601d4(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f666ec:	jne    2f666fa <<standard::synth::Synthesizer>::set_parameters+0xe2a>
 2f666ee:	jp     2f666fa <<standard::synth::Synthesizer>::set_parameters+0xe2a>
 2f666f0:	movsd  -0x2f601d0(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f666f8:	jmp    2f66773 <<standard::synth::Synthesizer>::set_parameters+0xea3>
 2f666fa:	mulsd  -0x2f60082(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66702:	movsd  -0x2f601f2(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6670a:	ucomisd %xmm1,%xmm0
 2f6670e:	jae    2f6681a <<standard::synth::Synthesizer>::set_parameters+0xf4a>
 2f66714:	addsd  -0x2f602d4(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f6671c:	divsd  -0x2f601ac(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66724:	movsd  -0x2f601e4(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6672c:	movapd %xmm3,(%rsp)
 2f66731:	movapd %xmm4,0x30(%rsp)
 2f66737:	movapd %xmm5,0x70(%rsp)
 2f6673d:	movsd  %xmm6,0xb0(%rsp)
 2f66746:	call   *0x527dc(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f6674c:	movsd  0xb0(%rsp),%xmm6
 2f66755:	movapd 0x70(%rsp),%xmm5
 2f6675b:	movapd 0x30(%rsp),%xmm4
 2f66761:	movapd (%rsp),%xmm3
 2f66766:	mov    0x28(%rsp),%rcx
 2f6676b:	minsd  -0x2f6024b(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66773:	movapd %xmm0,0xd0(%rsp)
 2f6677c:	movsd  0x18(%rbx),%xmm1
 2f66781:	ucomisd 0x1bd50(%r13),%xmm1
 2f6678a:	jne    2f66792 <<standard::synth::Synthesizer>::set_parameters+0xec2>
 2f6678c:	jnp    2f66843 <<standard::synth::Synthesizer>::set_parameters+0xf73>
 2f66792:	ucomisd -0x2f60282(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f6679a:	jne    2f667ab <<standard::synth::Synthesizer>::set_parameters+0xedb>
 2f6679c:	jp     2f667ab <<standard::synth::Synthesizer>::set_parameters+0xedb>
 2f6679e:	movsd  -0x2f6027e(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f667a6:	jmp    2f66843 <<standard::synth::Synthesizer>::set_parameters+0xf73>
 2f667ab:	mulsd  -0x2f60133(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f667b3:	movsd  -0x2f602a3(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f667bb:	ucomisd %xmm1,%xmm0
 2f667bf:	jae    2f6683f <<standard::synth::Synthesizer>::set_parameters+0xf6f>
 2f667c1:	addsd  -0x2f60381(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f667c9:	divsd  -0x2f60259(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f667d1:	movsd  -0x2f60291(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f667d9:	movapd %xmm3,(%rsp)
 2f667de:	movapd %xmm5,0x70(%rsp)
 2f667e4:	movsd  %xmm6,0xb0(%rsp)
 2f667ed:	call   *0x52735(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f667f3:	movsd  0xb0(%rsp),%xmm6
 2f667fc:	movapd 0x70(%rsp),%xmm5
 2f66802:	movapd (%rsp),%xmm3
 2f66807:	mov    0x28(%rsp),%rcx
 2f6680c:	movapd %xmm0,%xmm4
 2f66810:	minsd  -0x2f602f0(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f66818:	jmp    2f66843 <<standard::synth::Synthesizer>::set_parameters+0xf73>
 2f6681a:	movapd %xmm1,0xd0(%rsp)
 2f66823:	movsd  0x18(%rbx),%xmm1
 2f66828:	ucomisd 0x1bd50(%r13),%xmm1
 2f66831:	jne    2f66792 <<standard::synth::Synthesizer>::set_parameters+0xec2>
 2f66837:	jp     2f66792 <<standard::synth::Synthesizer>::set_parameters+0xec2>
 2f6683d:	jmp    2f66843 <<standard::synth::Synthesizer>::set_parameters+0xf73>
 2f6683f:	movapd %xmm1,%xmm4
 2f66843:	movsd  0x20(%rbx),%xmm0
 2f66848:	movsd  0x28(%rbx),%xmm1
 2f6684d:	movsd  0x1bd58(%r13),%xmm2
 2f66856:	cmpneqsd %xmm0,%xmm2
 2f6685b:	andpd  %xmm2,%xmm0
 2f6685f:	andnpd 0x100(%rsp),%xmm2
 2f66868:	orpd   %xmm0,%xmm2
 2f6686c:	movapd %xmm2,0x100(%rsp)
 2f66875:	ucomisd 0x1bd60(%r13),%xmm1
 2f6687e:	jne    2f66886 <<standard::synth::Synthesizer>::set_parameters+0xfb6>
 2f66880:	jnp    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f66886:	ucomisd -0x2f60376(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f6688e:	jne    2f6689c <<standard::synth::Synthesizer>::set_parameters+0xfcc>
 2f66890:	jp     2f6689c <<standard::synth::Synthesizer>::set_parameters+0xfcc>
 2f66892:	movsd  -0x2f60372(%rip),%xmm6        # 6528 <__abi_tag+0x622c>
 2f6689a:	jmp    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f6689c:	mulsd  -0x2f60224(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f668a4:	movsd  -0x2f60394(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f668ac:	ucomisd %xmm1,%xmm0
 2f668b0:	jae    2f66905 <<standard::synth::Synthesizer>::set_parameters+0x1035>
 2f668b2:	addsd  -0x2f60472(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f668ba:	divsd  -0x2f6034a(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f668c2:	movsd  -0x2f60382(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f668ca:	movapd %xmm3,(%rsp)
 2f668cf:	movapd %xmm4,0x30(%rsp)
 2f668d5:	movapd %xmm5,0x70(%rsp)
 2f668db:	call   *0x52647(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f668e1:	movapd 0x70(%rsp),%xmm5
 2f668e7:	movapd 0x30(%rsp),%xmm4
 2f668ed:	movapd (%rsp),%xmm3
 2f668f2:	mov    0x28(%rsp),%rcx
 2f668f7:	movapd %xmm0,%xmm6
 2f668fb:	minsd  -0x2f603db(%rip),%xmm6        # 6528 <__abi_tag+0x622c>
 2f66903:	jmp    2f66909 <<standard::synth::Synthesizer>::set_parameters+0x1039>
 2f66905:	movapd %xmm1,%xmm6
 2f66909:	movsd  %xmm6,0xb0(%rsp)
 2f66912:	movapd %xmm5,0x70(%rsp)
 2f66918:	movapd %xmm4,0x30(%rsp)
 2f6691e:	movapd 0x90(%rsp),%xmm0
 2f66927:	movapd %xmm0,%xmm4
 2f6692b:	unpckhpd %xmm0,%xmm4
 2f6692f:	movapd %xmm3,%xmm5
 2f66933:	unpckhpd %xmm3,%xmm5
 2f66937:	test   %cl,%cl
 2f66939:	je     2f66a1e <<standard::synth::Synthesizer>::set_parameters+0x114e>
 2f6693f:	movsd  -0x2f603ff(%rip),%xmm2        # 6548 <__abi_tag+0x624c>
 2f66947:	movapd %xmm0,%xmm1
 2f6694b:	cmpneqpd %xmm2,%xmm1
 2f66950:	movapd %xmm3,%xmm2
 2f66954:	cmpneqpd -0x2f6013d(%rip),%xmm2        # 6820 <__abi_tag+0x6524>
 2f6695d:	shufps $0x88,%xmm2,%xmm1
 2f66961:	movmskps %xmm1,%eax
 2f66964:	movsd  0x70(%rbx),%xmm6
 2f66969:	test   %eax,%eax
 2f6696b:	movsd  0x80(%rsp),%xmm1
 2f66974:	jne    2f66a40 <<standard::synth::Synthesizer>::set_parameters+0x1170>
 2f6697a:	ucomisd -0x2f6040a(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66982:	jne    2f66a40 <<standard::synth::Synthesizer>::set_parameters+0x1170>
 2f66988:	jp     2f66a40 <<standard::synth::Synthesizer>::set_parameters+0x1170>
 2f6698e:	movsd  0x78(%rbx),%xmm4
 2f66993:	movsd  0x80(%rbx),%xmm1
 2f6699b:	movsd  -0x2f6047b(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f669a3:	ucomisd -0x2f60493(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f669ab:	movapd %xmm5,%xmm3
 2f669af:	jne    2f669b7 <<standard::synth::Synthesizer>::set_parameters+0x10e7>
 2f669b1:	jnp    2f66adf <<standard::synth::Synthesizer>::set_parameters+0x120f>
 2f669b7:	mulsd  -0x2f6033f(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f669bf:	movsd  -0x2f604af(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f669c7:	ucomisd %xmm1,%xmm0
 2f669cb:	jae    2f66adb <<standard::synth::Synthesizer>::set_parameters+0x120b>
 2f669d1:	addsd  -0x2f60591(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f669d9:	divsd  -0x2f60469(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f669e1:	movsd  -0x2f604a1(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f669e9:	movsd  %xmm6,0x10(%rsp)
 2f669ef:	movsd  %xmm4,(%rsp)
 2f669f4:	call   *0x5252e(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f669fa:	movsd  (%rsp),%xmm4
 2f669ff:	movsd  -0x2f604df(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66a07:	movsd  0x10(%rsp),%xmm6
 2f66a0d:	movapd %xmm0,%xmm3
 2f66a11:	minsd  -0x2f604f1(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66a19:	jmp    2f66adf <<standard::synth::Synthesizer>::set_parameters+0x120f>
 2f66a1e:	movapd %xmm5,0x40(%rsp)
 2f66a24:	movapd %xmm4,0xe0(%rsp)
 2f66a2d:	test   %r15b,%r15b
 2f66a30:	movapd %xmm3,(%rsp)
 2f66a35:	jne    2f66de2 <<standard::synth::Synthesizer>::set_parameters+0x1512>
 2f66a3b:	jmp    2f67172 <<standard::synth::Synthesizer>::set_parameters+0x18a2>
 2f66a40:	ucomisd 0x1bda8(%r13),%xmm6
 2f66a49:	jne    2f66a51 <<standard::synth::Synthesizer>::set_parameters+0x1181>
 2f66a4b:	jnp    2f66c1b <<standard::synth::Synthesizer>::set_parameters+0x134b>
 2f66a51:	ucomisd -0x2f60541(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f66a59:	jne    2f66a6a <<standard::synth::Synthesizer>::set_parameters+0x119a>
 2f66a5b:	jp     2f66a6a <<standard::synth::Synthesizer>::set_parameters+0x119a>
 2f66a5d:	movsd  -0x2f6053d(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66a65:	jmp    2f66c1b <<standard::synth::Synthesizer>::set_parameters+0x134b>
 2f66a6a:	mulsd  -0x2f603f2(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66a72:	movsd  -0x2f60562(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66a7a:	ucomisd %xmm6,%xmm0
 2f66a7e:	jae    2f66c17 <<standard::synth::Synthesizer>::set_parameters+0x1347>
 2f66a84:	addsd  -0x2f60644(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f66a8c:	divsd  -0x2f6051c(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66a94:	movsd  -0x2f60554(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66a9c:	movapd %xmm6,%xmm1
 2f66aa0:	movapd %xmm3,(%rsp)
 2f66aa5:	movapd %xmm4,0xe0(%rsp)
 2f66aae:	movapd %xmm5,0x40(%rsp)
 2f66ab4:	call   *0x5246e(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66aba:	movapd 0x40(%rsp),%xmm5
 2f66ac0:	movapd 0xe0(%rsp),%xmm4
 2f66ac9:	movapd (%rsp),%xmm3
 2f66ace:	minsd  -0x2f605ae(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66ad6:	jmp    2f66c1b <<standard::synth::Synthesizer>::set_parameters+0x134b>
 2f66adb:	movapd %xmm1,%xmm3
 2f66adf:	ucomisd -0x2f605cf(%rip),%xmm4        # 6518 <__abi_tag+0x621c>
 2f66ae7:	movapd %xmm5,%xmm2
 2f66aeb:	jne    2f66aef <<standard::synth::Synthesizer>::set_parameters+0x121f>
 2f66aed:	jnp    2f66b57 <<standard::synth::Synthesizer>::set_parameters+0x1287>
 2f66aef:	mulsd  -0x2f60477(%rip),%xmm4        # 6680 <__abi_tag+0x6384>
 2f66af7:	movsd  -0x2f605e7(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66aff:	ucomisd %xmm4,%xmm0
 2f66b03:	jae    2f66b53 <<standard::synth::Synthesizer>::set_parameters+0x1283>
 2f66b05:	addsd  -0x2f606c5(%rip),%xmm4        # 6448 <__abi_tag+0x614c>
 2f66b0d:	divsd  -0x2f6059d(%rip),%xmm4        # 6578 <__abi_tag+0x627c>
 2f66b15:	movsd  -0x2f605d5(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66b1d:	movapd %xmm4,%xmm1
 2f66b21:	movapd %xmm3,(%rsp)
 2f66b26:	movsd  %xmm6,0x10(%rsp)
 2f66b2c:	call   *0x523f6(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66b32:	movsd  -0x2f60612(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66b3a:	movsd  0x10(%rsp),%xmm6
 2f66b40:	movapd (%rsp),%xmm3
 2f66b45:	movapd %xmm0,%xmm2
 2f66b49:	minsd  -0x2f60629(%rip),%xmm2        # 6528 <__abi_tag+0x622c>
 2f66b51:	jmp    2f66b57 <<standard::synth::Synthesizer>::set_parameters+0x1287>
 2f66b53:	movapd %xmm4,%xmm2
 2f66b57:	ucomisd -0x2f60647(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f66b5f:	movapd %xmm5,%xmm0
 2f66b63:	movapd %xmm2,0xe0(%rsp)
 2f66b6c:	jne    2f66b70 <<standard::synth::Synthesizer>::set_parameters+0x12a0>
 2f66b6e:	jnp    2f66bc8 <<standard::synth::Synthesizer>::set_parameters+0x12f8>
 2f66b70:	mulsd  -0x2f604f8(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66b78:	movsd  -0x2f60668(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66b80:	ucomisd %xmm6,%xmm0
 2f66b84:	jae    2f66bc4 <<standard::synth::Synthesizer>::set_parameters+0x12f4>
 2f66b86:	addsd  -0x2f60746(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f66b8e:	divsd  -0x2f6061e(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66b96:	movsd  -0x2f60656(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66b9e:	movapd %xmm6,%xmm1
 2f66ba2:	movapd %xmm3,(%rsp)
 2f66ba7:	call   *0x5237b(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66bad:	movsd  -0x2f6068d(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66bb5:	movapd (%rsp),%xmm3
 2f66bba:	minsd  -0x2f6069a(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66bc2:	jmp    2f66bc8 <<standard::synth::Synthesizer>::set_parameters+0x12f8>
 2f66bc4:	movapd %xmm6,%xmm0
 2f66bc8:	movsd  0x88(%rbx),%xmm4
 2f66bd0:	movsd  0x90(%rbx),%xmm1
 2f66bd8:	ucomisd -0x2f606c8(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66be0:	movapd %xmm0,0x90(%rsp)
 2f66be9:	movapd %xmm4,0x40(%rsp)
 2f66bef:	jne    2f66d81 <<standard::synth::Synthesizer>::set_parameters+0x14b1>
 2f66bf5:	jp     2f66d81 <<standard::synth::Synthesizer>::set_parameters+0x14b1>
 2f66bfb:	movsd  %xmm5,0x80(%rsp)
 2f66c04:	test   %r15b,%r15b
 2f66c07:	movapd %xmm3,(%rsp)
 2f66c0c:	je     2f67172 <<standard::synth::Synthesizer>::set_parameters+0x18a2>
 2f66c12:	jmp    2f66de2 <<standard::synth::Synthesizer>::set_parameters+0x1512>
 2f66c17:	movapd %xmm6,%xmm0
 2f66c1b:	movapd %xmm0,0x90(%rsp)
 2f66c24:	movsd  0x78(%rbx),%xmm1
 2f66c29:	ucomisd 0x1bdb0(%r13),%xmm1
 2f66c32:	jne    2f66c36 <<standard::synth::Synthesizer>::set_parameters+0x1366>
 2f66c34:	jnp    2f66ca8 <<standard::synth::Synthesizer>::set_parameters+0x13d8>
 2f66c36:	ucomisd -0x2f60726(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66c3e:	jne    2f66c4c <<standard::synth::Synthesizer>::set_parameters+0x137c>
 2f66c40:	jp     2f66c4c <<standard::synth::Synthesizer>::set_parameters+0x137c>
 2f66c42:	movsd  -0x2f60722(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f66c4a:	jmp    2f66ca8 <<standard::synth::Synthesizer>::set_parameters+0x13d8>
 2f66c4c:	mulsd  -0x2f605d4(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66c54:	movsd  -0x2f60744(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66c5c:	ucomisd %xmm1,%xmm0
 2f66c60:	jae    2f66ca4 <<standard::synth::Synthesizer>::set_parameters+0x13d4>
 2f66c62:	addsd  -0x2f60822(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66c6a:	divsd  -0x2f606fa(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66c72:	movsd  -0x2f60732(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66c7a:	movapd %xmm3,(%rsp)
 2f66c7f:	movapd %xmm5,0x40(%rsp)
 2f66c85:	call   *0x5229d(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66c8b:	movapd 0x40(%rsp),%xmm5
 2f66c91:	movapd (%rsp),%xmm3
 2f66c96:	movapd %xmm0,%xmm4
 2f66c9a:	minsd  -0x2f6077a(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f66ca2:	jmp    2f66ca8 <<standard::synth::Synthesizer>::set_parameters+0x13d8>
 2f66ca4:	movapd %xmm1,%xmm4
 2f66ca8:	movsd  0x80(%rbx),%xmm1
 2f66cb0:	ucomisd 0x1bdb8(%r13),%xmm1
 2f66cb9:	movapd %xmm4,0xe0(%rsp)
 2f66cc2:	jne    2f66cc6 <<standard::synth::Synthesizer>::set_parameters+0x13f6>
 2f66cc4:	jnp    2f66d2e <<standard::synth::Synthesizer>::set_parameters+0x145e>
 2f66cc6:	ucomisd -0x2f607b6(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66cce:	jne    2f66cdc <<standard::synth::Synthesizer>::set_parameters+0x140c>
 2f66cd0:	jp     2f66cdc <<standard::synth::Synthesizer>::set_parameters+0x140c>
 2f66cd2:	movsd  -0x2f607b2(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66cda:	jmp    2f66d2e <<standard::synth::Synthesizer>::set_parameters+0x145e>
 2f66cdc:	mulsd  -0x2f60664(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66ce4:	movsd  -0x2f607d4(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66cec:	ucomisd %xmm1,%xmm0
 2f66cf0:	jae    2f66d2a <<standard::synth::Synthesizer>::set_parameters+0x145a>
 2f66cf2:	addsd  -0x2f608b2(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66cfa:	divsd  -0x2f6078a(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66d02:	movsd  -0x2f607c2(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66d0a:	movapd %xmm5,0x40(%rsp)
 2f66d10:	call   *0x52212(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66d16:	movapd 0x40(%rsp),%xmm5
 2f66d1c:	movapd %xmm0,%xmm3
 2f66d20:	minsd  -0x2f60800(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66d28:	jmp    2f66d2e <<standard::synth::Synthesizer>::set_parameters+0x145e>
 2f66d2a:	movapd %xmm1,%xmm3
 2f66d2e:	movsd  0x88(%rbx),%xmm0
 2f66d36:	movsd  0x90(%rbx),%xmm1
 2f66d3e:	movsd  0x1bdc0(%r13),%xmm2
 2f66d47:	cmpneqsd %xmm0,%xmm2
 2f66d4c:	andpd  %xmm2,%xmm0
 2f66d50:	andnpd %xmm5,%xmm2
 2f66d54:	orpd   %xmm0,%xmm2
 2f66d58:	ucomisd 0x1bdc8(%r13),%xmm1
 2f66d61:	movapd %xmm2,0x40(%rsp)
 2f66d67:	jne    2f66d6b <<standard::synth::Synthesizer>::set_parameters+0x149b>
 2f66d69:	jnp    2f66dd4 <<standard::synth::Synthesizer>::set_parameters+0x1504>
 2f66d6b:	ucomisd -0x2f6085b(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66d73:	jne    2f66d81 <<standard::synth::Synthesizer>::set_parameters+0x14b1>
 2f66d75:	jp     2f66d81 <<standard::synth::Synthesizer>::set_parameters+0x14b1>
 2f66d77:	movsd  -0x2f60857(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66d7f:	jmp    2f66dcb <<standard::synth::Synthesizer>::set_parameters+0x14fb>
 2f66d81:	mulsd  -0x2f60709(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66d89:	movsd  -0x2f60879(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66d91:	ucomisd %xmm1,%xmm0
 2f66d95:	jae    2f6715b <<standard::synth::Synthesizer>::set_parameters+0x188b>
 2f66d9b:	addsd  -0x2f6095b(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66da3:	divsd  -0x2f60833(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66dab:	movsd  -0x2f6086b(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66db3:	movapd %xmm3,(%rsp)
 2f66db8:	call   *0x5216a(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f66dbe:	movapd (%rsp),%xmm3
 2f66dc3:	minsd  -0x2f608a3(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66dcb:	movsd  %xmm0,0x80(%rsp)
 2f66dd4:	test   %r15b,%r15b
 2f66dd7:	movapd %xmm3,(%rsp)
 2f66ddc:	je     2f67172 <<standard::synth::Synthesizer>::set_parameters+0x18a2>
 2f66de2:	mov    0xa8(%rsp),%r12
 2f66dea:	movsd  (%r12),%xmm0
 2f66df0:	xorpd  %xmm1,%xmm1
 2f66df4:	ucomisd %xmm1,%xmm0
 2f66df8:	jb     2f688b5 <<standard::synth::Synthesizer>::set_parameters+0x2fe5>
 2f66dfe:	movsd  -0x2f608ee(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66e06:	ucomisd %xmm0,%xmm1
 2f66e0a:	jb     2f688b5 <<standard::synth::Synthesizer>::set_parameters+0x2fe5>
 2f66e10:	mulsd  -0x2f608c0(%rip),%xmm0        # 6558 <__abi_tag+0x625c>
 2f66e18:	movapd %xmm0,%xmm1
 2f66e1c:	subsd  -0x2f608ec(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f66e24:	cvttsd2si %xmm1,%rax
 2f66e29:	cvttsd2si %xmm0,%rcx
 2f66e2e:	mov    %rcx,%rdx
 2f66e31:	sar    $0x3f,%rdx
 2f66e35:	and    %rax,%rdx
 2f66e38:	or     %rcx,%rdx
 2f66e3b:	xor    %ebx,%ebx
 2f66e3d:	xorpd  %xmm1,%xmm1
 2f66e41:	ucomisd %xmm1,%xmm0
 2f66e45:	cmovb  %rbx,%rdx
 2f66e49:	ucomisd -0x2f60a31(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f66e51:	mov    $0xffffffffffffffff,%r15
 2f66e58:	cmova  %r15,%rdx
 2f66e5c:	cmp    $0x4,%rdx
 2f66e60:	mov    $0x4,%eax
 2f66e65:	cmovb  %rdx,%rax
 2f66e69:	lea    -0x7d561d(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.17870783367405526076>
 2f66e70:	movzbl (%rax,%rcx,1),%eax
 2f66e74:	mov    %al,0x10(%rsp)
 2f66e78:	movsd  0x30(%r12),%xmm0
 2f66e7f:	movsd  0x38(%r12),%xmm1
 2f66e86:	movsd  %xmm1,0x50(%rsp)
 2f66e8c:	mulsd  -0x2f608d4(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f66e94:	mov    0x52095(%rip),%r14        # 2fb8f30 <_DYNAMIC+0x348>
 2f66e9b:	call   *%r14
 2f66e9e:	movsd  %xmm0,0x120(%rsp)
 2f66ea7:	movsd  0x60(%r12),%xmm0
 2f66eae:	mulsd  -0x2f608de(%rip),%xmm0        # 65d8 <__abi_tag+0x62dc>
 2f66eb6:	call   *%r14
 2f66eb9:	minsd  -0x2f60a41(%rip),%xmm0        # 6480 <__abi_tag+0x6184>
 2f66ec1:	cvttsd2si %xmm0,%rax
 2f66ec6:	mov    %rax,%rcx
 2f66ec9:	sar    $0x3f,%rcx
 2f66ecd:	movapd %xmm0,%xmm1
 2f66ed1:	subsd  -0x2f609a1(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f66ed9:	cvttsd2si %xmm1,%rdi
 2f66ede:	xorpd  %xmm1,%xmm1
 2f66ee2:	and    %rcx,%rdi
 2f66ee5:	or     %rax,%rdi
 2f66ee8:	ucomisd %xmm1,%xmm0
 2f66eec:	cmovb  %rbx,%rdi
 2f66ef0:	ucomisd -0x2f60ad8(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f66ef8:	cmova  %r15,%rdi
 2f66efc:	cmp    $0x3,%rdi
 2f66f00:	jae    2f688ce <<standard::synth::Synthesizer>::set_parameters+0x2ffe>
 2f66f06:	mov    0x1bd20(%r13),%rsi
 2f66f0d:	cmp    $0x21,%rsi
 2f66f11:	movapd (%rsp),%xmm3
 2f66f16:	movapd 0x30(%rsp),%xmm4
 2f66f1c:	movapd 0x70(%rsp),%xmm5
 2f66f22:	movsd  0xb0(%rsp),%xmm6
 2f66f2b:	jae    2f6882f <<standard::synth::Synthesizer>::set_parameters+0x2f5f>
 2f66f31:	test   %rsi,%rsi
 2f66f34:	je     2f67172 <<standard::synth::Synthesizer>::set_parameters+0x18a2>
 2f66f3a:	movsd  0x120(%rsp),%xmm0
 2f66f43:	minsd  -0x2f60afb(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f66f4b:	addsd  -0x2f60a3b(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66f53:	maxsd  %xmm0,%xmm1
 2f66f57:	movsd  -0x2f60ae7(%rip),%xmm0        # 6478 <__abi_tag+0x617c>
 2f66f5f:	minsd  %xmm1,%xmm0
 2f66f63:	cvttsd2si %xmm0,%rbp
 2f66f68:	movsd  0x50(%rsp),%xmm1
 2f66f6e:	mulsd  -0x2f609fe(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66f76:	lea    -0x2f5dd3f(%rip),%rax        # 923e <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9d8>
 2f66f7d:	movzbl (%rdi,%rax,1),%ebx
 2f66f81:	mov    %ebp,%eax
 2f66f83:	xorps  %xmm0,%xmm0
 2f66f86:	cvtsi2sd %rax,%xmm0
 2f66f8b:	imul   $0xde8,%rsi,%r15
 2f66f92:	sqrtsd %xmm0,%xmm0
 2f66f96:	xorpd  %xmm3,%xmm3
 2f66f9a:	movsd  %xmm1,0x50(%rsp)
 2f66fa0:	cmpneqsd %xmm1,%xmm3
 2f66fa5:	movsd  -0x2f60a95(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66fad:	movapd %xmm3,%xmm2
 2f66fb1:	andnpd %xmm1,%xmm2
 2f66fb5:	andpd  %xmm0,%xmm3
 2f66fb9:	orpd   %xmm2,%xmm3
 2f66fbd:	movapd %xmm3,0x120(%rsp)
 2f66fc6:	mov    %r13,%r12
 2f66fc9:	jmp    2f670d0 <<standard::synth::Synthesizer>::set_parameters+0x1800>
 2f66fce:	xchg   %ax,%ax
 2f66fd0:	movb   $0x0,0xde6(%r12)
 2f66fd9:	lea    0xde8(%r12),%r14
 2f66fe1:	movzbl 0x10(%rsp),%eax
 2f66fe6:	mov    %al,0x254(%r12)
 2f66fee:	movups 0x150(%rsp),%xmm0
 2f66ff6:	movups 0x160(%rsp),%xmm1
 2f66ffe:	movups %xmm0,0xd20(%r12)
 2f67007:	movups %xmm1,0xd30(%r12)
 2f67010:	mov    0x170(%rsp),%rax
 2f67018:	mov    %rax,0xd40(%r12)
 2f67020:	movsd  0xd10(%r12),%xmm0
 2f6702a:	movsd  0xd18(%r12),%xmm1
 2f67034:	mov    %r12,%rdi
 2f67037:	lea    0x150(%rsp),%rsi
 2f6703f:	call   2f72140 <<standard::envelope::Envelope>::set_input>
 2f67044:	mov    %ebp,0x250(%r12)
 2f6704c:	movsd  0x50(%rsp),%xmm0
 2f67052:	movsd  %xmm0,0x230(%r12)
 2f6705c:	movzbl 0x254(%r12),%eax
 2f67065:	movsd  0xcb0(%r12),%xmm0
 2f6706f:	lea    -0x2f5de16(%rip),%rcx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9fa>
 2f67076:	mulsd  (%rcx,%rax,8),%xmm0
 2f6707b:	divsd  0x120(%rsp),%xmm0
 2f67084:	movsd  %xmm0,0xcc8(%r12)
 2f6708e:	mov    %bl,0x255(%r12)
 2f67096:	mov    %bl,0x27d(%r12)
 2f6709e:	mov    %bl,0x2a5(%r12)
 2f670a6:	mov    %r14,%r12
 2f670a9:	add    $0xfffffffffffff218,%r15
 2f670b0:	movapd (%rsp),%xmm3
 2f670b5:	movapd 0x30(%rsp),%xmm4
 2f670bb:	movapd 0x70(%rsp),%xmm5
 2f670c1:	movsd  0xb0(%rsp),%xmm6
 2f670ca:	je     2f67172 <<standard::synth::Synthesizer>::set_parameters+0x18a2>
 2f670d0:	movsd  %xmm5,0x150(%rsp)
 2f670d9:	movaps 0xd0(%rsp),%xmm0
 2f670e1:	movsd  %xmm0,0x158(%rsp)
 2f670ea:	movsd  %xmm4,0x160(%rsp)
 2f670f3:	movapd 0x100(%rsp),%xmm0
 2f670fc:	movsd  %xmm0,0x168(%rsp)
 2f67105:	movsd  %xmm6,0x170(%rsp)
 2f6710e:	cmp    %bl,0x255(%r12)
 2f67116:	jne    2f66fd0 <<standard::synth::Synthesizer>::set_parameters+0x1700>
 2f6711c:	movzbl 0x10(%rsp),%eax
 2f67121:	cmp    %al,0x254(%r12)
 2f67129:	jne    2f6714d <<standard::synth::Synthesizer>::set_parameters+0x187d>
 2f6712b:	cmp    %ebp,0x250(%r12)
 2f67133:	jne    2f6714d <<standard::synth::Synthesizer>::set_parameters+0x187d>
 2f67135:	movsd  0x230(%r12),%xmm0
 2f6713f:	ucomisd 0x50(%rsp),%xmm0
 2f67145:	jne    2f6714d <<standard::synth::Synthesizer>::set_parameters+0x187d>
 2f67147:	jnp    2f66fd9 <<standard::synth::Synthesizer>::set_parameters+0x1709>
 2f6714d:	andb   $0xfe,0xde6(%r12)
 2f67156:	jmp    2f66fd9 <<standard::synth::Synthesizer>::set_parameters+0x1709>
 2f6715b:	movsd  %xmm1,0x80(%rsp)
 2f67164:	test   %r15b,%r15b
 2f67167:	movapd %xmm3,(%rsp)
 2f6716c:	jne    2f66de2 <<standard::synth::Synthesizer>::set_parameters+0x1512>
 2f67172:	cmpb   $0x0,0x28(%rsp)
 2f67177:	je     2f672d0 <<standard::synth::Synthesizer>::set_parameters+0x1a00>
 2f6717d:	mov    0x1bd20(%r13),%rsi
 2f67184:	cmp    $0x21,%rsi
 2f67188:	jae    2f68843 <<standard::synth::Synthesizer>::set_parameters+0x2f73>
 2f6718e:	test   %rsi,%rsi
 2f67191:	movapd 0x90(%rsp),%xmm0
 2f6719a:	movsd  0x80(%rsp),%xmm1
 2f671a3:	movdqa 0xe0(%rsp),%xmm2
 2f671ac:	movdqa 0x40(%rsp),%xmm4
 2f671b2:	je     2f672d0 <<standard::synth::Synthesizer>::set_parameters+0x1a00>
 2f671b8:	mov    0xa8(%rsp),%rax
 2f671c0:	movsd  0x98(%rax),%xmm5
 2f671c8:	mulsd  -0x2f60b48(%rip),%xmm5        # 6688 <__abi_tag+0x638c>
 2f671d0:	addsd  -0x2f60d70(%rip),%xmm5        # 6468 <__abi_tag+0x616c>
 2f671d8:	movsd  %xmm5,0x10(%rsp)
 2f671de:	imul   $0xde8,%rsi,%rbx
 2f671e5:	lea    0xdc0(%r13),%r14
 2f671ec:	lea    0x1a8(%r13),%r12
 2f671f3:	xor    %ebp,%ebp
 2f671f5:	lea    0x150(%rsp),%r15
 2f671fd:	movapd %xmm0,0x90(%rsp)
 2f67206:	movsd  %xmm1,0x80(%rsp)
 2f6720f:	movdqa %xmm2,0xe0(%rsp)
 2f67218:	movdqa %xmm4,0x40(%rsp)
 2f6721e:	xchg   %ax,%ax
 2f67220:	movsd  %xmm0,0x150(%rsp)
 2f67229:	movq   %xmm2,0x158(%rsp)
 2f67232:	movsd  %xmm3,0x160(%rsp)
 2f6723b:	movq   %xmm4,0x168(%rsp)
 2f67244:	movsd  %xmm1,0x170(%rsp)
 2f6724d:	movsd  %xmm1,-0x8(%r14,%rbp,1)
 2f67254:	movups 0x160(%rsp),%xmm0
 2f6725c:	movups %xmm0,-0x18(%r14,%rbp,1)
 2f67262:	movups 0x150(%rsp),%xmm0
 2f6726a:	movups %xmm0,-0x28(%r14,%rbp,1)
 2f67270:	lea    (%r12,%rbp,1),%rdi
 2f67274:	movsd  -0xb0(%r14,%rbp,1),%xmm0
 2f6727e:	mov    %r15,%rsi
 2f67281:	movsd  -0x2f60d71(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f67289:	call   2f72140 <<standard::envelope::Envelope>::set_input>
 2f6728e:	movdqa 0x40(%rsp),%xmm4
 2f67294:	movdqa 0xe0(%rsp),%xmm2
 2f6729d:	movsd  0x80(%rsp),%xmm1
 2f672a6:	movapd 0x90(%rsp),%xmm0
 2f672af:	movapd (%rsp),%xmm3
 2f672b4:	movsd  0x10(%rsp),%xmm5
 2f672ba:	movsd  %xmm5,(%r14,%rbp,1)
 2f672c0:	add    $0xde8,%rbp
 2f672c7:	cmp    %rbp,%rbx
 2f672ca:	jne    2f67220 <<standard::synth::Synthesizer>::set_parameters+0x1950>
 2f672d0:	mov    0xa8(%rsp),%r12
 2f672d8:	movsd  0xa8(%r12),%xmm0
 2f672e2:	ucomisd 0x1bde0(%r13),%xmm0
 2f672eb:	movapd %xmm0,(%rsp)
 2f672f0:	jne    2f672f4 <<standard::synth::Synthesizer>::set_parameters+0x1a24>
 2f672f2:	jnp    2f67338 <<standard::synth::Synthesizer>::set_parameters+0x1a68>
 2f672f4:	movsd  -0x2f60d1c(%rip),%xmm1        # 65e0 <__abi_tag+0x62e4>
 2f672fc:	mulsd  %xmm0,%xmm1
 2f67300:	addsd  -0x2f60e80(%rip),%xmm1        # 6488 <__abi_tag+0x618c>
 2f67308:	divsd  -0x2f60d98(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f67310:	lea    0x1d8(%rsp),%rdi
 2f67318:	mov    $0x1,%esi
 2f6731d:	xorpd  %xmm0,%xmm0
 2f67321:	call   2f6c360 <standard::oscillator::panning_gains>
 2f67326:	movupd 0x1d8(%rsp),%xmm0
 2f6732f:	movupd %xmm0,0x1bec0(%r13)
 2f67338:	movsd  0xc0(%rsp),%xmm0
 2f67341:	ucomisd 0x68(%rsp),%xmm0
 2f67347:	movsd  0x148(%rsp),%xmm10
 2f67351:	movapd 0xf0(%rsp),%xmm8
 2f6735b:	movapd %xmm8,%xmm0
 2f67360:	unpckhpd %xmm8,%xmm0
 2f67365:	movapd %xmm0,0x50(%rsp)
 2f6736b:	movapd 0x110(%rsp),%xmm9
 2f67375:	movapd %xmm9,%xmm0
 2f6737a:	unpckhpd %xmm9,%xmm0
 2f6737f:	movapd %xmm0,0x10(%rsp)
 2f67385:	lea    0x1bd38(%r13),%rbp
 2f6738c:	movapd %xmm10,0x90(%rsp)
 2f67396:	jbe    2f673a0 <<standard::synth::Synthesizer>::set_parameters+0x1ad0>
 2f67398:	movsd  (%r12),%xmm1
 2f6739e:	jmp    2f673ca <<standard::synth::Synthesizer>::set_parameters+0x1afa>
 2f673a0:	movsd  (%r12),%xmm1
 2f673a6:	movsd  0xb0(%r12),%xmm0
 2f673b0:	ucomisd 0x1bde8(%r13),%xmm0
 2f673b9:	jne    2f673ca <<standard::synth::Synthesizer>::set_parameters+0x1afa>
 2f673bb:	jp     2f673ca <<standard::synth::Synthesizer>::set_parameters+0x1afa>
 2f673bd:	ucomisd 0x0(%rbp),%xmm1
 2f673c2:	jne    2f673ca <<standard::synth::Synthesizer>::set_parameters+0x1afa>
 2f673c4:	jnp    2f675c4 <<standard::synth::Synthesizer>::set_parameters+0x1cf4>
 2f673ca:	xorpd  %xmm0,%xmm0
 2f673ce:	ucomisd %xmm0,%xmm1
 2f673d2:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f673d8:	movsd  -0x2f60ec8(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f673e0:	ucomisd %xmm1,%xmm0
 2f673e4:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f673ea:	mulsd  -0x2f60e9a(%rip),%xmm1        # 6558 <__abi_tag+0x625c>
 2f673f2:	cvttsd2si %xmm1,%rax
 2f673f7:	mov    %rax,%rcx
 2f673fa:	sar    $0x3f,%rcx
 2f673fe:	movapd %xmm1,%xmm0
 2f67402:	subsd  -0x2f60ed2(%rip),%xmm0        # 6538 <__abi_tag+0x623c>
 2f6740a:	cvttsd2si %xmm0,%rdx
 2f6740f:	and    %rcx,%rdx
 2f67412:	or     %rax,%rdx
 2f67415:	xor    %eax,%eax
 2f67417:	xorpd  %xmm0,%xmm0
 2f6741b:	ucomisd %xmm0,%xmm1
 2f6741f:	cmovae %rdx,%rax
 2f67423:	ucomisd -0x2f6100b(%rip),%xmm1        # 6420 <__abi_tag+0x6124>
 2f6742b:	mov    $0xffffffffffffffff,%rcx
 2f67432:	cmovbe %rax,%rcx
 2f67436:	cmp    $0x4,%rcx
 2f6743a:	mov    $0x4,%eax
 2f6743f:	cmovb  %rcx,%rax
 2f67443:	lea    -0x7d5bf7(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.17870783367405526076>
 2f6744a:	movzbl (%rax,%rcx,1),%ebx
 2f6744e:	movsd  0xb0(%r12),%xmm1
 2f67458:	ucomisd %xmm0,%xmm1
 2f6745c:	jne    2f67460 <<standard::synth::Synthesizer>::set_parameters+0x1b90>
 2f6745e:	jnp    2f674a4 <<standard::synth::Synthesizer>::set_parameters+0x1bd4>
 2f67460:	mulsd  -0x2f60da8(%rip),%xmm1        # 66c0 <__abi_tag+0x63c4>
 2f67468:	addsd  -0x2f60e08(%rip),%xmm1        # 6668 <__abi_tag+0x636c>
 2f67470:	divsd  -0x2f60dc0(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f67478:	movsd  -0x2f60f38(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f67480:	call   *0x51aa2(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f67486:	movapd 0x90(%rsp),%xmm10
 2f67490:	movapd 0x110(%rsp),%xmm9
 2f6749a:	movapd 0xf0(%rsp),%xmm8
 2f674a4:	mov    0x1bd20(%r13),%rsi
 2f674ab:	cmp    $0x21,%rsi
 2f674af:	jae    2f687e1 <<standard::synth::Synthesizer>::set_parameters+0x2f11>
 2f674b5:	test   %rsi,%rsi
 2f674b8:	je     2f675b3 <<standard::synth::Synthesizer>::set_parameters+0x1ce3>
 2f674be:	movzbl %bl,%ecx
 2f674c1:	imul   $0xde8,%rsi,%rax
 2f674c8:	lea    -0x2f5e26f(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9fa>
 2f674cf:	movsd  (%rdx,%rcx,8),%xmm1
 2f674d4:	mulsd  %xmm0,%xmm1
 2f674d8:	xor    %ecx,%ecx
 2f674da:	movabs $0x3ff0000000000000,%rdx
 2f674e4:	movsd  -0x2f61054(%rip),%xmm2        # 6498 <__abi_tag+0x619c>
 2f674ec:	pxor   %xmm3,%xmm3
 2f674f0:	movsd  -0x2f60fe0(%rip),%xmm4        # 6518 <__abi_tag+0x621c>
 2f674f8:	jmp    2f6756c <<standard::synth::Synthesizer>::set_parameters+0x1c9c>
 2f674fa:	nopw   0x0(%rax,%rax,1)
 2f67500:	andb   $0xfe,0xde6(%r13,%rcx,1)
 2f67509:	mov    %bl,0x254(%r13,%rcx,1)
 2f67511:	movsd  %xmm5,0x238(%r13,%rcx,1)
 2f6751b:	mov    0x250(%r13,%rcx,1),%esi
 2f67523:	xorps  %xmm5,%xmm5
 2f67526:	cvtsi2sd %rsi,%xmm5
 2f6752b:	sqrtsd %xmm5,%xmm5
 2f6752f:	movsd  0x230(%r13,%rcx,1),%xmm6
 2f67539:	cmpneqsd %xmm3,%xmm6
 2f6753e:	movapd %xmm6,%xmm7
 2f67542:	andnpd %xmm4,%xmm7
 2f67546:	andpd  %xmm5,%xmm6
 2f6754a:	orpd   %xmm7,%xmm6
 2f6754e:	movapd %xmm1,%xmm5
 2f67552:	divsd  %xmm6,%xmm5
 2f67556:	movsd  %xmm5,0xcc8(%r13,%rcx,1)
 2f67560:	add    $0xde8,%rcx
 2f67567:	cmp    %rcx,%rax
 2f6756a:	je     2f675b3 <<standard::synth::Synthesizer>::set_parameters+0x1ce3>
 2f6756c:	movsd  %xmm0,0xcb0(%r13,%rcx,1)
 2f67576:	mov    %rdx,0xcf0(%r13,%rcx,1)
 2f6757e:	movsd  0x238(%r13,%rcx,1),%xmm6
 2f67588:	movapd %xmm6,%xmm5
 2f6758c:	minsd  %xmm2,%xmm5
 2f67590:	cmp    %bl,0x254(%r13,%rcx,1)
 2f67598:	jne    2f67500 <<standard::synth::Synthesizer>::set_parameters+0x1c30>
 2f6759e:	ucomisd %xmm5,%xmm6
 2f675a2:	jne    2f67500 <<standard::synth::Synthesizer>::set_parameters+0x1c30>
 2f675a8:	jnp    2f67509 <<standard::synth::Synthesizer>::set_parameters+0x1c39>
 2f675ae:	jmp    2f67500 <<standard::synth::Synthesizer>::set_parameters+0x1c30>
 2f675b3:	movsd  0xc0(%rsp),%xmm0
 2f675bc:	ucomisd 0x68(%rsp),%xmm0
 2f675c2:	ja     2f675db <<standard::synth::Synthesizer>::set_parameters+0x1d0b>
 2f675c4:	movsd  0x1be00(%r13),%xmm0
 2f675cd:	ucomisd 0x10(%rsp),%xmm0
 2f675d3:	jne    2f675db <<standard::synth::Synthesizer>::set_parameters+0x1d0b>
 2f675d5:	jnp    2f687a3 <<standard::synth::Synthesizer>::set_parameters+0x2ed3>
 2f675db:	movsd  0xb8(%r12),%xmm0
 2f675e5:	xorpd  %xmm1,%xmm1
 2f675e9:	ucomisd %xmm1,%xmm0
 2f675ed:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f675f3:	movsd  -0x2f610e3(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f675fb:	ucomisd %xmm0,%xmm1
 2f675ff:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f67605:	mulsd  -0x2f610b5(%rip),%xmm0        # 6558 <__abi_tag+0x625c>
 2f6760d:	cvttsd2si %xmm0,%rax
 2f67612:	mov    %rax,%rcx
 2f67615:	sar    $0x3f,%rcx
 2f67619:	movapd %xmm0,%xmm1
 2f6761d:	subsd  -0x2f610ed(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67625:	cvttsd2si %xmm1,%rdx
 2f6762a:	and    %rcx,%rdx
 2f6762d:	or     %rax,%rdx
 2f67630:	xor    %eax,%eax
 2f67632:	xorpd  %xmm1,%xmm1
 2f67636:	ucomisd %xmm1,%xmm0
 2f6763a:	cmovae %rdx,%rax
 2f6763e:	ucomisd -0x2f61226(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67646:	mov    $0xffffffffffffffff,%rcx
 2f6764d:	cmovbe %rax,%rcx
 2f67651:	cmp    $0x4,%rcx
 2f67655:	mov    $0x4,%eax
 2f6765a:	cmovb  %rcx,%rax
 2f6765e:	lea    -0x7d5e12(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.17870783367405526076>
 2f67665:	movzbl (%rax,%rcx,1),%r14d
 2f6766a:	mulpd  -0x2f60df3(%rip),%xmm9        # 6880 <__abi_tag+0x6584>
 2f67673:	addpd  -0x2f60dbc(%rip),%xmm9        # 68c0 <__abi_tag+0x65c4>
 2f6767c:	divpd  -0x2f60f25(%rip),%xmm9        # 6760 <__abi_tag+0x6464>
 2f67685:	movapd %xmm9,0x110(%rsp)
 2f6768f:	movapd %xmm9,%xmm0
 2f67694:	call   *0x5178e(%rip)        # 2fb8e28 <exp2@GLIBC_2.29>
 2f6769a:	pxor   %xmm7,%xmm7
 2f6769e:	movapd %xmm0,%xmm9
 2f676a3:	movapd 0x10(%rsp),%xmm0
 2f676a9:	ucomisd %xmm7,%xmm0
 2f676ad:	jne    2f676b1 <<standard::synth::Synthesizer>::set_parameters+0x1de1>
 2f676af:	jnp    2f676de <<standard::synth::Synthesizer>::set_parameters+0x1e0e>
 2f676b1:	movapd 0x110(%rsp),%xmm1
 2f676ba:	unpckhpd %xmm1,%xmm1
 2f676be:	movsd  -0x2f6117e(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f676c6:	movsd  %xmm9,0x10(%rsp)
 2f676cd:	call   *0x51855(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f676d3:	movsd  0x10(%rsp),%xmm9
 2f676da:	movapd %xmm0,%xmm7
 2f676de:	mov    0x1bd20(%r13),%rsi
 2f676e5:	cmp    $0x20,%rsi
 2f676e9:	ja     2f687e1 <<standard::synth::Synthesizer>::set_parameters+0x2f11>
 2f676ef:	test   %rsi,%rsi
 2f676f2:	movapd 0xf0(%rsp),%xmm8
 2f676fc:	movapd 0x90(%rsp),%xmm10
 2f67706:	je     2f67800 <<standard::synth::Synthesizer>::set_parameters+0x1f30>
 2f6770c:	movzbl %r14b,%ecx
 2f67710:	imul   $0xde8,%rsi,%rax
 2f67717:	lea    -0x2f5e4be(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9fa>
 2f6771e:	movsd  (%rdx,%rcx,8),%xmm0
 2f67723:	mulsd  %xmm7,%xmm0
 2f67727:	xor    %ecx,%ecx
 2f67729:	movsd  -0x2f61299(%rip),%xmm1        # 6498 <__abi_tag+0x619c>
 2f67731:	pxor   %xmm2,%xmm2
 2f67735:	movsd  -0x2f61225(%rip),%xmm3        # 6518 <__abi_tag+0x621c>
 2f6773d:	jmp    2f677ac <<standard::synth::Synthesizer>::set_parameters+0x1edc>
 2f6773f:	nop
 2f67740:	andb   $0xfd,0xde6(%r13,%rcx,1)
 2f67749:	mov    %r14b,0x27c(%r13,%rcx,1)
 2f67751:	movsd  %xmm4,0x260(%r13,%rcx,1)
 2f6775b:	mov    0x278(%r13,%rcx,1),%edx
 2f67763:	xorps  %xmm4,%xmm4
 2f67766:	cvtsi2sd %rdx,%xmm4
 2f6776b:	sqrtsd %xmm4,%xmm4
 2f6776f:	movsd  0x258(%r13,%rcx,1),%xmm5
 2f67779:	cmpneqsd %xmm2,%xmm5
 2f6777e:	movapd %xmm5,%xmm6
 2f67782:	andnpd %xmm3,%xmm6
 2f67786:	andpd  %xmm4,%xmm5
 2f6778a:	orpd   %xmm6,%xmm5
 2f6778e:	movapd %xmm0,%xmm4
 2f67792:	divsd  %xmm5,%xmm4
 2f67796:	movsd  %xmm4,0xcd0(%r13,%rcx,1)
 2f677a0:	add    $0xde8,%rcx
 2f677a7:	cmp    %rcx,%rax
 2f677aa:	je     2f67800 <<standard::synth::Synthesizer>::set_parameters+0x1f30>
 2f677ac:	movsd  %xmm7,0xcb8(%r13,%rcx,1)
 2f677b6:	movsd  %xmm9,0xcf8(%r13,%rcx,1)
 2f677c0:	movsd  0x238(%r13,%rcx,1),%xmm4
 2f677ca:	mulsd  %xmm9,%xmm4
 2f677cf:	minsd  %xmm1,%xmm4
 2f677d3:	cmp    %r14b,0x27c(%r13,%rcx,1)
 2f677db:	jne    2f67740 <<standard::synth::Synthesizer>::set_parameters+0x1e70>
 2f677e1:	movsd  0x260(%r13,%rcx,1),%xmm5
 2f677eb:	ucomisd %xmm4,%xmm5
 2f677ef:	jne    2f67740 <<standard::synth::Synthesizer>::set_parameters+0x1e70>
 2f677f5:	jp     2f67740 <<standard::synth::Synthesizer>::set_parameters+0x1e70>
 2f677fb:	jmp    2f67749 <<standard::synth::Synthesizer>::set_parameters+0x1e79>
 2f67800:	movsd  0xc0(%rsp),%xmm0
 2f67809:	ucomisd 0x68(%rsp),%xmm0
 2f6780f:	ja     2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67811:	movsd  0x1be18(%r13),%xmm0
 2f6781a:	ucomisd 0x50(%rsp),%xmm0
 2f67820:	jne    2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67822:	jp     2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67824:	movsd  0x1be08(%r13),%xmm0
 2f6782d:	ucomisd %xmm10,%xmm0
 2f67832:	jne    2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67834:	jp     2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67836:	movsd  0x1be10(%r13),%xmm0
 2f6783f:	ucomisd %xmm8,%xmm0
 2f67844:	jne    2f6784c <<standard::synth::Synthesizer>::set_parameters+0x1f7c>
 2f67846:	jnp    2f67a71 <<standard::synth::Synthesizer>::set_parameters+0x21a1>
 2f6784c:	xorpd  %xmm0,%xmm0
 2f67850:	ucomisd %xmm0,%xmm10
 2f67855:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f6785b:	movsd  -0x2f6134b(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f67863:	ucomisd %xmm10,%xmm0
 2f67868:	jb     2f6886b <<standard::synth::Synthesizer>::set_parameters+0x2f9b>
 2f6786e:	mulsd  -0x2f6131f(%rip),%xmm10        # 6558 <__abi_tag+0x625c>
 2f67877:	cvttsd2si %xmm10,%rax
 2f6787c:	mov    %rax,%rcx
 2f6787f:	sar    $0x3f,%rcx
 2f67883:	movapd %xmm10,%xmm0
 2f67888:	subsd  -0x2f61358(%rip),%xmm0        # 6538 <__abi_tag+0x623c>
 2f67890:	cvttsd2si %xmm0,%rdx
 2f67895:	and    %rcx,%rdx
 2f67898:	or     %rax,%rdx
 2f6789b:	xor    %eax,%eax
 2f6789d:	xorpd  %xmm0,%xmm0
 2f678a1:	ucomisd %xmm0,%xmm10
 2f678a6:	cmovae %rdx,%rax
 2f678aa:	ucomisd -0x2f61493(%rip),%xmm10        # 6420 <__abi_tag+0x6124>
 2f678b3:	mov    $0xffffffffffffffff,%rcx
 2f678ba:	cmovbe %rax,%rcx
 2f678be:	cmp    $0x4,%rcx
 2f678c2:	mov    $0x4,%eax
 2f678c7:	cmovb  %rcx,%rax
 2f678cb:	lea    -0x7d607f(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.17870783367405526076>
 2f678d2:	movzbl (%rax,%rcx,1),%r14d
 2f678d7:	mulpd  -0x2f61060(%rip),%xmm8        # 6880 <__abi_tag+0x6584>
 2f678e0:	addpd  -0x2f61029(%rip),%xmm8        # 68c0 <__abi_tag+0x65c4>
 2f678e9:	divpd  -0x2f61192(%rip),%xmm8        # 6760 <__abi_tag+0x6464>
 2f678f2:	movapd %xmm8,0xf0(%rsp)
 2f678fc:	movapd %xmm8,%xmm0
 2f67901:	call   *0x51521(%rip)        # 2fb8e28 <exp2@GLIBC_2.29>
 2f67907:	xorpd  %xmm7,%xmm7
 2f6790b:	movapd %xmm0,%xmm8
 2f67910:	movapd 0x50(%rsp),%xmm0
 2f67916:	ucomisd %xmm7,%xmm0
 2f6791a:	jne    2f6791e <<standard::synth::Synthesizer>::set_parameters+0x204e>
 2f6791c:	jnp    2f6794b <<standard::synth::Synthesizer>::set_parameters+0x207b>
 2f6791e:	movapd 0xf0(%rsp),%xmm1
 2f67927:	unpckhpd %xmm1,%xmm1
 2f6792b:	movsd  -0x2f613eb(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f67933:	movsd  %xmm8,0x10(%rsp)
 2f6793a:	call   *0x515e8(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f67940:	movsd  0x10(%rsp),%xmm8
 2f67947:	movapd %xmm0,%xmm7
 2f6794b:	mov    0x1bd20(%r13),%rsi
 2f67952:	cmp    $0x20,%rsi
 2f67956:	ja     2f687e1 <<standard::synth::Synthesizer>::set_parameters+0x2f11>
 2f6795c:	test   %rsi,%rsi
 2f6795f:	je     2f67a60 <<standard::synth::Synthesizer>::set_parameters+0x2190>
 2f67965:	movzbl %r14b,%ecx
 2f67969:	imul   $0xde8,%rsi,%rax
 2f67970:	lea    -0x2f5e717(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9fa>
 2f67977:	movsd  (%rdx,%rcx,8),%xmm0
 2f6797c:	mulsd  %xmm7,%xmm0
 2f67980:	xor    %ecx,%ecx
 2f67982:	movsd  -0x2f614f2(%rip),%xmm1        # 6498 <__abi_tag+0x619c>
 2f6798a:	pxor   %xmm2,%xmm2
 2f6798e:	movsd  -0x2f6147e(%rip),%xmm3        # 6518 <__abi_tag+0x621c>
 2f67996:	jmp    2f67a0c <<standard::synth::Synthesizer>::set_parameters+0x213c>
 2f67998:	nopl   0x0(%rax,%rax,1)
 2f679a0:	andb   $0xfb,0xde6(%r13,%rcx,1)
 2f679a9:	mov    %r14b,0x2a4(%r13,%rcx,1)
 2f679b1:	movsd  %xmm4,0x288(%r13,%rcx,1)
 2f679bb:	mov    0x2a0(%r13,%rcx,1),%edx
 2f679c3:	xorps  %xmm4,%xmm4
 2f679c6:	cvtsi2sd %rdx,%xmm4
 2f679cb:	sqrtsd %xmm4,%xmm4
 2f679cf:	movsd  0x280(%r13,%rcx,1),%xmm5
 2f679d9:	cmpneqsd %xmm2,%xmm5
 2f679de:	movapd %xmm5,%xmm6
 2f679e2:	andnpd %xmm3,%xmm6
 2f679e6:	andpd  %xmm4,%xmm5
 2f679ea:	orpd   %xmm6,%xmm5
 2f679ee:	movapd %xmm0,%xmm4
 2f679f2:	divsd  %xmm5,%xmm4
 2f679f6:	movsd  %xmm4,0xcd8(%r13,%rcx,1)
 2f67a00:	add    $0xde8,%rcx
 2f67a07:	cmp    %rcx,%rax
 2f67a0a:	je     2f67a60 <<standard::synth::Synthesizer>::set_parameters+0x2190>
 2f67a0c:	movsd  %xmm7,0xcc0(%r13,%rcx,1)
 2f67a16:	movsd  %xmm8,0xd00(%r13,%rcx,1)
 2f67a20:	movsd  0x238(%r13,%rcx,1),%xmm4
 2f67a2a:	mulsd  %xmm8,%xmm4
 2f67a2f:	minsd  %xmm1,%xmm4
 2f67a33:	cmp    %r14b,0x2a4(%r13,%rcx,1)
 2f67a3b:	jne    2f679a0 <<standard::synth::Synthesizer>::set_parameters+0x20d0>
 2f67a41:	movsd  0x288(%r13,%rcx,1),%xmm5
 2f67a4b:	ucomisd %xmm4,%xmm5
 2f67a4f:	jne    2f679a0 <<standard::synth::Synthesizer>::set_parameters+0x20d0>
 2f67a55:	jp     2f679a0 <<standard::synth::Synthesizer>::set_parameters+0x20d0>
 2f67a5b:	jmp    2f679a9 <<standard::synth::Synthesizer>::set_parameters+0x20d9>
 2f67a60:	movsd  0xc0(%rsp),%xmm0
 2f67a69:	ucomisd 0x68(%rsp),%xmm0
 2f67a6f:	ja     2f67aa5 <<standard::synth::Synthesizer>::set_parameters+0x21d5>
 2f67a71:	movsd  0x138(%rsp),%xmm0
 2f67a7a:	movsd  0x1be20(%r13),%xmm1
 2f67a83:	ucomisd %xmm0,%xmm1
 2f67a87:	jne    2f67aa5 <<standard::synth::Synthesizer>::set_parameters+0x21d5>
 2f67a89:	jp     2f67aa5 <<standard::synth::Synthesizer>::set_parameters+0x21d5>
 2f67a8b:	movsd  0x1be28(%r13),%xmm0
 2f67a94:	ucomisd 0x1c0(%rsp),%xmm0
 2f67a9d:	jne    2f67aa5 <<standard::synth::Synthesizer>::set_parameters+0x21d5>
 2f67a9f:	jnp    2f67b7b <<standard::synth::Synthesizer>::set_parameters+0x22ab>
 2f67aa5:	mov    0x1bd20(%r13),%rsi
 2f67aac:	cmp    $0x21,%rsi
 2f67ab0:	jae    2f6881b <<standard::synth::Synthesizer>::set_parameters+0x2f4b>
 2f67ab6:	test   %rsi,%rsi
 2f67ab9:	je     2f67b7b <<standard::synth::Synthesizer>::set_parameters+0x22ab>
 2f67abf:	imul   $0xde8,%rsi,%rax
 2f67ac6:	movupd 0xe8(%r12),%xmm0
 2f67ad0:	addpd  %xmm0,%xmm0
 2f67ad4:	movapd %xmm0,%xmm1
 2f67ad8:	unpckhpd %xmm0,%xmm1
 2f67adc:	xor    %ecx,%ecx
 2f67ade:	pxor   %xmm2,%xmm2
 2f67ae2:	jmp    2f67b06 <<standard::synth::Synthesizer>::set_parameters+0x2236>
 2f67ae4:	data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f67af0:	movupd %xmm0,0xce0(%r13,%rcx,1)
 2f67afa:	add    $0xde8,%rcx
 2f67b01:	cmp    %rcx,%rax
 2f67b04:	je     2f67b7b <<standard::synth::Synthesizer>::set_parameters+0x22ab>
 2f67b06:	ucomisd %xmm2,%xmm0
 2f67b0a:	setp   %dl
 2f67b0d:	setne  %sil
 2f67b11:	or     %dl,%sil
 2f67b14:	movzbl 0xde6(%r13,%rcx,1),%edx
 2f67b1d:	ucomisd 0xce0(%r13,%rcx,1),%xmm2
 2f67b27:	setp   %dil
 2f67b2b:	setne  %r8b
 2f67b2f:	or     %dil,%r8b
 2f67b32:	cmp    %r8b,%sil
 2f67b35:	je     2f67b42 <<standard::synth::Synthesizer>::set_parameters+0x2272>
 2f67b37:	and    $0xfe,%dl
 2f67b3a:	mov    %dl,0xde6(%r13,%rcx,1)
 2f67b42:	ucomisd %xmm2,%xmm1
 2f67b46:	setp   %sil
 2f67b4a:	setne  %dil
 2f67b4e:	or     %sil,%dil
 2f67b51:	ucomisd 0xce8(%r13,%rcx,1),%xmm2
 2f67b5b:	setp   %sil
 2f67b5f:	setne  %r8b
 2f67b63:	or     %sil,%r8b
 2f67b66:	cmp    %r8b,%dil
 2f67b69:	je     2f67af0 <<standard::synth::Synthesizer>::set_parameters+0x2220>
 2f67b6b:	and    $0xfd,%dl
 2f67b6e:	mov    %dl,0xde6(%r13,%rcx,1)
 2f67b76:	jmp    2f67af0 <<standard::synth::Synthesizer>::set_parameters+0x2220>
 2f67b7b:	movsd  0xa0(%r12),%xmm4
 2f67b85:	movsd  0x1bdd8(%r13),%xmm0
 2f67b8e:	movsd  %xmm0,0x50(%rsp)
 2f67b94:	ucomisd %xmm0,%xmm4
 2f67b98:	jne    2f67bf1 <<standard::synth::Synthesizer>::set_parameters+0x2321>
 2f67b9a:	jp     2f67bf1 <<standard::synth::Synthesizer>::set_parameters+0x2321>
 2f67b9c:	movapd (%rsp),%xmm3
 2f67ba1:	ucomisd 0x1bde0(%r13),%xmm3
 2f67baa:	movsd  0x38(%r12),%xmm0
 2f67bb1:	jne    2f67bfd <<standard::synth::Synthesizer>::set_parameters+0x232d>
 2f67bb3:	jp     2f67bfd <<standard::synth::Synthesizer>::set_parameters+0x232d>
 2f67bb5:	movsd  0x30(%r12),%xmm1
 2f67bbc:	ucomisd 0x1bd68(%r13),%xmm1
 2f67bc5:	jne    2f67bfd <<standard::synth::Synthesizer>::set_parameters+0x232d>
 2f67bc7:	jp     2f67bfd <<standard::synth::Synthesizer>::set_parameters+0x232d>
 2f67bc9:	xorpd  %xmm1,%xmm1
 2f67bcd:	movapd %xmm0,%xmm2
 2f67bd1:	cmpeqsd %xmm1,%xmm2
 2f67bd6:	cmpeqsd 0x1bd70(%r13),%xmm1
 2f67be0:	xorpd  %xmm2,%xmm1
 2f67be4:	movd   %xmm1,%eax
 2f67be8:	test   $0x1,%al
 2f67bea:	jne    2f67bfd <<standard::synth::Synthesizer>::set_parameters+0x232d>
 2f67bec:	jmp    2f67e20 <<standard::synth::Synthesizer>::set_parameters+0x2550>
 2f67bf1:	movsd  0x38(%r12),%xmm0
 2f67bf8:	movapd (%rsp),%xmm3
 2f67bfd:	mov    $0x1,%ebx
 2f67c02:	xorpd  %xmm1,%xmm1
 2f67c06:	ucomisd %xmm1,%xmm0
 2f67c0a:	mov    $0x1,%r15d
 2f67c10:	jne    2f67c3b <<standard::synth::Synthesizer>::set_parameters+0x236b>
 2f67c12:	jp     2f67c3b <<standard::synth::Synthesizer>::set_parameters+0x236b>
 2f67c14:	movsd  0x1bd70(%r13),%xmm0
 2f67c1d:	ucomisd %xmm1,%xmm0
 2f67c21:	jne    2f67cca <<standard::synth::Synthesizer>::set_parameters+0x23fa>
 2f67c27:	jp     2f67cca <<standard::synth::Synthesizer>::set_parameters+0x23fa>
 2f67c2d:	cmp    %rbx,%r15
 2f67c30:	je     2f67d4b <<standard::synth::Synthesizer>::set_parameters+0x247b>
 2f67c36:	jmp    2f67d70 <<standard::synth::Synthesizer>::set_parameters+0x24a0>
 2f67c3b:	movsd  0x30(%r12),%xmm0
 2f67c42:	mulsd  -0x2f6168a(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f67c4a:	movapd %xmm4,0x10(%rsp)
 2f67c50:	call   *0x512da(%rip)        # 2fb8f30 <_DYNAMIC+0x348>
 2f67c56:	movapd 0x10(%rsp),%xmm4
 2f67c5c:	movapd (%rsp),%xmm3
 2f67c61:	minsd  -0x2f61819(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f67c69:	addsd  -0x2f61759(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f67c71:	cvttsd2si %xmm0,%rax
 2f67c76:	mov    %rax,%rcx
 2f67c79:	movapd %xmm0,%xmm1
 2f67c7d:	subsd  -0x2f6174d(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67c85:	cvttsd2si %xmm1,%rdx
 2f67c8a:	xorpd  %xmm1,%xmm1
 2f67c8e:	sar    $0x3f,%rcx
 2f67c92:	and    %rcx,%rdx
 2f67c95:	or     %rax,%rdx
 2f67c98:	xor    %eax,%eax
 2f67c9a:	ucomisd %xmm1,%xmm0
 2f67c9e:	cmovae %rdx,%rax
 2f67ca2:	ucomisd -0x2f6188a(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67caa:	mov    $0xffffffffffffffff,%r15
 2f67cb1:	cmovbe %rax,%r15
 2f67cb5:	movsd  0x1bd70(%r13),%xmm0
 2f67cbe:	ucomisd %xmm1,%xmm0
 2f67cc2:	jne    2f67cca <<standard::synth::Synthesizer>::set_parameters+0x23fa>
 2f67cc4:	jnp    2f67c2d <<standard::synth::Synthesizer>::set_parameters+0x235d>
 2f67cca:	movsd  0x1bd68(%r13),%xmm0
 2f67cd3:	mulsd  -0x2f6171b(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f67cdb:	movapd %xmm4,0x10(%rsp)
 2f67ce1:	call   *0x51249(%rip)        # 2fb8f30 <_DYNAMIC+0x348>
 2f67ce7:	movapd 0x10(%rsp),%xmm4
 2f67ced:	movapd (%rsp),%xmm3
 2f67cf2:	minsd  -0x2f618aa(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f67cfa:	addsd  -0x2f617ea(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f67d02:	cvttsd2si %xmm0,%rax
 2f67d07:	mov    %rax,%rcx
 2f67d0a:	sar    $0x3f,%rcx
 2f67d0e:	movapd %xmm0,%xmm1
 2f67d12:	subsd  -0x2f617e2(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67d1a:	cvttsd2si %xmm1,%rdx
 2f67d1f:	and    %rcx,%rdx
 2f67d22:	or     %rax,%rdx
 2f67d25:	xor    %eax,%eax
 2f67d27:	xorpd  %xmm1,%xmm1
 2f67d2b:	ucomisd %xmm1,%xmm0
 2f67d2f:	cmovae %rdx,%rax
 2f67d33:	ucomisd -0x2f6191b(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67d3b:	mov    $0xffffffffffffffff,%rbx
 2f67d42:	cmovbe %rax,%rbx
 2f67d46:	cmp    %rbx,%r15
 2f67d49:	jne    2f67d70 <<standard::synth::Synthesizer>::set_parameters+0x24a0>
 2f67d4b:	ucomisd 0x1bde0(%r13),%xmm3
 2f67d54:	jne    2f67d70 <<standard::synth::Synthesizer>::set_parameters+0x24a0>
 2f67d56:	jp     2f67d70 <<standard::synth::Synthesizer>::set_parameters+0x24a0>
 2f67d58:	cmp    $0x2,%r15
 2f67d5c:	jb     2f67e20 <<standard::synth::Synthesizer>::set_parameters+0x2550>
 2f67d62:	ucomisd 0x50(%rsp),%xmm4
 2f67d68:	jne    2f67d70 <<standard::synth::Synthesizer>::set_parameters+0x24a0>
 2f67d6a:	jnp    2f67e20 <<standard::synth::Synthesizer>::set_parameters+0x2550>
 2f67d70:	unpcklpd %xmm3,%xmm4
 2f67d74:	mulpd  -0x2f614ac(%rip),%xmm4        # 68d0 <__abi_tag+0x65d4>
 2f67d7c:	addpd  -0x2f614a4(%rip),%xmm4        # 68e0 <__abi_tag+0x65e4>
 2f67d84:	divpd  -0x2f6165c(%rip),%xmm4        # 6730 <__abi_tag+0x6434>
 2f67d8c:	movapd %xmm4,%xmm1
 2f67d90:	unpckhpd %xmm4,%xmm1
 2f67d94:	lea    0x150(%rsp),%rdi
 2f67d9c:	mov    %r15,%rsi
 2f67d9f:	movapd %xmm4,%xmm0
 2f67da3:	call   2f6c360 <standard::oscillator::panning_gains>
 2f67da8:	movups 0x1b0(%rsp),%xmm0
 2f67db0:	movups %xmm0,0x1beb0(%r13)
 2f67db8:	movups 0x1a0(%rsp),%xmm0
 2f67dc0:	movups %xmm0,0x1bea0(%r13)
 2f67dc8:	movups 0x190(%rsp),%xmm0
 2f67dd0:	movups %xmm0,0x1be90(%r13)
 2f67dd8:	movupd 0x150(%rsp),%xmm0
 2f67de1:	movupd 0x160(%rsp),%xmm1
 2f67dea:	movupd 0x170(%rsp),%xmm2
 2f67df3:	movupd 0x180(%rsp),%xmm3
 2f67dfc:	movupd %xmm3,0x1be80(%r13)
 2f67e05:	movupd %xmm2,0x1be70(%r13)
 2f67e0e:	movupd %xmm1,0x1be60(%r13)
 2f67e17:	movupd %xmm0,0x1be50(%r13)
 2f67e20:	movsd  0xf8(%r12),%xmm0
 2f67e2a:	movsd  %xmm0,(%rsp)
 2f67e2f:	ucomisd 0x1be30(%r13),%xmm0
 2f67e38:	jne    2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e3a:	jp     2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e3c:	movsd  0x100(%r12),%xmm0
 2f67e46:	ucomisd 0x1be38(%r13),%xmm0
 2f67e4f:	jne    2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e51:	jp     2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e53:	movsd  0x108(%r12),%xmm0
 2f67e5d:	ucomisd 0x1be40(%r13),%xmm0
 2f67e66:	jne    2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e68:	jp     2f67e8b <<standard::synth::Synthesizer>::set_parameters+0x25bb>
 2f67e6a:	movsd  0xc0(%rsp),%xmm0
 2f67e73:	ucomisd 0x68(%rsp),%xmm0
 2f67e79:	movsd  0x48(%r12),%xmm0
 2f67e80:	jbe    2f67f72 <<standard::synth::Synthesizer>::set_parameters+0x26a2>
 2f67e86:	jmp    2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67e8b:	movsd  -0x2f618bb(%rip),%xmm0        # 65d8 <__abi_tag+0x62dc>
 2f67e93:	mulsd  (%rsp),%xmm0
 2f67e98:	call   *0x51092(%rip)        # 2fb8f30 <_DYNAMIC+0x348>
 2f67e9e:	minsd  -0x2f61a26(%rip),%xmm0        # 6480 <__abi_tag+0x6184>
 2f67ea6:	cvttsd2si %xmm0,%rax
 2f67eab:	mov    %rax,%rcx
 2f67eae:	sar    $0x3f,%rcx
 2f67eb2:	movapd %xmm0,%xmm1
 2f67eb6:	subsd  -0x2f61986(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67ebe:	cvttsd2si %xmm1,%rdx
 2f67ec3:	and    %rcx,%rdx
 2f67ec6:	or     %rax,%rdx
 2f67ec9:	xor    %eax,%eax
 2f67ecb:	xorpd  %xmm1,%xmm1
 2f67ecf:	ucomisd %xmm1,%xmm0
 2f67ed3:	cmovae %rdx,%rax
 2f67ed7:	ucomisd -0x2f61abf(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67edf:	mov    $0xffffffffffffffff,%rdi
 2f67ee6:	cmovbe %rax,%rdi
 2f67eea:	cmp    $0x3,%rdi
 2f67eee:	jae    2f688a3 <<standard::synth::Synthesizer>::set_parameters+0x2fd3>
 2f67ef4:	lea    -0x7d66ab(%rip),%rax        # 2791850 <anon.4d64a5834b53c5f908abc54b59980e39.3.llvm.17870783367405526076>
 2f67efb:	movzbl (%rdi,%rax,1),%ebx
 2f67eff:	movsd  0x100(%r12),%xmm1
 2f67f09:	movsd  0x108(%r12),%xmm0
 2f67f13:	movsd  %xmm0,0x10(%rsp)
 2f67f19:	mulsd  -0x2f61929(%rip),%xmm1        # 65f8 <__abi_tag+0x62fc>
 2f67f21:	divsd  -0x2f61871(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f67f29:	movsd  -0x2f619e9(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f67f31:	call   *0x50ff1(%rip)        # 2fb8f28 <pow@GLIBC_2.29>
 2f67f37:	movsd  %xmm0,0x1bd00(%r13)
 2f67f40:	movsd  0x10(%rsp),%xmm0
 2f67f46:	movsd  %xmm0,0x1bd08(%r13)
 2f67f4f:	mov    %bl,0x1bd10(%r13)
 2f67f56:	movsd  0xc0(%rsp),%xmm0
 2f67f5f:	ucomisd 0x68(%rsp),%xmm0
 2f67f65:	movsd  0x48(%r12),%xmm0
 2f67f6c:	ja     2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67f72:	ucomisd 0x1bd80(%r13),%xmm0
 2f67f7b:	jne    2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67f81:	jp     2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67f87:	movsd  0x50(%r12),%xmm1
 2f67f8e:	ucomisd 0x1bd88(%r13),%xmm1
 2f67f97:	jne    2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67f9d:	jp     2f680a0 <<standard::synth::Synthesizer>::set_parameters+0x27d0>
 2f67fa3:	movsd  0x58(%r12),%xmm0
 2f67faa:	ucomisd 0x1bd90(%r13),%xmm0
 2f67fb3:	jne    2f67fbb <<standard::synth::Synthesizer>::set_parameters+0x26eb>
 2f67fb5:	jnp    2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f67fbb:	mov    0x1bd20(%r13),%rsi
 2f67fc2:	cmp    $0x21,%rsi
 2f67fc6:	jae    2f68857 <<standard::synth::Synthesizer>::set_parameters+0x2f87>
 2f67fcc:	test   %rsi,%rsi
 2f67fcf:	je     2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f67fd5:	mulsd  -0x2f61a55(%rip),%xmm0        # 6588 <__abi_tag+0x628c>
 2f67fdd:	addsd  -0x2f61a75(%rip),%xmm0        # 6570 <__abi_tag+0x6274>
 2f67fe5:	imul   $0xde8,%rsi,%rsi
 2f67fec:	lea    -0xde8(%rsi),%rcx
 2f67ff3:	movabs $0x49a2cdf358049a2d,%rdx
 2f67ffd:	mov    %rcx,%rax
 2f68000:	mul    %rdx
 2f68003:	shr    $0xa,%edx
 2f68006:	inc    %edx
 2f68008:	mov    %r13,%rax
 2f6800b:	and    $0x7,%edx
 2f6800e:	je     2f68037 <<standard::synth::Synthesizer>::set_parameters+0x2767>
 2f68010:	imul   $0xde8,%rdx,%rdx
 2f68017:	mov    %r13,%rax
 2f6801a:	nopw   0x0(%rax,%rax,1)
 2f68020:	movsd  %xmm0,0xd90(%rax)
 2f68028:	add    $0xde8,%rax
 2f6802e:	add    $0xfffffffffffff218,%rdx
 2f68035:	jne    2f68020 <<standard::synth::Synthesizer>::set_parameters+0x2750>
 2f68037:	cmp    $0x6158,%rcx
 2f6803e:	jb     2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f68044:	add    %r13,%rsi
 2f68047:	nopw   0x0(%rax,%rax,1)
 2f68050:	movsd  %xmm0,0xd90(%rax)
 2f68058:	movsd  %xmm0,0x1b78(%rax)
 2f68060:	movsd  %xmm0,0x2960(%rax)
 2f68068:	movsd  %xmm0,0x3748(%rax)
 2f68070:	movsd  %xmm0,0x4530(%rax)
 2f68078:	movsd  %xmm0,0x5318(%rax)
 2f68080:	movsd  %xmm0,0x6100(%rax)
 2f68088:	movsd  %xmm0,0x6ee8(%rax)
 2f68090:	add    $0x6f40,%rax
 2f68096:	cmp    %rsi,%rax
 2f68099:	jne    2f68050 <<standard::synth::Synthesizer>::set_parameters+0x2780>
 2f6809b:	jmp    2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f680a0:	mulsd  -0x2f61ae8(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f680a8:	call   *0x50e82(%rip)        # 2fb8f30 <_DYNAMIC+0x348>
 2f680ae:	minsd  -0x2f61c66(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f680b6:	cvttsd2si %xmm0,%rax
 2f680bb:	mov    %rax,%rcx
 2f680be:	sar    $0x3f,%rcx
 2f680c2:	movapd %xmm0,%xmm1
 2f680c6:	subsd  -0x2f61b96(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f680ce:	cvttsd2si %xmm1,%rdx
 2f680d3:	and    %rcx,%rdx
 2f680d6:	or     %rax,%rdx
 2f680d9:	xor    %eax,%eax
 2f680db:	xorpd  %xmm1,%xmm1
 2f680df:	ucomisd %xmm1,%xmm0
 2f680e3:	cmovae %rdx,%rax
 2f680e7:	ucomisd -0x2f61ccf(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f680ef:	mov    $0xffffffffffffffff,%rdi
 2f680f6:	cmovbe %rax,%rdi
 2f680fa:	cmp    $0x7,%rdi
 2f680fe:	jae    2f68891 <<standard::synth::Synthesizer>::set_parameters+0x2fc1>
 2f68104:	mov    0x1bd20(%r13),%rsi
 2f6810b:	cmp    $0x21,%rsi
 2f6810f:	jae    2f68807 <<standard::synth::Synthesizer>::set_parameters+0x2f37>
 2f68115:	test   %rsi,%rsi
 2f68118:	je     2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f6811e:	lea    -0x2f5eee4(%rip),%rax        # 9241 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9db>
 2f68125:	movsd  0x50(%r12),%xmm0
 2f6812c:	movsd  0x58(%r12),%xmm1
 2f68133:	mulsd  -0x2f61b13(%rip),%xmm0        # 6628 <__abi_tag+0x632c>
 2f6813b:	addsd  -0x2f61b73(%rip),%xmm0        # 65d0 <__abi_tag+0x62d4>
 2f68143:	mulsd  -0x2f61bc3(%rip),%xmm1        # 6588 <__abi_tag+0x628c>
 2f6814b:	addsd  -0x2f61be3(%rip),%xmm1        # 6570 <__abi_tag+0x6274>
 2f68153:	movsd  %xmm1,0x10(%rsp)
 2f68159:	movzbl (%rdi,%rax,1),%ebx
 2f6815d:	imul   $0xde8,%rsi,%r14
 2f68164:	divsd  -0x2f61ba4(%rip),%xmm0        # 65c8 <__abi_tag+0x62cc>
 2f6816c:	call   *0x50cb6(%rip)        # 2fb8e28 <exp2@GLIBC_2.29>
 2f68172:	movsd  0x10(%rsp),%xmm1
 2f68178:	lea    -0xde8(%r14),%rcx
 2f6817f:	movabs $0x49a2cdf358049a2d,%rdx
 2f68189:	mov    %rcx,%rax
 2f6818c:	mul    %rdx
 2f6818f:	shr    $0xa,%edx
 2f68192:	inc    %edx
 2f68194:	mov    %r13,%rax
 2f68197:	and    $0x7,%edx
 2f6819a:	je     2f681d5 <<standard::synth::Synthesizer>::set_parameters+0x2905>
 2f6819c:	imul   $0xde8,%rdx,%rdx
 2f681a3:	mov    %r13,%rax
 2f681a6:	cs nopw 0x0(%rax,%rax,1)
 2f681b0:	mov    %bl,0xde5(%rax)
 2f681b6:	movsd  %xmm0,0xd88(%rax)
 2f681be:	movsd  %xmm1,0xd90(%rax)
 2f681c6:	add    $0xde8,%rax
 2f681cc:	add    $0xfffffffffffff218,%rdx
 2f681d3:	jne    2f681b0 <<standard::synth::Synthesizer>::set_parameters+0x28e0>
 2f681d5:	cmp    $0x6158,%rcx
 2f681dc:	jb     2f682af <<standard::synth::Synthesizer>::set_parameters+0x29df>
 2f681e2:	add    %r13,%r14
 2f681e5:	data16 cs nopw 0x0(%rax,%rax,1)
 2f681f0:	mov    %bl,0xde5(%rax)
 2f681f6:	movsd  %xmm0,0xd88(%rax)
 2f681fe:	movsd  %xmm1,0xd90(%rax)
 2f68206:	mov    %bl,0x1bcd(%rax)
 2f6820c:	movsd  %xmm0,0x1b70(%rax)
 2f68214:	movsd  %xmm1,0x1b78(%rax)
 2f6821c:	mov    %bl,0x29b5(%rax)
 2f68222:	movsd  %xmm0,0x2958(%rax)
 2f6822a:	movsd  %xmm1,0x2960(%rax)
 2f68232:	mov    %bl,0x379d(%rax)
 2f68238:	movsd  %xmm0,0x3740(%rax)
 2f68240:	movsd  %xmm1,0x3748(%rax)
 2f68248:	mov    %bl,0x4585(%rax)
 2f6824e:	movsd  %xmm0,0x4528(%rax)
 2f68256:	movsd  %xmm1,0x4530(%rax)
 2f6825e:	mov    %bl,0x536d(%rax)
 2f68264:	movsd  %xmm0,0x5310(%rax)
 2f6826c:	movsd  %xmm1,0x5318(%rax)
 2f68274:	mov    %bl,0x6155(%rax)
 2f6827a:	movsd  %xmm0,0x60f8(%rax)
 2f68282:	movsd  %xmm1,0x6100(%rax)
 2f6828a:	mov    %bl,0x6f3d(%rax)
 2f68290:	movsd  %xmm0,0x6ee0(%rax)
 2f68298:	movsd  %xmm1,0x6ee8(%rax)
 2f682a0:	add    $0x6f40,%rax
 2f682a6:	cmp    %r14,%rax
 2f682a9:	jne    2f681f0 <<standard::synth::Synthesizer>::set_parameters+0x2920>
 2f682af:	movsd  0x1be30(%r13),%xmm0
 2f682b8:	movsd  %xmm0,0x10(%rsp)
 2f682be:	mov    $0x110,%edx
 2f682c3:	mov    %rbp,%rdi
 2f682c6:	mov    %r12,%rsi
 2f682c9:	call   *0x50b71(%rip)        # 2fb8e40 <memcpy@GLIBC_2.14>
 2f682cf:	movsd  (%rsp),%xmm0
 2f682d4:	ucomisd 0x10(%rsp),%xmm0
 2f682da:	mov    0x140(%rsp),%rbx
 2f682e2:	jne    2f682ea <<standard::synth::Synthesizer>::set_parameters+0x2a1a>
 2f682e4:	jnp    2f6878b <<standard::synth::Synthesizer>::set_parameters+0x2ebb>
 2f682ea:	cmpb   $0x0,0x1bee0(%r13)
 2f682f2:	jne    2f6878b <<standard::synth::Synthesizer>::set_parameters+0x2ebb>
 2f682f8:	movzbl 0x1bd10(%r13),%eax
 2f68300:	mov    %al,0x1bee2(%r13)
 2f68307:	xorpd  %xmm0,%xmm0
 2f6830b:	movupd %xmm0,0xd48(%r13)
 2f68314:	movupd %xmm0,0xd58(%r13)
 2f6831d:	movupd %xmm0,0xd68(%r13)
 2f68326:	movupd %xmm0,0xd78(%r13)
 2f6832f:	movupd %xmm0,0x1b30(%r13)
 2f68338:	movupd %xmm0,0x1b40(%r13)
 2f68341:	movupd %xmm0,0x1b50(%r13)
 2f6834a:	movupd %xmm0,0x1b60(%r13)
 2f68353:	movupd %xmm0,0x2918(%r13)
 2f6835c:	movupd %xmm0,0x2928(%r13)
 2f68365:	movupd %xmm0,0x2938(%r13)
 2f6836e:	movupd %xmm0,0x2948(%r13)
 2f68377:	movupd %xmm0,0x3700(%r13)
 2f68380:	movupd %xmm0,0x3710(%r13)
 2f68389:	movupd %xmm0,0x3720(%r13)
 2f68392:	movupd %xmm0,0x3730(%r13)
 2f6839b:	movupd %xmm0,0x4518(%r13)
 2f683a4:	movupd %xmm0,0x4508(%r13)
 2f683ad:	movupd %xmm0,0x44f8(%r13)
 2f683b6:	movupd %xmm0,0x44e8(%r13)
 2f683bf:	movupd %xmm0,0x5300(%r13)
 2f683c8:	movupd %xmm0,0x52f0(%r13)
 2f683d1:	movupd %xmm0,0x52e0(%r13)
 2f683da:	movupd %xmm0,0x52d0(%r13)
 2f683e3:	movupd %xmm0,0x60e8(%r13)
 2f683ec:	movupd %xmm0,0x60d8(%r13)
 2f683f5:	movupd %xmm0,0x60c8(%r13)
 2f683fe:	movupd %xmm0,0x60b8(%r13)
 2f68407:	movupd %xmm0,0x6ed0(%r13)
 2f68410:	movupd %xmm0,0x6ec0(%r13)
 2f68419:	movupd %xmm0,0x6eb0(%r13)
 2f68422:	movupd %xmm0,0x6ea0(%r13)
 2f6842b:	movupd %xmm0,0x7cb8(%r13)
 2f68434:	movupd %xmm0,0x7ca8(%r13)
 2f6843d:	movupd %xmm0,0x7c98(%r13)
 2f68446:	movupd %xmm0,0x7c88(%r13)
 2f6844f:	movupd %xmm0,0x8aa0(%r13)
 2f68458:	movupd %xmm0,0x8a90(%r13)
 2f68461:	movupd %xmm0,0x8a80(%r13)
 2f6846a:	movupd %xmm0,0x8a70(%r13)
 2f68473:	movupd %xmm0,0x9888(%r13)
 2f6847c:	movupd %xmm0,0x9878(%r13)
 2f68485:	movupd %xmm0,0x9868(%r13)
 2f6848e:	movupd %xmm0,0x9858(%r13)
 2f68497:	movupd %xmm0,0xa670(%r13)
 2f684a0:	movupd %xmm0,0xa660(%r13)
 2f684a9:	movupd %xmm0,0xa650(%r13)
 2f684b2:	movupd %xmm0,0xa640(%r13)
 2f684bb:	movupd %xmm0,0xb458(%r13)
 2f684c4:	movupd %xmm0,0xb448(%r13)
 2f684cd:	movupd %xmm0,0xb438(%r13)
 2f684d6:	movupd %xmm0,0xb428(%r13)
 2f684df:	movupd %xmm0,0xc240(%r13)
 2f684e8:	movupd %xmm0,0xc230(%r13)
 2f684f1:	movupd %xmm0,0xc220(%r13)
 2f684fa:	movupd %xmm0,0xc210(%r13)
 2f68503:	movupd %xmm0,0xd028(%r13)
 2f6850c:	movupd %xmm0,0xd018(%r13)
 2f68515:	movupd %xmm0,0xd008(%r13)
 2f6851e:	movupd %xmm0,0xcff8(%r13)
 2f68527:	movupd %xmm0,0xde10(%r13)
 2f68530:	movupd %xmm0,0xde00(%r13)
 2f68539:	movupd %xmm0,0xddf0(%r13)
 2f68542:	movupd %xmm0,0xdde0(%r13)
 2f6854b:	movupd %xmm0,0xebf8(%r13)
 2f68554:	movupd %xmm0,0xebe8(%r13)
 2f6855d:	movupd %xmm0,0xebd8(%r13)
 2f68566:	movupd %xmm0,0xebc8(%r13)
 2f6856f:	movupd %xmm0,0xf9e0(%r13)
 2f68578:	movupd %xmm0,0xf9d0(%r13)
 2f68581:	movupd %xmm0,0xf9c0(%r13)
 2f6858a:	movupd %xmm0,0xf9b0(%r13)
 2f68593:	movupd %xmm0,0x107c8(%r13)
 2f6859c:	movupd %xmm0,0x107b8(%r13)
 2f685a5:	movupd %xmm0,0x107a8(%r13)
 2f685ae:	movupd %xmm0,0x10798(%r13)
 2f685b7:	movupd %xmm0,0x115b0(%r13)
 2f685c0:	movupd %xmm0,0x115a0(%r13)
 2f685c9:	movupd %xmm0,0x11590(%r13)
 2f685d2:	movupd %xmm0,0x11580(%r13)
 2f685db:	movupd %xmm0,0x12398(%r13)
 2f685e4:	movupd %xmm0,0x12388(%r13)
 2f685ed:	movupd %xmm0,0x12378(%r13)
 2f685f6:	movupd %xmm0,0x12368(%r13)
 2f685ff:	movupd %xmm0,0x13180(%r13)
 2f68608:	movupd %xmm0,0x13170(%r13)
 2f68611:	movupd %xmm0,0x13160(%r13)
 2f6861a:	movupd %xmm0,0x13150(%r13)
 2f68623:	movupd %xmm0,0x13f68(%r13)
 2f6862c:	movupd %xmm0,0x13f58(%r13)
 2f68635:	movupd %xmm0,0x13f48(%r13)
 2f6863e:	movupd %xmm0,0x13f38(%r13)
 2f68647:	movupd %xmm0,0x14d50(%r13)
 2f68650:	movupd %xmm0,0x14d40(%r13)
 2f68659:	movupd %xmm0,0x14d30(%r13)
 2f68662:	movupd %xmm0,0x14d20(%r13)
 2f6866b:	movupd %xmm0,0x15b38(%r13)
 2f68674:	movupd %xmm0,0x15b28(%r13)
 2f6867d:	movupd %xmm0,0x15b18(%r13)
 2f68686:	movupd %xmm0,0x15b08(%r13)
 2f6868f:	movupd %xmm0,0x16920(%r13)
 2f68698:	movupd %xmm0,0x16910(%r13)
 2f686a1:	movupd %xmm0,0x16900(%r13)
 2f686aa:	movupd %xmm0,0x168f0(%r13)
 2f686b3:	movupd %xmm0,0x17708(%r13)
 2f686bc:	movupd %xmm0,0x176f8(%r13)
 2f686c5:	movupd %xmm0,0x176e8(%r13)
 2f686ce:	movupd %xmm0,0x176d8(%r13)
 2f686d7:	movupd %xmm0,0x184f0(%r13)
 2f686e0:	movupd %xmm0,0x184e0(%r13)
 2f686e9:	movupd %xmm0,0x184d0(%r13)
 2f686f2:	movupd %xmm0,0x184c0(%r13)
 2f686fb:	movupd %xmm0,0x192d8(%r13)
 2f68704:	movupd %xmm0,0x192c8(%r13)
 2f6870d:	movupd %xmm0,0x192b8(%r13)
 2f68716:	movupd %xmm0,0x192a8(%r13)
 2f6871f:	movupd %xmm0,0x1a0c0(%r13)
 2f68728:	movupd %xmm0,0x1a0b0(%r13)
 2f68731:	movupd %xmm0,0x1a0a0(%r13)
 2f6873a:	movupd %xmm0,0x1a090(%r13)
 2f68743:	movupd %xmm0,0x1aea8(%r13)
 2f6874c:	movupd %xmm0,0x1ae98(%r13)
 2f68755:	movupd %xmm0,0x1ae88(%r13)
 2f6875e:	movupd %xmm0,0x1ae78(%r13)
 2f68767:	movupd %xmm0,0x1bc90(%r13)
 2f68770:	movupd %xmm0,0x1bc80(%r13)
 2f68779:	movupd %xmm0,0x1bc70(%r13)
 2f68782:	movupd %xmm0,0x1bc60(%r13)
 2f6878b:	test   %rbx,%rbx
 2f6878e:	setne  %al
 2f68791:	add    $0x248,%rsp
 2f68798:	pop    %rbx
 2f68799:	pop    %r12
 2f6879b:	pop    %r13
 2f6879d:	pop    %r14
 2f6879f:	pop    %r15
 2f687a1:	pop    %rbp
 2f687a2:	ret
 2f687a3:	movsd  0xb8(%r12),%xmm0
 2f687ad:	ucomisd 0x1bdf0(%r13),%xmm0
 2f687b6:	jne    2f675e5 <<standard::synth::Synthesizer>::set_parameters+0x1d15>
 2f687bc:	jp     2f675e5 <<standard::synth::Synthesizer>::set_parameters+0x1d15>
 2f687c2:	movsd  0x1bdf8(%r13),%xmm1
 2f687cb:	ucomisd %xmm9,%xmm1
 2f687d0:	jne    2f675e5 <<standard::synth::Synthesizer>::set_parameters+0x1d15>
 2f687d6:	jp     2f675e5 <<standard::synth::Synthesizer>::set_parameters+0x1d15>
 2f687dc:	jmp    2f67811 <<standard::synth::Synthesizer>::set_parameters+0x1f41>
 2f687e1:	lea    0x4dde8(%rip),%rcx        # 2fb65d0 <__frame_dummy_init_array_entry+0x3c0>
 2f687e8:	mov    $0x20,%edx
 2f687ed:	xor    %edi,%edi
 2f687ef:	call   *0x50643(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f687f5:	lea    0x4de1c(%rip),%rcx        # 2fb6618 <__frame_dummy_init_array_entry+0x408>
 2f687fc:	mov    $0x20,%edx
 2f68801:	call   *0x50631(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f68807:	lea    0x4dd7a(%rip),%rcx        # 2fb6588 <__frame_dummy_init_array_entry+0x378>
 2f6880e:	mov    $0x20,%edx
 2f68813:	xor    %edi,%edi
 2f68815:	call   *0x5061d(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f6881b:	lea    0x4dd7e(%rip),%rcx        # 2fb65a0 <__frame_dummy_init_array_entry+0x390>
 2f68822:	mov    $0x20,%edx
 2f68827:	xor    %edi,%edi
 2f68829:	call   *0x50609(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f6882f:	lea    0x4ddca(%rip),%rcx        # 2fb6600 <__frame_dummy_init_array_entry+0x3f0>
 2f68836:	mov    $0x20,%edx
 2f6883b:	xor    %edi,%edi
 2f6883d:	call   *0x505f5(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f68843:	lea    0x4dd9e(%rip),%rcx        # 2fb65e8 <__frame_dummy_init_array_entry+0x3d8>
 2f6884a:	mov    $0x20,%edx
 2f6884f:	xor    %edi,%edi
 2f68851:	call   *0x505e1(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f68857:	lea    0x4dcfa(%rip),%rcx        # 2fb6558 <__frame_dummy_init_array_entry+0x348>
 2f6885e:	mov    $0x20,%edx
 2f68863:	xor    %edi,%edi
 2f68865:	call   *0x505cd(%rip)        # 2fb8e38 <_DYNAMIC+0x250>
 2f6886b:	lea    -0x2f5f62a(%rip),%rdi        # 9248 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.17870783367405526076+0x9e2>
 2f68872:	lea    0x4dd3f(%rip),%rdx        # 2fb65b8 <__frame_dummy_init_array_entry+0x3a8>
 2f68879:	mov    $0x12,%esi
 2f6887e:	call   *0x5067c(%rip)        # 2fb8f00 <_DYNAMIC+0x318>
 2f68884:	lea    0x4dc85(%rip),%rdi        # 2fb6510 <__frame_dummy_init_array_entry+0x300>
 2f6888b:	call   *0x5067f(%rip)        # 2fb8f10 <_DYNAMIC+0x328>
 2f68891:	lea    0x4dcd8(%rip),%rdx        # 2fb6570 <__frame_dummy_init_array_entry+0x360>
 2f68898:	mov    $0x7,%esi
 2f6889d:	call   *0x5057d(%rip)        # 2fb8e20 <_DYNAMIC+0x238>
 2f688a3:	lea    0x4df6e(%rip),%rdx        # 2fb6818 <anon.4d64a5834b53c5f908abc54b59980e39.4.llvm.17870783367405526076>
 2f688aa:	mov    $0x3,%esi
 2f688af:	call   *0x5056b(%rip)        # 2fb8e20 <_DYNAMIC+0x238>
 2f688b5:	lea    -0x2f6200c(%rip),%rdi        # 68b0 <__abi_tag+0x65b4>
 2f688bc:	lea    0x4dc65(%rip),%rdx        # 2fb6528 <__frame_dummy_init_array_entry+0x318>
 2f688c3:	mov    $0x10,%esi
 2f688c8:	call   *0x50632(%rip)        # 2fb8f00 <_DYNAMIC+0x318>
 2f688ce:	lea    0x4dc6b(%rip),%rdx        # 2fb6540 <__frame_dummy_init_array_entry+0x330>
 2f688d5:	mov    $0x3,%esi
 2f688da:	call   *0x50540(%rip)        # 2fb8e20 <_DYNAMIC+0x238>
