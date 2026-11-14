 2f6fda4:	data16 data16 cs nopw 0x0(%rax,%rax,1)
 2f6fdb0:	lea    -0x1(%rax),%rdx
 2f6fdb4:	and    %rax,%rdx
 2f6fdb7:	tzcnt  %rax,%r8
 2f6fdbc:	shl    $0x3,%r8d
 2f6fdc0:	vmovsd (%rsi,%r8,1),%xmm0
 2f6fdc6:	xor    %rdx,%rax
 2f6fdc9:	vucomisd 0x1e4e8(%rdi,%r8,1),%xmm0
 2f6fdd3:	mov    $0x0,%r8d
 2f6fdd9:	cmovne %rax,%r8
 2f6fddd:	cmovp  %rax,%r8
 2f6fde1:	or     %r8,%rcx
 2f6fde4:	mov    %rdx,%rax
 2f6fde7:	test   %rdx,%rdx
 2f6fdea:	jne    2f6fdb0 <<standard::Playback>::generate_samples+0x490>
 2f6fdec:	mov    0xa8(%rsp),%rax
 2f6fdf4:	mov    0xb0(%rsp),%r8
 2f6fdfc:	xor    %edx,%edx
 2f6fdfe:	test   %rax,%rax
 2f6fe01:	je     2f6fe50 <<standard::Playback>::generate_samples+0x530>
 2f6fe03:	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
