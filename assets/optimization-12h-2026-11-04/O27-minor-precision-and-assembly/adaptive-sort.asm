0000000002f67410 <<standard::oscillator::adaa::Bank>::generate_sample>:
 2f67410:	push   %rbx
 2f67411:	sub    $0x50,%rsp
 2f67415:	mov    %rdi,%rbx
 2f67418:	ucomisd %xmm1,%xmm0
 2f6741c:	jbe    2f67432 <<standard::oscillator::adaa::Bank>::generate_sample+0x22>
 2f6741e:	ucomisd %xmm2,%xmm1
 2f67422:	jbe    2f6744a <<standard::oscillator::adaa::Bank>::generate_sample+0x3a>
 2f67424:	movapd %xmm1,%xmm3
 2f67428:	movapd %xmm2,%xmm4
 2f6742c:	movapd %xmm0,%xmm1
 2f67430:	jmp    2f6746c <<standard::oscillator::adaa::Bank>::generate_sample+0x5c>
 2f67432:	ucomisd %xmm2,%xmm1
 2f67436:	jbe    2f67460 <<standard::oscillator::adaa::Bank>::generate_sample+0x50>
 2f67438:	movapd %xmm0,%xmm3
 2f6743c:	maxsd  %xmm2,%xmm3
 2f67440:	minsd  %xmm0,%xmm2
 2f67444:	movapd %xmm2,%xmm4
 2f67448:	jmp    2f6746c <<standard::oscillator::adaa::Bank>::generate_sample+0x5c>
 2f6744a:	movapd %xmm2,%xmm3
 2f6744e:	minsd  %xmm0,%xmm3
 2f67452:	maxsd  %xmm2,%xmm0
 2f67456:	movapd %xmm1,%xmm4
 2f6745a:	movapd %xmm0,%xmm1
 2f6745e:	jmp    2f6746c <<standard::oscillator::adaa::Bank>::generate_sample+0x5c>
 2f67460:	movapd %xmm1,%xmm3
 2f67464:	movapd %xmm0,%xmm4
 2f67468:	movapd %xmm2,%xmm1
 2f6746c:	movsd  %xmm4,0x20(%rsp)
 2f67472:	movsd  %xmm3,0x28(%rsp)
 2f67478:	movsd  %xmm1,0x30(%rsp)
 2f6747e:	lea    0x20(%rsp),%rax
 2f67483:	mov    %rax,0x38(%rsp)
 2f67488:	lea    0x28(%rsp),%rax
 2f6748d:	mov    %rax,0x40(%rsp)
 2f67492:	lea    0x30(%rsp),%rax
 2f67497:	mov    %rax,0x48(%rsp)
 2f6749c:	lea    0x38(%rsp),%rdi
 2f674a1:	mov    %rbx,%rsi
 2f674a4:	call   2f65720 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f674a9:	movapd %xmm0,%xmm1
 2f674ad:	movsd  0x40(%rbx),%xmm3
 2f674b2:	movsd  0x48(%rbx),%xmm2
 2f674b7:	xorpd  %xmm0,%xmm0
 2f674bb:	ucomisd %xmm0,%xmm3
 2f674bf:	jne    2f674c3 <<standard::oscillator::adaa::Bank>::generate_sample+0xb3>
 2f674c1:	jnp    2f67504 <<standard::oscillator::adaa::Bank>::generate_sample+0xf4>
 2f674c3:	add    $0x20,%rbx
 2f674c7:	lea    0x38(%rsp),%rdi
 2f674cc:	mov    %rbx,%rsi
 2f674cf:	movsd  %xmm1,0x18(%rsp)
 2f674d5:	movsd  %xmm2,0x10(%rsp)
 2f674db:	movsd  %xmm3,0x8(%rsp)
 2f674e1:	call   2f65720 <<standard::oscillator::adaa::Bank>::generate_sample::{closure#0}>
 2f674e6:	movsd  0x10(%rsp),%xmm2
 2f674ec:	movsd  0x18(%rsp),%xmm1
 2f674f2:	subsd  %xmm1,%xmm0
 2f674f6:	movsd  0x8(%rsp),%xmm3
 2f674fc:	mulsd  %xmm0,%xmm3
 2f67500:	addsd  %xmm3,%xmm1
 2f67504:	mulsd  %xmm1,%xmm2
 2f67508:	movapd %xmm2,%xmm0
 2f6750c:	add    $0x50,%rsp
 2f67510:	pop    %rbx
 2f67511:	ret
 2f67512:	int3
 2f67513:	int3
 2f67514:	int3
 2f67515:	int3
 2f67516:	int3
 2f67517:	int3
 2f67518:	int3
 2f67519:	int3
 2f6751a:	int3
 2f6751b:	int3
 2f6751c:	int3
 2f6751d:	int3
 2f6751e:	int3
 2f6751f:	int3
