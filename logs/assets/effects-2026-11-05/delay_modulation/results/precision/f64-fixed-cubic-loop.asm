; Actual DM11 measured binary, loop addresses 28f80..290a2
   28f80:	49 39 ee             	cmp    %rbp,%r14
   28f83:	0f 83 31 01 00 00    	jae    290ba <<main::Effect<2>>::process_samples+0x98a>
   28f89:	48 8b b4 24 88 00 00 	mov    0x88(%rsp),%rsi
   28f91:	66 0f 10 24 16       	movupd (%rsi,%rdx,1),%xmm4
   28f96:	4c 89 f7             	mov    %r14,%rdi
   28f99:	48 29 c7             	sub    %rax,%rdi
   28f9c:	49 89 f8             	mov    %rdi,%r8
   28f9f:	48 8d 5d ff          	lea    -0x1(%rbp),%rbx
   28fa3:	49 21 d8             	and    %rbx,%r8
   28fa6:	49 c1 e0 04          	shl    $0x4,%r8
   28faa:	4d 8d 0c 0e          	lea    (%r14,%rcx,1),%r9
   28fae:	49 21 d9             	and    %rbx,%r9
   28fb1:	49 c1 e1 04          	shl    $0x4,%r9
   28fb5:	4c 8d 57 01          	lea    0x1(%rdi),%r10
   28fb9:	49 21 da             	and    %rbx,%r10
   28fbc:	49 c1 e2 04          	shl    $0x4,%r10
   28fc0:	48 83 c7 fe          	add    $0xfffffffffffffffe,%rdi
   28fc4:	48 21 df             	and    %rbx,%rdi
   28fc7:	48 c1 e7 04          	shl    $0x4,%rdi
   28fcb:	4c 89 f6             	mov    %r14,%rsi
   28fce:	48 c1 e6 04          	shl    $0x4,%rsi
   28fd2:	66 43 0f 10 6c 05 00 	movupd 0x0(%r13,%r8,1),%xmm5
   28fd9:	66 47 0f 10 4c 15 00 	movupd 0x0(%r13,%r10,1),%xmm9
   28fe0:	66 43 0f 10 7c 0d 00 	movupd 0x0(%r13,%r9,1),%xmm7
   28fe7:	66 45 0f 28 c1       	movapd %xmm9,%xmm8
   28fec:	66 0f 28 f5          	movapd %xmm5,%xmm6
   28ff0:	66 0f 59 f3          	mulpd  %xmm3,%xmm6
   28ff4:	66 41 0f 5c f1       	subpd  %xmm9,%xmm6
   28ff9:	66 44 0f 5e c8       	divpd  %xmm0,%xmm9
   28ffe:	66 44 0f 28 d5       	movapd %xmm5,%xmm10
   29003:	66 44 0f 59 d1       	mulpd  %xmm1,%xmm10
   29008:	66 45 0f 5c ca       	subpd  %xmm10,%xmm9
   2900d:	66 44 0f 58 cf       	addpd  %xmm7,%xmm9
   29012:	66 45 0f 10 54 3d 00 	movupd 0x0(%r13,%rdi,1),%xmm10
   29019:	66 44 0f 28 dd       	movapd %xmm5,%xmm11
   2901e:	66 44 0f 58 dd       	addpd  %xmm5,%xmm11
   29023:	66 45 0f 5c c3       	subpd  %xmm11,%xmm8
   29028:	66 44 0f 58 c7       	addpd  %xmm7,%xmm8
   2902d:	66 0f 59 fb          	mulpd  %xmm3,%xmm7
   29031:	66 0f 5c f7          	subpd  %xmm7,%xmm6
   29035:	66 41 0f 58 f2       	addpd  %xmm10,%xmm6
   2903a:	66 44 0f 5e d2       	divpd  %xmm2,%xmm10
   2903f:	66 45 0f 5c ca       	subpd  %xmm10,%xmm9
   29044:	66 44 0f 59 c1       	mulpd  %xmm1,%xmm8
   29049:	66 0f 5e f2          	divpd  %xmm2,%xmm6
   2904d:	66 41 0f 59 f4       	mulpd  %xmm12,%xmm6
   29052:	66 41 0f 58 f0       	addpd  %xmm8,%xmm6
   29057:	66 41 0f 59 f4       	mulpd  %xmm12,%xmm6
   2905c:	66 41 0f 58 f1       	addpd  %xmm9,%xmm6
   29061:	66 41 0f 59 f4       	mulpd  %xmm12,%xmm6
   29066:	66 0f 58 f5          	addpd  %xmm5,%xmm6
   2906a:	66 0f 28 6c 24 50    	movapd 0x50(%rsp),%xmm5
   29070:	66 0f 59 ee          	mulpd  %xmm6,%xmm5
   29074:	66 0f 58 ec          	addpd  %xmm4,%xmm5
   29078:	66 41 0f 11 6c 35 00 	movupd %xmm5,0x0(%r13,%rsi,1)
   2907f:	49 ff c6             	inc    %r14
   29082:	49 21 de             	and    %rbx,%r14
   29085:	4d 89 73 18          	mov    %r14,0x18(%r11)
   29089:	66 0f 59 e1          	mulpd  %xmm1,%xmm4
   2908d:	66 0f 59 f1          	mulpd  %xmm1,%xmm6
   29091:	66 0f 58 f4          	addpd  %xmm4,%xmm6
   29095:	66 41 0f 11 34 17    	movupd %xmm6,(%r15,%rdx,1)
   2909b:	48 83 c2 10          	add    $0x10,%rdx
   2909f:	49 39 d4             	cmp    %rdx,%r12
   290a2:	0f 85 d8 fe ff ff    	jne    28f80 <<main::Effect<2>>::process_samples+0x850>
