
./binaries/v12-envelope-series-explicit/standard:	file format elf64-x86-64

Disassembly of section .text:

0000000002f7bf30 <<standard::envelope::Envelope>::generate_samples>:
 2f7bf30:      	pushq	%rbp
 2f7bf31:      	pushq	%r15
 2f7bf33:      	pushq	%r14
 2f7bf35:      	pushq	%r13
 2f7bf37:      	pushq	%r12
 2f7bf39:      	pushq	%rbx
 2f7bf3a:      	subq	$0x158, %rsp            # imm = 0x158
 2f7bf41:      	testq	%rdx, %rdx
 2f7bf44:      	je	0x2f7c8e3 <<standard::envelope::Envelope>::generate_samples+0x9b3>
 2f7bf4a:      	movq	%rdx, %r14
 2f7bf4d:      	movq	%rsi, %r15
 2f7bf50:      	movq	%rdi, %r12
 2f7bf53:      	xorl	%r13d, %r13d
 2f7bf56:      	vmovq	-0x2f7502e(%rip), %xmm6 # 0x6f30 <writev+0x6f30>
 2f7bf5e:      	vmovapd	-0x2f750c6(%rip), %xmm15 # 0x6ea0 <writev+0x6ea0>
 2f7bf66:      	jmp	0x2f7bfd7 <<standard::envelope::Envelope>::generate_samples+0xa7>
 2f7bf68:      	nopl	(%rax,%rax)
 2f7bf70:      	movq	0x8(%rsp), %r13
 2f7bf75:      	leaq	(%r15,%rax,8), %rbx
 2f7bf79:      	subq	%rax, %r14
 2f7bf7c:      	addq	%r8, %rdx
 2f7bf7f:      	movq	$-0x1, %rsi
 2f7bf86:      	cmovbq	%rsi, %rdx
 2f7bf8a:      	movq	%rdx, 0x78(%r12)
 2f7bf8f:      	subq	%r8, %rcx
 2f7bf92:      	movl	$0x0, %edx
 2f7bf97:      	cmovaeq	%rcx, %rdx
 2f7bf9b:      	movq	%rdx, 0x68(%r12)
 2f7bfa0:      	addq	%rax, %r13
 2f7bfa3:      	vmovsd	(%r15,%r8,8), %xmm0
 2f7bfa9:      	vmovsd	%xmm0, 0x50(%r12)
 2f7bfb0:      	movq	%r12, %rdi
 2f7bfb3:      	vzeroupper
 2f7bfb6:      	callq	0x2f7bdf0 <<standard::envelope::Envelope>::update_sample>
 2f7bfbb:      	movq	%rbx, %r15
 2f7bfbe:      	testq	%r14, %r14
 2f7bfc1:      	vmovq	-0x2f75099(%rip), %xmm6 # 0x6f30 <writev+0x6f30>
 2f7bfc9:      	vmovapd	-0x2f75131(%rip), %xmm15 # 0x6ea0 <writev+0x6ea0>
 2f7bfd1:      	je	0x2f7c9b7 <<standard::envelope::Envelope>::generate_samples+0xa87>
 2f7bfd7:      	cmpb	$0x0, (%r12)
 2f7bfdc:      	je	0x2f7c8eb <<standard::envelope::Envelope>::generate_samples+0x9bb>
 2f7bfe2:      	cmpb	$0x0, 0x82(%r12)
 2f7bfeb:      	jne	0x2f7c8d6 <<standard::envelope::Envelope>::generate_samples+0x9a6>
 2f7bff1:      	cmpq	$0x0, 0x68(%r12)
 2f7bff7:      	jne	0x2f7c011 <<standard::envelope::Envelope>::generate_samples+0xe1>
 2f7bff9:      	movq	%r12, %rdi
 2f7bffc:      	callq	0x2f7b9b0 <<standard::envelope::Envelope>::refresh_value>
 2f7c001:      	vmovapd	-0x2f75169(%rip), %xmm15 # 0x6ea0 <writev+0x6ea0>
 2f7c009:      	vmovq	-0x2f750e1(%rip), %xmm6 # 0x6f30 <writev+0x6f30>
 2f7c011:      	vmovsd	0x50(%r12), %xmm0
 2f7c018:      	movzbl	0x80(%r12), %eax
 2f7c021:      	cmpb	$0x1, %al
 2f7c023:      	jne	0x2f7c8f8 <<standard::envelope::Envelope>::generate_samples+0x9c8>
 2f7c029:      	cmpq	$0x0, (%r12)
 2f7c02e:      	je	0x2f7c8f8 <<standard::envelope::Envelope>::generate_samples+0x9c8>
 2f7c034:      	movq	0x68(%r12), %rcx
 2f7c039:      	cmpq	%rcx, %r14
 2f7c03c:      	movq	%rcx, %rax
 2f7c03f:      	cmovbq	%r14, %rax
 2f7c043:      	movq	0x78(%r12), %rdx
 2f7c048:      	cmpq	$0x1, %rax
 2f7c04c:      	adcq	$0x0, %rax
 2f7c050:      	vmovsd	%xmm0, (%r15)
 2f7c055:      	movzbl	0x81(%r12), %esi
 2f7c05e:      	leaq	-0x8(,%rax,8), %rdi
 2f7c066:      	testl	%esi, %esi
 2f7c068:      	je	0x2f7c3f0 <<standard::envelope::Envelope>::generate_samples+0x4c0>
 2f7c06e:      	movq	%rdi, %r8
 2f7c071:      	movabsq	$0x7fffffffffffffe0, %r9 # imm = 0x7FFFFFFFFFFFFFE0
 2f7c07b:      	andq	%r9, %r8
 2f7c07e:      	movq	%r13, 0x8(%rsp)
 2f7c083:      	je	0x2f7c420 <<standard::envelope::Envelope>::generate_samples+0x4f0>
 2f7c089:      	vmovsd	0x30(%r12), %xmm0
 2f7c090:      	vmovsd	0x18(%r12), %xmm2
 2f7c097:      	vmovsd	0x28(%r12), %xmm1
 2f7c09e:      	vmovddup	-0x2f7553e(%rip), %xmm3 # xmm3 = mem[0,0]
                                                # 0x6b68 <writev+0x6b68>
 2f7c0a6:      	vandpd	%xmm3, %xmm1, %xmm7
 2f7c0aa:      	vbroadcastsd	0x8(%r12), %ymm1
 2f7c0b1:      	vandpd	%xmm3, %xmm2, %xmm12
 2f7c0b5:      	vandpd	%xmm3, %xmm1, %xmm8
 2f7c0b9:      	vbroadcastsd	0x58(%r12), %ymm2
 2f7c0c0:      	vmovq	%rdx, %xmm3
 2f7c0c5:      	vpbroadcastq	%xmm3, %xmm3
 2f7c0ca:      	vmovddup	-0x2f7557a(%rip), %xmm4 # xmm4 = mem[0,0]
                                                # 0x6b58 <writev+0x6b58>
 2f7c0d2:      	vunpcklpd	%xmm0, %xmm4, %xmm4 # xmm4 = xmm4[0],xmm0[0]
 2f7c0d6:      	vpermpd	$0x54, %ymm4, %ymm4     # ymm4 = ymm4[0,1,1,1]
 2f7c0dc:      	vbroadcastsd	0x60(%r12), %ymm5
 2f7c0e3:      	vmovups	%ymm5, 0x90(%rsp)
 2f7c0ec:      	vbroadcastsd	0x38(%r12), %ymm5
 2f7c0f3:      	vmovups	%ymm5, 0x70(%rsp)
 2f7c0f9:      	vbroadcastsd	%xmm7, %ymm7
 2f7c0fe:      	vbroadcastsd	%xmm8, %ymm8
 2f7c103:      	vbroadcastsd	0x70(%r12), %ymm9
 2f7c10a:      	vbroadcastsd	0x10(%r12), %ymm10
 2f7c111:      	vbroadcastsd	0x20(%r12), %ymm11
 2f7c118:      	vbroadcastsd	%xmm12, %ymm12
 2f7c11d:      	movl	$0x1, %r9d
 2f7c123:      	movq	$-0x3, %r10
 2f7c12a:      	movq	$-0x2, %r11
 2f7c131:      	jmp	0x2f7c21f <<standard::envelope::Envelope>::generate_samples+0x2ef>
 2f7c136:      	nopw	%cs:(%rax,%rax)
 2f7c140:      	vmovq	%rbx, %xmm5
 2f7c145:      	vpunpckldq	%xmm6, %xmm5, %xmm5 # xmm5 = xmm5[0],xmm6[0],xmm5[1],xmm6[1]
 2f7c149:      	vsubpd	%xmm15, %xmm5, %xmm5
 2f7c14e:      	vshufpd	$0x1, %xmm5, %xmm5, %xmm6 # xmm6 = xmm5[1,0]
 2f7c153:      	vaddpd	%xmm5, %xmm6, %xmm5
 2f7c157:      	vmovq	%r9, %xmm6
 2f7c15c:      	vpbroadcastq	%xmm6, %xmm6
 2f7c161:      	vpaddq	%xmm3, %xmm6, %xmm6
 2f7c165:      	vmovdqa	-0x2f74e6d(%rip), %xmm15 # 0x7300 <writev+0x7300>
 2f7c16d:      	vpxor	%xmm3, %xmm15, %xmm14
 2f7c171:      	vpaddq	-0x2f74f79(%rip), %xmm6, %xmm6 # 0x7200 <writev+0x7200>
 2f7c179:      	vpxor	%xmm6, %xmm15, %xmm15
 2f7c17d:      	vpcmpgtq	%xmm15, %xmm14, %xmm14
 2f7c182:      	vpor	%xmm6, %xmm14, %xmm6
 2f7c186:      	vpxor	%xmm14, %xmm14, %xmm14
 2f7c18b:      	vpblendd	$0xa, %xmm14, %xmm6, %xmm14 # xmm14 = xmm6[0],xmm14[1],xmm6[2],xmm14[3]
 2f7c191:      	vpor	-0x2f74f59(%rip), %xmm14, %xmm14 # 0x7240 <writev+0x7240>
 2f7c199:      	vpsrlq	$0x20, %xmm6, %xmm6
 2f7c19e:      	vpor	-0x2f751d6(%rip), %xmm6, %xmm6 # 0x6fd0 <writev+0x6fd0>
 2f7c1a6:      	vsubpd	-0x2f751ce(%rip), %xmm6, %xmm6 # 0x6fe0 <writev+0x6fe0>
 2f7c1ae:      	vaddpd	%xmm6, %xmm14, %xmm6
 2f7c1b2:      	vunpcklpd	%xmm5, %xmm13, %xmm5 # xmm5 = xmm13[0],xmm5[0]
 2f7c1b6:      	vinsertf128	$0x1, %xmm6, %ymm5, %ymm5
 2f7c1bc:      	vdivpd	%ymm4, %ymm5, %ymm5
 2f7c1c0:      	vmulpd	-0x2f74c08(%rip), %ymm5, %ymm5 # 0x75c0 <writev+0x75c0>
 2f7c1c8:      	vsubpd	0x90(%rsp), %ymm5, %ymm5
 2f7c1d1:      	vdivpd	%ymm7, %ymm5, %ymm5
 2f7c1d5:      	vbroadcastsd	-0x2f75686(%rip), %ymm13 # 0x6b58 <writev+0x6b58>
 2f7c1de:      	vminpd	%ymm13, %ymm5, %ymm5
 2f7c1e3:      	vxorpd	%xmm6, %xmm6, %xmm6
 2f7c1e7:      	vmaxpd	%ymm6, %ymm5, %ymm5
 2f7c1eb:      	vsubpd	%ymm5, %ymm13, %ymm5
 2f7c1ef:      	vmulpd	%ymm5, %ymm2, %ymm13
 2f7c1f3:      	vmovupd	%ymm13, (%r15,%r9,8)
 2f7c1f9:      	addq	$0x4, %r9
 2f7c1fd:      	addq	$-0x4, %r10
 2f7c201:      	addq	$-0x4, %r11
 2f7c205:      	addq	$-0x20, %r8
 2f7c209:      	vmovq	-0x2f752e1(%rip), %xmm6 # 0x6f30 <writev+0x6f30>
 2f7c211:      	vmovapd	-0x2f75379(%rip), %xmm15 # 0x6ea0 <writev+0x6ea0>
 2f7c219:      	je	0x2f7c426 <<standard::envelope::Envelope>::generate_samples+0x4f6>
 2f7c21f:      	cmpq	%r10, %rdx
 2f7c222:      	movq	%r10, %rbx
 2f7c225:      	cmovbq	%rdx, %rbx
 2f7c229:      	cmpq	%r11, %rdx
 2f7c22c:      	movq	%r11, %r13
 2f7c22f:      	cmovbq	%rdx, %r13
 2f7c233:      	addq	%r9, %r13
 2f7c236:      	vmovq	%r13, %xmm13
 2f7c23b:      	vpunpckldq	%xmm6, %xmm13, %xmm13 # xmm13 = xmm13[0],xmm6[0],xmm13[1],xmm6[1]
 2f7c23f:      	vsubpd	%xmm15, %xmm13, %xmm13
 2f7c244:      	vshufpd	$0x1, %xmm13, %xmm13, %xmm14 # xmm14 = xmm13[1,0]
 2f7c24a:      	vaddsd	%xmm13, %xmm14, %xmm13
 2f7c24f:      	vdivsd	%xmm0, %xmm13, %xmm13
 2f7c253:      	vmulsd	-0x2f7547b(%rip), %xmm13, %xmm13 # 0x6de0 <writev+0x6de0>
 2f7c25b:      	addq	%r9, %rbx
 2f7c25e:      	incq	%rbx
 2f7c261:      	cmpl	$0x3, %esi
 2f7c264:      	je	0x2f7c140 <<standard::envelope::Envelope>::generate_samples+0x210>
 2f7c26a:      	cmpl	$0x1, %esi
 2f7c26d:      	jne	0x2f7c330 <<standard::envelope::Envelope>::generate_samples+0x400>
 2f7c273:      	vmovq	%rbx, %xmm14
 2f7c278:      	vpunpckldq	%xmm6, %xmm14, %xmm14 # xmm14 = xmm14[0],xmm6[0],xmm14[1],xmm6[1]
 2f7c27c:      	vsubpd	%xmm15, %xmm14, %xmm14
 2f7c281:      	vshufpd	$0x1, %xmm14, %xmm14, %xmm15 # xmm15 = xmm14[1,0]
 2f7c287:      	vaddpd	%xmm14, %xmm15, %xmm14
 2f7c28c:      	vmovq	%r9, %xmm15
 2f7c291:      	vpbroadcastq	%xmm15, %xmm15
 2f7c296:      	vpaddq	%xmm3, %xmm15, %xmm15
 2f7c29a:      	vmovdqa	-0x2f74fa2(%rip), %xmm6 # 0x7300 <writev+0x7300>
 2f7c2a2:      	vpxor	%xmm6, %xmm3, %xmm5
 2f7c2a6:      	vpaddq	-0x2f750ae(%rip), %xmm15, %xmm15 # 0x7200 <writev+0x7200>
 2f7c2ae:      	vpxor	%xmm6, %xmm15, %xmm6
 2f7c2b2:      	vpcmpgtq	%xmm6, %xmm5, %xmm5
 2f7c2b7:      	vpor	%xmm5, %xmm15, %xmm5
 2f7c2bb:      	vpxor	%xmm6, %xmm6, %xmm6
 2f7c2bf:      	vpblendd	$0xa, %xmm6, %xmm5, %xmm6 # xmm6 = xmm5[0],xmm6[1],xmm5[2],xmm6[3]
 2f7c2c5:      	vpor	-0x2f7508d(%rip), %xmm6, %xmm6 # 0x7240 <writev+0x7240>
 2f7c2cd:      	vpsrlq	$0x20, %xmm5, %xmm5
 2f7c2d2:      	vpor	-0x2f7530a(%rip), %xmm5, %xmm5 # 0x6fd0 <writev+0x6fd0>
 2f7c2da:      	vsubpd	-0x2f75302(%rip), %xmm5, %xmm5 # 0x6fe0 <writev+0x6fe0>
 2f7c2e2:      	vaddpd	%xmm5, %xmm6, %xmm5
 2f7c2e6:      	vunpcklpd	%xmm14, %xmm13, %xmm6 # xmm6 = xmm13[0],xmm14[0]
 2f7c2eb:      	vinsertf128	$0x1, %xmm5, %ymm6, %ymm5
 2f7c2f1:      	vdivpd	%ymm4, %ymm5, %ymm5
 2f7c2f5:      	vmulpd	-0x2f74d3d(%rip), %ymm5, %ymm5 # 0x75c0 <writev+0x75c0>
 2f7c2fd:      	vdivpd	%ymm8, %ymm5, %ymm5
 2f7c302:      	vbroadcastsd	-0x2f757b3(%rip), %ymm13 # 0x6b58 <writev+0x6b58>
 2f7c30b:      	vminpd	%ymm13, %ymm5, %ymm5
 2f7c310:      	vxorpd	%xmm6, %xmm6, %xmm6
 2f7c314:      	vmaxpd	%ymm6, %ymm5, %ymm5
 2f7c318:      	vsubpd	%ymm5, %ymm13, %ymm6
 2f7c31c:      	vmulpd	%ymm6, %ymm9, %ymm6
 2f7c320:      	vmulpd	0x70(%rsp), %ymm5, %ymm5
 2f7c326:      	vaddpd	%ymm6, %ymm5, %ymm13
 2f7c32a:      	jmp	0x2f7c1f3 <<standard::envelope::Envelope>::generate_samples+0x2c3>
 2f7c32f:      	nop
 2f7c330:      	vmovq	%rbx, %xmm5
 2f7c335:      	vpunpckldq	%xmm6, %xmm5, %xmm5 # xmm5 = xmm5[0],xmm6[0],xmm5[1],xmm6[1]
 2f7c339:      	vsubpd	%xmm15, %xmm5, %xmm5
 2f7c33e:      	vshufpd	$0x1, %xmm5, %xmm5, %xmm6 # xmm6 = xmm5[1,0]
 2f7c343:      	vaddpd	%xmm5, %xmm6, %xmm5
 2f7c347:      	vmovq	%r9, %xmm6
 2f7c34c:      	vpbroadcastq	%xmm6, %xmm6
 2f7c351:      	vpaddq	%xmm3, %xmm6, %xmm6
 2f7c355:      	vmovdqa	-0x2f7505d(%rip), %xmm15 # 0x7300 <writev+0x7300>
 2f7c35d:      	vpxor	%xmm3, %xmm15, %xmm14
 2f7c361:      	vpaddq	-0x2f75169(%rip), %xmm6, %xmm6 # 0x7200 <writev+0x7200>
 2f7c369:      	vpxor	%xmm6, %xmm15, %xmm15
 2f7c36d:      	vpcmpgtq	%xmm15, %xmm14, %xmm14
 2f7c372:      	vpor	%xmm6, %xmm14, %xmm6
 2f7c376:      	vpxor	%xmm14, %xmm14, %xmm14
 2f7c37b:      	vpblendd	$0xa, %xmm14, %xmm6, %xmm14 # xmm14 = xmm6[0],xmm14[1],xmm6[2],xmm14[3]
 2f7c381:      	vpor	-0x2f75149(%rip), %xmm14, %xmm14 # 0x7240 <writev+0x7240>
 2f7c389:      	vpsrlq	$0x20, %xmm6, %xmm6
 2f7c38e:      	vpor	-0x2f753c6(%rip), %xmm6, %xmm6 # 0x6fd0 <writev+0x6fd0>
 2f7c396:      	vsubpd	-0x2f753be(%rip), %xmm6, %xmm6 # 0x6fe0 <writev+0x6fe0>
 2f7c39e:      	vaddpd	%xmm6, %xmm14, %xmm6
 2f7c3a2:      	vunpcklpd	%xmm5, %xmm13, %xmm5 # xmm5 = xmm13[0],xmm5[0]
 2f7c3a6:      	vinsertf128	$0x1, %xmm6, %ymm5, %ymm5
 2f7c3ac:      	vdivpd	%ymm4, %ymm5, %ymm5
 2f7c3b0:      	vmulpd	-0x2f74df8(%rip), %ymm5, %ymm5 # 0x75c0 <writev+0x75c0>
 2f7c3b8:      	vsubpd	%ymm1, %ymm5, %ymm5
 2f7c3bc:      	vsubpd	%ymm10, %ymm5, %ymm5
 2f7c3c1:      	vdivpd	%ymm12, %ymm5, %ymm5
 2f7c3c6:      	vbroadcastsd	-0x2f75877(%rip), %ymm13 # 0x6b58 <writev+0x6b58>
 2f7c3cf:      	vminpd	%ymm13, %ymm5, %ymm5
 2f7c3d4:      	vxorpd	%xmm6, %xmm6, %xmm6
 2f7c3d8:      	vmaxpd	%ymm6, %ymm5, %ymm5
 2f7c3dc:      	vsubpd	%ymm5, %ymm13, %ymm6
 2f7c3e0:      	vmulpd	%ymm5, %ymm11, %ymm5
 2f7c3e4:      	vaddpd	%ymm5, %ymm6, %ymm5
 2f7c3e8:      	jmp	0x2f7c1ef <<standard::envelope::Envelope>::generate_samples+0x2bf>
 2f7c3ed:      	nopl	(%rax)
 2f7c3f0:      	movq	%r15, %rsi
 2f7c3f3:      	cmpq	$0x18, %rdi
 2f7c3f7:      	jb	0x2f7c8b4 <<standard::envelope::Envelope>::generate_samples+0x984>
 2f7c3fd:      	movq	%rdi, %r8
 2f7c400:      	shrq	$0x3, %r8
 2f7c404:      	incq	%r8
 2f7c407:      	cmpq	$0x78, %rdi
 2f7c40b:      	jae	0x2f7c827 <<standard::envelope::Envelope>::generate_samples+0x8f7>
 2f7c411:      	xorl	%edi, %edi
 2f7c413:      	jmp	0x2f7c87f <<standard::envelope::Envelope>::generate_samples+0x94f>
 2f7c418:      	nopl	(%rax,%rax)
 2f7c420:      	movl	$0x1, %r9d
 2f7c426:      	leaq	-0x1(%rax), %r8
 2f7c42a:      	andl	$0x18, %edi
 2f7c42d:      	je	0x2f7bf70 <<standard::envelope::Envelope>::generate_samples+0x40>
 2f7c433:      	movq	%r8, %r10
 2f7c436:      	movabsq	$0xffffffffffffffc, %r11 # imm = 0xFFFFFFFFFFFFFFC
 2f7c440:      	andq	%r11, %r10
 2f7c443:      	leaq	(%r15,%r10,8), %rbp
 2f7c447:      	addq	$0x8, %rbp
 2f7c44b:      	vmovsd	0x8(%r12), %xmm7
 2f7c452:      	vmovsd	0x10(%r12), %xmm8
 2f7c459:      	vmovsd	0x30(%r12), %xmm2
 2f7c460:      	vmovsd	0x58(%r12), %xmm3
 2f7c467:      	vmovsd	0x60(%r12), %xmm9
 2f7c46e:      	vmovsd	0x28(%r12), %xmm0
 2f7c475:      	vmovddup	-0x2f75915(%rip), %xmm1 # xmm1 = mem[0,0]
                                                # 0x6b68 <writev+0x6b68>
 2f7c47d:      	vandpd	%xmm1, %xmm0, %xmm10
 2f7c481:      	vmovsd	0x20(%r12), %xmm11
 2f7c488:      	vmovsd	0x18(%r12), %xmm0
 2f7c48f:      	vandpd	%xmm1, %xmm0, %xmm12
 2f7c493:      	vmovsd	0x38(%r12), %xmm13
 2f7c49a:      	vandpd	%xmm1, %xmm7, %xmm1
 2f7c49e:      	vmovq	0x70(%r12), %xmm14
 2f7c4a5:      	leaq	-0x8(%rdi), %rbx
 2f7c4a9:      	cmpq	$0x18, %rbx
 2f7c4ad:      	vmovapd	%xmm1, 0x90(%rsp)
 2f7c4b6:      	jae	0x2f7c4c3 <<standard::envelope::Envelope>::generate_samples+0x593>
 2f7c4b8:      	movq	%r9, %r11
 2f7c4bb:      	movq	%rbp, %r10
 2f7c4be:      	jmp	0x2f7c74a <<standard::envelope::Envelope>::generate_samples+0x81a>
 2f7c4c3:      	shrq	$0x3, %rbx
 2f7c4c7:      	incq	%rbx
 2f7c4ca:      	movq	%rbx, %r13
 2f7c4cd:      	movabsq	$0x3ffffffffffffffc, %r10 # imm = 0x3FFFFFFFFFFFFFFC
 2f7c4d7:      	andq	%r10, %r13
 2f7c4da:      	leaq	(%r9,%r13), %r11
 2f7c4de:      	leaq	(,%r13,8), %r10
 2f7c4e6:      	addq	%rbp, %r10
 2f7c4e9:      	vmovapd	%xmm7, 0x60(%rsp)
 2f7c4ef:      	vbroadcastsd	%xmm7, %ymm0
 2f7c4f4:      	vmovupd	%ymm0, 0x70(%rsp)
 2f7c4fa:      	vmovapd	%xmm12, %xmm0
 2f7c4fe:      	vbroadcastsd	%xmm2, %ymm12
 2f7c503:      	vbroadcastsd	%xmm3, %ymm4
 2f7c508:      	vmovupd	%ymm4, 0x130(%rsp)
 2f7c511:      	vmovapd	%xmm9, 0x40(%rsp)
 2f7c517:      	vbroadcastsd	%xmm9, %ymm4
 2f7c51c:      	vmovupd	%ymm4, 0x110(%rsp)
 2f7c525:      	vmovapd	%xmm10, 0x30(%rsp)
 2f7c52b:      	vbroadcastsd	%xmm10, %ymm4
 2f7c530:      	vmovupd	%ymm4, 0xf0(%rsp)
 2f7c539:      	vmovapd	%xmm11, 0x20(%rsp)
 2f7c53f:      	vbroadcastsd	%xmm11, %ymm4
 2f7c544:      	vmovupd	%ymm4, 0xd0(%rsp)
 2f7c54d:      	vmovapd	%xmm8, 0x50(%rsp)
 2f7c553:      	vbroadcastsd	%xmm8, %ymm4
 2f7c558:      	vmovupd	%ymm4, 0xb0(%rsp)
 2f7c561:      	vmovapd	%xmm0, 0x10(%rsp)
 2f7c567:      	vbroadcastsd	%xmm0, %ymm5
 2f7c56c:      	vbroadcastsd	%xmm13, %ymm6
 2f7c571:      	vbroadcastsd	%xmm1, %ymm7
 2f7c576:      	vpbroadcastq	%xmm14, %ymm8
 2f7c57b:      	vmovq	%rdx, %xmm0
 2f7c580:      	vpbroadcastq	%xmm0, %ymm9
 2f7c585:      	vmovq	%r9, %xmm0
 2f7c58a:      	vpbroadcastq	%xmm0, %ymm0
 2f7c58f:      	vpaddq	-0x2f74df7(%rip), %ymm0, %ymm10 # 0x77a0 <writev+0x77a0>
 2f7c597:      	xorl	%r9d, %r9d
 2f7c59a:      	jmp	0x2f7c5ce <<standard::envelope::Envelope>::generate_samples+0x69e>
 2f7c59c:      	nopl	(%rax)
 2f7c5a0:      	vmulpd	0x130(%rsp), %ymm11, %ymm0
 2f7c5a9:      	vmovapd	%xmm1, %xmm3
 2f7c5ad:      	vmovupd	%ymm0, (%rbp,%r9,8)
 2f7c5b4:      	addq	$0x4, %r9
 2f7c5b8:      	vpbroadcastq	-0x2f757d1(%rip), %ymm0 # 0x6df0 <writev+0x6df0>
 2f7c5c1:      	vpaddq	%ymm0, %ymm10, %ymm10
 2f7c5c5:      	cmpq	%r9, %r13
 2f7c5c8:      	je	0x2f7c70d <<standard::envelope::Envelope>::generate_samples+0x7dd>
 2f7c5ce:      	vmovdqa	%xmm14, %xmm4
 2f7c5d2:      	vmovapd	%xmm3, %xmm1
 2f7c5d6:      	vmovapd	%xmm13, %xmm3
 2f7c5da:      	vpbroadcastq	-0x2f759db(%rip), %ymm0 # 0x6c08 <writev+0x6c08>
 2f7c5e3:      	vpxor	%ymm0, %ymm9, %ymm11
 2f7c5e7:      	vpaddq	%ymm10, %ymm9, %ymm13
 2f7c5ec:      	vpxor	%ymm0, %ymm13, %ymm0
 2f7c5f0:      	vpcmpgtq	%ymm0, %ymm11, %ymm0
 2f7c5f5:      	vpor	%ymm0, %ymm13, %ymm0
 2f7c5f9:      	vpxor	%xmm14, %xmm14, %xmm14
 2f7c5fe:      	vpblendd	$0xaa, %ymm14, %ymm0, %ymm11 # ymm11 = ymm0[0],ymm14[1],ymm0[2],ymm14[3],ymm0[4],ymm14[5],ymm0[6],ymm14[7]
 2f7c604:      	vpbroadcastq	-0x2f75b65(%rip), %ymm13 # 0x6aa8 <writev+0x6aa8>
 2f7c60d:      	vpor	%ymm13, %ymm11, %ymm11
 2f7c612:      	vpsrlq	$0x20, %ymm0, %ymm0
 2f7c617:      	vpbroadcastq	-0x2f75bd0(%rip), %ymm13 # 0x6a50 <writev+0x6a50>
 2f7c620:      	vpor	%ymm0, %ymm13, %ymm0
 2f7c624:      	vbroadcastsd	-0x2f758fd(%rip), %ymm13 # 0x6d30 <writev+0x6d30>
 2f7c62d:      	vsubpd	%ymm13, %ymm0, %ymm0
 2f7c632:      	vaddpd	%ymm0, %ymm11, %ymm0
 2f7c636:      	vdivpd	%ymm12, %ymm0, %ymm0
 2f7c63b:      	vbroadcastsd	-0x2f75864(%rip), %ymm11 # 0x6de0 <writev+0x6de0>
 2f7c644:      	vmulpd	%ymm0, %ymm11, %ymm0
 2f7c648:      	cmpl	$0x3, %esi
 2f7c64b:      	je	0x2f7c6a0 <<standard::envelope::Envelope>::generate_samples+0x770>
 2f7c64d:      	vsubpd	0x70(%rsp), %ymm0, %ymm11
 2f7c653:      	vsubpd	0xb0(%rsp), %ymm11, %ymm11
 2f7c65c:      	vdivpd	%ymm5, %ymm11, %ymm11
 2f7c660:      	vbroadcastsd	-0x2f75b11(%rip), %ymm13 # 0x6b58 <writev+0x6b58>
 2f7c669:      	vminpd	%ymm13, %ymm11, %ymm11
 2f7c66e:      	vxorpd	%xmm15, %xmm15, %xmm15
 2f7c673:      	vmaxpd	%ymm14, %ymm11, %ymm11
 2f7c678:      	vsubpd	%ymm11, %ymm13, %ymm13
 2f7c67d:      	vmulpd	0xd0(%rsp), %ymm11, %ymm11
 2f7c686:      	vaddpd	%ymm11, %ymm13, %ymm11
 2f7c68b:      	cmpl	$0x1, %esi
 2f7c68e:      	vmovapd	%xmm3, %xmm13
 2f7c692:      	vmovdqa	%xmm4, %xmm14
 2f7c696:      	jne	0x2f7c5a0 <<standard::envelope::Envelope>::generate_samples+0x670>
 2f7c69c:      	jmp	0x2f7c6e0 <<standard::envelope::Envelope>::generate_samples+0x7b0>
 2f7c69e:      	nop
 2f7c6a0:      	vsubpd	0x110(%rsp), %ymm0, %ymm11
 2f7c6a9:      	vdivpd	0xf0(%rsp), %ymm11, %ymm11
 2f7c6b2:      	vbroadcastsd	-0x2f75b63(%rip), %ymm13 # 0x6b58 <writev+0x6b58>
 2f7c6bb:      	vminpd	%ymm13, %ymm11, %ymm11
 2f7c6c0:      	vxorpd	%xmm15, %xmm15, %xmm15
 2f7c6c5:      	vmaxpd	%ymm14, %ymm11, %ymm11
 2f7c6ca:      	vsubpd	%ymm11, %ymm13, %ymm11
 2f7c6cf:      	cmpl	$0x1, %esi
 2f7c6d2:      	vmovapd	%xmm3, %xmm13
 2f7c6d6:      	vmovdqa	%xmm4, %xmm14
 2f7c6da:      	jne	0x2f7c5a0 <<standard::envelope::Envelope>::generate_samples+0x670>
 2f7c6e0:      	vdivpd	%ymm7, %ymm0, %ymm0
 2f7c6e4:      	vbroadcastsd	-0x2f75b95(%rip), %ymm11 # 0x6b58 <writev+0x6b58>
 2f7c6ed:      	vminpd	%ymm11, %ymm0, %ymm0
 2f7c6f2:      	vmaxpd	%ymm15, %ymm0, %ymm0
 2f7c6f7:      	vsubpd	%ymm0, %ymm11, %ymm11
 2f7c6fb:      	vmulpd	%ymm11, %ymm8, %ymm11
 2f7c700:      	vmulpd	%ymm0, %ymm6, %ymm0
 2f7c704:      	vaddpd	%ymm0, %ymm11, %ymm0
 2f7c708:      	jmp	0x2f7c5a9 <<standard::envelope::Envelope>::generate_samples+0x679>
 2f7c70d:      	cmpq	%r13, %rbx
 2f7c710:      	vmovq	-0x2f757e8(%rip), %xmm6 # 0x6f30 <writev+0x6f30>
 2f7c718:      	vmovapd	-0x2f75880(%rip), %xmm15 # 0x6ea0 <writev+0x6ea0>
 2f7c720:      	vmovapd	0x60(%rsp), %xmm7
 2f7c726:      	vmovapd	0x50(%rsp), %xmm8
 2f7c72c:      	vmovapd	0x40(%rsp), %xmm9
 2f7c732:      	vmovapd	0x30(%rsp), %xmm10
 2f7c738:      	vmovapd	0x20(%rsp), %xmm11
 2f7c73e:      	vmovapd	0x10(%rsp), %xmm12
 2f7c744:      	je	0x2f7bf70 <<standard::envelope::Envelope>::generate_samples+0x40>
 2f7c74a:      	addq	%rdi, %rbp
 2f7c74d:      	movq	%r11, %rdi
 2f7c750:      	notq	%rdi
 2f7c753:      	vmovsd	-0x2f75c03(%rip), %xmm4 # 0x6b58 <writev+0x6b58>
 2f7c75b:      	vxorpd	%xmm5, %xmm5, %xmm5
 2f7c75f:      	jmp	0x2f7c7a2 <<standard::envelope::Envelope>::generate_samples+0x872>
 2f7c761:      	nopw	%cs:(%rax,%rax)
 2f7c770:      	vsubsd	%xmm9, %xmm0, %xmm0
 2f7c775:      	vdivsd	%xmm10, %xmm0, %xmm0
 2f7c77a:      	vminsd	%xmm4, %xmm0, %xmm0
 2f7c77e:      	vmaxsd	%xmm5, %xmm0, %xmm0
 2f7c782:      	vsubsd	%xmm0, %xmm4, %xmm0
 2f7c786:      	vmulsd	%xmm0, %xmm3, %xmm0
 2f7c78a:      	vmovsd	%xmm0, (%r10)
 2f7c78f:      	addq	$0x8, %r10
 2f7c793:      	incq	%r11
 2f7c796:      	decq	%rdi
 2f7c799:      	cmpq	%rbp, %r10
 2f7c79c:      	je	0x2f7bf70 <<standard::envelope::Envelope>::generate_samples+0x40>
 2f7c7a2:      	cmpq	%rdi, %rdx
 2f7c7a5:      	movq	%rdi, %r9
 2f7c7a8:      	cmovbq	%rdx, %r9
 2f7c7ac:      	addq	%r11, %r9
 2f7c7af:      	vmovq	%r9, %xmm0
 2f7c7b4:      	vpunpckldq	%xmm6, %xmm0, %xmm0 # xmm0 = xmm0[0],xmm6[0],xmm0[1],xmm6[1]
 2f7c7b8:      	vsubpd	%xmm15, %xmm0, %xmm0
 2f7c7bd:      	vshufpd	$0x1, %xmm0, %xmm0, %xmm1 # xmm1 = xmm0[1,0]
 2f7c7c2:      	vaddsd	%xmm0, %xmm1, %xmm0
 2f7c7c6:      	vdivsd	%xmm2, %xmm0, %xmm0
 2f7c7ca:      	vmulsd	-0x2f759f2(%rip), %xmm0, %xmm0 # 0x6de0 <writev+0x6de0>
 2f7c7d2:      	cmpl	$0x3, %esi
 2f7c7d5:      	je	0x2f7c770 <<standard::envelope::Envelope>::generate_samples+0x840>
 2f7c7d7:      	cmpl	$0x1, %esi
 2f7c7da:      	jne	0x2f7c800 <<standard::envelope::Envelope>::generate_samples+0x8d0>
 2f7c7dc:      	vdivsd	0x90(%rsp), %xmm0, %xmm0
 2f7c7e5:      	vminsd	%xmm4, %xmm0, %xmm0
 2f7c7e9:      	vmaxsd	%xmm5, %xmm0, %xmm0
 2f7c7ed:      	vsubsd	%xmm0, %xmm4, %xmm1
 2f7c7f1:      	vmulsd	%xmm1, %xmm14, %xmm1
 2f7c7f5:      	vmulsd	%xmm0, %xmm13, %xmm0
 2f7c7f9:      	vaddsd	%xmm1, %xmm0, %xmm0
 2f7c7fd:      	jmp	0x2f7c78a <<standard::envelope::Envelope>::generate_samples+0x85a>
 2f7c7ff:      	nop
 2f7c800:      	vsubsd	%xmm7, %xmm0, %xmm0
 2f7c804:      	vsubsd	%xmm8, %xmm0, %xmm0
 2f7c809:      	vdivsd	%xmm12, %xmm0, %xmm0
 2f7c80e:      	vminsd	%xmm4, %xmm0, %xmm0
 2f7c812:      	vmaxsd	%xmm5, %xmm0, %xmm0
 2f7c816:      	vsubsd	%xmm0, %xmm4, %xmm1
 2f7c81a:      	vmulsd	%xmm0, %xmm11, %xmm0
 2f7c81e:      	vaddsd	%xmm0, %xmm1, %xmm0
 2f7c822:      	jmp	0x2f7c786 <<standard::envelope::Envelope>::generate_samples+0x856>
 2f7c827:      	movabsq	$0x3ffffffffffffffc, %rsi # imm = 0x3FFFFFFFFFFFFFFC
 2f7c831:      	leaq	-0xc(%rsi), %rdi
 2f7c835:      	andq	%r8, %rdi
 2f7c838:      	leaq	(%r15,%rdi,8), %rsi
 2f7c83c:      	vbroadcastsd	%xmm0, %ymm1
 2f7c841:      	xorl	%r9d, %r9d
 2f7c844:      	nopw	%cs:(%rax,%rax)
 2f7c850:      	vmovupd	%ymm1, (%r15,%r9,8)
 2f7c856:      	vmovupd	%ymm1, 0x20(%r15,%r9,8)
 2f7c85d:      	vmovupd	%ymm1, 0x40(%r15,%r9,8)
 2f7c864:      	vmovupd	%ymm1, 0x60(%r15,%r9,8)
 2f7c86b:      	addq	$0x10, %r9
 2f7c86f:      	cmpq	%r9, %rdi
 2f7c872:      	jne	0x2f7c850 <<standard::envelope::Envelope>::generate_samples+0x920>
 2f7c874:      	cmpq	%rdi, %r8
 2f7c877:      	je	0x2f7c8cd <<standard::envelope::Envelope>::generate_samples+0x99d>
 2f7c879:      	testb	$0xc, %r8b
 2f7c87d:      	je	0x2f7c8b4 <<standard::envelope::Envelope>::generate_samples+0x984>
 2f7c87f:      	movq	%r8, %r9
 2f7c882:      	movabsq	$0x3ffffffffffffffc, %rsi # imm = 0x3FFFFFFFFFFFFFFC
 2f7c88c:      	andq	%rsi, %r9
 2f7c88f:      	leaq	(%r15,%r9,8), %rsi
 2f7c893:      	vbroadcastsd	%xmm0, %ymm1
 2f7c898:      	nopl	(%rax,%rax)
 2f7c8a0:      	vmovupd	%ymm1, (%r15,%rdi,8)
 2f7c8a6:      	addq	$0x4, %rdi
 2f7c8aa:      	cmpq	%rdi, %r9
 2f7c8ad:      	jne	0x2f7c8a0 <<standard::envelope::Envelope>::generate_samples+0x970>
 2f7c8af:      	cmpq	%r9, %r8
 2f7c8b2:      	je	0x2f7c8cd <<standard::envelope::Envelope>::generate_samples+0x99d>
 2f7c8b4:      	leaq	(%r15,%rax,8), %rdi
 2f7c8b8:      	nopl	(%rax,%rax)
 2f7c8c0:      	vmovsd	%xmm0, (%rsi)
 2f7c8c4:      	addq	$0x8, %rsi
 2f7c8c8:      	cmpq	%rdi, %rsi
 2f7c8cb:      	jne	0x2f7c8c0 <<standard::envelope::Envelope>::generate_samples+0x990>
 2f7c8cd:      	leaq	-0x1(%rax), %r8
 2f7c8d1:      	jmp	0x2f7bf75 <<standard::envelope::Envelope>::generate_samples+0x45>
 2f7c8d6:      	movq	%r12, %rdi
 2f7c8d9:      	callq	0x2f7c9d0 <<standard::envelope::Envelope>::apply_note_change>
 2f7c8de:      	jmp	0x2f7c001 <<standard::envelope::Envelope>::generate_samples+0xd1>
 2f7c8e3:      	xorl	%r13d, %r13d
 2f7c8e6:      	jmp	0x2f7c9b7 <<standard::envelope::Envelope>::generate_samples+0xa87>
 2f7c8eb:      	movzbl	0x80(%r12), %eax
 2f7c8f4:      	vxorpd	%xmm0, %xmm0, %xmm0
 2f7c8f8:      	leaq	-0x8(,%r14,8), %rsi
 2f7c900:      	movq	%r15, %rcx
 2f7c903:      	cmpq	$0x18, %rsi
 2f7c907:      	movabsq	$0x3ffffffffffffffc, %r8 # imm = 0x3FFFFFFFFFFFFFFC
 2f7c911:      	jb	0x2f7c994 <<standard::envelope::Envelope>::generate_samples+0xa64>
 2f7c917:      	movq	%rsi, %rdx
 2f7c91a:      	shrq	$0x3, %rdx
 2f7c91e:      	incq	%rdx
 2f7c921:      	cmpq	$0x78, %rsi
 2f7c925:      	jae	0x2f7c92b <<standard::envelope::Envelope>::generate_samples+0x9fb>
 2f7c927:      	xorl	%esi, %esi
 2f7c929:      	jmp	0x2f7c96e <<standard::envelope::Envelope>::generate_samples+0xa3e>
 2f7c92b:      	leaq	-0xc(%r8), %rsi
 2f7c92f:      	andq	%rdx, %rsi
 2f7c932:      	leaq	(%r15,%rsi,8), %rcx
 2f7c936:      	vbroadcastsd	%xmm0, %ymm1
 2f7c93b:      	xorl	%edi, %edi
 2f7c93d:      	nopl	(%rax)
 2f7c940:      	vmovupd	%ymm1, (%r15,%rdi,8)
 2f7c946:      	vmovupd	%ymm1, 0x20(%r15,%rdi,8)
 2f7c94d:      	vmovupd	%ymm1, 0x40(%r15,%rdi,8)
 2f7c954:      	vmovupd	%ymm1, 0x60(%r15,%rdi,8)
 2f7c95b:      	addq	$0x10, %rdi
 2f7c95f:      	cmpq	%rdi, %rsi
 2f7c962:      	jne	0x2f7c940 <<standard::envelope::Envelope>::generate_samples+0xa10>
 2f7c964:      	cmpq	%rsi, %rdx
 2f7c967:      	je	0x2f7c9ad <<standard::envelope::Envelope>::generate_samples+0xa7d>
 2f7c969:      	testb	$0xc, %dl
 2f7c96c:      	je	0x2f7c994 <<standard::envelope::Envelope>::generate_samples+0xa64>
 2f7c96e:      	andq	%rdx, %r8
 2f7c971:      	leaq	(%r15,%r8,8), %rcx
 2f7c975:      	vbroadcastsd	%xmm0, %ymm1
 2f7c97a:      	nopw	(%rax,%rax)
 2f7c980:      	vmovupd	%ymm1, (%r15,%rsi,8)
 2f7c986:      	addq	$0x4, %rsi
 2f7c98a:      	cmpq	%rsi, %r8
 2f7c98d:      	jne	0x2f7c980 <<standard::envelope::Envelope>::generate_samples+0xa50>
 2f7c98f:      	cmpq	%r8, %rdx
 2f7c992:      	je	0x2f7c9ad <<standard::envelope::Envelope>::generate_samples+0xa7d>
 2f7c994:      	leaq	(%r15,%r14,8), %rdx
 2f7c998:      	nopl	(%rax,%rax)
 2f7c9a0:      	vmovsd	%xmm0, (%rcx)
 2f7c9a4:      	addq	$0x8, %rcx
 2f7c9a8:      	cmpq	%rdx, %rcx
 2f7c9ab:      	jne	0x2f7c9a0 <<standard::envelope::Envelope>::generate_samples+0xa70>
 2f7c9ad:      	movzbl	%al, %eax
 2f7c9b0:      	imulq	%rax, %r14
 2f7c9b4:      	addq	%r14, %r13
 2f7c9b7:      	movq	%r13, %rax
 2f7c9ba:      	addq	$0x158, %rsp            # imm = 0x158
 2f7c9c1:      	popq	%rbx
 2f7c9c2:      	popq	%r12
 2f7c9c4:      	popq	%r13
 2f7c9c6:      	popq	%r14
 2f7c9c8:      	popq	%r15
 2f7c9ca:      	popq	%rbp
 2f7c9cb:      	vzeroupper
 2f7c9ce:      	retq
