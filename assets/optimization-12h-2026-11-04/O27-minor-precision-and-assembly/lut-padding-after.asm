
/tmp/sample-vsti-12h/tmp7mnb294s/after.o:     file format elf64-x86-64


Disassembly of section .text.probe:

0000000000000000 <probe>:
   0:	mulsd  0x0(%rip),%xmm0        # 8 <probe+0x8>
   8:	xorpd  %xmm1,%xmm1
   c:	maxsd  %xmm0,%xmm1
  10:	movsd  0x0(%rip),%xmm2        # 18 <probe+0x18>
  18:	minsd  %xmm1,%xmm2
  1c:	cvttsd2si %xmm2,%rax
  21:	mov    %eax,%ecx
  23:	xorps  %xmm1,%xmm1
  26:	cvtsi2sd %rcx,%xmm1
  2b:	mov    %eax,%ecx
  2d:	and    $0x1,%ecx
  30:	xorps  %xmm2,%xmm2
  33:	cvtsi2sd %ecx,%xmm2
  37:	subsd  %xmm0,%xmm1
  3b:	addsd  %xmm2,%xmm1
  3f:	andpd  0x0(%rip),%xmm1        # 47 <probe+0x47>
  47:	mulsd  0x0(%rip),%xmm1        # 4f <probe+0x4f>
  4f:	cvttsd2si %xmm1,%ecx
  53:	lea    0x0(%rip),%rdx        # 5a <probe+0x5a>
  5a:	movsd  (%rdx,%rcx,8),%xmm0
  5f:	movsd  0x8(%rdx,%rcx,8),%xmm2
  65:	subsd  %xmm0,%xmm2
  69:	cvttpd2dq %xmm1,%xmm3
  6d:	cvtdq2pd %xmm3,%xmm3
  71:	subsd  %xmm3,%xmm1
  75:	mulsd  %xmm2,%xmm1
  79:	addsd  %xmm0,%xmm1
  7d:	and    $0x2,%eax
  80:	xorps  %xmm2,%xmm2
  83:	cvtsi2sd %eax,%xmm2
  87:	movsd  0x0(%rip),%xmm0        # 8f <probe+0x8f>
  8f:	subsd  %xmm2,%xmm0
  93:	mulsd  %xmm1,%xmm0
  97:	ret
