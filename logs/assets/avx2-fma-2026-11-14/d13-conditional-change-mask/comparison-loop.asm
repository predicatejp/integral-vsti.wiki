 2f6fdb0:	49 89 c0             	mov    %rax,%r8
 2f6fdb3:	f3 48 0f bc c8       	tzcnt  %rax,%rcx
 2f6fdb8:	8d 04 cd 00 00 00 00 	lea    0x0(,%rcx,8),%eax
 2f6fdbf:	41 b9 01 00 00 00    	mov    $0x1,%r9d
 2f6fdc5:	49 d3 e1             	shl    %cl,%r9
 2f6fdc8:	c5 fb 10 04 06       	vmovsd (%rsi,%rax,1),%xmm0
 2f6fdcd:	c5 f9 2e 84 07 e8 e4 	vucomisd 0x1e4e8(%rdi,%rax,1),%xmm0
 2f6fdd4:	01 00 
 2f6fdd6:	49 8d 40 ff          	lea    -0x1(%r8),%rax
 2f6fdda:	b9 00 00 00 00       	mov    $0x0,%ecx
 2f6fddf:	49 0f 45 c9          	cmovne %r9,%rcx
 2f6fde3:	49 0f 4a c9          	cmovp  %r9,%rcx
 2f6fde7:	48 09 ca             	or     %rcx,%rdx
 2f6fdea:	4c 21 c0             	and    %r8,%rax
 2f6fded:	75 c1                	jne    2f6fdb0 <_RNvMs_Cs4phFPHENl5i_8standardNtB4_8Playback16generate_samples+0x490>
 2f6fdef:	48 8b 84 24 a8 00 00 	mov    0xa8(%rsp),%rax
 2f6fdf6:	00 
 2f6fdf7:	4c 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%r9
 2f6fdfe:	00 
 2f6fdff:	45 31 c0             	xor    %r8d,%r8d
