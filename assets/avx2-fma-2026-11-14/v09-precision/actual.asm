
./binaries/v09-envelope-four/standard:	file format elf64-x86-64

Disassembly of section .text:

0000000002f77fe0 <<standard::envelope::Envelope>::update_sample>:
 2f77fe0:      	pushq	%r15
 2f77fe2:      	pushq	%r14
 2f77fe4:      	pushq	%rbx
 2f77fe5:      	subq	$0x130, %rsp            # imm = 0x130
 2f77fec:      	cmpb	$0x1, 0xa0(%rdi)
 2f77ff3:      	jne	0x2f7858a <<standard::envelope::Envelope>::update_sample+0x5aa>
 2f77ff9:      	cmpq	$0x0, (%rdi)
 2f77ffd:      	je	0x2f7858a <<standard::envelope::Envelope>::update_sample+0x5aa>
 2f78003:      	movq	0x68(%rdi), %rax
 2f78007:      	movq	0x98(%rdi), %rdx
 2f7800e:      	incq	%rdx
 2f78011:      	movq	$-0x1, %rcx
 2f78018:      	cmovneq	%rdx, %rcx
 2f7801c:      	movq	%rcx, 0x98(%rdi)
 2f78023:      	cmpq	$0x1, %rax
 2f78027:      	jbe	0x2f78234 <<standard::envelope::Envelope>::update_sample+0x254>
 2f7802d:      	decq	%rax
 2f78030:      	movq	%rax, 0x68(%rdi)
 2f78034:      	movzbl	0xa1(%rdi), %edx
 2f7803b:      	testl	%edx, %edx
 2f7803d:      	je	0x2f7858a <<standard::envelope::Envelope>::update_sample+0x5aa>
 2f78043:      	movzbl	0xa2(%rdi), %esi
 2f7804a:      	cmpb	0xa3(%rdi), %sil
 2f78051:      	jne	0x2f78245 <<standard::envelope::Envelope>::update_sample+0x265>
 2f78057:      	movq	0x28(%rdi), %rsi
 2f7805b:      	movq	%rsi, 0x80(%rsp)
 2f78063:      	vmovups	0x8(%rdi), %ymm0
 2f78068:      	vmovups	%ymm0, 0x60(%rsp)
 2f7806e:      	vmovsd	0x30(%rdi), %xmm0
 2f78073:      	vmovsd	%xmm0, 0x20(%rsp)
 2f78079:      	vmovsd	0x38(%rdi), %xmm2
 2f7807e:      	vmovsd	%xmm2, 0x28(%rsp)
 2f78084:      	movq	%rcx, 0x30(%rsp)
 2f78089:      	movb	%dl, 0x7(%rsp)
 2f7808d:      	vmovsd	0x90(%rdi), %xmm4
 2f78095:      	vmovsd	%xmm4, 0x38(%rsp)
 2f7809b:      	vmovsd	0x58(%rdi), %xmm1
 2f780a0:      	vmovsd	%xmm1, 0x40(%rsp)
 2f780a6:      	vmovsd	0x60(%rdi), %xmm3
 2f780ab:      	vmovsd	%xmm3, 0x48(%rsp)
 2f780b1:      	vmovsd	0x50(%rdi), %xmm5
 2f780b6:      	vmovsd	%xmm5, 0x50(%rsp)
 2f780bc:      	cmpq	$0x4, %rax
 2f780c0:      	movl	$0x4, %r14d
 2f780c6:      	cmovbq	%rax, %r14
 2f780ca:      	jb	0x2f78268 <<standard::envelope::Envelope>::update_sample+0x288>
 2f780d0:      	leaq	0x60(%rsp), %rax
 2f780d5:      	vmovq	%rax, %xmm0
 2f780da:      	vpbroadcastq	%xmm0, %ymm0
 2f780df:      	vpaddq	-0x2f70747(%rip), %ymm0, %ymm0 # 0x79a0 <writev+0x79a0>
 2f780e7:      	leaq	0x30(%rsp), %rcx
 2f780ec:      	movq	%rcx, 0xa8(%rsp)
 2f780f4:      	leaq	0x20(%rsp), %rcx
 2f780f9:      	movq	%rcx, 0xb0(%rsp)
 2f78101:      	leaq	0x7(%rsp), %rcx
 2f78106:      	movq	%rcx, 0xb8(%rsp)
 2f7810e:      	movq	%rax, 0xc0(%rsp)
 2f78116:      	vmovdqu	%ymm0, 0xc8(%rsp)
 2f7811f:      	leaq	0x38(%rsp), %rax
 2f78124:      	movq	%rax, 0xe8(%rsp)
 2f7812c:      	leaq	0x28(%rsp), %rax
 2f78131:      	movq	%rax, 0xf0(%rsp)
 2f78139:      	leaq	0x40(%rsp), %rax
 2f7813e:      	movq	%rax, 0xf8(%rsp)
 2f78146:      	leaq	0x48(%rsp), %rax
 2f7814b:      	movq	%rax, 0x100(%rsp)
 2f78153:      	leaq	0x50(%rsp), %rax
 2f78158:      	movq	%rax, 0x108(%rsp)
 2f78160:      	vmovapd	-0x2f709e8(%rip), %ymm0 # 0x7780 <writev+0x7780>
 2f78168:      	vmovupd	%ymm0, 0x110(%rsp)
 2f78171:      	leaq	0x130(%rsp), %rax
 2f78179:      	leaq	0x110(%rsp), %rcx
 2f78181:      	movq	%rcx, 0x90(%rsp)
 2f78189:      	movq	%rax, 0xa0(%rsp)
 2f78191:      	leaq	0xa8(%rsp), %rax
 2f78199:      	movq	%rax, 0x98(%rsp)
 2f781a1:      	leaq	0x90(%rsp), %rax
 2f781a9:      	movq	%rax, 0x58(%rsp)
 2f781ae:      	leaq	0x58(%rsp), %rbx
 2f781b3:      	movq	%rdi, %r15
 2f781b6:      	movq	%rbx, %rdi
 2f781b9:      	xorl	%esi, %esi
 2f781bb:      	vzeroupper
 2f781be:      	callq	0x2f80170 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::update_segment_sample::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f781c3:      	vmovsd	%xmm0, 0x18(%rsp)
 2f781c9:      	movl	$0x1, %esi
 2f781ce:      	movq	%rbx, %rdi
 2f781d1:      	callq	0x2f80170 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::update_segment_sample::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f781d6:      	vmovsd	%xmm0, 0x10(%rsp)
 2f781dc:      	movl	$0x2, %esi
 2f781e1:      	movq	%rbx, %rdi
 2f781e4:      	callq	0x2f80170 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::update_segment_sample::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f781e9:      	vmovsd	%xmm0, 0x8(%rsp)
 2f781ef:      	movl	$0x3, %esi
 2f781f4:      	movq	%rbx, %rdi
 2f781f7:      	callq	0x2f80170 <<&mut core::array::drain::Drain<u64, <core::ops::try_trait::NeverShortCircuit<f64>>::wrap_mut_1<u64, <standard::envelope::Envelope>::update_segment_sample::{closure#0}>::{closure#0}> as core::ops::function::FnMut<(usize,)>>::call_mut>
 2f781fc:      	movq	%r15, %rdi
 2f781ff:      	vmovsd	0x18(%rsp), %xmm1
 2f78205:      	vmovsd	%xmm1, 0x70(%r15)
 2f7820b:      	vmovsd	0x10(%rsp), %xmm1
 2f78211:      	vmovsd	%xmm1, 0x78(%r15)
 2f78217:      	vmovsd	0x8(%rsp), %xmm1
 2f7821d:      	vmovsd	%xmm1, 0x80(%r15)
 2f78226:      	vmovsd	%xmm0, 0x88(%r15)
 2f7822f:      	jmp	0x2f78563 <<standard::envelope::Envelope>::update_sample+0x583>
 2f78234:      	addq	$0x130, %rsp            # imm = 0x130
 2f7823b:      	popq	%rbx
 2f7823c:      	popq	%r14
 2f7823e:      	popq	%r15
 2f78240:      	jmp	0x2f77b90 <<standard::envelope::Envelope>::refresh_value>
 2f78245:      	movzbl	%sil, %eax
 2f78249:      	cmpb	$0x4, %sil
 2f7824d:      	jb	0x2f78575 <<standard::envelope::Envelope>::update_sample+0x595>
 2f78253:      	leaq	0x4de8e(%rip), %rdx     # 0x2fc60e8 <anon.43872dd853566b2e029ef01f7992d32c.12.llvm.6844579969075371275+0x50>
 2f7825a:      	movl	$0x4, %esi
 2f7825f:      	movq	%rax, %rdi
 2f78262:      	callq	*0x50848(%rip)          # 0x2fc8ab0 <writev+0x2fc8ab0>
 2f78268:      	vmovsd	0x60(%rsp), %xmm5
 2f7826e:      	leaq	0x70(%rdi), %rax
 2f78272:      	cmpl	$0x1, %edx
 2f78275:      	je	0x2f78373 <<standard::envelope::Envelope>::update_sample+0x393>
 2f7827b:      	cmpl	$0x3, %edx
 2f7827e:      	jne	0x2f7845d <<standard::envelope::Envelope>::update_sample+0x47d>
 2f78284:      	vmovsd	0x80(%rsp), %xmm2
 2f7828d:      	vandpd	-0x2f71415(%rip), %xmm2, %xmm2 # 0x6e80 <writev+0x6e80>
 2f78295:      	vbroadcastsd	%xmm1, %ymm1
 2f7829a:      	vbroadcastsd	%xmm2, %ymm2
 2f7829f:      	vbroadcastsd	%xmm3, %ymm3
 2f782a4:      	vbroadcastsd	%xmm0, %ymm0
 2f782a9:      	vmovq	%rcx, %xmm4
 2f782ae:      	vpbroadcastq	%xmm4, %ymm4
 2f782b3:      	leaq	-0x1(%r14), %rcx
 2f782b7:      	vmovq	%rcx, %xmm5
 2f782bc:      	vpbroadcastq	%xmm5, %ymm5
 2f782c1:      	vpbroadcastq	-0x2f716a2(%rip), %ymm6 # 0x6c28 <writev+0x6c28>
 2f782ca:      	vpxor	%ymm6, %ymm5, %ymm5
 2f782ce:      	vpxor	%ymm6, %ymm4, %ymm7
 2f782d2:      	vpaddq	-0x2f70b5a(%rip), %ymm4, %ymm4 # 0x7780 <writev+0x7780>
 2f782da:      	vpxor	%ymm6, %ymm4, %ymm6
 2f782de:      	vpcmpgtq	%ymm6, %ymm7, %ymm6
 2f782e3:      	vpor	%ymm6, %ymm4, %ymm4
 2f782e7:      	vpxor	%xmm6, %xmm6, %xmm6
 2f782eb:      	vpblendd	$0xaa, %ymm6, %ymm4, %ymm7 # ymm7 = ymm4[0],ymm6[1],ymm4[2],ymm6[3],ymm4[4],ymm6[5],ymm4[6],ymm6[7]
 2f782f1:      	vpbroadcastq	-0x2f71832(%rip), %ymm8 # 0x6ac8 <writev+0x6ac8>
 2f782fa:      	vpor	%ymm7, %ymm8, %ymm7
 2f782fe:      	vpsrlq	$0x20, %ymm4, %ymm4
 2f78303:      	vpbroadcastq	-0x2f7189c(%rip), %ymm8 # 0x6a70 <writev+0x6a70>
 2f7830c:      	vpor	%ymm4, %ymm8, %ymm4
 2f78310:      	vbroadcastsd	-0x2f715d1(%rip), %ymm8 # 0x6d48 <writev+0x6d48>
 2f78319:      	vsubpd	%ymm8, %ymm4, %ymm4
 2f7831e:      	vmovdqa	-0x2f70ce6(%rip), %ymm8 # 0x7640 <writev+0x7640>
 2f78326:      	vaddpd	%ymm4, %ymm7, %ymm4
 2f7832a:      	vdivpd	%ymm0, %ymm4, %ymm0
 2f7832e:      	vpcmpgtq	%ymm5, %ymm8, %ymm4
 2f78333:      	vbroadcastsd	-0x2f7153c(%rip), %ymm5 # 0x6e00 <writev+0x6e00>
 2f7833c:      	vmulpd	%ymm5, %ymm0, %ymm0
 2f78340:      	vsubpd	%ymm3, %ymm0, %ymm0
 2f78344:      	vdivpd	%ymm2, %ymm0, %ymm0
 2f78348:      	vpcmpeqd	%ymm2, %ymm2, %ymm2
 2f7834c:      	vpxor	%ymm2, %ymm4, %ymm2
 2f78350:      	vbroadcastsd	-0x2f717e1(%rip), %ymm3 # 0x6b78 <writev+0x6b78>
 2f78359:      	vminpd	%ymm3, %ymm0, %ymm0
 2f7835d:      	vmaxpd	%ymm6, %ymm0, %ymm0
 2f78361:      	vsubpd	%ymm0, %ymm3, %ymm0
 2f78365:      	vmulpd	%ymm0, %ymm1, %ymm0
 2f78369:      	vmaskmovpd	%ymm0, %ymm2, (%rax)
 2f7836e:      	jmp	0x2f78563 <<standard::envelope::Envelope>::update_sample+0x583>
 2f78373:      	vandpd	-0x2f714fb(%rip), %xmm5, %xmm3 # 0x6e80 <writev+0x6e80>
 2f7837b:      	vbroadcastsd	%xmm2, %ymm1
 2f78380:      	vbroadcastsd	%xmm4, %ymm2
 2f78385:      	vbroadcastsd	%xmm3, %ymm3
 2f7838a:      	vbroadcastsd	%xmm0, %ymm0
 2f7838f:      	vmovq	%rcx, %xmm4
 2f78394:      	vpbroadcastq	%xmm4, %ymm4
 2f78399:      	leaq	-0x1(%r14), %rcx
 2f7839d:      	vmovq	%rcx, %xmm5
 2f783a2:      	vpbroadcastq	%xmm5, %ymm5
 2f783a7:      	vpbroadcastq	-0x2f71788(%rip), %ymm6 # 0x6c28 <writev+0x6c28>
 2f783b0:      	vpxor	%ymm6, %ymm5, %ymm5
 2f783b4:      	vmovdqa	-0x2f70d7c(%rip), %ymm7 # 0x7640 <writev+0x7640>
 2f783bc:      	vpcmpgtq	%ymm5, %ymm7, %ymm5
 2f783c1:      	vpaddq	-0x2f70c49(%rip), %ymm4, %ymm7 # 0x7780 <writev+0x7780>
 2f783c9:      	vpxor	%ymm6, %ymm4, %ymm4
 2f783cd:      	vpxor	%ymm6, %ymm7, %ymm6
 2f783d1:      	vpcmpgtq	%ymm6, %ymm4, %ymm4
 2f783d6:      	vpor	%ymm4, %ymm7, %ymm4
 2f783da:      	vpxor	%xmm6, %xmm6, %xmm6
 2f783de:      	vpblendd	$0xaa, %ymm6, %ymm4, %ymm7 # ymm7 = ymm4[0],ymm6[1],ymm4[2],ymm6[3],ymm4[4],ymm6[5],ymm4[6],ymm6[7]
 2f783e4:      	vpbroadcastq	-0x2f71925(%rip), %ymm8 # 0x6ac8 <writev+0x6ac8>
 2f783ed:      	vpor	%ymm7, %ymm8, %ymm7
 2f783f1:      	vpsrlq	$0x20, %ymm4, %ymm4
 2f783f6:      	vpbroadcastq	-0x2f7198f(%rip), %ymm8 # 0x6a70 <writev+0x6a70>
 2f783ff:      	vpor	%ymm4, %ymm8, %ymm4
 2f78403:      	vbroadcastsd	-0x2f716c4(%rip), %ymm8 # 0x6d48 <writev+0x6d48>
 2f7840c:      	vsubpd	%ymm8, %ymm4, %ymm4
 2f78411:      	vaddpd	%ymm4, %ymm7, %ymm4
 2f78415:      	vdivpd	%ymm0, %ymm4, %ymm0
 2f78419:      	vpcmpeqd	%ymm4, %ymm4, %ymm4
 2f7841d:      	vpxor	%ymm4, %ymm5, %ymm4
 2f78421:      	vbroadcastsd	-0x2f7162a(%rip), %ymm5 # 0x6e00 <writev+0x6e00>
 2f7842a:      	vmulpd	%ymm5, %ymm0, %ymm0
 2f7842e:      	vdivpd	%ymm3, %ymm0, %ymm0
 2f78432:      	vbroadcastsd	-0x2f718c3(%rip), %ymm3 # 0x6b78 <writev+0x6b78>
 2f7843b:      	vminpd	%ymm3, %ymm0, %ymm0
 2f7843f:      	vmaxpd	%ymm6, %ymm0, %ymm0
 2f78443:      	vsubpd	%ymm0, %ymm3, %ymm3
 2f78447:      	vmulpd	%ymm3, %ymm2, %ymm2
 2f7844b:      	vmulpd	%ymm0, %ymm1, %ymm0
 2f7844f:      	vaddpd	%ymm2, %ymm0, %ymm0
 2f78453:      	vmaskmovpd	%ymm0, %ymm4, (%rax)
 2f78458:      	jmp	0x2f78563 <<standard::envelope::Envelope>::update_sample+0x583>
 2f7845d:      	vmovsd	0x70(%rsp), %xmm2
 2f78463:      	vandpd	-0x2f715eb(%rip), %xmm2, %xmm3 # 0x6e80 <writev+0x6e80>
 2f7846b:      	vbroadcastsd	0x78(%rsp), %ymm2
 2f78472:      	vbroadcastsd	%xmm1, %ymm1
 2f78477:      	vbroadcastsd	%xmm3, %ymm3
 2f7847c:      	vbroadcastsd	0x68(%rsp), %ymm4
 2f78483:      	vbroadcastsd	%xmm5, %ymm5
 2f78488:      	vbroadcastsd	%xmm0, %ymm0
 2f7848d:      	vmovq	%rcx, %xmm6
 2f78492:      	vpbroadcastq	%xmm6, %ymm6
 2f78497:      	leaq	-0x1(%r14), %rcx
 2f7849b:      	vmovq	%rcx, %xmm7
 2f784a0:      	vpbroadcastq	-0x2f71881(%rip), %ymm8 # 0x6c28 <writev+0x6c28>
 2f784a9:      	vpbroadcastq	%xmm7, %ymm7
 2f784ae:      	vpxor	%ymm7, %ymm8, %ymm7
 2f784b2:      	vmovdqa	-0x2f70e7a(%rip), %ymm9 # 0x7640 <writev+0x7640>
 2f784ba:      	vpcmpgtq	%ymm7, %ymm9, %ymm7
 2f784bf:      	vpcmpeqd	%ymm9, %ymm9, %ymm9
 2f784c4:      	vpxor	%ymm7, %ymm9, %ymm7
 2f784c8:      	vpaddq	-0x2f70d50(%rip), %ymm6, %ymm9 # 0x7780 <writev+0x7780>
 2f784d0:      	vpxor	%ymm6, %ymm8, %ymm6
 2f784d4:      	vpxor	%ymm8, %ymm9, %ymm8
 2f784d9:      	vpcmpgtq	%ymm8, %ymm6, %ymm6
 2f784de:      	vpor	%ymm6, %ymm9, %ymm6
 2f784e2:      	vpxor	%xmm8, %xmm8, %xmm8
 2f784e7:      	vpblendd	$0xaa, %ymm8, %ymm6, %ymm9 # ymm9 = ymm6[0],ymm8[1],ymm6[2],ymm8[3],ymm6[4],ymm8[5],ymm6[6],ymm8[7]
 2f784ed:      	vpbroadcastq	-0x2f71a2e(%rip), %ymm10 # 0x6ac8 <writev+0x6ac8>
 2f784f6:      	vpor	%ymm10, %ymm9, %ymm9
 2f784fb:      	vpsrlq	$0x20, %ymm6, %ymm6
 2f78500:      	vpbroadcastq	-0x2f71a99(%rip), %ymm10 # 0x6a70 <writev+0x6a70>
 2f78509:      	vpor	%ymm6, %ymm10, %ymm6
 2f7850d:      	vbroadcastsd	-0x2f717ce(%rip), %ymm10 # 0x6d48 <writev+0x6d48>
 2f78516:      	vsubpd	%ymm10, %ymm6, %ymm6
 2f7851b:      	vaddpd	%ymm6, %ymm9, %ymm6
 2f7851f:      	vdivpd	%ymm0, %ymm6, %ymm0
 2f78523:      	vbroadcastsd	-0x2f7172c(%rip), %ymm6 # 0x6e00 <writev+0x6e00>
 2f7852c:      	vmulpd	%ymm6, %ymm0, %ymm0
 2f78530:      	vsubpd	%ymm5, %ymm0, %ymm0
 2f78534:      	vsubpd	%ymm4, %ymm0, %ymm0
 2f78538:      	vdivpd	%ymm3, %ymm0, %ymm0
 2f7853c:      	vbroadcastsd	-0x2f719cd(%rip), %ymm3 # 0x6b78 <writev+0x6b78>
 2f78545:      	vminpd	%ymm3, %ymm0, %ymm0
 2f78549:      	vmaxpd	%ymm8, %ymm0, %ymm0
 2f7854e:      	vsubpd	%ymm0, %ymm3, %ymm3
 2f78552:      	vmulpd	%ymm0, %ymm2, %ymm0
 2f78556:      	vaddpd	%ymm0, %ymm3, %ymm0
 2f7855a:      	vmulpd	%ymm0, %ymm1, %ymm0
 2f7855e:      	vmaskmovpd	%ymm0, %ymm7, (%rax)
 2f78563:      	movb	$0x0, 0xa2(%rdi)
 2f7856a:      	movb	%r14b, 0xa3(%rdi)
 2f78571:      	xorl	%eax, %eax
 2f78573:      	xorl	%esi, %esi
 2f78575:      	vmovsd	0x70(%rdi,%rax,8), %xmm0
 2f7857b:      	vmovsd	%xmm0, 0x50(%rdi)
 2f78580:      	incb	%sil
 2f78583:      	movb	%sil, 0xa2(%rdi)
 2f7858a:      	addq	$0x130, %rsp            # imm = 0x130
 2f78591:      	popq	%rbx
 2f78592:      	popq	%r14
 2f78594:      	popq	%r15
 2f78596:      	vzeroupper
 2f78599:      	retq
