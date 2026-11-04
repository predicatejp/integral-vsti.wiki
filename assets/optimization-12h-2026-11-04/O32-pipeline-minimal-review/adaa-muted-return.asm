0000000002f69af0 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>>:
 2f69af0:	48 89 f0             	mov    %rsi,%rax
 2f69af3:	48 8b b6 80 02 00 00 	mov    0x280(%rsi),%rsi
 2f69afa:	48 83 fe 08          	cmp    $0x8,%rsi
 2f69afe:	0f 83 db 02 00 00    	jae    2f69ddf <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2ef>
 2f69b04:	48 85 f6             	test   %rsi,%rsi
 2f69b07:	0f 84 a9 02 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69b0d:	f2 0f 10 42 10       	movsd  0x10(%rdx),%xmm0
 2f69b12:	f2 0f 10 98 d8 01 00 	movsd  0x1d8(%rax),%xmm3
 2f69b19:	00 
 2f69b1a:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69b1e:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69b22:	f2 0f 10 88 18 03 00 	movsd  0x318(%rax),%xmm1
 2f69b29:	00 
 2f69b2a:	0f b6 88 50 03 00 00 	movzbl 0x350(%rax),%ecx
 2f69b31:	84 c9                	test   %cl,%cl
 2f69b33:	75 0a                	jne    2f69b3f <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x4f>
 2f69b35:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69b39:	f2 0f 5c e1          	subsd  %xmm1,%xmm4
 2f69b3d:	eb 08                	jmp    2f69b47 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x57>
 2f69b3f:	f2 0f 10 a0 10 02 00 	movsd  0x210(%rax),%xmm4
 2f69b46:	00 
 2f69b47:	f2 0f 58 d9          	addsd  %xmm1,%xmm3
 2f69b4b:	f2 0f 10 0d b5 c9 09 	movsd  -0x2f6364b(%rip),%xmm1        # 6508 <__abi_tag+0x620c>
 2f69b52:	fd 
 2f69b53:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69b57:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69b5c:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69b60:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69b64:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69b68:	f2 0f 11 90 10 02 00 	movsd  %xmm2,0x210(%rax)
 2f69b6f:	00 
 2f69b70:	f2 0f 11 a0 18 02 00 	movsd  %xmm4,0x218(%rax)
 2f69b77:	00 
 2f69b78:	48 83 fe 01          	cmp    $0x1,%rsi
 2f69b7c:	0f 84 34 02 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69b82:	f2 0f 10 98 e0 01 00 	movsd  0x1e0(%rax),%xmm3
 2f69b89:	00 
 2f69b8a:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69b8e:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69b92:	f2 0f 10 a8 20 03 00 	movsd  0x320(%rax),%xmm5
 2f69b99:	00 
 2f69b9a:	84 c9                	test   %cl,%cl
 2f69b9c:	75 0a                	jne    2f69ba8 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xb8>
 2f69b9e:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69ba2:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69ba6:	eb 08                	jmp    2f69bb0 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0xc0>
 2f69ba8:	f2 0f 10 a0 20 02 00 	movsd  0x220(%rax),%xmm4
 2f69baf:	00 
 2f69bb0:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f69bb4:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69bb8:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69bbd:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69bc1:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69bc5:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69bc9:	f2 0f 11 90 20 02 00 	movsd  %xmm2,0x220(%rax)
 2f69bd0:	00 
 2f69bd1:	f2 0f 11 a0 28 02 00 	movsd  %xmm4,0x228(%rax)
 2f69bd8:	00 
 2f69bd9:	48 83 fe 02          	cmp    $0x2,%rsi
 2f69bdd:	0f 84 d3 01 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69be3:	f2 0f 10 98 e8 01 00 	movsd  0x1e8(%rax),%xmm3
 2f69bea:	00 
 2f69beb:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69bef:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69bf3:	f2 0f 10 a8 28 03 00 	movsd  0x328(%rax),%xmm5
 2f69bfa:	00 
 2f69bfb:	84 c9                	test   %cl,%cl
 2f69bfd:	75 0a                	jne    2f69c09 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x119>
 2f69bff:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69c03:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69c07:	eb 08                	jmp    2f69c11 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x121>
 2f69c09:	f2 0f 10 a0 30 02 00 	movsd  0x230(%rax),%xmm4
 2f69c10:	00 
 2f69c11:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f69c15:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69c19:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69c1e:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69c22:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69c26:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69c2a:	f2 0f 11 90 30 02 00 	movsd  %xmm2,0x230(%rax)
 2f69c31:	00 
 2f69c32:	f2 0f 11 a0 38 02 00 	movsd  %xmm4,0x238(%rax)
 2f69c39:	00 
 2f69c3a:	48 83 fe 03          	cmp    $0x3,%rsi
 2f69c3e:	0f 84 72 01 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69c44:	f2 0f 10 98 f0 01 00 	movsd  0x1f0(%rax),%xmm3
 2f69c4b:	00 
 2f69c4c:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69c50:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69c54:	f2 0f 10 a8 30 03 00 	movsd  0x330(%rax),%xmm5
 2f69c5b:	00 
 2f69c5c:	84 c9                	test   %cl,%cl
 2f69c5e:	75 0a                	jne    2f69c6a <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x17a>
 2f69c60:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69c64:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69c68:	eb 08                	jmp    2f69c72 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x182>
 2f69c6a:	f2 0f 10 a0 40 02 00 	movsd  0x240(%rax),%xmm4
 2f69c71:	00 
 2f69c72:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f69c76:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69c7a:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69c7f:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69c83:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69c87:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69c8b:	f2 0f 11 90 40 02 00 	movsd  %xmm2,0x240(%rax)
 2f69c92:	00 
 2f69c93:	f2 0f 11 a0 48 02 00 	movsd  %xmm4,0x248(%rax)
 2f69c9a:	00 
 2f69c9b:	48 83 fe 04          	cmp    $0x4,%rsi
 2f69c9f:	0f 84 11 01 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69ca5:	f2 0f 10 98 f8 01 00 	movsd  0x1f8(%rax),%xmm3
 2f69cac:	00 
 2f69cad:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69cb1:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69cb5:	f2 0f 10 a8 38 03 00 	movsd  0x338(%rax),%xmm5
 2f69cbc:	00 
 2f69cbd:	84 c9                	test   %cl,%cl
 2f69cbf:	75 0a                	jne    2f69ccb <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1db>
 2f69cc1:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69cc5:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69cc9:	eb 08                	jmp    2f69cd3 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x1e3>
 2f69ccb:	f2 0f 10 a0 50 02 00 	movsd  0x250(%rax),%xmm4
 2f69cd2:	00 
 2f69cd3:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f69cd7:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69cdb:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69ce0:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69ce4:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69ce8:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69cec:	f2 0f 11 90 50 02 00 	movsd  %xmm2,0x250(%rax)
 2f69cf3:	00 
 2f69cf4:	f2 0f 11 a0 58 02 00 	movsd  %xmm4,0x258(%rax)
 2f69cfb:	00 
 2f69cfc:	48 83 fe 05          	cmp    $0x5,%rsi
 2f69d00:	0f 84 b0 00 00 00    	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69d06:	f2 0f 10 98 00 02 00 	movsd  0x200(%rax),%xmm3
 2f69d0d:	00 
 2f69d0e:	66 0f 28 d0          	movapd %xmm0,%xmm2
 2f69d12:	f2 0f 58 d3          	addsd  %xmm3,%xmm2
 2f69d16:	f2 0f 10 a8 40 03 00 	movsd  0x340(%rax),%xmm5
 2f69d1d:	00 
 2f69d1e:	84 c9                	test   %cl,%cl
 2f69d20:	75 0a                	jne    2f69d2c <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x23c>
 2f69d22:	66 0f 28 e2          	movapd %xmm2,%xmm4
 2f69d26:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69d2a:	eb 08                	jmp    2f69d34 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x244>
 2f69d2c:	f2 0f 10 a0 60 02 00 	movsd  0x260(%rax),%xmm4
 2f69d33:	00 
 2f69d34:	f2 0f 58 dd          	addsd  %xmm5,%xmm3
 2f69d38:	66 0f 28 e9          	movapd %xmm1,%xmm5
 2f69d3c:	f2 0f c2 eb 02       	cmplesd %xmm3,%xmm5
 2f69d41:	66 0f 54 e9          	andpd  %xmm1,%xmm5
 2f69d45:	f2 0f 5c e5          	subsd  %xmm5,%xmm4
 2f69d49:	f2 0f 5c d5          	subsd  %xmm5,%xmm2
 2f69d4d:	f2 0f 11 90 60 02 00 	movsd  %xmm2,0x260(%rax)
 2f69d54:	00 
 2f69d55:	f2 0f 11 a0 68 02 00 	movsd  %xmm4,0x268(%rax)
 2f69d5c:	00 
 2f69d5d:	48 83 fe 06          	cmp    $0x6,%rsi
 2f69d61:	74 53                	je     2f69db6 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x2c6>
 2f69d63:	f2 0f 10 90 08 02 00 	movsd  0x208(%rax),%xmm2
 2f69d6a:	00 
 2f69d6b:	f2 0f 58 c2          	addsd  %xmm2,%xmm0
 2f69d6f:	f2 0f 10 a0 48 03 00 	movsd  0x348(%rax),%xmm4
 2f69d76:	00 
 2f69d77:	84 c9                	test   %cl,%cl
 2f69d79:	75 0a                	jne    2f69d85 <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x295>
 2f69d7b:	66 0f 28 d8          	movapd %xmm0,%xmm3
 2f69d7f:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f69d83:	eb 08                	jmp    2f69d8d <<standard::oscillator::Oscillator>::generate_antialiased_sample::<false>+0x29d>
 2f69d85:	f2 0f 10 98 70 02 00 	movsd  0x270(%rax),%xmm3
 2f69d8c:	00 
 2f69d8d:	f2 0f 58 d4          	addsd  %xmm4,%xmm2
 2f69d91:	66 0f 28 e1          	movapd %xmm1,%xmm4
 2f69d95:	f2 0f c2 e2 02       	cmplesd %xmm2,%xmm4
 2f69d9a:	66 0f 54 e1          	andpd  %xmm1,%xmm4
 2f69d9e:	f2 0f 5c dc          	subsd  %xmm4,%xmm3
 2f69da2:	f2 0f 5c c4          	subsd  %xmm4,%xmm0
 2f69da6:	f2 0f 11 80 70 02 00 	movsd  %xmm0,0x270(%rax)
 2f69dad:	00 
 2f69dae:	f2 0f 11 98 78 02 00 	movsd  %xmm3,0x278(%rax)
 2f69db5:	00 
 2f69db6:	c6 80 50 03 00 00 01 	movb   $0x1,0x350(%rax)
 2f69dbd:	66 0f 57 c0          	xorpd  %xmm0,%xmm0
 2f69dc1:	66 0f 11 47 20       	movupd %xmm0,0x20(%rdi)
 2f69dc6:	66 0f 11 47 10       	movupd %xmm0,0x10(%rdi)
 2f69dcb:	66 0f 11 07          	movupd %xmm0,(%rdi)
 2f69dcf:	48 c7 47 30 00 00 00 	movq   $0x0,0x30(%rdi)
 2f69dd6:	00 
 2f69dd7:	48 89 77 38          	mov    %rsi,0x38(%rdi)
 2f69ddb:	48 89 f8             	mov    %rdi,%rax
 2f69dde:	c3                   	ret
 2f69ddf:	50                   	push   %rax
 2f69de0:	48 8d 0d 49 c1 04 00 	lea    0x4c149(%rip),%rcx        # 2fb5f30 <anon.62fdecc3f1d547a34d99ec4a0ba3ee62.23.llvm.7414993324952820652+0x48>
 2f69de7:	ba 07 00 00 00       	mov    $0x7,%edx
 2f69dec:	31 ff                	xor    %edi,%edi
 2f69dee:	ff 15 6c e8 04 00    	call   *0x4e86c(%rip)        # 2fb8660 <_DYNAMIC+0x250>
 2f69df4:	cc                   	int3
 2f69df5:	cc                   	int3
 2f69df6:	cc                   	int3
 2f69df7:	cc                   	int3
 2f69df8:	cc                   	int3
 2f69df9:	cc                   	int3
 2f69dfa:	cc                   	int3
 2f69dfb:	cc                   	int3
 2f69dfc:	cc                   	int3
 2f69dfd:	cc                   	int3
 2f69dfe:	cc                   	int3
 2f69dff:	cc                   	int3
