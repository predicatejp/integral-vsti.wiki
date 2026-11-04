
before:     file format elf64-x86-64


Disassembly of section .text:

0000000002f658d0 <<standard::synth::Synthesizer>::set_parameters>:
 2f658d0:	push   %rbp
 2f658d1:	push   %r15
 2f658d3:	push   %r14
 2f658d5:	push   %r13
 2f658d7:	push   %r12
 2f658d9:	push   %rbx
 2f658da:	sub    $0x1f8,%rsp
 2f658e1:	mov    %rsi,%rbx
 2f658e4:	mov    (%rdi),%r13
 2f658e7:	movsd  (%rsi),%xmm2
 2f658eb:	movsd  0x1bd38(%r13),%xmm3
 2f658f4:	ucomisd %xmm3,%xmm2
 2f658f8:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f658fe:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65904:	movsd  0x8(%rbx),%xmm0
 2f65909:	ucomisd 0x1bd40(%r13),%xmm0
 2f65912:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65918:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6591e:	movsd  0x10(%rbx),%xmm0
 2f65923:	ucomisd 0x1bd48(%r13),%xmm0
 2f6592c:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65932:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65938:	movsd  0x18(%rbx),%xmm0
 2f6593d:	ucomisd 0x1bd50(%r13),%xmm0
 2f65946:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6594c:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65952:	movsd  0x20(%rbx),%xmm0
 2f65957:	ucomisd 0x1bd58(%r13),%xmm0
 2f65960:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65966:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6596c:	movsd  0x28(%rbx),%xmm0
 2f65971:	ucomisd 0x1bd60(%r13),%xmm0
 2f6597a:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65980:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65986:	movsd  0x30(%rbx),%xmm0
 2f6598b:	ucomisd 0x1bd68(%r13),%xmm0
 2f65994:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6599a:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659a0:	movsd  0x38(%rbx),%xmm0
 2f659a5:	ucomisd 0x1bd70(%r13),%xmm0
 2f659ae:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659b4:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659ba:	movsd  0x40(%rbx),%xmm0
 2f659bf:	ucomisd 0x1bd78(%r13),%xmm0
 2f659c8:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659ce:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659d4:	movsd  0x48(%rbx),%xmm0
 2f659d9:	ucomisd 0x1bd80(%r13),%xmm0
 2f659e2:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659e8:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f659ee:	movsd  0x50(%rbx),%xmm0
 2f659f3:	ucomisd 0x1bd88(%r13),%xmm0
 2f659fc:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a02:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a08:	movsd  0x58(%rbx),%xmm0
 2f65a0d:	ucomisd 0x1bd90(%r13),%xmm0
 2f65a16:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a1c:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a22:	movsd  0x60(%rbx),%xmm0
 2f65a27:	ucomisd 0x1bd98(%r13),%xmm0
 2f65a30:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a36:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a3c:	movsd  0x68(%rbx),%xmm0
 2f65a41:	ucomisd 0x1bda0(%r13),%xmm0
 2f65a4a:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a50:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a56:	movsd  0x70(%rbx),%xmm0
 2f65a5b:	ucomisd 0x1bda8(%r13),%xmm0
 2f65a64:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a6a:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a70:	movsd  0x78(%rbx),%xmm0
 2f65a75:	ucomisd 0x1bdb0(%r13),%xmm0
 2f65a7e:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a84:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65a8a:	movsd  0x80(%rbx),%xmm0
 2f65a92:	ucomisd 0x1bdb8(%r13),%xmm0
 2f65a9b:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65aa1:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65aa7:	movsd  0x88(%rbx),%xmm0
 2f65aaf:	ucomisd 0x1bdc0(%r13),%xmm0
 2f65ab8:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65abe:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65ac4:	movsd  0x90(%rbx),%xmm0
 2f65acc:	ucomisd 0x1bdc8(%r13),%xmm0
 2f65ad5:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65adb:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65ae1:	movsd  0x98(%rbx),%xmm0
 2f65ae9:	ucomisd 0x1bdd0(%r13),%xmm0
 2f65af2:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65af8:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65afe:	movsd  0xa0(%rbx),%xmm0
 2f65b06:	ucomisd 0x1bdd8(%r13),%xmm0
 2f65b0f:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b15:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b1b:	movsd  0xa8(%rbx),%xmm0
 2f65b23:	ucomisd 0x1bde0(%r13),%xmm0
 2f65b2c:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b32:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b38:	movsd  0xb0(%rbx),%xmm0
 2f65b40:	ucomisd 0x1bde8(%r13),%xmm0
 2f65b49:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b4f:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b55:	movsd  0xb8(%rbx),%xmm0
 2f65b5d:	ucomisd 0x1bdf0(%r13),%xmm0
 2f65b66:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b6c:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b72:	movsd  0xc0(%rbx),%xmm0
 2f65b7a:	ucomisd 0x1bdf8(%r13),%xmm0
 2f65b83:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b85:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b87:	movsd  0xc8(%rbx),%xmm0
 2f65b8f:	ucomisd 0x1be00(%r13),%xmm0
 2f65b98:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b9a:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65b9c:	movsd  0xd0(%rbx),%xmm0
 2f65ba4:	ucomisd 0x1be08(%r13),%xmm0
 2f65bad:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65baf:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bb1:	movsd  0xd8(%rbx),%xmm0
 2f65bb9:	ucomisd 0x1be10(%r13),%xmm0
 2f65bc2:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bc4:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bc6:	movsd  0xe0(%rbx),%xmm0
 2f65bce:	ucomisd 0x1be18(%r13),%xmm0
 2f65bd7:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bd9:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bdb:	movsd  0xe8(%rbx),%xmm0
 2f65be3:	ucomisd 0x1be20(%r13),%xmm0
 2f65bec:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f65bee:	jnp    2f68940 <<standard::synth::Synthesizer>::set_parameters+0x3070>
 2f65bf4:	lea    0x1bd38(%r13),%rax
 2f65bfb:	mov    %rax,0x108(%rsp)
 2f65c03:	movsd  0x68(%rbx),%xmm1
 2f65c08:	ucomisd 0x1bda0(%r13),%xmm1
 2f65c11:	movapd %xmm2,0xe0(%rsp)
 2f65c1a:	jne    2f65c22 <<standard::synth::Synthesizer>::set_parameters+0x352>
 2f65c1c:	jnp    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65c22:	xorpd  %xmm0,%xmm0
 2f65c26:	ucomisd %xmm0,%xmm1
 2f65c2a:	jne    2f65c48 <<standard::synth::Synthesizer>::set_parameters+0x378>
 2f65c2c:	jp     2f65c48 <<standard::synth::Synthesizer>::set_parameters+0x378>
 2f65c2e:	movsd  %xmm0,0x1be48(%r13)
 2f65c37:	ucomisd %xmm3,%xmm2
 2f65c3b:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65c41:	jnp    2f65c9a <<standard::synth::Synthesizer>::set_parameters+0x3ca>
 2f65c43:	jmp    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65c48:	mulsd  -0x2f5f590(%rip),%xmm1        # 66c0 <__abi_tag+0x63c4>
 2f65c50:	addsd  -0x2f5f5f0(%rip),%xmm1        # 6668 <__abi_tag+0x636c>
 2f65c58:	divsd  -0x2f5f5a8(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f65c60:	movsd  -0x2f5f720(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f65c68:	movsd  %xmm3,(%rsp)
 2f65c6d:	call   *0x53395(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f65c73:	movsd  (%rsp),%xmm3
 2f65c78:	movapd 0xe0(%rsp),%xmm2
 2f65c81:	movsd  %xmm0,0x1be48(%r13)
 2f65c8a:	ucomisd %xmm3,%xmm2
 2f65c8e:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65c94:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65c9a:	movsd  0x8(%rbx),%xmm0
 2f65c9f:	ucomisd 0x1bd40(%r13),%xmm0
 2f65ca8:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65cae:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65cb4:	movsd  0x10(%rbx),%xmm0
 2f65cb9:	ucomisd 0x1bd48(%r13),%xmm0
 2f65cc2:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65cc8:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65cce:	movsd  0x18(%rbx),%xmm0
 2f65cd3:	ucomisd 0x1bd50(%r13),%xmm0
 2f65cdc:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65ce2:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65ce8:	movsd  0x20(%rbx),%xmm0
 2f65ced:	ucomisd 0x1bd58(%r13),%xmm0
 2f65cf6:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65cfc:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d02:	movsd  0x28(%rbx),%xmm0
 2f65d07:	ucomisd 0x1bd60(%r13),%xmm0
 2f65d10:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d16:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d1c:	movsd  0x30(%rbx),%xmm0
 2f65d21:	ucomisd 0x1bd68(%r13),%xmm0
 2f65d2a:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d30:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d36:	movsd  0x38(%rbx),%xmm0
 2f65d3b:	ucomisd 0x1bd70(%r13),%xmm0
 2f65d44:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d4a:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d50:	movsd  0x40(%rbx),%xmm0
 2f65d55:	ucomisd 0x1bd78(%r13),%xmm0
 2f65d5e:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d64:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d6a:	movsd  0x48(%rbx),%xmm0
 2f65d6f:	ucomisd 0x1bd80(%r13),%xmm0
 2f65d78:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d7e:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d84:	movsd  0x50(%rbx),%xmm0
 2f65d89:	ucomisd 0x1bd88(%r13),%xmm0
 2f65d92:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d98:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65d9e:	movsd  0x58(%rbx),%xmm0
 2f65da3:	ucomisd 0x1bd90(%r13),%xmm0
 2f65dac:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65db2:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65db8:	movsd  0x60(%rbx),%xmm0
 2f65dbd:	ucomisd 0x1bd98(%r13),%xmm0
 2f65dc6:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65dcc:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65dd2:	movsd  0x70(%rbx),%xmm0
 2f65dd7:	ucomisd 0x1bda8(%r13),%xmm0
 2f65de0:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65de6:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65dec:	movsd  0x78(%rbx),%xmm0
 2f65df1:	ucomisd 0x1bdb0(%r13),%xmm0
 2f65dfa:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e00:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e06:	movsd  0x80(%rbx),%xmm0
 2f65e0e:	ucomisd 0x1bdb8(%r13),%xmm0
 2f65e17:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e1d:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e23:	movsd  0x88(%rbx),%xmm0
 2f65e2b:	ucomisd 0x1bdc0(%r13),%xmm0
 2f65e34:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e3a:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e40:	movsd  0x90(%rbx),%xmm0
 2f65e48:	ucomisd 0x1bdc8(%r13),%xmm0
 2f65e51:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e57:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e5d:	movsd  0x98(%rbx),%xmm0
 2f65e65:	ucomisd 0x1bdd0(%r13),%xmm0
 2f65e6e:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e74:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e7a:	movsd  0xa0(%rbx),%xmm0
 2f65e82:	ucomisd 0x1bdd8(%r13),%xmm0
 2f65e8b:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e91:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65e97:	movsd  0xa8(%rbx),%xmm0
 2f65e9f:	ucomisd 0x1bde0(%r13),%xmm0
 2f65ea8:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65eae:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65eb4:	movsd  0xb0(%rbx),%xmm0
 2f65ebc:	ucomisd 0x1bde8(%r13),%xmm0
 2f65ec5:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65ecb:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65ed1:	movsd  0xb8(%rbx),%xmm0
 2f65ed9:	ucomisd 0x1bdf0(%r13),%xmm0
 2f65ee2:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65ee8:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65eee:	movsd  0xc0(%rbx),%xmm0
 2f65ef6:	ucomisd 0x1bdf8(%r13),%xmm0
 2f65eff:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f05:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f0b:	movsd  0xc8(%rbx),%xmm0
 2f65f13:	ucomisd 0x1be00(%r13),%xmm0
 2f65f1c:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f22:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f28:	movsd  0xd0(%rbx),%xmm0
 2f65f30:	ucomisd 0x1be08(%r13),%xmm0
 2f65f39:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f3f:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f45:	movsd  0xd8(%rbx),%xmm0
 2f65f4d:	ucomisd 0x1be10(%r13),%xmm0
 2f65f56:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f5c:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f62:	movsd  0xe0(%rbx),%xmm0
 2f65f6a:	ucomisd 0x1be18(%r13),%xmm0
 2f65f73:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f79:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f7f:	movsd  0xe8(%rbx),%xmm0
 2f65f87:	ucomisd 0x1be20(%r13),%xmm0
 2f65f90:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f92:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65f94:	movsd  0xf0(%rbx),%xmm0
 2f65f9c:	ucomisd 0x1be28(%r13),%xmm0
 2f65fa5:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fa7:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fa9:	movsd  0xf8(%rbx),%xmm0
 2f65fb1:	ucomisd 0x1be30(%r13),%xmm0
 2f65fba:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fbc:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fbe:	movsd  0x100(%rbx),%xmm0
 2f65fc6:	ucomisd 0x1be38(%r13),%xmm0
 2f65fcf:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fd1:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fd3:	movsd  0x108(%rbx),%xmm0
 2f65fdb:	ucomisd 0x1be40(%r13),%xmm0
 2f65fe4:	jne    2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fe6:	jp     2f66005 <<standard::synth::Synthesizer>::set_parameters+0x735>
 2f65fe8:	mov    $0x110,%edx
 2f65fed:	mov    0x108(%rsp),%rdi
 2f65ff5:	mov    %rbx,%rsi
 2f65ff8:	call   *0x52f22(%rip)        # 2fb8f20 <memcpy@GLIBC_2.14>
 2f65ffe:	mov    $0x1,%al
 2f66000:	jmp    2f687a9 <<standard::synth::Synthesizer>::set_parameters+0x2ed9>
 2f66005:	movsd  0x40(%rbx),%xmm0
 2f6600a:	movsd  0x1bd78(%r13),%xmm1
 2f66013:	mov    $0x1,%r14b
 2f66016:	movsd  %xmm0,0x38(%rsp)
 2f6601c:	movsd  %xmm1,0x58(%rsp)
 2f66022:	ucomisd %xmm1,%xmm0
 2f66026:	mov    $0x1,%r15b
 2f66029:	ja     2f66192 <<standard::synth::Synthesizer>::set_parameters+0x8c2>
 2f6602f:	mov    $0x1,%r14b
 2f66032:	ucomisd %xmm3,%xmm2
 2f66036:	mov    $0x1,%r15b
 2f66039:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f6603f:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f66045:	movsd  0x8(%rbx),%xmm0
 2f6604a:	ucomisd 0x1bd40(%r13),%xmm0
 2f66053:	mov    $0x1,%r15b
 2f66056:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f6605c:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f66062:	movsd  0x10(%rbx),%xmm0
 2f66067:	ucomisd 0x1bd48(%r13),%xmm0
 2f66070:	mov    $0x1,%r15b
 2f66073:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f66079:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f6607f:	movsd  0x18(%rbx),%xmm0
 2f66084:	ucomisd 0x1bd50(%r13),%xmm0
 2f6608d:	mov    $0x1,%r15b
 2f66090:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f66092:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f66094:	movsd  0x20(%rbx),%xmm0
 2f66099:	ucomisd 0x1bd58(%r13),%xmm0
 2f660a2:	mov    $0x1,%r15b
 2f660a5:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660a7:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660a9:	movsd  0x28(%rbx),%xmm0
 2f660ae:	ucomisd 0x1bd60(%r13),%xmm0
 2f660b7:	mov    $0x1,%r15b
 2f660ba:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660bc:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660be:	movsd  0x30(%rbx),%xmm0
 2f660c3:	ucomisd 0x1bd68(%r13),%xmm0
 2f660cc:	mov    $0x1,%r15b
 2f660cf:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660d1:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660d3:	movsd  0x38(%rbx),%xmm0
 2f660d8:	ucomisd 0x1bd70(%r13),%xmm0
 2f660e1:	mov    $0x1,%r15b
 2f660e4:	jne    2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660e6:	jp     2f66100 <<standard::synth::Synthesizer>::set_parameters+0x830>
 2f660e8:	movsd  0x1bd98(%r13),%xmm0
 2f660f1:	cmpneqsd 0x60(%rbx),%xmm0
 2f660f7:	movq   %xmm0,%r15
 2f660fc:	and    $0x1,%r15d
 2f66100:	movsd  0x70(%rbx),%xmm0
 2f66105:	ucomisd 0x1bda8(%r13),%xmm0
 2f6610e:	jne    2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66110:	jp     2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66112:	movsd  0x78(%rbx),%xmm0
 2f66117:	ucomisd 0x1bdb0(%r13),%xmm0
 2f66120:	jne    2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66122:	jp     2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66124:	movsd  0x80(%rbx),%xmm0
 2f6612c:	ucomisd 0x1bdb8(%r13),%xmm0
 2f66135:	jne    2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66137:	jp     2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66139:	movsd  0x88(%rbx),%xmm0
 2f66141:	ucomisd 0x1bdc0(%r13),%xmm0
 2f6614a:	jne    2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f6614c:	jp     2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f6614e:	movsd  0x90(%rbx),%xmm0
 2f66156:	ucomisd 0x1bdc8(%r13),%xmm0
 2f6615f:	jne    2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66161:	jp     2f6617e <<standard::synth::Synthesizer>::set_parameters+0x8ae>
 2f66163:	movsd  0x1bdd0(%r13),%xmm0
 2f6616c:	cmpneqsd 0x98(%rbx),%xmm0
 2f66175:	movq   %xmm0,%r14
 2f6617a:	and    $0x1,%r14d
 2f6617e:	movsd  0x38(%rsp),%xmm0
 2f66184:	ucomisd 0x58(%rsp),%xmm0
 2f6618a:	jne    2f66192 <<standard::synth::Synthesizer>::set_parameters+0x8c2>
 2f6618c:	jnp    2f66377 <<standard::synth::Synthesizer>::set_parameters+0xaa7>
 2f66192:	movsd  -0x2f5fc4a(%rip),%xmm0        # 6550 <__abi_tag+0x6254>
 2f6619a:	mulsd  0x38(%rsp),%xmm0
 2f661a0:	call   *0x52e6a(%rip)        # 2fb9010 <_DYNAMIC+0x348>
 2f661a6:	minsd  -0x2f5fc2e(%rip),%xmm0        # 6580 <__abi_tag+0x6284>
 2f661ae:	addsd  -0x2f5fc9e(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f661b6:	cvttsd2si %xmm0,%rax
 2f661bb:	mov    %rax,%rcx
 2f661be:	sar    $0x3f,%rcx
 2f661c2:	movapd %xmm0,%xmm1
 2f661c6:	subsd  -0x2f5fc96(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f661ce:	cvttsd2si %xmm1,%rdx
 2f661d3:	and    %rcx,%rdx
 2f661d6:	or     %rax,%rdx
 2f661d9:	xor    %eax,%eax
 2f661db:	xorpd  %xmm1,%xmm1
 2f661df:	ucomisd %xmm1,%xmm0
 2f661e3:	cmovae %rdx,%rax
 2f661e7:	ucomisd -0x2f5fdcf(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f661ef:	mov    $0xffffffffffffffff,%rdi
 2f661f6:	cmovbe %rax,%rdi
 2f661fa:	mov    0x1bd20(%r13),%rax
 2f66201:	cmp    %rax,%rdi
 2f66204:	mov    %rax,%rsi
 2f66207:	cmova  %rdi,%rsi
 2f6620b:	cmp    $0x21,%rsi
 2f6620f:	jae    2f68855 <<standard::synth::Synthesizer>::set_parameters+0x2f85>
 2f66215:	cmp    %rax,%rdi
 2f66218:	jae    2f66320 <<standard::synth::Synthesizer>::set_parameters+0xa50>
 2f6621e:	imul   $0xde8,%rsi,%rax
 2f66225:	add    %r13,%rax
 2f66228:	imul   $0xde8,%rdi,%rcx
 2f6622f:	add    %r13,%rcx
 2f66232:	xorpd  %xmm0,%xmm0
 2f66236:	jmp    2f66285 <<standard::synth::Synthesizer>::set_parameters+0x9b5>
 2f66238:	nopl   0x0(%rax,%rax,1)
 2f66240:	movupd %xmm0,0xd78(%rcx)
 2f66248:	movupd %xmm0,0xd68(%rcx)
 2f66250:	movupd %xmm0,0xd58(%rcx)
 2f66258:	movupd %xmm0,0xd48(%rcx)
 2f66260:	movb   $0x0,0x257(%rcx)
 2f66267:	movb   $0x0,0x27f(%rcx)
 2f6626e:	movb   $0x0,0x2a7(%rcx)
 2f66275:	add    $0xde8,%rcx
 2f6627c:	cmp    %rax,%rcx
 2f6627f:	je     2f66319 <<standard::synth::Synthesizer>::set_parameters+0xa49>
 2f66285:	movb   $0x0,0xde6(%rcx)
 2f6628c:	movb   $0x0,0xde4(%rcx)
 2f66293:	movzbl 0x82(%rcx),%edx
 2f6629a:	movzbl 0x22a(%rcx),%esi
 2f662a1:	and    $0xf6,%dl
 2f662a4:	inc    %dl
 2f662a6:	mov    %dl,0x82(%rcx)
 2f662ac:	and    $0xf6,%sil
 2f662b0:	inc    %sil
 2f662b3:	mov    %sil,0x22a(%rcx)
 2f662ba:	movl   $0x0,0xdd8(%rcx)
 2f662c4:	lea    0x88(%rcx),%rdx
 2f662cb:	xor    %r9d,%r9d
 2f662ce:	xor    %esi,%esi
 2f662d0:	jmp    2f662ea <<standard::synth::Synthesizer>::set_parameters+0xa1a>
 2f662d2:	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f662e0:	movupd %xmm0,0x38(%r9)
 2f662e6:	add    $0x48,%r9
 2f662ea:	test   %r9,%r9
 2f662ed:	je     2f662f4 <<standard::synth::Synthesizer>::set_parameters+0xa24>
 2f662ef:	cmp    %r8,%r9
 2f662f2:	jne    2f662e0 <<standard::synth::Synthesizer>::set_parameters+0xa10>
 2f662f4:	cmp    $0x120,%rsi
 2f662fb:	je     2f66240 <<standard::synth::Synthesizer>::set_parameters+0x970>
 2f66301:	lea    (%rdx,%rsi,1),%r9
 2f66305:	lea    (%rdx,%rsi,1),%r8
 2f66309:	add    $0x90,%r8
 2f66310:	add    $0x90,%rsi
 2f66317:	jmp    2f662e0 <<standard::synth::Synthesizer>::set_parameters+0xa10>
 2f66319:	mov    0x1bd20(%r13),%rax
 2f66320:	cmp    %rax,%rdi
 2f66323:	seta   %al
 2f66326:	or     %al,0x1bee1(%r13)
 2f6632d:	mov    %rdi,0x1bd20(%r13)
 2f66334:	mov    0x1bd28(%r13),%rax
 2f6633b:	cmp    %rax,%rdi
 2f6633e:	cmovb  %rdi,%rax
 2f66342:	mov    %rax,0x1bd28(%r13)
 2f66349:	test   %rdi,%rdi
 2f6634c:	je     2f688e4 <<standard::synth::Synthesizer>::set_parameters+0x3014>
 2f66352:	mov    0x1bd18(%r13),%rax
 2f66359:	mov    %rax,%rcx
 2f6635c:	or     %rdi,%rcx
 2f6635f:	shr    $0x20,%rcx
 2f66363:	je     2f6636c <<standard::synth::Synthesizer>::set_parameters+0xa9c>
 2f66365:	xor    %edx,%edx
 2f66367:	div    %rdi
 2f6636a:	jmp    2f66370 <<standard::synth::Synthesizer>::set_parameters+0xaa0>
 2f6636c:	xor    %edx,%edx
 2f6636e:	div    %edi
 2f66370:	mov    %rdx,0x1bd18(%r13)
 2f66377:	mov    %rbx,0x88(%rsp)
 2f6637f:	mov    %r15d,%eax
 2f66382:	or     %r14b,%al
 2f66385:	je     2f6738d <<standard::synth::Synthesizer>::set_parameters+0x1abd>
 2f6638b:	movupd 0xd20(%r13),%xmm5
 2f66394:	movupd 0xd30(%r13),%xmm4
 2f6639d:	movsd  0xd40(%r13),%xmm6
 2f663a6:	movups 0xd98(%r13),%xmm0
 2f663ae:	movaps %xmm0,0xc0(%rsp)
 2f663b6:	movupd 0xda8(%r13),%xmm3
 2f663bf:	movsd  0xdb8(%r13),%xmm0
 2f663c8:	movsd  %xmm0,0x28(%rsp)
 2f663ce:	movapd %xmm5,%xmm0
 2f663d2:	unpckhpd %xmm5,%xmm0
 2f663d6:	movapd %xmm0,0xa0(%rsp)
 2f663df:	movapd %xmm4,%xmm0
 2f663e3:	unpckhpd %xmm4,%xmm0
 2f663e7:	movapd %xmm0,0xd0(%rsp)
 2f663f0:	test   %r15b,%r15b
 2f663f3:	je     2f6650d <<standard::synth::Synthesizer>::set_parameters+0xc3d>
 2f663f9:	movsd  -0x2f5feb9(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66401:	movapd %xmm5,%xmm1
 2f66405:	cmpneqpd %xmm0,%xmm1
 2f6640a:	movapd %xmm4,%xmm0
 2f6640e:	cmpneqpd -0x2f5fbf7(%rip),%xmm0        # 6820 <__abi_tag+0x6524>
 2f66417:	shufps $0x88,%xmm0,%xmm1
 2f6641b:	movmskps %xmm1,%eax
 2f6641e:	mov    0x88(%rsp),%rbx
 2f66426:	movsd  0x8(%rbx),%xmm2
 2f6642b:	test   %eax,%eax
 2f6642d:	jne    2f6651a <<standard::synth::Synthesizer>::set_parameters+0xc4a>
 2f66433:	ucomisd -0x2f5fec3(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f6643b:	jne    2f6651a <<standard::synth::Synthesizer>::set_parameters+0xc4a>
 2f66441:	jp     2f6651a <<standard::synth::Synthesizer>::set_parameters+0xc4a>
 2f66447:	movsd  0x10(%rbx),%xmm5
 2f6644c:	movsd  0x18(%rbx),%xmm1
 2f66451:	movsd  -0x2f5ff31(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f66459:	ucomisd -0x2f5ff49(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66461:	movapd %xmm7,%xmm4
 2f66465:	jne    2f6654c <<standard::synth::Synthesizer>::set_parameters+0xc7c>
 2f6646b:	jp     2f6654c <<standard::synth::Synthesizer>::set_parameters+0xc7c>
 2f66471:	ucomisd -0x2f5ff61(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f66479:	movapd %xmm7,0xa0(%rsp)
 2f66482:	jne    2f665d3 <<standard::synth::Synthesizer>::set_parameters+0xd03>
 2f66488:	jp     2f665d3 <<standard::synth::Synthesizer>::set_parameters+0xd03>
 2f6648e:	ucomisd -0x2f5ff7e(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66496:	movapd %xmm7,%xmm5
 2f6649a:	jne    2f664a2 <<standard::synth::Synthesizer>::set_parameters+0xbd2>
 2f6649c:	jnp    2f66723 <<standard::synth::Synthesizer>::set_parameters+0xe53>
 2f664a2:	mulsd  -0x2f5fe2a(%rip),%xmm2        # 6680 <__abi_tag+0x6384>
 2f664aa:	movsd  -0x2f5ff9a(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f664b2:	ucomisd %xmm2,%xmm0
 2f664b6:	jae    2f666d6 <<standard::synth::Synthesizer>::set_parameters+0xe06>
 2f664bc:	addsd  -0x2f6007c(%rip),%xmm2        # 6448 <__abi_tag+0x614c>
 2f664c4:	divsd  -0x2f5ff54(%rip),%xmm2        # 6578 <__abi_tag+0x627c>
 2f664cc:	movsd  -0x2f5ff8c(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f664d4:	movapd %xmm2,%xmm1
 2f664d8:	movapd %xmm3,(%rsp)
 2f664dd:	movapd %xmm4,0x40(%rsp)
 2f664e3:	call   *0x52b1f(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f664e9:	movsd  -0x2f5ffc9(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f664f1:	movapd 0x40(%rsp),%xmm4
 2f664f7:	movapd (%rsp),%xmm3
 2f664fc:	movapd %xmm0,%xmm5
 2f66500:	minsd  -0x2f5ffe0(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66508:	jmp    2f66723 <<standard::synth::Synthesizer>::set_parameters+0xe53>
 2f6650d:	mov    0x88(%rsp),%rbx
 2f66515:	jmp    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f6651a:	ucomisd 0x1bd40(%r13),%xmm2
 2f66523:	jne    2f6652b <<standard::synth::Synthesizer>::set_parameters+0xc5b>
 2f66525:	jnp    2f6678a <<standard::synth::Synthesizer>::set_parameters+0xeba>
 2f6652b:	ucomisd -0x2f6001b(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66533:	jne    2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f66539:	jp     2f66667 <<standard::synth::Synthesizer>::set_parameters+0xd97>
 2f6653f:	movsd  -0x2f6001f(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66547:	jmp    2f6678a <<standard::synth::Synthesizer>::set_parameters+0xeba>
 2f6654c:	mulsd  -0x2f5fed4(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66554:	movsd  -0x2f60044(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6655c:	ucomisd %xmm1,%xmm0
 2f66560:	jae    2f666dc <<standard::synth::Synthesizer>::set_parameters+0xe0c>
 2f66566:	addsd  -0x2f60126(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f6656e:	divsd  -0x2f5fffe(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66576:	movsd  -0x2f60036(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6657e:	movapd %xmm3,(%rsp)
 2f66583:	movsd  %xmm2,0x10(%rsp)
 2f66589:	movsd  %xmm5,0x60(%rsp)
 2f6658f:	call   *0x52a73(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66595:	movsd  0x60(%rsp),%xmm5
 2f6659b:	movsd  -0x2f6007b(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f665a3:	movsd  0x10(%rsp),%xmm2
 2f665a9:	movapd (%rsp),%xmm3
 2f665ae:	movapd %xmm0,%xmm4
 2f665b2:	minsd  -0x2f60092(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f665ba:	ucomisd -0x2f600aa(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f665c2:	movapd %xmm7,0xa0(%rsp)
 2f665cb:	jne    2f665d3 <<standard::synth::Synthesizer>::set_parameters+0xd03>
 2f665cd:	jnp    2f6648e <<standard::synth::Synthesizer>::set_parameters+0xbbe>
 2f665d3:	mulsd  -0x2f5ff5b(%rip),%xmm5        # 6680 <__abi_tag+0x6384>
 2f665db:	movsd  -0x2f600cb(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f665e3:	ucomisd %xmm5,%xmm0
 2f665e7:	jae    2f66702 <<standard::synth::Synthesizer>::set_parameters+0xe32>
 2f665ed:	addsd  -0x2f601ad(%rip),%xmm5        # 6448 <__abi_tag+0x614c>
 2f665f5:	divsd  -0x2f60085(%rip),%xmm5        # 6578 <__abi_tag+0x627c>
 2f665fd:	movsd  -0x2f600bd(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66605:	movapd %xmm5,%xmm1
 2f66609:	movapd %xmm3,(%rsp)
 2f6660e:	movapd %xmm4,0x40(%rsp)
 2f66614:	movsd  %xmm2,0x10(%rsp)
 2f6661a:	call   *0x529e8(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66620:	movsd  -0x2f60100(%rip),%xmm7        # 6528 <__abi_tag+0x622c>
 2f66628:	movsd  0x10(%rsp),%xmm2
 2f6662e:	movapd 0x40(%rsp),%xmm4
 2f66634:	movapd (%rsp),%xmm3
 2f66639:	minsd  -0x2f60119(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66641:	movapd %xmm0,0xa0(%rsp)
 2f6664a:	ucomisd -0x2f6013a(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66652:	movapd %xmm7,%xmm5
 2f66656:	jne    2f664a2 <<standard::synth::Synthesizer>::set_parameters+0xbd2>
 2f6665c:	jnp    2f66723 <<standard::synth::Synthesizer>::set_parameters+0xe53>
 2f66662:	jmp    2f664a2 <<standard::synth::Synthesizer>::set_parameters+0xbd2>
 2f66667:	mulsd  -0x2f5ffef(%rip),%xmm2        # 6680 <__abi_tag+0x6384>
 2f6666f:	movsd  -0x2f6015f(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66677:	ucomisd %xmm2,%xmm0
 2f6667b:	jae    2f66786 <<standard::synth::Synthesizer>::set_parameters+0xeb6>
 2f66681:	addsd  -0x2f60241(%rip),%xmm2        # 6448 <__abi_tag+0x614c>
 2f66689:	divsd  -0x2f60119(%rip),%xmm2        # 6578 <__abi_tag+0x627c>
 2f66691:	movsd  -0x2f60151(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66699:	movapd %xmm2,%xmm1
 2f6669d:	movapd %xmm3,(%rsp)
 2f666a2:	movapd %xmm4,0x40(%rsp)
 2f666a8:	movsd  %xmm6,0x30(%rsp)
 2f666ae:	call   *0x52954(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f666b4:	movsd  0x30(%rsp),%xmm6
 2f666ba:	movapd 0x40(%rsp),%xmm4
 2f666c0:	movapd (%rsp),%xmm3
 2f666c5:	movapd %xmm0,%xmm5
 2f666c9:	minsd  -0x2f601a9(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f666d1:	jmp    2f6678a <<standard::synth::Synthesizer>::set_parameters+0xeba>
 2f666d6:	movapd %xmm2,%xmm5
 2f666da:	jmp    2f66723 <<standard::synth::Synthesizer>::set_parameters+0xe53>
 2f666dc:	movapd %xmm1,%xmm4
 2f666e0:	ucomisd -0x2f601d0(%rip),%xmm5        # 6518 <__abi_tag+0x621c>
 2f666e8:	movapd %xmm7,0xa0(%rsp)
 2f666f1:	jne    2f665d3 <<standard::synth::Synthesizer>::set_parameters+0xd03>
 2f666f7:	jnp    2f6648e <<standard::synth::Synthesizer>::set_parameters+0xbbe>
 2f666fd:	jmp    2f665d3 <<standard::synth::Synthesizer>::set_parameters+0xd03>
 2f66702:	movapd %xmm5,0xa0(%rsp)
 2f6670b:	ucomisd -0x2f601fb(%rip),%xmm2        # 6518 <__abi_tag+0x621c>
 2f66713:	movapd %xmm7,%xmm5
 2f66717:	jne    2f664a2 <<standard::synth::Synthesizer>::set_parameters+0xbd2>
 2f6671d:	jp     2f664a2 <<standard::synth::Synthesizer>::set_parameters+0xbd2>
 2f66723:	movsd  0x20(%rbx),%xmm0
 2f66728:	movapd %xmm0,0xd0(%rsp)
 2f66731:	movsd  0x28(%rbx),%xmm6
 2f66736:	ucomisd -0x2f60226(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f6673e:	jne    2f6674b <<standard::synth::Synthesizer>::set_parameters+0xe7b>
 2f66740:	jp     2f6674b <<standard::synth::Synthesizer>::set_parameters+0xe7b>
 2f66742:	movapd %xmm7,%xmm6
 2f66746:	jmp    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f6674b:	mulsd  -0x2f600d3(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66753:	movsd  -0x2f60243(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6675b:	ucomisd %xmm6,%xmm0
 2f6675f:	jae    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f66765:	addsd  -0x2f60325(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f6676d:	divsd  -0x2f601fd(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66775:	movsd  -0x2f60235(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6677d:	movapd %xmm6,%xmm1
 2f66781:	jmp    2f6697c <<standard::synth::Synthesizer>::set_parameters+0x10ac>
 2f66786:	movapd %xmm2,%xmm5
 2f6678a:	movsd  0x10(%rbx),%xmm1
 2f6678f:	ucomisd 0x1bd48(%r13),%xmm1
 2f66798:	jne    2f667a0 <<standard::synth::Synthesizer>::set_parameters+0xed0>
 2f6679a:	jnp    2f66833 <<standard::synth::Synthesizer>::set_parameters+0xf63>
 2f667a0:	ucomisd -0x2f60290(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f667a8:	jne    2f667b6 <<standard::synth::Synthesizer>::set_parameters+0xee6>
 2f667aa:	jp     2f667b6 <<standard::synth::Synthesizer>::set_parameters+0xee6>
 2f667ac:	movsd  -0x2f6028c(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f667b4:	jmp    2f6682a <<standard::synth::Synthesizer>::set_parameters+0xf5a>
 2f667b6:	mulsd  -0x2f6013e(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f667be:	movsd  -0x2f602ae(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f667c6:	ucomisd %xmm1,%xmm0
 2f667ca:	jae    2f668cc <<standard::synth::Synthesizer>::set_parameters+0xffc>
 2f667d0:	addsd  -0x2f60390(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f667d8:	divsd  -0x2f60268(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f667e0:	movsd  -0x2f602a0(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f667e8:	movapd %xmm3,(%rsp)
 2f667ed:	movapd %xmm4,0x40(%rsp)
 2f667f3:	movapd %xmm5,0x90(%rsp)
 2f667fc:	movsd  %xmm6,0x30(%rsp)
 2f66802:	call   *0x52800(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66808:	movsd  0x30(%rsp),%xmm6
 2f6680e:	movapd 0x90(%rsp),%xmm5
 2f66817:	movapd 0x40(%rsp),%xmm4
 2f6681d:	movapd (%rsp),%xmm3
 2f66822:	minsd  -0x2f60302(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f6682a:	movapd %xmm0,0xa0(%rsp)
 2f66833:	movsd  0x18(%rbx),%xmm1
 2f66838:	ucomisd 0x1bd50(%r13),%xmm1
 2f66841:	jne    2f66849 <<standard::synth::Synthesizer>::set_parameters+0xf79>
 2f66843:	jnp    2f668f5 <<standard::synth::Synthesizer>::set_parameters+0x1025>
 2f66849:	ucomisd -0x2f60339(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66851:	jne    2f66862 <<standard::synth::Synthesizer>::set_parameters+0xf92>
 2f66853:	jp     2f66862 <<standard::synth::Synthesizer>::set_parameters+0xf92>
 2f66855:	movsd  -0x2f60335(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f6685d:	jmp    2f668f5 <<standard::synth::Synthesizer>::set_parameters+0x1025>
 2f66862:	mulsd  -0x2f601ea(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f6686a:	movsd  -0x2f6035a(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66872:	ucomisd %xmm1,%xmm0
 2f66876:	jae    2f668f1 <<standard::synth::Synthesizer>::set_parameters+0x1021>
 2f66878:	addsd  -0x2f60438(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66880:	divsd  -0x2f60310(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66888:	movsd  -0x2f60348(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66890:	movapd %xmm3,(%rsp)
 2f66895:	movapd %xmm5,0x90(%rsp)
 2f6689e:	movsd  %xmm6,0x30(%rsp)
 2f668a4:	call   *0x5275e(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f668aa:	movsd  0x30(%rsp),%xmm6
 2f668b0:	movapd 0x90(%rsp),%xmm5
 2f668b9:	movapd (%rsp),%xmm3
 2f668be:	movapd %xmm0,%xmm4
 2f668c2:	minsd  -0x2f603a2(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f668ca:	jmp    2f668f5 <<standard::synth::Synthesizer>::set_parameters+0x1025>
 2f668cc:	movapd %xmm1,0xa0(%rsp)
 2f668d5:	movsd  0x18(%rbx),%xmm1
 2f668da:	ucomisd 0x1bd50(%r13),%xmm1
 2f668e3:	jne    2f66849 <<standard::synth::Synthesizer>::set_parameters+0xf79>
 2f668e9:	jp     2f66849 <<standard::synth::Synthesizer>::set_parameters+0xf79>
 2f668ef:	jmp    2f668f5 <<standard::synth::Synthesizer>::set_parameters+0x1025>
 2f668f1:	movapd %xmm1,%xmm4
 2f668f5:	movsd  0x20(%rbx),%xmm0
 2f668fa:	movsd  0x28(%rbx),%xmm1
 2f668ff:	movsd  0x1bd58(%r13),%xmm2
 2f66908:	cmpneqsd %xmm0,%xmm2
 2f6690d:	andpd  %xmm2,%xmm0
 2f66911:	andnpd 0xd0(%rsp),%xmm2
 2f6691a:	orpd   %xmm0,%xmm2
 2f6691e:	movapd %xmm2,0xd0(%rsp)
 2f66927:	ucomisd 0x1bd60(%r13),%xmm1
 2f66930:	jne    2f66938 <<standard::synth::Synthesizer>::set_parameters+0x1068>
 2f66932:	jnp    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f66938:	ucomisd -0x2f60428(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66940:	jne    2f6694e <<standard::synth::Synthesizer>::set_parameters+0x107e>
 2f66942:	jp     2f6694e <<standard::synth::Synthesizer>::set_parameters+0x107e>
 2f66944:	movsd  -0x2f60424(%rip),%xmm6        # 6528 <__abi_tag+0x622c>
 2f6694c:	jmp    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f6694e:	mulsd  -0x2f602d6(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66956:	movsd  -0x2f60446(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6695e:	ucomisd %xmm1,%xmm0
 2f66962:	jae    2f669b8 <<standard::synth::Synthesizer>::set_parameters+0x10e8>
 2f66964:	addsd  -0x2f60524(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f6696c:	divsd  -0x2f603fc(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66974:	movsd  -0x2f60434(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6697c:	movapd %xmm3,(%rsp)
 2f66981:	movapd %xmm4,0x40(%rsp)
 2f66987:	movapd %xmm5,0x90(%rsp)
 2f66990:	call   *0x52672(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66996:	movapd 0x90(%rsp),%xmm5
 2f6699f:	movapd 0x40(%rsp),%xmm4
 2f669a5:	movapd (%rsp),%xmm3
 2f669aa:	movapd %xmm0,%xmm6
 2f669ae:	minsd  -0x2f6048e(%rip),%xmm6        # 6528 <__abi_tag+0x622c>
 2f669b6:	jmp    2f669bc <<standard::synth::Synthesizer>::set_parameters+0x10ec>
 2f669b8:	movapd %xmm1,%xmm6
 2f669bc:	movsd  %xmm6,0x30(%rsp)
 2f669c2:	movapd %xmm5,0x90(%rsp)
 2f669cb:	movapd %xmm4,0x40(%rsp)
 2f669d1:	movapd 0xc0(%rsp),%xmm0
 2f669da:	movapd %xmm0,%xmm4
 2f669de:	unpckhpd %xmm0,%xmm4
 2f669e2:	movapd %xmm3,%xmm5
 2f669e6:	unpckhpd %xmm3,%xmm5
 2f669ea:	test   %r14b,%r14b
 2f669ed:	mov    %r14,0x110(%rsp)
 2f669f5:	je     2f66ad7 <<standard::synth::Synthesizer>::set_parameters+0x1207>
 2f669fb:	movsd  -0x2f604bb(%rip),%xmm2        # 6548 <__abi_tag+0x624c>
 2f66a03:	movapd %xmm0,%xmm1
 2f66a07:	cmpneqpd %xmm2,%xmm1
 2f66a0c:	movapd %xmm3,%xmm2
 2f66a10:	cmpneqpd -0x2f601f9(%rip),%xmm2        # 6820 <__abi_tag+0x6524>
 2f66a19:	shufps $0x88,%xmm2,%xmm1
 2f66a1d:	movmskps %xmm1,%eax
 2f66a20:	movsd  0x70(%rbx),%xmm6
 2f66a25:	test   %eax,%eax
 2f66a27:	movsd  0x28(%rsp),%xmm1
 2f66a2d:	jne    2f66af9 <<standard::synth::Synthesizer>::set_parameters+0x1229>
 2f66a33:	ucomisd -0x2f604c3(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66a3b:	jne    2f66af9 <<standard::synth::Synthesizer>::set_parameters+0x1229>
 2f66a41:	jp     2f66af9 <<standard::synth::Synthesizer>::set_parameters+0x1229>
 2f66a47:	movsd  0x78(%rbx),%xmm4
 2f66a4c:	movsd  0x80(%rbx),%xmm1
 2f66a54:	movsd  -0x2f60534(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66a5c:	ucomisd -0x2f6054c(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66a64:	movapd %xmm5,%xmm3
 2f66a68:	jne    2f66a70 <<standard::synth::Synthesizer>::set_parameters+0x11a0>
 2f66a6a:	jnp    2f66b98 <<standard::synth::Synthesizer>::set_parameters+0x12c8>
 2f66a70:	mulsd  -0x2f603f8(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66a78:	movsd  -0x2f60568(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66a80:	ucomisd %xmm1,%xmm0
 2f66a84:	jae    2f66b94 <<standard::synth::Synthesizer>::set_parameters+0x12c4>
 2f66a8a:	addsd  -0x2f6064a(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66a92:	divsd  -0x2f60522(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66a9a:	movsd  -0x2f6055a(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66aa2:	movsd  %xmm6,0x10(%rsp)
 2f66aa8:	movsd  %xmm4,(%rsp)
 2f66aad:	call   *0x52555(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66ab3:	movsd  (%rsp),%xmm4
 2f66ab8:	movsd  -0x2f60598(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66ac0:	movsd  0x10(%rsp),%xmm6
 2f66ac6:	movapd %xmm0,%xmm3
 2f66aca:	minsd  -0x2f605aa(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66ad2:	jmp    2f66b98 <<standard::synth::Synthesizer>::set_parameters+0x12c8>
 2f66ad7:	movapd %xmm5,0x70(%rsp)
 2f66add:	movapd %xmm4,0xb0(%rsp)
 2f66ae6:	test   %r15b,%r15b
 2f66ae9:	movapd %xmm3,(%rsp)
 2f66aee:	jne    2f66e95 <<standard::synth::Synthesizer>::set_parameters+0x15c5>
 2f66af4:	jmp    2f6722f <<standard::synth::Synthesizer>::set_parameters+0x195f>
 2f66af9:	ucomisd 0x1bda8(%r13),%xmm6
 2f66b02:	jne    2f66b0a <<standard::synth::Synthesizer>::set_parameters+0x123a>
 2f66b04:	jnp    2f66cd1 <<standard::synth::Synthesizer>::set_parameters+0x1401>
 2f66b0a:	ucomisd -0x2f605fa(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f66b12:	jne    2f66b23 <<standard::synth::Synthesizer>::set_parameters+0x1253>
 2f66b14:	jp     2f66b23 <<standard::synth::Synthesizer>::set_parameters+0x1253>
 2f66b16:	movsd  -0x2f605f6(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66b1e:	jmp    2f66cd1 <<standard::synth::Synthesizer>::set_parameters+0x1401>
 2f66b23:	mulsd  -0x2f604ab(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66b2b:	movsd  -0x2f6061b(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66b33:	ucomisd %xmm6,%xmm0
 2f66b37:	jae    2f66ccd <<standard::synth::Synthesizer>::set_parameters+0x13fd>
 2f66b3d:	addsd  -0x2f606fd(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f66b45:	divsd  -0x2f605d5(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66b4d:	movsd  -0x2f6060d(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66b55:	movapd %xmm6,%xmm1
 2f66b59:	movapd %xmm3,(%rsp)
 2f66b5e:	movapd %xmm4,0xb0(%rsp)
 2f66b67:	movapd %xmm5,0x70(%rsp)
 2f66b6d:	call   *0x52495(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66b73:	movapd 0x70(%rsp),%xmm5
 2f66b79:	movapd 0xb0(%rsp),%xmm4
 2f66b82:	movapd (%rsp),%xmm3
 2f66b87:	minsd  -0x2f60667(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66b8f:	jmp    2f66cd1 <<standard::synth::Synthesizer>::set_parameters+0x1401>
 2f66b94:	movapd %xmm1,%xmm3
 2f66b98:	ucomisd -0x2f60688(%rip),%xmm4        # 6518 <__abi_tag+0x621c>
 2f66ba0:	movapd %xmm5,%xmm2
 2f66ba4:	jne    2f66ba8 <<standard::synth::Synthesizer>::set_parameters+0x12d8>
 2f66ba6:	jnp    2f66c10 <<standard::synth::Synthesizer>::set_parameters+0x1340>
 2f66ba8:	mulsd  -0x2f60530(%rip),%xmm4        # 6680 <__abi_tag+0x6384>
 2f66bb0:	movsd  -0x2f606a0(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66bb8:	ucomisd %xmm4,%xmm0
 2f66bbc:	jae    2f66c0c <<standard::synth::Synthesizer>::set_parameters+0x133c>
 2f66bbe:	addsd  -0x2f6077e(%rip),%xmm4        # 6448 <__abi_tag+0x614c>
 2f66bc6:	divsd  -0x2f60656(%rip),%xmm4        # 6578 <__abi_tag+0x627c>
 2f66bce:	movsd  -0x2f6068e(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66bd6:	movapd %xmm4,%xmm1
 2f66bda:	movapd %xmm3,(%rsp)
 2f66bdf:	movsd  %xmm6,0x10(%rsp)
 2f66be5:	call   *0x5241d(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66beb:	movsd  -0x2f606cb(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66bf3:	movsd  0x10(%rsp),%xmm6
 2f66bf9:	movapd (%rsp),%xmm3
 2f66bfe:	movapd %xmm0,%xmm2
 2f66c02:	minsd  -0x2f606e2(%rip),%xmm2        # 6528 <__abi_tag+0x622c>
 2f66c0a:	jmp    2f66c10 <<standard::synth::Synthesizer>::set_parameters+0x1340>
 2f66c0c:	movapd %xmm4,%xmm2
 2f66c10:	ucomisd -0x2f60700(%rip),%xmm6        # 6518 <__abi_tag+0x621c>
 2f66c18:	movapd %xmm5,%xmm0
 2f66c1c:	movapd %xmm2,0xb0(%rsp)
 2f66c25:	jne    2f66c29 <<standard::synth::Synthesizer>::set_parameters+0x1359>
 2f66c27:	jnp    2f66c81 <<standard::synth::Synthesizer>::set_parameters+0x13b1>
 2f66c29:	mulsd  -0x2f605b1(%rip),%xmm6        # 6680 <__abi_tag+0x6384>
 2f66c31:	movsd  -0x2f60721(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66c39:	ucomisd %xmm6,%xmm0
 2f66c3d:	jae    2f66c7d <<standard::synth::Synthesizer>::set_parameters+0x13ad>
 2f66c3f:	addsd  -0x2f607ff(%rip),%xmm6        # 6448 <__abi_tag+0x614c>
 2f66c47:	divsd  -0x2f606d7(%rip),%xmm6        # 6578 <__abi_tag+0x627c>
 2f66c4f:	movsd  -0x2f6070f(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66c57:	movapd %xmm6,%xmm1
 2f66c5b:	movapd %xmm3,(%rsp)
 2f66c60:	call   *0x523a2(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66c66:	movsd  -0x2f60746(%rip),%xmm5        # 6528 <__abi_tag+0x622c>
 2f66c6e:	movapd (%rsp),%xmm3
 2f66c73:	minsd  -0x2f60753(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66c7b:	jmp    2f66c81 <<standard::synth::Synthesizer>::set_parameters+0x13b1>
 2f66c7d:	movapd %xmm6,%xmm0
 2f66c81:	movsd  0x88(%rbx),%xmm4
 2f66c89:	movsd  0x90(%rbx),%xmm1
 2f66c91:	ucomisd -0x2f60781(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66c99:	movapd %xmm0,0xc0(%rsp)
 2f66ca2:	movapd %xmm4,0x70(%rsp)
 2f66ca8:	jne    2f66e37 <<standard::synth::Synthesizer>::set_parameters+0x1567>
 2f66cae:	jp     2f66e37 <<standard::synth::Synthesizer>::set_parameters+0x1567>
 2f66cb4:	movsd  %xmm5,0x28(%rsp)
 2f66cba:	test   %r15b,%r15b
 2f66cbd:	movapd %xmm3,(%rsp)
 2f66cc2:	je     2f6722f <<standard::synth::Synthesizer>::set_parameters+0x195f>
 2f66cc8:	jmp    2f66e95 <<standard::synth::Synthesizer>::set_parameters+0x15c5>
 2f66ccd:	movapd %xmm6,%xmm0
 2f66cd1:	movapd %xmm0,0xc0(%rsp)
 2f66cda:	movsd  0x78(%rbx),%xmm1
 2f66cdf:	ucomisd 0x1bdb0(%r13),%xmm1
 2f66ce8:	jne    2f66cec <<standard::synth::Synthesizer>::set_parameters+0x141c>
 2f66cea:	jnp    2f66d5e <<standard::synth::Synthesizer>::set_parameters+0x148e>
 2f66cec:	ucomisd -0x2f607dc(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66cf4:	jne    2f66d02 <<standard::synth::Synthesizer>::set_parameters+0x1432>
 2f66cf6:	jp     2f66d02 <<standard::synth::Synthesizer>::set_parameters+0x1432>
 2f66cf8:	movsd  -0x2f607d8(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f66d00:	jmp    2f66d5e <<standard::synth::Synthesizer>::set_parameters+0x148e>
 2f66d02:	mulsd  -0x2f6068a(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66d0a:	movsd  -0x2f607fa(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66d12:	ucomisd %xmm1,%xmm0
 2f66d16:	jae    2f66d5a <<standard::synth::Synthesizer>::set_parameters+0x148a>
 2f66d18:	addsd  -0x2f608d8(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66d20:	divsd  -0x2f607b0(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66d28:	movsd  -0x2f607e8(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66d30:	movapd %xmm3,(%rsp)
 2f66d35:	movapd %xmm5,0x70(%rsp)
 2f66d3b:	call   *0x522c7(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66d41:	movapd 0x70(%rsp),%xmm5
 2f66d47:	movapd (%rsp),%xmm3
 2f66d4c:	movapd %xmm0,%xmm4
 2f66d50:	minsd  -0x2f60830(%rip),%xmm4        # 6528 <__abi_tag+0x622c>
 2f66d58:	jmp    2f66d5e <<standard::synth::Synthesizer>::set_parameters+0x148e>
 2f66d5a:	movapd %xmm1,%xmm4
 2f66d5e:	movsd  0x80(%rbx),%xmm1
 2f66d66:	ucomisd 0x1bdb8(%r13),%xmm1
 2f66d6f:	movapd %xmm4,0xb0(%rsp)
 2f66d78:	jne    2f66d7c <<standard::synth::Synthesizer>::set_parameters+0x14ac>
 2f66d7a:	jnp    2f66de4 <<standard::synth::Synthesizer>::set_parameters+0x1514>
 2f66d7c:	ucomisd -0x2f6086c(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66d84:	jne    2f66d92 <<standard::synth::Synthesizer>::set_parameters+0x14c2>
 2f66d86:	jp     2f66d92 <<standard::synth::Synthesizer>::set_parameters+0x14c2>
 2f66d88:	movsd  -0x2f60868(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66d90:	jmp    2f66de4 <<standard::synth::Synthesizer>::set_parameters+0x1514>
 2f66d92:	mulsd  -0x2f6071a(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66d9a:	movsd  -0x2f6088a(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66da2:	ucomisd %xmm1,%xmm0
 2f66da6:	jae    2f66de0 <<standard::synth::Synthesizer>::set_parameters+0x1510>
 2f66da8:	addsd  -0x2f60968(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66db0:	divsd  -0x2f60840(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66db8:	movsd  -0x2f60878(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66dc0:	movapd %xmm5,0x70(%rsp)
 2f66dc6:	call   *0x5223c(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66dcc:	movapd 0x70(%rsp),%xmm5
 2f66dd2:	movapd %xmm0,%xmm3
 2f66dd6:	minsd  -0x2f608b6(%rip),%xmm3        # 6528 <__abi_tag+0x622c>
 2f66dde:	jmp    2f66de4 <<standard::synth::Synthesizer>::set_parameters+0x1514>
 2f66de0:	movapd %xmm1,%xmm3
 2f66de4:	movsd  0x88(%rbx),%xmm0
 2f66dec:	movsd  0x90(%rbx),%xmm1
 2f66df4:	movsd  0x1bdc0(%r13),%xmm2
 2f66dfd:	cmpneqsd %xmm0,%xmm2
 2f66e02:	andpd  %xmm2,%xmm0
 2f66e06:	andnpd %xmm5,%xmm2
 2f66e0a:	orpd   %xmm0,%xmm2
 2f66e0e:	ucomisd 0x1bdc8(%r13),%xmm1
 2f66e17:	movapd %xmm2,0x70(%rsp)
 2f66e1d:	jne    2f66e21 <<standard::synth::Synthesizer>::set_parameters+0x1551>
 2f66e1f:	jnp    2f66e87 <<standard::synth::Synthesizer>::set_parameters+0x15b7>
 2f66e21:	ucomisd -0x2f60911(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f66e29:	jne    2f66e37 <<standard::synth::Synthesizer>::set_parameters+0x1567>
 2f66e2b:	jp     2f66e37 <<standard::synth::Synthesizer>::set_parameters+0x1567>
 2f66e2d:	movsd  -0x2f6090d(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66e35:	jmp    2f66e81 <<standard::synth::Synthesizer>::set_parameters+0x15b1>
 2f66e37:	mulsd  -0x2f607bf(%rip),%xmm1        # 6680 <__abi_tag+0x6384>
 2f66e3f:	movsd  -0x2f6092f(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66e47:	ucomisd %xmm1,%xmm0
 2f66e4b:	jae    2f6721b <<standard::synth::Synthesizer>::set_parameters+0x194b>
 2f66e51:	addsd  -0x2f60a11(%rip),%xmm1        # 6448 <__abi_tag+0x614c>
 2f66e59:	divsd  -0x2f608e9(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f66e61:	movsd  -0x2f60921(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f66e69:	movapd %xmm3,(%rsp)
 2f66e6e:	call   *0x52194(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f66e74:	movapd (%rsp),%xmm3
 2f66e79:	minsd  -0x2f60959(%rip),%xmm0        # 6528 <__abi_tag+0x622c>
 2f66e81:	movsd  %xmm0,0x28(%rsp)
 2f66e87:	test   %r15b,%r15b
 2f66e8a:	movapd %xmm3,(%rsp)
 2f66e8f:	je     2f6722f <<standard::synth::Synthesizer>::set_parameters+0x195f>
 2f66e95:	xorpd  %xmm0,%xmm0
 2f66e99:	movapd 0xe0(%rsp),%xmm1
 2f66ea2:	ucomisd %xmm0,%xmm1
 2f66ea6:	jb     2f68915 <<standard::synth::Synthesizer>::set_parameters+0x3045>
 2f66eac:	movsd  -0x2f6099c(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f66eb4:	ucomisd %xmm1,%xmm0
 2f66eb8:	jb     2f68915 <<standard::synth::Synthesizer>::set_parameters+0x3045>
 2f66ebe:	movsd  -0x2f6096e(%rip),%xmm0        # 6558 <__abi_tag+0x625c>
 2f66ec6:	mulsd  %xmm1,%xmm0
 2f66eca:	movapd %xmm0,%xmm1
 2f66ece:	subsd  -0x2f6099e(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f66ed6:	cvttsd2si %xmm1,%rax
 2f66edb:	cvttsd2si %xmm0,%rcx
 2f66ee0:	mov    %rcx,%rdx
 2f66ee3:	sar    $0x3f,%rdx
 2f66ee7:	and    %rax,%rdx
 2f66eea:	or     %rcx,%rdx
 2f66eed:	xor    %ebx,%ebx
 2f66eef:	xorpd  %xmm1,%xmm1
 2f66ef3:	ucomisd %xmm1,%xmm0
 2f66ef7:	cmovb  %rbx,%rdx
 2f66efb:	ucomisd -0x2f60ae3(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f66f03:	mov    $0xffffffffffffffff,%r15
 2f66f0a:	cmova  %r15,%rdx
 2f66f0e:	cmp    $0x4,%rdx
 2f66f12:	mov    $0x4,%eax
 2f66f17:	cmovb  %rdx,%rax
 2f66f1b:	lea    -0x7d56cf(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.14816045471608300104>
 2f66f22:	movzbl (%rax,%rcx,1),%eax
 2f66f26:	mov    %al,0x10(%rsp)
 2f66f2a:	mov    0x88(%rsp),%r12
 2f66f32:	movsd  0x30(%r12),%xmm0
 2f66f39:	movsd  0x38(%r12),%xmm1
 2f66f40:	movsd  %xmm1,0x60(%rsp)
 2f66f46:	mulsd  -0x2f6098e(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f66f4e:	mov    0x520bb(%rip),%r14        # 2fb9010 <_DYNAMIC+0x348>
 2f66f55:	call   *%r14
 2f66f58:	movsd  %xmm0,0xf0(%rsp)
 2f66f61:	movsd  0x60(%r12),%xmm0
 2f66f68:	mulsd  -0x2f60998(%rip),%xmm0        # 65d8 <__abi_tag+0x62dc>
 2f66f70:	call   *%r14
 2f66f73:	minsd  -0x2f60afb(%rip),%xmm0        # 6480 <__abi_tag+0x6184>
 2f66f7b:	cvttsd2si %xmm0,%rax
 2f66f80:	mov    %rax,%rcx
 2f66f83:	sar    $0x3f,%rcx
 2f66f87:	movapd %xmm0,%xmm1
 2f66f8b:	subsd  -0x2f60a5b(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f66f93:	cvttsd2si %xmm1,%rdi
 2f66f98:	xorpd  %xmm1,%xmm1
 2f66f9c:	and    %rcx,%rdi
 2f66f9f:	or     %rax,%rdi
 2f66fa2:	ucomisd %xmm1,%xmm0
 2f66fa6:	cmovb  %rbx,%rdi
 2f66faa:	ucomisd -0x2f60b92(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f66fb2:	cmova  %r15,%rdi
 2f66fb6:	cmp    $0x3,%rdi
 2f66fba:	jae    2f6892e <<standard::synth::Synthesizer>::set_parameters+0x305e>
 2f66fc0:	mov    0x1bd20(%r13),%rsi
 2f66fc7:	cmp    $0x21,%rsi
 2f66fcb:	movapd (%rsp),%xmm3
 2f66fd0:	movapd 0x40(%rsp),%xmm4
 2f66fd6:	movapd 0x90(%rsp),%xmm5
 2f66fdf:	movsd  0x30(%rsp),%xmm6
 2f66fe5:	jae    2f6888f <<standard::synth::Synthesizer>::set_parameters+0x2fbf>
 2f66feb:	test   %rsi,%rsi
 2f66fee:	je     2f6722f <<standard::synth::Synthesizer>::set_parameters+0x195f>
 2f66ff4:	movsd  0xf0(%rsp),%xmm0
 2f66ffd:	minsd  -0x2f60bb5(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f67005:	addsd  -0x2f60af5(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6700d:	maxsd  %xmm0,%xmm1
 2f67011:	movsd  -0x2f60ba1(%rip),%xmm0        # 6478 <__abi_tag+0x617c>
 2f67019:	minsd  %xmm1,%xmm0
 2f6701d:	cvttsd2si %xmm0,%rbp
 2f67022:	movsd  0x60(%rsp),%xmm1
 2f67028:	mulsd  -0x2f60ab8(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f67030:	lea    -0x2f5ddf9(%rip),%rax        # 923e <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9d8>
 2f67037:	movzbl (%rdi,%rax,1),%ebx
 2f6703b:	mov    %ebp,%eax
 2f6703d:	xorps  %xmm0,%xmm0
 2f67040:	cvtsi2sd %rax,%xmm0
 2f67045:	imul   $0xde8,%rsi,%r15
 2f6704c:	sqrtsd %xmm0,%xmm0
 2f67050:	xorpd  %xmm3,%xmm3
 2f67054:	movsd  %xmm1,0x60(%rsp)
 2f6705a:	cmpneqsd %xmm1,%xmm3
 2f6705f:	movsd  -0x2f60b4f(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f67067:	movapd %xmm3,%xmm2
 2f6706b:	andnpd %xmm1,%xmm2
 2f6706f:	andpd  %xmm0,%xmm3
 2f67073:	orpd   %xmm2,%xmm3
 2f67077:	movapd %xmm3,0xf0(%rsp)
 2f67080:	mov    %r13,%r12
 2f67083:	jmp    2f67190 <<standard::synth::Synthesizer>::set_parameters+0x18c0>
 2f67088:	nopl   0x0(%rax,%rax,1)
 2f67090:	movb   $0x0,0xde6(%r12)
 2f67099:	lea    0xde8(%r12),%r14
 2f670a1:	movzbl 0x10(%rsp),%eax
 2f670a6:	mov    %al,0x254(%r12)
 2f670ae:	movups 0x118(%rsp),%xmm0
 2f670b6:	movups 0x128(%rsp),%xmm1
 2f670be:	movups %xmm0,0xd20(%r12)
 2f670c7:	movups %xmm1,0xd30(%r12)
 2f670d0:	mov    0x138(%rsp),%rax
 2f670d8:	mov    %rax,0xd40(%r12)
 2f670e0:	movsd  0xd10(%r12),%xmm0
 2f670ea:	movsd  0xd18(%r12),%xmm1
 2f670f4:	mov    %r12,%rdi
 2f670f7:	lea    0x118(%rsp),%rsi
 2f670ff:	call   2f72220 <<standard::envelope::Envelope>::set_input>
 2f67104:	mov    %ebp,0x250(%r12)
 2f6710c:	movsd  0x60(%rsp),%xmm0
 2f67112:	movsd  %xmm0,0x230(%r12)
 2f6711c:	movzbl 0x254(%r12),%eax
 2f67125:	movsd  0xcb0(%r12),%xmm0
 2f6712f:	lea    -0x2f5ded6(%rip),%rcx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9fa>
 2f67136:	mulsd  (%rcx,%rax,8),%xmm0
 2f6713b:	divsd  0xf0(%rsp),%xmm0
 2f67144:	movsd  %xmm0,0xcc8(%r12)
 2f6714e:	mov    %bl,0x255(%r12)
 2f67156:	mov    %bl,0x27d(%r12)
 2f6715e:	mov    %bl,0x2a5(%r12)
 2f67166:	mov    %r14,%r12
 2f67169:	add    $0xfffffffffffff218,%r15
 2f67170:	movapd (%rsp),%xmm3
 2f67175:	movapd 0x40(%rsp),%xmm4
 2f6717b:	movapd 0x90(%rsp),%xmm5
 2f67184:	movsd  0x30(%rsp),%xmm6
 2f6718a:	je     2f6722f <<standard::synth::Synthesizer>::set_parameters+0x195f>
 2f67190:	movsd  %xmm5,0x118(%rsp)
 2f67199:	movaps 0xa0(%rsp),%xmm0
 2f671a1:	movsd  %xmm0,0x120(%rsp)
 2f671aa:	movsd  %xmm4,0x128(%rsp)
 2f671b3:	movapd 0xd0(%rsp),%xmm0
 2f671bc:	movsd  %xmm0,0x130(%rsp)
 2f671c5:	movsd  %xmm6,0x138(%rsp)
 2f671ce:	cmp    %bl,0x255(%r12)
 2f671d6:	jne    2f67090 <<standard::synth::Synthesizer>::set_parameters+0x17c0>
 2f671dc:	movzbl 0x10(%rsp),%eax
 2f671e1:	cmp    %al,0x254(%r12)
 2f671e9:	jne    2f6720d <<standard::synth::Synthesizer>::set_parameters+0x193d>
 2f671eb:	cmp    %ebp,0x250(%r12)
 2f671f3:	jne    2f6720d <<standard::synth::Synthesizer>::set_parameters+0x193d>
 2f671f5:	movsd  0x230(%r12),%xmm0
 2f671ff:	ucomisd 0x60(%rsp),%xmm0
 2f67205:	jne    2f6720d <<standard::synth::Synthesizer>::set_parameters+0x193d>
 2f67207:	jnp    2f67099 <<standard::synth::Synthesizer>::set_parameters+0x17c9>
 2f6720d:	andb   $0xfe,0xde6(%r12)
 2f67216:	jmp    2f67099 <<standard::synth::Synthesizer>::set_parameters+0x17c9>
 2f6721b:	movsd  %xmm1,0x28(%rsp)
 2f67221:	test   %r15b,%r15b
 2f67224:	movapd %xmm3,(%rsp)
 2f67229:	jne    2f66e95 <<standard::synth::Synthesizer>::set_parameters+0x15c5>
 2f6722f:	cmpb   $0x0,0x110(%rsp)
 2f67237:	je     2f6738d <<standard::synth::Synthesizer>::set_parameters+0x1abd>
 2f6723d:	mov    0x1bd20(%r13),%rsi
 2f67244:	cmp    $0x21,%rsi
 2f67248:	jae    2f688a3 <<standard::synth::Synthesizer>::set_parameters+0x2fd3>
 2f6724e:	test   %rsi,%rsi
 2f67251:	movapd 0xc0(%rsp),%xmm0
 2f6725a:	movsd  0x28(%rsp),%xmm1
 2f67260:	movapd 0xb0(%rsp),%xmm2
 2f67269:	movapd 0x70(%rsp),%xmm4
 2f6726f:	je     2f6738d <<standard::synth::Synthesizer>::set_parameters+0x1abd>
 2f67275:	mov    0x88(%rsp),%rax
 2f6727d:	movsd  0x98(%rax),%xmm5
 2f67285:	mulsd  -0x2f60c05(%rip),%xmm5        # 6688 <__abi_tag+0x638c>
 2f6728d:	addsd  -0x2f60e2d(%rip),%xmm5        # 6468 <__abi_tag+0x616c>
 2f67295:	movsd  %xmm5,0x10(%rsp)
 2f6729b:	imul   $0xde8,%rsi,%rbx
 2f672a2:	lea    0xdc0(%r13),%r14
 2f672a9:	lea    0x1a8(%r13),%r12
 2f672b0:	xor    %ebp,%ebp
 2f672b2:	lea    0x118(%rsp),%r15
 2f672ba:	movapd %xmm0,0xc0(%rsp)
 2f672c3:	movsd  %xmm1,0x28(%rsp)
 2f672c9:	movapd %xmm2,0xb0(%rsp)
 2f672d2:	movapd %xmm4,0x70(%rsp)
 2f672d8:	nopl   0x0(%rax,%rax,1)
 2f672e0:	movsd  %xmm0,0x118(%rsp)
 2f672e9:	movsd  %xmm2,0x120(%rsp)
 2f672f2:	movsd  %xmm3,0x128(%rsp)
 2f672fb:	movsd  %xmm4,0x130(%rsp)
 2f67304:	movsd  %xmm1,0x138(%rsp)
 2f6730d:	movsd  %xmm1,-0x8(%r14,%rbp,1)
 2f67314:	movups 0x128(%rsp),%xmm0
 2f6731c:	movups %xmm0,-0x18(%r14,%rbp,1)
 2f67322:	movups 0x118(%rsp),%xmm0
 2f6732a:	movups %xmm0,-0x28(%r14,%rbp,1)
 2f67330:	lea    (%r12,%rbp,1),%rdi
 2f67334:	movsd  -0xb0(%r14,%rbp,1),%xmm0
 2f6733e:	mov    %r15,%rsi
 2f67341:	movsd  -0x2f60e31(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f67349:	call   2f72220 <<standard::envelope::Envelope>::set_input>
 2f6734e:	movapd 0x70(%rsp),%xmm4
 2f67354:	movapd 0xb0(%rsp),%xmm2
 2f6735d:	movsd  0x28(%rsp),%xmm1
 2f67363:	movapd 0xc0(%rsp),%xmm0
 2f6736c:	movapd (%rsp),%xmm3
 2f67371:	movsd  0x10(%rsp),%xmm5
 2f67377:	movsd  %xmm5,(%r14,%rbp,1)
 2f6737d:	add    $0xde8,%rbp
 2f67384:	cmp    %rbp,%rbx
 2f67387:	jne    2f672e0 <<standard::synth::Synthesizer>::set_parameters+0x1a10>
 2f6738d:	mov    0x88(%rsp),%r12
 2f67395:	movsd  0xa8(%r12),%xmm0
 2f6739f:	ucomisd 0x1bde0(%r13),%xmm0
 2f673a8:	movapd %xmm0,(%rsp)
 2f673ad:	jne    2f673b1 <<standard::synth::Synthesizer>::set_parameters+0x1ae1>
 2f673af:	jnp    2f673f5 <<standard::synth::Synthesizer>::set_parameters+0x1b25>
 2f673b1:	movsd  -0x2f60dd9(%rip),%xmm1        # 65e0 <__abi_tag+0x62e4>
 2f673b9:	mulsd  %xmm0,%xmm1
 2f673bd:	addsd  -0x2f60f3d(%rip),%xmm1        # 6488 <__abi_tag+0x618c>
 2f673c5:	divsd  -0x2f60e55(%rip),%xmm1        # 6578 <__abi_tag+0x627c>
 2f673cd:	lea    0x188(%rsp),%rdi
 2f673d5:	mov    $0x1,%esi
 2f673da:	xorpd  %xmm0,%xmm0
 2f673de:	call   2f6c440 <standard::oscillator::panning_gains>
 2f673e3:	movupd 0x188(%rsp),%xmm0
 2f673ec:	movupd %xmm0,0x1bec0(%r13)
 2f673f5:	movsd  0x38(%rsp),%xmm0
 2f673fb:	ucomisd 0x58(%rsp),%xmm0
 2f67401:	movapd 0xe0(%rsp),%xmm1
 2f6740a:	ja     2f67436 <<standard::synth::Synthesizer>::set_parameters+0x1b66>
 2f6740c:	movsd  0xb0(%r12),%xmm0
 2f67416:	ucomisd 0x1bde8(%r13),%xmm0
 2f6741f:	jne    2f67436 <<standard::synth::Synthesizer>::set_parameters+0x1b66>
 2f67421:	jp     2f67436 <<standard::synth::Synthesizer>::set_parameters+0x1b66>
 2f67423:	lea    0x1bd38(%r13),%rax
 2f6742a:	ucomisd (%rax),%xmm1
 2f6742e:	jne    2f67436 <<standard::synth::Synthesizer>::set_parameters+0x1b66>
 2f67430:	jnp    2f67611 <<standard::synth::Synthesizer>::set_parameters+0x1d41>
 2f67436:	xorpd  %xmm0,%xmm0
 2f6743a:	ucomisd %xmm0,%xmm1
 2f6743e:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f67444:	movsd  -0x2f60f34(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f6744c:	ucomisd %xmm1,%xmm0
 2f67450:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f67456:	mulsd  -0x2f60f06(%rip),%xmm1        # 6558 <__abi_tag+0x625c>
 2f6745e:	cvttsd2si %xmm1,%rax
 2f67463:	mov    %rax,%rcx
 2f67466:	sar    $0x3f,%rcx
 2f6746a:	movapd %xmm1,%xmm0
 2f6746e:	subsd  -0x2f60f3e(%rip),%xmm0        # 6538 <__abi_tag+0x623c>
 2f67476:	cvttsd2si %xmm0,%rdx
 2f6747b:	and    %rcx,%rdx
 2f6747e:	or     %rax,%rdx
 2f67481:	xor    %eax,%eax
 2f67483:	xorpd  %xmm0,%xmm0
 2f67487:	ucomisd %xmm0,%xmm1
 2f6748b:	cmovae %rdx,%rax
 2f6748f:	ucomisd -0x2f61077(%rip),%xmm1        # 6420 <__abi_tag+0x6124>
 2f67497:	mov    $0xffffffffffffffff,%rcx
 2f6749e:	cmovbe %rax,%rcx
 2f674a2:	cmp    $0x4,%rcx
 2f674a6:	mov    $0x4,%eax
 2f674ab:	cmovb  %rcx,%rax
 2f674af:	lea    -0x7d5c63(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.14816045471608300104>
 2f674b6:	movzbl (%rax,%rcx,1),%ebx
 2f674ba:	movsd  0xb0(%r12),%xmm1
 2f674c4:	ucomisd %xmm0,%xmm1
 2f674c8:	jne    2f674cc <<standard::synth::Synthesizer>::set_parameters+0x1bfc>
 2f674ca:	jnp    2f674f2 <<standard::synth::Synthesizer>::set_parameters+0x1c22>
 2f674cc:	mulsd  -0x2f60e14(%rip),%xmm1        # 66c0 <__abi_tag+0x63c4>
 2f674d4:	addsd  -0x2f60e74(%rip),%xmm1        # 6668 <__abi_tag+0x636c>
 2f674dc:	divsd  -0x2f60e2c(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f674e4:	movsd  -0x2f60fa4(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f674ec:	call   *0x51b16(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f674f2:	mov    0x1bd20(%r13),%rsi
 2f674f9:	cmp    $0x21,%rsi
 2f674fd:	jae    2f68841 <<standard::synth::Synthesizer>::set_parameters+0x2f71>
 2f67503:	test   %rsi,%rsi
 2f67506:	je     2f67603 <<standard::synth::Synthesizer>::set_parameters+0x1d33>
 2f6750c:	movzbl %bl,%ecx
 2f6750f:	imul   $0xde8,%rsi,%rax
 2f67516:	lea    -0x2f5e2bd(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9fa>
 2f6751d:	movsd  (%rdx,%rcx,8),%xmm1
 2f67522:	mulsd  %xmm0,%xmm1
 2f67526:	xor    %ecx,%ecx
 2f67528:	movabs $0x3ff0000000000000,%rdx
 2f67532:	movsd  -0x2f610a2(%rip),%xmm2        # 6498 <__abi_tag+0x619c>
 2f6753a:	xorpd  %xmm3,%xmm3
 2f6753e:	movsd  -0x2f6102e(%rip),%xmm4        # 6518 <__abi_tag+0x621c>
 2f67546:	jmp    2f675bc <<standard::synth::Synthesizer>::set_parameters+0x1cec>
 2f67548:	nopl   0x0(%rax,%rax,1)
 2f67550:	andb   $0xfe,0xde6(%r13,%rcx,1)
 2f67559:	mov    %bl,0x254(%r13,%rcx,1)
 2f67561:	movsd  %xmm5,0x238(%r13,%rcx,1)
 2f6756b:	mov    0x250(%r13,%rcx,1),%esi
 2f67573:	xorps  %xmm5,%xmm5
 2f67576:	cvtsi2sd %rsi,%xmm5
 2f6757b:	sqrtsd %xmm5,%xmm5
 2f6757f:	movsd  0x230(%r13,%rcx,1),%xmm6
 2f67589:	cmpneqsd %xmm3,%xmm6
 2f6758e:	movapd %xmm6,%xmm7
 2f67592:	andnpd %xmm4,%xmm7
 2f67596:	andpd  %xmm5,%xmm6
 2f6759a:	orpd   %xmm7,%xmm6
 2f6759e:	movapd %xmm1,%xmm5
 2f675a2:	divsd  %xmm6,%xmm5
 2f675a6:	movsd  %xmm5,0xcc8(%r13,%rcx,1)
 2f675b0:	add    $0xde8,%rcx
 2f675b7:	cmp    %rcx,%rax
 2f675ba:	je     2f67603 <<standard::synth::Synthesizer>::set_parameters+0x1d33>
 2f675bc:	movsd  %xmm0,0xcb0(%r13,%rcx,1)
 2f675c6:	mov    %rdx,0xcf0(%r13,%rcx,1)
 2f675ce:	movsd  0x238(%r13,%rcx,1),%xmm6
 2f675d8:	movapd %xmm6,%xmm5
 2f675dc:	minsd  %xmm2,%xmm5
 2f675e0:	cmp    %bl,0x254(%r13,%rcx,1)
 2f675e8:	jne    2f67550 <<standard::synth::Synthesizer>::set_parameters+0x1c80>
 2f675ee:	ucomisd %xmm5,%xmm6
 2f675f2:	jne    2f67550 <<standard::synth::Synthesizer>::set_parameters+0x1c80>
 2f675f8:	jnp    2f67559 <<standard::synth::Synthesizer>::set_parameters+0x1c89>
 2f675fe:	jmp    2f67550 <<standard::synth::Synthesizer>::set_parameters+0x1c80>
 2f67603:	movsd  0x38(%rsp),%xmm0
 2f67609:	ucomisd 0x58(%rsp),%xmm0
 2f6760f:	ja     2f6762c <<standard::synth::Synthesizer>::set_parameters+0x1d5c>
 2f67611:	movsd  0xc8(%r12),%xmm0
 2f6761b:	ucomisd 0x1be00(%r13),%xmm0
 2f67624:	jne    2f6762c <<standard::synth::Synthesizer>::set_parameters+0x1d5c>
 2f67626:	jnp    2f687bb <<standard::synth::Synthesizer>::set_parameters+0x2eeb>
 2f6762c:	movsd  0xb8(%r12),%xmm0
 2f67636:	xorpd  %xmm1,%xmm1
 2f6763a:	ucomisd %xmm1,%xmm0
 2f6763e:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f67644:	movsd  -0x2f61134(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f6764c:	ucomisd %xmm0,%xmm1
 2f67650:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f67656:	mulsd  -0x2f61106(%rip),%xmm0        # 6558 <__abi_tag+0x625c>
 2f6765e:	cvttsd2si %xmm0,%rax
 2f67663:	mov    %rax,%rcx
 2f67666:	sar    $0x3f,%rcx
 2f6766a:	movapd %xmm0,%xmm1
 2f6766e:	subsd  -0x2f6113e(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67676:	cvttsd2si %xmm1,%rdx
 2f6767b:	and    %rcx,%rdx
 2f6767e:	or     %rax,%rdx
 2f67681:	xor    %eax,%eax
 2f67683:	xorpd  %xmm1,%xmm1
 2f67687:	ucomisd %xmm1,%xmm0
 2f6768b:	cmovae %rdx,%rax
 2f6768f:	ucomisd -0x2f61277(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67697:	mov    $0xffffffffffffffff,%rcx
 2f6769e:	cmovbe %rax,%rcx
 2f676a2:	cmp    $0x4,%rcx
 2f676a6:	mov    $0x4,%eax
 2f676ab:	cmovb  %rcx,%rax
 2f676af:	lea    -0x7d5e63(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.14816045471608300104>
 2f676b6:	movzbl (%rax,%rcx,1),%ebp
 2f676ba:	movsd  0xc8(%r12),%xmm0
 2f676c4:	movsd  %xmm0,0x10(%rsp)
 2f676ca:	movupd 0xc0(%r12),%xmm0
 2f676d4:	mulpd  -0x2f60e5c(%rip),%xmm0        # 6880 <__abi_tag+0x6584>
 2f676dc:	addpd  -0x2f60e24(%rip),%xmm0        # 68c0 <__abi_tag+0x65c4>
 2f676e4:	divpd  -0x2f60f8c(%rip),%xmm0        # 6760 <__abi_tag+0x6464>
 2f676ec:	movapd %xmm0,0x60(%rsp)
 2f676f2:	call   *0x51810(%rip)        # 2fb8f08 <exp2@GLIBC_2.29>
 2f676f8:	xorpd  %xmm7,%xmm7
 2f676fc:	movapd %xmm0,%xmm8
 2f67701:	movsd  0x10(%rsp),%xmm0
 2f67707:	ucomisd %xmm7,%xmm0
 2f6770b:	jne    2f6770f <<standard::synth::Synthesizer>::set_parameters+0x1e3f>
 2f6770d:	jnp    2f67739 <<standard::synth::Synthesizer>::set_parameters+0x1e69>
 2f6770f:	movapd 0x60(%rsp),%xmm1
 2f67715:	unpckhpd %xmm1,%xmm1
 2f67719:	movsd  -0x2f611d9(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f67721:	movsd  %xmm8,0x10(%rsp)
 2f67728:	call   *0x518da(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f6772e:	movsd  0x10(%rsp),%xmm8
 2f67735:	movapd %xmm0,%xmm7
 2f67739:	mov    0x1bd20(%r13),%rsi
 2f67740:	cmp    $0x20,%rsi
 2f67744:	ja     2f68841 <<standard::synth::Synthesizer>::set_parameters+0x2f71>
 2f6774a:	test   %rsi,%rsi
 2f6774d:	je     2f67850 <<standard::synth::Synthesizer>::set_parameters+0x1f80>
 2f67753:	movzbl %bpl,%ecx
 2f67757:	imul   $0xde8,%rsi,%rax
 2f6775e:	lea    -0x2f5e505(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9fa>
 2f67765:	movsd  (%rdx,%rcx,8),%xmm0
 2f6776a:	mulsd  %xmm7,%xmm0
 2f6776e:	xor    %ecx,%ecx
 2f67770:	movsd  -0x2f612e0(%rip),%xmm1        # 6498 <__abi_tag+0x619c>
 2f67778:	xorpd  %xmm2,%xmm2
 2f6777c:	movsd  -0x2f6126c(%rip),%xmm3        # 6518 <__abi_tag+0x621c>
 2f67784:	jmp    2f677fc <<standard::synth::Synthesizer>::set_parameters+0x1f2c>
 2f67786:	cs nopw 0x0(%rax,%rax,1)
 2f67790:	andb   $0xfd,0xde6(%r13,%rcx,1)
 2f67799:	mov    %bpl,0x27c(%r13,%rcx,1)
 2f677a1:	movsd  %xmm4,0x260(%r13,%rcx,1)
 2f677ab:	mov    0x278(%r13,%rcx,1),%edx
 2f677b3:	xorps  %xmm4,%xmm4
 2f677b6:	cvtsi2sd %rdx,%xmm4
 2f677bb:	sqrtsd %xmm4,%xmm4
 2f677bf:	movsd  0x258(%r13,%rcx,1),%xmm5
 2f677c9:	cmpneqsd %xmm2,%xmm5
 2f677ce:	movapd %xmm5,%xmm6
 2f677d2:	andnpd %xmm3,%xmm6
 2f677d6:	andpd  %xmm4,%xmm5
 2f677da:	orpd   %xmm6,%xmm5
 2f677de:	movapd %xmm0,%xmm4
 2f677e2:	divsd  %xmm5,%xmm4
 2f677e6:	movsd  %xmm4,0xcd0(%r13,%rcx,1)
 2f677f0:	add    $0xde8,%rcx
 2f677f7:	cmp    %rcx,%rax
 2f677fa:	je     2f67850 <<standard::synth::Synthesizer>::set_parameters+0x1f80>
 2f677fc:	movsd  %xmm7,0xcb8(%r13,%rcx,1)
 2f67806:	movsd  %xmm8,0xcf8(%r13,%rcx,1)
 2f67810:	movsd  0x238(%r13,%rcx,1),%xmm4
 2f6781a:	mulsd  %xmm8,%xmm4
 2f6781f:	minsd  %xmm1,%xmm4
 2f67823:	cmp    %bpl,0x27c(%r13,%rcx,1)
 2f6782b:	jne    2f67790 <<standard::synth::Synthesizer>::set_parameters+0x1ec0>
 2f67831:	movsd  0x260(%r13,%rcx,1),%xmm5
 2f6783b:	ucomisd %xmm4,%xmm5
 2f6783f:	jne    2f67790 <<standard::synth::Synthesizer>::set_parameters+0x1ec0>
 2f67845:	jp     2f67790 <<standard::synth::Synthesizer>::set_parameters+0x1ec0>
 2f6784b:	jmp    2f67799 <<standard::synth::Synthesizer>::set_parameters+0x1ec9>
 2f67850:	movsd  0x38(%rsp),%xmm0
 2f67856:	ucomisd 0x58(%rsp),%xmm0
 2f6785c:	ja     2f67879 <<standard::synth::Synthesizer>::set_parameters+0x1fa9>
 2f6785e:	movsd  0xe0(%r12),%xmm0
 2f67868:	ucomisd 0x1be18(%r13),%xmm0
 2f67871:	jne    2f67879 <<standard::synth::Synthesizer>::set_parameters+0x1fa9>
 2f67873:	jnp    2f687fe <<standard::synth::Synthesizer>::set_parameters+0x2f2e>
 2f67879:	movsd  0xd0(%r12),%xmm0
 2f67883:	xorpd  %xmm1,%xmm1
 2f67887:	ucomisd %xmm1,%xmm0
 2f6788b:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f67891:	movsd  -0x2f61381(%rip),%xmm1        # 6518 <__abi_tag+0x621c>
 2f67899:	ucomisd %xmm0,%xmm1
 2f6789d:	jb     2f688cb <<standard::synth::Synthesizer>::set_parameters+0x2ffb>
 2f678a3:	mulsd  -0x2f61353(%rip),%xmm0        # 6558 <__abi_tag+0x625c>
 2f678ab:	cvttsd2si %xmm0,%rax
 2f678b0:	mov    %rax,%rcx
 2f678b3:	sar    $0x3f,%rcx
 2f678b7:	movapd %xmm0,%xmm1
 2f678bb:	subsd  -0x2f6138b(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f678c3:	cvttsd2si %xmm1,%rdx
 2f678c8:	and    %rcx,%rdx
 2f678cb:	or     %rax,%rdx
 2f678ce:	xor    %eax,%eax
 2f678d0:	xorpd  %xmm1,%xmm1
 2f678d4:	ucomisd %xmm1,%xmm0
 2f678d8:	cmovae %rdx,%rax
 2f678dc:	ucomisd -0x2f614c4(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f678e4:	mov    $0xffffffffffffffff,%rcx
 2f678eb:	cmovbe %rax,%rcx
 2f678ef:	cmp    $0x4,%rcx
 2f678f3:	mov    $0x4,%eax
 2f678f8:	cmovb  %rcx,%rax
 2f678fc:	lea    -0x7d60b0(%rip),%rcx        # 2791853 <anon.4d64a5834b53c5f908abc54b59980e39.5.llvm.14816045471608300104>
 2f67903:	movzbl (%rax,%rcx,1),%ebp
 2f67907:	movsd  0xe0(%r12),%xmm0
 2f67911:	movsd  %xmm0,0x10(%rsp)
 2f67917:	movupd 0xd8(%r12),%xmm0
 2f67921:	mulpd  -0x2f610a9(%rip),%xmm0        # 6880 <__abi_tag+0x6584>
 2f67929:	addpd  -0x2f61071(%rip),%xmm0        # 68c0 <__abi_tag+0x65c4>
 2f67931:	divpd  -0x2f611d9(%rip),%xmm0        # 6760 <__abi_tag+0x6464>
 2f67939:	movapd %xmm0,0x60(%rsp)
 2f6793f:	call   *0x515c3(%rip)        # 2fb8f08 <exp2@GLIBC_2.29>
 2f67945:	xorpd  %xmm7,%xmm7
 2f67949:	movapd %xmm0,%xmm8
 2f6794e:	movsd  0x10(%rsp),%xmm0
 2f67954:	ucomisd %xmm7,%xmm0
 2f67958:	jne    2f6795c <<standard::synth::Synthesizer>::set_parameters+0x208c>
 2f6795a:	jnp    2f67986 <<standard::synth::Synthesizer>::set_parameters+0x20b6>
 2f6795c:	movapd 0x60(%rsp),%xmm1
 2f67962:	unpckhpd %xmm1,%xmm1
 2f67966:	movsd  -0x2f61426(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f6796e:	movsd  %xmm8,0x10(%rsp)
 2f67975:	call   *0x5168d(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f6797b:	movsd  0x10(%rsp),%xmm8
 2f67982:	movapd %xmm0,%xmm7
 2f67986:	mov    0x1bd20(%r13),%rsi
 2f6798d:	cmp    $0x20,%rsi
 2f67991:	ja     2f68841 <<standard::synth::Synthesizer>::set_parameters+0x2f71>
 2f67997:	test   %rsi,%rsi
 2f6799a:	je     2f67aa0 <<standard::synth::Synthesizer>::set_parameters+0x21d0>
 2f679a0:	movzbl %bpl,%ecx
 2f679a4:	imul   $0xde8,%rsi,%rax
 2f679ab:	lea    -0x2f5e752(%rip),%rdx        # 9260 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9fa>
 2f679b2:	movsd  (%rdx,%rcx,8),%xmm0
 2f679b7:	mulsd  %xmm7,%xmm0
 2f679bb:	xor    %ecx,%ecx
 2f679bd:	movsd  -0x2f6152d(%rip),%xmm1        # 6498 <__abi_tag+0x619c>
 2f679c5:	xorpd  %xmm2,%xmm2
 2f679c9:	movsd  -0x2f614b9(%rip),%xmm3        # 6518 <__abi_tag+0x621c>
 2f679d1:	jmp    2f67a4c <<standard::synth::Synthesizer>::set_parameters+0x217c>
 2f679d3:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f679e0:	andb   $0xfb,0xde6(%r13,%rcx,1)
 2f679e9:	mov    %bpl,0x2a4(%r13,%rcx,1)
 2f679f1:	movsd  %xmm4,0x288(%r13,%rcx,1)
 2f679fb:	mov    0x2a0(%r13,%rcx,1),%edx
 2f67a03:	xorps  %xmm4,%xmm4
 2f67a06:	cvtsi2sd %rdx,%xmm4
 2f67a0b:	sqrtsd %xmm4,%xmm4
 2f67a0f:	movsd  0x280(%r13,%rcx,1),%xmm5
 2f67a19:	cmpneqsd %xmm2,%xmm5
 2f67a1e:	movapd %xmm5,%xmm6
 2f67a22:	andnpd %xmm3,%xmm6
 2f67a26:	andpd  %xmm4,%xmm5
 2f67a2a:	orpd   %xmm6,%xmm5
 2f67a2e:	movapd %xmm0,%xmm4
 2f67a32:	divsd  %xmm5,%xmm4
 2f67a36:	movsd  %xmm4,0xcd8(%r13,%rcx,1)
 2f67a40:	add    $0xde8,%rcx
 2f67a47:	cmp    %rcx,%rax
 2f67a4a:	je     2f67aa0 <<standard::synth::Synthesizer>::set_parameters+0x21d0>
 2f67a4c:	movsd  %xmm7,0xcc0(%r13,%rcx,1)
 2f67a56:	movsd  %xmm8,0xd00(%r13,%rcx,1)
 2f67a60:	movsd  0x238(%r13,%rcx,1),%xmm4
 2f67a6a:	mulsd  %xmm8,%xmm4
 2f67a6f:	minsd  %xmm1,%xmm4
 2f67a73:	cmp    %bpl,0x2a4(%r13,%rcx,1)
 2f67a7b:	jne    2f679e0 <<standard::synth::Synthesizer>::set_parameters+0x2110>
 2f67a81:	movsd  0x288(%r13,%rcx,1),%xmm5
 2f67a8b:	ucomisd %xmm4,%xmm5
 2f67a8f:	jne    2f679e0 <<standard::synth::Synthesizer>::set_parameters+0x2110>
 2f67a95:	jp     2f679e0 <<standard::synth::Synthesizer>::set_parameters+0x2110>
 2f67a9b:	jmp    2f679e9 <<standard::synth::Synthesizer>::set_parameters+0x2119>
 2f67aa0:	movsd  0x38(%rsp),%xmm0
 2f67aa6:	ucomisd 0x58(%rsp),%xmm0
 2f67aac:	ja     2f67ae0 <<standard::synth::Synthesizer>::set_parameters+0x2210>
 2f67aae:	movsd  0xe8(%r12),%xmm0
 2f67ab8:	ucomisd 0x1be20(%r13),%xmm0
 2f67ac1:	jne    2f67ae0 <<standard::synth::Synthesizer>::set_parameters+0x2210>
 2f67ac3:	jp     2f67ae0 <<standard::synth::Synthesizer>::set_parameters+0x2210>
 2f67ac5:	movsd  0xf0(%r12),%xmm0
 2f67acf:	ucomisd 0x1be28(%r13),%xmm0
 2f67ad8:	jne    2f67ae0 <<standard::synth::Synthesizer>::set_parameters+0x2210>
 2f67ada:	jnp    2f67bab <<standard::synth::Synthesizer>::set_parameters+0x22db>
 2f67ae0:	mov    0x1bd20(%r13),%rsi
 2f67ae7:	cmp    $0x21,%rsi
 2f67aeb:	jae    2f6887b <<standard::synth::Synthesizer>::set_parameters+0x2fab>
 2f67af1:	test   %rsi,%rsi
 2f67af4:	je     2f67bab <<standard::synth::Synthesizer>::set_parameters+0x22db>
 2f67afa:	imul   $0xde8,%rsi,%rax
 2f67b01:	movupd 0xe8(%r12),%xmm0
 2f67b0b:	addpd  %xmm0,%xmm0
 2f67b0f:	movapd %xmm0,%xmm1
 2f67b13:	unpckhpd %xmm0,%xmm1
 2f67b17:	xor    %ecx,%ecx
 2f67b19:	xorpd  %xmm2,%xmm2
 2f67b1d:	jmp    2f67b36 <<standard::synth::Synthesizer>::set_parameters+0x2266>
 2f67b1f:	nop
 2f67b20:	movupd %xmm0,0xce0(%r13,%rcx,1)
 2f67b2a:	add    $0xde8,%rcx
 2f67b31:	cmp    %rcx,%rax
 2f67b34:	je     2f67bab <<standard::synth::Synthesizer>::set_parameters+0x22db>
 2f67b36:	ucomisd %xmm2,%xmm0
 2f67b3a:	setp   %dl
 2f67b3d:	setne  %sil
 2f67b41:	or     %dl,%sil
 2f67b44:	movzbl 0xde6(%r13,%rcx,1),%edx
 2f67b4d:	ucomisd 0xce0(%r13,%rcx,1),%xmm2
 2f67b57:	setp   %dil
 2f67b5b:	setne  %r8b
 2f67b5f:	or     %dil,%r8b
 2f67b62:	cmp    %r8b,%sil
 2f67b65:	je     2f67b72 <<standard::synth::Synthesizer>::set_parameters+0x22a2>
 2f67b67:	and    $0xfe,%dl
 2f67b6a:	mov    %dl,0xde6(%r13,%rcx,1)
 2f67b72:	ucomisd %xmm2,%xmm1
 2f67b76:	setp   %sil
 2f67b7a:	setne  %dil
 2f67b7e:	or     %sil,%dil
 2f67b81:	ucomisd 0xce8(%r13,%rcx,1),%xmm2
 2f67b8b:	setp   %sil
 2f67b8f:	setne  %r8b
 2f67b93:	or     %sil,%r8b
 2f67b96:	cmp    %r8b,%dil
 2f67b99:	je     2f67b20 <<standard::synth::Synthesizer>::set_parameters+0x2250>
 2f67b9b:	and    $0xfd,%dl
 2f67b9e:	mov    %dl,0xde6(%r13,%rcx,1)
 2f67ba6:	jmp    2f67b20 <<standard::synth::Synthesizer>::set_parameters+0x2250>
 2f67bab:	movsd  0xa0(%r12),%xmm3
 2f67bb5:	movsd  0x1bdd8(%r13),%xmm0
 2f67bbe:	movsd  %xmm0,0x60(%rsp)
 2f67bc4:	ucomisd %xmm0,%xmm3
 2f67bc8:	movapd (%rsp),%xmm2
 2f67bcd:	jne    2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bcf:	jp     2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bd1:	ucomisd 0x1bde0(%r13),%xmm2
 2f67bda:	jne    2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bdc:	jp     2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bde:	movsd  0x30(%r12),%xmm0
 2f67be5:	ucomisd 0x1bd68(%r13),%xmm0
 2f67bee:	jne    2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bf0:	jp     2f67c1c <<standard::synth::Synthesizer>::set_parameters+0x234c>
 2f67bf2:	xorpd  %xmm0,%xmm0
 2f67bf6:	movsd  0x1bd70(%r13),%xmm1
 2f67bff:	cmpeqsd %xmm0,%xmm1
 2f67c04:	cmpeqsd 0x38(%r12),%xmm0
 2f67c0c:	xorpd  %xmm1,%xmm0
 2f67c10:	movd   %xmm0,%eax
 2f67c14:	test   $0x1,%al
 2f67c16:	je     2f67e46 <<standard::synth::Synthesizer>::set_parameters+0x2576>
 2f67c1c:	movsd  0x38(%r12),%xmm0
 2f67c23:	mov    $0x1,%ebx
 2f67c28:	xorpd  %xmm1,%xmm1
 2f67c2c:	ucomisd %xmm1,%xmm0
 2f67c30:	mov    $0x1,%r15d
 2f67c36:	jne    2f67c61 <<standard::synth::Synthesizer>::set_parameters+0x2391>
 2f67c38:	jp     2f67c61 <<standard::synth::Synthesizer>::set_parameters+0x2391>
 2f67c3a:	movsd  0x1bd70(%r13),%xmm0
 2f67c43:	ucomisd %xmm1,%xmm0
 2f67c47:	jne    2f67cf0 <<standard::synth::Synthesizer>::set_parameters+0x2420>
 2f67c4d:	jp     2f67cf0 <<standard::synth::Synthesizer>::set_parameters+0x2420>
 2f67c53:	cmp    %rbx,%r15
 2f67c56:	je     2f67d71 <<standard::synth::Synthesizer>::set_parameters+0x24a1>
 2f67c5c:	jmp    2f67d96 <<standard::synth::Synthesizer>::set_parameters+0x24c6>
 2f67c61:	movsd  0x30(%r12),%xmm0
 2f67c68:	mulsd  -0x2f616b0(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f67c70:	movapd %xmm3,0x10(%rsp)
 2f67c76:	call   *0x51394(%rip)        # 2fb9010 <_DYNAMIC+0x348>
 2f67c7c:	movapd 0x10(%rsp),%xmm3
 2f67c82:	movapd (%rsp),%xmm2
 2f67c87:	minsd  -0x2f6183f(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f67c8f:	addsd  -0x2f6177f(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f67c97:	cvttsd2si %xmm0,%rax
 2f67c9c:	mov    %rax,%rcx
 2f67c9f:	movapd %xmm0,%xmm1
 2f67ca3:	subsd  -0x2f61773(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67cab:	cvttsd2si %xmm1,%rdx
 2f67cb0:	xorpd  %xmm1,%xmm1
 2f67cb4:	sar    $0x3f,%rcx
 2f67cb8:	and    %rcx,%rdx
 2f67cbb:	or     %rax,%rdx
 2f67cbe:	xor    %eax,%eax
 2f67cc0:	ucomisd %xmm1,%xmm0
 2f67cc4:	cmovae %rdx,%rax
 2f67cc8:	ucomisd -0x2f618b0(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67cd0:	mov    $0xffffffffffffffff,%r15
 2f67cd7:	cmovbe %rax,%r15
 2f67cdb:	movsd  0x1bd70(%r13),%xmm0
 2f67ce4:	ucomisd %xmm1,%xmm0
 2f67ce8:	jne    2f67cf0 <<standard::synth::Synthesizer>::set_parameters+0x2420>
 2f67cea:	jnp    2f67c53 <<standard::synth::Synthesizer>::set_parameters+0x2383>
 2f67cf0:	movsd  0x1bd68(%r13),%xmm0
 2f67cf9:	mulsd  -0x2f61741(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f67d01:	movapd %xmm3,0x10(%rsp)
 2f67d07:	call   *0x51303(%rip)        # 2fb9010 <_DYNAMIC+0x348>
 2f67d0d:	movapd 0x10(%rsp),%xmm3
 2f67d13:	movapd (%rsp),%xmm2
 2f67d18:	minsd  -0x2f618d0(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f67d20:	addsd  -0x2f61810(%rip),%xmm0        # 6518 <__abi_tag+0x621c>
 2f67d28:	cvttsd2si %xmm0,%rax
 2f67d2d:	mov    %rax,%rcx
 2f67d30:	sar    $0x3f,%rcx
 2f67d34:	movapd %xmm0,%xmm1
 2f67d38:	subsd  -0x2f61808(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67d40:	cvttsd2si %xmm1,%rdx
 2f67d45:	and    %rcx,%rdx
 2f67d48:	or     %rax,%rdx
 2f67d4b:	xor    %eax,%eax
 2f67d4d:	xorpd  %xmm1,%xmm1
 2f67d51:	ucomisd %xmm1,%xmm0
 2f67d55:	cmovae %rdx,%rax
 2f67d59:	ucomisd -0x2f61941(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67d61:	mov    $0xffffffffffffffff,%rbx
 2f67d68:	cmovbe %rax,%rbx
 2f67d6c:	cmp    %rbx,%r15
 2f67d6f:	jne    2f67d96 <<standard::synth::Synthesizer>::set_parameters+0x24c6>
 2f67d71:	ucomisd 0x1bde0(%r13),%xmm2
 2f67d7a:	jne    2f67d96 <<standard::synth::Synthesizer>::set_parameters+0x24c6>
 2f67d7c:	jp     2f67d96 <<standard::synth::Synthesizer>::set_parameters+0x24c6>
 2f67d7e:	cmp    $0x2,%r15
 2f67d82:	jb     2f67e46 <<standard::synth::Synthesizer>::set_parameters+0x2576>
 2f67d88:	ucomisd 0x60(%rsp),%xmm3
 2f67d8e:	jne    2f67d96 <<standard::synth::Synthesizer>::set_parameters+0x24c6>
 2f67d90:	jnp    2f67e46 <<standard::synth::Synthesizer>::set_parameters+0x2576>
 2f67d96:	unpcklpd %xmm2,%xmm3
 2f67d9a:	mulpd  -0x2f614d2(%rip),%xmm3        # 68d0 <__abi_tag+0x65d4>
 2f67da2:	addpd  -0x2f614ca(%rip),%xmm3        # 68e0 <__abi_tag+0x65e4>
 2f67daa:	divpd  -0x2f61682(%rip),%xmm3        # 6730 <__abi_tag+0x6434>
 2f67db2:	movapd %xmm3,%xmm1
 2f67db6:	unpckhpd %xmm3,%xmm1
 2f67dba:	lea    0x118(%rsp),%rdi
 2f67dc2:	mov    %r15,%rsi
 2f67dc5:	movapd %xmm3,%xmm0
 2f67dc9:	call   2f6c440 <standard::oscillator::panning_gains>
 2f67dce:	movups 0x178(%rsp),%xmm0
 2f67dd6:	movups %xmm0,0x1beb0(%r13)
 2f67dde:	movups 0x168(%rsp),%xmm0
 2f67de6:	movups %xmm0,0x1bea0(%r13)
 2f67dee:	movups 0x158(%rsp),%xmm0
 2f67df6:	movups %xmm0,0x1be90(%r13)
 2f67dfe:	movupd 0x118(%rsp),%xmm0
 2f67e07:	movupd 0x128(%rsp),%xmm1
 2f67e10:	movupd 0x138(%rsp),%xmm2
 2f67e19:	movupd 0x148(%rsp),%xmm3
 2f67e22:	movupd %xmm3,0x1be80(%r13)
 2f67e2b:	movupd %xmm2,0x1be70(%r13)
 2f67e34:	movupd %xmm1,0x1be60(%r13)
 2f67e3d:	movupd %xmm0,0x1be50(%r13)
 2f67e46:	movsd  0xf8(%r12),%xmm0
 2f67e50:	movsd  %xmm0,(%rsp)
 2f67e55:	ucomisd 0x1be30(%r13),%xmm0
 2f67e5e:	jne    2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e60:	jp     2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e62:	movsd  0x100(%r12),%xmm0
 2f67e6c:	ucomisd 0x1be38(%r13),%xmm0
 2f67e75:	jne    2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e77:	jp     2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e79:	movsd  0x108(%r12),%xmm0
 2f67e83:	ucomisd 0x1be40(%r13),%xmm0
 2f67e8c:	jne    2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e8e:	jp     2f67eae <<standard::synth::Synthesizer>::set_parameters+0x25de>
 2f67e90:	movsd  0x38(%rsp),%xmm0
 2f67e96:	ucomisd 0x58(%rsp),%xmm0
 2f67e9c:	jbe    2f67f8b <<standard::synth::Synthesizer>::set_parameters+0x26bb>
 2f67ea2:	movsd  0x48(%r12),%xmm0
 2f67ea9:	jmp    2f680c0 <<standard::synth::Synthesizer>::set_parameters+0x27f0>
 2f67eae:	movsd  -0x2f618de(%rip),%xmm0        # 65d8 <__abi_tag+0x62dc>
 2f67eb6:	mulsd  (%rsp),%xmm0
 2f67ebb:	call   *0x5114f(%rip)        # 2fb9010 <_DYNAMIC+0x348>
 2f67ec1:	minsd  -0x2f61a49(%rip),%xmm0        # 6480 <__abi_tag+0x6184>
 2f67ec9:	cvttsd2si %xmm0,%rax
 2f67ece:	mov    %rax,%rcx
 2f67ed1:	sar    $0x3f,%rcx
 2f67ed5:	movapd %xmm0,%xmm1
 2f67ed9:	subsd  -0x2f619a9(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f67ee1:	cvttsd2si %xmm1,%rdx
 2f67ee6:	and    %rcx,%rdx
 2f67ee9:	or     %rax,%rdx
 2f67eec:	xor    %eax,%eax
 2f67eee:	xorpd  %xmm1,%xmm1
 2f67ef2:	ucomisd %xmm1,%xmm0
 2f67ef6:	cmovae %rdx,%rax
 2f67efa:	ucomisd -0x2f61ae2(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f67f02:	mov    $0xffffffffffffffff,%rdi
 2f67f09:	cmovbe %rax,%rdi
 2f67f0d:	cmp    $0x3,%rdi
 2f67f11:	jae    2f68903 <<standard::synth::Synthesizer>::set_parameters+0x3033>
 2f67f17:	lea    -0x7d66ce(%rip),%rax        # 2791850 <anon.4d64a5834b53c5f908abc54b59980e39.3.llvm.14816045471608300104>
 2f67f1e:	movzbl (%rdi,%rax,1),%ebx
 2f67f22:	movsd  0x100(%r12),%xmm1
 2f67f2c:	movsd  0x108(%r12),%xmm0
 2f67f36:	movsd  %xmm0,0x10(%rsp)
 2f67f3c:	mulsd  -0x2f6194c(%rip),%xmm1        # 65f8 <__abi_tag+0x62fc>
 2f67f44:	divsd  -0x2f61894(%rip),%xmm1        # 66b8 <__abi_tag+0x63bc>
 2f67f4c:	movsd  -0x2f61a0c(%rip),%xmm0        # 6548 <__abi_tag+0x624c>
 2f67f54:	call   *0x510ae(%rip)        # 2fb9008 <pow@GLIBC_2.29>
 2f67f5a:	movsd  %xmm0,0x1bd00(%r13)
 2f67f63:	movsd  0x10(%rsp),%xmm0
 2f67f69:	movsd  %xmm0,0x1bd08(%r13)
 2f67f72:	mov    %bl,0x1bd10(%r13)
 2f67f79:	movsd  0x38(%rsp),%xmm0
 2f67f7f:	ucomisd 0x58(%rsp),%xmm0
 2f67f85:	ja     2f67ea2 <<standard::synth::Synthesizer>::set_parameters+0x25d2>
 2f67f8b:	movsd  0x48(%r12),%xmm0
 2f67f92:	ucomisd 0x1bd80(%r13),%xmm0
 2f67f9b:	jne    2f680c0 <<standard::synth::Synthesizer>::set_parameters+0x27f0>
 2f67fa1:	jp     2f680c0 <<standard::synth::Synthesizer>::set_parameters+0x27f0>
 2f67fa7:	movsd  0x50(%r12),%xmm1
 2f67fae:	ucomisd 0x1bd88(%r13),%xmm1
 2f67fb7:	jne    2f680c0 <<standard::synth::Synthesizer>::set_parameters+0x27f0>
 2f67fbd:	jp     2f680c0 <<standard::synth::Synthesizer>::set_parameters+0x27f0>
 2f67fc3:	movsd  0x58(%r12),%xmm0
 2f67fca:	ucomisd 0x1bd90(%r13),%xmm0
 2f67fd3:	jne    2f67fdb <<standard::synth::Synthesizer>::set_parameters+0x270b>
 2f67fd5:	jnp    2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f67fdb:	mov    0x1bd20(%r13),%rsi
 2f67fe2:	cmp    $0x21,%rsi
 2f67fe6:	jae    2f688b7 <<standard::synth::Synthesizer>::set_parameters+0x2fe7>
 2f67fec:	test   %rsi,%rsi
 2f67fef:	je     2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f67ff5:	mulsd  -0x2f61a75(%rip),%xmm0        # 6588 <__abi_tag+0x628c>
 2f67ffd:	addsd  -0x2f61a95(%rip),%xmm0        # 6570 <__abi_tag+0x6274>
 2f68005:	imul   $0xde8,%rsi,%rsi
 2f6800c:	lea    -0xde8(%rsi),%rcx
 2f68013:	movabs $0x49a2cdf358049a2d,%rdx
 2f6801d:	mov    %rcx,%rax
 2f68020:	mul    %rdx
 2f68023:	shr    $0xa,%edx
 2f68026:	inc    %edx
 2f68028:	mov    %r13,%rax
 2f6802b:	and    $0x7,%edx
 2f6802e:	je     2f68057 <<standard::synth::Synthesizer>::set_parameters+0x2787>
 2f68030:	imul   $0xde8,%rdx,%rdx
 2f68037:	mov    %r13,%rax
 2f6803a:	nopw   0x0(%rax,%rax,1)
 2f68040:	movsd  %xmm0,0xd90(%rax)
 2f68048:	add    $0xde8,%rax
 2f6804e:	add    $0xfffffffffffff218,%rdx
 2f68055:	jne    2f68040 <<standard::synth::Synthesizer>::set_parameters+0x2770>
 2f68057:	cmp    $0x6158,%rcx
 2f6805e:	jb     2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f68064:	add    %r13,%rsi
 2f68067:	nopw   0x0(%rax,%rax,1)
 2f68070:	movsd  %xmm0,0xd90(%rax)
 2f68078:	movsd  %xmm0,0x1b78(%rax)
 2f68080:	movsd  %xmm0,0x2960(%rax)
 2f68088:	movsd  %xmm0,0x3748(%rax)
 2f68090:	movsd  %xmm0,0x4530(%rax)
 2f68098:	movsd  %xmm0,0x5318(%rax)
 2f680a0:	movsd  %xmm0,0x6100(%rax)
 2f680a8:	movsd  %xmm0,0x6ee8(%rax)
 2f680b0:	add    $0x6f40,%rax
 2f680b6:	cmp    %rsi,%rax
 2f680b9:	jne    2f68070 <<standard::synth::Synthesizer>::set_parameters+0x27a0>
 2f680bb:	jmp    2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f680c0:	mulsd  -0x2f61b08(%rip),%xmm0        # 65c0 <__abi_tag+0x62c4>
 2f680c8:	call   *0x50f42(%rip)        # 2fb9010 <_DYNAMIC+0x348>
 2f680ce:	minsd  -0x2f61c86(%rip),%xmm0        # 6450 <__abi_tag+0x6154>
 2f680d6:	cvttsd2si %xmm0,%rax
 2f680db:	mov    %rax,%rcx
 2f680de:	sar    $0x3f,%rcx
 2f680e2:	movapd %xmm0,%xmm1
 2f680e6:	subsd  -0x2f61bb6(%rip),%xmm1        # 6538 <__abi_tag+0x623c>
 2f680ee:	cvttsd2si %xmm1,%rdx
 2f680f3:	and    %rcx,%rdx
 2f680f6:	or     %rax,%rdx
 2f680f9:	xor    %eax,%eax
 2f680fb:	xorpd  %xmm1,%xmm1
 2f680ff:	ucomisd %xmm1,%xmm0
 2f68103:	cmovae %rdx,%rax
 2f68107:	ucomisd -0x2f61cef(%rip),%xmm0        # 6420 <__abi_tag+0x6124>
 2f6810f:	mov    $0xffffffffffffffff,%rdi
 2f68116:	cmovbe %rax,%rdi
 2f6811a:	cmp    $0x7,%rdi
 2f6811e:	jae    2f688f1 <<standard::synth::Synthesizer>::set_parameters+0x3021>
 2f68124:	mov    0x1bd20(%r13),%rsi
 2f6812b:	cmp    $0x21,%rsi
 2f6812f:	jae    2f68867 <<standard::synth::Synthesizer>::set_parameters+0x2f97>
 2f68135:	test   %rsi,%rsi
 2f68138:	je     2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f6813e:	lea    -0x2f5ef04(%rip),%rax        # 9241 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9db>
 2f68145:	movsd  0x50(%r12),%xmm0
 2f6814c:	movsd  0x58(%r12),%xmm1
 2f68153:	mulsd  -0x2f61b33(%rip),%xmm0        # 6628 <__abi_tag+0x632c>
 2f6815b:	addsd  -0x2f61b93(%rip),%xmm0        # 65d0 <__abi_tag+0x62d4>
 2f68163:	mulsd  -0x2f61be3(%rip),%xmm1        # 6588 <__abi_tag+0x628c>
 2f6816b:	addsd  -0x2f61c03(%rip),%xmm1        # 6570 <__abi_tag+0x6274>
 2f68173:	movsd  %xmm1,0x10(%rsp)
 2f68179:	movzbl (%rdi,%rax,1),%ebx
 2f6817d:	imul   $0xde8,%rsi,%r14
 2f68184:	divsd  -0x2f61bc4(%rip),%xmm0        # 65c8 <__abi_tag+0x62cc>
 2f6818c:	call   *0x50d76(%rip)        # 2fb8f08 <exp2@GLIBC_2.29>
 2f68192:	movsd  0x10(%rsp),%xmm1
 2f68198:	lea    -0xde8(%r14),%rcx
 2f6819f:	movabs $0x49a2cdf358049a2d,%rdx
 2f681a9:	mov    %rcx,%rax
 2f681ac:	mul    %rdx
 2f681af:	shr    $0xa,%edx
 2f681b2:	inc    %edx
 2f681b4:	mov    %r13,%rax
 2f681b7:	and    $0x7,%edx
 2f681ba:	je     2f681f5 <<standard::synth::Synthesizer>::set_parameters+0x2925>
 2f681bc:	imul   $0xde8,%rdx,%rdx
 2f681c3:	mov    %r13,%rax
 2f681c6:	cs nopw 0x0(%rax,%rax,1)
 2f681d0:	mov    %bl,0xde5(%rax)
 2f681d6:	movsd  %xmm0,0xd88(%rax)
 2f681de:	movsd  %xmm1,0xd90(%rax)
 2f681e6:	add    $0xde8,%rax
 2f681ec:	add    $0xfffffffffffff218,%rdx
 2f681f3:	jne    2f681d0 <<standard::synth::Synthesizer>::set_parameters+0x2900>
 2f681f5:	cmp    $0x6158,%rcx
 2f681fc:	jb     2f682cf <<standard::synth::Synthesizer>::set_parameters+0x29ff>
 2f68202:	add    %r13,%r14
 2f68205:	data16 cs nopw 0x0(%rax,%rax,1)
 2f68210:	mov    %bl,0xde5(%rax)
 2f68216:	movsd  %xmm0,0xd88(%rax)
 2f6821e:	movsd  %xmm1,0xd90(%rax)
 2f68226:	mov    %bl,0x1bcd(%rax)
 2f6822c:	movsd  %xmm0,0x1b70(%rax)
 2f68234:	movsd  %xmm1,0x1b78(%rax)
 2f6823c:	mov    %bl,0x29b5(%rax)
 2f68242:	movsd  %xmm0,0x2958(%rax)
 2f6824a:	movsd  %xmm1,0x2960(%rax)
 2f68252:	mov    %bl,0x379d(%rax)
 2f68258:	movsd  %xmm0,0x3740(%rax)
 2f68260:	movsd  %xmm1,0x3748(%rax)
 2f68268:	mov    %bl,0x4585(%rax)
 2f6826e:	movsd  %xmm0,0x4528(%rax)
 2f68276:	movsd  %xmm1,0x4530(%rax)
 2f6827e:	mov    %bl,0x536d(%rax)
 2f68284:	movsd  %xmm0,0x5310(%rax)
 2f6828c:	movsd  %xmm1,0x5318(%rax)
 2f68294:	mov    %bl,0x6155(%rax)
 2f6829a:	movsd  %xmm0,0x60f8(%rax)
 2f682a2:	movsd  %xmm1,0x6100(%rax)
 2f682aa:	mov    %bl,0x6f3d(%rax)
 2f682b0:	movsd  %xmm0,0x6ee0(%rax)
 2f682b8:	movsd  %xmm1,0x6ee8(%rax)
 2f682c0:	add    $0x6f40,%rax
 2f682c6:	cmp    %r14,%rax
 2f682c9:	jne    2f68210 <<standard::synth::Synthesizer>::set_parameters+0x2940>
 2f682cf:	movsd  0x1be30(%r13),%xmm0
 2f682d8:	movsd  %xmm0,0x10(%rsp)
 2f682de:	mov    $0x110,%edx
 2f682e3:	lea    0x1bd38(%r13),%rdi
 2f682ea:	mov    %r12,%rsi
 2f682ed:	call   *0x50c2d(%rip)        # 2fb8f20 <memcpy@GLIBC_2.14>
 2f682f3:	movsd  (%rsp),%xmm0
 2f682f8:	ucomisd 0x10(%rsp),%xmm0
 2f682fe:	mov    $0x1,%al
 2f68300:	jne    2f68308 <<standard::synth::Synthesizer>::set_parameters+0x2a38>
 2f68302:	jnp    2f687a9 <<standard::synth::Synthesizer>::set_parameters+0x2ed9>
 2f68308:	cmpb   $0x0,0x1bee0(%r13)
 2f68310:	jne    2f687a9 <<standard::synth::Synthesizer>::set_parameters+0x2ed9>
 2f68316:	movzbl 0x1bd10(%r13),%ecx
 2f6831e:	mov    %cl,0x1bee2(%r13)
 2f68325:	xorpd  %xmm0,%xmm0
 2f68329:	movupd %xmm0,0xd48(%r13)
 2f68332:	movupd %xmm0,0xd58(%r13)
 2f6833b:	movupd %xmm0,0xd68(%r13)
 2f68344:	movupd %xmm0,0xd78(%r13)
 2f6834d:	movupd %xmm0,0x1b30(%r13)
 2f68356:	movupd %xmm0,0x1b40(%r13)
 2f6835f:	movupd %xmm0,0x1b50(%r13)
 2f68368:	movupd %xmm0,0x1b60(%r13)
 2f68371:	movupd %xmm0,0x2918(%r13)
 2f6837a:	movupd %xmm0,0x2928(%r13)
 2f68383:	movupd %xmm0,0x2938(%r13)
 2f6838c:	movupd %xmm0,0x2948(%r13)
 2f68395:	movupd %xmm0,0x3700(%r13)
 2f6839e:	movupd %xmm0,0x3710(%r13)
 2f683a7:	movupd %xmm0,0x3720(%r13)
 2f683b0:	movupd %xmm0,0x3730(%r13)
 2f683b9:	movupd %xmm0,0x4518(%r13)
 2f683c2:	movupd %xmm0,0x4508(%r13)
 2f683cb:	movupd %xmm0,0x44f8(%r13)
 2f683d4:	movupd %xmm0,0x44e8(%r13)
 2f683dd:	movupd %xmm0,0x5300(%r13)
 2f683e6:	movupd %xmm0,0x52f0(%r13)
 2f683ef:	movupd %xmm0,0x52e0(%r13)
 2f683f8:	movupd %xmm0,0x52d0(%r13)
 2f68401:	movupd %xmm0,0x60e8(%r13)
 2f6840a:	movupd %xmm0,0x60d8(%r13)
 2f68413:	movupd %xmm0,0x60c8(%r13)
 2f6841c:	movupd %xmm0,0x60b8(%r13)
 2f68425:	movupd %xmm0,0x6ed0(%r13)
 2f6842e:	movupd %xmm0,0x6ec0(%r13)
 2f68437:	movupd %xmm0,0x6eb0(%r13)
 2f68440:	movupd %xmm0,0x6ea0(%r13)
 2f68449:	movupd %xmm0,0x7cb8(%r13)
 2f68452:	movupd %xmm0,0x7ca8(%r13)
 2f6845b:	movupd %xmm0,0x7c98(%r13)
 2f68464:	movupd %xmm0,0x7c88(%r13)
 2f6846d:	movupd %xmm0,0x8aa0(%r13)
 2f68476:	movupd %xmm0,0x8a90(%r13)
 2f6847f:	movupd %xmm0,0x8a80(%r13)
 2f68488:	movupd %xmm0,0x8a70(%r13)
 2f68491:	movupd %xmm0,0x9888(%r13)
 2f6849a:	movupd %xmm0,0x9878(%r13)
 2f684a3:	movupd %xmm0,0x9868(%r13)
 2f684ac:	movupd %xmm0,0x9858(%r13)
 2f684b5:	movupd %xmm0,0xa670(%r13)
 2f684be:	movupd %xmm0,0xa660(%r13)
 2f684c7:	movupd %xmm0,0xa650(%r13)
 2f684d0:	movupd %xmm0,0xa640(%r13)
 2f684d9:	movupd %xmm0,0xb458(%r13)
 2f684e2:	movupd %xmm0,0xb448(%r13)
 2f684eb:	movupd %xmm0,0xb438(%r13)
 2f684f4:	movupd %xmm0,0xb428(%r13)
 2f684fd:	movupd %xmm0,0xc240(%r13)
 2f68506:	movupd %xmm0,0xc230(%r13)
 2f6850f:	movupd %xmm0,0xc220(%r13)
 2f68518:	movupd %xmm0,0xc210(%r13)
 2f68521:	movupd %xmm0,0xd028(%r13)
 2f6852a:	movupd %xmm0,0xd018(%r13)
 2f68533:	movupd %xmm0,0xd008(%r13)
 2f6853c:	movupd %xmm0,0xcff8(%r13)
 2f68545:	movupd %xmm0,0xde10(%r13)
 2f6854e:	movupd %xmm0,0xde00(%r13)
 2f68557:	movupd %xmm0,0xddf0(%r13)
 2f68560:	movupd %xmm0,0xdde0(%r13)
 2f68569:	movupd %xmm0,0xebf8(%r13)
 2f68572:	movupd %xmm0,0xebe8(%r13)
 2f6857b:	movupd %xmm0,0xebd8(%r13)
 2f68584:	movupd %xmm0,0xebc8(%r13)
 2f6858d:	movupd %xmm0,0xf9e0(%r13)
 2f68596:	movupd %xmm0,0xf9d0(%r13)
 2f6859f:	movupd %xmm0,0xf9c0(%r13)
 2f685a8:	movupd %xmm0,0xf9b0(%r13)
 2f685b1:	movupd %xmm0,0x107c8(%r13)
 2f685ba:	movupd %xmm0,0x107b8(%r13)
 2f685c3:	movupd %xmm0,0x107a8(%r13)
 2f685cc:	movupd %xmm0,0x10798(%r13)
 2f685d5:	movupd %xmm0,0x115b0(%r13)
 2f685de:	movupd %xmm0,0x115a0(%r13)
 2f685e7:	movupd %xmm0,0x11590(%r13)
 2f685f0:	movupd %xmm0,0x11580(%r13)
 2f685f9:	movupd %xmm0,0x12398(%r13)
 2f68602:	movupd %xmm0,0x12388(%r13)
 2f6860b:	movupd %xmm0,0x12378(%r13)
 2f68614:	movupd %xmm0,0x12368(%r13)
 2f6861d:	movupd %xmm0,0x13180(%r13)
 2f68626:	movupd %xmm0,0x13170(%r13)
 2f6862f:	movupd %xmm0,0x13160(%r13)
 2f68638:	movupd %xmm0,0x13150(%r13)
 2f68641:	movupd %xmm0,0x13f68(%r13)
 2f6864a:	movupd %xmm0,0x13f58(%r13)
 2f68653:	movupd %xmm0,0x13f48(%r13)
 2f6865c:	movupd %xmm0,0x13f38(%r13)
 2f68665:	movupd %xmm0,0x14d50(%r13)
 2f6866e:	movupd %xmm0,0x14d40(%r13)
 2f68677:	movupd %xmm0,0x14d30(%r13)
 2f68680:	movupd %xmm0,0x14d20(%r13)
 2f68689:	movupd %xmm0,0x15b38(%r13)
 2f68692:	movupd %xmm0,0x15b28(%r13)
 2f6869b:	movupd %xmm0,0x15b18(%r13)
 2f686a4:	movupd %xmm0,0x15b08(%r13)
 2f686ad:	movupd %xmm0,0x16920(%r13)
 2f686b6:	movupd %xmm0,0x16910(%r13)
 2f686bf:	movupd %xmm0,0x16900(%r13)
 2f686c8:	movupd %xmm0,0x168f0(%r13)
 2f686d1:	movupd %xmm0,0x17708(%r13)
 2f686da:	movupd %xmm0,0x176f8(%r13)
 2f686e3:	movupd %xmm0,0x176e8(%r13)
 2f686ec:	movupd %xmm0,0x176d8(%r13)
 2f686f5:	movupd %xmm0,0x184f0(%r13)
 2f686fe:	movupd %xmm0,0x184e0(%r13)
 2f68707:	movupd %xmm0,0x184d0(%r13)
 2f68710:	movupd %xmm0,0x184c0(%r13)
 2f68719:	movupd %xmm0,0x192d8(%r13)
 2f68722:	movupd %xmm0,0x192c8(%r13)
 2f6872b:	movupd %xmm0,0x192b8(%r13)
 2f68734:	movupd %xmm0,0x192a8(%r13)
 2f6873d:	movupd %xmm0,0x1a0c0(%r13)
 2f68746:	movupd %xmm0,0x1a0b0(%r13)
 2f6874f:	movupd %xmm0,0x1a0a0(%r13)
 2f68758:	movupd %xmm0,0x1a090(%r13)
 2f68761:	movupd %xmm0,0x1aea8(%r13)
 2f6876a:	movupd %xmm0,0x1ae98(%r13)
 2f68773:	movupd %xmm0,0x1ae88(%r13)
 2f6877c:	movupd %xmm0,0x1ae78(%r13)
 2f68785:	movupd %xmm0,0x1bc90(%r13)
 2f6878e:	movupd %xmm0,0x1bc80(%r13)
 2f68797:	movupd %xmm0,0x1bc70(%r13)
 2f687a0:	movupd %xmm0,0x1bc60(%r13)
 2f687a9:	add    $0x1f8,%rsp
 2f687b0:	pop    %rbx
 2f687b1:	pop    %r12
 2f687b3:	pop    %r13
 2f687b5:	pop    %r14
 2f687b7:	pop    %r15
 2f687b9:	pop    %rbp
 2f687ba:	ret
 2f687bb:	movsd  0xb8(%r12),%xmm0
 2f687c5:	ucomisd 0x1bdf0(%r13),%xmm0
 2f687ce:	jne    2f67636 <<standard::synth::Synthesizer>::set_parameters+0x1d66>
 2f687d4:	jp     2f67636 <<standard::synth::Synthesizer>::set_parameters+0x1d66>
 2f687da:	movsd  0xc0(%r12),%xmm1
 2f687e4:	ucomisd 0x1bdf8(%r13),%xmm1
 2f687ed:	jne    2f67636 <<standard::synth::Synthesizer>::set_parameters+0x1d66>
 2f687f3:	jp     2f67636 <<standard::synth::Synthesizer>::set_parameters+0x1d66>
 2f687f9:	jmp    2f6785e <<standard::synth::Synthesizer>::set_parameters+0x1f8e>
 2f687fe:	movsd  0xd0(%r12),%xmm0
 2f68808:	ucomisd 0x1be08(%r13),%xmm0
 2f68811:	jne    2f67883 <<standard::synth::Synthesizer>::set_parameters+0x1fb3>
 2f68817:	jp     2f67883 <<standard::synth::Synthesizer>::set_parameters+0x1fb3>
 2f6881d:	movsd  0xd8(%r12),%xmm1
 2f68827:	ucomisd 0x1be10(%r13),%xmm1
 2f68830:	jne    2f67883 <<standard::synth::Synthesizer>::set_parameters+0x1fb3>
 2f68836:	jp     2f67883 <<standard::synth::Synthesizer>::set_parameters+0x1fb3>
 2f6883c:	jmp    2f67aae <<standard::synth::Synthesizer>::set_parameters+0x21de>
 2f68841:	lea    0x4de68(%rip),%rcx        # 2fb66b0 <__frame_dummy_init_array_entry+0x3c0>
 2f68848:	mov    $0x20,%edx
 2f6884d:	xor    %edi,%edi
 2f6884f:	call   *0x506c3(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f68855:	lea    0x4de9c(%rip),%rcx        # 2fb66f8 <__frame_dummy_init_array_entry+0x408>
 2f6885c:	mov    $0x20,%edx
 2f68861:	call   *0x506b1(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f68867:	lea    0x4ddfa(%rip),%rcx        # 2fb6668 <__frame_dummy_init_array_entry+0x378>
 2f6886e:	mov    $0x20,%edx
 2f68873:	xor    %edi,%edi
 2f68875:	call   *0x5069d(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f6887b:	lea    0x4ddfe(%rip),%rcx        # 2fb6680 <__frame_dummy_init_array_entry+0x390>
 2f68882:	mov    $0x20,%edx
 2f68887:	xor    %edi,%edi
 2f68889:	call   *0x50689(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f6888f:	lea    0x4de4a(%rip),%rcx        # 2fb66e0 <__frame_dummy_init_array_entry+0x3f0>
 2f68896:	mov    $0x20,%edx
 2f6889b:	xor    %edi,%edi
 2f6889d:	call   *0x50675(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f688a3:	lea    0x4de1e(%rip),%rcx        # 2fb66c8 <__frame_dummy_init_array_entry+0x3d8>
 2f688aa:	mov    $0x20,%edx
 2f688af:	xor    %edi,%edi
 2f688b1:	call   *0x50661(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f688b7:	lea    0x4dd7a(%rip),%rcx        # 2fb6638 <__frame_dummy_init_array_entry+0x348>
 2f688be:	mov    $0x20,%edx
 2f688c3:	xor    %edi,%edi
 2f688c5:	call   *0x5064d(%rip)        # 2fb8f18 <_DYNAMIC+0x250>
 2f688cb:	lea    -0x2f5f68a(%rip),%rdi        # 9248 <anon.4d64a5834b53c5f908abc54b59980e39.0.llvm.14816045471608300104+0x9e2>
 2f688d2:	lea    0x4ddbf(%rip),%rdx        # 2fb6698 <__frame_dummy_init_array_entry+0x3a8>
 2f688d9:	mov    $0x12,%esi
 2f688de:	call   *0x506fc(%rip)        # 2fb8fe0 <_DYNAMIC+0x318>
 2f688e4:	lea    0x4dd05(%rip),%rdi        # 2fb65f0 <__frame_dummy_init_array_entry+0x300>
 2f688eb:	call   *0x506ff(%rip)        # 2fb8ff0 <_DYNAMIC+0x328>
 2f688f1:	lea    0x4dd58(%rip),%rdx        # 2fb6650 <__frame_dummy_init_array_entry+0x360>
 2f688f8:	mov    $0x7,%esi
 2f688fd:	call   *0x505fd(%rip)        # 2fb8f00 <_DYNAMIC+0x238>
 2f68903:	lea    0x4dfee(%rip),%rdx        # 2fb68f8 <anon.4d64a5834b53c5f908abc54b59980e39.4.llvm.14816045471608300104>
 2f6890a:	mov    $0x3,%esi
 2f6890f:	call   *0x505eb(%rip)        # 2fb8f00 <_DYNAMIC+0x238>
 2f68915:	lea    -0x2f6206c(%rip),%rdi        # 68b0 <__abi_tag+0x65b4>
 2f6891c:	lea    0x4dce5(%rip),%rdx        # 2fb6608 <__frame_dummy_init_array_entry+0x318>
 2f68923:	mov    $0x10,%esi
 2f68928:	call   *0x506b2(%rip)        # 2fb8fe0 <_DYNAMIC+0x318>
 2f6892e:	lea    0x4dceb(%rip),%rdx        # 2fb6620 <__frame_dummy_init_array_entry+0x330>
 2f68935:	mov    $0x3,%esi
 2f6893a:	call   *0x505c0(%rip)        # 2fb8f00 <_DYNAMIC+0x238>
 2f68940:	movsd  0xf0(%rbx),%xmm0
 2f68948:	ucomisd 0x1be28(%r13),%xmm0
 2f68951:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f68957:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6895d:	movsd  0xf8(%rbx),%xmm0
 2f68965:	ucomisd 0x1be30(%r13),%xmm0
 2f6896e:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f68974:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f6897a:	movsd  0x100(%rbx),%xmm0
 2f68982:	ucomisd 0x1be38(%r13),%xmm0
 2f6898b:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f68991:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f68997:	movsd  0x108(%rbx),%xmm0
 2f6899f:	ucomisd 0x1be40(%r13),%xmm0
 2f689a8:	jne    2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f689ae:	jp     2f65bf4 <<standard::synth::Synthesizer>::set_parameters+0x324>
 2f689b4:	xor    %eax,%eax
 2f689b6:	jmp    2f687a9 <<standard::synth::Synthesizer>::set_parameters+0x2ed9>
