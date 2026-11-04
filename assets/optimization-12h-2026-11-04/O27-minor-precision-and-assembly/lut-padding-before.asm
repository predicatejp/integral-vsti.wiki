
/tmp/sample-vsti-12h/tmp7mnb294s/before.o:     file format elf64-x86-64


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
  53:	cmp    $0x3ff,%ecx
  59:	mov    $0x3ff,%edx
  5e:	cmovb  %ecx,%edx
  61:	lea    0x0(%rip),%rcx        # 68 <probe+0x68>
  68:	movsd  (%rcx,%rdx,8),%xmm0
  6d:	movsd  0x8(%rcx,%rdx,8),%xmm2
  73:	subsd  %xmm0,%xmm2
  77:	cvtsi2sd %edx,%xmm3
  7b:	subsd  %xmm3,%xmm1
  7f:	mulsd  %xmm2,%xmm1
  83:	addsd  %xmm0,%xmm1
  87:	and    $0x2,%eax
  8a:	xorps  %xmm2,%xmm2
  8d:	cvtsi2sd %eax,%xmm2
  91:	movsd  0x0(%rip),%xmm0        # 99 <probe+0x99>
  99:	subsd  %xmm2,%xmm0
  9d:	mulsd  %xmm1,%xmm0
  a1:	ret
