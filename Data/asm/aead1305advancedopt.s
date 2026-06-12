	.file	"4_Advanced_opt.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.type	chacha20_keystream_block_scalar.constprop.0, @function
chacha20_keystream_block_scalar.constprop.0:
.LFB31:
	.cfi_startproc
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	%esi, %eax	# c4, c4
	vmovq	%rdi, %xmm0	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	857760878(%rdx), %edi	#, x13_19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:163: static inline void chacha20_keystream_block_scalar(
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	%ecx, %r10d	# c6, c6
	pushq	%r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	%r8d, %r12d	# c7, c7
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	1634760805(%rsi), %ebp	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:163: static inline void chacha20_keystream_block_scalar(
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	80(%rsp), %r8d	# c12, x12_4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	56(%rsp), %r14d	# c9, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	88(%rsp), %edi	# c13, x13_19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r8d	# x0, x12_4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_19, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	64(%rsp), %r13d	# c10, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%r9d, -8(%rsp)	# c8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_4, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _5, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _20, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x4_8
	movl	%esi, -24(%rsp)	# c4, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%edx, %esi	# c5, x5_23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x4_8, _9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %ebp	# _9, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %esi	# x9, x5_23
	movl	%edx, -20(%rsp)	# c5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r8d	# x0, x12_11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %ecx	#, x5_23, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	2036477234(%r10), %esi	#, x14_34
	xorl	96(%rsp), %esi	# c14, x14_34
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_11, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _12, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_34, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _35, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x4_14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	857760878(%rdx,%rcx), %ebx	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%r10d, -16(%rsp)	# c6, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %r15d	#, x4_14, _15
	movl	%r15d, -28(%rsp)	# _15, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%r10d, %r15d	# c6, x6_38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%r12d, %eax	# c7, c7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r15d	# x10, x6_38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	%eax, -12(%rsp)	# c7, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %edx	#, x6_38, _39
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	2036477234(%rdx,%r10), %r11d	#, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_26, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	leal	1797285236(%r12), %r10d	#, x3
	movl	104(%rsp), %r12d	# c15, x15_49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _27, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_29
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_41, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _42, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r12d	# x3, x15_49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_29, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _30, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r12d, %r15d	#, x15_49, _50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	72(%rsp), %r12d	# c11, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_44, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _50, x11
	xorl	%r12d, %eax	# x11, x7_53
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_53, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _54, x3
	xorl	%r10d, %r15d	# x3, x15_56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_56, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _57, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_62
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_62, _63
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _63, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_65
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_59, _60
	rorx	$20, %ecx, %ecx	#, x5_65, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _66, x0
	xorl	%ebp, %r15d	# x0, x15_68
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_68, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _69, x10
	movl	%r15d, -32(%rsp)	# _69, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _45, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _60, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_74, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _75, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_71, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _15, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_86, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _87, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_89
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_77, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _78, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_98, _99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _99, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_89, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _90, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_101, _102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _102, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_80, _81
	rorx	$24, %edi, %edi	#, x13_92, _93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _81, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _93, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_104, _105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _105, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_95
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_83, _84
	rorx	$25, %eax, %eax	#, x7_95, _96
	rorx	$25, %r15d, %r15d	#, x4_107, _108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _108, x0
	xorl	%ebp, %r8d	# x0, x12_110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_110, _111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _111, x8
	xorl	%r9d, %r15d	# x8, x4_113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_113, _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _114, x0
	xorl	%ebp, %r8d	# x0, x12_116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_116, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _117, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _72, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _84, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _96, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_119, _120
	rorx	$16, %edi, %edi	#, x13_122, _123
	movl	%r15d, -28(%rsp)	# _120, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _123, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_134, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _135, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_125, _126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _126, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_137, _138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _138, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_146, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _147, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_128, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _129, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_149, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _150, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_131, _132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _132, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_140, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _141, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_152, _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _153, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_158, _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _159, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_143, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_155, _156
	rorx	$20, %ecx, %ecx	#, x5_161, _162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _162, x0
	xorl	%ebp, %r15d	# x0, x15_164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_164, _165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _165, x10
	movl	%r15d, -32(%rsp)	# _165, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _144, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _156, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_170, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _171, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_167, _168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _120, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_182, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _183, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_173, _174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _174, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_194, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _195, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_185, _186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _186, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_197, _198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _198, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_176, _177
	rorx	$24, %edi, %edi	#, x13_188, _189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _177, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _189, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_200, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _201, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_179, _180
	rorx	$25, %eax, %eax	#, x7_191, _192
	rorx	$25, %r15d, %r15d	#, x4_203, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _204, x0
	xorl	%ebp, %r8d	# x0, x12_206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_206, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _207, x8
	xorl	%r9d, %r15d	# x8, x4_209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_209, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _210, x0
	xorl	%ebp, %r8d	# x0, x12_212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_212, _213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _213, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _168, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _180, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _192, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_215, _216
	rorx	$16, %edi, %edi	#, x13_218, _219
	movl	%r15d, -28(%rsp)	# _216, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _219, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_230, _231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _231, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_221, _222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _222, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_233, _234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _234, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_242, _243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _243, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_224, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _225, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_245, _246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _246, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_227, _228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _228, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_236, _237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _237, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_248, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _249, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_254, _255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _255, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_239, _240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_251, _252
	rorx	$20, %ecx, %ecx	#, x5_257, _258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _258, x0
	xorl	%ebp, %r15d	# x0, x15_260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_260, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _261, x10
	movl	%r15d, -32(%rsp)	# _261, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _240, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _252, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_266, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _267, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_263, _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _216, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_278, _279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _279, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_269, _270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _270, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_290, _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _291, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_281, _282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _282, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_293, _294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _294, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_272, _273
	rorx	$24, %edi, %edi	#, x13_284, _285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _273, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _285, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_296, _297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _297, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_275, _276
	rorx	$25, %eax, %eax	#, x7_287, _288
	rorx	$25, %r15d, %r15d	#, x4_299, _300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _300, x0
	xorl	%ebp, %r8d	# x0, x12_302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_302, _303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _303, x8
	xorl	%r9d, %r15d	# x8, x4_305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_305, _306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _306, x0
	xorl	%ebp, %r8d	# x0, x12_308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_308, _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _309, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _264, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _276, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _288, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_311, _312
	rorx	$16, %edi, %edi	#, x13_314, _315
	movl	%r15d, -28(%rsp)	# _312, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _315, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_326, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _327, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_317, _318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _318, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_329, _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _330, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_338, _339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _339, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_320, _321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _321, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_341, _342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _342, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_323, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _324, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_332, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _333, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_344, _345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _345, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_350, _351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _351, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_335, _336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_347, _348
	rorx	$20, %ecx, %ecx	#, x5_353, _354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _354, x0
	xorl	%ebp, %r15d	# x0, x15_356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_356, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _357, x10
	movl	%r15d, -32(%rsp)	# _357, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _336, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _348, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_362, _363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _363, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_359, _360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _312, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_374, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _375, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_365, _366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _366, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_386, _387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _387, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_377, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _378, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_389, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _390, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_368, _369
	rorx	$24, %edi, %edi	#, x13_380, _381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _369, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _381, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_392, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _393, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_371, _372
	rorx	$25, %eax, %eax	#, x7_383, _384
	rorx	$25, %r15d, %r15d	#, x4_395, _396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _396, x0
	xorl	%ebp, %r8d	# x0, x12_398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_398, _399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _399, x8
	xorl	%r9d, %r15d	# x8, x4_401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_401, _402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _402, x0
	xorl	%ebp, %r8d	# x0, x12_404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_404, _405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _405, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _360, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _372, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _384, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_407, _408
	rorx	$16, %edi, %edi	#, x13_410, _411
	movl	%r15d, -28(%rsp)	# _408, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _411, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_422, _423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _423, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_413, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _414, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_425, _426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _426, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_434, _435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _435, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_416, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _417, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_437, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _438, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_419, _420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _420, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_428, _429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _429, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_440, _441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _441, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_446, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _447, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_431, _432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_443, _444
	rorx	$20, %ecx, %ecx	#, x5_449, _450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _450, x0
	xorl	%ebp, %r15d	# x0, x15_452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_452, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _453, x10
	movl	%r15d, -32(%rsp)	# _453, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _432, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _444, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_458, _459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _459, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_455, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _408, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_470, _471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _471, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_461, _462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _462, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_482, _483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _483, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_473, _474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _474, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_485, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _486, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_464, _465
	rorx	$24, %edi, %edi	#, x13_476, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _465, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _477, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_488, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _489, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_467, _468
	rorx	$25, %eax, %eax	#, x7_479, _480
	rorx	$25, %r15d, %r15d	#, x4_491, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _492, x0
	xorl	%ebp, %r8d	# x0, x12_494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_494, _495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _495, x8
	xorl	%r9d, %r15d	# x8, x4_497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_497, _498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _498, x0
	xorl	%ebp, %r8d	# x0, x12_500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_500, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _501, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _456, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _468, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _480, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_503, _504
	rorx	$16, %edi, %edi	#, x13_506, _507
	movl	%r15d, -28(%rsp)	# _504, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _507, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_518, _519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _519, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_509, _510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _510, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_521, _522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _522, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_530, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _531, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_512, _513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _513, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_533, _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _534, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_515, _516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _516, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_524, _525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _525, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_536, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _537, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_542, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _543, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_527, _528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_539, _540
	rorx	$20, %ecx, %ecx	#, x5_545, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _546, x0
	xorl	%ebp, %r15d	# x0, x15_548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_548, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _549, x10
	movl	%r15d, -32(%rsp)	# _549, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _528, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _540, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_554, _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _555, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_551, _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _504, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_566, _567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _567, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_557, _558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _558, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_578, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _579, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_569, _570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _570, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_581, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _582, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_560, _561
	rorx	$24, %edi, %edi	#, x13_572, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _561, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _573, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_584, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _585, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_563, _564
	rorx	$25, %eax, %eax	#, x7_575, _576
	rorx	$25, %r15d, %r15d	#, x4_587, _588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _588, x0
	xorl	%ebp, %r8d	# x0, x12_590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_590, _591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _591, x8
	xorl	%r9d, %r15d	# x8, x4_593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_593, _594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _594, x0
	xorl	%ebp, %r8d	# x0, x12_596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_596, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _597, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _552, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _564, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _576, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_599, _600
	rorx	$16, %edi, %edi	#, x13_602, _603
	movl	%r15d, -28(%rsp)	# _600, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _603, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_614, _615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _615, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_605, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _606, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_617, _618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _618, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_626, _627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _627, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_608, _609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _609, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_629, _630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _630, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_611, _612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _612, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_620, _621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _621, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_632, _633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _633, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_638, _639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _639, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_623, _624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_635, _636
	rorx	$20, %ecx, %ecx	#, x5_641, _642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _642, x0
	xorl	%ebp, %r15d	# x0, x15_644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_644, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _645, x10
	movl	%r15d, -32(%rsp)	# _645, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _624, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _636, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_650, _651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _651, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_647, _648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _600, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_662, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _663, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_653, _654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _654, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_674, _675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _675, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_665, _666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _666, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_677, _678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _678, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_656, _657
	rorx	$24, %edi, %edi	#, x13_668, _669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _657, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _669, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_680, _681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _681, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_659, _660
	rorx	$25, %eax, %eax	#, x7_671, _672
	rorx	$25, %r15d, %r15d	#, x4_683, _684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _684, x0
	xorl	%ebp, %r8d	# x0, x12_686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_686, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _687, x8
	xorl	%r9d, %r15d	# x8, x4_689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_689, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _690, x0
	xorl	%ebp, %r8d	# x0, x12_692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_692, _693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _693, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _648, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _660, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _672, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_695, _696
	rorx	$16, %edi, %edi	#, x13_698, _699
	movl	%r15d, -28(%rsp)	# _696, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _699, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_710, _711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _711, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_701, _702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _702, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_713, _714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _714, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_722, _723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _723, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_704, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _705, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_725, _726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _726, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_707, _708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _708, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_716, _717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _717, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_728, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _729, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_734, _735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _735, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_719, _720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_731, _732
	rorx	$20, %ecx, %ecx	#, x5_737, _738
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _738, x0
	xorl	%ebp, %r15d	# x0, x15_740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_740, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _741, x10
	movl	%r15d, -32(%rsp)	# _741, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _720, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _732, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_746, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _747, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_743, _744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _696, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_758, _759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _759, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_749, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _750, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_770, _771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _771, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_761, _762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _762, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_773, _774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _774, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_752, _753
	rorx	$24, %edi, %edi	#, x13_764, _765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _753, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _765, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_776, _777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _777, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_755, _756
	rorx	$25, %eax, %eax	#, x7_767, _768
	rorx	$25, %r15d, %r15d	#, x4_779, _780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _780, x0
	xorl	%ebp, %r8d	# x0, x12_782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_782, _783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _783, x8
	xorl	%r9d, %r15d	# x8, x4_785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_785, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _786, x0
	xorl	%ebp, %r8d	# x0, x12_788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_788, _789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _789, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _744, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _756, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _768, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_791, _792
	rorx	$16, %edi, %edi	#, x13_794, _795
	movl	%r15d, -28(%rsp)	# _792, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _795, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_806, _807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _807, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_797, _798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _798, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_809, _810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _810, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_818, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _819, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_800, _801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _801, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_821, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _822, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_803, _804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _804, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_812, _813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _813, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_824, _825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _825, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_830, _831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _831, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_815, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_827, _828
	rorx	$20, %ecx, %ecx	#, x5_833, _834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _834, x0
	xorl	%ebp, %r15d	# x0, x15_836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_836, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _837, x10
	movl	%r15d, -32(%rsp)	# _837, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _816, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-28(%rsp), %r15d	# %sfp, _792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _828, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_842, _843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _843, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_839, _840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _792, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_854, _855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _855, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_845, _846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _846, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_866, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _867, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_857, _858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _858, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_869, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _870, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_848, _849
	rorx	$24, %edi, %edi	#, x13_860, _861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _849, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _861, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_872, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _873, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_851, _852
	rorx	$25, %eax, %eax	#, x7_863, _864
	rorx	$25, %r15d, %r15d	#, x4_875, _876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _876, x0
	xorl	%ebp, %r8d	# x0, x12_878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_878, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _879, x8
	xorl	%r9d, %r15d	# x8, x4_881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_881, _882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %ebp	# _882, x0
	xorl	%ebp, %r8d	# x0, x12_884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_884, _885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r9d	# _885, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _840, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _852, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x8, x4_887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _864, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_887, _888
	rorx	$16, %edi, %edi	#, x13_890, _891
	movl	%r15d, -4(%rsp)	# _888, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _891, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %r15d	# %sfp, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_902, _903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _903, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_893, _894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _894, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_905, _906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _906, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_914, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _915, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_896, _897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _897, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x14_908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_917, _918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r10d	# _918, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_899, _900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _900, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_908, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _909, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_920, _921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r12d	# _921, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edx	# x10, x6_911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_926, _927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _927, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %eax	# x11, x7_923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_911, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x5_929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_923, _924
	rorx	$20, %ecx, %ecx	#, x5_929, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebp	# _930, x0
	movl	%ecx, -32(%rsp)	# _930, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:202:     store32_le(out +  0, x0  + c0);
	vmovq	%xmm0, %rcx	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebp, %r15d	# x0, x15_932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_932, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _933, x10
	movl	%r15d, -28(%rsp)	# _933, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _912, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-4(%rsp), %r15d	# %sfp, _888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _924, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:202:     store32_le(out +  0, x0  + c0);
	addl	$1634760805, %ebp	#, tmp1403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x12_938, _939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _939, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:202:     store32_le(out +  0, x0  + c0);
	movl	%ebp, (%rcx)	# tmp1403, MEM <unsigned int> [(char * {ref-all})out_974(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _888, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_950, _951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _951, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_941, _942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _942, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x14_962, _963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _963, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %eax, %eax	#, x7_953, _954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r11d	# _954, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, _888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x12_944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:203:     store32_le(out +  4, x1  + c1);
	addl	$857760878, %ebx	#, tmp1404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r15d, %r15d	#, x4_965, _966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r10d	# _966, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:203:     store32_le(out +  4, x1  + c1);
	movl	%ebx, 4(%rcx)	# tmp1404, MEM <unsigned int> [(char * {ref-all})out_974(D) + 4B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_944, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x3, x14_968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:204:     store32_le(out +  8, x2  + c2);
	addl	$2036477234, %r11d	#, tmp1405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:205:     store32_le(out + 12, x3  + c3);
	addl	$1797285236, %r10d	#, tmp1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _945, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x14_968, _969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _969, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:204:     store32_le(out +  8, x2  + c2);
	movl	%r11d, 8(%rcx)	# tmp1405, MEM <unsigned int> [(char * {ref-all})out_974(D) + 8B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x11, x6_947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r15d	# x9, x4_971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:205:     store32_le(out + 12, x3  + c3);
	movl	%r10d, 12(%rcx)	# tmp1406, MEM <unsigned int> [(char * {ref-all})out_974(D) + 12B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_956, _957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _957, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r15d, %r15d	#, x4_971, _972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:207:     store32_le(out + 16, x4  + c4);
	addl	-24(%rsp), %r15d	# %sfp, tmp1409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_947, _948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:209:     store32_le(out + 24, x6  + c6);
	addl	-16(%rsp), %edx	# %sfp, tmp1415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:207:     store32_le(out + 16, x4  + c4);
	movl	%r15d, 16(%rcx)	# tmp1409, MEM <unsigned int> [(char * {ref-all})out_974(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	movl	-32(%rsp), %ecx	# %sfp, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:208:     store32_le(out + 20, x5  + c5);
	vmovq	%xmm0, %r11	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:209:     store32_le(out + 24, x6  + c6);
	movl	%edx, 24(%r11)	# tmp1415, MEM <unsigned int> [(char * {ref-all})out_974(D) + 24B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_935, _936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:208:     store32_le(out + 20, x5  + c5);
	addl	-20(%rsp), %ecx	# %sfp, tmp1412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:200:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x8, x7_959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:213:     store32_le(out + 36, x9  + c9);
	addl	56(%rsp), %r14d	# c9, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %eax, %eax	#, x7_959, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:210:     store32_le(out + 28, x7  + c7);
	addl	-12(%rsp), %eax	# %sfp, tmp1418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:214:     store32_le(out + 40, x10 + c10);
	addl	64(%rsp), %r13d	# c10, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:213:     store32_le(out + 36, x9  + c9);
	movl	%r14d, 36(%r11)	# x9, MEM <unsigned int> [(char * {ref-all})out_974(D) + 36B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:215:     store32_le(out + 44, x11 + c11);
	addl	72(%rsp), %r12d	# c11, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:212:     store32_le(out + 32, x8  + c8);
	addl	-8(%rsp), %r9d	# %sfp, tmp1419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:210:     store32_le(out + 28, x7  + c7);
	movl	%eax, 28(%r11)	# tmp1418, MEM <unsigned int> [(char * {ref-all})out_974(D) + 28B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:217:     store32_le(out + 48, x12 + c12);
	addl	80(%rsp), %r8d	# c12, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:220:     store32_le(out + 60, x15 + c15);
	movl	-28(%rsp), %eax	# %sfp, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:214:     store32_le(out + 40, x10 + c10);
	movl	%r13d, 40(%r11)	# x10, MEM <unsigned int> [(char * {ref-all})out_974(D) + 40B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:218:     store32_le(out + 52, x13 + c13);
	addl	88(%rsp), %edi	# c13, _957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:219:     store32_le(out + 56, x14 + c14);
	addl	96(%rsp), %esi	# c14, _969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:215:     store32_le(out + 44, x11 + c11);
	movl	%r12d, 44(%r11)	# x11, MEM <unsigned int> [(char * {ref-all})out_974(D) + 44B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:220:     store32_le(out + 60, x15 + c15);
	addl	104(%rsp), %eax	# c15, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:208:     store32_le(out + 20, x5  + c5);
	movl	%ecx, 20(%r11)	# tmp1412, MEM <unsigned int> [(char * {ref-all})out_974(D) + 20B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:212:     store32_le(out + 32, x8  + c8);
	movl	%r9d, 32(%r11)	# tmp1419, MEM <unsigned int> [(char * {ref-all})out_974(D) + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:217:     store32_le(out + 48, x12 + c12);
	movl	%r8d, 48(%r11)	# _945, MEM <unsigned int> [(char * {ref-all})out_974(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:218:     store32_le(out + 52, x13 + c13);
	movl	%edi, 52(%r11)	# _957, MEM <unsigned int> [(char * {ref-all})out_974(D) + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:219:     store32_le(out + 56, x14 + c14);
	movl	%esi, 56(%r11)	# _969, MEM <unsigned int> [(char * {ref-all})out_974(D) + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:220:     store32_le(out + 60, x15 + c15);
	movl	%eax, 60(%r11)	# tmp1426, MEM <unsigned int> [(char * {ref-all})out_974(D) + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:221: }
	popq	%rbx	#
	.cfi_def_cfa_offset 48
	popq	%rbp	#
	.cfi_def_cfa_offset 40
	popq	%r12	#
	.cfi_def_cfa_offset 32
	popq	%r13	#
	.cfi_def_cfa_offset 24
	popq	%r14	#
	.cfi_def_cfa_offset 16
	popq	%r15	#
	.cfi_def_cfa_offset 8
	ret	
	.cfi_endproc
.LFE31:
	.size	chacha20_keystream_block_scalar.constprop.0, .-chacha20_keystream_block_scalar.constprop.0
	.p2align 4
	.globl	chacha20_poly1305_aead_adv_opt
	.type	chacha20_poly1305_aead_adv_opt, @function
chacha20_poly1305_aead_adv_opt:
.LFB30:
	.cfi_startproc
	endbr64	
	leaq	8(%rsp), %r10	#,
	.cfi_def_cfa 10, 0
	andq	$-64, %rsp	#,
	pushq	-8(%r10)	#
	pushq	%rbp	#
	movq	%rsp, %rbp	#,
	.cfi_escape 0x10,0x6,0x2,0x76,0
	pushq	%r15	#
	pushq	%r14	#
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	movq	%rdi, %r14	# plaintext, plaintext
	pushq	%r13	#
	pushq	%r12	#
	pushq	%r10	#
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	pushq	%rbx	#
	subq	$2752, %rsp	#,
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:264: void chacha20_poly1305_aead_adv_opt(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad,  const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	(%r10), %rax	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	movl	4(%rsi), %ebx	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 4B], _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:264: void chacha20_poly1305_aead_adv_opt(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad,  const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%rcx, -984(%rbp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	movl	8(%rsi), %r11d	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 8B], _27
	movl	12(%rsi), %r10d	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 12B], _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:264: void chacha20_poly1305_aead_adv_opt(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad,  const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%r8, -976(%rbp)	# aad_len, %sfp
	movq	%rax, -160(%rbp)	# out, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	movl	(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_24(D)], _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:264: void chacha20_poly1305_aead_adv_opt(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad,  const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%r9, -936(%rbp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	andq	$-64, %r9	#, niters_vector_mult_vf.35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	movl	%eax, -148(%rbp)	# _25, %sfp
	movl	%ebx, -908(%rbp)	# _26, %sfp
	movl	%r11d, -912(%rbp)	# _27, %sfp
	movl	%r10d, -916(%rbp)	# _28, %sfp
	movl	16(%rsi), %edi	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 16B], _29
	movl	20(%rsi), %r8d	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 20B], _30
	movl	28(%rsi), %ecx	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 28B], _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	movq	%r9, -944(%rbp)	# niters_vector_mult_vf.35, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	movl	(%rdx), %r12d	# MEM <unsigned int> [(char * {ref-all})nonce_33(D)], _34
	movl	4(%rdx), %r13d	# MEM <unsigned int> [(char * {ref-all})nonce_33(D) + 4B], _35
	movl	%edi, -152(%rbp)	# _29, %sfp
	movl	8(%rdx), %eax	# MEM <unsigned int> [(char * {ref-all})nonce_33(D) + 8B], _36
	movl	24(%rsi), %edi	# MEM <unsigned int> [(char * {ref-all})key_24(D) + 24B], _31
	movl	%r8d, -164(%rbp)	# _30, %sfp
	movl	%ecx, -172(%rbp)	# _32, %sfp
	movl	%edi, -168(%rbp)	# _31, %sfp
	movl	%r12d, -920(%rbp)	# _34, %sfp
	movl	%r13d, -924(%rbp)	# _35, %sfp
	movl	%eax, -176(%rbp)	# _36, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	je	.L5	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	857760878(%rbx), %edi	#, x1
	movl	%r12d, %eax	# _34, x13_112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%ebx, %edx	# _26, x5_115
	movq	%r9, %r15	# niters_vector_mult_vf.35, niters_vector_mult_vf.35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edi, %eax	# x1, x13_112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x13_112, _113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r8,%rax), %ecx	#, x9
	xorl	%ecx, %edx	# x9, x5_115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x5_115, _116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %edi	# _116, x1
	xorl	%edi, %eax	# x1, x13_118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x13_118, _119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rcx,%rax), %r9d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, %ecx	# _35, x14_124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %edx	# x9, x5_121
	movl	%r9d, -884(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-168(%rbp), %r9d	# %sfp, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %esi	#, x5_121, _122
	movl	%esi, -948(%rbp)	# _122, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	2036477234(%r11), %esi	#, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r11d, %edx	# _27, x6_127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%esi, %ecx	# x2, x14_124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_124, _125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r9,%rcx), %r8d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	1797285236(%r10), %r9d	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r8d, %edx	# x10, x6_127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_127, _128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %esi	# _128, x2
	xorl	%esi, %ecx	# x2, x14_130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_130, _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r8d	# _131, x10
	movl	%ecx, -888(%rbp)	# _131, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-176(%rbp), %ecx	# %sfp, x15_136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r8d, %edx	# x10, x6_133
	movl	%r8d, -892(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_133, _134
	movl	%edx, -928(%rbp)	# _134, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-172(%rbp), %edx	# %sfp, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %ecx	# x3, x15_136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x15_136, _137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdx,%rcx), %r8d	#, x11
	movl	%r10d, %edx	# _28, x7_139
	xorl	%r8d, %edx	# x11, x7_139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x7_139, _140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r9d	# _140, x3
	xorl	%r9d, %ecx	# x3, x15_142
	movl	%r9d, -964(%rbp)	# x3, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x15_142, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r8d	# _143, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	movl	%ecx, -968(%rbp)	# _143, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r8d, %edx	# x11, x7_145
	movl	%r8d, -896(%rbp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %r8d	#, x7_145, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %esi	# _146, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-928(%rbp), %edx	# %sfp, _134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r8d, -900(%rbp)	# _146, %sfp
	xorl	%esi, %eax	# x2, x13_172
	movl	%esi, -904(%rbp)	# x2, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-148(%rbp), %esi	# %sfp, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x13_172, _173
	movl	%eax, -956(%rbp)	# _173, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %edi	# _134, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	1634760805(%rsi), %eax	#, _3284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%edi, -952(%rbp)	# x1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%eax, -960(%rbp)	# _3284, %sfp
	leaq	-1(%r15), %rax	#, _1459
	cmpq	$447, %rax	#, _1459
	jbe	.L6	#,
	movq	%rax, %r15	# _1459, _1328
	shrq	$6, %r15	#, _1328
	movq	%r15, %r8	# _1328, _1328
	leaq	1(%r15), %rdi	#, niters.59
	cmpq	$959, %rax	#, _1459
	jbe	.L36	#,
	vpbroadcastd	%esi, %zmm6	# _25, _6127
	vpbroadcastd	%ecx, %zmm3	# _143, _6147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	movl	$1797285236, %esi	#, tmp6392
	movq	%rdi, %rcx	# niters.59, bnd.60_6120
	vmovdqa32	%zmm6, -624(%rbp)	# _6127, %sfp
	shrq	$4, %rcx	#, bnd.60_6120
	movq	%r14, %rax	# plaintext, ivtmp.3295
	vpbroadcastd	-152(%rbp), %zmm6	# %sfp, _6128
	vpbroadcastd	-884(%rbp), %zmm7	# %sfp, _6167
	salq	$10, %rcx	#, _5895
	vmovdqa32	%zmm3, -1264(%rbp)	# _6147, %sfp
	vpbroadcastd	%r9d, %zmm3	# x3, _6169
	vmovdqa32	%zmm6, -688(%rbp)	# _6128, %sfp
	addq	%r14, %rcx	# plaintext, _5893
	vpbroadcastd	-960(%rbp), %zmm6	# %sfp, _6131
	vmovdqa32	%zmm7, -1328(%rbp)	# _6167, %sfp
	vpbroadcastd	-956(%rbp), %zmm7	# %sfp, _6191
	vmovdqa32	%zmm6, -1072(%rbp)	# _6131, %sfp
	vpbroadcastd	-948(%rbp), %zmm6	# %sfp, _6143
	vmovdqa32	%zmm3, -1456(%rbp)	# _6169, %sfp
	vpbroadcastd	-900(%rbp), %zmm3	# %sfp, _6195
	vmovdqa32	%zmm6, -1136(%rbp)	# _6143, %sfp
	vpbroadcastd	-892(%rbp), %zmm6	# %sfp, _6146
	vmovdqa32	%zmm7, -1520(%rbp)	# _6191, %sfp
	vpbroadcastd	-952(%rbp), %zmm7	# %sfp, _6206
	vmovdqa32	%zmm6, -1200(%rbp)	# _6146, %sfp
	vpbroadcastd	-888(%rbp), %zmm6	# %sfp, _6168
	vmovdqa32	%zmm3, -1648(%rbp)	# _6195, %sfp
	vpbroadcastd	-896(%rbp), %zmm3	# %sfp, _6213
	vmovdqa32	%zmm6, -1392(%rbp)	# _6168, %sfp
	vpbroadcastd	-904(%rbp), %zmm6	# %sfp, _6194
	vmovdqa32	%zmm7, -1712(%rbp)	# _6206, %sfp
	vpbroadcastd	%ebx, %zmm7	# _26, _7753
	vmovdqa32	%zmm6, -1584(%rbp)	# _6194, %sfp
	vpbroadcastd	%edx, %zmm6	# _134, _6212
	vmovdqa32	%zmm6, -1776(%rbp)	# _6212, %sfp
	vpbroadcastd	%r11d, %zmm6	# _27, _7770
	vmovdqa32	%zmm7, -1904(%rbp)	# _7753, %sfp
	vpbroadcastd	-164(%rbp), %zmm7	# %sfp, _7818
	vmovdqa32	%zmm6, -1968(%rbp)	# _7770, %sfp
	vpbroadcastd	-168(%rbp), %zmm6	# %sfp, _7824
	vmovdqa32	%zmm3, -1840(%rbp)	# _6213, %sfp
	vpbroadcastd	%r10d, %zmm3	# _28, _7785
	vmovdqa32	%zmm3, -2032(%rbp)	# _7785, %sfp
	vmovdqa32	%zmm7, -2096(%rbp)	# _7818, %sfp
	vpbroadcastd	%r12d, %zmm7	# _34, _7841
	vmovdqa32	%zmm6, -2160(%rbp)	# _7824, %sfp
	vpbroadcastd	%r13d, %zmm6	# _35, _7847
	vpbroadcastd	-172(%rbp), %zmm3	# %sfp, _7828
	movq	-160(%rbp), %rdx	# %sfp, ivtmp.3298
	vmovdqa32	%zmm7, -2288(%rbp)	# _7841, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa64	.LC0(%rip), %zmm7	#, vect_vec_iv_.1651
	vmovdqa32	.LC2(%rip), %zmm25	#, tmp8311
	vmovdqa32	%zmm3, -2224(%rbp)	# _7828, %sfp
	vpbroadcastd	-176(%rbp), %zmm3	# %sfp, _7851
	vmovdqa32	.LC3(%rip), %zmm24	#, tmp8312
	vmovdqa32	%zmm6, -2352(%rbp)	# _7847, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpbroadcastd	%esi, %zmm6	# tmp6392, tmp6391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	movl	$857760878, %esi	#, tmp6418
	vmovdqa32	.LC6(%rip), %zmm30	#, tmp8313
	vmovdqa32	%zmm3, -2416(%rbp)	# _7851, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	.LC1(%rip), %zmm3	#, vect_vec_iv_.64
	vmovdqa32	.LC7(%rip), %zmm29	#, tmp8314
	vmovdqa64	%zmm7, -752(%rbp)	# vect_vec_iv_.1651, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpbroadcastd	%esi, %zmm7	# tmp6418, tmp6417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	movl	$2036477234, %esi	#, tmp6458
	vmovdqa32	.LC9(%rip), %zmm28	#, tmp8315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	%zmm3, -240(%rbp)	# vect_vec_iv_.64, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpbroadcastd	%esi, %zmm3	# tmp6458, tmp6457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	movl	$1634760805, %esi	#, tmp6512
	vmovdqa32	.LC10(%rip), %zmm27	#, tmp8316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vmovdqa32	%zmm6, -2480(%rbp)	# tmp6391, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpbroadcastd	%esi, %zmm6	# tmp6512, tmp6511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	movl	$16, %esi	#, tmp6547
	vmovdqa32	.LC11(%rip), %zmm26	#, tmp8317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vmovdqa32	%zmm7, -2544(%rbp)	# tmp6417, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vpbroadcastd	%esi, %zmm7	# tmp6547, tmp6546
	movl	$1024, %esi	#, tmp6550
	vmovdqa32	.LC12(%rip), %zmm31	#, tmp8318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vmovdqa32	%zmm3, -2608(%rbp)	# tmp6457, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vpbroadcastq	%rsi, %zmm3	# tmp6550, tmp6549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovdqa32	%zmm6, -2672(%rbp)	# tmp6511, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vmovdqa32	%zmm7, -2736(%rbp)	# tmp6546, %sfp
	vmovdqa64	%zmm3, -2800(%rbp)	# tmp6549, %sfp
	.p2align 4
	.p2align 3
.L8:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	-1072(%rbp), %zmm3	# %sfp, _6131
	addq	$1024, %rax	#, ivtmp.3295
	vmovdqa32	-240(%rbp), %zmm21	# %sfp, vect_vec_iv_.64
	addq	$1024, %rdx	#, ivtmp.3298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	-1712(%rbp), %zmm2	# %sfp, _6206
	vmovdqu32	-640(%rax), %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 384B], _7668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm21, %zmm1	# _6131, vect_vec_iv_.64, vect_x12_100.65
	vprold	$16, %zmm1, %zmm1	#, vect_x12_100.65, vect_patt_4221.68
	vpermt2d	-576(%rax), %zmm25, %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 448B], tmp8311, _7668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-688(%rbp), %zmm1, %zmm0	# %sfp, vect_patt_4221.68, vect_x8_102.69
	vpxord	-624(%rbp), %zmm0, %zmm16	# %sfp, vect_x8_102.69, vect_x4_103.70
	vprold	$12, %zmm16, %zmm16	#, vect_x4_103.70, vect_patt_4218.73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm3, %zmm16, %zmm13	# _6131, vect_patt_4218.73, vect_x0_105.74
	vpxord	%zmm13, %zmm1, %zmm1	# vect_x0_105.74, vect_patt_4221.68, vect_x12_106.86
	vprold	$8, %zmm1, %zmm1	#, vect_x12_106.86, vect_patt_4215.89
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm1, %zmm10	# _6206, vect_patt_4215.89, vect_x12_160.127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm0, %zmm0	# vect_patt_4215.89, vect_x8_102.69, vect_x8_108.90
	vprold	$16, %zmm10, %zmm10	#, vect_x12_160.127, vect_patt_4197.130
	vpxord	%zmm0, %zmm16, %zmm16	# vect_x8_108.90, vect_patt_4218.73, vect_x4_109.91
	vprold	$7, %zmm16, %zmm16	#, vect_x4_109.91, vect_patt_4212.94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-1840(%rbp), %zmm10, %zmm3	# %sfp, vect_patt_4197.130, vect_x11_162.131
	vpxord	-1776(%rbp), %zmm3, %zmm14	# %sfp, vect_x11_162.131, vect_x6_163.132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-1456(%rbp), %zmm16, %zmm5	# %sfp, vect_patt_4212.94, vect_x3_183.95
	vprold	$12, %zmm14, %zmm14	#, vect_x6_163.132, vect_patt_4194.135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm2, %zmm14, %zmm7	# _6206, vect_patt_4194.135, vect_x1_165.136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	-1520(%rbp), %zmm2	# %sfp, _6191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm10, %zmm10	# vect_x1_165.136, vect_patt_4197.130, vect_x12_166.137
	vprold	$8, %zmm10, %zmm10	#, vect_x12_166.137, vect_patt_4191.140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm2, %zmm0, %zmm15	# _6191, vect_x8_108.90, vect_x8_174.116
	vpxord	-1648(%rbp), %zmm15, %zmm1	# %sfp, vect_x8_174.116, vect_x7_175.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	-1392(%rbp), %zmm5, %zmm0	# %sfp, vect_x3_183.95, vect_x14_184.96
	vprold	$12, %zmm1, %zmm1	#, vect_x7_175.117, vect_patt_4185.120
	vprold	$16, %zmm0, %zmm0	#, vect_x14_184.96, vect_patt_4176.99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-1584(%rbp), %zmm1, %zmm4	# %sfp, vect_patt_4185.120, vect_x2_177.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_4191.140, vect_x11_162.131, vect_x11_168.181
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_168.181, vect_patt_4194.135, vect_x6_169.182
	vprold	$7, %zmm14, %zmm14	#, vect_x6_169.182, vect_patt_4188.185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm4, %zmm17	# vect_patt_4188.185, vect_x2_177.121, vect_x2_219.186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm4, %zmm4	# _6191, vect_x2_177.121, vect_x13_178.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-1328(%rbp), %zmm0, %zmm2	# %sfp, vect_patt_4176.99, vect_x9_186.100
	vprold	$8, %zmm4, %zmm4	#, vect_x13_178.122, vect_patt_4182.125
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_186.100, vect_patt_4212.94, vect_x4_187.101
	vprold	$12, %zmm16, %zmm16	#, vect_x4_187.101, vect_patt_4173.104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm15	# vect_patt_4182.125, vect_x8_174.116, vect_x8_180.126
	vpxord	%zmm15, %zmm1, %zmm1	# vect_x8_180.126, vect_patt_4185.120, vect_x7_181.202
	vprold	$7, %zmm1, %zmm1	#, vect_x7_181.202, vect_patt_4179.205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm5, %zmm5	# vect_patt_4173.104, vect_x3_183.95, vect_x3_189.105
	vpxord	%zmm5, %zmm0, %zmm0	# vect_x3_189.105, vect_patt_4176.99, vect_x14_190.106
	vprold	$8, %zmm0, %zmm0	#, vect_x14_190.106, vect_patt_4170.109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm5, %zmm6	# vect_patt_4179.205, vect_x3_189.105, vect_x3_231.206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm2, %zmm2	# vect_patt_4170.109, vect_x9_186.100, vect_x9_192.110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm17, %zmm0, %zmm5	# vect_x2_219.186, vect_patt_4170.109, vect_x14_220.187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	-1136(%rbp), %zmm0	# %sfp, _6143
	vprold	$16, %zmm5, %zmm5	#, vect_x14_220.187, vect_patt_4140.190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_192.110, vect_patt_4173.104, vect_x4_193.111
	vprold	$7, %zmm16, %zmm16	#, vect_x4_193.111, vect_patt_4167.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# _6143, vect_x0_105.74, vect_x0_147.75
	vpxord	-1264(%rbp), %zmm13, %zmm9	# %sfp, vect_x0_147.75, vect_x15_148.76
	vprold	$16, %zmm9, %zmm9	#, vect_x15_148.76, vect_patt_4209.79
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	-1200(%rbp), %zmm9, %zmm8	# %sfp, vect_patt_4209.79, vect_x10_150.80
	vpxord	%zmm0, %zmm8, %zmm0	# _6143, vect_x10_150.80, vect_x5_151.81
	vprold	$12, %zmm0, %zmm0	#, vect_x5_151.81, vect_patt_4206.84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_4206.84, vect_x0_147.75, vect_x0_153.85
	vpxord	%zmm13, %zmm9, %zmm9	# vect_x0_153.85, vect_patt_4209.79, vect_x15_154.151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_4167.114, vect_x0_153.85, vect_x0_195.115
	vprold	$8, %zmm9, %zmm9	#, vect_x15_154.151, vect_patt_4203.154
	vpxord	%zmm10, %zmm13, %zmm10	# vect_patt_4191.140, vect_x0_195.115, vect_x12_196.141
	vprold	$16, %zmm10, %zmm10	#, vect_x12_196.141, vect_patt_4164.144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm9, %zmm8, %zmm8	# vect_patt_4203.154, vect_x10_150.80, vect_x10_156.155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm9, %zmm11	# vect_x3_231.206, vect_patt_4203.154, vect_x15_232.207
	vprold	$16, %zmm11, %zmm11	#, vect_x15_232.207, vect_patt_4128.210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm8, %zmm0, %zmm0	# vect_x10_156.155, vect_patt_4206.84, vect_x5_157.156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm8, %zmm12	# vect_patt_4140.190, vect_x10_156.155, vect_x10_222.191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_4164.144, vect_x8_180.126, vect_x8_198.145
	vprold	$7, %zmm0, %zmm0	#, vect_x5_157.156, vect_patt_4200.159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm12, %zmm14, %zmm14	# vect_x10_222.191, vect_patt_4188.185, vect_x6_223.192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm15, %zmm16, %zmm16	# vect_x8_198.145, vect_patt_4167.114, vect_x4_199.146
	vprold	$12, %zmm14, %zmm14	#, vect_x6_223.192, vect_patt_4137.195
	vprold	$12, %zmm16, %zmm16	#, vect_x4_199.146, vect_patt_4161.149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_4128.210, vect_x11_168.181, vect_x11_234.211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_4200.159, vect_x1_165.136, vect_x1_207.160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_234.211, vect_patt_4179.205, vect_x7_235.212
	vprold	$12, %zmm1, %zmm1	#, vect_x7_235.212, vect_patt_4125.215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_207.160, vect_patt_4182.125, vect_x13_208.161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm17	# vect_patt_4137.195, vect_x2_219.186, vect_x2_225.196
	vprold	$16, %zmm4, %zmm4	#, vect_x13_208.161, vect_patt_4152.164
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_225.196, vect_patt_4140.190, vect_x14_226.197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_4161.149, vect_x0_195.115, vect_x0_201.150
	vprold	$8, %zmm5, %zmm5	#, vect_x14_226.197, vect_patt_4134.200
	vpxord	%zmm13, %zmm10, %zmm10	# vect_x0_201.150, vect_patt_4164.144, vect_x12_202.231
	vprold	$8, %zmm10, %zmm10	#, vect_x12_202.231, vect_patt_4158.234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_4125.215, vect_x3_231.206, vect_x3_237.216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_4152.164, vect_x9_192.110, vect_x9_210.165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm11, %zmm11	# vect_x3_237.216, vect_patt_4128.210, vect_x15_238.217
	vprold	$8, %zmm11, %zmm11	#, vect_x15_238.217, vect_patt_4122.220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_210.165, vect_patt_4200.159, vect_x5_211.166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm12, %zmm12	# vect_patt_4134.200, vect_x10_222.191, vect_x10_228.201
	vprold	$12, %zmm0, %zmm0	#, vect_x5_211.166, vect_patt_4149.169
	vpxord	%zmm12, %zmm14, %zmm14	# vect_x10_228.201, vect_patt_4137.195, vect_x6_229.282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_4158.234, vect_x8_198.145, vect_x8_204.235
	vprold	$7, %zmm14, %zmm14	#, vect_x6_229.282, vect_patt_4131.285
	vpxord	%zmm15, %zmm16, %zmm16	# vect_x8_204.235, vect_patt_4161.149, vect_x4_205.236
	vprold	$7, %zmm16, %zmm16	#, vect_x4_205.236, vect_patt_4155.239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_4122.220, vect_x11_234.211, vect_x11_240.261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm8	# vect_patt_4149.169, vect_x1_207.160, vect_x1_213.170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_240.261, vect_patt_4125.215, vect_x7_241.262
	vprold	$7, %zmm1, %zmm1	#, vect_x7_241.262, vect_patt_4119.265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm8, %zmm4, %zmm4	# vect_x1_213.170, vect_patt_4152.164, vect_x13_214.171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm8, %zmm7	# vect_patt_4131.285, vect_x1_213.170, vect_x1_255.286
	vprold	$8, %zmm4, %zmm8	#, vect_x13_214.171, vect_patt_4146.174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_4155.239, vect_x3_237.216, vect_x3_279.240
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_279.240, vect_patt_4134.200, vect_x14_280.241
	vprold	$16, %zmm5, %zmm5	#, vect_x14_280.241, vect_patt_4080.244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_4119.265, vect_x2_225.196, vect_x2_267.266
	vpxord	%zmm9, %zmm8, %zmm4	# vect_x2_267.266, vect_patt_4146.174, vect_x13_268.267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm2, %zmm2	# vect_patt_4146.174, vect_x9_210.165, vect_x9_216.175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm10, %zmm8	# vect_x1_255.286, vect_patt_4158.234, vect_x12_256.287
	vprold	$16, %zmm4, %zmm4	#, vect_x13_268.267, vect_patt_4092.270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_216.175, vect_patt_4149.169, vect_x5_217.176
	vprold	$16, %zmm8, %zmm8	#, vect_x12_256.287, vect_patt_4104.290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_4080.244, vect_x9_216.175, vect_x9_282.245
	vprold	$7, %zmm0, %zmm0	#, vect_x5_217.176, vect_patt_4143.179
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_282.245, vect_patt_4155.239, vect_x4_283.246
	vprold	$12, %zmm16, %zmm16	#, vect_x4_283.246, vect_patt_4077.249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm10	# vect_patt_4092.270, vect_x8_204.235, vect_x8_270.271
	vpxord	%zmm10, %zmm1, %zmm1	# vect_x8_270.271, vect_patt_4119.265, vect_x7_271.272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm3, %zmm3	# vect_patt_4104.290, vect_x11_240.261, vect_x11_258.291
	vprold	$12, %zmm1, %zmm1	#, vect_x7_271.272, vect_patt_4089.275
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_258.291, vect_patt_4131.285, vect_x6_259.292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_4143.179, vect_x0_201.150, vect_x0_243.180
	vprold	$12, %zmm14, %zmm14	#, vect_x6_259.292, vect_patt_4101.295
	vpxord	%zmm11, %zmm13, %zmm11	# vect_patt_4122.220, vect_x0_243.180, vect_x15_244.221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm15	# vect_patt_4077.249, vect_x3_279.240, vect_x3_285.250
	vprold	$16, %zmm11, %zmm11	#, vect_x15_244.221, vect_patt_4116.224
	vpxord	%zmm15, %zmm5, %zmm5	# vect_x3_285.250, vect_patt_4080.244, vect_x14_286.251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_4089.275, vect_x2_267.266, vect_x2_273.276
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_273.276, vect_patt_4092.270, vect_x13_274.277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm7	# vect_patt_4101.295, vect_x1_255.286, vect_x1_261.296
	vprold	$8, %zmm4, %zmm4	#, vect_x13_274.277, vect_patt_4086.280
	vpxord	%zmm7, %zmm8, %zmm8	# vect_x1_261.296, vect_patt_4104.290, vect_x12_262.297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_4116.224, vect_x10_228.201, vect_x10_246.225
	vprold	$8, %zmm8, %zmm8	#, vect_x12_262.297, vect_patt_4098.300
	vpxord	%zmm12, %zmm0, %zmm0	# vect_x10_246.225, vect_patt_4143.179, vect_x5_247.226
	vprold	$12, %zmm0, %zmm0	#, vect_x5_247.226, vect_patt_4113.229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm10, %zmm10	# vect_patt_4086.280, vect_x8_270.271, vect_x8_276.281
	vpxord	%zmm10, %zmm1, %zmm1	# vect_x8_276.281, vect_patt_4089.275, vect_x7_277.362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm3, %zmm3	# vect_patt_4098.300, vect_x11_258.291, vect_x11_264.341
	vprold	$7, %zmm1, %zmm1	#, vect_x7_277.362, vect_patt_4083.365
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_264.341, vect_patt_4101.295, vect_x6_265.342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_4113.229, vect_x0_243.180, vect_x0_249.230
	vprold	$7, %zmm14, %zmm14	#, vect_x6_265.342, vect_patt_4095.345
	vpxord	%zmm13, %zmm11, %zmm11	# vect_x0_249.230, vect_patt_4116.224, vect_x15_250.311
	vprold	$8, %zmm11, %zmm11	#, vect_x15_250.311, vect_patt_4110.314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm15, %zmm6	# vect_patt_4083.365, vect_x3_285.250, vect_x3_327.366
	vprold	$8, %zmm5, %zmm15	#, vect_x14_286.251, vect_patt_4074.254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_4095.345, vect_x2_273.276, vect_x2_315.346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_4110.314, vect_x10_246.225, vect_x10_252.315
	vpxord	%zmm12, %zmm0, %zmm0	# vect_x10_252.315, vect_patt_4113.229, vect_x5_253.316
	vprold	$7, %zmm0, %zmm0	#, vect_x5_253.316, vect_patt_4107.319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm15, %zmm5	# vect_x2_315.346, vect_patt_4074.254, vect_x14_316.347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm2, %zmm2	# vect_patt_4074.254, vect_x9_282.245, vect_x9_288.255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm11, %zmm15	# vect_x3_327.366, vect_patt_4110.314, vect_x15_328.367
	vprold	$16, %zmm5, %zmm5	#, vect_x14_316.347, vect_patt_4044.350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_288.255, vect_patt_4077.249, vect_x4_289.256
	vprold	$16, %zmm15, %zmm15	#, vect_x15_328.367, vect_patt_4032.370
	vprold	$7, %zmm16, %zmm16	#, vect_x4_289.256, vect_patt_4071.259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_4107.319, vect_x1_261.296, vect_x1_303.320
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_303.320, vect_patt_4086.280, vect_x13_304.321
	vprold	$16, %zmm4, %zmm4	#, vect_x13_304.321, vect_patt_4056.324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm12, %zmm11	# vect_patt_4044.350, vect_x10_252.315, vect_x10_318.351
	vpxord	%zmm11, %zmm14, %zmm14	# vect_x10_318.351, vect_patt_4095.345, vect_x6_319.352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_4032.370, vect_x11_264.341, vect_x11_330.371
	vprold	$12, %zmm14, %zmm14	#, vect_x6_319.352, vect_patt_4041.355
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_330.371, vect_patt_4083.365, vect_x7_331.372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_4071.259, vect_x0_249.230, vect_x0_291.260
	vprold	$12, %zmm1, %zmm1	#, vect_x7_331.372, vect_patt_4029.375
	vpxord	%zmm8, %zmm13, %zmm8	# vect_patt_4098.300, vect_x0_291.260, vect_x12_292.301
	vprold	$16, %zmm8, %zmm8	#, vect_x12_292.301, vect_patt_4068.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_4056.324, vect_x9_288.255, vect_x9_306.325
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_306.325, vect_patt_4107.319, vect_x5_307.326
	vprold	$12, %zmm0, %zmm0	#, vect_x5_307.326, vect_patt_4053.329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_4041.355, vect_x2_315.346, vect_x2_321.356
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_321.356, vect_patt_4044.350, vect_x14_322.357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_4029.375, vect_x3_327.366, vect_x3_333.376
	vprold	$8, %zmm5, %zmm5	#, vect_x14_322.357, vect_patt_4038.360
	vpxord	%zmm6, %zmm15, %zmm15	# vect_x3_333.376, vect_patt_4032.370, vect_x15_334.377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm10, %zmm10	# vect_patt_4068.304, vect_x8_276.281, vect_x8_294.305
	vprold	$8, %zmm15, %zmm15	#, vect_x15_334.377, vect_patt_4026.380
	vpxord	%zmm10, %zmm16, %zmm16	# vect_x8_294.305, vect_patt_4071.259, vect_x4_295.306
	vprold	$12, %zmm16, %zmm16	#, vect_x4_295.306, vect_patt_4065.309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm12	# vect_patt_4053.329, vect_x1_303.320, vect_x1_309.330
	vpxord	%zmm12, %zmm4, %zmm4	# vect_x1_309.330, vect_patt_4056.324, vect_x13_310.331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm11, %zmm11	# vect_patt_4038.360, vect_x10_318.351, vect_x10_324.361
	vpxord	%zmm11, %zmm14, %zmm14	# vect_x10_324.361, vect_patt_4041.355, vect_x6_325.442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_4026.380, vect_x11_330.371, vect_x11_336.421
	vprold	$7, %zmm14, %zmm14	#, vect_x6_325.442, vect_patt_4035.445
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_336.421, vect_patt_4029.375, vect_x7_337.422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_4065.309, vect_x0_291.260, vect_x0_297.310
	vprold	$7, %zmm1, %zmm1	#, vect_x7_337.422, vect_patt_4023.425
	vpxord	%zmm13, %zmm8, %zmm8	# vect_x0_297.310, vect_patt_4068.304, vect_x12_298.391
	vprold	$8, %zmm8, %zmm8	#, vect_x12_298.391, vect_patt_4062.394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm12, %zmm7	# vect_patt_4035.445, vect_x1_309.330, vect_x1_351.446
	vprold	$8, %zmm4, %zmm12	#, vect_x13_310.331, vect_patt_4050.334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_4023.425, vect_x2_321.356, vect_x2_363.426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm10, %zmm10	# vect_patt_4062.394, vect_x8_294.305, vect_x8_300.395
	vpxord	%zmm10, %zmm16, %zmm16	# vect_x8_300.395, vect_patt_4065.309, vect_x4_301.396
	vprold	$7, %zmm16, %zmm16	#, vect_x4_301.396, vect_patt_4059.399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm12, %zmm4	# vect_x2_363.426, vect_patt_4050.334, vect_x13_364.427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm2, %zmm2	# vect_patt_4050.334, vect_x9_306.325, vect_x9_312.335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm8, %zmm12	# vect_x1_351.446, vect_patt_4062.394, vect_x12_352.447
	vprold	$16, %zmm4, %zmm4	#, vect_x13_364.427, vect_patt_3996.430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_312.335, vect_patt_4053.329, vect_x5_313.336
	vprold	$16, %zmm12, %zmm12	#, vect_x12_352.447, vect_patt_4008.450
	vprold	$7, %zmm0, %zmm0	#, vect_x5_313.336, vect_patt_4047.339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_4059.399, vect_x3_333.376, vect_x3_375.400
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_375.400, vect_patt_4038.360, vect_x14_376.401
	vprold	$16, %zmm5, %zmm5	#, vect_x14_376.401, vect_patt_3984.404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm10, %zmm8	# vect_patt_3996.430, vect_x8_300.395, vect_x8_366.431
	vpxord	%zmm8, %zmm1, %zmm1	# vect_x8_366.431, vect_patt_4023.425, vect_x7_367.432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_4008.450, vect_x11_336.421, vect_x11_354.451
	vprold	$12, %zmm1, %zmm1	#, vect_x7_367.432, vect_patt_3993.435
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_354.451, vect_patt_4035.445, vect_x6_355.452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_4047.339, vect_x0_297.310, vect_x0_339.340
	vprold	$12, %zmm14, %zmm14	#, vect_x6_355.452, vect_patt_4005.455
	vpxord	%zmm15, %zmm13, %zmm15	# vect_patt_4026.380, vect_x0_339.340, vect_x15_340.381
	vprold	$16, %zmm15, %zmm15	#, vect_x15_340.381, vect_patt_4020.384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3984.404, vect_x9_312.335, vect_x9_378.405
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_378.405, vect_patt_4059.399, vect_x4_379.406
	vprold	$12, %zmm16, %zmm16	#, vect_x4_379.406, vect_patt_3981.409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3993.435, vect_x2_363.426, vect_x2_369.436
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_369.436, vect_patt_3996.430, vect_x13_370.437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm7	# vect_patt_4005.455, vect_x1_351.446, vect_x1_357.456
	vprold	$8, %zmm4, %zmm4	#, vect_x13_370.437, vect_patt_3990.440
	vpxord	%zmm7, %zmm12, %zmm12	# vect_x1_357.456, vect_patt_4008.450, vect_x12_358.457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_4020.384, vect_x10_324.361, vect_x10_342.385
	vprold	$8, %zmm12, %zmm12	#, vect_x12_358.457, vect_patt_4002.460
	vpxord	%zmm11, %zmm0, %zmm0	# vect_x10_342.385, vect_patt_4047.339, vect_x5_343.386
	vprold	$12, %zmm0, %zmm0	#, vect_x5_343.386, vect_patt_4017.389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm10	# vect_patt_3981.409, vect_x3_375.400, vect_x3_381.410
	vpxord	%zmm10, %zmm5, %zmm5	# vect_x3_381.410, vect_patt_3984.404, vect_x14_382.411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm8, %zmm8	# vect_patt_3990.440, vect_x8_366.431, vect_x8_372.441
	vpxord	%zmm8, %zmm1, %zmm1	# vect_x8_372.441, vect_patt_3993.435, vect_x7_373.522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_4002.460, vect_x11_354.451, vect_x11_360.501
	vprold	$7, %zmm1, %zmm1	#, vect_x7_373.522, vect_patt_3987.525
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_360.501, vect_patt_4005.455, vect_x6_361.502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_4017.389, vect_x0_339.340, vect_x0_345.390
	vprold	$7, %zmm14, %zmm14	#, vect_x6_361.502, vect_patt_3999.505
	vpxord	%zmm13, %zmm15, %zmm15	# vect_x0_345.390, vect_patt_4020.384, vect_x15_346.471
	vprold	$8, %zmm15, %zmm15	#, vect_x15_346.471, vect_patt_4014.474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm10, %zmm6	# vect_patt_3987.525, vect_x3_381.410, vect_x3_423.526
	vprold	$8, %zmm5, %zmm10	#, vect_x14_382.411, vect_patt_3978.414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3999.505, vect_x2_369.436, vect_x2_411.506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_4014.474, vect_x10_342.385, vect_x10_348.475
	vpxord	%zmm11, %zmm0, %zmm0	# vect_x10_348.475, vect_patt_4017.389, vect_x5_349.476
	vprold	$7, %zmm0, %zmm0	#, vect_x5_349.476, vect_patt_4011.479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm10, %zmm5	# vect_x2_411.506, vect_patt_3978.414, vect_x14_412.507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm2, %zmm2	# vect_patt_3978.414, vect_x9_378.405, vect_x9_384.415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm15, %zmm10	# vect_x3_423.526, vect_patt_4014.474, vect_x15_424.527
	vprold	$16, %zmm5, %zmm5	#, vect_x14_412.507, vect_patt_3948.510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_384.415, vect_patt_3981.409, vect_x4_385.416
	vprold	$16, %zmm10, %zmm10	#, vect_x15_424.527, vect_patt_3936.530
	vprold	$7, %zmm16, %zmm16	#, vect_x4_385.416, vect_patt_3975.419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_4011.479, vect_x1_357.456, vect_x1_399.480
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_399.480, vect_patt_3990.440, vect_x13_400.481
	vprold	$16, %zmm4, %zmm4	#, vect_x13_400.481, vect_patt_3960.484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm11, %zmm15	# vect_patt_3948.510, vect_x10_348.475, vect_x10_414.511
	vpxord	%zmm15, %zmm14, %zmm14	# vect_x10_414.511, vect_patt_3999.505, vect_x6_415.512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3936.530, vect_x11_360.501, vect_x11_426.531
	vprold	$12, %zmm14, %zmm14	#, vect_x6_415.512, vect_patt_3945.515
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_426.531, vect_patt_3987.525, vect_x7_427.532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3975.419, vect_x0_345.390, vect_x0_387.420
	vprold	$12, %zmm1, %zmm1	#, vect_x7_427.532, vect_patt_3933.535
	vpxord	%zmm12, %zmm13, %zmm12	# vect_patt_4002.460, vect_x0_387.420, vect_x12_388.461
	vprold	$16, %zmm12, %zmm12	#, vect_x12_388.461, vect_patt_3972.464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3960.484, vect_x9_384.415, vect_x9_402.485
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_402.485, vect_patt_4011.479, vect_x5_403.486
	vprold	$12, %zmm0, %zmm0	#, vect_x5_403.486, vect_patt_3957.489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_3945.515, vect_x2_411.506, vect_x2_417.516
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_417.516, vect_patt_3948.510, vect_x14_418.517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3933.535, vect_x3_423.526, vect_x3_429.536
	vprold	$8, %zmm5, %zmm5	#, vect_x14_418.517, vect_patt_3942.520
	vpxord	%zmm6, %zmm10, %zmm10	# vect_x3_429.536, vect_patt_3936.530, vect_x15_430.537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm8, %zmm8	# vect_patt_3972.464, vect_x8_372.441, vect_x8_390.465
	vprold	$8, %zmm10, %zmm10	#, vect_x15_430.537, vect_patt_3930.540
	vpxord	%zmm8, %zmm16, %zmm16	# vect_x8_390.465, vect_patt_3975.419, vect_x4_391.466
	vprold	$12, %zmm16, %zmm16	#, vect_x4_391.466, vect_patt_3969.469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm11	# vect_patt_3957.489, vect_x1_399.480, vect_x1_405.490
	vpxord	%zmm11, %zmm4, %zmm4	# vect_x1_405.490, vect_patt_3960.484, vect_x13_406.491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm15, %zmm15	# vect_patt_3942.520, vect_x10_414.511, vect_x10_420.521
	vpxord	%zmm15, %zmm14, %zmm14	# vect_x10_420.521, vect_patt_3945.515, vect_x6_421.602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3930.540, vect_x11_426.531, vect_x11_432.581
	vprold	$7, %zmm14, %zmm14	#, vect_x6_421.602, vect_patt_3939.605
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_432.581, vect_patt_3933.535, vect_x7_433.582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3969.469, vect_x0_387.420, vect_x0_393.470
	vprold	$7, %zmm1, %zmm1	#, vect_x7_433.582, vect_patt_3927.585
	vpxord	%zmm13, %zmm12, %zmm12	# vect_x0_393.470, vect_patt_3972.464, vect_x12_394.551
	vprold	$8, %zmm12, %zmm12	#, vect_x12_394.551, vect_patt_3966.554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm11, %zmm7	# vect_patt_3939.605, vect_x1_405.490, vect_x1_447.606
	vprold	$8, %zmm4, %zmm11	#, vect_x13_406.491, vect_patt_3954.494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_3927.585, vect_x2_417.516, vect_x2_459.586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm8, %zmm8	# vect_patt_3966.554, vect_x8_390.465, vect_x8_396.555
	vpxord	%zmm8, %zmm16, %zmm16	# vect_x8_396.555, vect_patt_3969.469, vect_x4_397.556
	vprold	$7, %zmm16, %zmm16	#, vect_x4_397.556, vect_patt_3963.559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm11, %zmm4	# vect_x2_459.586, vect_patt_3954.494, vect_x13_460.587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm2, %zmm2	# vect_patt_3954.494, vect_x9_402.485, vect_x9_408.495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm12, %zmm11	# vect_x1_447.606, vect_patt_3966.554, vect_x12_448.607
	vprold	$16, %zmm4, %zmm4	#, vect_x13_460.587, vect_patt_3900.590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_408.495, vect_patt_3957.489, vect_x5_409.496
	vprold	$16, %zmm11, %zmm11	#, vect_x12_448.607, vect_patt_3912.610
	vprold	$7, %zmm0, %zmm0	#, vect_x5_409.496, vect_patt_3951.499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3963.559, vect_x3_429.536, vect_x3_471.560
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_471.560, vect_patt_3942.520, vect_x14_472.561
	vprold	$16, %zmm5, %zmm5	#, vect_x14_472.561, vect_patt_3888.564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm8, %zmm12	# vect_patt_3900.590, vect_x8_396.555, vect_x8_462.591
	vpxord	%zmm12, %zmm1, %zmm1	# vect_x8_462.591, vect_patt_3927.585, vect_x7_463.592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_3912.610, vect_x11_432.581, vect_x11_450.611
	vprold	$12, %zmm1, %zmm1	#, vect_x7_463.592, vect_patt_3897.595
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_450.611, vect_patt_3939.605, vect_x6_451.612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3951.499, vect_x0_393.470, vect_x0_435.500
	vprold	$12, %zmm14, %zmm14	#, vect_x6_451.612, vect_patt_3909.615
	vpxord	%zmm10, %zmm13, %zmm10	# vect_patt_3930.540, vect_x0_435.500, vect_x15_436.541
	vprold	$16, %zmm10, %zmm10	#, vect_x15_436.541, vect_patt_3924.544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3888.564, vect_x9_408.495, vect_x9_474.565
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_474.565, vect_patt_3963.559, vect_x4_475.566
	vprold	$12, %zmm16, %zmm16	#, vect_x4_475.566, vect_patt_3885.569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3897.595, vect_x2_459.586, vect_x2_465.596
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_465.596, vect_patt_3900.590, vect_x13_466.597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm7	# vect_patt_3909.615, vect_x1_447.606, vect_x1_453.616
	vprold	$8, %zmm4, %zmm4	#, vect_x13_466.597, vect_patt_3894.600
	vpxord	%zmm7, %zmm11, %zmm11	# vect_x1_453.616, vect_patt_3912.610, vect_x12_454.617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_3924.544, vect_x10_420.521, vect_x10_438.545
	vprold	$8, %zmm11, %zmm11	#, vect_x12_454.617, vect_patt_3906.620
	vpxord	%zmm15, %zmm0, %zmm0	# vect_x10_438.545, vect_patt_3951.499, vect_x5_439.546
	vprold	$12, %zmm0, %zmm0	#, vect_x5_439.546, vect_patt_3921.549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm8	# vect_patt_3885.569, vect_x3_471.560, vect_x3_477.570
	vpxord	%zmm8, %zmm5, %zmm5	# vect_x3_477.570, vect_patt_3888.564, vect_x14_478.571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm12, %zmm12	# vect_patt_3894.600, vect_x8_462.591, vect_x8_468.601
	vpxord	%zmm12, %zmm1, %zmm1	# vect_x8_468.601, vect_patt_3897.595, vect_x7_469.682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_3906.620, vect_x11_450.611, vect_x11_456.661
	vprold	$7, %zmm1, %zmm1	#, vect_x7_469.682, vect_patt_3891.685
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_456.661, vect_patt_3909.615, vect_x6_457.662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3921.549, vect_x0_435.500, vect_x0_441.550
	vprold	$7, %zmm14, %zmm14	#, vect_x6_457.662, vect_patt_3903.665
	vpxord	%zmm13, %zmm10, %zmm10	# vect_x0_441.550, vect_patt_3924.544, vect_x15_442.631
	vprold	$8, %zmm10, %zmm10	#, vect_x15_442.631, vect_patt_3918.634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm8, %zmm6	# vect_patt_3891.685, vect_x3_477.570, vect_x3_519.686
	vprold	$8, %zmm5, %zmm8	#, vect_x14_478.571, vect_patt_3882.574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3903.665, vect_x2_465.596, vect_x2_507.666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_3918.634, vect_x10_438.545, vect_x10_444.635
	vpxord	%zmm15, %zmm0, %zmm0	# vect_x10_444.635, vect_patt_3921.549, vect_x5_445.636
	vprold	$7, %zmm0, %zmm0	#, vect_x5_445.636, vect_patt_3915.639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm8, %zmm5	# vect_x2_507.666, vect_patt_3882.574, vect_x14_508.667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm2, %zmm2	# vect_patt_3882.574, vect_x9_474.565, vect_x9_480.575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm10, %zmm8	# vect_x3_519.686, vect_patt_3918.634, vect_x15_520.687
	vprold	$16, %zmm5, %zmm5	#, vect_x14_508.667, vect_patt_3852.670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_480.575, vect_patt_3885.569, vect_x4_481.576
	vprold	$16, %zmm8, %zmm8	#, vect_x15_520.687, vect_patt_3840.690
	vprold	$7, %zmm16, %zmm16	#, vect_x4_481.576, vect_patt_3879.579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_3915.639, vect_x1_453.616, vect_x1_495.640
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_495.640, vect_patt_3894.600, vect_x13_496.641
	vprold	$16, %zmm4, %zmm4	#, vect_x13_496.641, vect_patt_3864.644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm15, %zmm10	# vect_patt_3852.670, vect_x10_444.635, vect_x10_510.671
	vpxord	%zmm10, %zmm14, %zmm14	# vect_x10_510.671, vect_patt_3903.665, vect_x6_511.672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm3, %zmm3	# vect_patt_3840.690, vect_x11_456.661, vect_x11_522.691
	vprold	$12, %zmm14, %zmm14	#, vect_x6_511.672, vect_patt_3849.675
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_522.691, vect_patt_3891.685, vect_x7_523.692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3879.579, vect_x0_441.550, vect_x0_483.580
	vprold	$12, %zmm1, %zmm1	#, vect_x7_523.692, vect_patt_3837.695
	vpxord	%zmm11, %zmm13, %zmm11	# vect_patt_3906.620, vect_x0_483.580, vect_x12_484.621
	vprold	$16, %zmm11, %zmm11	#, vect_x12_484.621, vect_patt_3876.624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3864.644, vect_x9_480.575, vect_x9_498.645
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_498.645, vect_patt_3915.639, vect_x5_499.646
	vprold	$12, %zmm0, %zmm0	#, vect_x5_499.646, vect_patt_3861.649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_3849.675, vect_x2_507.666, vect_x2_513.676
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_513.676, vect_patt_3852.670, vect_x14_514.677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3837.695, vect_x3_519.686, vect_x3_525.696
	vprold	$8, %zmm5, %zmm5	#, vect_x14_514.677, vect_patt_3846.680
	vpxord	%zmm6, %zmm8, %zmm8	# vect_x3_525.696, vect_patt_3840.690, vect_x15_526.697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_3876.624, vect_x8_468.601, vect_x8_486.625
	vprold	$8, %zmm8, %zmm8	#, vect_x15_526.697, vect_patt_3834.700
	vpxord	%zmm12, %zmm16, %zmm16	# vect_x8_486.625, vect_patt_3879.579, vect_x4_487.626
	vprold	$12, %zmm16, %zmm16	#, vect_x4_487.626, vect_patt_3873.629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm15	# vect_patt_3861.649, vect_x1_495.640, vect_x1_501.650
	vpxord	%zmm15, %zmm4, %zmm4	# vect_x1_501.650, vect_patt_3864.644, vect_x13_502.651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm10, %zmm10	# vect_patt_3846.680, vect_x10_510.671, vect_x10_516.681
	vpxord	%zmm10, %zmm14, %zmm14	# vect_x10_516.681, vect_patt_3849.675, vect_x6_517.762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm3, %zmm3	# vect_patt_3834.700, vect_x11_522.691, vect_x11_528.741
	vprold	$7, %zmm14, %zmm14	#, vect_x6_517.762, vect_patt_3843.765
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_528.741, vect_patt_3837.695, vect_x7_529.742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3873.629, vect_x0_483.580, vect_x0_489.630
	vprold	$7, %zmm1, %zmm1	#, vect_x7_529.742, vect_patt_3831.745
	vpxord	%zmm13, %zmm11, %zmm11	# vect_x0_489.630, vect_patt_3876.624, vect_x12_490.711
	vprold	$8, %zmm11, %zmm11	#, vect_x12_490.711, vect_patt_3870.714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm15, %zmm7	# vect_patt_3843.765, vect_x1_501.650, vect_x1_543.766
	vprold	$8, %zmm4, %zmm15	#, vect_x13_502.651, vect_patt_3858.654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_3831.745, vect_x2_513.676, vect_x2_555.746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_3870.714, vect_x8_486.625, vect_x8_492.715
	vpxord	%zmm12, %zmm16, %zmm16	# vect_x8_492.715, vect_patt_3873.629, vect_x4_493.716
	vprold	$7, %zmm16, %zmm16	#, vect_x4_493.716, vect_patt_3867.719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm15, %zmm4	# vect_x2_555.746, vect_patt_3858.654, vect_x13_556.747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm2, %zmm2	# vect_patt_3858.654, vect_x9_498.645, vect_x9_504.655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm11, %zmm15	# vect_x1_543.766, vect_patt_3870.714, vect_x12_544.767
	vprold	$16, %zmm4, %zmm4	#, vect_x13_556.747, vect_patt_3804.750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_504.655, vect_patt_3861.649, vect_x5_505.656
	vprold	$16, %zmm15, %zmm15	#, vect_x12_544.767, vect_patt_3816.770
	vprold	$7, %zmm0, %zmm0	#, vect_x5_505.656, vect_patt_3855.659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3867.719, vect_x3_525.696, vect_x3_567.720
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_567.720, vect_patt_3846.680, vect_x14_568.721
	vprold	$16, %zmm5, %zmm5	#, vect_x14_568.721, vect_patt_3792.724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm12, %zmm11	# vect_patt_3804.750, vect_x8_492.715, vect_x8_558.751
	vpxord	%zmm11, %zmm1, %zmm1	# vect_x8_558.751, vect_patt_3831.745, vect_x7_559.752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_3816.770, vect_x11_528.741, vect_x11_546.771
	vprold	$12, %zmm1, %zmm1	#, vect_x7_559.752, vect_patt_3801.755
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_546.771, vect_patt_3843.765, vect_x6_547.772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3855.659, vect_x0_489.630, vect_x0_531.660
	vprold	$12, %zmm14, %zmm14	#, vect_x6_547.772, vect_patt_3813.775
	vpxord	%zmm8, %zmm13, %zmm8	# vect_patt_3834.700, vect_x0_531.660, vect_x15_532.701
	vprold	$16, %zmm8, %zmm8	#, vect_x15_532.701, vect_patt_3828.704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3792.724, vect_x9_504.655, vect_x9_570.725
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_570.725, vect_patt_3867.719, vect_x4_571.726
	vprold	$12, %zmm16, %zmm16	#, vect_x4_571.726, vect_patt_3789.729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3801.755, vect_x2_555.746, vect_x2_561.756
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_561.756, vect_patt_3804.750, vect_x13_562.757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm7	# vect_patt_3813.775, vect_x1_543.766, vect_x1_549.776
	vprold	$8, %zmm4, %zmm4	#, vect_x13_562.757, vect_patt_3798.760
	vpxord	%zmm7, %zmm15, %zmm15	# vect_x1_549.776, vect_patt_3816.770, vect_x12_550.777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm10, %zmm10	# vect_patt_3828.704, vect_x10_516.681, vect_x10_534.705
	vprold	$8, %zmm15, %zmm15	#, vect_x12_550.777, vect_patt_3810.780
	vpxord	%zmm10, %zmm0, %zmm0	# vect_x10_534.705, vect_patt_3855.659, vect_x5_535.706
	vprold	$12, %zmm0, %zmm0	#, vect_x5_535.706, vect_patt_3825.709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm12	# vect_patt_3789.729, vect_x3_567.720, vect_x3_573.730
	vpxord	%zmm12, %zmm5, %zmm5	# vect_x3_573.730, vect_patt_3792.724, vect_x14_574.731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm11, %zmm11	# vect_patt_3798.760, vect_x8_558.751, vect_x8_564.761
	vpxord	%zmm11, %zmm1, %zmm1	# vect_x8_564.761, vect_patt_3801.755, vect_x7_565.842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_3810.780, vect_x11_546.771, vect_x11_552.821
	vprold	$7, %zmm1, %zmm1	#, vect_x7_565.842, vect_patt_3795.845
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_552.821, vect_patt_3813.775, vect_x6_553.822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3825.709, vect_x0_531.660, vect_x0_537.710
	vprold	$7, %zmm14, %zmm14	#, vect_x6_553.822, vect_patt_3807.825
	vpxord	%zmm13, %zmm8, %zmm8	# vect_x0_537.710, vect_patt_3828.704, vect_x15_538.791
	vprold	$8, %zmm8, %zmm8	#, vect_x15_538.791, vect_patt_3822.794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm12, %zmm6	# vect_patt_3795.845, vect_x3_573.730, vect_x3_615.846
	vprold	$8, %zmm5, %zmm12	#, vect_x14_574.731, vect_patt_3786.734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3807.825, vect_x2_561.756, vect_x2_603.826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm10, %zmm10	# vect_patt_3822.794, vect_x10_534.705, vect_x10_540.795
	vpxord	%zmm10, %zmm0, %zmm0	# vect_x10_540.795, vect_patt_3825.709, vect_x5_541.796
	vprold	$7, %zmm0, %zmm0	#, vect_x5_541.796, vect_patt_3819.799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm12, %zmm5	# vect_x2_603.826, vect_patt_3786.734, vect_x14_604.827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm2, %zmm2	# vect_patt_3786.734, vect_x9_570.725, vect_x9_576.735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm8, %zmm12	# vect_x3_615.846, vect_patt_3822.794, vect_x15_616.847
	vprold	$16, %zmm5, %zmm5	#, vect_x14_604.827, vect_patt_3756.830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_576.735, vect_patt_3789.729, vect_x4_577.736
	vprold	$16, %zmm12, %zmm12	#, vect_x15_616.847, vect_patt_3744.850
	vprold	$7, %zmm16, %zmm16	#, vect_x4_577.736, vect_patt_3783.739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_3819.799, vect_x1_549.776, vect_x1_591.800
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_591.800, vect_patt_3798.760, vect_x13_592.801
	vprold	$16, %zmm4, %zmm4	#, vect_x13_592.801, vect_patt_3768.804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm10, %zmm8	# vect_patt_3756.830, vect_x10_540.795, vect_x10_606.831
	vpxord	%zmm8, %zmm14, %zmm14	# vect_x10_606.831, vect_patt_3807.825, vect_x6_607.832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_3744.850, vect_x11_552.821, vect_x11_618.851
	vprold	$12, %zmm14, %zmm14	#, vect_x6_607.832, vect_patt_3753.835
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_618.851, vect_patt_3795.845, vect_x7_619.852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3783.739, vect_x0_537.710, vect_x0_579.740
	vprold	$12, %zmm1, %zmm1	#, vect_x7_619.852, vect_patt_3741.855
	vpxord	%zmm15, %zmm13, %zmm15	# vect_patt_3810.780, vect_x0_579.740, vect_x12_580.781
	vprold	$16, %zmm15, %zmm15	#, vect_x12_580.781, vect_patt_3780.784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3768.804, vect_x9_576.735, vect_x9_594.805
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_594.805, vect_patt_3819.799, vect_x5_595.806
	vprold	$12, %zmm0, %zmm0	#, vect_x5_595.806, vect_patt_3765.809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_3753.835, vect_x2_603.826, vect_x2_609.836
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_609.836, vect_patt_3756.830, vect_x14_610.837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3741.855, vect_x3_615.846, vect_x3_621.856
	vprold	$8, %zmm5, %zmm5	#, vect_x14_610.837, vect_patt_3750.840
	vpxord	%zmm6, %zmm12, %zmm12	# vect_x3_621.856, vect_patt_3744.850, vect_x15_622.857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_3780.784, vect_x8_564.761, vect_x8_582.785
	vprold	$8, %zmm12, %zmm12	#, vect_x15_622.857, vect_patt_3738.860
	vpxord	%zmm11, %zmm16, %zmm16	# vect_x8_582.785, vect_patt_3783.739, vect_x4_583.786
	vprold	$12, %zmm16, %zmm16	#, vect_x4_583.786, vect_patt_3777.789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm10	# vect_patt_3765.809, vect_x1_591.800, vect_x1_597.810
	vpxord	%zmm10, %zmm4, %zmm4	# vect_x1_597.810, vect_patt_3768.804, vect_x13_598.811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm8, %zmm8	# vect_patt_3750.840, vect_x10_606.831, vect_x10_612.841
	vpxord	%zmm8, %zmm14, %zmm14	# vect_x10_612.841, vect_patt_3753.835, vect_x6_613.922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_3738.860, vect_x11_618.851, vect_x11_624.901
	vprold	$7, %zmm14, %zmm14	#, vect_x6_613.922, vect_patt_3747.925
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_624.901, vect_patt_3741.855, vect_x7_625.902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3777.789, vect_x0_579.740, vect_x0_585.790
	vprold	$7, %zmm1, %zmm1	#, vect_x7_625.902, vect_patt_3735.905
	vpxord	%zmm13, %zmm15, %zmm15	# vect_x0_585.790, vect_patt_3780.784, vect_x12_586.871
	vprold	$8, %zmm15, %zmm15	#, vect_x12_586.871, vect_patt_3774.874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm10, %zmm7	# vect_patt_3747.925, vect_x1_597.810, vect_x1_639.926
	vprold	$8, %zmm4, %zmm10	#, vect_x13_598.811, vect_patt_3762.814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_3735.905, vect_x2_609.836, vect_x2_651.906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_3774.874, vect_x8_582.785, vect_x8_588.875
	vpxord	%zmm11, %zmm16, %zmm16	# vect_x8_588.875, vect_patt_3777.789, vect_x4_589.876
	vprold	$7, %zmm16, %zmm16	#, vect_x4_589.876, vect_patt_3771.879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm10, %zmm4	# vect_x2_651.906, vect_patt_3762.814, vect_x13_652.907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm2, %zmm2	# vect_patt_3762.814, vect_x9_594.805, vect_x9_600.815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm15, %zmm10	# vect_x1_639.926, vect_patt_3774.874, vect_x12_640.927
	vprold	$16, %zmm4, %zmm4	#, vect_x13_652.907, vect_patt_3708.910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_600.815, vect_patt_3765.809, vect_x5_601.816
	vprold	$16, %zmm10, %zmm10	#, vect_x12_640.927, vect_patt_3720.930
	vprold	$7, %zmm0, %zmm0	#, vect_x5_601.816, vect_patt_3759.819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3771.879, vect_x3_621.856, vect_x3_663.880
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_663.880, vect_patt_3750.840, vect_x14_664.881
	vprold	$16, %zmm5, %zmm5	#, vect_x14_664.881, vect_patt_3696.884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm11, %zmm15	# vect_patt_3708.910, vect_x8_588.875, vect_x8_654.911
	vpxord	%zmm15, %zmm1, %zmm1	# vect_x8_654.911, vect_patt_3735.905, vect_x7_655.912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3720.930, vect_x11_624.901, vect_x11_642.931
	vprold	$12, %zmm1, %zmm1	#, vect_x7_655.912, vect_patt_3705.915
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_642.931, vect_patt_3747.925, vect_x6_643.932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3759.819, vect_x0_585.790, vect_x0_627.820
	vprold	$12, %zmm14, %zmm14	#, vect_x6_643.932, vect_patt_3717.935
	vpxord	%zmm12, %zmm13, %zmm12	# vect_patt_3738.860, vect_x0_627.820, vect_x15_628.861
	vprold	$16, %zmm12, %zmm12	#, vect_x15_628.861, vect_patt_3732.864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3696.884, vect_x9_600.815, vect_x9_666.885
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_666.885, vect_patt_3771.879, vect_x4_667.886
	vprold	$12, %zmm16, %zmm16	#, vect_x4_667.886, vect_patt_3693.889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3705.915, vect_x2_651.906, vect_x2_657.916
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_657.916, vect_patt_3708.910, vect_x13_658.917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm7	# vect_patt_3717.935, vect_x1_639.926, vect_x1_645.936
	vprold	$8, %zmm4, %zmm4	#, vect_x13_658.917, vect_patt_3702.920
	vpxord	%zmm7, %zmm10, %zmm10	# vect_x1_645.936, vect_patt_3720.930, vect_x12_646.937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm8, %zmm8	# vect_patt_3732.864, vect_x10_612.841, vect_x10_630.865
	vprold	$8, %zmm10, %zmm10	#, vect_x12_646.937, vect_patt_3714.940
	vpxord	%zmm8, %zmm0, %zmm0	# vect_x10_630.865, vect_patt_3759.819, vect_x5_631.866
	vprold	$12, %zmm0, %zmm0	#, vect_x5_631.866, vect_patt_3729.869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm11	# vect_patt_3693.889, vect_x3_663.880, vect_x3_669.890
	vpxord	%zmm11, %zmm5, %zmm5	# vect_x3_669.890, vect_patt_3696.884, vect_x14_670.891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm15	# vect_patt_3702.920, vect_x8_654.911, vect_x8_660.921
	vpxord	%zmm15, %zmm1, %zmm1	# vect_x8_660.921, vect_patt_3705.915, vect_x7_661.1002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3714.940, vect_x11_642.931, vect_x11_648.981
	vprold	$7, %zmm1, %zmm1	#, vect_x7_661.1002, vect_patt_3699.1005
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_648.981, vect_patt_3717.935, vect_x6_649.982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3729.869, vect_x0_627.820, vect_x0_633.870
	vprold	$7, %zmm14, %zmm14	#, vect_x6_649.982, vect_patt_3711.985
	vpxord	%zmm13, %zmm12, %zmm12	# vect_x0_633.870, vect_patt_3732.864, vect_x15_634.951
	vprold	$8, %zmm12, %zmm12	#, vect_x15_634.951, vect_patt_3726.954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm11, %zmm6	# vect_patt_3699.1005, vect_x3_669.890, vect_x3_711.1006
	vprold	$8, %zmm5, %zmm11	#, vect_x14_670.891, vect_patt_3690.894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3711.985, vect_x2_657.916, vect_x2_699.986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm8, %zmm8	# vect_patt_3726.954, vect_x10_630.865, vect_x10_636.955
	vpxord	%zmm8, %zmm0, %zmm0	# vect_x10_636.955, vect_patt_3729.869, vect_x5_637.956
	vprold	$7, %zmm0, %zmm0	#, vect_x5_637.956, vect_patt_3723.959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm11, %zmm5	# vect_x2_699.986, vect_patt_3690.894, vect_x14_700.987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm2, %zmm2	# vect_patt_3690.894, vect_x9_666.885, vect_x9_672.895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm12, %zmm11	# vect_x3_711.1006, vect_patt_3726.954, vect_x15_712.1007
	vprold	$16, %zmm5, %zmm5	#, vect_x14_700.987, vect_patt_3660.990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_672.895, vect_patt_3693.889, vect_x4_673.896
	vprold	$16, %zmm11, %zmm11	#, vect_x15_712.1007, vect_patt_3648.1010
	vprold	$7, %zmm16, %zmm16	#, vect_x4_673.896, vect_patt_3687.899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_3723.959, vect_x1_645.936, vect_x1_687.960
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_687.960, vect_patt_3702.920, vect_x13_688.961
	vprold	$16, %zmm4, %zmm4	#, vect_x13_688.961, vect_patt_3672.964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm8, %zmm12	# vect_patt_3660.990, vect_x10_636.955, vect_x10_702.991
	vpxord	%zmm12, %zmm14, %zmm14	# vect_x10_702.991, vect_patt_3711.985, vect_x6_703.992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_3648.1010, vect_x11_648.981, vect_x11_714.1011
	vprold	$12, %zmm14, %zmm14	#, vect_x6_703.992, vect_patt_3657.995
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_714.1011, vect_patt_3699.1005, vect_x7_715.1012
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3687.899, vect_x0_633.870, vect_x0_675.900
	vprold	$12, %zmm1, %zmm1	#, vect_x7_715.1012, vect_patt_3645.1015
	vpxord	%zmm10, %zmm13, %zmm10	# vect_patt_3714.940, vect_x0_675.900, vect_x12_676.941
	vprold	$16, %zmm10, %zmm10	#, vect_x12_676.941, vect_patt_3684.944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3672.964, vect_x9_672.895, vect_x9_690.965
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_690.965, vect_patt_3723.959, vect_x5_691.966
	vprold	$12, %zmm0, %zmm0	#, vect_x5_691.966, vect_patt_3669.969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_3657.995, vect_x2_699.986, vect_x2_705.996
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_705.996, vect_patt_3660.990, vect_x14_706.997
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3645.1015, vect_x3_711.1006, vect_x3_717.1016
	vprold	$8, %zmm5, %zmm5	#, vect_x14_706.997, vect_patt_3654.1000
	vpxord	%zmm6, %zmm11, %zmm11	# vect_x3_717.1016, vect_patt_3648.1010, vect_x15_718.1017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_3684.944, vect_x8_660.921, vect_x8_678.945
	vprold	$8, %zmm11, %zmm11	#, vect_x15_718.1017, vect_patt_3642.1020
	vpxord	%zmm15, %zmm16, %zmm16	# vect_x8_678.945, vect_patt_3687.899, vect_x4_679.946
	vprold	$12, %zmm16, %zmm16	#, vect_x4_679.946, vect_patt_3681.949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm7, %zmm7	# vect_patt_3669.969, vect_x1_687.960, vect_x1_693.970
	vpxord	%zmm7, %zmm4, %zmm4	# vect_x1_693.970, vect_patt_3672.964, vect_x13_694.971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm12, %zmm12	# vect_patt_3654.1000, vect_x10_702.991, vect_x10_708.1001
	vpxord	%zmm12, %zmm14, %zmm14	# vect_x10_708.1001, vect_patt_3657.995, vect_x6_709.1082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm3, %zmm3	# vect_patt_3642.1020, vect_x11_714.1011, vect_x11_720.1061
	vprold	$7, %zmm14, %zmm14	#, vect_x6_709.1082, vect_patt_3651.1085
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_720.1061, vect_patt_3645.1015, vect_x7_721.1062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3681.949, vect_x0_675.900, vect_x0_681.950
	vprold	$7, %zmm1, %zmm1	#, vect_x7_721.1062, vect_patt_3639.1065
	vpxord	%zmm13, %zmm10, %zmm10	# vect_x0_681.950, vect_patt_3684.944, vect_x12_682.1031
	vprold	$8, %zmm10, %zmm10	#, vect_x12_682.1031, vect_patt_3678.1034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm7, %zmm8	# vect_patt_3651.1085, vect_x1_693.970, vect_x1_735.1086
	vprold	$8, %zmm4, %zmm7	#, vect_x13_694.971, vect_patt_3666.974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_3639.1065, vect_x2_705.996, vect_x2_747.1066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm15, %zmm15	# vect_patt_3678.1034, vect_x8_678.945, vect_x8_684.1035
	vpxord	%zmm15, %zmm16, %zmm16	# vect_x8_684.1035, vect_patt_3681.949, vect_x4_685.1036
	vprold	$7, %zmm16, %zmm16	#, vect_x4_685.1036, vect_patt_3675.1039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm7, %zmm4	# vect_x2_747.1066, vect_patt_3666.974, vect_x13_748.1067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm7, %zmm2, %zmm2	# vect_patt_3666.974, vect_x9_690.965, vect_x9_696.975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm8, %zmm10, %zmm7	# vect_x1_735.1086, vect_patt_3678.1034, vect_x12_736.1087
	vprold	$16, %zmm4, %zmm4	#, vect_x13_748.1067, vect_patt_3612.1070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_696.975, vect_patt_3669.969, vect_x5_697.976
	vprold	$16, %zmm7, %zmm7	#, vect_x12_736.1087, vect_patt_3624.1090
	vprold	$7, %zmm0, %zmm0	#, vect_x5_697.976, vect_patt_3663.979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3675.1039, vect_x3_717.1016, vect_x3_759.1040
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_759.1040, vect_patt_3654.1000, vect_x14_760.1041
	vprold	$16, %zmm5, %zmm5	#, vect_x14_760.1041, vect_patt_3600.1044
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm10	# vect_patt_3612.1070, vect_x8_684.1035, vect_x8_750.1071
	vpxord	%zmm10, %zmm1, %zmm1	# vect_x8_750.1071, vect_patt_3639.1065, vect_x7_751.1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm7, %zmm3, %zmm3	# vect_patt_3624.1090, vect_x11_720.1061, vect_x11_738.1091
	vprold	$12, %zmm1, %zmm1	#, vect_x7_751.1072, vect_patt_3609.1075
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_738.1091, vect_patt_3651.1085, vect_x6_739.1092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3663.979, vect_x0_681.950, vect_x0_723.980
	vprold	$12, %zmm14, %zmm14	#, vect_x6_739.1092, vect_patt_3621.1095
	vpxord	%zmm11, %zmm13, %zmm11	# vect_patt_3642.1020, vect_x0_723.980, vect_x15_724.1021
	vprold	$16, %zmm11, %zmm11	#, vect_x15_724.1021, vect_patt_3636.1024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3600.1044, vect_x9_696.975, vect_x9_762.1045
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_762.1045, vect_patt_3675.1039, vect_x4_763.1046
	vprold	$12, %zmm16, %zmm16	#, vect_x4_763.1046, vect_patt_3597.1049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3609.1075, vect_x2_747.1066, vect_x2_753.1076
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_753.1076, vect_patt_3612.1070, vect_x13_754.1077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm8, %zmm8	# vect_patt_3621.1095, vect_x1_735.1086, vect_x1_741.1096
	vprold	$8, %zmm4, %zmm4	#, vect_x13_754.1077, vect_patt_3606.1080
	vpxord	%zmm8, %zmm7, %zmm7	# vect_x1_741.1096, vect_patt_3624.1090, vect_x12_742.1097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_3636.1024, vect_x10_708.1001, vect_x10_726.1025
	vprold	$8, %zmm7, %zmm7	#, vect_x12_742.1097, vect_patt_3618.1100
	vpxord	%zmm12, %zmm0, %zmm0	# vect_x10_726.1025, vect_patt_3663.979, vect_x5_727.1026
	vprold	$12, %zmm0, %zmm0	#, vect_x5_727.1026, vect_patt_3633.1029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm15	# vect_patt_3597.1049, vect_x3_759.1040, vect_x3_765.1050
	vpxord	%zmm15, %zmm5, %zmm5	# vect_x3_765.1050, vect_patt_3600.1044, vect_x14_766.1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm10, %zmm10	# vect_patt_3606.1080, vect_x8_750.1071, vect_x8_756.1081
	vpxord	%zmm10, %zmm1, %zmm1	# vect_x8_756.1081, vect_patt_3609.1075, vect_x7_757.1162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm7, %zmm3, %zmm3	# vect_patt_3618.1100, vect_x11_738.1091, vect_x11_744.1141
	vprold	$7, %zmm1, %zmm1	#, vect_x7_757.1162, vect_patt_3603.1165
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_744.1141, vect_patt_3621.1095, vect_x6_745.1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3633.1029, vect_x0_723.980, vect_x0_729.1030
	vprold	$7, %zmm14, %zmm14	#, vect_x6_745.1142, vect_patt_3615.1145
	vpxord	%zmm13, %zmm11, %zmm11	# vect_x0_729.1030, vect_patt_3636.1024, vect_x15_730.1111
	vprold	$8, %zmm11, %zmm11	#, vect_x15_730.1111, vect_patt_3630.1114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm15, %zmm6	# vect_patt_3603.1165, vect_x3_765.1050, vect_x3_807.1166
	vprold	$8, %zmm5, %zmm15	#, vect_x14_766.1051, vect_patt_3594.1054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3615.1145, vect_x2_753.1076, vect_x2_795.1146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm11, %zmm12, %zmm12	# vect_patt_3630.1114, vect_x10_726.1025, vect_x10_732.1115
	vpxord	%zmm12, %zmm0, %zmm0	# vect_x10_732.1115, vect_patt_3633.1029, vect_x5_733.1116
	vprold	$7, %zmm0, %zmm0	#, vect_x5_733.1116, vect_patt_3627.1119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm15, %zmm5	# vect_x2_795.1146, vect_patt_3594.1054, vect_x14_796.1147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm2, %zmm2	# vect_patt_3594.1054, vect_x9_762.1045, vect_x9_768.1055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm11, %zmm15	# vect_x3_807.1166, vect_patt_3630.1114, vect_x15_808.1167
	vprold	$16, %zmm5, %zmm5	#, vect_x14_796.1147, vect_patt_3564.1150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_768.1055, vect_patt_3597.1049, vect_x4_769.1056
	vprold	$16, %zmm15, %zmm15	#, vect_x15_808.1167, vect_patt_3552.1170
	vprold	$7, %zmm16, %zmm16	#, vect_x4_769.1056, vect_patt_3591.1059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm8, %zmm8	# vect_patt_3627.1119, vect_x1_741.1096, vect_x1_783.1120
	vpxord	%zmm8, %zmm4, %zmm4	# vect_x1_783.1120, vect_patt_3606.1080, vect_x13_784.1121
	vprold	$16, %zmm4, %zmm4	#, vect_x13_784.1121, vect_patt_3576.1124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm12, %zmm11	# vect_patt_3564.1150, vect_x10_732.1115, vect_x10_798.1151
	vpxord	%zmm11, %zmm14, %zmm14	# vect_x10_798.1151, vect_patt_3615.1145, vect_x6_799.1152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_3552.1170, vect_x11_744.1141, vect_x11_810.1171
	vprold	$12, %zmm14, %zmm14	#, vect_x6_799.1152, vect_patt_3561.1155
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_810.1171, vect_patt_3603.1165, vect_x7_811.1172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3591.1059, vect_x0_729.1030, vect_x0_771.1060
	vprold	$12, %zmm1, %zmm1	#, vect_x7_811.1172, vect_patt_3549.1175
	vpxord	%zmm7, %zmm13, %zmm7	# vect_patt_3618.1100, vect_x0_771.1060, vect_x12_772.1101
	vprold	$16, %zmm7, %zmm7	#, vect_x12_772.1101, vect_patt_3588.1104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3576.1124, vect_x9_768.1055, vect_x9_786.1125
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_786.1125, vect_patt_3627.1119, vect_x5_787.1126
	vprold	$12, %zmm0, %zmm0	#, vect_x5_787.1126, vect_patt_3573.1129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm17	# vect_patt_3561.1155, vect_x2_795.1146, vect_x2_801.1156
	vpxord	%zmm17, %zmm5, %zmm5	# vect_x2_801.1156, vect_patt_3564.1150, vect_x14_802.1157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3549.1175, vect_x3_807.1166, vect_x3_813.1176
	vprold	$8, %zmm5, %zmm5	#, vect_x14_802.1157, vect_patt_3558.1160
	vpxord	%zmm6, %zmm15, %zmm15	# vect_x3_813.1176, vect_patt_3552.1170, vect_x15_814.1177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm7, %zmm10, %zmm10	# vect_patt_3588.1104, vect_x8_756.1081, vect_x8_774.1105
	vprold	$8, %zmm15, %zmm15	#, vect_x15_814.1177, vect_patt_3546.1180
	vpxord	%zmm10, %zmm16, %zmm16	# vect_x8_774.1105, vect_patt_3591.1059, vect_x4_775.1106
	vprold	$12, %zmm16, %zmm16	#, vect_x4_775.1106, vect_patt_3585.1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm8, %zmm12	# vect_patt_3573.1129, vect_x1_783.1120, vect_x1_789.1130
	vpxord	%zmm12, %zmm4, %zmm4	# vect_x1_789.1130, vect_patt_3576.1124, vect_x13_790.1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm11, %zmm11	# vect_patt_3558.1160, vect_x10_798.1151, vect_x10_804.1161
	vpxord	%zmm11, %zmm14, %zmm14	# vect_x10_804.1161, vect_patt_3561.1155, vect_x6_805.1242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm3, %zmm3	# vect_patt_3546.1180, vect_x11_810.1171, vect_x11_816.1221
	vprold	$7, %zmm14, %zmm14	#, vect_x6_805.1242, vect_patt_3555.1245
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_816.1221, vect_patt_3549.1175, vect_x7_817.1222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3585.1109, vect_x0_771.1060, vect_x0_777.1110
	vprold	$7, %zmm1, %zmm1	#, vect_x7_817.1222, vect_patt_3543.1225
	vpxord	%zmm13, %zmm7, %zmm7	# vect_x0_777.1110, vect_patt_3588.1104, vect_x12_778.1191
	vprold	$8, %zmm7, %zmm7	#, vect_x12_778.1191, vect_patt_3582.1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm12, %zmm8	# vect_patt_3555.1245, vect_x1_789.1130, vect_x1_831.1246
	vprold	$8, %zmm4, %zmm12	#, vect_x13_790.1131, vect_patt_3570.1134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm17, %zmm9	# vect_patt_3543.1225, vect_x2_801.1156, vect_x2_843.1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm7, %zmm10, %zmm10	# vect_patt_3582.1194, vect_x8_774.1105, vect_x8_780.1195
	vpxord	%zmm10, %zmm16, %zmm16	# vect_x8_780.1195, vect_patt_3585.1109, vect_x4_781.1196
	vprold	$7, %zmm16, %zmm16	#, vect_x4_781.1196, vect_patt_3579.1199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm12, %zmm4	# vect_x2_843.1226, vect_patt_3570.1134, vect_x13_844.1227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm2, %zmm2	# vect_patt_3570.1134, vect_x9_786.1125, vect_x9_792.1135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm8, %zmm7, %zmm12	# vect_x1_831.1246, vect_patt_3582.1194, vect_x12_832.1247
	vprold	$16, %zmm4, %zmm4	#, vect_x13_844.1227, vect_patt_3516.1230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_792.1135, vect_patt_3573.1129, vect_x5_793.1136
	vprold	$16, %zmm12, %zmm12	#, vect_x12_832.1247, vect_patt_3528.1250
	vprold	$7, %zmm0, %zmm0	#, vect_x5_793.1136, vect_patt_3567.1139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3579.1199, vect_x3_813.1176, vect_x3_855.1200
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_855.1200, vect_patt_3558.1160, vect_x14_856.1201
	vprold	$16, %zmm5, %zmm5	#, vect_x14_856.1201, vect_patt_3504.1204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm10, %zmm7	# vect_patt_3516.1230, vect_x8_780.1195, vect_x8_846.1231
	vpxord	%zmm7, %zmm1, %zmm1	# vect_x8_846.1231, vect_patt_3543.1225, vect_x7_847.1232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_3528.1250, vect_x11_816.1221, vect_x11_834.1251
	vprold	$12, %zmm1, %zmm1	#, vect_x7_847.1232, vect_patt_3513.1235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3567.1139, vect_x0_777.1110, vect_x0_819.1140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_834.1251, vect_patt_3555.1245, vect_x6_835.1252
	vprold	$12, %zmm14, %zmm14	#, vect_x6_835.1252, vect_patt_3525.1255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm15, %zmm13, %zmm15	# vect_patt_3546.1180, vect_x0_819.1140, vect_x15_820.1181
	vprold	$16, %zmm15, %zmm15	#, vect_x15_820.1181, vect_patt_3540.1184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3504.1204, vect_x9_792.1135, vect_x9_858.1205
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_858.1205, vect_patt_3579.1199, vect_x4_859.1206
	vprold	$12, %zmm16, %zmm16	#, vect_x4_859.1206, vect_patt_3501.1209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm17	# vect_patt_3513.1235, vect_x2_843.1226, vect_x2_849.1236
	vpxord	%zmm17, %zmm4, %zmm4	# vect_x2_849.1236, vect_patt_3516.1230, vect_x13_850.1237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm8, %zmm8	# vect_patt_3525.1255, vect_x1_831.1246, vect_x1_837.1256
	vprold	$8, %zmm4, %zmm4	#, vect_x13_850.1237, vect_patt_3510.1240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_3540.1184, vect_x10_804.1161, vect_x10_822.1185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm8, %zmm12, %zmm12	# vect_x1_837.1256, vect_patt_3528.1250, vect_x12_838.1257
	vprold	$8, %zmm12, %zmm12	#, vect_x12_838.1257, vect_patt_3522.1260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm11, %zmm0, %zmm0	# vect_x10_822.1185, vect_patt_3567.1139, vect_x5_823.1186
	vprold	$12, %zmm0, %zmm0	#, vect_x5_823.1186, vect_patt_3537.1189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm10	# vect_patt_3501.1209, vect_x3_855.1200, vect_x3_861.1210
	vpxord	%zmm10, %zmm5, %zmm5	# vect_x3_861.1210, vect_patt_3504.1204, vect_x14_862.1211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm7, %zmm7	# vect_patt_3510.1240, vect_x8_846.1231, vect_x8_852.1241
	vpxord	%zmm7, %zmm1, %zmm1	# vect_x8_852.1241, vect_patt_3513.1235, vect_x7_853.1322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm3, %zmm3	# vect_patt_3522.1260, vect_x11_834.1251, vect_x11_840.1301
	vprold	$7, %zmm1, %zmm1	#, vect_x7_853.1322, vect_patt_3507.1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3537.1189, vect_x0_819.1140, vect_x0_825.1190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_840.1301, vect_patt_3525.1255, vect_x6_841.1302
	vprold	$7, %zmm14, %zmm14	#, vect_x6_841.1302, vect_patt_3519.1305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm13, %zmm15, %zmm15	# vect_x0_825.1190, vect_patt_3540.1184, vect_x15_826.1271
	vprold	$8, %zmm15, %zmm15	#, vect_x15_826.1271, vect_patt_3534.1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm10, %zmm6	# vect_patt_3507.1325, vect_x3_861.1210, vect_x3_903.1326
	vprold	$8, %zmm5, %zmm10	#, vect_x14_862.1211, vect_patt_3498.1214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm17, %zmm9	# vect_patt_3519.1305, vect_x2_849.1236, vect_x2_891.1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm15, %zmm11, %zmm11	# vect_patt_3534.1274, vect_x10_822.1185, vect_x10_828.1275
	vpxord	%zmm11, %zmm0, %zmm0	# vect_x10_828.1275, vect_patt_3537.1189, vect_x5_829.1276
	vprold	$7, %zmm0, %zmm0	#, vect_x5_829.1276, vect_patt_3531.1279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm10, %zmm5	# vect_x2_891.1306, vect_patt_3498.1214, vect_x14_892.1307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm2, %zmm2	# vect_patt_3498.1214, vect_x9_858.1205, vect_x9_864.1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm15, %zmm10	# vect_x3_903.1326, vect_patt_3534.1274, vect_x15_904.1327
	vprold	$16, %zmm10, %zmm10	#, vect_x15_904.1327, vect_patt_3456.1330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_864.1215, vect_patt_3501.1209, vect_x4_865.1216
	vprold	$16, %zmm5, %zmm5	#, vect_x14_892.1307, vect_patt_3468.1310
	vprold	$7, %zmm16, %zmm16	#, vect_x4_865.1216, vect_patt_3495.1219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm8, %zmm8	# vect_patt_3531.1279, vect_x1_837.1256, vect_x1_879.1280
	vpxord	%zmm8, %zmm4, %zmm4	# vect_x1_879.1280, vect_patt_3510.1240, vect_x13_880.1281
	vprold	$16, %zmm4, %zmm4	#, vect_x13_880.1281, vect_patt_3480.1284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3456.1330, vect_x11_840.1301, vect_x11_906.1331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm11, %zmm17	# vect_patt_3468.1310, vect_x10_828.1275, vect_x10_894.1311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_906.1331, vect_patt_3507.1325, vect_x7_907.1332
	vprold	$12, %zmm1, %zmm1	#, vect_x7_907.1332, vect_patt_3453.1335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm17, %zmm14, %zmm14	# vect_x10_894.1311, vect_patt_3519.1305, vect_x6_895.1312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3495.1219, vect_x0_825.1190, vect_x0_867.1220
	vprold	$12, %zmm14, %zmm14	#, vect_x6_895.1312, vect_patt_3465.1315
	vpxord	%zmm12, %zmm13, %zmm12	# vect_patt_3522.1260, vect_x0_867.1220, vect_x12_868.1261
	vprold	$16, %zmm12, %zmm12	#, vect_x12_868.1261, vect_patt_3492.1264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3480.1284, vect_x9_864.1215, vect_x9_882.1285
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_882.1285, vect_patt_3531.1279, vect_x5_883.1286
	vprold	$12, %zmm0, %zmm0	#, vect_x5_883.1286, vect_patt_3477.1289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm6	# vect_patt_3453.1335, vect_x3_903.1326, vect_x3_909.1336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm15	# vect_patt_3465.1315, vect_x2_891.1306, vect_x2_897.1316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm10, %zmm10	# vect_x3_909.1336, vect_patt_3456.1330, vect_x15_910.1337
	vprold	$8, %zmm10, %zmm10	#, vect_x15_910.1337, vect_patt_3450.1340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm15, %zmm5, %zmm5	# vect_x2_897.1316, vect_patt_3468.1310, vect_x14_898.1317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm7, %zmm7	# vect_patt_3492.1264, vect_x8_852.1241, vect_x8_870.1265
	vprold	$8, %zmm5, %zmm5	#, vect_x14_898.1317, vect_patt_3462.1320
	vpxord	%zmm7, %zmm16, %zmm16	# vect_x8_870.1265, vect_patt_3495.1219, vect_x4_871.1266
	vprold	$12, %zmm16, %zmm16	#, vect_x4_871.1266, vect_patt_3489.1269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm8, %zmm8	# vect_patt_3477.1289, vect_x1_879.1280, vect_x1_885.1290
	vpxord	%zmm8, %zmm4, %zmm4	# vect_x1_885.1290, vect_patt_3480.1284, vect_x13_886.1291
	vprold	$8, %zmm4, %zmm4	#, vect_x13_886.1291, vect_patt_3474.1294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm3, %zmm3	# vect_patt_3450.1340, vect_x11_906.1331, vect_x11_912.1381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm17, %zmm17	# vect_patt_3462.1320, vect_x10_894.1311, vect_x10_900.1321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_912.1381, vect_patt_3453.1335, vect_x7_913.1382
	vprold	$7, %zmm1, %zmm1	#, vect_x7_913.1382, vect_patt_3447.1385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm17, %zmm14, %zmm14	# vect_x10_900.1321, vect_patt_3465.1315, vect_x6_901.1402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3489.1269, vect_x0_867.1220, vect_x0_873.1270
	vprold	$7, %zmm14, %zmm14	#, vect_x6_901.1402, vect_patt_3459.1405
	vpxord	%zmm13, %zmm12, %zmm12	# vect_x0_873.1270, vect_patt_3492.1264, vect_x12_874.1351
	vprold	$8, %zmm12, %zmm12	#, vect_x12_874.1351, vect_patt_3486.1354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm2, %zmm2	# vect_patt_3474.1294, vect_x9_882.1285, vect_x9_888.1295
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_888.1295, vect_patt_3477.1289, vect_x5_889.1296
	vprold	$7, %zmm0, %zmm0	#, vect_x5_889.1296, vect_patt_3471.1299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm15, %zmm9	# vect_patt_3447.1385, vect_x2_897.1316, vect_x2_939.1386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm8, %zmm11	# vect_patt_3459.1405, vect_x1_885.1290, vect_x1_927.1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm4, %zmm8	# vect_x2_939.1386, vect_patt_3474.1294, vect_x13_940.1387
	vprold	$16, %zmm8, %zmm8	#, vect_x13_940.1387, vect_patt_3420.1390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm7, %zmm7	# vect_patt_3486.1354, vect_x8_870.1265, vect_x8_876.1355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm11, %zmm12, %zmm4	# vect_x1_927.1406, vect_patt_3486.1354, vect_x12_928.1407
	vprold	$16, %zmm4, %zmm4	#, vect_x12_928.1407, vect_patt_3432.1410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm16, %zmm16	# vect_x8_876.1355, vect_patt_3489.1269, vect_x4_877.1356
	vprold	$7, %zmm16, %zmm16	#, vect_x4_877.1356, vect_patt_3483.1359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3471.1299, vect_x0_873.1270, vect_x0_915.1300
	vpxord	%zmm10, %zmm13, %zmm10	# vect_patt_3450.1340, vect_x0_915.1300, vect_x15_916.1341
	vprold	$16, %zmm10, %zmm10	#, vect_x15_916.1341, vect_patt_3444.1344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm7, %zmm15	# vect_patt_3420.1390, vect_x8_876.1355, vect_x8_942.1391
	vpxord	%zmm15, %zmm1, %zmm1	# vect_x8_942.1391, vect_patt_3447.1385, vect_x7_943.1392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm3, %zmm3	# vect_patt_3432.1410, vect_x11_912.1381, vect_x11_930.1411
	vprold	$12, %zmm1, %zmm1	#, vect_x7_943.1392, vect_patt_3417.1395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3483.1359, vect_x3_909.1336, vect_x3_951.1360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_930.1411, vect_patt_3459.1405, vect_x6_931.1412
	vprold	$12, %zmm14, %zmm14	#, vect_x6_931.1412, vect_patt_3429.1415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_951.1360, vect_patt_3462.1320, vect_x14_952.1361
	vprold	$16, %zmm5, %zmm5	#, vect_x14_952.1361, vect_patt_3408.1364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm17, %zmm17	# vect_patt_3444.1344, vect_x10_900.1321, vect_x10_918.1345
	vpxord	%zmm17, %zmm0, %zmm0	# vect_x10_918.1345, vect_patt_3471.1299, vect_x5_919.1346
	vprold	$12, %zmm0, %zmm0	#, vect_x5_919.1346, vect_patt_3441.1349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm12	# vect_patt_3417.1395, vect_x2_939.1386, vect_x2_945.1396
	vpxord	%zmm12, %zmm8, %zmm8	# vect_x2_945.1396, vect_patt_3420.1390, vect_x13_946.1397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm11, %zmm11	# vect_patt_3429.1415, vect_x1_927.1406, vect_x1_933.1416
	vprold	$8, %zmm8, %zmm8	#, vect_x13_946.1397, vect_patt_3414.1400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3408.1364, vect_x9_888.1295, vect_x9_954.1365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm11, %zmm4, %zmm4	# vect_x1_933.1416, vect_patt_3432.1410, vect_x12_934.1417
	vprold	$8, %zmm4, %zmm4	#, vect_x12_934.1417, vect_patt_3426.1420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_954.1365, vect_patt_3483.1359, vect_x4_955.1366
	vprold	$12, %zmm16, %zmm16	#, vect_x4_955.1366, vect_patt_3405.1369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm13	# vect_patt_3441.1349, vect_x0_915.1300, vect_x0_921.1350
	vpxord	%zmm13, %zmm10, %zmm10	# vect_x0_921.1350, vect_patt_3444.1344, vect_x15_922.1431
	vprold	$8, %zmm10, %zmm10	#, vect_x15_922.1431, vect_patt_3438.1434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm15, %zmm15	# vect_patt_3414.1400, vect_x8_942.1391, vect_x8_948.1401
	vpxord	%zmm15, %zmm1, %zmm1	# vect_x8_948.1401, vect_patt_3417.1395, vect_x7_949.1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm3, %zmm3	# vect_patt_3426.1420, vect_x11_930.1411, vect_x11_936.1461
	vprold	$7, %zmm1, %zmm1	#, vect_x7_949.1482, vect_patt_3411.1485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm6, %zmm6	# vect_patt_3405.1369, vect_x3_951.1360, vect_x3_957.1370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm14, %zmm14	# vect_x11_936.1461, vect_patt_3429.1415, vect_x6_937.1462
	vprold	$7, %zmm14, %zmm14	#, vect_x6_937.1462, vect_patt_3423.1465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm5, %zmm5	# vect_x3_957.1370, vect_patt_3408.1364, vect_x14_958.1371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm10, %zmm17, %zmm17	# vect_patt_3438.1434, vect_x10_918.1345, vect_x10_924.1435
	vpxord	%zmm17, %zmm0, %zmm0	# vect_x10_924.1435, vect_patt_3441.1349, vect_x5_925.1436
	vprold	$7, %zmm0, %zmm0	#, vect_x5_925.1436, vect_patt_3435.1439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm6, %zmm7	# vect_patt_3411.1485, vect_x3_957.1370, vect_x3_999.1486
	vprold	$8, %zmm5, %zmm6	#, vect_x14_958.1371, vect_patt_3402.1374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm12, %zmm9	# vect_patt_3423.1465, vect_x2_945.1396, vect_x2_987.1466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm11, %zmm11	# vect_patt_3435.1439, vect_x1_933.1416, vect_x1_975.1440
	vpxord	%zmm11, %zmm8, %zmm8	# vect_x1_975.1440, vect_patt_3414.1400, vect_x13_976.1441
	vprold	$16, %zmm8, %zmm8	#, vect_x13_976.1441, vect_patt_3384.1444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm6, %zmm5	# vect_x2_987.1466, vect_patt_3402.1374, vect_x14_988.1467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm6, %zmm2, %zmm2	# vect_patt_3402.1374, vect_x9_954.1365, vect_x9_960.1375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm7, %zmm10, %zmm6	# vect_x3_999.1486, vect_patt_3438.1434, vect_x15_1000.1487
	vprold	$16, %zmm6, %zmm6	#, vect_x15_1000.1487, vect_patt_3360.1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm16, %zmm16	# vect_x9_960.1375, vect_patt_3405.1369, vect_x4_961.1376
	vprold	$16, %zmm5, %zmm5	#, vect_x14_988.1467, vect_patt_3372.1470
	vprold	$7, %zmm16, %zmm16	#, vect_x4_961.1376, vect_patt_3399.1379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm2, %zmm2	# vect_patt_3384.1444, vect_x9_960.1375, vect_x9_978.1445
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_978.1445, vect_patt_3435.1439, vect_x5_979.1446
	vprold	$12, %zmm0, %zmm0	#, vect_x5_979.1446, vect_patt_3381.1449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm6, %zmm3, %zmm3	# vect_patt_3360.1490, vect_x11_936.1461, vect_x11_1002.1491
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_1002.1491, vect_patt_3411.1485, vect_x7_1003.1492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm17, %zmm10	# vect_patt_3372.1470, vect_x10_924.1435, vect_x10_990.1471
	vmovdqu32	-768(%rax), %zmm17	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 256B], _7667
	vprold	$12, %zmm1, %zmm1	#, vect_x7_1003.1492, vect_patt_3357.1495
	vpxord	%zmm10, %zmm14, %zmm14	# vect_x10_990.1471, vect_patt_3423.1465, vect_x6_991.1472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3399.1379, vect_x0_921.1350, vect_x0_963.1380
	vprold	$12, %zmm14, %zmm14	#, vect_x6_991.1472, vect_patt_3369.1475
	vpxord	%zmm4, %zmm13, %zmm4	# vect_patt_3426.1420, vect_x0_963.1380, vect_x12_964.1421
	vpermt2d	-704(%rax), %zmm25, %zmm17	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 320B], tmp8311, _7667
	vprold	$16, %zmm4, %zmm4	#, vect_x12_964.1421, vect_patt_3396.1424
	vmovdqa32	%zmm17, %zmm22	# _7667, _7725
	vpermt2d	%zmm23, %zmm25, %zmm22	#, tmp8311, _7725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm7, %zmm7	# vect_patt_3357.1495, vect_x3_999.1486, vect_x3_1005.1496
	vpxord	%zmm7, %zmm6, %zmm6	# vect_x3_1005.1496, vect_patt_3360.1490, vect_x15_1006.1497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm9, %zmm12	# vect_patt_3369.1475, vect_x2_987.1466, vect_x2_993.1476
	vprold	$8, %zmm6, %zmm6	#, vect_x15_1006.1497, vect_patt_3354.1500
	vpxord	%zmm12, %zmm5, %zmm5	# vect_x2_993.1476, vect_patt_3372.1470, vect_x14_994.1477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm15	# vect_patt_3396.1424, vect_x8_948.1401, vect_x8_966.1425
	vprold	$8, %zmm5, %zmm5	#, vect_x14_994.1477, vect_patt_3366.1480
	vpxord	%zmm15, %zmm16, %zmm16	# vect_x8_966.1425, vect_patt_3399.1379, vect_x4_967.1426
	vprold	$12, %zmm16, %zmm16	#, vect_x4_967.1426, vect_patt_3393.1429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm6, %zmm3, %zmm3	# vect_patt_3354.1500, vect_x11_1002.1491, vect_x11_1008.1536
	vpxord	%zmm3, %zmm1, %zmm1	# vect_x11_1008.1536, vect_patt_3357.1495, vect_x7_1009.1553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm10, %zmm10	# vect_patt_3366.1480, vect_x10_990.1471, vect_x10_996.1481
	vprold	$7, %zmm1, %zmm1	#, vect_x7_1009.1553, vect_patt_3351.1556
	vpxord	%zmm10, %zmm14, %zmm14	# vect_x10_996.1481, vect_patt_3369.1475, vect_x6_997.1531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm16, %zmm13, %zmm13	# vect_patt_3393.1429, vect_x0_963.1380, vect_x0_969.1430
	vprold	$7, %zmm14, %zmm14	#, vect_x6_997.1531, vect_patt_3363.1534
	vpxord	%zmm13, %zmm4, %zmm4	# vect_x0_969.1430, vect_patt_3396.1424, vect_x12_970.1537
	vprold	$8, %zmm4, %zmm4	#, vect_x12_970.1537, vect_patt_3390.1540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm12, %zmm9	# vect_patt_3351.1556, vect_x2_993.1476, vect_x2_1035.1557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm11, %zmm12	# vect_patt_3381.1449, vect_x1_975.1440, vect_x1_981.1450
	vpxord	%zmm12, %zmm8, %zmm8	# vect_x1_981.1450, vect_patt_3384.1444, vect_x13_982.1451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm14, %zmm12, %zmm11	# vect_patt_3363.1534, vect_x1_981.1450, vect_x1_1023.1535
	vprold	$8, %zmm8, %zmm12	#, vect_x13_982.1451, vect_patt_3378.1454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm15, %zmm15	# vect_patt_3390.1540, vect_x8_966.1425, vect_x8_972.1558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm4, %zmm11, %zmm4	# vect_patt_3390.1540, vect_x1_1023.1535, vect_x12_1024.1541
	vprold	$16, %zmm4, %zmm4	#, vect_x12_1024.1541, vect_patt_3336.1544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm9, %zmm12, %zmm8	# vect_x2_1035.1557, vect_patt_3378.1454, vect_x13_1036.1559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm2, %zmm2	# vect_patt_3378.1454, vect_x9_978.1445, vect_x9_984.1455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm15, %zmm16, %zmm12	# vect_x8_972.1558, vect_patt_3393.1429, vect_x4_973.1571
	vprold	$7, %zmm12, %zmm12	#, vect_x4_973.1571, vect_patt_3387.1574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm2, %zmm0, %zmm0	# vect_x9_984.1455, vect_patt_3381.1449, vect_x5_985.1456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm3, %zmm3	# vect_patt_3336.1544, vect_x11_1008.1536, vect_x11_1026.1545
	vprold	$16, %zmm8, %zmm8	#, vect_x13_1036.1559, vect_patt_3324.1562
	vprold	$7, %zmm0, %zmm0	#, vect_x5_985.1456, vect_patt_3375.1459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm7, %zmm7	# vect_patt_3387.1574, vect_x3_1005.1496, vect_x3_1047.1575
	vpxord	%zmm7, %zmm5, %zmm5	# vect_x3_1047.1575, vect_patt_3366.1480, vect_x14_1048.1576
	vprold	$16, %zmm5, %zmm5	#, vect_x14_1048.1576, vect_patt_3312.1579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3312.1579, vect_x9_984.1455, vect_x9_1050.1580
	vpxord	%zmm2, %zmm12, %zmm12	# vect_x9_1050.1580, vect_patt_3387.1574, vect_x4_1051.1581
	vprold	$12, %zmm12, %zmm12	#, vect_x4_1051.1581, vect_patt_3309.1584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm7, %zmm7	# vect_patt_3309.1584, vect_x3_1047.1575, vect_x3_1053.1585
	vpxord	%zmm7, %zmm5, %zmm5	# vect_x3_1053.1585, vect_patt_3312.1579, vect_x14_1054.1588
	vprold	$8, %zmm5, %zmm5	#, vect_x14_1054.1588, vect_patt_3306.1591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm5, %zmm2, %zmm2	# vect_patt_3306.1591, vect_x9_1050.1580, vect_x9_1056.1592
	vpxord	%zmm2, %zmm12, %zmm12	# vect_x9_1056.1592, vect_patt_3309.1584, vect_x4_1057.1593
	vmovdqa32	%zmm12, -816(%rbp)	# vect_x4_1057.1593, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm15, %zmm12	# vect_patt_3324.1562, vect_x8_972.1558, vect_x8_1038.1563
	vpxord	%zmm12, %zmm1, %zmm1	# vect_x8_1038.1563, vect_patt_3351.1556, vect_x7_1039.1564
	vprold	$12, %zmm1, %zmm1	#, vect_x7_1039.1564, vect_patt_3321.1567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm1, %zmm9, %zmm9	# vect_patt_3321.1567, vect_x2_1035.1557, vect_x2_1041.1568
	vpxord	%zmm9, %zmm8, %zmm8	# vect_x2_1041.1568, vect_patt_3324.1562, vect_x13_1042.1621
	vprold	$8, %zmm8, %zmm8	#, vect_x13_1042.1621, vect_patt_3318.1624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm8, %zmm12, %zmm15	# vect_patt_3318.1624, vect_x8_1038.1563, vect_x8_1044.1625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm3, %zmm14, %zmm12	# vect_x11_1026.1545, vect_patt_3363.1534, vect_x6_1027.1546
	vprold	$12, %zmm12, %zmm12	#, vect_x6_1027.1546, vect_patt_3333.1549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm15, %zmm1, %zmm1	#, vect_patt_3321.1567, vect_x7_1045.1626
	vmovdqa32	%zmm15, -560(%rbp)	# vect_x8_1044.1625, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vprold	$7, %zmm1, %zmm1	#, vect_x7_1045.1626, vect_patt_3315.1629_7794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm12, %zmm11, %zmm11	# vect_patt_3333.1549, vect_x1_1023.1535, vect_x1_1029.1550
	vpxord	%zmm11, %zmm4, %zmm4	# vect_x1_1029.1550, vect_patt_3336.1544, vect_x12_1030.1610
	vprold	$8, %zmm4, %zmm4	#, vect_x12_1030.1610, vect_patt_3330.1613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm4, %zmm3, %zmm3	# vect_patt_3330.1613, vect_x11_1026.1545, vect_x11_1032.1614
	vpxord	%zmm3, %zmm12, %zmm14	# vect_x11_1032.1614, vect_patt_3333.1549, vect_x6_1033.1615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm13, %zmm12	# vect_patt_3375.1459, vect_x0_969.1430, vect_x0_1011.1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa32	%zmm14, -880(%rbp)	# vect_x6_1033.1615, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%zmm6, %zmm12, %zmm6	# vect_patt_3354.1500, vect_x0_1011.1460, vect_x15_1012.1501
	vmovdqu32	-896(%rax), %zmm14	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 128B], _7666
	vprold	$16, %zmm6, %zmm6	#, vect_x15_1012.1501, vect_patt_3348.1504
	vpermt2d	-832(%rax), %zmm25, %zmm14	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 192B], tmp8311, _7666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm6, %zmm10, %zmm10	# vect_patt_3348.1504, vect_x10_996.1481, vect_x10_1014.1505
	vpxord	%zmm10, %zmm0, %zmm0	# vect_x10_1014.1505, vect_patt_3375.1459, vect_x5_1015.1506
	vprold	$12, %zmm0, %zmm0	#, vect_x5_1015.1506, vect_patt_3345.1509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm0, %zmm12, %zmm12	# vect_patt_3345.1509, vect_x0_1011.1460, vect_x0_1017.1510
	vmovdqa32	%zmm12, -304(%rbp)	# vect_x0_1017.1510, %sfp
	vpxord	%zmm12, %zmm6, %zmm6	#, vect_patt_3348.1504, vect_x15_1018.1599
	vprold	$8, %zmm6, %zmm6	#, vect_x15_1018.1599, vect_patt_3342.1602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%zmm6, %zmm10, %zmm10	# vect_patt_3342.1602, vect_x10_1014.1505, vect_x10_1020.1603
	vpxord	%zmm10, %zmm0, %zmm0	# vect_x10_1020.1603, vect_patt_3345.1509, vect_x5_1021.1604
	vmovdqa32	%zmm0, -496(%rbp)	# vect_x5_1021.1604, %sfp
	vmovdqu32	-1024(%rax), %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927], _7665
	vpermt2d	-960(%rax), %zmm25, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 64B], tmp8311, _7665
	vmovdqa32	%zmm0, %zmm12	# _7665, _7665
	vmovdqu32	-512(%rax), %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 512B], _7669
	vmovdqa32	%zmm12, %zmm19	# _7665, _7724
	vpermt2d	-448(%rax), %zmm25, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 576B], tmp8311, _7669
	vpermt2d	%zmm14, %zmm25, %zmm19	#, tmp8311, _7724
	vmovdqa32	%zmm0, %zmm13	# _7669, _7669
	vmovdqa32	%zmm19, %zmm15	# _7724, _7724
	vmovdqu32	-384(%rax), %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 640B], _7670
	vmovdqa32	%zmm13, %zmm18	# _7669, _7726
	vpermt2d	-320(%rax), %zmm25, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 704B], tmp8311, _7670
	vmovdqu32	-256(%rax), %zmm16	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 768B], _7671
	vmovdqu32	-128(%rax), %zmm20	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 896B], _7672
	vmovdqa32	%zmm14, -368(%rbp)	# _7666, %sfp
	vpermt2d	%zmm0, %zmm25, %zmm18	# _7670, tmp8311, _7726
	vpermt2d	%zmm0, %zmm24, %zmm13	# _7670, tmp8312, _7675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vpaddd	-2032(%rbp), %zmm1, %zmm1	# %sfp, vect_patt_3315.1629_7794, vect__1080.1630_7795
	vmovdqa32	%zmm23, -432(%rbp)	# _7668, %sfp
	vpermt2d	-192(%rax), %zmm25, %zmm16	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 832B], tmp8311, _7671
	vpermt2d	-64(%rax), %zmm25, %zmm20	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 960B], tmp8311, _7672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpaddd	-2224(%rbp), %zmm3, %zmm3	# %sfp, vect_x11_1032.1614, vect__1092.1638_7829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vpaddd	-2416(%rbp), %zmm6, %zmm6	# %sfp, vect_patt_3342.1602, vect__1104.1646_7852
	vmovdqa32	%zmm16, %zmm19	# _7671, _7727
	vpermt2d	-368(%rbp), %zmm24, %zmm12	# %sfp, tmp8312, _7673
	vpermt2d	%zmm20, %zmm25, %zmm19	# _7672, tmp8311, _7727
	vpermt2d	%zmm20, %zmm24, %zmm16	# _7672, tmp8312, _7676
	vpermt2d	-432(%rbp), %zmm24, %zmm17	# %sfp, tmp8312, _7674
	vmovdqu32	-896(%rax), %zmm20	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 128B], _7629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpaddd	-2288(%rbp), %zmm8, %zmm8	# %sfp, vect_patt_3318.1624, vect__1098.1642_7842
	vmovdqa32	%zmm19, %zmm21	# _7727, _7727
	vmovdqa32	%zmm15, %zmm19	# _7724, _7796
	vpermt2d	%zmm22, %zmm25, %zmm19	# _7725, tmp8311, _7796
	vpermt2d	%zmm22, %zmm24, %zmm15	# _7725, tmp8312, _7728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpaddd	-2096(%rbp), %zmm2, %zmm2	# %sfp, vect_x9_1056.1592, vect__1086.1634_7819
	vmovdqu32	-640(%rax), %zmm22	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 384B], _7631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpaddd	-2480(%rbp), %zmm7, %zmm7	# %sfp, vect_x3_1053.1585, vect__1068.1586_7723
	vmovdqa32	%zmm19, %zmm14	# _7796, _7796
	vmovdqa32	%zmm18, %zmm19	# _7726, _7797
	vpermt2d	%zmm21, %zmm25, %zmm19	# _7727, tmp8311, _7797
	vpermt2d	%zmm21, %zmm24, %zmm18	# _7727, tmp8312, _7729
	vpermt2d	-832(%rax), %zmm24, %zmm20	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 192B], tmp8312, _7629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpaddd	-2544(%rbp), %zmm11, %zmm11	# %sfp, vect_x1_1029.1550, vect__1062.1551_7664
	vmovdqa32	%zmm19, %zmm23	# _7797, _7797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vmovdqa32	%zmm14, %zmm19	# _7796, _7853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vpermt2d	%zmm23, %zmm24, %zmm14	# _7797, tmp8312, _7798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vpermt2d	%zmm23, %zmm25, %zmm19	# _7797, tmp8311, _7853
	vmovdqu32	-768(%rax), %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 256B], _7630
	vpermt2d	-576(%rax), %zmm24, %zmm22	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 448B], tmp8312, _7631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vpxord	%zmm14, %zmm1, %zmm14	# _7798, vect__1080.1630_7795, vect__1082.1631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vmovdqa32	%zmm15, %zmm1	# _7728, _7830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vpxord	%zmm19, %zmm6, %zmm19	# _7853, vect__1104.1646_7852, vect__1106.1647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpermt2d	%zmm18, %zmm25, %zmm1	# _7729, tmp8311, _7830
	vmovdqa32	%zmm13, %zmm6	# _7675, _7765
	vpermt2d	%zmm16, %zmm24, %zmm13	# _7676, tmp8312, _7678
	vpxord	%zmm1, %zmm3, %zmm3	# _7830, vect__1092.1638_7829, vect__1094.1639
	vmovdqa32	%zmm12, %zmm1	# _7673, _7764
	vpermt2d	%zmm16, %zmm25, %zmm6	# _7676, tmp8311, _7765
	vpermt2d	%zmm17, %zmm25, %zmm1	# _7674, tmp8311, _7764
	vpermt2d	%zmm17, %zmm24, %zmm12	# _7674, tmp8312, _7677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpermt2d	%zmm18, %zmm24, %zmm15	# _7729, tmp8312, _7730
	vmovdqu32	-384(%rax), %zmm18	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 640B], _7633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vmovdqa32	%zmm1, %zmm0	# _7764, _7843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpermt2d	%zmm6, %zmm24, %zmm1	# _7765, tmp8312, _7766
	vpermt2d	-704(%rax), %zmm24, %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 320B], tmp8312, _7630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpermt2d	%zmm6, %zmm25, %zmm0	# _7765, tmp8311, _7843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpxord	%zmm15, %zmm7, %zmm7	# _7730, vect__1068.1586_7723, vect__1070.1587
	vmovdqu32	-512(%rax), %zmm6	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 512B], _7632
	vmovdqa32	%zmm23, %zmm15	# _7630, _7630
	vpermt2d	-320(%rax), %zmm24, %zmm18	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 704B], tmp8312, _7633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpxord	%zmm0, %zmm8, %zmm8	# _7843, vect__1098.1642_7842, vect__1100.1643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vprold	$7, -496(%rbp), %zmm0	#, %sfp, vect_patt_3339.1607_7762
	vpermt2d	-448(%rax), %zmm24, %zmm6	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 576B], tmp8312, _7632
	vmovdqa32	%zmm6, %zmm16	# _7632, _7702
	vpaddd	-1904(%rbp), %zmm0, %zmm0	# %sfp, vect_patt_3339.1607_7762, vect__1074.1608_7763
	vpermt2d	%zmm18, %zmm25, %zmm16	#, tmp8311, _7702
	vmovdqa32	%zmm16, %zmm21	# _7702, _7782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpxord	%zmm1, %zmm0, %zmm0	# _7766, vect__1074.1608_7763, vect__1076.1609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vmovdqa32	%zmm12, %zmm1	# _7677, _7820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpermt2d	%zmm13, %zmm24, %zmm12	# _7678, tmp8312, _7679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpermt2d	%zmm13, %zmm25, %zmm1	# _7678, tmp8311, _7820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpxord	%zmm12, %zmm11, %zmm11	# _7679, vect__1062.1551_7664, vect__1064.1552
	vmovdqu32	-256(%rax), %zmm13	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 768B], _7634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpxord	%zmm1, %zmm2, %zmm2	# _7820, vect__1086.1634_7819, vect__1088.1635
	vmovdqu32	-1024(%rax), %zmm1	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927], _7628
	vpermt2d	-192(%rax), %zmm24, %zmm13	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 832B], tmp8312, _7634
	vpermt2d	-960(%rax), %zmm24, %zmm1	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 64B], tmp8312, _7628
	vmovdqu32	-128(%rax), %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 896B], _7635
	vmovdqa32	%zmm20, -368(%rbp)	# _7629, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpaddd	-2608(%rbp), %zmm9, %zmm9	# %sfp, vect_x2_1041.1568, vect__1065.1569_7699
	vmovdqa32	%zmm18, -496(%rbp)	# _7633, %sfp
	vmovdqa32	%zmm1, %zmm17	# _7628, _7700
	vpermt2d	-368(%rbp), %zmm24, %zmm1	# %sfp, tmp8312, _7636
	vpermt2d	%zmm20, %zmm25, %zmm17	#, tmp8311, _7700
	vpermt2d	-64(%rax), %zmm24, %zmm23	# MEM <vector(16) unsigned int> [(char * {ref-all})_5927 + 960B], tmp8312, _7635
	vmovdqa32	%zmm22, -432(%rbp)	# _7631, %sfp
	vpermt2d	-496(%rbp), %zmm24, %zmm6	# %sfp, tmp8312, _7638
	vmovdqa32	%zmm17, %zmm12	# _7700, _7700
	vmovdqa32	%zmm15, %zmm17	# _7630, _7701
	vpermt2d	-432(%rbp), %zmm24, %zmm15	# %sfp, tmp8312, _7637
	vpermt2d	%zmm22, %zmm25, %zmm17	#, tmp8311, _7701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vpaddd	-2352(%rbp), %zmm5, %zmm22	# %sfp, vect_patt_3306.1591, vect__1101.1644_7848
	vmovdqa32	%zmm17, %zmm20	# _7701, _7701
	vmovdqa32	%zmm13, %zmm17	# _7634, _7703
	vpermt2d	%zmm23, %zmm24, %zmm13	# _7635, tmp8312, _7639
	vpermt2d	%zmm23, %zmm25, %zmm17	# _7635, tmp8311, _7703
	vmovdqa32	%zmm17, %zmm18	# _7703, _7703
	vmovdqa32	%zmm12, %zmm17	# _7700, _7781
	vpermt2d	%zmm20, %zmm24, %zmm12	# _7701, tmp8312, _7704
	vpermt2d	%zmm20, %zmm25, %zmm17	# _7701, tmp8311, _7781
	vpermt2d	%zmm18, %zmm25, %zmm21	# _7703, tmp8311, _7782
	vpermt2d	%zmm18, %zmm24, %zmm16	# _7703, tmp8312, _7705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vmovdqa32	%zmm17, %zmm5	# _7781, _7849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpermt2d	%zmm21, %zmm24, %zmm17	# _7782, tmp8312, _7783
	vmovdqa32	%zmm6, %zmm20	# _7638, _7750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vpermt2d	%zmm21, %zmm25, %zmm5	# _7782, tmp8311, _7849
	vpermt2d	%zmm13, %zmm25, %zmm20	# _7639, tmp8311, _7750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovdqa32	-240(%rbp), %zmm21	# %sfp, vect_vec_iv_.64
	vpermt2d	%zmm13, %zmm24, %zmm6	# _7639, tmp8312, _7641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vpxord	%zmm5, %zmm22, %zmm5	# _7849, vect__1101.1644_7848, vect__1103.1645
	vmovdqa32	%zmm5, %zmm22	# vect__1103.1645, _7855
	vpermt2d	%zmm19, %zmm29, %zmm5	# vect__1106.1647, tmp8314, _7856
	vpermt2d	%zmm19, %zmm30, %zmm22	# vect__1106.1647, tmp8313, _7855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vprold	$7, -880(%rbp), %zmm19	#, %sfp, vect_patt_3327.1618_7779
	vpaddd	-1968(%rbp), %zmm19, %zmm19	# %sfp, vect_patt_3327.1618_7779, vect__1077.1619_7780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpxord	%zmm17, %zmm19, %zmm19	# _7783, vect__1077.1619_7780, vect__1079.1620
	vmovdqa32	%zmm19, %zmm17	# vect__1079.1620, _7800
	vpermt2d	%zmm14, %zmm29, %zmm19	# vect__1082.1631, tmp8314, _7801
	vpermt2d	%zmm14, %zmm30, %zmm17	# vect__1082.1631, tmp8313, _7800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vpaddd	-2160(%rbp), %zmm10, %zmm14	# %sfp, vect_x10_1020.1603, vect__1089.1636_7825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vmovdqa32	%zmm12, %zmm10	# _7704, _7826
	vpermt2d	%zmm16, %zmm25, %zmm10	# _7705, tmp8311, _7826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpermt2d	%zmm16, %zmm24, %zmm12	# _7705, tmp8312, _7706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpaddd	%zmm21, %zmm4, %zmm16	# vect_vec_iv_.64, vect_patt_3330.1613, vect__1095.1640_7838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vpxord	%zmm10, %zmm14, %zmm10	# _7826, vect__1089.1636_7825, vect__1091.1637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpxord	%zmm12, %zmm9, %zmm9	# _7706, vect__1065.1569_7699, vect__1067.1570
	vmovdqa32	%zmm10, %zmm14	# vect__1091.1637, _7832
	vpermt2d	%zmm3, %zmm29, %zmm10	# vect__1094.1639, tmp8314, _7833
	vpermt2d	%zmm3, %zmm30, %zmm14	# vect__1094.1639, tmp8313, _7832
	vmovdqa32	%zmm9, %zmm3	# vect__1067.1570, _7732
	vpermt2d	%zmm7, %zmm29, %zmm9	# vect__1070.1587, tmp8314, _7733
	vpermt2d	%zmm7, %zmm30, %zmm3	# vect__1070.1587, tmp8313, _7732
	vmovdqa32	%zmm1, %zmm7	# _7636, _7749
	vpermt2d	%zmm15, %zmm24, %zmm1	# _7637, tmp8312, _7640
	vpermt2d	%zmm15, %zmm25, %zmm7	# _7637, tmp8311, _7749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vmovdqa32	%zmm1, %zmm13	# _7640, _7816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vmovdqa32	-560(%rbp), %zmm15	# %sfp, vect_x8_1044.1625
	vpaddd	-688(%rbp), %zmm15, %zmm15	# %sfp, vect_x8_1044.1625, vect__1083.1632_7815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovdqa32	%zmm7, %zmm4	# _7749, _7839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vpermt2d	%zmm6, %zmm25, %zmm13	# _7641, tmp8311, _7816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vpermt2d	%zmm20, %zmm24, %zmm7	# _7750, tmp8312, _7751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpermt2d	%zmm20, %zmm25, %zmm4	# _7750, tmp8311, _7839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vpxord	%zmm13, %zmm15, %zmm13	# _7816, vect__1083.1632_7815, vect__1085.1633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpermt2d	%zmm6, %zmm24, %zmm1	# _7641, tmp8312, _7642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpxord	%zmm4, %zmm16, %zmm4	# _7839, vect__1095.1640_7838, vect__1097.1641
	vmovdqa32	%zmm13, %zmm15	# vect__1085.1633, _7822
	vpermt2d	%zmm2, %zmm29, %zmm13	# vect__1088.1635, tmp8314, _7823
	vmovdqa32	%zmm4, %zmm16	# vect__1097.1641, _7845
	vpermt2d	%zmm8, %zmm29, %zmm4	# vect__1100.1643, tmp8314, _7846
	vpermt2d	%zmm2, %zmm30, %zmm15	# vect__1088.1635, tmp8313, _7822
	vmovdqa32	%zmm4, %zmm18	# _7846, _7859
	vpermt2d	%zmm5, %zmm27, %zmm4	# _7856, tmp8316, _7860
	vmovdqa32	%zmm15, %zmm2	# _7822, _7834
	vpermt2d	%zmm5, %zmm28, %zmm18	# _7856, tmp8315, _7859
	vpermt2d	%zmm14, %zmm28, %zmm2	# _7832, tmp8315, _7834
	vpermt2d	%zmm14, %zmm27, %zmm15	# _7832, tmp8316, _7835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vprold	$7, -816(%rbp), %zmm5	#, %sfp, vect_patt_3303.1596_7747
	vmovdqa32	%zmm13, %zmm14	# _7823, _7836
	vpermt2d	%zmm10, %zmm27, %zmm13	# _7833, tmp8316, _7837
	vpermt2d	%zmm8, %zmm30, %zmm16	# vect__1100.1643, tmp8313, _7845
	vmovdqa32	%zmm16, %zmm8	# _7845, _7857
	vpermt2d	%zmm10, %zmm28, %zmm14	# _7833, tmp8315, _7836
	vmovdqa32	%zmm2, %zmm10	# _7834, _7861
	vpaddd	-624(%rbp), %zmm5, %zmm5	# %sfp, vect_patt_3303.1596_7747, vect__1071.1597_7748
	vpermt2d	%zmm22, %zmm28, %zmm8	# _7855, tmp8315, _7857
	vpermt2d	%zmm22, %zmm27, %zmm16	# _7855, tmp8316, _7858
	vpermt2d	%zmm8, %zmm31, %zmm2	# _7857, tmp8318, _7862
	vpermt2d	%zmm8, %zmm26, %zmm10	# _7857, tmp8317, _7861
	vmovdqa32	%zmm15, %zmm8	# _7835, _7863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vpxord	%zmm7, %zmm5, %zmm5	# _7751, vect__1071.1597_7748, vect__1073.1598
	vpermt2d	%zmm16, %zmm26, %zmm8	# _7858, tmp8317, _7863
	vpermt2d	%zmm16, %zmm31, %zmm15	# _7858, tmp8318, _7864
	vmovdqa32	%zmm5, %zmm7	# vect__1073.1598, _7768
	vpermt2d	%zmm0, %zmm29, %zmm5	# vect__1076.1609, tmp8314, _7769
	vmovdqa32	%zmm14, %zmm16	# _7836, _7865
	vpermt2d	%zmm0, %zmm30, %zmm7	# vect__1076.1609, tmp8313, _7768
	vmovdqa32	%zmm5, %zmm20	# _7769, _7804
	vpermt2d	%zmm19, %zmm27, %zmm5	# _7801, tmp8316, _7805
	vmovdqa32	%zmm7, %zmm0	# _7768, _7802
	vpermt2d	%zmm17, %zmm27, %zmm7	# _7800, tmp8316, _7803
	vpermt2d	%zmm19, %zmm28, %zmm20	# _7801, tmp8315, _7804
	vpermt2d	%zmm17, %zmm28, %zmm0	# _7800, tmp8315, _7802
	vmovdqa32	%zmm13, %zmm17	# _7837, _7867
	vpermt2d	%zmm4, %zmm31, %zmm13	# _7860, tmp8318, _7868
	vpermt2d	%zmm4, %zmm26, %zmm17	# _7860, tmp8317, _7867
	vpermt2d	%zmm18, %zmm26, %zmm16	# _7859, tmp8317, _7865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovdqa32	-304(%rbp), %zmm4	# %sfp, vect_x0_1017.1510
	vpaddd	-2672(%rbp), %zmm4, %zmm4	# %sfp, vect_x0_1017.1510, vect__1059.1511_7594
	vpermt2d	%zmm18, %zmm31, %zmm14	# _7859, tmp8318, _7866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpxord	%zmm1, %zmm4, %zmm4	# _7642, vect__1059.1511_7594, vect__1061.1530
	vmovdqa32	%zmm4, %zmm1	# vect__1061.1530, _7681
	vpermt2d	%zmm11, %zmm29, %zmm4	# vect__1064.1552, tmp8314, _7682
	vpermt2d	%zmm11, %zmm30, %zmm1	# vect__1064.1552, tmp8313, _7681
	vmovdqa32	%zmm1, %zmm6	# _7681, _7734
	vpermt2d	%zmm3, %zmm27, %zmm1	# _7732, tmp8316, _7735
	vpermt2d	%zmm3, %zmm28, %zmm6	# _7732, tmp8315, _7734
	vmovdqa32	%zmm4, %zmm3	# _7682, _7736
	vpermt2d	%zmm9, %zmm27, %zmm4	# _7733, tmp8316, _7737
	vpermt2d	%zmm9, %zmm28, %zmm3	# _7733, tmp8315, _7736
	vmovdqa32	%zmm6, %zmm9	# _7734, _7806
	vmovdqa32	%zmm4, %zmm11	# _7737, _7812
	vpermt2d	%zmm0, %zmm26, %zmm9	# _7802, tmp8317, _7806
	vpermt2d	%zmm0, %zmm31, %zmm6	# _7802, tmp8318, _7807
	vmovdqa32	%zmm1, %zmm0	# _7735, _7808
	vpermt2d	%zmm7, %zmm26, %zmm0	# _7803, tmp8317, _7808
	vpermt2d	%zmm5, %zmm26, %zmm11	# _7805, tmp8317, _7812
	vpermt2d	%zmm5, %zmm31, %zmm4	# _7805, tmp8318, _7813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vshufi32x4	$68, %zmm10, %zmm9, %zmm5	#, _7861, _7806, _7869
	vpermt2d	%zmm7, %zmm31, %zmm1	# _7803, tmp8318, _7809
	vmovdqa32	%zmm3, %zmm7	# _7736, _7810
	vmovdqu32	%zmm5, -1024(%rdx)	# _7869, MEM <vector(16) unsigned int> [(char * {ref-all})_5911]
	vshufi32x4	$68, %zmm2, %zmm6, %zmm5	#, _7862, _7807, _7871
	vshufi32x4	$238, %zmm2, %zmm6, %zmm6	#, _7862, _7807, _7872
	vshufi32x4	$68, %zmm8, %zmm0, %zmm2	#, _7863, _7808, _7873
	vshufi32x4	$238, %zmm8, %zmm0, %zmm0	#, _7863, _7808, _7874
	vpermt2d	%zmm20, %zmm26, %zmm7	# _7804, tmp8317, _7810
	vpermt2d	%zmm20, %zmm31, %zmm3	# _7804, tmp8318, _7811
	vmovdqu32	%zmm6, -832(%rdx)	# _7872, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 192B]
	vmovdqu32	%zmm0, -704(%rdx)	# _7874, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 320B]
	vshufi32x4	$68, %zmm15, %zmm1, %zmm0	#, _7864, _7809, _7875
	vshufi32x4	$238, %zmm10, %zmm9, %zmm9	#, _7861, _7806, _7870
	vshufi32x4	$238, %zmm15, %zmm1, %zmm1	#, _7864, _7809, _7876
	vmovdqu32	%zmm0, -640(%rdx)	# _7875, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 384B]
	vshufi32x4	$68, %zmm16, %zmm7, %zmm0	#, _7865, _7810, _7877
	vshufi32x4	$238, %zmm16, %zmm7, %zmm7	#, _7865, _7810, _7878
	vmovdqu32	%zmm0, -512(%rdx)	# _7877, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 512B]
	vshufi32x4	$68, %zmm14, %zmm3, %zmm0	#, _7866, _7811, _7879
	vshufi32x4	$238, %zmm14, %zmm3, %zmm3	#, _7866, _7811, _7880
	vmovdqu32	%zmm0, -384(%rdx)	# _7879, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 640B]
	vshufi32x4	$68, %zmm17, %zmm11, %zmm0	#, _7867, _7812, _7881
	vshufi32x4	$238, %zmm17, %zmm11, %zmm11	#, _7867, _7812, _7882
	vmovdqu32	%zmm1, -576(%rdx)	# _7876, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 448B]
	vmovdqu32	%zmm7, -448(%rdx)	# _7878, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 576B]
	vmovdqu32	%zmm9, -960(%rdx)	# _7870, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 64B]
	vmovdqu32	%zmm5, -896(%rdx)	# _7871, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 128B]
	vmovdqu32	%zmm2, -768(%rdx)	# _7873, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 256B]
	vmovdqu32	%zmm3, -320(%rdx)	# _7880, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 704B]
	vmovdqu32	%zmm0, -256(%rdx)	# _7881, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 768B]
	vmovdqa64	-752(%rbp), %zmm7	# %sfp, vect_vec_iv_.1651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vpaddd	-2736(%rbp), %zmm21, %zmm6	# %sfp, vect_vec_iv_.64, vect_vec_iv_.64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vshufi32x4	$68, %zmm13, %zmm4, %zmm0	#, _7868, _7813, _7883
	vshufi32x4	$238, %zmm13, %zmm4, %zmm4	#, _7868, _7813, _7884
	vmovdqu32	%zmm0, -128(%rdx)	# _7883, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 896B]
	vmovdqa64	%zmm7, %zmm1	# vect_vec_iv_.1651, vect_vec_iv_.1651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vpaddq	-2800(%rbp), %zmm7, %zmm7	# %sfp, vect_vec_iv_.1651, vect_vec_iv_.1651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vmovdqu32	%zmm11, -192(%rdx)	# _7882, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 832B]
	vmovdqu32	%zmm4, -64(%rdx)	# _7884, MEM <vector(16) unsigned int> [(char * {ref-all})_5911 + 960B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vmovdqa32	%zmm6, -240(%rbp)	# vect_vec_iv_.64, %sfp
	vmovdqa64	%zmm7, -752(%rbp)	# vect_vec_iv_.1651, %sfp
	cmpq	%rax, %rcx	# ivtmp.3295, _5893
	jne	.L8	#,
	testb	$15, %dil	#, niters.59
	je	.L62	#,
	movq	%rdi, %rax	# niters.59, niters.59
	movq	%r8, %rdx	# _1328, _1328
	andq	$-16, %rax	#, niters.59
	movq	%rax, %rbx	# niters_vector_mult_vf.61, tmp.1657
	subq	%rax, %rdx	# niters_vector_mult_vf.61, _1328
	salq	$6, %rbx	#, tmp.1657
	movq	%rbx, -304(%rbp)	# tmp.1657, %sfp
	leal	1(%rax), %ebx	#, tmp.1656
	movl	%ebx, -240(%rbp)	# tmp.1656, %sfp
	cmpq	$6, %rdx	#, _7936
	jbe	.L14	#,
	leaq	1(%rdx), %rdi	#, niters.59
.L7:
	vpbroadcastd	-240(%rbp), %ymm6	# %sfp, tmp6573
	salq	$6, %rax	#, _10413
	vpaddd	.LC20(%rip), %ymm6, %ymm27	#, tmp6573, _8947
	vpbroadcastd	-960(%rbp), %ymm8	# %sfp, tmp6575
	leaq	(%r14,%rax), %rdx	#, vectp_plaintext.3107
	vpbroadcastd	-152(%rbp), %ymm1	# %sfp, tmp6572
	vmovdqa	%ymm6, -1712(%rbp)	# tmp6573, %sfp
	vpbroadcastd	-148(%rbp), %ymm0	# %sfp, tmp6571
	vpbroadcastd	-952(%rbp), %ymm12	# %sfp, tmp6578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm8, %ymm27, %ymm6	# tmp6575, _8947, vect_x12_5128.1659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa	%ymm1, -816(%rbp)	# tmp6572, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-896(%rbp), %ymm3	# %sfp, _9030
	vpbroadcastd	-956(%rbp), %ymm4	# %sfp, tmp6577
	vprold	$16, %ymm6, %ymm6	#, vect_x12_5128.1659, vect_patt_2378.1662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa	%ymm0, -752(%rbp)	# tmp6571, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-900(%rbp), %ymm9	# %sfp, _9012
	vpbroadcastd	-948(%rbp), %ymm2	# %sfp, tmp6576
	addq	-160(%rbp), %rax	# %sfp, vectp_out.3243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	vmovdqu32	96(%rdx), %ymm28	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 96B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-968(%rbp), %ymm13	# %sfp, _8964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	vmovdqu32	64(%rdx), %ymm21	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 64B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 64B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-884(%rbp), %ymm16	# %sfp, _8984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-892(%rbp), %ymm14	# %sfp, _8963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm6, %ymm7	#, vect_patt_2378.1662, vect_x8_5130.1663
	vpxord	%ymm0, %ymm7, %ymm1	#, vect_x8_5130.1663, vect_x4_5131.1664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-928(%rbp), %ymm0	# %sfp, _9029
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5131.1664, vect_patt_2375.1667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2375.1667, tmp6575, vect_x0_5133.1668
	vpxord	%ymm8, %ymm6, %ymm6	# vect_x0_5133.1668, vect_patt_2378.1662, vect_x12_5134.1680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp6576, vect_x0_5133.1668, vect_x0_5139.1669
	vprold	$8, %ymm6, %ymm6	#, vect_x12_5134.1680, vect_patt_2372.1683
	vpxord	%ymm8, %ymm13, %ymm13	# vect_x0_5139.1669, _8964, vect_x15_5140.1670
	vprold	$16, %ymm13, %ymm13	#, vect_x15_5140.1670, vect_patt_2366.1673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm12, %ymm6, %ymm5	# tmp6578, vect_patt_2372.1683, vect_x12_5151.1721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm7, %ymm6	# vect_patt_2372.1683, vect_x8_5130.1663, vect_x8_5136.1684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-904(%rbp), %ymm7	# %sfp, _9011
	vprold	$16, %ymm5, %ymm5	#, vect_x12_5151.1721, vect_patt_2354.1724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm6, %ymm11	# tmp6577, vect_x8_5136.1684, vect_x8_5162.1710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm6, %ymm1, %ymm1	# vect_x8_5136.1684, vect_patt_2375.1667, vect_x4_5137.1685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-964(%rbp), %ymm6	# %sfp, _8986
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5137.1685, vect_patt_2369.1688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5162.1710, _9012, vect_x7_5163.1711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm13, %ymm14, %ymm14	# vect_patt_2366.1673, _8963, vect_x10_5142.1674
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5163.1711, vect_patt_2342.1714
	vpxord	%ymm14, %ymm2, %ymm2	# vect_x10_5142.1674, tmp6576, vect_x5_5143.1675
	vprold	$12, %ymm2, %ymm2	#, vect_x5_5143.1675, vect_patt_2363.1678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm3, %ymm3	# vect_patt_2354.1724, _9030, vect_x11_5153.1725
	vpxord	%ymm3, %ymm0, %ymm0	# vect_x11_5153.1725, _9029, vect_x6_5154.1726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm6, %ymm6	# vect_patt_2369.1688, _8986, vect_x3_5171.1689
	vprold	$12, %ymm0, %ymm0	#, vect_x6_5154.1726, vect_patt_2351.1729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm7, %ymm7	# vect_patt_2342.1714, _9011, vect_x2_5165.1715
	vpxord	%ymm7, %ymm4, %ymm4	# vect_x2_5165.1715, tmp6577, vect_x13_5166.1716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm8, %ymm8	# vect_patt_2363.1678, vect_x0_5139.1669, vect_x0_5145.1679
	vprold	$8, %ymm4, %ymm4	#, vect_x13_5166.1716, vect_patt_2339.1719
	vpxord	%ymm8, %ymm13, %ymm13	# vect_x0_5145.1679, vect_patt_2366.1673, vect_x15_5146.1745
	vprold	$8, %ymm13, %ymm13	#, vect_x15_5146.1745, vect_patt_2360.1748
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm12, %ymm12	# vect_patt_2351.1729, tmp6578, vect_x1_5156.1730
	vpxord	%ymm12, %ymm5, %ymm5	# vect_x1_5156.1730, vect_patt_2354.1724, vect_x12_5157.1731
	vprold	$8, %ymm5, %ymm5	#, vect_x12_5157.1731, vect_patt_2348.1734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_2339.1719, vect_x8_5162.1710, vect_x8_5168.1720
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5168.1720, vect_patt_2342.1714, vect_x7_5169.1796
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5169.1796, vect_patt_2336.1799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm3, %ymm3	# vect_patt_2348.1734, vect_x11_5153.1725, vect_x11_5159.1775
	vpxord	%ymm3, %ymm0, %ymm0	# vect_x11_5159.1775, vect_patt_2351.1729, vect_x6_5160.1776
	vprold	$7, %ymm0, %ymm0	#, vect_x6_5160.1776, vect_patt_2345.1779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm7, %ymm15	# vect_patt_2345.1779, vect_x2_5165.1715, vect_x2_5207.1780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpbroadcastd	-888(%rbp), %ymm7	# %sfp, _8985
	vpxord	%ymm6, %ymm7, %ymm7	# vect_x3_5171.1689, _8985, vect_x14_5172.1690
	vprold	$16, %ymm7, %ymm7	#, vect_x14_5172.1690, vect_patt_2333.1693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm16, %ymm16	# vect_patt_2333.1693, _8984, vect_x9_5174.1694
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x9_5174.1694, vect_patt_2369.1688, vect_x4_5175.1695
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5175.1695, vect_patt_2330.1698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm6, %ymm6	# vect_patt_2330.1698, vect_x3_5171.1689, vect_x3_5177.1699
	vpxord	%ymm6, %ymm7, %ymm7	# vect_x3_5177.1699, vect_patt_2333.1693, vect_x14_5178.1700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm6, %ymm10	# vect_patt_2336.1799, vect_x3_5177.1699, vect_x3_5219.1800
	vprold	$8, %ymm7, %ymm7	#, vect_x14_5178.1700, vect_patt_2327.1703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm15, %ymm7, %ymm6	# vect_x2_5207.1780, vect_patt_2327.1703, vect_x14_5208.1781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm16, %ymm16	# vect_patt_2327.1703, vect_x9_5174.1694, vect_x9_5180.1704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm13, %ymm7	# vect_x3_5219.1800, vect_patt_2360.1748, vect_x15_5220.1801
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5220.1801, vect_patt_2285.1804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm13, %ymm14, %ymm13	# vect_patt_2360.1748, vect_x10_5142.1674, vect_x10_5148.1749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x9_5180.1704, vect_patt_2330.1698, vect_x4_5181.1705
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5208.1781, vect_patt_2297.1784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm2, %ymm2	# vect_x10_5148.1749, vect_patt_2363.1678, vect_x5_5149.1750
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5181.1705, vect_patt_2324.1708
	vprold	$7, %ymm2, %ymm2	#, vect_x5_5149.1750, vect_patt_2357.1753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2285.1804, vect_x11_5159.1775, vect_x11_5222.1805
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5222.1805, vect_patt_2336.1799, vect_x7_5223.1806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm13, %ymm14	# vect_patt_2297.1784, vect_x10_5148.1749, vect_x10_5210.1785
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5223.1806, vect_patt_2282.1809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2324.1708, vect_x0_5145.1679, vect_x0_5183.1709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm0, %ymm0	# vect_x10_5210.1785, vect_patt_2345.1779, vect_x6_5211.1786
	vprold	$12, %ymm0, %ymm0	#, vect_x6_5211.1786, vect_patt_2294.1789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm12, %ymm12	# vect_patt_2357.1753, vect_x1_5156.1730, vect_x1_5195.1754
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm5, %ymm8, %ymm5	# vect_patt_2348.1734, vect_x0_5183.1709, vect_x12_5184.1735
	vprold	$16, %ymm5, %ymm5	#, vect_x12_5184.1735, vect_patt_2321.1738
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm12, %ymm4, %ymm4	# vect_x1_5195.1754, vect_patt_2339.1719, vect_x13_5196.1755
	vprold	$16, %ymm4, %ymm4	#, vect_x13_5196.1755, vect_patt_2309.1758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_2282.1809, vect_x3_5219.1800, vect_x3_5225.1810
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5225.1810, vect_patt_2285.1804, vect_x15_5226.1811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm15, %ymm17	# vect_patt_2294.1789, vect_x2_5207.1780, vect_x2_5213.1790
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5226.1811, vect_patt_2279.1814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm11, %ymm11	# vect_patt_2321.1738, vect_x8_5168.1720, vect_x8_5186.1739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5213.1790, vect_patt_2297.1784, vect_x14_5214.1791
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5214.1791, vect_patt_2291.1794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm16, %ymm16	# vect_patt_2309.1758, vect_x9_5180.1704, vect_x9_5198.1759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5186.1739, vect_patt_2324.1708, vect_x4_5187.1740
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5187.1740, vect_patt_2318.1743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm2, %ymm2	# vect_x9_5198.1759, vect_patt_2357.1753, vect_x5_5199.1760
	vprold	$12, %ymm2, %ymm2	#, vect_x5_5199.1760, vect_patt_2306.1763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2279.1814, vect_x11_5222.1805, vect_x11_5228.1855
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5228.1855, vect_patt_2282.1809, vect_x7_5229.1856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm14, %ymm14	# vect_patt_2291.1794, vect_x10_5210.1785, vect_x10_5216.1795
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5229.1856, vect_patt_2276.1859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2318.1743, vect_x0_5183.1709, vect_x0_5189.1744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm0, %ymm0	# vect_x10_5216.1795, vect_patt_2294.1789, vect_x6_5217.1876
	vprold	$7, %ymm0, %ymm0	#, vect_x6_5217.1876, vect_patt_2288.1879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm12, %ymm12	# vect_patt_2306.1763, vect_x1_5195.1754, vect_x1_5201.1764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm8, %ymm5, %ymm5	# vect_x0_5189.1744, vect_patt_2321.1738, vect_x12_5190.1825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm12, %ymm4, %ymm4	# vect_x1_5201.1764, vect_patt_2309.1758, vect_x13_5202.1765
	vprold	$8, %ymm4, %ymm4	#, vect_x13_5202.1765, vect_patt_2303.1768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm15	# vect_patt_2276.1859, vect_x2_5213.1790, vect_x2_5255.1860
	vprold	$8, %ymm5, %ymm17	#, vect_x12_5190.1825, vect_patt_2315.1828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm12, %ymm13	# vect_patt_2288.1879, vect_x1_5201.1764, vect_x1_5243.1880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm16, %ymm16	# vect_patt_2303.1768, vect_x9_5198.1759, vect_x9_5204.1769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm15, %ymm4, %ymm12	# vect_x2_5255.1860, vect_patt_2303.1768, vect_x13_5256.1861
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5256.1861, vect_patt_2249.1864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm2, %ymm2	# vect_x9_5204.1769, vect_patt_2306.1763, vect_x5_5205.1770
	vprold	$7, %ymm2, %ymm2	#, vect_x5_5205.1770, vect_patt_2300.1773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm17, %ymm4	# vect_x1_5243.1880, vect_patt_2315.1828, vect_x12_5244.1881
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5244.1881, vect_patt_2261.1884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm8, %ymm8	# vect_patt_2300.1773, vect_x0_5189.1744, vect_x0_5231.1774
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_2279.1814, vect_x0_5231.1774, vect_x15_5232.1815
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5232.1815, vect_patt_2273.1818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2261.1884, vect_x11_5228.1855, vect_x11_5246.1885
	vpxord	%ymm3, %ymm0, %ymm0	# vect_x11_5246.1885, vect_patt_2288.1879, vect_x6_5247.1886
	vprold	$12, %ymm0, %ymm0	#, vect_x6_5247.1886, vect_patt_2258.1889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm14, %ymm14	# vect_patt_2273.1818, vect_x10_5216.1795, vect_x10_5234.1819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_2258.1889, vect_x1_5243.1880, vect_x1_5249.1890
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5249.1890, vect_patt_2261.1884, vect_x12_5250.1891
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5250.1891, vect_patt_2255.1894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2255.1894, vect_x11_5246.1885, vect_x11_5252.1935
	vpxord	%ymm3, %ymm0, %ymm0	# vect_x11_5252.1935, vect_patt_2258.1889, vect_x6_5253.1936
	vprold	$7, %ymm0, %ymm5	#, vect_x6_5253.1936, vect_patt_2252.1939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm17, %ymm11, %ymm0	# vect_patt_2315.1828, vect_x8_5186.1739, vect_x8_5192.1829
	vpxord	%ymm0, %ymm1, %ymm1	# vect_x8_5192.1829, vect_patt_2318.1743, vect_x4_5193.1830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm0, %ymm11	# vect_patt_2249.1864, vect_x8_5192.1829, vect_x8_5258.1865
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5193.1830, vect_patt_2312.1833
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5258.1865, vect_patt_2276.1859, vect_x7_5259.1866
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5259.1866, vect_patt_2246.1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_2312.1833, vect_x3_5225.1810, vect_x3_5267.1834
	vpxord	%ymm10, %ymm6, %ymm0	# vect_x3_5267.1834, vect_patt_2291.1794, vect_x14_5268.1835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm15, %ymm15	# vect_patt_2246.1869, vect_x2_5255.1860, vect_x2_5261.1870
	vprold	$16, %ymm0, %ymm0	#, vect_x14_5268.1835, vect_patt_2237.1838
	vpxord	%ymm15, %ymm12, %ymm12	# vect_x2_5261.1870, vect_patt_2249.1864, vect_x13_5262.1871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm15, %ymm17	# vect_patt_2252.1939, vect_x2_5261.1870, vect_x2_5303.1940
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5262.1871, vect_patt_2243.1874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm16, %ymm16	# vect_patt_2237.1838, vect_x9_5204.1769, vect_x9_5270.1839
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x9_5270.1839, vect_patt_2312.1833, vect_x4_5271.1840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_2243.1874, vect_x8_5258.1865, vect_x8_5264.1875
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5271.1840, vect_patt_2234.1843
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5264.1875, vect_patt_2246.1869, vect_x7_5265.1956
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5265.1956, vect_patt_2240.1959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm6	# vect_patt_2234.1843, vect_x3_5267.1834, vect_x3_5273.1844
	vpxord	%ymm6, %ymm0, %ymm0	# vect_x3_5273.1844, vect_patt_2237.1838, vect_x14_5274.1845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm6, %ymm10	# vect_patt_2240.1959, vect_x3_5273.1844, vect_x3_5315.1960
	vprold	$8, %ymm0, %ymm0	#, vect_x14_5274.1845, vect_patt_2231.1848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm16, %ymm16	# vect_patt_2231.1848, vect_x9_5270.1839, vect_x9_5276.1849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm17, %ymm0, %ymm6	# vect_x2_5303.1940, vect_patt_2231.1848, vect_x14_5304.1941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm2, %ymm0	# vect_x10_5234.1819, vect_patt_2300.1773, vect_x5_5235.1820
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5235.1820, vect_patt_2270.1823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x9_5276.1849, vect_patt_2234.1843, vect_x4_5277.1850
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5304.1941, vect_patt_2201.1944
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5277.1850, vect_patt_2228.1853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2270.1823, vect_x0_5231.1774, vect_x0_5237.1824
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5237.1824, vect_patt_2273.1818, vect_x15_5238.1905
	vprold	$8, %ymm7, %ymm2	#, vect_x15_5238.1905, vect_patt_2267.1908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2228.1853, vect_x0_5237.1824, vect_x0_5279.1854
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_2255.1894, vect_x0_5279.1854, vect_x12_5280.1895
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5280.1895, vect_patt_2225.1898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm2, %ymm7	# vect_x3_5315.1960, vect_patt_2267.1908, vect_x15_5316.1961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm2, %ymm14, %ymm2	# vect_patt_2267.1908, vect_x10_5234.1819, vect_x10_5240.1909
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5316.1961, vect_patt_2189.1964
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x10_5240.1909, vect_patt_2270.1823, vect_x5_5241.1910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm15	# vect_patt_2201.1944, vect_x10_5240.1909, vect_x10_5306.1945
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5241.1910, vect_patt_2264.1913
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5306.1945, vect_patt_2252.1939, vect_x6_5307.1946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_2225.1898, vect_x8_5264.1875, vect_x8_5282.1899
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5307.1946, vect_patt_2198.1949
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5282.1899, vect_patt_2228.1853, vect_x4_5283.1900
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5283.1900, vect_patt_2222.1903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2189.1964, vect_x11_5252.1935, vect_x11_5318.1965
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5318.1965, vect_patt_2240.1959, vect_x7_5319.1966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_2264.1913, vect_x1_5249.1890, vect_x1_5291.1914
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5319.1966, vect_patt_2186.1969
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5291.1914, vect_patt_2243.1874, vect_x13_5292.1915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm17	# vect_patt_2198.1949, vect_x2_5303.1940, vect_x2_5309.1950
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5292.1915, vect_patt_2213.1918
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5309.1950, vect_patt_2201.1944, vect_x14_5310.1951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2222.1903, vect_x0_5279.1854, vect_x0_5285.1904
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5310.1951, vect_patt_2195.1954
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5285.1904, vect_patt_2225.1898, vect_x12_5286.1985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_2186.1969, vect_x3_5315.1960, vect_x3_5321.1970
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5321.1970, vect_patt_2189.1964, vect_x15_5322.1971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm2	# vect_patt_2213.1918, vect_x9_5276.1849, vect_x9_5294.1919
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5322.1971, vect_patt_2183.1974
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5294.1919, vect_patt_2264.1913, vect_x5_5295.1920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_2195.1954, vect_x10_5306.1945, vect_x10_5312.1955
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5295.1920, vect_patt_2210.1923
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5312.1955, vect_patt_2198.1949, vect_x6_5313.2036
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5313.2036, vect_patt_2192.2039
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5286.1985, vect_patt_2219.1988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2183.1974, vect_x11_5318.1965, vect_x11_5324.2015
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5324.2015, vect_patt_2186.1969, vect_x7_5325.2016
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5325.2016, vect_patt_2180.2019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_2180.2019, vect_x2_5309.1950, vect_x2_5351.2020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm17	# vect_patt_2210.1923, vect_x1_5291.1914, vect_x1_5297.1924
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x1_5297.1924, vect_patt_2213.1918, vect_x13_5298.1925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm13	# vect_patt_2192.2039, vect_x1_5297.1924, vect_x1_5339.2040
	vprold	$8, %ymm12, %ymm17	#, vect_x13_5298.1925, vect_patt_2207.1928
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5339.2040, vect_patt_2219.1988, vect_x12_5340.2041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_2219.1988, vect_x8_5282.1899, vect_x8_5288.1989
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5340.2041, vect_patt_2165.2044
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5288.1989, vect_patt_2222.1903, vect_x4_5289.1990
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5289.1990, vect_patt_2216.1993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm17, %ymm12	# vect_x2_5351.2020, vect_patt_2207.1928, vect_x13_5352.2021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm17, %ymm2, %ymm2	# vect_patt_2207.1928, vect_x9_5294.1919, vect_x9_5300.1929
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5352.2021, vect_patt_2153.2024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2165.2044, vect_x11_5324.2015, vect_x11_5342.2045
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5300.1929, vect_patt_2210.1923, vect_x5_5301.1930
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5301.1930, vect_patt_2204.1933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_2216.1993, vect_x3_5321.1970, vect_x3_5363.1994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5342.2045, vect_patt_2192.2039, vect_x6_5343.2046
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5343.2046, vect_patt_2162.2049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5363.1994, vect_patt_2195.1954, vect_x14_5364.1995
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5364.1995, vect_patt_2141.1998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_2153.2024, vect_x8_5288.1989, vect_x8_5354.2025
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5354.2025, vect_patt_2180.2019, vect_x7_5355.2026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2204.1933, vect_x0_5285.1904, vect_x0_5327.1934
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5355.2026, vect_patt_2150.2029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_2162.2049, vect_x1_5339.2040, vect_x1_5345.2050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_2183.1974, vect_x0_5327.1934, vect_x15_5328.1975
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5328.1975, vect_patt_2177.1978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_2141.1998, vect_x9_5300.1929, vect_x9_5366.1999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5345.2050, vect_patt_2165.2044, vect_x12_5346.2051
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5346.2051, vect_patt_2159.2054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5366.1999, vect_patt_2216.1993, vect_x4_5367.2000
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5367.2000, vect_patt_2138.2003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_2150.2029, vect_x2_5351.2020, vect_x2_5357.2030
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5357.2030, vect_patt_2153.2024, vect_x13_5358.2031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_2177.1978, vect_x10_5312.1955, vect_x10_5330.1979
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5358.2031, vect_patt_2147.2034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2159.2054, vect_x11_5342.2045, vect_x11_5348.2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5330.1979, vect_patt_2204.1933, vect_x5_5331.1980
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5331.1980, vect_patt_2174.1983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_2138.2003, vect_x3_5363.1994, vect_x3_5369.2004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5348.2095, vect_patt_2162.2049, vect_x6_5349.2096
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5349.2096, vect_patt_2156.2099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5369.2004, vect_patt_2141.1998, vect_x14_5370.2005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_2147.2034, vect_x8_5354.2025, vect_x8_5360.2035
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5360.2035, vect_patt_2150.2029, vect_x7_5361.2116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2174.1983, vect_x0_5327.1934, vect_x0_5333.1984
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5361.2116, vect_patt_2144.2119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_2156.2099, vect_x2_5357.2030, vect_x2_5399.2100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5333.1984, vect_patt_2177.1978, vect_x15_5334.2065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_2144.2119, vect_x3_5369.2004, vect_x3_5411.2120
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5370.2005, vect_patt_2135.2008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5399.2100, vect_patt_2135.2008, vect_x14_5400.2101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_2135.2008, vect_x9_5366.1999, vect_x9_5372.2009
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5334.2065, vect_patt_2171.2068
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5372.2009, vect_patt_2138.2003, vect_x4_5373.2010
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5400.2101, vect_patt_2105.2104
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5373.2010, vect_patt_2132.2013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5411.2120, vect_patt_2171.2068, vect_x15_5412.2121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm16	# vect_patt_2171.2068, vect_x10_5330.1979, vect_x10_5336.2069
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5412.2121, vect_patt_2093.2124
	vpxord	%ymm16, %ymm0, %ymm0	# vect_x10_5336.2069, vect_patt_2174.1983, vect_x5_5337.2070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm15	# vect_patt_2105.2104, vect_x10_5336.2069, vect_x10_5402.2105
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5337.2070, vect_patt_2168.2073
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5402.2105, vect_patt_2156.2099, vect_x6_5403.2106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2132.2013, vect_x0_5333.1984, vect_x0_5375.2014
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5403.2106, vect_patt_2102.2109
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_2159.2054, vect_x0_5375.2014, vect_x12_5376.2055
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5376.2055, vect_patt_2129.2058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2093.2124, vect_x11_5348.2095, vect_x11_5414.2125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_2168.2073, vect_x1_5345.2050, vect_x1_5387.2074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5414.2125, vect_patt_2144.2119, vect_x7_5415.2126
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5415.2126, vect_patt_2090.2129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5387.2074, vect_patt_2147.2034, vect_x13_5388.2075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm17	# vect_patt_2102.2109, vect_x2_5399.2100, vect_x2_5405.2110
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5388.2075, vect_patt_2117.2078
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5405.2110, vect_patt_2105.2104, vect_x14_5406.2111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_2129.2058, vect_x8_5360.2035, vect_x8_5378.2059
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5406.2111, vect_patt_2099.2114
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5378.2059, vect_patt_2132.2013, vect_x4_5379.2060
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5379.2060, vect_patt_2126.2063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_2090.2129, vect_x3_5411.2120, vect_x3_5417.2130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_2117.2078, vect_x9_5372.2009, vect_x9_5390.2079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5417.2130, vect_patt_2093.2124, vect_x15_5418.2131
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5418.2131, vect_patt_2087.2134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5390.2079, vect_patt_2168.2073, vect_x5_5391.2080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_2099.2114, vect_x10_5402.2105, vect_x10_5408.2115
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5391.2080, vect_patt_2114.2083
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5408.2115, vect_patt_2102.2109, vect_x6_5409.2196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2126.2063, vect_x0_5375.2014, vect_x0_5381.2064
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5409.2196, vect_patt_2096.2199
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5381.2064, vect_patt_2129.2058, vect_x12_5382.2145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_2087.2134, vect_x11_5414.2125, vect_x11_5420.2175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm16	# vect_patt_2114.2083, vect_x1_5387.2074, vect_x1_5393.2084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5420.2175, vect_patt_2090.2129, vect_x7_5421.2176
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5421.2176, vect_patt_2084.2179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm12, %ymm12	# vect_x1_5393.2084, vect_patt_2117.2078, vect_x13_5394.2085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm16, %ymm13	# vect_patt_2096.2199, vect_x1_5393.2084, vect_x1_5435.2200
	vprold	$8, %ymm12, %ymm16	#, vect_x13_5394.2085, vect_patt_2111.2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_2084.2179, vect_x2_5405.2110, vect_x2_5447.2180
	vpxord	%ymm14, %ymm16, %ymm12	# vect_x2_5447.2180, vect_patt_2111.2088, vect_x13_5448.2181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_2111.2088, vect_x9_5390.2079, vect_x9_5396.2089
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5382.2145, vect_patt_2123.2148
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5396.2089, vect_patt_2114.2083, vect_x5_5397.2090
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5448.2181, vect_patt_2057.2184
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5397.2090, vect_patt_2108.2093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5435.2200, vect_patt_2123.2148, vect_x12_5436.2201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_2123.2148, vect_x8_5378.2059, vect_x8_5384.2149
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5436.2201, vect_patt_2069.2204
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5384.2149, vect_patt_2126.2063, vect_x4_5385.2150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_2057.2184, vect_x8_5384.2149, vect_x8_5450.2185
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5385.2150, vect_patt_2120.2153
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5450.2185, vect_patt_2084.2179, vect_x7_5451.2186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2108.2093, vect_x0_5381.2064, vect_x0_5423.2094
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5451.2186, vect_patt_2054.2189
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_2087.2134, vect_x0_5423.2094, vect_x15_5424.2135
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5424.2135, vect_patt_2081.2138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2069.2204, vect_x11_5420.2175, vect_x11_5438.2205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_2120.2153, vect_x3_5417.2130, vect_x3_5459.2154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5438.2205, vect_patt_2096.2199, vect_x6_5439.2206
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5439.2206, vect_patt_2066.2209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5459.2154, vect_patt_2099.2114, vect_x14_5460.2155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_2054.2189, vect_x2_5447.2180, vect_x2_5453.2190
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5460.2155, vect_patt_2045.2158
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5453.2190, vect_patt_2057.2184, vect_x13_5454.2191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_2081.2138, vect_x10_5408.2115, vect_x10_5426.2139
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5454.2191, vect_patt_2051.2194
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5426.2139, vect_patt_2108.2093, vect_x5_5427.2140
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5427.2140, vect_patt_2078.2143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_2066.2209, vect_x1_5435.2200, vect_x1_5441.2210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_2045.2158, vect_x9_5396.2089, vect_x9_5462.2159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5441.2210, vect_patt_2069.2204, vect_x12_5442.2211
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5442.2211, vect_patt_2063.2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5462.2159, vect_patt_2120.2153, vect_x4_5463.2160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_2051.2194, vect_x8_5450.2185, vect_x8_5456.2195
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5463.2160, vect_patt_2042.2163
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5456.2195, vect_patt_2054.2189, vect_x7_5457.2276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2078.2143, vect_x0_5423.2094, vect_x0_5429.2144
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5457.2276, vect_patt_2048.2279
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5429.2144, vect_patt_2081.2138, vect_x15_5430.2225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_2063.2214, vect_x11_5438.2205, vect_x11_5444.2255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_2042.2163, vect_x3_5459.2154, vect_x3_5465.2164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5444.2255, vect_patt_2066.2209, vect_x6_5445.2256
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5445.2256, vect_patt_2060.2259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5465.2164, vect_patt_2045.2158, vect_x14_5466.2165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_2048.2279, vect_x3_5465.2164, vect_x3_5507.2280
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5466.2165, vect_patt_2039.2168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_2060.2259, vect_x2_5453.2190, vect_x2_5495.2260
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5495.2260, vect_patt_2039.2168, vect_x14_5496.2261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_2039.2168, vect_x9_5462.2159, vect_x9_5468.2169
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5430.2225, vect_patt_2075.2228
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5468.2169, vect_patt_2042.2163, vect_x4_5469.2170
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5496.2261, vect_patt_2009.2264
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5469.2170, vect_patt_2036.2173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5507.2280, vect_patt_2075.2228, vect_x15_5508.2281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm16	# vect_patt_2075.2228, vect_x10_5426.2139, vect_x10_5432.2229
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5508.2281, vect_patt_1997.2284
	vpxord	%ymm16, %ymm0, %ymm0	# vect_x10_5432.2229, vect_patt_2078.2143, vect_x5_5433.2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm15	# vect_patt_2009.2264, vect_x10_5432.2229, vect_x10_5498.2265
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5433.2230, vect_patt_2072.2233
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5498.2265, vect_patt_2060.2259, vect_x6_5499.2266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2036.2173, vect_x0_5429.2144, vect_x0_5471.2174
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5499.2266, vect_patt_2006.2269
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_2063.2214, vect_x0_5471.2174, vect_x12_5472.2215
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5472.2215, vect_patt_2033.2218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1997.2284, vect_x11_5444.2255, vect_x11_5510.2285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_2072.2233, vect_x1_5441.2210, vect_x1_5483.2234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5510.2285, vect_patt_2048.2279, vect_x7_5511.2286
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5511.2286, vect_patt_1994.2289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5483.2234, vect_patt_2051.2194, vect_x13_5484.2235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm17	# vect_patt_2006.2269, vect_x2_5495.2260, vect_x2_5501.2270
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5484.2235, vect_patt_2021.2238
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5501.2270, vect_patt_2009.2264, vect_x14_5502.2271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_2033.2218, vect_x8_5456.2195, vect_x8_5474.2219
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5502.2271, vect_patt_2003.2274
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5474.2219, vect_patt_2036.2173, vect_x4_5475.2220
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5475.2220, vect_patt_2030.2223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_1994.2289, vect_x3_5507.2280, vect_x3_5513.2290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_2021.2238, vect_x9_5468.2169, vect_x9_5486.2239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5513.2290, vect_patt_1997.2284, vect_x15_5514.2291
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5514.2291, vect_patt_1991.2294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5486.2239, vect_patt_2072.2233, vect_x5_5487.2240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_2003.2274, vect_x10_5498.2265, vect_x10_5504.2275
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5487.2240, vect_patt_2018.2243
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5504.2275, vect_patt_2006.2269, vect_x6_5505.2356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_2030.2223, vect_x0_5471.2174, vect_x0_5477.2224
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5505.2356, vect_patt_2000.2359
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5477.2224, vect_patt_2033.2218, vect_x12_5478.2305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1991.2294, vect_x11_5510.2285, vect_x11_5516.2335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm16	# vect_patt_2018.2243, vect_x1_5483.2234, vect_x1_5489.2244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5516.2335, vect_patt_1994.2289, vect_x7_5517.2336
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5517.2336, vect_patt_1988.2339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm12, %ymm12	# vect_x1_5489.2244, vect_patt_2021.2238, vect_x13_5490.2245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm16, %ymm13	# vect_patt_2000.2359, vect_x1_5489.2244, vect_x1_5531.2360
	vprold	$8, %ymm12, %ymm16	#, vect_x13_5490.2245, vect_patt_2015.2248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_1988.2339, vect_x2_5501.2270, vect_x2_5543.2340
	vpxord	%ymm14, %ymm16, %ymm12	# vect_x2_5543.2340, vect_patt_2015.2248, vect_x13_5544.2341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_2015.2248, vect_x9_5486.2239, vect_x9_5492.2249
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5478.2305, vect_patt_2027.2308
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5492.2249, vect_patt_2018.2243, vect_x5_5493.2250
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5544.2341, vect_patt_1961.2344
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5493.2250, vect_patt_2012.2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5531.2360, vect_patt_2027.2308, vect_x12_5532.2361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_2027.2308, vect_x8_5474.2219, vect_x8_5480.2309
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5532.2361, vect_patt_1973.2364
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5480.2309, vect_patt_2030.2223, vect_x4_5481.2310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_1961.2344, vect_x8_5480.2309, vect_x8_5546.2345
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5481.2310, vect_patt_2024.2313
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5546.2345, vect_patt_1988.2339, vect_x7_5547.2346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_2012.2253, vect_x0_5477.2224, vect_x0_5519.2254
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5547.2346, vect_patt_1958.2349
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_1991.2294, vect_x0_5519.2254, vect_x15_5520.2295
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5520.2295, vect_patt_1985.2298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1973.2364, vect_x11_5516.2335, vect_x11_5534.2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_2024.2313, vect_x3_5513.2290, vect_x3_5555.2314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5534.2365, vect_patt_2000.2359, vect_x6_5535.2366
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5535.2366, vect_patt_1970.2369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5555.2314, vect_patt_2003.2274, vect_x14_5556.2315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_1958.2349, vect_x2_5543.2340, vect_x2_5549.2350
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5556.2315, vect_patt_1949.2318
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5549.2350, vect_patt_1961.2344, vect_x13_5550.2351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_1985.2298, vect_x10_5504.2275, vect_x10_5522.2299
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5550.2351, vect_patt_1955.2354
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5522.2299, vect_patt_2012.2253, vect_x5_5523.2300
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5523.2300, vect_patt_1982.2303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_1970.2369, vect_x1_5531.2360, vect_x1_5537.2370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1949.2318, vect_x9_5492.2249, vect_x9_5558.2319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5537.2370, vect_patt_1973.2364, vect_x12_5538.2371
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5538.2371, vect_patt_1967.2374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5558.2319, vect_patt_2024.2313, vect_x4_5559.2320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_1955.2354, vect_x8_5546.2345, vect_x8_5552.2355
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5559.2320, vect_patt_1946.2323
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5552.2355, vect_patt_1958.2349, vect_x7_5553.2436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1982.2303, vect_x0_5519.2254, vect_x0_5525.2304
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5553.2436, vect_patt_1952.2439
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5525.2304, vect_patt_1985.2298, vect_x15_5526.2385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1967.2374, vect_x11_5534.2365, vect_x11_5540.2415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_1946.2323, vect_x3_5555.2314, vect_x3_5561.2324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5540.2415, vect_patt_1970.2369, vect_x6_5541.2416
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5541.2416, vect_patt_1964.2419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5561.2324, vect_patt_1949.2318, vect_x14_5562.2325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_1952.2439, vect_x3_5561.2324, vect_x3_5603.2440
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5562.2325, vect_patt_1943.2328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_1964.2419, vect_x2_5549.2350, vect_x2_5591.2420
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5591.2420, vect_patt_1943.2328, vect_x14_5592.2421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1943.2328, vect_x9_5558.2319, vect_x9_5564.2329
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5526.2385, vect_patt_1979.2388
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5564.2329, vect_patt_1946.2323, vect_x4_5565.2330
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5592.2421, vect_patt_1913.2424
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5565.2330, vect_patt_1940.2333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5603.2440, vect_patt_1979.2388, vect_x15_5604.2441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm16	# vect_patt_1979.2388, vect_x10_5522.2299, vect_x10_5528.2389
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5604.2441, vect_patt_1901.2444
	vpxord	%ymm16, %ymm0, %ymm0	# vect_x10_5528.2389, vect_patt_1982.2303, vect_x5_5529.2390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm15	# vect_patt_1913.2424, vect_x10_5528.2389, vect_x10_5594.2425
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5529.2390, vect_patt_1976.2393
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5594.2425, vect_patt_1964.2419, vect_x6_5595.2426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1940.2333, vect_x0_5525.2304, vect_x0_5567.2334
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5595.2426, vect_patt_1910.2429
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_1967.2374, vect_x0_5567.2334, vect_x12_5568.2375
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5568.2375, vect_patt_1937.2378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1901.2444, vect_x11_5540.2415, vect_x11_5606.2445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_1976.2393, vect_x1_5537.2370, vect_x1_5579.2394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5606.2445, vect_patt_1952.2439, vect_x7_5607.2446
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5607.2446, vect_patt_1898.2449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5579.2394, vect_patt_1955.2354, vect_x13_5580.2395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm17	# vect_patt_1910.2429, vect_x2_5591.2420, vect_x2_5597.2430
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5580.2395, vect_patt_1925.2398
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5597.2430, vect_patt_1913.2424, vect_x14_5598.2431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_1937.2378, vect_x8_5552.2355, vect_x8_5570.2379
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5598.2431, vect_patt_1907.2434
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5570.2379, vect_patt_1940.2333, vect_x4_5571.2380
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5571.2380, vect_patt_1934.2383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_1898.2449, vect_x3_5603.2440, vect_x3_5609.2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_1925.2398, vect_x9_5564.2329, vect_x9_5582.2399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5609.2450, vect_patt_1901.2444, vect_x15_5610.2451
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5610.2451, vect_patt_1895.2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5582.2399, vect_patt_1976.2393, vect_x5_5583.2400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_1907.2434, vect_x10_5594.2425, vect_x10_5600.2435
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5583.2400, vect_patt_1922.2403
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5600.2435, vect_patt_1910.2429, vect_x6_5601.2516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1934.2383, vect_x0_5567.2334, vect_x0_5573.2384
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5601.2516, vect_patt_1904.2519
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5573.2384, vect_patt_1937.2378, vect_x12_5574.2465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1895.2454, vect_x11_5606.2445, vect_x11_5612.2495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm16	# vect_patt_1922.2403, vect_x1_5579.2394, vect_x1_5585.2404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5612.2495, vect_patt_1898.2449, vect_x7_5613.2496
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5613.2496, vect_patt_1892.2499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm12, %ymm12	# vect_x1_5585.2404, vect_patt_1925.2398, vect_x13_5586.2405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm16, %ymm13	# vect_patt_1904.2519, vect_x1_5585.2404, vect_x1_5627.2520
	vprold	$8, %ymm12, %ymm16	#, vect_x13_5586.2405, vect_patt_1919.2408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_1892.2499, vect_x2_5597.2430, vect_x2_5639.2500
	vpxord	%ymm14, %ymm16, %ymm12	# vect_x2_5639.2500, vect_patt_1919.2408, vect_x13_5640.2501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1919.2408, vect_x9_5582.2399, vect_x9_5588.2409
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5574.2465, vect_patt_1931.2468
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5588.2409, vect_patt_1922.2403, vect_x5_5589.2410
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5640.2501, vect_patt_1865.2504
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5589.2410, vect_patt_1916.2413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5627.2520, vect_patt_1931.2468, vect_x12_5628.2521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_1931.2468, vect_x8_5570.2379, vect_x8_5576.2469
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5628.2521, vect_patt_1877.2524
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5576.2469, vect_patt_1934.2383, vect_x4_5577.2470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_1865.2504, vect_x8_5576.2469, vect_x8_5642.2505
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5577.2470, vect_patt_1928.2473
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5642.2505, vect_patt_1892.2499, vect_x7_5643.2506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1916.2413, vect_x0_5573.2384, vect_x0_5615.2414
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5643.2506, vect_patt_1862.2509
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_1895.2454, vect_x0_5615.2414, vect_x15_5616.2455
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5616.2455, vect_patt_1889.2458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1877.2524, vect_x11_5612.2495, vect_x11_5630.2525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_1928.2473, vect_x3_5609.2450, vect_x3_5651.2474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5630.2525, vect_patt_1904.2519, vect_x6_5631.2526
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5631.2526, vect_patt_1874.2529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5651.2474, vect_patt_1907.2434, vect_x14_5652.2475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_1862.2509, vect_x2_5639.2500, vect_x2_5645.2510
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5652.2475, vect_patt_1853.2478
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5645.2510, vect_patt_1865.2504, vect_x13_5646.2511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_1889.2458, vect_x10_5600.2435, vect_x10_5618.2459
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5646.2511, vect_patt_1859.2514
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5618.2459, vect_patt_1916.2413, vect_x5_5619.2460
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5619.2460, vect_patt_1886.2463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_1874.2529, vect_x1_5627.2520, vect_x1_5633.2530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1853.2478, vect_x9_5588.2409, vect_x9_5654.2479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5633.2530, vect_patt_1877.2524, vect_x12_5634.2531
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5634.2531, vect_patt_1871.2534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5654.2479, vect_patt_1928.2473, vect_x4_5655.2480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_1859.2514, vect_x8_5642.2505, vect_x8_5648.2515
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5655.2480, vect_patt_1850.2483
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5648.2515, vect_patt_1862.2509, vect_x7_5649.2596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1886.2463, vect_x0_5615.2414, vect_x0_5621.2464
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5649.2596, vect_patt_1856.2599
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5621.2464, vect_patt_1889.2458, vect_x15_5622.2545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1871.2534, vect_x11_5630.2525, vect_x11_5636.2575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_1850.2483, vect_x3_5651.2474, vect_x3_5657.2484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5636.2575, vect_patt_1874.2529, vect_x6_5637.2576
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5637.2576, vect_patt_1868.2579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5657.2484, vect_patt_1853.2478, vect_x14_5658.2485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_1856.2599, vect_x3_5657.2484, vect_x3_5699.2600
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5658.2485, vect_patt_1847.2488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_1868.2579, vect_x2_5645.2510, vect_x2_5687.2580
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5687.2580, vect_patt_1847.2488, vect_x14_5688.2581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1847.2488, vect_x9_5654.2479, vect_x9_5660.2489
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5622.2545, vect_patt_1883.2548
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5660.2489, vect_patt_1850.2483, vect_x4_5661.2490
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5688.2581, vect_patt_1817.2584
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5661.2490, vect_patt_1844.2493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5699.2600, vect_patt_1883.2548, vect_x15_5700.2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm16	# vect_patt_1883.2548, vect_x10_5618.2459, vect_x10_5624.2549
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5700.2601, vect_patt_1805.2604
	vpxord	%ymm16, %ymm0, %ymm0	# vect_x10_5624.2549, vect_patt_1886.2463, vect_x5_5625.2550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm15	# vect_patt_1817.2584, vect_x10_5624.2549, vect_x10_5690.2585
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5625.2550, vect_patt_1880.2553
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5690.2585, vect_patt_1868.2579, vect_x6_5691.2586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1844.2493, vect_x0_5621.2464, vect_x0_5663.2494
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5691.2586, vect_patt_1814.2589
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_1871.2534, vect_x0_5663.2494, vect_x12_5664.2535
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5664.2535, vect_patt_1841.2538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1805.2604, vect_x11_5636.2575, vect_x11_5702.2605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_1880.2553, vect_x1_5633.2530, vect_x1_5675.2554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5702.2605, vect_patt_1856.2599, vect_x7_5703.2606
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5703.2606, vect_patt_1802.2609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5675.2554, vect_patt_1859.2514, vect_x13_5676.2555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm17	# vect_patt_1814.2589, vect_x2_5687.2580, vect_x2_5693.2590
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5676.2555, vect_patt_1829.2558
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5693.2590, vect_patt_1817.2584, vect_x14_5694.2591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_1841.2538, vect_x8_5648.2515, vect_x8_5666.2539
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5694.2591, vect_patt_1811.2594
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5666.2539, vect_patt_1844.2493, vect_x4_5667.2540
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5667.2540, vect_patt_1838.2543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_1802.2609, vect_x3_5699.2600, vect_x3_5705.2610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_1829.2558, vect_x9_5660.2489, vect_x9_5678.2559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5705.2610, vect_patt_1805.2604, vect_x15_5706.2611
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5706.2611, vect_patt_1799.2614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5678.2559, vect_patt_1880.2553, vect_x5_5679.2560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_1811.2594, vect_x10_5690.2585, vect_x10_5696.2595
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5679.2560, vect_patt_1826.2563
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5696.2595, vect_patt_1814.2589, vect_x6_5697.2676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1838.2543, vect_x0_5663.2494, vect_x0_5669.2544
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5697.2676, vect_patt_1808.2679
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5669.2544, vect_patt_1841.2538, vect_x12_5670.2625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1799.2614, vect_x11_5702.2605, vect_x11_5708.2655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm16	# vect_patt_1826.2563, vect_x1_5675.2554, vect_x1_5681.2564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5708.2655, vect_patt_1802.2609, vect_x7_5709.2656
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5709.2656, vect_patt_1796.2659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm12, %ymm12	# vect_x1_5681.2564, vect_patt_1829.2558, vect_x13_5682.2565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm16, %ymm13	# vect_patt_1808.2679, vect_x1_5681.2564, vect_x1_5723.2680
	vprold	$8, %ymm12, %ymm16	#, vect_x13_5682.2565, vect_patt_1823.2568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_1796.2659, vect_x2_5693.2590, vect_x2_5735.2660
	vpxord	%ymm14, %ymm16, %ymm12	# vect_x2_5735.2660, vect_patt_1823.2568, vect_x13_5736.2661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1823.2568, vect_x9_5678.2559, vect_x9_5684.2569
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5670.2625, vect_patt_1835.2628
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5684.2569, vect_patt_1826.2563, vect_x5_5685.2570
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5736.2661, vect_patt_1769.2664
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5685.2570, vect_patt_1820.2573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5723.2680, vect_patt_1835.2628, vect_x12_5724.2681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_1835.2628, vect_x8_5666.2539, vect_x8_5672.2629
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5724.2681, vect_patt_1781.2684
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5672.2629, vect_patt_1838.2543, vect_x4_5673.2630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_1769.2664, vect_x8_5672.2629, vect_x8_5738.2665
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5673.2630, vect_patt_1832.2633
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5738.2665, vect_patt_1796.2659, vect_x7_5739.2666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1820.2573, vect_x0_5669.2544, vect_x0_5711.2574
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5739.2666, vect_patt_1766.2669
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_1799.2614, vect_x0_5711.2574, vect_x15_5712.2615
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5712.2615, vect_patt_1793.2618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1781.2684, vect_x11_5708.2655, vect_x11_5726.2685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_1832.2633, vect_x3_5705.2610, vect_x3_5747.2634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5726.2685, vect_patt_1808.2679, vect_x6_5727.2686
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5727.2686, vect_patt_1778.2689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5747.2634, vect_patt_1811.2594, vect_x14_5748.2635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_1766.2669, vect_x2_5735.2660, vect_x2_5741.2670
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5748.2635, vect_patt_1757.2638
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5741.2670, vect_patt_1769.2664, vect_x13_5742.2671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_1793.2618, vect_x10_5696.2595, vect_x10_5714.2619
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5742.2671, vect_patt_1763.2674
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5714.2619, vect_patt_1820.2573, vect_x5_5715.2620
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5715.2620, vect_patt_1790.2623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_1778.2689, vect_x1_5723.2680, vect_x1_5729.2690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1757.2638, vect_x9_5684.2569, vect_x9_5750.2639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5729.2690, vect_patt_1781.2684, vect_x12_5730.2691
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5730.2691, vect_patt_1775.2694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5750.2639, vect_patt_1832.2633, vect_x4_5751.2640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_1763.2674, vect_x8_5738.2665, vect_x8_5744.2675
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5751.2640, vect_patt_1754.2643
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5744.2675, vect_patt_1766.2669, vect_x7_5745.2756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1790.2623, vect_x0_5711.2574, vect_x0_5717.2624
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5745.2756, vect_patt_1760.2759
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5717.2624, vect_patt_1793.2618, vect_x15_5718.2705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1775.2694, vect_x11_5726.2685, vect_x11_5732.2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_1754.2643, vect_x3_5747.2634, vect_x3_5753.2644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5732.2735, vect_patt_1778.2689, vect_x6_5733.2736
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5733.2736, vect_patt_1772.2739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5753.2644, vect_patt_1757.2638, vect_x14_5754.2645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_1760.2759, vect_x3_5753.2644, vect_x3_5795.2760
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5754.2645, vect_patt_1751.2648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_1772.2739, vect_x2_5741.2670, vect_x2_5783.2740
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5783.2740, vect_patt_1751.2648, vect_x14_5784.2741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1751.2648, vect_x9_5750.2639, vect_x9_5756.2649
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5718.2705, vect_patt_1787.2708
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5756.2649, vect_patt_1754.2643, vect_x4_5757.2650
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5784.2741, vect_patt_1721.2744
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5757.2650, vect_patt_1748.2653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5795.2760, vect_patt_1787.2708, vect_x15_5796.2761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm16	# vect_patt_1787.2708, vect_x10_5714.2619, vect_x10_5720.2709
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5796.2761, vect_patt_1709.2764
	vpxord	%ymm16, %ymm0, %ymm0	# vect_x10_5720.2709, vect_patt_1790.2623, vect_x5_5721.2710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm15	# vect_patt_1721.2744, vect_x10_5720.2709, vect_x10_5786.2745
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5721.2710, vect_patt_1784.2713
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5786.2745, vect_patt_1772.2739, vect_x6_5787.2746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1748.2653, vect_x0_5717.2624, vect_x0_5759.2654
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5787.2746, vect_patt_1718.2749
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_1775.2694, vect_x0_5759.2654, vect_x12_5760.2695
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5760.2695, vect_patt_1745.2698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1709.2764, vect_x11_5732.2735, vect_x11_5798.2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_1784.2713, vect_x1_5729.2690, vect_x1_5771.2714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5798.2765, vect_patt_1760.2759, vect_x7_5799.2766
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5799.2766, vect_patt_1706.2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5771.2714, vect_patt_1763.2674, vect_x13_5772.2715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm17	# vect_patt_1718.2749, vect_x2_5783.2740, vect_x2_5789.2750
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5772.2715, vect_patt_1733.2718
	vpxord	%ymm17, %ymm6, %ymm6	# vect_x2_5789.2750, vect_patt_1721.2744, vect_x14_5790.2751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm11, %ymm11	# vect_patt_1745.2698, vect_x8_5744.2675, vect_x8_5762.2699
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5790.2751, vect_patt_1715.2754
	vpxord	%ymm11, %ymm1, %ymm1	# vect_x8_5762.2699, vect_patt_1748.2653, vect_x4_5763.2700
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5763.2700, vect_patt_1742.2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_1706.2769, vect_x3_5795.2760, vect_x3_5801.2770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_1733.2718, vect_x9_5756.2649, vect_x9_5774.2719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5801.2770, vect_patt_1709.2764, vect_x15_5802.2771
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5802.2771, vect_patt_1703.2774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5774.2719, vect_patt_1784.2713, vect_x5_5775.2720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm15, %ymm15	# vect_patt_1715.2754, vect_x10_5786.2745, vect_x10_5792.2755
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5775.2720, vect_patt_1730.2723
	vpxord	%ymm15, %ymm5, %ymm5	# vect_x10_5792.2755, vect_patt_1718.2749, vect_x6_5793.2836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1742.2703, vect_x0_5759.2654, vect_x0_5765.2704
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5793.2836, vect_patt_1712.2839
	vpxord	%ymm8, %ymm4, %ymm4	# vect_x0_5765.2704, vect_patt_1745.2698, vect_x12_5766.2785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1703.2774, vect_x11_5798.2765, vect_x11_5804.2815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm16	# vect_patt_1730.2723, vect_x1_5771.2714, vect_x1_5777.2724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5804.2815, vect_patt_1706.2769, vect_x7_5805.2816
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5805.2816, vect_patt_1700.2819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm12, %ymm12	# vect_x1_5777.2724, vect_patt_1733.2718, vect_x13_5778.2725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm16, %ymm13	# vect_patt_1712.2839, vect_x1_5777.2724, vect_x1_5819.2840
	vprold	$8, %ymm12, %ymm16	#, vect_x13_5778.2725, vect_patt_1727.2728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm17, %ymm14	# vect_patt_1700.2819, vect_x2_5789.2750, vect_x2_5831.2820
	vpxord	%ymm14, %ymm16, %ymm12	# vect_x2_5831.2820, vect_patt_1727.2728, vect_x13_5832.2821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1727.2728, vect_x9_5774.2719, vect_x9_5780.2729
	vprold	$8, %ymm4, %ymm16	#, vect_x12_5766.2785, vect_patt_1739.2788
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5780.2729, vect_patt_1730.2723, vect_x5_5781.2730
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5832.2821, vect_patt_1673.2824
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5781.2730, vect_patt_1724.2733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm16, %ymm4	# vect_x1_5819.2840, vect_patt_1739.2788, vect_x12_5820.2841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm11, %ymm16	# vect_patt_1739.2788, vect_x8_5762.2699, vect_x8_5768.2789
	vprold	$16, %ymm4, %ymm4	#, vect_x12_5820.2841, vect_patt_1685.2844
	vpxord	%ymm16, %ymm1, %ymm1	# vect_x8_5768.2789, vect_patt_1742.2703, vect_x4_5769.2790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm16, %ymm11	# vect_patt_1673.2824, vect_x8_5768.2789, vect_x8_5834.2825
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5769.2790, vect_patt_1736.2793
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5834.2825, vect_patt_1700.2819, vect_x7_5835.2826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1724.2733, vect_x0_5765.2704, vect_x0_5807.2734
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5835.2826, vect_patt_1670.2829
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_1703.2774, vect_x0_5807.2734, vect_x15_5808.2775
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5808.2775, vect_patt_1697.2778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1685.2844, vect_x11_5804.2815, vect_x11_5822.2845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm10	# vect_patt_1736.2793, vect_x3_5801.2770, vect_x3_5843.2794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5822.2845, vect_patt_1712.2839, vect_x6_5823.2846
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5823.2846, vect_patt_1682.2849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_5843.2794, vect_patt_1715.2754, vect_x14_5844.2795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm17	# vect_patt_1670.2829, vect_x2_5831.2820, vect_x2_5837.2830
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5844.2795, vect_patt_1661.2798
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5837.2830, vect_patt_1673.2824, vect_x13_5838.2831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm15, %ymm15	# vect_patt_1697.2778, vect_x10_5792.2755, vect_x10_5810.2779
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5838.2831, vect_patt_1667.2834
	vpxord	%ymm15, %ymm0, %ymm0	# vect_x10_5810.2779, vect_patt_1724.2733, vect_x5_5811.2780
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5811.2780, vect_patt_1694.2783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm13	# vect_patt_1682.2849, vect_x1_5819.2840, vect_x1_5825.2850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1661.2798, vect_x9_5780.2729, vect_x9_5846.2799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x1_5825.2850, vect_patt_1685.2844, vect_x12_5826.2851
	vprold	$8, %ymm4, %ymm4	#, vect_x12_5826.2851, vect_patt_1679.2854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5846.2799, vect_patt_1736.2793, vect_x4_5847.2800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm11, %ymm11	# vect_patt_1667.2834, vect_x8_5834.2825, vect_x8_5840.2835
	vprold	$12, %ymm1, %ymm1	#, vect_x4_5847.2800, vect_patt_1658.2803
	vpxord	%ymm11, %ymm9, %ymm9	# vect_x8_5840.2835, vect_patt_1670.2829, vect_x7_5841.2916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1694.2783, vect_x0_5807.2734, vect_x0_5813.2784
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5841.2916, vect_patt_1664.2919
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5813.2784, vect_patt_1697.2778, vect_x15_5814.2865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm3, %ymm3	# vect_patt_1679.2854, vect_x11_5822.2845, vect_x11_5828.2895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm10, %ymm16	# vect_patt_1658.2803, vect_x3_5843.2794, vect_x3_5849.2804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5828.2895, vect_patt_1682.2849, vect_x6_5829.2896
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5829.2896, vect_patt_1676.2899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm6, %ymm6	# vect_x3_5849.2804, vect_patt_1661.2798, vect_x14_5850.2805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm16, %ymm10	# vect_patt_1664.2919, vect_x3_5849.2804, vect_x3_5891.2920
	vprold	$8, %ymm6, %ymm16	#, vect_x14_5850.2805, vect_patt_1655.2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm14	# vect_patt_1676.2899, vect_x2_5837.2830, vect_x2_5879.2900
	vpxord	%ymm14, %ymm16, %ymm6	# vect_x2_5879.2900, vect_patt_1655.2808, vect_x14_5880.2901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm2, %ymm2	# vect_patt_1655.2808, vect_x9_5846.2799, vect_x9_5852.2809
	vprold	$8, %ymm7, %ymm16	#, vect_x15_5814.2865, vect_patt_1691.2868
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5852.2809, vect_patt_1658.2803, vect_x4_5853.2810
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5880.2901, vect_patt_1625.2904
	vprold	$7, %ymm1, %ymm1	#, vect_x4_5853.2810, vect_patt_1652.2813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm16, %ymm7	# vect_x3_5891.2920, vect_patt_1691.2868, vect_x15_5892.2921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm16, %ymm15, %ymm17	# vect_patt_1691.2868, vect_x10_5810.2779, vect_x10_5816.2869
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5892.2921, vect_patt_1613.2924
	vpxord	%ymm17, %ymm0, %ymm0	# vect_x10_5816.2869, vect_patt_1694.2783, vect_x5_5817.2870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm17, %ymm16	# vect_patt_1625.2904, vect_x10_5816.2869, vect_x10_5882.2905
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5817.2870, vect_patt_1688.2873
	vpxord	%ymm16, %ymm5, %ymm5	# vect_x10_5882.2905, vect_patt_1676.2899, vect_x6_5883.2906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1652.2813, vect_x0_5813.2784, vect_x0_5855.2814
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5883.2906, vect_patt_1622.2909
	vpxord	%ymm4, %ymm8, %ymm4	# vect_patt_1679.2854, vect_x0_5855.2814, vect_x12_5856.2855
	vprold	$16, %ymm4, %ymm17	#, vect_x12_5856.2855, vect_patt_1649.2858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1613.2924, vect_x11_5828.2895, vect_x11_5894.2925
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5894.2925, vect_patt_1664.2919, vect_x7_5895.2926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_1688.2873, vect_x1_5825.2850, vect_x1_5867.2874
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5895.2926, vect_patt_1610.2929
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5867.2874, vect_patt_1667.2834, vect_x13_5868.2875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm14	# vect_patt_1622.2909, vect_x2_5879.2900, vect_x2_5885.2910
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5868.2875, vect_patt_1637.2878
	vpxord	%ymm14, %ymm6, %ymm6	# vect_x2_5885.2910, vect_patt_1625.2904, vect_x14_5886.2911
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5886.2911, vect_patt_1619.2914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm10, %ymm10	# vect_patt_1610.2929, vect_x3_5891.2920, vect_x3_5897.2930
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5897.2930, vect_patt_1613.2924, vect_x15_5898.2931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_1637.2878, vect_x9_5852.2809, vect_x9_5870.2879
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5898.2931, vect_patt_1607.2934
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5870.2879, vect_patt_1688.2873, vect_x5_5871.2880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm16, %ymm16	# vect_patt_1619.2914, vect_x10_5882.2905, vect_x10_5888.2915
	vprold	$12, %ymm0, %ymm0	#, vect_x5_5871.2880, vect_patt_1634.2883
	vpxord	%ymm16, %ymm5, %ymm5	# vect_x10_5888.2915, vect_patt_1622.2909, vect_x6_5889.2996
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5889.2996, vect_patt_1616.2999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1607.2934, vect_x11_5894.2925, vect_x11_5900.2975
	vpxord	%ymm3, %ymm9, %ymm9	# vect_x11_5900.2975, vect_patt_1610.2929, vect_x7_5901.2976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm13, %ymm13	# vect_patt_1634.2883, vect_x1_5867.2874, vect_x1_5873.2884
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5901.2976, vect_patt_1604.2979
	vpxord	%ymm13, %ymm12, %ymm12	# vect_x1_5873.2884, vect_patt_1637.2878, vect_x13_5874.2885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm14, %ymm15	# vect_patt_1604.2979, vect_x2_5885.2910, vect_x2_5927.2980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm13, %ymm14	# vect_patt_1616.2999, vect_x1_5873.2884, vect_x1_5915.3000
	vprold	$8, %ymm12, %ymm13	#, vect_x13_5874.2885, vect_patt_1631.2888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm15, %ymm13, %ymm12	# vect_x2_5927.2980, vect_patt_1631.2888, vect_x13_5928.2981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm13, %ymm2, %ymm2	# vect_patt_1631.2888, vect_x9_5870.2879, vect_x9_5876.2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm17, %ymm11, %ymm13	# vect_patt_1649.2858, vect_x8_5840.2835, vect_x8_5858.2859
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5928.2981, vect_patt_1577.2984
	vpxord	%ymm13, %ymm1, %ymm4	# vect_x8_5858.2859, vect_patt_1652.2813, vect_x4_5859.2860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm0, %ymm0	# vect_x9_5876.2889, vect_patt_1634.2883, vect_x5_5877.2890
	vprold	$12, %ymm4, %ymm4	#, vect_x4_5859.2860, vect_patt_1646.2863
	vprold	$7, %ymm0, %ymm0	#, vect_x5_5877.2890, vect_patt_1628.2893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm8, %ymm8	# vect_patt_1646.2863, vect_x0_5855.2814, vect_x0_5861.2864
	vpxord	%ymm8, %ymm17, %ymm1	# vect_x0_5861.2864, vect_patt_1649.2858, vect_x12_5862.2945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm8, %ymm8	# vect_patt_1628.2893, vect_x0_5861.2864, vect_x0_5903.2894
	vprold	$8, %ymm1, %ymm1	#, vect_x12_5862.2945, vect_patt_1643.2948
	vpxord	%ymm7, %ymm8, %ymm7	# vect_patt_1607.2934, vect_x0_5903.2894, vect_x15_5904.2935
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5904.2935, vect_patt_1601.2938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm1, %ymm11	# vect_x1_5915.3000, vect_patt_1643.2948, vect_x12_5916.3001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm13, %ymm1	# vect_patt_1643.2948, vect_x8_5858.2859, vect_x8_5864.2949
	vprold	$16, %ymm11, %ymm11	#, vect_x12_5916.3001, vect_patt_1589.3004
	vpxord	%ymm1, %ymm4, %ymm4	# vect_x8_5864.2949, vect_patt_1646.2863, vect_x4_5865.2950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm1, %ymm13	# vect_patt_1577.2984, vect_x8_5864.2949, vect_x8_5930.2985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm16, %ymm16	# vect_patt_1601.2938, vect_x10_5888.2915, vect_x10_5906.2939
	vprold	$7, %ymm4, %ymm4	#, vect_x4_5865.2950, vect_patt_1640.2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm9, %ymm9	# vect_x8_5930.2985, vect_patt_1604.2979, vect_x7_5931.2986
	vprold	$12, %ymm9, %ymm9	#, vect_x7_5931.2986, vect_patt_1574.2989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm11, %ymm3, %ymm3	# vect_patt_1589.3004, vect_x11_5900.2975, vect_x11_5918.3005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm10, %ymm10	# vect_patt_1640.2953, vect_x3_5897.2930, vect_x3_5939.2954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5918.3005, vect_patt_1616.2999, vect_x6_5919.3006
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5919.3006, vect_patt_1586.3009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm1	# vect_x3_5939.2954, vect_patt_1619.2914, vect_x14_5940.2955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm15, %ymm17	# vect_patt_1574.2989, vect_x2_5927.2980, vect_x2_5933.2990
	vprold	$16, %ymm1, %ymm1	#, vect_x14_5940.2955, vect_patt_1565.2958
	vpxord	%ymm17, %ymm12, %ymm12	# vect_x2_5933.2990, vect_patt_1577.2984, vect_x13_5934.2991
	vprold	$8, %ymm12, %ymm12	#, vect_x13_5934.2991, vect_patt_1571.2994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm14	# vect_patt_1586.3009, vect_x1_5915.3000, vect_x1_5921.3010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm2, %ymm2	# vect_patt_1565.2958, vect_x9_5876.2889, vect_x9_5942.2959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm11, %ymm11	# vect_x1_5921.3010, vect_patt_1589.3004, vect_x12_5922.3011
	vprold	$8, %ymm11, %ymm11	#, vect_x12_5922.3011, vect_patt_1583.3014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm4, %ymm4	# vect_x9_5942.2959, vect_patt_1640.2953, vect_x4_5943.2960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm13, %ymm13	# vect_patt_1571.2994, vect_x8_5930.2985, vect_x8_5936.2995
	vprold	$12, %ymm4, %ymm4	#, vect_x4_5943.2960, vect_patt_1562.2963
	vpxord	%ymm13, %ymm9, %ymm9	# vect_x8_5936.2995, vect_patt_1574.2989, vect_x7_5937.3076
	vprold	$7, %ymm9, %ymm9	#, vect_x7_5937.3076, vect_patt_1568.3079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm11, %ymm3, %ymm3	# vect_patt_1583.3014, vect_x11_5918.3005, vect_x11_5924.3055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm10, %ymm6	# vect_patt_1562.2963, vect_x3_5939.2954, vect_x3_5945.2964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_5924.3055, vect_patt_1586.3009, vect_x6_5925.3056
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5925.3056, vect_patt_1580.3059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm6, %ymm1, %ymm1	# vect_x3_5945.2964, vect_patt_1565.2958, vect_x14_5946.2965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm9, %ymm6, %ymm10	# vect_patt_1568.3079, vect_x3_5945.2964, vect_x3_5987.3080
	vprold	$8, %ymm1, %ymm1	#, vect_x14_5946.2965, vect_patt_1559.2968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm17, %ymm15	# vect_patt_1580.3059, vect_x2_5933.2990, vect_x2_5975.3060
	vpxord	%ymm15, %ymm1, %ymm6	# vect_x2_5975.3060, vect_patt_1559.2968, vect_x14_5976.3061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm2, %ymm2	# vect_patt_1559.2968, vect_x9_5942.2959, vect_x9_5948.2969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm16, %ymm0, %ymm1	# vect_x10_5906.2939, vect_patt_1628.2893, vect_x5_5907.2940
	vprold	$12, %ymm1, %ymm1	#, vect_x5_5907.2940, vect_patt_1598.2943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm4, %ymm4	# vect_x9_5948.2969, vect_patt_1562.2963, vect_x4_5949.2970
	vprold	$7, %ymm4, %ymm4	#, vect_x4_5949.2970, vect_patt_1556.2973
	vprold	$16, %ymm6, %ymm6	#, vect_x14_5976.3061, vect_patt_1529.3064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1598.2943, vect_x0_5903.2894, vect_x0_5909.2944
	vpxord	%ymm8, %ymm7, %ymm7	# vect_x0_5909.2944, vect_patt_1601.2938, vect_x15_5910.3025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm8, %ymm8	# vect_patt_1556.2973, vect_x0_5909.2944, vect_x0_5951.2974
	vprold	$8, %ymm7, %ymm17	#, vect_x15_5910.3025, vect_patt_1595.3028
	vpxord	%ymm11, %ymm8, %ymm11	# vect_patt_1583.3014, vect_x0_5951.2974, vect_x12_5952.3015
	vprold	$16, %ymm11, %ymm11	#, vect_x12_5952.3015, vect_patt_1553.3018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm17, %ymm7	# vect_x3_5987.3080, vect_patt_1595.3028, vect_x15_5988.3081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm17, %ymm16, %ymm17	# vect_patt_1595.3028, vect_x10_5906.2939, vect_x10_5912.3029
	vprold	$16, %ymm7, %ymm7	#, vect_x15_5988.3081, vect_patt_1517.3084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm11, %ymm13, %ymm13	# vect_patt_1553.3018, vect_x8_5936.2995, vect_x8_5954.3019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm17, %ymm1, %ymm1	# vect_x10_5912.3029, vect_patt_1598.2943, vect_x5_5913.3030
	vprold	$7, %ymm1, %ymm1	#, vect_x5_5913.3030, vect_patt_1592.3033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x8_5954.3019, vect_patt_1556.2973, vect_x4_5955.3020
	vprold	$12, %ymm4, %ymm4	#, vect_x4_5955.3020, vect_patt_1550.3023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1517.3084, vect_x11_5924.3055, vect_x11_5990.3085
	vpxord	%ymm3, %ymm9, %ymm0	# vect_x11_5990.3085, vect_patt_1568.3079, vect_x7_5991.3086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm17, %ymm9	# vect_patt_1529.3064, vect_x10_5912.3029, vect_x10_5978.3065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm14, %ymm14	# vect_patt_1592.3033, vect_x1_5921.3010, vect_x1_5963.3034
	vprold	$12, %ymm0, %ymm0	#, vect_x7_5991.3086, vect_patt_1514.3089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm9, %ymm5, %ymm5	# vect_x10_5978.3065, vect_patt_1580.3059, vect_x6_5979.3066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm8, %ymm8	# vect_patt_1550.3023, vect_x0_5951.2974, vect_x0_5957.3024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm12, %ymm12	# vect_x1_5963.3034, vect_patt_1571.2994, vect_x13_5964.3035
	vprold	$12, %ymm5, %ymm5	#, vect_x6_5979.3066, vect_patt_1526.3069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm8, %ymm11, %ymm11	# vect_x0_5957.3024, vect_patt_1553.3018, vect_x12_5958.3131
	vprold	$16, %ymm12, %ymm12	#, vect_x13_5964.3035, vect_patt_1541.3038
	vprold	$8, %ymm11, %ymm11	#, vect_x12_5958.3131, vect_patt_1547.3134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm10, %ymm10	# vect_patt_1514.3089, vect_x3_5987.3080, vect_x3_5993.3090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm15, %ymm15	# vect_patt_1526.3069, vect_x2_5975.3060, vect_x2_5981.3070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm7, %ymm7	# vect_x3_5993.3090, vect_patt_1517.3084, vect_x15_5994.3091
	vprold	$8, %ymm7, %ymm7	#, vect_x15_5994.3091, vect_patt_1511.3094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm15, %ymm6, %ymm6	# vect_x2_5981.3070, vect_patt_1529.3064, vect_x14_5982.3071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm2, %ymm2	# vect_patt_1541.3038, vect_x9_5948.2969, vect_x9_5966.3039
	vprold	$8, %ymm6, %ymm6	#, vect_x14_5982.3071, vect_patt_1523.3074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm11, %ymm13, %ymm13	# vect_patt_1547.3134, vect_x8_5954.3019, vect_x8_5960.3152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5966.3039, vect_patt_1592.3033, vect_x5_5967.3040
	vprold	$12, %ymm1, %ymm1	#, vect_x5_5967.3040, vect_patt_1538.3043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm4, %ymm4	# vect_x8_5960.3152, vect_patt_1550.3023, vect_x4_5961.3165
	vprold	$7, %ymm4, %ymm4	#, vect_x4_5961.3165, vect_patt_1544.3168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm7, %ymm3, %ymm3	# vect_patt_1511.3094, vect_x11_5990.3085, vect_x11_5996.3130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm9, %ymm9	# vect_patt_1523.3074, vect_x10_5978.3065, vect_x10_5984.3075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm0, %ymm0	# vect_x11_5996.3130, vect_patt_1514.3089, vect_x7_5997.3147
	vprold	$7, %ymm0, %ymm0	#, vect_x7_5997.3147, vect_patt_1508.3150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm9, %ymm5, %ymm5	# vect_x10_5984.3075, vect_patt_1526.3069, vect_x6_5985.3125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm14, %ymm14	# vect_patt_1538.3043, vect_x1_5963.3034, vect_x1_5969.3044
	vprold	$7, %ymm5, %ymm5	#, vect_x6_5985.3125, vect_patt_1520.3128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm10, %ymm10	# vect_patt_1544.3168, vect_x3_5993.3090, vect_x3_6035.3169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm14, %ymm12, %ymm12	# vect_x1_5969.3044, vect_patt_1541.3038, vect_x13_5970.3045
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_6035.3169, vect_patt_1523.3074, vect_x14_6036.3170
	vprold	$16, %ymm6, %ymm6	#, vect_x14_6036.3170, vect_patt_1469.3173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm15, %ymm22	# vect_patt_1508.3150, vect_x2_5981.3070, vect_x2_6023.3151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm14, %ymm23	# vect_patt_1520.3128, vect_x1_5969.3044, vect_x1_6011.3129
	vprold	$8, %ymm12, %ymm14	#, vect_x13_5970.3045, vect_patt_1535.3048
	vpxord	%ymm11, %ymm23, %ymm11	# vect_patt_1547.3134, vect_x1_6011.3129, vect_x12_6012.3135
	vprold	$16, %ymm11, %ymm11	#, vect_x12_6012.3135, vect_patt_1493.3138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm14, %ymm2, %ymm2	# vect_patt_1535.3048, vect_x9_5966.3039, vect_x9_5972.3049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm22, %ymm14, %ymm12	# vect_x2_6023.3151, vect_patt_1535.3048, vect_x13_6024.3153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	vmovdqu	128(%rdx), %ymm14	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 128B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 128B]
	vprold	$16, %ymm12, %ymm12	#, vect_x13_6024.3153, vect_patt_1481.3156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm1, %ymm1	# vect_x9_5972.3049, vect_patt_1538.3043, vect_x5_5973.3050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1469.3173, vect_x9_5972.3049, vect_x9_6038.3174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm11, %ymm3, %ymm3	# vect_patt_1493.3138, vect_x11_5996.3130, vect_x11_6014.3139
	vprold	$7, %ymm1, %ymm1	#, vect_x5_5973.3050, vect_patt_1532.3053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm2, %ymm4, %ymm4	# vect_x9_6038.3174, vect_patt_1544.3168, vect_x4_6039.3175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm5	# vect_x11_6014.3139, vect_patt_1520.3128, vect_x6_6015.3140
	vmovdqa32	%ymm14, %ymm25	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 128B], _10486
	vprold	$12, %ymm4, %ymm4	#, vect_x4_6039.3175, vect_patt_1466.3178
	vprold	$12, %ymm5, %ymm5	#, vect_x6_6015.3140, vect_patt_1490.3143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm13, %ymm13	# vect_patt_1481.3156, vect_x8_5960.3152, vect_x8_6026.3157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm8	# vect_patt_1532.3053, vect_x0_5957.3024, vect_x0_5999.3054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm13, %ymm0, %ymm0	# vect_x8_6026.3157, vect_patt_1508.3150, vect_x7_6027.3158
	vprold	$12, %ymm0, %ymm0	#, vect_x7_6027.3158, vect_patt_1478.3161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm10, %ymm10	# vect_patt_1466.3178, vect_x3_6035.3169, vect_x3_6041.3179
	vpxord	%ymm10, %ymm6, %ymm6	# vect_x3_6041.3179, vect_patt_1469.3173, vect_x14_6042.3182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm5, %ymm23, %ymm23	# vect_patt_1490.3143, vect_x1_6011.3129, vect_x1_6017.3144
	vprold	$8, %ymm6, %ymm6	#, vect_x14_6042.3182, vect_patt_1463.3185
	vpxord	%ymm23, %ymm11, %ymm11	# vect_x1_6017.3144, vect_patt_1493.3138, vect_x12_6018.3204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm0, %ymm22, %ymm22	# vect_patt_1478.3161, vect_x2_6023.3151, vect_x2_6029.3162
	vpxord	%ymm22, %ymm12, %ymm12	# vect_x2_6029.3162, vect_patt_1481.3156, vect_x13_6030.3215
	vprold	$8, %ymm12, %ymm12	#, vect_x13_6030.3215, vect_patt_1475.3218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm6, %ymm2, %ymm2	# vect_patt_1463.3185, vect_x9_6038.3174, vect_x9_6044.3186
	vpxord	%ymm2, %ymm4, %ymm4	# vect_x9_6044.3186, vect_patt_1466.3178, vect_x4_6045.3187
	vmovdqa	%ymm4, -1520(%rbp)	# vect_x4_6045.3187, %sfp
	vprold	$8, %ymm11, %ymm4	#, vect_x12_6018.3204, vect_patt_1487.3207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm12, %ymm13, %ymm13	# vect_patt_1475.3218, vect_x8_6026.3157, vect_x8_6032.3219
	vmovdqa	%ymm13, -688(%rbp)	# vect_x8_6032.3219, %sfp
	vpxord	%ymm13, %ymm0, %ymm0	#, vect_patt_1478.3161, vect_x7_6033.3220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vprold	$7, %ymm0, %ymm0	#, vect_x7_6033.3220, vect_patt_1472.3223_10613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vmovdqa	%ymm4, -624(%rbp)	# vect_patt_1487.3207, %sfp
	vpaddd	%ymm4, %ymm3, %ymm3	#, vect_x11_6014.3139, vect_x11_6020.3208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm7, %ymm8, %ymm4	# vect_patt_1511.3094, vect_x0_5999.3054, vect_x15_6000.3095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	vmovdqu	(%rdx), %ymm7	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412]
	vprold	$16, %ymm4, %ymm4	#, vect_x15_6000.3095, vect_patt_1505.3098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpxord	%ymm3, %ymm5, %ymm11	# vect_x11_6020.3208, vect_patt_1490.3143, vect_x6_6021.3209
	vmovdqa	%ymm11, -1648(%rbp)	# vect_x6_6021.3209, %sfp
	vmovdqa32	%ymm7, %ymm29	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412], _10484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm9, %ymm9	# vect_patt_1505.3098, vect_x10_5984.3075, vect_x10_6002.3099
	vpxord	%ymm9, %ymm1, %ymm1	# vect_x10_6002.3099, vect_patt_1532.3053, vect_x5_6003.3100
	vprold	$12, %ymm1, %ymm1	#, vect_x5_6003.3100, vect_patt_1502.3103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm1, %ymm8, %ymm11	# vect_patt_1502.3103, vect_x0_5999.3054, vect_x0_6005.3104
	vmovdqa	%ymm11, -368(%rbp)	# vect_x0_6005.3104, %sfp
	vpxord	%ymm11, %ymm4, %ymm4	#, vect_patt_1505.3098, vect_x15_6006.3193
	vprold	$8, %ymm4, %ymm4	#, vect_x15_6006.3193, vect_patt_1499.3196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	vpaddd	%ymm4, %ymm9, %ymm9	# vect_patt_1499.3196, vect_x10_6002.3099, vect_x10_6008.3197
	vpxord	%ymm9, %ymm1, %ymm1	# vect_x10_6008.3197, vect_patt_1502.3103, vect_x5_6009.3198
	vmovdqa	%ymm1, -1584(%rbp)	# vect_x5_6009.3198, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:58:     memcpy(&x, p, sizeof(x));
	vmovdqu	32(%rdx), %ymm1	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 32B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 32B]
	vmovdqu32	160(%rdx), %ymm26	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 160B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 160B]
	vmovdqa	.LC21(%rip), %ymm5	#, tmp7210
	vmovdqu	384(%rdx), %ymm13	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 384B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 384B]
	vmovdqa32	%ymm28, -1072(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 96B], %sfp
	vmovdqu32	416(%rdx), %ymm16	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 416B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 416B]
	vmovdqu32	192(%rdx), %ymm20	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 192B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 192B]
	vmovdqa32	%ymm26, -1136(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 160B], %sfp
	vmovdqu	256(%rdx), %ymm8	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 256B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 256B]
	vpermt2d	%ymm1, %ymm5, %ymm29	#, tmp7210, _10484
	vmovdqu32	224(%rdx), %ymm31	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 224B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 224B]
	vpermt2d	%ymm26, %ymm5, %ymm25	#, tmp7210, _10486
	vmovdqu32	288(%rdx), %ymm24	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 288B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 288B]
	vmovdqa32	%ymm13, %ymm26	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 384B], _10490
	vmovdqu32	480(%rdx), %ymm30	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 480B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 480B]
	vmovdqa32	%ymm29, %ymm11	# _10484, _10484
	vmovdqu32	320(%rdx), %ymm19	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 320B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 320B]
	vpermt2d	%ymm16, %ymm5, %ymm26	#, tmp7210, _10490
	vmovdqa32	%ymm20, %ymm29	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 192B], _10487
	vmovdqa	%ymm8, %ymm15	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 256B], _10488
	vmovdqu32	352(%rdx), %ymm17	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 352B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 352B]
	vpermt2d	%ymm31, %ymm5, %ymm29	#, tmp7210, _10487
	vmovdqu32	448(%rdx), %ymm18	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 448B], MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 448B]
	vpermt2d	%ymm24, %ymm5, %ymm15	#, tmp7210, _10488
	vmovdqa32	%ymm30, -1456(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 480B], %sfp
	vmovdqa32	%ymm21, %ymm30	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 64B], _10485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	movl	$1797285236, %edx	#, tmp7244
	vmovdqa32	%ymm24, -1264(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 288B], %sfp
	vmovdqa32	%ymm26, %ymm24	# _10490, _10490
	vmovdqa32	%ymm25, %ymm26	# _10486, _10544
	vpermt2d	%ymm28, %ymm5, %ymm30	#, tmp7210, _10485
	vmovdqa32	%ymm31, -1200(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 224B], %sfp
	vpermt2d	%ymm29, %ymm5, %ymm26	#, tmp7210, _10544
	vmovdqa32	%ymm19, %ymm31	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 320B], _10489
	vmovdqa32	%ymm16, -1392(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 416B], %sfp
	vmovdqa32	%ymm11, %ymm16	# _10484, _10543
	vpermt2d	%ymm17, %ymm5, %ymm31	#, tmp7210, _10489
	vmovdqa32	%ymm30, -432(%rbp)	# _10485, %sfp
	vpermt2d	%ymm30, %ymm5, %ymm16	#, tmp7210, _10543
	vmovdqa32	%ymm26, %ymm30	# _10544, _10544
	vmovdqa32	%ymm15, %ymm26	# _10488, _10545
	vmovdqa	%ymm1, -880(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 32B], %sfp
	vmovdqa32	%ymm18, %ymm1	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 448B], _10491
	vpermt2d	%ymm31, %ymm5, %ymm26	#, tmp7210, _10545
	vmovdqa32	%ymm16, %ymm28	# _10543, _10615
	vpermt2d	-1456(%rbp), %ymm5, %ymm1	# %sfp, tmp7210, _10491
	vpermt2d	%ymm30, %ymm5, %ymm28	# _10544, tmp7210, _10615
	vmovdqa32	%ymm29, -496(%rbp)	# _10487, %sfp
	vmovdqa32	%ymm24, %ymm29	# _10490, _10546
	vmovdqa32	%ymm17, -1328(%rbp)	# MEM <vector(8) unsigned int> [(char * {ref-all})vectp_plaintext.3107_10412 + 352B], %sfp
	vpermt2d	%ymm1, %ymm5, %ymm29	# _10491, tmp7210, _10546
	vmovdqa32	%ymm26, %ymm17	# _10545, _10616
	vmovdqa32	%ymm31, -560(%rbp)	# _10489, %sfp
	vpermt2d	%ymm29, %ymm5, %ymm17	# _10546, tmp7210, _10616
	vmovdqa32	%ymm17, %ymm31	# _10616, _10616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vpbroadcastd	-176(%rbp), %ymm17	# %sfp, _10670
	vpaddd	%ymm4, %ymm17, %ymm17	# vect_patt_1499.3196, _10670, vect__6107.3240_10671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	vmovdqa32	%ymm28, %ymm4	# _10615, _10672
	vpermt2d	%ymm31, %ymm5, %ymm4	# _10616, tmp7210, _10672
	vpxord	%ymm4, %ymm17, %ymm17	# _10672, vect__6107.3240_10671, vect__6109.3241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vpbroadcastd	-916(%rbp), %ymm4	# %sfp, _10604
	vpaddd	%ymm4, %ymm0, %ymm0	# _10604, vect_patt_1472.3223_10613, vect__6075.3224_10614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vmovdqa	.LC22(%rip), %ymm4	#, tmp7234
	vpermt2d	%ymm31, %ymm4, %ymm28	# _10616, tmp7234, _10617
	vpermt2d	%ymm30, %ymm4, %ymm16	# _10544, tmp7234, _10543
	vpermt2d	%ymm29, %ymm4, %ymm26	# _10546, tmp7234, _10548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpbroadcastd	-920(%rbp), %ymm29	# %sfp, _10660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	vpxord	%ymm28, %ymm0, %ymm0	# _10617, vect__6075.3224_10614, vect__6077.3225
	vmovdqa32	%ymm16, %ymm31	# _10543, _10547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpbroadcastd	-172(%rbp), %ymm28	# %sfp, _10647
	vpermt2d	-432(%rbp), %ymm4, %ymm11	# %sfp, tmp7234, _10492
	vpermt2d	-496(%rbp), %ymm4, %ymm25	# %sfp, tmp7234, _10493
	vpermt2d	%ymm1, %ymm4, %ymm24	# _10491, tmp7234, _10495
	vpermt2d	-560(%rbp), %ymm4, %ymm15	# %sfp, tmp7234, _10494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vprold	$7, -1584(%rbp), %ymm1	#, %sfp, vect_patt_1496.3201_10581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpaddd	%ymm3, %ymm28, %ymm28	# vect_x11_6020.3208, _10647, vect__6091.3232_10648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vmovdqa32	%ymm16, %ymm3	# _10547, _10649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpbroadcastd	%edx, %ymm16	# tmp7244, tmp7243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpermt2d	%ymm26, %ymm5, %ymm3	# _10548, tmp7210, _10649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpaddd	%ymm16, %ymm10, %ymm16	# tmp7243, vect_x3_6041.3179, vect__6059.3180_10542
	vmovdqa	%ymm15, %ymm10	# _10494, _10584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	movl	$857760878, %edx	#, tmp7273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	vpxord	%ymm3, %ymm28, %ymm28	# _10649, vect__6091.3232_10648, vect__6093.3233
	vmovdqa	%ymm11, %ymm3	# _10492, _10583
	vpermt2d	%ymm24, %ymm5, %ymm10	# _10495, tmp7210, _10584
	vpermt2d	%ymm25, %ymm5, %ymm3	# _10493, tmp7210, _10583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpaddd	%ymm12, %ymm29, %ymm29	# vect_patt_1475.3218, _10660, vect__6099.3236_10661
	vpermt2d	%ymm25, %ymm4, %ymm11	# _10493, tmp7234, _10496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vmovdqa	%ymm3, %ymm12	# _10583, _10662
	vpermt2d	%ymm24, %ymm4, %ymm15	# _10495, tmp7234, _10497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpermt2d	%ymm10, %ymm4, %ymm3	# _10584, tmp7234, _10585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpermt2d	%ymm10, %ymm5, %ymm12	# _10584, tmp7210, _10662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vmovdqa	%ymm11, %ymm10	# _10496, _10639
	vpermt2d	-880(%rbp), %ymm4, %ymm7	# %sfp, tmp7234, _10447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	vpxord	%ymm12, %ymm29, %ymm29	# _10662, vect__6099.3236_10661, vect__6101.3237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpermt2d	%ymm15, %ymm5, %ymm10	# _10497, tmp7210, _10639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpbroadcastd	-164(%rbp), %ymm12	# %sfp, _10637
	vpermt2d	-1072(%rbp), %ymm4, %ymm21	# %sfp, tmp7234, _10448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpermt2d	%ymm26, %ymm4, %ymm31	# _10548, tmp7234, _10549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpermt2d	%ymm15, %ymm4, %ymm11	# _10497, tmp7234, _10498
	vpermt2d	-1136(%rbp), %ymm4, %ymm14	# %sfp, tmp7234, _10449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpbroadcastd	-908(%rbp), %ymm26	# %sfp, _10572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpaddd	%ymm2, %ymm12, %ymm12	# vect_x9_6044.3186, _10637, vect__6083.3228_10638
	vmovdqa	%ymm7, %ymm2	# _10447, _10519
	vpermt2d	-1264(%rbp), %ymm4, %ymm8	# %sfp, tmp7234, _10451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	vpxord	%ymm10, %ymm12, %ymm12	# _10639, vect__6083.3228_10638, vect__6085.3229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpbroadcastd	%edx, %ymm10	# tmp7273, tmp7272
	vpermt2d	%ymm21, %ymm5, %ymm2	# _10448, tmp7210, _10519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	movl	$2036477234, %edx	#, tmp7316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpaddd	%ymm10, %ymm23, %ymm10	# tmp7272, vect_x1_6017.3144, vect__6051.3145_10483
	vmovdqa32	%ymm14, %ymm25	# _10449, _10520
	vpermt2d	-1200(%rbp), %ymm4, %ymm20	# %sfp, tmp7234, _10450
	vpermt2d	-1328(%rbp), %ymm4, %ymm19	# %sfp, tmp7234, _10452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	vpxord	%ymm11, %ymm10, %ymm10	# _10498, vect__6051.3145_10483, vect__6053.3146
	vpermt2d	-1392(%rbp), %ymm4, %ymm13	# %sfp, tmp7234, _10453
	vmovdqa	%ymm2, %ymm11	# _10519, _10519
	vmovdqa	%ymm8, %ymm2	# _10451, _10521
	vpermt2d	-1456(%rbp), %ymm4, %ymm18	# %sfp, tmp7234, _10454
	vpermt2d	%ymm19, %ymm5, %ymm2	# _10452, tmp7210, _10521
	vpermt2d	%ymm20, %ymm5, %ymm25	# _10450, tmp7210, _10520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpaddd	%ymm26, %ymm1, %ymm26	# _10572, vect_patt_1496.3201_10581, vect__6067.3202_10582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vpbroadcastd	-924(%rbp), %ymm1	# %sfp, _10666
	vmovdqa32	%ymm13, %ymm24	# _10453, _10522
	vmovdqa32	%ymm11, %ymm23	# _10519, _10600
	vmovdqa32	%ymm2, %ymm30	# _10521, _10601
	vpermt2d	%ymm18, %ymm5, %ymm24	# _10454, tmp7210, _10522
	vpermt2d	%ymm25, %ymm5, %ymm23	# _10520, tmp7210, _10600
	vpaddd	%ymm6, %ymm1, %ymm6	# vect_patt_1463.3185, _10666, vect__6103.3238_10667
	vpermt2d	%ymm24, %ymm5, %ymm30	# _10522, tmp7210, _10601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vmovdqa32	%ymm23, %ymm1	# _10600, _10668
	vmovdqa	%ymm2, %ymm15	# _10521, _10521
	vmovdqa	.LC25(%rip), %ymm2	#, tmp7294
	vpermt2d	%ymm30, %ymm5, %ymm1	# _10601, tmp7210, _10668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	vpxord	%ymm31, %ymm16, %ymm16	# _10549, vect__6059.3180_10542, vect__6061.3181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	vpxord	%ymm3, %ymm26, %ymm26	# _10585, vect__6067.3202_10582, vect__6069.3203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpbroadcastd	-912(%rbp), %ymm3	# %sfp, _10589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	vpxord	%ymm1, %ymm6, %ymm6	# _10668, vect__6103.3238_10667, vect__6105.3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpermt2d	%ymm30, %ymm4, %ymm23	# _10601, tmp7234, _10602
	vmovdqa	.LC26(%rip), %ymm1	#, tmp7295
	vpermt2d	%ymm24, %ymm4, %ymm15	# _10522, tmp7234, _10524
	vmovdqa32	%ymm6, %ymm31	# vect__6105.3239, _10674
	vpermt2d	%ymm25, %ymm4, %ymm11	# _10520, tmp7234, _10523
	vpermt2d	%ymm21, %ymm4, %ymm7	# _10448, tmp7234, _10455
	vpermt2d	%ymm17, %ymm1, %ymm6	# vect__6109.3241, tmp7295, _10675
	vpermt2d	%ymm17, %ymm2, %ymm31	# vect__6109.3241, tmp7294, _10674
	vpermt2d	%ymm18, %ymm4, %ymm13	# _10454, tmp7234, _10458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vprold	$7, -1648(%rbp), %ymm17	#, %sfp, vect_patt_1484.3212_10598
	vpermt2d	%ymm20, %ymm4, %ymm14	# _10450, tmp7234, _10456
	vpermt2d	%ymm19, %ymm4, %ymm8	# _10452, tmp7234, _10457
	vmovdqa32	%ymm7, %ymm18	# _10455, _10568
	vpermt2d	%ymm14, %ymm5, %ymm18	# _10456, tmp7210, _10568
	vmovdqa32	%ymm8, %ymm19	# _10457, _10569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpaddd	-624(%rbp), %ymm27, %ymm27	# %sfp, _8947, vect__6095.3234_10657
	vmovdqa32	.LC29(%rip), %ymm20	#, tmp7333
	vpermt2d	%ymm13, %ymm5, %ymm19	# _10458, tmp7210, _10569
	vpermt2d	%ymm13, %ymm4, %ymm8	# _10458, tmp7234, _10460
	vpermt2d	%ymm14, %ymm4, %ymm7	# _10456, tmp7234, _10459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vmovdqa	-688(%rbp), %ymm13	# %sfp, vect_x8_6032.3219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpaddd	%ymm3, %ymm17, %ymm3	# _10589, vect_patt_1484.3212_10598, vect__6071.3213_10599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vpxord	%ymm23, %ymm3, %ymm3	# _10602, vect__6071.3213_10599, vect__6073.3214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpbroadcastd	%edx, %ymm23	# tmp7316, tmp7315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	movl	$1634760805, %edx	#, tmp7362
	vmovdqa32	%ymm3, %ymm17	# vect__6073.3214, _10619
	vpermt2d	%ymm0, %ymm1, %ymm3	# vect__6077.3225, tmp7295, _10620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpaddd	%ymm23, %ymm22, %ymm23	# tmp7315, vect_x2_6029.3162, vect__6055.3163_10518
	vpermt2d	%ymm0, %ymm2, %ymm17	# vect__6077.3225, tmp7294, _10619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vpbroadcastd	-168(%rbp), %ymm0	# %sfp, _10643
	vpaddd	%ymm9, %ymm0, %ymm9	# vect_x10_6008.3197, _10643, vect__6087.3230_10644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vmovdqa	%ymm11, %ymm0	# _10523, _10645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vpermt2d	%ymm15, %ymm4, %ymm11	# _10524, tmp7234, _10525
	vpxord	%ymm11, %ymm23, %ymm23	# _10525, vect__6055.3163_10518, vect__6057.3164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vpermt2d	%ymm15, %ymm5, %ymm0	# _10524, tmp7210, _10645
	vmovdqa	.LC28(%rip), %ymm15	#, tmp7332
	vmovdqa32	%ymm23, %ymm30	# vect__6057.3164, _10551
	vpermt2d	%ymm16, %ymm1, %ymm23	# vect__6061.3181, tmp7295, _10552
	vpxord	%ymm0, %ymm9, %ymm0	# _10645, vect__6087.3230_10644, vect__6089.3231
	vpermt2d	%ymm16, %ymm2, %ymm30	# vect__6061.3181, tmp7294, _10551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovdqa32	%ymm18, %ymm16	# _10568, _10658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vpermt2d	%ymm19, %ymm4, %ymm18	# _10569, tmp7234, _10570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpermt2d	%ymm19, %ymm5, %ymm16	# _10569, tmp7210, _10658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vpermi2d	%ymm8, %ymm7, %ymm5	# _10460, _10459, _10635
	vmovdqa	%ymm0, %ymm9	# vect__6089.3231, _10651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vpxord	%ymm16, %ymm27, %ymm16	# _10658, vect__6095.3234_10657, vect__6097.3235
	vpermt2d	%ymm28, %ymm2, %ymm9	# vect__6093.3233, tmp7294, _10651
	vpermt2d	%ymm28, %ymm1, %ymm0	# vect__6093.3233, tmp7295, _10652
	vmovdqa32	%ymm16, %ymm21	# vect__6097.3235, _10664
	vpermt2d	%ymm29, %ymm1, %ymm16	# vect__6101.3237, tmp7295, _10665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpermi2d	%ymm8, %ymm7, %ymm4	# _10460, _10459, _10461
	vmovdqa32	%ymm16, %ymm24	# _10665, _10678
	vpermt2d	%ymm6, %ymm20, %ymm16	# _10675, tmp7333, _10679
	vpermt2d	%ymm29, %ymm2, %ymm21	# vect__6101.3237, tmp7294, _10664
	vpermt2d	%ymm6, %ymm15, %ymm24	# _10675, tmp7332, _10678
	vmovdqa32	%ymm21, %ymm22	# _10664, _10676
	vpermt2d	%ymm31, %ymm20, %ymm21	# _10674, tmp7333, _10677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vprold	$7, -1520(%rbp), %ymm6	#, %sfp, vect_patt_1460.3190_10566
	vpermt2d	%ymm31, %ymm15, %ymm22	# _10674, tmp7332, _10676
	vpaddd	-752(%rbp), %ymm6, %ymm6	# %sfp, vect_patt_1460.3190_10566, vect__6063.3191_10567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vpxord	%ymm18, %ymm6, %ymm6	# _10570, vect__6063.3191_10567, vect__6065.3192
	vmovdqa32	%ymm6, %ymm18	# vect__6065.3192, _10587
	vpermt2d	%ymm26, %ymm1, %ymm6	# vect__6069.3203, tmp7295, _10588
	vpermt2d	%ymm26, %ymm2, %ymm18	# vect__6069.3203, tmp7294, _10587
	vmovdqa32	%ymm18, %ymm19	# _10587, _10621
	vpermt2d	%ymm17, %ymm20, %ymm18	# _10619, tmp7333, _10622
	vpermt2d	%ymm17, %ymm15, %ymm19	# _10619, tmp7332, _10621
	vmovdqa32	%ymm6, %ymm17	# _10588, _10623
	vpermt2d	%ymm3, %ymm20, %ymm6	# _10620, tmp7333, _10624
	vpermt2d	%ymm3, %ymm15, %ymm17	# _10620, tmp7332, _10623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vpaddd	-816(%rbp), %ymm13, %ymm3	# %sfp, vect_x8_6032.3219, vect__6079.3226_10634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	vpxord	%ymm5, %ymm3, %ymm3	# _10635, vect__6079.3226_10634, vect__6081.3227
	vmovdqa	%ymm3, %ymm5	# vect__6081.3227, _10641
	vpermt2d	%ymm12, %ymm1, %ymm3	# vect__6085.3229, tmp7295, _10642
	vpermt2d	%ymm12, %ymm2, %ymm5	# vect__6085.3229, tmp7294, _10641
	vmovdqa	%ymm5, %ymm12	# _10641, _10653
	vpermt2d	%ymm9, %ymm20, %ymm5	# _10651, tmp7333, _10654
	vpermt2d	%ymm9, %ymm15, %ymm12	# _10651, tmp7332, _10653
	vmovdqa	%ymm3, %ymm9	# _10642, _10655
	vpermt2d	%ymm0, %ymm20, %ymm3	# _10652, tmp7333, _10656
	vpermt2d	%ymm0, %ymm15, %ymm9	# _10652, tmp7332, _10655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpbroadcastd	%edx, %ymm0	# tmp7362, tmp7361
	vpaddd	-368(%rbp), %ymm0, %ymm0	# %sfp, tmp7361, vect__6047.3105_10411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpxord	%ymm4, %ymm0, %ymm0	# _10461, vect__6047.3105_10411, vect__6049.3124
	vpermi2d	%ymm10, %ymm0, %ymm2	# vect__6053.3146, vect__6049.3124, _10500
	vpermi2d	%ymm10, %ymm0, %ymm1	# vect__6053.3146, vect__6049.3124, _10501
	vmovdqa	%ymm2, %ymm0	# _10500, _10553
	vpermt2d	%ymm30, %ymm20, %ymm2	# _10551, tmp7333, _10554
	vpermt2d	%ymm30, %ymm15, %ymm0	# _10551, tmp7332, _10553
	vpermi2d	%ymm23, %ymm1, %ymm15	# _10552, _10501, _10555
	vpermt2d	%ymm23, %ymm20, %ymm1	# _10552, tmp7333, _10556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vshufi32x4	$0, %ymm19, %ymm0, %ymm4	#, _10621, _10553, _10625
	vshufi32x4	$3, %ymm19, %ymm0, %ymm0	#, _10621, _10553, _10626
	vmovdqu	%ymm0, 64(%rax)	# _10626, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 64B]
	vshufi32x4	$0, %ymm18, %ymm2, %ymm0	#, _10622, _10554, _10627
	vshufi32x4	$3, %ymm18, %ymm2, %ymm2	#, _10622, _10554, _10628
	vmovdqu	%ymm0, 128(%rax)	# _10627, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 128B]
	vshufi32x4	$0, %ymm21, %ymm5, %ymm0	#, _10677, _10654, _10682
	vshufi32x4	$3, %ymm21, %ymm5, %ymm5	#, _10677, _10654, _10683
	vmovdqu	%ymm4, (%rax)	# _10625, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704]
	vshufi32x4	$0, %ymm22, %ymm12, %ymm4	#, _10676, _10653, _10680
	vshufi32x4	$3, %ymm22, %ymm12, %ymm12	#, _10676, _10653, _10681
	vmovdqu	%ymm0, 160(%rax)	# _10682, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 160B]
	vshufi32x4	$0, %ymm17, %ymm15, %ymm0	#, _10623, _10555, _10629
	vshufi32x4	$3, %ymm17, %ymm15, %ymm15	#, _10623, _10555, _10630
	vmovdqu	%ymm4, 32(%rax)	# _10680, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 32B]
	vmovdqu	%ymm12, 96(%rax)	# _10681, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 96B]
	vmovdqu	%ymm2, 192(%rax)	# _10628, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 192B]
	vmovdqu	%ymm5, 224(%rax)	# _10683, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 224B]
	vmovdqu	%ymm0, 256(%rax)	# _10629, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 256B]
	vshufi32x4	$0, %ymm24, %ymm9, %ymm0	#, _10678, _10655, _10684
	vshufi32x4	$3, %ymm24, %ymm9, %ymm9	#, _10678, _10655, _10685
	vmovdqu	%ymm0, 288(%rax)	# _10684, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 288B]
	vshufi32x4	$0, %ymm6, %ymm1, %ymm0	#, _10624, _10556, _10631
	vshufi32x4	$3, %ymm6, %ymm1, %ymm1	#, _10624, _10556, _10632
	vmovdqu	%ymm0, 384(%rax)	# _10631, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 384B]
	vshufi32x4	$0, %ymm16, %ymm3, %ymm0	#, _10679, _10656, _10686
	vshufi32x4	$3, %ymm16, %ymm3, %ymm3	#, _10679, _10656, _10687
	vmovdqu	%ymm15, 320(%rax)	# _10630, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 320B]
	vmovdqu	%ymm9, 352(%rax)	# _10685, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 352B]
	vmovdqu	%ymm0, 416(%rax)	# _10686, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 416B]
	vmovdqu	%ymm1, 448(%rax)	# _10632, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 448B]
	vmovdqu	%ymm3, 480(%rax)	# _10687, MEM <vector(8) unsigned int> [(char * {ref-all})vectp_out.3243_10704 + 480B]
	testb	$7, %dil	#, niters.59
	je	.L15	#,
	movq	%rdi, %rax	# niters.59, niters.59
	andq	$-8, %rax	#, niters.59
	addl	%eax, -240(%rbp)	# niters_vector_mult_vf.1655, %sfp
	movq	%rax, %rdx	# niters_vector_mult_vf.1655, _8941
	salq	$6, %rdx	#, _8941
	addq	%rdx, -304(%rbp)	# _8941, %sfp
.L14:
	movq	-304(%rbp), %rax	# %sfp, tmp.1657
	movq	%r14, -816(%rbp)	# plaintext, %sfp
	addq	%r14, %rax	# plaintext, ivtmp.3291
	movq	%rax, -688(%rbp)	# ivtmp.3291, %sfp
	.p2align 4
	.p2align 3
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-960(%rbp), %edi	# %sfp, _3284
	movl	-240(%rbp), %eax	# %sfp, x12_7942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-152(%rbp), %edx	# %sfp, _29
	movl	-148(%rbp), %r13d	# %sfp, x4_7945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edi, %eax	# _3284, x12_7942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-892(%rbp), %esi	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-952(%rbp), %r11d	# %sfp, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_7942, _7943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdx,%rax), %r14d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-968(%rbp), %edx	# %sfp, x15_7954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-896(%rbp), %ecx	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_7945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-964(%rbp), %r10d	# %sfp, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-884(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_7945, _7946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdi,%r13), %r9d	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-948(%rbp), %edi	# %sfp, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_7948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _122, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_7948, _7949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _7949, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %eax	# x1, x12_7965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %edx	# x0, x15_7954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_7965, _7966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %ecx	# _7966, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_7951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x15_7954, _7955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%rdx), %r12d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_7951, _7952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _7952, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edi	# x10, x5_7957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %esi	#, x5_7957, _7958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _7958, x0
	xorl	%r9d, %edx	# x0, x15_7960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edi	#, x15_7960, _7961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-928(%rbp), %edx	# %sfp, x6_7968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%edi, -368(%rbp)	# _7961, %sfp
	addl	%edi, %r12d	# _7961, x10
	xorl	%r12d, %esi	# x10, x5_7963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ecx, %edx	# x11, x6_7968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_7963, _7964
	rorx	$20, %edx, %edx	#, x6_7968, _7969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r11,%rdx), %ebx	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-900(%rbp), %r11d	# %sfp, x7_7977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_7971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_7971, _7972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %ecx	# _7972, x11
	movl	%ecx, -432(%rbp)	# x11, %sfp
	xorl	%ecx, %edx	# x11, x6_7974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-956(%rbp), %ecx	# %sfp, _173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_7974, _7975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r14d	# _173, x8
	xorl	%r14d, %r11d	# x8, x7_7977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r11d, %r8d	#, x7_7977, _7978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-904(%rbp), %r11d	# %sfp, x2
	addl	%r8d, %r11d	# _7978, x2
	xorl	%r11d, %ecx	# x2, x13_7980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %edi	#, x13_7980, _7981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-888(%rbp), %ecx	# %sfp, x14_7986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r14d	# _7981, x8
	xorl	%r14d, %r8d	# x8, x7_7983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_7986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_7983, _7984
	rorx	$16, %ecx, %ecx	#, x14_7986, _7987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _7987, x9
	xorl	%r15d, %r13d	# x9, x4_7989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_7989, _7990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _7990, x3
	xorl	%r10d, %ecx	# x3, x14_7992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_7992, _7993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _7993, x9
	xorl	%r15d, %r13d	# x9, x4_7995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_7995, _7996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _7996, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _7964, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _7984, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_7998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _7975, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_7998, _7999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _7999, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8010, _8011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8011, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_8001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_8001, _8002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _8002, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8013, _8014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8014, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8022, _8023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8023, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8004, _8005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _8005, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8016, _8017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_8007
	movl	%r14d, -496(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8025, _8026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8026, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r14d	#, x4_8007, _8008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rdi), %r13d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, _7961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -560(%rbp)	# x9, %sfp
	xorl	%r13d, %esi	# x9, x5_8019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8028, _8029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8029, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _7961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8019, _8020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8020, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r13d	#, _7961, _8035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8031, _8032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r15d	# _8035, x11
	xorl	%r15d, %r8d	# x11, x7_8037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8037, _8038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8038, x3
	xorl	%r10d, %r13d	# x3, x15_8040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_8040, _8041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r15d	# _8041, x11
	xorl	%r15d, %r8d	# x11, x7_8043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r13d	# x0, x15_8046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8032, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8008, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r13d	#, x15_8046, _8047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r12d	# _8047, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8043, _8044
	rorx	$16, %eax, %eax	#, x12_8058, _8059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8059, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8044, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8049, _8050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8050, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8061, _8062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8062, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r13d	# x0, x15_8052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8070, _8071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_8052, _8053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -368(%rbp)	# _8053, %sfp
	addl	%r13d, %r12d	# _8053, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8064, _8065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8065, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_8067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8082, _8083
	rorx	$25, %esi, %esi	#, x5_8055, _8056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8067, _8068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rdi), %r13d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8083, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8073, _8074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8074, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, x4_8085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8085, _8086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8086, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8076, _8077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8077, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8088, _8089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8089, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8079, _8080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, x4_8091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8091, _8092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8092, x0
	xorl	%r9d, %eax	# x0, x12_8094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8094, _8095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8095, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8056, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8068, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8080, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8097, _8098
	rorx	$16, %edi, %edi	#, x13_8106, _8107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8098, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8107, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8118, _8119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8119, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8100, _8101
	rorx	$20, %esi, %esi	#, x5_8109, _8110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8101, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8110, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8103, _8104
	rorx	$24, %edi, %edi	#, x13_8112, _8113
	movl	%r14d, -560(%rbp)	# _8104, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rdi), %r14d	#, x9
	xorl	%r14d, %esi	# x9, x5_8115
	movl	%r14d, -496(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8121, _8122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8122, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8115, _8116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8116, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8130, _8131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8131, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8124, _8125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8125, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8133, _8134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8134, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8127, _8128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, x15_8136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8136, _8137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8137, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8142, _8143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8143, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8128, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8139, _8140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8140, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8145, _8146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8146, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8154, _8155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8155, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8166, _8167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8148, _8149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8149, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8167, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8157, _8158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8158, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8149, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8169, _8170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8170, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8160, _8161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8161, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8151, _8152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_8163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8172, _8173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8173, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _8104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8163, _8164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8175, _8176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8104, x3
	xorl	%r10d, %ecx	# x3, x14_8178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8178, _8179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8179, x9
	xorl	%r15d, %r14d	# x9, _8104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8181, _8182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8182, x3
	xorl	%r10d, %ecx	# x3, x14_8184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8184, _8185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8185, x9
	xorl	%r15d, %r14d	# x9, x4_8187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8187, _8188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8188, x0
	xorl	%r9d, %eax	# x0, x12_8190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8190, _8191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8191, x8
	xorl	%r13d, %r14d	# x8, x4_8193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8152, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8164, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8176, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8193, _8194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8194, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8202, _8203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8203, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8214, _8215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8196, _8197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8197, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8215, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8205, _8206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8206, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8199, _8200
	movl	%r14d, -560(%rbp)	# _8200, %sfp
	rorx	$20, %edx, %edx	#, x6_8217, _8218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8208, _8209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8209, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8218, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x9, %sfp
	xorl	%r15d, %esi	# x9, x5_8211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8211, _8212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8212, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8220, _8221
	rorx	$16, %r14d, %r14d	#, x15_8226, _8227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8227, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8221, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8229, _8230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8230, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8223, _8224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, x15_8232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8232, _8233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8233, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8238, _8239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8239, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8224, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8235, _8236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8236, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8241, _8242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8242, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8250, _8251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8251, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8262, _8263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8244, _8245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8245, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8263, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8253, _8254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8254, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8245, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _8200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8265, _8266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8266, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8256, _8257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8257, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8200, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8268, _8269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8269, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8247, _8248
	rorx	$16, %ecx, %ecx	#, x14_8274, _8275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8275, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8259, _8260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _8200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8271, _8272
	rorx	$20, %r14d, %r14d	#, x4_8277, _8278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8278, x3
	xorl	%r10d, %ecx	# x3, x14_8280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8280, _8281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8281, x9
	xorl	%r15d, %r14d	# x9, x4_8283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8283, _8284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8284, x0
	xorl	%r9d, %eax	# x0, x12_8286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8286, _8287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8287, x8
	xorl	%r13d, %r14d	# x8, x4_8289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8248, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8260, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8272, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8289, _8290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8290, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8298, _8299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8299, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8310, _8311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8292, _8293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8293, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8311, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8301, _8302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8302, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8295, _8296
	movl	%r14d, -560(%rbp)	# _8296, %sfp
	rorx	$20, %edx, %edx	#, x6_8313, _8314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8304, _8305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8305, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8314, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x9, %sfp
	xorl	%r15d, %esi	# x9, x5_8307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8307, _8308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8308, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8316, _8317
	rorx	$16, %r14d, %r14d	#, x15_8322, _8323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8323, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8317, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8325, _8326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8326, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8319, _8320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, x15_8328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8328, _8329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8329, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8334, _8335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8335, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8320, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8331, _8332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8332, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8337, _8338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8338, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8346, _8347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8347, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8358, _8359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8340, _8341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8341, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8359, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8349, _8350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8350, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8341, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _8296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8361, _8362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8362, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8352, _8353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8353, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8296, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8364, _8365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8365, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8343, _8344
	rorx	$16, %ecx, %ecx	#, x14_8370, _8371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8371, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8355, _8356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _8296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8367, _8368
	rorx	$20, %r14d, %r14d	#, x4_8373, _8374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8374, x3
	xorl	%r10d, %ecx	# x3, x14_8376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8376, _8377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8377, x9
	xorl	%r15d, %r14d	# x9, x4_8379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8379, _8380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8380, x0
	xorl	%r9d, %eax	# x0, x12_8382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8382, _8383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8383, x8
	xorl	%r13d, %r14d	# x8, x4_8385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8344, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8356, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8368, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8385, _8386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8386, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8394, _8395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8395, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8406, _8407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8388, _8389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8389, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8407, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8397, _8398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8398, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8391, _8392
	movl	%r14d, -560(%rbp)	# _8392, %sfp
	rorx	$20, %edx, %edx	#, x6_8409, _8410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8400, _8401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8401, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8410, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x9, %sfp
	xorl	%r15d, %esi	# x9, x5_8403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8403, _8404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8404, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8412, _8413
	rorx	$16, %r14d, %r14d	#, x15_8418, _8419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8419, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8413, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8421, _8422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8422, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8415, _8416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, x15_8424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8424, _8425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8425, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8430, _8431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8431, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8416, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8427, _8428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8428, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8433, _8434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8434, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8442, _8443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8443, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8454, _8455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8436, _8437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8437, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8455, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8445, _8446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8446, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8437, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _8392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8457, _8458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8458, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8448, _8449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8449, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8392, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8460, _8461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8461, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8439, _8440
	rorx	$16, %ecx, %ecx	#, x14_8466, _8467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8467, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8451, _8452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _8392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8463, _8464
	rorx	$20, %r14d, %r14d	#, x4_8469, _8470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8470, x3
	xorl	%r10d, %ecx	# x3, x14_8472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8472, _8473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8473, x9
	xorl	%r15d, %r14d	# x9, x4_8475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8475, _8476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8476, x0
	xorl	%r9d, %eax	# x0, x12_8478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8478, _8479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8479, x8
	xorl	%r13d, %r14d	# x8, x4_8481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8440, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8452, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8464, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8481, _8482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8482, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8490, _8491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8491, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8502, _8503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8484, _8485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8485, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8503, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8493, _8494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8494, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8487, _8488
	movl	%r14d, -560(%rbp)	# _8488, %sfp
	rorx	$20, %edx, %edx	#, x6_8505, _8506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8496, _8497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8497, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8506, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8499
	movl	%r15d, -496(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8499, _8500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8500, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8508, _8509
	rorx	$16, %r14d, %r14d	#, x15_8514, _8515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8515, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8509, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8517, _8518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8518, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8511, _8512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, x15_8520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8520, _8521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8521, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8526, _8527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8527, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8512, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8523, _8524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8524, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8529, _8530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8530, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8538, _8539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8539, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8550, _8551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8532, _8533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8533, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8551, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8541, _8542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8542, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8533, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8553, _8554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8554, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8544, _8545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8545, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8535, _8536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_8547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8556, _8557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r13d	# _8557, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _8488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r8d	# x8, x7_8559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8547, _8548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8559, _8560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8488, x3
	xorl	%r10d, %ecx	# x3, x14_8562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8562, _8563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8563, x9
	xorl	%r15d, %r14d	# x9, _8488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8565, _8566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r10d	# _8566, x3
	xorl	%r10d, %ecx	# x3, x14_8568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8568, _8569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r15d	# _8569, x9
	xorl	%r15d, %r14d	# x9, x4_8571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_8571, _8572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8572, x0
	xorl	%r9d, %eax	# x0, x12_8574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8574, _8575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8575, x8
	xorl	%r13d, %r14d	# x8, x4_8577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8536, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8548, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8560, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_8577, _8578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _8578, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8586, _8587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8587, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8598, _8599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x9, x5_8589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8580, _8581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _8581, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8599, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8589, _8590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8590, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_8583
	movl	%r13d, -496(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r13d	#, x4_8583, _8584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, _8533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8592, _8593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r15d	# _8593, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8601, _8602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8602, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -560(%rbp)	# x9, %sfp
	xorl	%r15d, %esi	# x9, x5_8595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r14d	# x3, _8533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8604
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8610, _8611
	rorx	$25, %esi, %esi	#, x5_8595, _8596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8596, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8604, _8605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r12d	# _8605, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8611, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_8607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8607, _8608
	rorx	$20, %r8d, %r8d	#, x7_8613, _8614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8614, x3
	xorl	%r10d, %r14d	# x3, x15_8616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8616, _8617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _8617, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_8622, _8623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8623, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r8d	# x11, x7_8619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x10, x5_8625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8608, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _8584, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8619, _8620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8625, _8626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8626, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8634, _8635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _8635, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_8628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x14_8658, _8659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_8637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_8628, _8629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _8629, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8620, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_8637, _8638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %ebx	# _8638, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# _8629, %sfp
	xorl	%r12d, %esi	# x10, x5_8631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r12d, -432(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8631, _8632
	rorx	$24, %eax, %eax	#, x12_8640, _8641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rax), %r14d	#, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r12d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -624(%rbp)	# x11, %sfp
	xorl	%r14d, %edx	# x11, x6_8643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edi, %edi	#, x13_8646, _8647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rcx), %r14d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r12d	# _8647, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_8643, _8644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x9, x4_8661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %r8d	# x8, x7_8649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_8661, _8662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _8662, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %r8d	#, x7_8649, _8650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r11d	# _8650, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %ecx	# x3, x14_8664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edi	# x2, x13_8652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x14_8664, _8665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r14d	# _8665, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edi, %edi	#, x13_8652, _8653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r12d	# _8653, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x9, x4_8667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %r8d	# x8, x7_8655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_8667, _8668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _8668, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r8d, %r8d	#, x7_8655, _8656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_8670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8670, _8671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r12d	# _8671, x8
	xorl	%r12d, %r13d	# x8, x4_8673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_8673, _8674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _8674, x0
	xorl	%r9d, %eax	# x0, x12_8676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8632, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _8644, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r10d	# _8656, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8676, _8677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r12,%rax), %r15d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %edi	# x1, x13_8682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %ecx	# x2, x14_8694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r13d	# x8, x4_8679
	movl	%r15d, -496(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, _8629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r12d	#, x4_8679, _8680
	rorx	$16, %edi, %r13d	#, x13_8682, _8683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r14d	# _8683, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	movl	%r12d, -752(%rbp)	# _8680, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %esi	# x9, x5_8685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %r12d	#, x14_8694, _8695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _8629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8685, _8686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8686, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_8706, _8707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r13d	# x1, x13_8688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x13_8688, _8689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r14,%r13), %edi	#, x9
	movl	%edi, -560(%rbp)	# x9, %sfp
	xorl	%edi, %esi	# x9, x5_8691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %edi	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8691, _8692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8692, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdi,%r12), %r14d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-624(%rbp), %edi	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edx	# x10, x6_8697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %ecx	#, x6_8697, _8698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdi,%r15), %edx	#, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _8698, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edx, %r8d	# x11, x7_8709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r12d	# x2, x14_8700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r8d, %edi	#, x7_8709, _8710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r10d	# _8710, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r12d, %r12d	#, x14_8700, _8701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r12d, %r14d	# _8701, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_8712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x10, x6_8703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_8712, _8713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %edx	# _8713, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x0, x15_8718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_8703, _8704
	rorx	$16, %r15d, %r15d	#, x15_8718, _8719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _8719, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edx, %edi	# x11, x7_8715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _8704, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %esi	# x10, x5_8721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_8715, _8716
	rorx	$20, %esi, %esi	#, x5_8721, _8722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8722, x0
	xorl	%r9d, %r15d	# x0, x15_8724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_8724, _8725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _8725, x10
	xorl	%r14d, %esi	# x10, x5_8727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _8716, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -368(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r13d	# x2, x13_8742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8730, _8731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %edx	# _8731, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r14d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edx, %ecx	# x11, x6_8733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r8d	#, x13_8742, _8743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-752(%rbp), %r13d	# %sfp, _8680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8727, _8728
	rorx	$20, %ecx, %ecx	#, x6_8733, _8734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _8734, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r14d	# _8743, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _8680, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x8, x7_8745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8728, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r12d	# x3, x14_8754
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8736, _8737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %edx	# _8737, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_8745, _8746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%edx, -432(%rbp)	# x11, %sfp
	xorl	%edx, %ecx	# x11, x6_8739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r12d, %edx	#, x14_8754, _8755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _8746, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r12d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x13_8748
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_8739, _8740
	rorx	$24, %r8d, %r8d	#, x13_8748, _8749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r14d	# _8749, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r12d	# _8755, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x8, x7_8751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %r13d	# x9, _8680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_8751, _8752
	rorx	$20, %r13d, %r13d	#, x4_8757, _8758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _8758, x3
	xorl	%r10d, %edx	# x3, x14_8760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_8760, _8761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r12d	# _8761, x9
	xorl	%r12d, %r13d	# x9, x4_8763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_8763, _8764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _8764, x0
	xorl	%r9d, %eax	# x0, x12_8766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8766, _8767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _8767, x8
	xorl	%r14d, %r13d	# x8, x4_8769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_8769, _8770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _8770, x0
	xorl	%r9d, %eax	# x0, x12_8772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_8772, _8773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _8773, x8
	xorl	%r14d, %r13d	# x8, x4_8775
	movl	%r14d, -496(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x13_8778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _8740, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r14d	#, x4_8775, _8776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edx	# x2, x14_8790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x13_8778, _8779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _8779, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	movl	%r14d, -560(%rbp)	# _8776, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r10d	# _8752, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x9, x5_8781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_8790, _8791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r14d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_8802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_8781, _8782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _8782, x1
	xorl	%ebx, %r8d	# x1, x13_8784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_8802, _8803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r14,%rdx), %r13d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x13_8784, _8785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _8785, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x6_8793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x9, x5_8787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _8803, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x6_8793, _8794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _8794, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8787, _8788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x11, x7_8805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8788, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edx	# x2, x14_8796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_8805, _8806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r10d	# _8806, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_8796, _8797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r13d	# _8797, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_8808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x6_8799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_8808, _8809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _8809, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x0, x15_8814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_8799, _8800
	rorx	$16, %r15d, %r15d	#, x15_8814, _8815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _8815, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _8800, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x11, x7_8811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %esi	# x10, x5_8817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_8811, _8812
	rorx	$20, %esi, %esi	#, x5_8817, _8818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _8818, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_8826, _8827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _8827, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x0, x15_8820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_8820, _8821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _8821, x10
	movl	%r15d, -368(%rbp)	# _8821, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x11, x6_8829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _8812, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x6_8829, _8830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _8830, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	-560(%rbp), %r10d	# %sfp, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x13_8838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -432(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_8832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %edx	# x3, x14_8850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x13_8838, _8839
	rorx	$24, %eax, %eax	#, x12_8832, _8833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%r8), %r13d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_8850, _8851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r12,%rdx), %r15d	#, x9
	movl	-560(%rbp), %r12d	# %sfp, _8776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_8841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _8833, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_8841, _8842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _8842, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	addl	$1634760805, %r9d	#, _8861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r12d	# x9, _8776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x13_8844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x11, x6_8835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	addl	$857760878, %ebx	#, _8865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r12d, %r12d	#, x4_8853, _8854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r12d, %r10d	# _8854, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x13_8844, _8845
	rorx	$25, %ecx, %ecx	#, x6_8835, _8836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %edx	# x3, x14_8856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r8d, -496(%rbp)	# _8845, %sfp
	addl	%r8d, %r13d	# _8845, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	addl	$2036477234, %r11d	#, _8869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_8856, _8857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r15d	# _8857, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_8847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	addl	$1797285236, %r10d	#, _8873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r12d	# x9, x4_8859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_8847, _8848
	rorx	$25, %r12d, %r12d	#, x4_8859, _8860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	addl	-148(%rbp), %r12d	# %sfp, _8877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	addl	-912(%rbp), %ecx	# %sfp, _8885
	vmovd	%ecx, %xmm3	# _8885, _8885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	movl	-432(%rbp), %r8d	# %sfp, x10
	movl	-168(%rbp), %ecx	# %sfp, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	-432(%rbp), %esi	# %sfp, x5_8823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	addl	-916(%rbp), %edi	# %sfp, _8889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	addl	%ecx, %r8d	# _31, _8901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	addl	-152(%rbp), %r13d	# %sfp, _8893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_8823, _8824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	addl	-164(%rbp), %r15d	# %sfp, _8897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vmovd	%r8d, %xmm2	# _8901, _8901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	movl	-240(%rbp), %r8d	# %sfp, tmp.1656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	addl	-908(%rbp), %esi	# %sfp, _8881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r13d, %xmm7	# _8893, _8893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	addl	-172(%rbp), %r14d	# %sfp, _8905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	leal	(%r8,%rax), %ecx	#, _8909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	movl	-368(%rbp), %eax	# %sfp, _8821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r14d, %xmm2, %xmm2	# _8905, _8901, tmp7722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	movl	-496(%rbp), %r8d	# %sfp, _8845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovd	%ecx, %xmm0	# _8909, _8909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	movl	-176(%rbp), %ecx	# %sfp, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	addl	-920(%rbp), %r8d	# %sfp, _8845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	addl	-924(%rbp), %edx	# %sfp, _8917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r8d, %xmm0, %xmm0	# _8913, _8909, tmp7720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:300:         c12++;
	addl	$1, -240(%rbp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%edx, %xmm6	# _8917, _8917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	addl	%ecx, %eax	# _36, _8921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	movq	-160(%rbp), %rdx	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %eax, %xmm6, %xmm1	# _8921, _8917, tmp7719
	vmovd	%r11d, %xmm6	# _8869, _8869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	movq	-304(%rbp), %rax	# %sfp, tmp.1657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm1, %xmm0, %xmm1	# tmp7719, tmp7720, tmp7718
	vpinsrd	$1, %r15d, %xmm7, %xmm0	# _8897, _8893, tmp7723
	vmovd	%r12d, %xmm7	# _8877, _8877
	vpunpcklqdq	%xmm2, %xmm0, %xmm0	# tmp7722, tmp7723, tmp7721
	vpinsrd	$1, %edi, %xmm3, %xmm2	# _8889, _8885, tmp7726
	vpinsrd	$1, %r10d, %xmm6, %xmm3	# _8873, _8869, tmp7729
	movq	-688(%rbp), %rdi	# %sfp, ivtmp.3291
	vinserti32x4	$0x1, %xmm1, %ymm0, %ymm1	# tmp7718, tmp7721, tmp7717
	vpinsrd	$1, %esi, %xmm7, %xmm0	# _8881, _8877, tmp7727
	vmovd	%r9d, %xmm7	# _8861, _8861
	vpunpcklqdq	%xmm2, %xmm0, %xmm2	# tmp7726, tmp7727, tmp7725
	vpinsrd	$1, %ebx, %xmm7, %xmm0	# _8865, _8861, tmp7730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rdi	#, ivtmp.3291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm3, %xmm0, %xmm0	# tmp7729, tmp7730, tmp7728
	vinserti32x4	$0x1, %xmm2, %ymm0, %ymm0	# tmp7725, tmp7728, tmp7724
	vinserti32x8	$0x1, %ymm1, %zmm0, %zmm0	# tmp7717, tmp7724, _5967
	vpxord	-64(%rdi), %zmm0, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5950], _5967, vect__8863.3261_5970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	movq	%rdi, -688(%rbp)	# ivtmp.3291, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vmovdqu32	%zmm0, (%rdx,%rax)	# vect__8863.3261_5970, MEM <vector(16) unsigned int> [(char * {ref-all})out_43(D) + offset_7938 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rax	#, tmp.1657
	movq	%rax, -304(%rbp)	# tmp.1657, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	cmpq	-944(%rbp), %rax	# %sfp, tmp.1657
	jb	.L16	#,
.L61:
	movq	-816(%rbp), %r14	# %sfp, plaintext
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:304:     if (offset < ptxt_size) {
	movq	-936(%rbp), %rbx	# %sfp, ptxt_size
	cmpq	%rbx, -304(%rbp)	# ptxt_size, %sfp
	jb	.L63	#,
	vzeroupper
.L11:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-176(%rbp), %eax	# %sfp, _36
	movl	-908(%rbp), %edx	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	leaq	-112(%rbp), %rdi	#, tmp8098
	movl	-152(%rbp), %r9d	# %sfp,
	movl	-916(%rbp), %r8d	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %r14	#, tmp8099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-912(%rbp), %ecx	# %sfp,
	movl	-148(%rbp), %esi	# %sfp,
	pushq	%rax	# _36
	movl	-924(%rbp), %eax	# %sfp, _35
	pushq	%rax	# _35
	movl	-920(%rbp), %eax	# %sfp, _34
	pushq	%rax	# _34
	movl	-172(%rbp), %eax	# %sfp, _32
	pushq	$0	#
	pushq	%rax	# _32
	movl	-168(%rbp), %eax	# %sfp, _31
	pushq	%rax	# _31
	movl	-164(%rbp), %eax	# %sfp, _30
	pushq	%rax	# _30
	call	chacha20_keystream_block_scalar.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:342:     memcpy(&r, poly1305_key, 16);
	movq	-104(%rbp), %r13	# MEM <uint128_t> [(char * {ref-all})_1303], _47
	movq	-112(%rbp), %r12	# MEM <uint128_t> [(char * {ref-all})_1303], _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%edx, %edx	#
	movabsq	$576460743847706622, %rax	#, tmp8101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:345:     memcpy(&s, poly1305_key + 16, 16);
	vmovdqa	-96(%rbp), %xmm2	# MEM <uint128_t> [(char * {ref-all})_1303 + 16B], _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	addq	$56, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r12, %r14	# _47, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	movq	%r13, %r12	# _80, _80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r13, %r15	# _47, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%r13d, %r13d	# _80
	shrq	%r12	# _80
	andq	%rdx, %r13	#, pr1
	andq	%rax, %r12	# tmp8101, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	cmpq	$0, -976(%rbp)	#, %sfp
	jne	.L25	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:354:     unsigned __int128 acc1 = 0;
	xorl	%r10d, %r10d	# acc1
	xorl	%r11d, %r11d	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
	xorl	%ebx, %ebx	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:364:     if (ptxt_size > 0) {
	cmpq	$0, -936(%rbp)	#, %sfp
	jne	.L27	#,
.L28:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:67:     memcpy(p, &x, sizeof(x));
	movq	-936(%rbp), %rdx	# %sfp, len_block
	movq	-976(%rbp), %rax	# %sfp, len_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r8	# pr1, tmp8261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rsi	#, tmp8257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	%rdx, %rdi	# len_block, _70
	andl	$1, %edi	#, _70
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	addq	%rax, %rcx	# _70, _71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	%rdx, %rax	# _73, _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	adcq	%rdi, %rbx	# _70, _71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	# _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%rsi, %rax	# tmp8257, _74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rbx, %rsi	# _76, _76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	adcq	%rdi, %rdx	#, _74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%r10, %rax	# acc1, _75
	adcq	%r11, %rdx	# acc1, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	shrq	%rsi	# _76
	xorl	%edi, %edi	# _76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	addq	%rsi, %rax	# _76, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rcx, %rsi	# _71, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %rdx	# _76, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%rax, %r8	# _77, tmp8261
	movq	%rax, -240(%rbp)	# _77, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rbx, %rdi	# _71, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rdx, %r10	# _77, tmp8260
	movq	%rdx, -232(%rbp)	# _77, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	andl	$1, %edi	#, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	-240(%rbp), %rdx	# %sfp, tmp9228
	imulq	%r12, %r10	# pr1, tmp8260
	addq	%r8, %r10	# tmp8261, tmp8262
	mulx	%r12, %r8, %r9	# pr1, _5937, _5937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rsi, %rdx	# _78, tmp9231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%r9, %r10	# _5937, tmp8264
	movq	%r10, %r9	# tmp8264, _5937
	movq	%r8, %r10	# _5937, tmp8266
	movq	%r9, %r11	# _5937,
	salq	$2, %r10	#, tmp8266
	shldq	$2, %r8, %r11	#, tmp8266,
	addq	%r8, %r10	# _5937, _82
	adcq	%r9, %r11	# _5937, _82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %rcx	# pr0, tmp8268
	movq	%rdi, %r9	# _78, tmp8269
	imulq	%r14, %r9	# pr0, tmp8269
	addq	%r9, %rcx	# tmp8269, tmp8270
	mulx	%r14, %r8, %r9	# pr0, _79, _79
	addq	%r9, %rcx	# _79, tmp8272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%r10, %r8	# _82, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rcx, %r9	# tmp8272, _79
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rdi, %rcx	# _78, tmp8273
	movq	%r13, %rdi	# pr1, tmp8274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r11, %r9	# _82, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r12, %rcx	# pr1, tmp8273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %r11	# %sfp, _77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rsi, %rdi	# tmp9582, tmp8274
	addq	%rdi, %rcx	# tmp8274, tmp8275
	mulx	%r12, %rsi, %rdi	# pr1, _84, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-232(%rbp), %r12	# %sfp, _77
	movq	%r12, %rdx	# _77, tmp8279
	imulq	%r14, %rdx	# pr0, tmp8279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rcx	# _84, tmp8277
	movq	%rcx, %rdi	# tmp8277, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rcx	# pr0, tmp8278
	imulq	%r11, %rcx	# _77, tmp8278
	addq	%rdx, %rcx	# tmp8279, tmp8280
	movq	%r11, %rdx	# _77, tmp9579
	mulx	%r14, %rax, %rdx	# pr0, _85, _85
	addq	%rdx, %rcx	# _85, tmp8282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rsi, %rax	# _84, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%r9, %rsi	# _87, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rcx, %rdx	# tmp8282, _85
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rdi, %rdx	# _84, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	shrq	%rsi	# _87
	xorl	%edi, %edi	# _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	addq	%rax, %rsi	# p1, p1
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:234:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%rdi, %rcx	# p1, _90
	shrq	%rcx	# _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _90, _91, _91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rcx	# p0, p0
	adcq	%r9, %rbx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	xorl	%edx, %edx	# _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	andl	$1, %edi	#, p1_93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rax	# _94, _94
	shrq	%rax	# _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rsi	# _94, _95
	adcq	%rdx, %rdi	# _94, _95
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:380:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	movq	%rsi, %rdx	# _9, _9
	xorl	%eax, %eax	# _9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	andl	$1, %ebx	#, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:380:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	addq	%rsi, %rdx	# _9, _9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:383:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrdq	$63, %rdi, %rsi	#, _11, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:380:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rcx, %rax	# _96, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:383:     if ((acc1 >> 63) == 3 && t < h_lo) {
	movq	%rsi, %rcx	# _11, tmp8330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:383:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrq	$63, %rdi	#, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:380:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rbx, %rdx	# _96, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:383:     if ((acc1 >> 63) == 3 && t < h_lo) {
	xorq	$3, %rcx	#, tmp8330
	orq	%rdi, %rcx	# _11, tmp8330
	jne	.L34	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:381:     unsigned __int128 t = h_lo + 5;
	movq	%rax, %rcx	# h_lo, t_58
	movq	%rdx, %rbx	# h_lo, t_58
	addq	$5, %rcx	#, t_58
	adcq	$0, %rbx	#, t_58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:383:     if ((acc1 >> 63) == 3 && t < h_lo) {
	cmpq	%rax, %rcx	# h_lo, t_58
	movq	%rbx, %rdi	# t_58, tmp8331
	sbbq	%rdx, %rdi	# h_lo, tmp8331
	cmovc	%rcx, %rax	# h_lo,, t_58, h_lo
	cmovc	%rbx, %rdx	# h_lo,, t_58, h_lo
.L34:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:387:     h_lo += s;
	vmovq	%xmm2, %rbx	# _69, _69
	movq	-936(%rbp), %rdi	# %sfp, ptxt_size
	addq	%rbx, %rax	# _69, tmp8293
	vpextrq	$1, %xmm2, %rsi	# _69, _69
	movq	-160(%rbp), %rbx	# %sfp, out
	adcq	%rsi, %rdx	# _69,
	movq	%rax, (%rbx,%rdi)	# tmp8293, MEM <uint128_t> [(char * {ref-all})_13]
	movq	%rdx, 8(%rbx,%rdi)	#, MEM <uint128_t> [(char * {ref-all})_13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:391: }
	leaq	-48(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r10	#
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	leaq	-8(%r10), %rsp	#,
	.cfi_def_cfa 7, 8
	ret	
	.p2align 4,,10
	.p2align 3
.L58:
	.cfi_restore_state
	vzeroupper
.L25:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:246:     for (; i + 16 <= len; i += 16) {
	cmpq	$15, -976(%rbp)	#, %sfp
	jbe	.L40	#,
	movl	$16, %r8d	#, ivtmp.3275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:354:     unsigned __int128 acc1 = 0;
	xorl	%r10d, %r10d	# acc1
	xorl	%r11d, %r11d	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vmovdqa	.LC32(%rip), %xmm4	#, tmp8105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ebx, %ebx	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movl	$5, %r9d	#, tmp8134
	.p2align 4
	.p2align 3
.L30:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:248:         memcpy(&n, data + i, 16);
	movq	-984(%rbp), %rax	# %sfp, aad
	movq	-8(%rax,%r8), %rdi	# MEM <uint128_t> [(char * {ref-all})aad_54(D) + -16B + ivtmp.3275_5958 * 1], _1109
	movq	-16(%rax,%r8), %rsi	# MEM <uint128_t> [(char * {ref-all})aad_54(D) + -16B + ivtmp.3275_5958 * 1], _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	%rdi, %rdx	# _1109, _1111
	movq	%rsi, %rax	# _1109, _1111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	%rdi, %rsi	# _1114, _1114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	andl	$1, %edx	#, _1111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	addq	%rcx, %rax	# acc0, _1112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vmovq	%xmm4, %rcx	# tmp8105, tmp8105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	adcq	%rbx, %rdx	# acc0, _1112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	shrq	%rsi	# _1114
	xorl	%edi, %edi	# _1114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vpextrq	$1, %xmm4, %rbx	# tmp8105,
	addq	%rcx, %rsi	# tmp8105, _6115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rax, -240(%rbp)	# _1112, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rbx, %rdi	#, _6115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rdx, %rbx	# _1112, _1118
	movq	%rbx, %rcx	# _1118, _1118
	xorl	%ebx, %ebx	# _1118
	shrq	%rcx	# _1118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	addq	%rcx, %rsi	# _1118, _4303
	adcq	%rbx, %rdi	# _1118, _4303
	addq	%rsi, %r10	# _4303, _1119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %rsi	# pr1, tmp8109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %r11	# _4303, _1119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r10, %rsi	# _1119, tmp8109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	andl	$1, %edx	#, _1112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %rcx	# _1119, tmp8108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rdx, -232(%rbp)	# _1112, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %rdx	# _1119, tmp9131
	imulq	%r12, %rcx	# pr1, tmp8108
	addq	%rsi, %rcx	# tmp8109, tmp8110
	mulx	%r12, %rsi, %rdi	# pr1, _5941, _5941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	-240(%rbp), %rdx	# %sfp, tmp9620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %rcx	# _5941, tmp8112
	movq	%rcx, %rdi	# tmp8112, _5941
	movq	%rsi, %rcx	# _5941, tmp8114
	movq	%rdi, %rbx	# _5941,
	salq	$2, %rcx	#, tmp8114
	shldq	$2, %rsi, %rbx	#, tmp8114,
	addq	%rsi, %rcx	# _5941, _1125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r15, %rsi	# pr0, tmp8117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdi, %rbx	# _5941, _1125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	-232(%rbp), %rdi	# %sfp, tmp8116
	imulq	%rdx, %rsi	# tmp9620, tmp8117
	imulq	%r14, %rdi	# pr0, tmp8116
	leaq	(%rdi,%rsi), %rax	#, tmp8118
	mulx	%r14, %rsi, %rdi	# pr0, _1122, _1122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rdx	# pr1, tmp8122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %rax	# _1122, tmp8120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %rcx	# _1122, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %rdi	# %sfp, tmp9619
	movq	-232(%rbp), %rsi	# %sfp, tmp8121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rax, %rbx	# _1122, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rdi, %rdx	# tmp9619, tmp8122
	imulq	%r12, %rsi	# pr1, tmp8121
	addq	%rdx, %rsi	# tmp8122, tmp8123
	movq	%rdi, %rdx	# tmp9619, tmp9618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rdi	# pr0, tmp8127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	mulx	%r12, %rax, %rdx	# pr1, _1127, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rdi	# _1119, tmp8127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdx, %rsi	# _1127, tmp8125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r10, %rdx	# _1119, tmp9143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rax, -240(%rbp)	# _1127, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %rax	# %sfp, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rsi, -232(%rbp)	# tmp8125, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r11, %rsi	# _1119, tmp8126
	mulx	%r14, %r10, %r11	# pr0, _1128, _1128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-232(%rbp), %rdx	# %sfp, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r14, %rsi	# pr0, tmp8126
	addq	%rdi, %rsi	# tmp8127, tmp8128
	addq	%r11, %rsi	# _1128, tmp8130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%r10, %rax	# _1128, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%rbx, %r10	# _1130, _1130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _1128, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	shrq	%r10	# _1130
	xorl	%r11d, %r11d	# _1130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	addq	%rax, %r10	# p1, p1
	adcq	%rdx, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:234:     p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r10, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%r11, %rsi	# p1, _1133
	shrq	%rsi	# _1133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%rsi, %rdx	# _1133, _1133
	mulx	%r9, %rsi, %rdi	# tmp8134, _1134, _1134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	addq	%rsi, %rcx	# _1134, p0
	adcq	%rdi, %rbx	# _1134, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	xorl	%r11d, %r11d	# _1137
	movq	%rbx, %r10	# _1137, _1137
	shrq	%r10	# _1137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %r10	# p1_1136, acc1
	adcq	%rdx, %r11	# p1_1136, acc1
	movq	%r8, %rdx	# ivtmp.3275, ivtmp.3275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:246:     for (; i + 16 <= len; i += 16) {
	addq	$16, %r8	#, ivtmp.3275
	cmpq	%r8, -976(%rbp)	# ivtmp.3275, %sfp
	jnb	.L30	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:253:     if (i < len) {
	movq	-976(%rbp), %rax	# %sfp, aad_len
	cmpq	%rax, %rdx	# aad_len, ivtmp.3275
	jb	.L64	#,
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:364:     if (ptxt_size > 0) {
	cmpq	$0, -936(%rbp)	#, %sfp
	je	.L28	#,
	.p2align 4
	.p2align 3
.L26:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:246:     for (; i + 16 <= len; i += 16) {
	cmpq	$15, -936(%rbp)	#, %sfp
	jbe	.L65	#,
.L27:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vmovdqa	.LC32(%rip), %xmm4	#, tmp8181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	movl	$16, %r8d	#, ivtmp.3268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movl	$5, %r9d	#, tmp8210
	.p2align 4
	.p2align 3
.L33:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:248:         memcpy(&n, data + i, 16);
	movq	-160(%rbp), %rax	# %sfp, out
	movq	-8(%rax,%r8), %rdi	# MEM <uint128_t> [(char * {ref-all})out_43(D) + -16B + ivtmp.3268_5960 * 1], _1176
	movq	-16(%rax,%r8), %rsi	# MEM <uint128_t> [(char * {ref-all})out_43(D) + -16B + ivtmp.3268_5960 * 1], _1176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	%rdi, %rdx	# _1176, _1178
	movq	%rsi, %rax	# _1176, _1178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	%rdi, %rsi	# _1181, _1181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	andl	$1, %edx	#, _1178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	addq	%rcx, %rax	# acc0, _1179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vmovq	%xmm4, %rcx	# tmp8181, tmp8181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	adcq	%rbx, %rdx	# acc0, _1179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	shrq	%rsi	# _1181
	xorl	%edi, %edi	# _1181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	vpextrq	$1, %xmm4, %rbx	# tmp8181,
	addq	%rcx, %rsi	# tmp8181, _4300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rax, -240(%rbp)	# _1179, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rbx, %rdi	#, _4300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rdx, %rbx	# _1179, _1185
	movq	%rbx, %rcx	# _1185, _1185
	xorl	%ebx, %ebx	# _1185
	shrq	%rcx	# _1185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	addq	%rcx, %rsi	# _1185, _4301
	adcq	%rbx, %rdi	# _1185, _4301
	addq	%rsi, %r10	# _4301, _1186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %rsi	# pr1, tmp8185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %r11	# _4301, _1186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r10, %rsi	# _1186, tmp8185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	andl	$1, %edx	#, _1179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %rcx	# _1186, tmp8184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	movq	%rdx, -232(%rbp)	# _1179, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %rdx	# _1186, tmp9181
	imulq	%r12, %rcx	# pr1, tmp8184
	addq	%rsi, %rcx	# tmp8185, tmp8186
	mulx	%r12, %rsi, %rdi	# pr1, _5939, _5939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	-240(%rbp), %rdx	# %sfp, tmp9600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %rcx	# _5939, tmp8188
	movq	%rcx, %rdi	# tmp8188, _5939
	movq	%rsi, %rcx	# _5939, tmp8190
	movq	%rdi, %rbx	# _5939,
	salq	$2, %rcx	#, tmp8190
	shldq	$2, %rsi, %rbx	#, tmp8190,
	addq	%rsi, %rcx	# _5939, _1192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r15, %rsi	# pr0, tmp8193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdi, %rbx	# _5939, _1192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	-232(%rbp), %rdi	# %sfp, tmp8192
	imulq	%rdx, %rsi	# tmp9600, tmp8193
	imulq	%r14, %rdi	# pr0, tmp8192
	leaq	(%rdi,%rsi), %rax	#, tmp8194
	mulx	%r14, %rsi, %rdi	# pr0, _1189, _1189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rdx	# pr1, tmp8198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %rax	# _1189, tmp8196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %rcx	# _1189, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %rdi	# %sfp, tmp9599
	movq	-232(%rbp), %rsi	# %sfp, tmp8197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rax, %rbx	# _1189, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rdi, %rdx	# tmp9599, tmp8198
	imulq	%r12, %rsi	# pr1, tmp8197
	addq	%rdx, %rsi	# tmp8198, tmp8199
	movq	%rdi, %rdx	# tmp9599, tmp9598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rdi	# pr0, tmp8203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	mulx	%r12, %rax, %rdx	# pr1, _1194, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rdi	# _1186, tmp8203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdx, %rsi	# _1194, tmp8201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r10, %rdx	# _1186, tmp9193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rax, -240(%rbp)	# _1194, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %rax	# %sfp, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rsi, -232(%rbp)	# tmp8201, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r11, %rsi	# _1186, tmp8202
	mulx	%r14, %r10, %r11	# pr0, _1195, _1195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-232(%rbp), %rdx	# %sfp, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r14, %rsi	# pr0, tmp8202
	addq	%rdi, %rsi	# tmp8203, tmp8204
	addq	%r11, %rsi	# _1195, tmp8206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%r10, %rax	# _1195, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%rbx, %r10	# _1197, _1197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _1195, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	shrq	%r10	# _1197
	xorl	%r11d, %r11d	# _1197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	addq	%rax, %r10	# p1, p1
	adcq	%rdx, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:234:     p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r10, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%r11, %rsi	# p1, _1200
	shrq	%rsi	# _1200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%rsi, %rdx	# _1200, _1200
	mulx	%r9, %rsi, %rdi	# tmp8210, _1201, _1201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	addq	%rsi, %rcx	# _1201, p0
	adcq	%rdi, %rbx	# _1201, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	xorl	%r11d, %r11d	# _1204
	movq	%rbx, %r10	# _1204, _1204
	shrq	%r10	# _1204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %r10	# p1_1203, acc1
	adcq	%rdx, %r11	# p1_1203, acc1
	movq	%r8, %rdx	# ivtmp.3268, ivtmp.3268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:246:     for (; i + 16 <= len; i += 16) {
	addq	$16, %r8	#, ivtmp.3268
	cmpq	%r8, -936(%rbp)	# ivtmp.3268, %sfp
	jnb	.L33	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:253:     if (i < len) {
	movq	-936(%rbp), %rax	# %sfp, ptxt_size
	cmpq	%rax, %rdx	# ptxt_size, ivtmp.3268
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	movq	%rax, %rdi	# ptxt_size, _4308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	movq	-160(%rbp), %rax	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	subq	%rdx, %rdi	# ivtmp.3268, _4308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	leaq	(%rax,%rdx), %rsi	#, _4310
.L32:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	movq	%rdi, %rdx	# _4308,
	vpxor	%xmm1, %xmm1, %xmm1	# tmp8322
	leaq	-128(%rbp), %rdi	#,
	movq	%rcx, -368(%rbp)	# acc0, %sfp
	movq	%rbx, -360(%rbp)	# acc0, %sfp
	movq	%r10, -240(%rbp)	# acc1, %sfp
	movq	%r11, -232(%rbp)	# acc1, %sfp
	vmovdqa	%xmm2, -304(%rbp)	# _69, %sfp
	vmovdqa	%xmm1, -128(%rbp)	# tmp8322, MEM[(uint8_t[16] *)&block]
	call	memcpy@PLT	#
	movq	-120(%rbp), %rdi	# MEM[(uint8_t[16] *)&block], block
	movq	-128(%rbp), %rsi	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	-368(%rbp), %rcx	# %sfp, acc0
	movq	-360(%rbp), %rbx	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	%rdi, %rdx	# block, _1212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	%rdi, %rax	# _1215, _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	-240(%rbp), %r10	# %sfp, acc1
	movq	-232(%rbp), %r11	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	vmovdqa	-304(%rbp), %xmm2	# %sfp, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	andl	$1, %edx	#, _1212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	addq	%rsi, %rcx	# _1212, _1213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rsi	#, tmp8222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	adcq	%rdx, %rbx	# _1212, _1213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	# _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%rsi, %rax	# tmp8222, _1216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rbx, %rsi	# _1219, _1219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	adcq	%rdi, %rdx	#, _1216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%r10, %rax	# acc1, _1217
	adcq	%r11, %rdx	# acc1, _1217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rax, %r10	# _1217, _1217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	shrq	%rsi	# _1219
	xorl	%edi, %edi	# _1219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rdx, %r11	# _1217, _1217
	addq	%rsi, %r10	# _1219, _1217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %rsi	# pr1, tmp8226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %r11	# _1219, _1217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, -240(%rbp)	# _1220, %sfp
	movq	-240(%rbp), %rdx	# %sfp, tmp9207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	andl	$1, %ebx	#, _1222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %r8	# _1220, tmp8225
	imulq	%r10, %rsi	# _1220, tmp8226
	movq	%r11, -232(%rbp)	# _1220, %sfp
	imulq	%r12, %r8	# pr1, tmp8225
	mulx	%r12, %r10, %r11	# pr1, _5938, _5938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rcx, %rdx	# _1222, tmp9211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r8	# tmp8226, tmp8227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r15, %rsi	# pr0, tmp8234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%r11, %r8	# _5938, tmp8229
	movq	%r8, %r11	# tmp8229, _5938
	movq	%r10, %r8	# _5938, tmp8231
	movq	%r11, %r9	# _5938,
	salq	$2, %r8	#, tmp8231
	shldq	$2, %r10, %r9	#, tmp8231,
	addq	%r8, %r10	# tmp8231, _1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rbx, %r8	# _1222, tmp8233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r9, %r11	#, _1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%rcx, %rsi	# _1222, tmp8234
	imulq	%r14, %r8	# pr0, tmp8233
	addq	%rsi, %r8	# tmp8234, tmp8235
	mulx	%r14, %rsi, %rdi	# pr0, _1223, _1223
	addq	%rdi, %r8	# _1223, tmp8237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r10	# _1223, _1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rdi	# pr1, tmp8239
	movq	%rbx, %rsi	# _1222, tmp8238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r8, %r11	# _1223, _1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rcx, %rdi	# _1222, tmp8239
	mulx	%r12, %rcx, %rbx	# pr1, _1228, _1228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %r8	# _1226, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r12, %rsi	# pr1, tmp8238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %r10	# %sfp, _1220
	movq	%r15, %rdx	# pr0, tmp8244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %r9	# _1226, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rdx	# _1220, tmp8244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp8239, tmp8240
	addq	%rbx, %rsi	# _1228, tmp8242
	movq	%rsi, %rbx	# tmp8242, _1228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-232(%rbp), %rsi	# %sfp, tmp8243
	imulq	%r14, %rsi	# pr0, tmp8243
	addq	%rdx, %rsi	# tmp8244, tmp8245
	movq	%r10, %rdx	# _1220, tmp9587
	mulx	%r14, %rax, %rdx	# pr0, _1229, _1229
	addq	%rdx, %rsi	# _1229, tmp8247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rax, %rcx	# _1229, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%r11, %rax	# _1231, _1231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rbx	# _1229, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	shrq	%rax	# _1231
	xorl	%edx, %edx	# _1231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	addq	%rcx, %rax	# p1, _1231
	adcq	%rbx, %rdx	# p1, _1231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:234:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%rdx, %rsi	# p1, _1234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%rdx, %r11	# _1231, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _1234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	shrq	%rsi	# _1234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rcx, %rbx	# _1234, _1235, _1235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rcx	# p0, p0
	adcq	%r9, %rbx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	xorl	%r11d, %r11d	# _1238
	movq	%rbx, %r10	# _1238, _1238
	shrq	%r10	# _1238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %r10	# p1_1237, acc1
	adcq	%rdx, %r11	# p1_1237, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	andl	$1, %ebx	#, acc0
	jmp	.L28	#
	.p2align 4,,10
	.p2align 3
.L63:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:308:         chacha20_keystream_block_scalar(
	movl	-176(%rbp), %eax	# %sfp, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:305:         const uint64_t rem = ptxt_size - offset;
	movq	-304(%rbp), %r15	# %sfp, tmp.1657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:308:         chacha20_keystream_block_scalar(
	leaq	-112(%rbp), %r12	#, tmp8319
	movl	-152(%rbp), %r9d	# %sfp,
	movl	-916(%rbp), %r8d	# %sfp,
	movq	%r12, %rdi	# tmp8319,
	movl	-912(%rbp), %ecx	# %sfp,
	movl	-908(%rbp), %edx	# %sfp,
	pushq	%rax	# _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:305:         const uint64_t rem = ptxt_size - offset;
	subq	%r15, %rbx	# tmp.1657, rem
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:308:         chacha20_keystream_block_scalar(
	movl	-924(%rbp), %eax	# %sfp, _35
	movl	-148(%rbp), %esi	# %sfp,
	pushq	%rax	# _35
	movl	-920(%rbp), %eax	# %sfp, _34
	pushq	%rax	# _34
	movl	-240(%rbp), %eax	# %sfp, tmp.1656
	pushq	%rax	# tmp.1656
	movl	-172(%rbp), %eax	# %sfp, _32
	pushq	%rax	# _32
	movl	-168(%rbp), %eax	# %sfp, _31
	pushq	%rax	# _31
	movl	-164(%rbp), %eax	# %sfp, _30
	pushq	%rax	# _30
	call	chacha20_keystream_block_scalar.constprop.0	#
	leaq	-1(%rbx), %rax	#, _4287
	addq	$56, %rsp	#,
	cmpq	$62, %rax	#, _4287
	jbe	.L37	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:318:             out[offset + i] = plaintext[offset + i] ^ stream[i];
	vmovdqu8	(%r14,%r15), %zmm0	# MEM <const vector(64) unsigned char> [(const uint8_t *)vectp.38_4279], vect__5.39_4276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:318:             out[offset + i] = plaintext[offset + i] ^ stream[i];
	movq	-160(%rbp), %rax	# %sfp, out
	vpxorq	-112(%rbp), %zmm0, %zmm0	# MEM <vector(64) unsigned char> [(unsigned char *)_1303], vect__5.39_4276, vect__8.43_4272
	vmovdqu8	%zmm0, (%rax,%r15)	# vect__8.43_4272, MEM <vector(64) unsigned char> [(uint8_t *)vectp.45_4271]
	testb	$63, %bl	#, rem
	je	.L21	#,
	movq	%rbx, %rax	# rem, niters_vector_mult_vf.35
	andq	$-64, %rax	#, niters_vector_mult_vf.35
	movq	%rax, -944(%rbp)	# niters_vector_mult_vf.35, %sfp
	movq	%rax, %rdi	# niters_vector_mult_vf.35, niters_vector_mult_vf.35
.L20:
	movq	%rbx, %rax	# rem, niters.46
	subq	%rdi, %rax	# niters_vector_mult_vf.35, niters.46
	leaq	-1(%rax), %rdx	#, _4246
	cmpq	$30, %rdx	#, _4246
	jbe	.L22	#,
	movq	-304(%rbp), %rdx	# %sfp, tmp.1657
	movq	-160(%rbp), %rsi	# %sfp, out
	addq	%rdi, %rdx	# niters_vector_mult_vf.35, _4239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:318:             out[offset + i] = plaintext[offset + i] ^ stream[i];
	vmovdqu8	(%r14,%rdx), %ymm0	# MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.51_4240], vect__4295.52_4236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:318:             out[offset + i] = plaintext[offset + i] ^ stream[i];
	vpxorq	-112(%rbp,%rdi), %ymm0, %ymm0	# MEM <vector(32) unsigned char> [(unsigned char *)vectp_stream.54_4235], vect__4295.52_4236, vect__4292.56_4231
	vmovdqu8	%ymm0, (%rsi,%rdx)	# vect__4292.56_4231, MEM <vector(32) unsigned char> [(uint8_t *)vectp.58_4230]
	testb	$31, %al	#, niters.46
	je	.L23	#,
	andq	$-32, %rax	#, niters_vector_mult_vf.48_4242
	addq	%rax, %rdi	# niters_vector_mult_vf.48_4242, niters_vector_mult_vf.35
	movq	%rdi, -944(%rbp)	# niters_vector_mult_vf.35, %sfp
.L22:
	movq	-304(%rbp), %rax	# %sfp, tmp.1657
	movq	-160(%rbp), %rdi	# %sfp, out
	leaq	(%r14,%rax), %rcx	#, _5956
	leaq	(%rdi,%rax), %rdx	#, _5955
	movq	-944(%rbp), %rax	# %sfp, niters_vector_mult_vf.35
	.p2align 5
	.p2align 4
	.p2align 3
.L24:
	movzbl	(%rcx,%rax), %esi	# MEM[(const uint8_t *)_5956 + i_4263 * 1], MEM[(const uint8_t *)_5956 + i_4263 * 1]
	xorb	(%r12,%rax), %sil	# MEM[(unsigned char *)_1303 + i_4263 * 1], _4252
	movb	%sil, (%rdx,%rax)	# _4252, MEM[(uint8_t *)_5955 + i_4263 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:317:         for (uint64_t i = 0; i < rem; ++i) {
	addq	$1, %rax	#, niters_vector_mult_vf.35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:317:         for (uint64_t i = 0; i < rem; ++i) {
	cmpq	%rbx, %rax	# rem, niters_vector_mult_vf.35
	jb	.L24	#,
.L23:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-176(%rbp), %eax	# %sfp, _36
	movl	-908(%rbp), %edx	# %sfp,
	movq	%r12, %rdi	# tmp8319,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %r14	#, tmp8095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-152(%rbp), %r9d	# %sfp,
	movl	-916(%rbp), %r8d	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-912(%rbp), %ecx	# %sfp,
	movl	-148(%rbp), %esi	# %sfp,
	pushq	%rax	# _36
	movl	-924(%rbp), %eax	# %sfp, _35
	pushq	%rax	# _35
	movl	-920(%rbp), %eax	# %sfp, _34
	pushq	%rax	# _34
	movl	-172(%rbp), %eax	# %sfp, _32
	pushq	$0	#
	pushq	%rax	# _32
	movl	-168(%rbp), %eax	# %sfp, _31
	pushq	%rax	# _31
	movl	-164(%rbp), %eax	# %sfp, _30
	pushq	%rax	# _30
	call	chacha20_keystream_block_scalar.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:342:     memcpy(&r, poly1305_key, 16);
	movq	-104(%rbp), %r13	# MEM <uint128_t> [(char * {ref-all})_1303], _1314
	movq	-112(%rbp), %r12	# MEM <uint128_t> [(char * {ref-all})_1303], _1314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%edx, %edx	#
	movabsq	$576460743847706622, %rax	#, tmp8097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:345:     memcpy(&s, poly1305_key + 16, 16);
	vmovdqa	-96(%rbp), %xmm2	# MEM <uint128_t> [(char * {ref-all})_1303 + 16B], _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	addq	$56, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r12, %r14	# _1314, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	movq	%r13, %r12	# _1144, _1144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r13, %r15	# _1314, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%r13d, %r13d	# _1144
	shrq	%r12	# _1144
	andq	%rdx, %r13	#, pr1
	andq	%rax, %r12	# tmp8097, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	cmpq	$0, -976(%rbp)	#, %sfp
	jne	.L58	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:354:     unsigned __int128 acc1 = 0;
	xorl	%r10d, %r10d	# acc1
	xorl	%r11d, %r11d	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
	xorl	%ebx, %ebx	# acc0
	vzeroupper
	jmp	.L26	#
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%r14, -688(%rbp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:286:     uint64_t offset = 0;
	movq	$0, -304(%rbp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:280:     uint32_t c12 = 1;
	movl	$1, -240(%rbp)	#, %sfp
	movq	%r14, -816(%rbp)	# plaintext, %sfp
	.p2align 4
	.p2align 3
.L18:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-960(%rbp), %ebx	# %sfp, _3284
	movl	-240(%rbp), %eax	# %sfp, x12_1450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-152(%rbp), %edi	# %sfp, _29
	movl	-148(%rbp), %r13d	# %sfp, x4_1447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# _3284, x12_1450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-968(%rbp), %edx	# %sfp, x15_1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-892(%rbp), %esi	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_1450, _1449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdi,%rax), %r14d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-952(%rbp), %r11d	# %sfp, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-964(%rbp), %r15d	# %sfp, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_1447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-888(%rbp), %r8d	# %sfp, x14_1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-900(%rbp), %edi	# %sfp, x7_1415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_1447, _1446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	0(%r13,%rbx), %r9d	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-948(%rbp), %ebx	# %sfp, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_1444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ebx, %r9d	# _122, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_1444, _1443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _1443, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %eax	# x1, x12_1427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %edx	# x0, x15_1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_1427, _1426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_1441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x15_1438, _1437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%rdx), %r12d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_1441, _1440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ebx	# x10, x5_1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ebx, %ecx	#, x5_1435, _1434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _1434, x0
	xorl	%r9d, %edx	# x0, x15_1432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %ebx	#, x15_1432, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-896(%rbp), %edx	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%ebx, -496(%rbp)	# _1431, %sfp
	addl	%ebx, %r12d	# _1431, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%r13), %ebx	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-884(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_1429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rdx,%rax), %esi	#, x11
	movl	-928(%rbp), %edx	# %sfp, x6_1424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_1429, _1428
	rorx	$16, %r8d, %r8d	#, x14_1406, _1405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _1405, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%esi, %edx	# x11, x6_1424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r13d	# x9, x4_1403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_1424, _1423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r11,%rdx), %r10d	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_1403, _1402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %ebx	# _1402, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_1421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_1400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-904(%rbp), %r11d	# %sfp, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_1421, _1420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %esi	# _1420, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_1400, _1399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _1399, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%esi, -432(%rbp)	# x11, %sfp
	xorl	%esi, %edx	# x11, x6_1418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-956(%rbp), %esi	# %sfp, _173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r13d	# x9, x4_1397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_1397, _1396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _1396, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_1418, _1417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _173, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_1394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x8, x7_1415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_1394, _1393
	rorx	$20, %edi, %edi	#, x7_1415, _1414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _1414, x2
	xorl	%r11d, %esi	# x2, x13_1412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_1412, _1411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r14d	# _1411, x8
	xorl	%r14d, %edi	# x8, x7_1409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _1393, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _1428, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _1417, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_1391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_1382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_1409, _1408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _1408, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_1391, _1390
	rorx	$16, %esi, %esi	#, x13_1382, _1381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _1390, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _1381, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_1388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_1379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_1370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_1388, _1387
	rorx	$20, %ecx, %ecx	#, x5_1379, _1378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _1387, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _1378, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_1385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_1376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -560(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_1370, _1369
	rorx	$25, %r13d, %r14d	#, x4_1385, _1384
	rorx	$24, %esi, %esi	#, x13_1376, _1375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%r15), %r13d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _1369, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -368(%rbp)	# x9, %sfp
	xorl	%r13d, %ecx	# x9, x5_1373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_1367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_1367, _1366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _1366, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_1373, _1372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _1372, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r15d	# x3, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_1364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r13d	#, _1431, _1357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_1364, _1363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _1363, x10
	xorl	%r12d, %edx	# x10, x6_1361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r15d	# _1357, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_1361, _1360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_1355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_1355, _1354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _1354, x3
	xorl	%ebx, %r13d	# x3, x15_1352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_1352, _1351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r15d	# _1351, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r13d	# x0, x15_1346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r13d	#, x15_1346, _1345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r12d	# _1345, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_1349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_1343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _1360, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_1349, _1348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _1348, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_1334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_1343, _1342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _1342, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_1295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_1334, _1333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _1333, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r13d	# x0, x15_1340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _1384, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_1331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_1340, _1339
	rorx	$16, %esi, %esi	#, x13_1295, _1292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r12d	# _1339, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_1331, _1330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _1330, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -496(%rbp)	# _1339, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_1272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_1326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_1272, _1271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_1337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_1326, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _1325, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_1337, _1336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_1300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r15d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_1300, _1298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%r15), %r13d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_1281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _1271, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_1281, _1280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _1280, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, x4_1269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_1278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_1269, _1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _1267, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_1278, _1277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _1277, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_1265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_1275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_1265, _1264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _1264, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_1275, _1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, x4_1262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_1262, _1261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _1261, x0
	xorl	%r9d, %eax	# x0, x12_1221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_1221, _1218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _1218, x8
	xorl	%r13d, %r14d	# x8, x4_1210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_1210, _1190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _1190, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _1336, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _1298, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_1177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _1274, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_1141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_81, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _66, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_1177, _1158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _1158, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_1143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_1141, _1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _1142, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_55, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _52, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_1143, _1124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_1209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	movl	%r14d, -560(%rbp)	# _1124, %sfp
	rorx	$20, %edx, %edx	#, x6_1209, _4312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4312, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_19, _18
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%r15), %r14d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_15
	movl	%r14d, -368(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4314, _4315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r14d	# %sfp, _1339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_15, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _14, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4315, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _1339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4320, _4321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4321, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4317, _4318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4323, _4324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4324, x3
	xorl	%ebx, %r14d	# x3, x15_4326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4326, _4327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4327, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4332, _4333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4333, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4329, _4330
	rorx	$20, %ecx, %ecx	#, x5_4335, _4336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4336, x0
	xorl	%r9d, %r14d	# x0, x15_4338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4318, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4330, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4338, _4339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4339, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4344, _4345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4345, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4339, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4356, _4357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4357, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4347, _4348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4348, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4341, _4342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4359, _4360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4360, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4350, _4351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4351, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_4353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4362, _4363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4363, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _1124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4353, _4354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4365, _4366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _1124, x3
	xorl	%ebx, %r8d	# x3, x14_4368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4368, _4369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4369, x9
	xorl	%r15d, %r14d	# x9, _1124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4371, _4372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4372, x3
	xorl	%ebx, %r8d	# x3, x14_4374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4374, _4375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4375, x9
	xorl	%r15d, %r14d	# x9, x4_4377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4377, _4378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4378, x0
	xorl	%r9d, %eax	# x0, x12_4380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4380, _4381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4381, x8
	xorl	%r13d, %r14d	# x8, x4_4383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4383, _4384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4384, x0
	xorl	%r9d, %eax	# x0, x12_4386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4342, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4354, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4366, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4386, _4387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4387, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4392, _4393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4393, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_4389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4404, _4405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4389, _4390
	movl	%r14d, -560(%rbp)	# _4390, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4405, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4395, _4396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4396, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, _4339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4407, _4408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4408, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4398, _4399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4399, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _4339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -368(%rbp)	# x9, %sfp
	xorl	%r15d, %ecx	# x9, x5_4401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4416, _4417
	rorx	$24, %r8d, %r8d	#, x14_4410, _4411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4401, _4402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4402, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4411, x10
	xorl	%r12d, %edx	# x10, x6_4413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4417, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4413, _4414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4419, _4420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4420, x3
	xorl	%ebx, %r14d	# x3, x15_4422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4422, _4423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4423, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4428, _4429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4429, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4425, _4426
	rorx	$20, %ecx, %ecx	#, x5_4431, _4432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4432, x0
	xorl	%r9d, %r14d	# x0, x15_4434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4414, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4426, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4434, _4435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4435, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4440, _4441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4441, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4435, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4452, _4453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _4390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4453, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4443, _4444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4444, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4437, _4438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4390, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4455, _4456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4456, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4446, _4447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4447, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_4464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_4449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4464, _4465
	rorx	$24, %esi, %esi	#, x13_4458, _4459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4459, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4449, _4450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4465, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _4390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4461, _4462
	rorx	$20, %r14d, %r14d	#, x4_4467, _4468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4468, x3
	xorl	%ebx, %r8d	# x3, x14_4470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4470, _4471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4471, x9
	xorl	%r15d, %r14d	# x9, x4_4473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4473, _4474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4474, x0
	xorl	%r9d, %eax	# x0, x12_4476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4476, _4477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4477, x8
	xorl	%r13d, %r14d	# x8, x4_4479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4479, _4480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4480, x0
	xorl	%r9d, %eax	# x0, x12_4482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4438, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4450, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4462, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4482, _4483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4483, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4488, _4489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4489, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_4485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4500, _4501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4485, _4486
	movl	%r14d, -560(%rbp)	# _4486, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4501, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4491, _4492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4492, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, _4435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4503, _4504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4504, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4494, _4495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4495, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _4435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -368(%rbp)	# x9, %sfp
	xorl	%r15d, %ecx	# x9, x5_4497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4512, _4513
	rorx	$24, %r8d, %r8d	#, x14_4506, _4507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4497, _4498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4498, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4507, x10
	xorl	%r12d, %edx	# x10, x6_4509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4513, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4509, _4510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4515, _4516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4516, x3
	xorl	%ebx, %r14d	# x3, x15_4518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4518, _4519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4519, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4524, _4525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4525, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4521, _4522
	rorx	$20, %ecx, %ecx	#, x5_4527, _4528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4528, x0
	xorl	%r9d, %r14d	# x0, x15_4530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4510, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4522, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4530, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4531, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4536, _4537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4537, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4531, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4548, _4549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _4486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4549, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4539, _4540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4540, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4533, _4534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4486, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4551, _4552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4552, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4542, _4543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4543, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_4560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_4545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4560, _4561
	rorx	$24, %esi, %esi	#, x13_4554, _4555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4555, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4545, _4546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4561, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _4486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4557, _4558
	rorx	$20, %r14d, %r14d	#, x4_4563, _4564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4564, x3
	xorl	%ebx, %r8d	# x3, x14_4566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4566, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4567, x9
	xorl	%r15d, %r14d	# x9, x4_4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4569, _4570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4570, x0
	xorl	%r9d, %eax	# x0, x12_4572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4572, _4573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4573, x8
	xorl	%r13d, %r14d	# x8, x4_4575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4575, _4576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4576, x0
	xorl	%r9d, %eax	# x0, x12_4578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4534, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4546, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4558, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4578, _4579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4579, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4584, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4585, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_4581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4596, _4597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4581, _4582
	movl	%r14d, -560(%rbp)	# _4582, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4597, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4587, _4588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4588, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4599, _4600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4600, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4590, _4591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4591, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -368(%rbp)	# x9, %sfp
	xorl	%r15d, %ecx	# x9, x5_4593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4608, _4609
	rorx	$24, %r8d, %r8d	#, x14_4602, _4603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4593, _4594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4594, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4603, x10
	xorl	%r12d, %edx	# x10, x6_4605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4609, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4605, _4606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4611, _4612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4612, x3
	xorl	%ebx, %r14d	# x3, x15_4614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4614, _4615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4615, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4620, _4621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4621, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4617, _4618
	rorx	$20, %ecx, %ecx	#, x5_4623, _4624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4624, x0
	xorl	%r9d, %r14d	# x0, x15_4626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4606, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4618, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4626, _4627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4627, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4632, _4633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4633, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4627, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4644, _4645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _4582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4645, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4635, _4636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4636, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4629, _4630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4582, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4647, _4648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4648, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4638, _4639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4639, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x3, x14_4656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_4641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4656, _4657
	rorx	$24, %esi, %esi	#, x13_4650, _4651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4651, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4641, _4642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4657, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r14d	# x9, _4582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4653, _4654
	rorx	$20, %r14d, %r14d	#, x4_4659, _4660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4660, x3
	xorl	%ebx, %r8d	# x3, x14_4662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4662, _4663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4663, x9
	xorl	%r15d, %r14d	# x9, x4_4665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4665, _4666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4666, x0
	xorl	%r9d, %eax	# x0, x12_4668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4668, _4669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4669, x8
	xorl	%r13d, %r14d	# x8, x4_4671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4671, _4672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4672, x0
	xorl	%r9d, %eax	# x0, x12_4674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4630, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4642, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4654, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4674, _4675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4675, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4680, _4681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4681, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_4677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4692, _4693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4677, _4678
	movl	%r14d, -560(%rbp)	# _4678, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4693, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4683, _4684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4684, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, _4627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4695, _4696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4696, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4686, _4687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4687, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _4627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4689
	movl	%r15d, -368(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4704, _4705
	rorx	$24, %r8d, %r8d	#, x14_4698, _4699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4689, _4690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4690, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4699, x10
	xorl	%r12d, %edx	# x10, x6_4701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4705, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4701, _4702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4707, _4708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4708, x3
	xorl	%ebx, %r14d	# x3, x15_4710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4710, _4711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4711, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4716, _4717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4717, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4713, _4714
	rorx	$20, %ecx, %ecx	#, x5_4719, _4720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4720, x0
	xorl	%r9d, %r14d	# x0, x15_4722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4702, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4714, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4722, _4723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4723, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4728, _4729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4729, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4723, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4740, _4741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4741, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4731, _4732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4732, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4725, _4726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4743, _4744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4744, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4734, _4735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4735, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -496(%rbp)	# x11, %sfp
	xorl	%r15d, %edx	# x11, x6_4737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4746, _4747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r13d	# _4747, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, _4678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_4749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4737, _4738
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4749, _4750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4678, x3
	xorl	%ebx, %r8d	# x3, x14_4752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4752, _4753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4753, x9
	xorl	%r15d, %r14d	# x9, _4678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4755, _4756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %ebx	# _4756, x3
	xorl	%ebx, %r8d	# x3, x14_4758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x14_4758, _4759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r15d	# _4759, x9
	xorl	%r15d, %r14d	# x9, x4_4761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4761, _4762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4762, x0
	xorl	%r9d, %eax	# x0, x12_4764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4764, _4765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4765, x8
	xorl	%r13d, %r14d	# x8, x4_4767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r14d, %r14d	#, x4_4767, _4768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r9d	# _4768, x0
	xorl	%r9d, %eax	# x0, x12_4770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4726, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4738, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4750, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4770, _4771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4771, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %esi	#, x13_4776, _4777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4777, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %r14d	# x8, x4_4773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4788, _4789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x9, x5_4779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r14d, %r14d	#, x4_4773, _4774
	movl	%r14d, -624(%rbp)	# _4774, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4789, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4779, _4780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4780, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r14d	# %sfp, _4723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %edx	# x10, x6_4791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %esi	# x1, x13_4782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x6_4791, _4792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4792, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %esi, %esi	#, x13_4782, _4783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r15d	# _4783, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r14d	# x3, _4723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x14_4794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -368(%rbp)	# x9, %sfp
	xorl	%r15d, %ecx	# x9, x5_4785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4800, _4801
	rorx	$24, %r8d, %r8d	#, x14_4794, _4795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4785, _4786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4786, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4795, x10
	xorl	%r12d, %edx	# x10, x6_4797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4801, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4797, _4798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4803, _4804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4804, x3
	xorl	%ebx, %r14d	# x3, x15_4806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4806, _4807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r15d	# _4807, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r14d	# x0, x15_4812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r14d, %r14d	#, x15_4812, _4813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4813, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %ecx	# x10, x5_4815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4809, _4810
	rorx	$20, %ecx, %ecx	#, x5_4815, _4816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r9d	# _4816, x0
	xorl	%r9d, %r14d	# x0, x15_4818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4798, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4810, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x12_4824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r14d, %r14d	#, x15_4818, _4819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r14d, %r12d	# _4819, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %esi	# x2, x13_4836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4824, _4825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4825, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r12d, -496(%rbp)	# x10, %sfp
	xorl	%r12d, %ecx	# x10, x5_4821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edx	# x11, x6_4827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r14d, -432(%rbp)	# _4819, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x5_4821, _4822
	rorx	$20, %edx, %edx	#, x6_4827, _4828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r10d	# _4828, x1
	xorl	%r10d, %eax	# x1, x12_4830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %r12d	#, x12_4830, _4831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%r12), %eax	#, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%eax, -560(%rbp)	# x11, %sfp
	xorl	%eax, %edx	# x11, x6_4833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %esi, %eax	#, x13_4836, _4837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4837, x8
	xorl	%r13d, %edi	# x8, x7_4839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x6_4833, _4834
	rorx	$20, %edi, %edi	#, x7_4839, _4840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4840, x2
	xorl	%r11d, %eax	# x2, x13_4842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x13_4842, _4843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r13d	# _4843, x8
	xorl	%r13d, %edi	# x8, x7_4845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %esi	#, x7_4845, _4846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-624(%rbp), %edi	# %sfp, _4774
	addl	%edi, %ebx	# _4774, x3
	xorl	%ebx, %r8d	# x3, x14_4848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x14_4848, _4849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%r8), %r14d	#, x9
	xorl	%r14d, %edi	# x9, _4774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x4_4851, _4852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %ebx	# _4852, x3
	xorl	%ebx, %r8d	# x3, x14_4854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r15d	#, x14_4854, _4855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _4855, x9
	xorl	%r14d, %edi	# x9, x4_4857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x4_4857, _4858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _4858, x0
	xorl	%r9d, %r12d	# x0, x12_4860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r12d, %r8d	#, x12_4860, _4861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r13d	# _4861, x8
	xorl	%r13d, %edi	# x8, x4_4863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x4_4863, _4864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r9d	# _4864, x0
	xorl	%r9d, %r8d	# x0, x12_4866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x12_4866, _4867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r13d	# _4867, x8
	xorl	%r13d, %edi	# x8, x4_4869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4822, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -368(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r11d	# _4834, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %eax	# x1, x13_4872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x4_4869, _4870
	movl	%edi, -752(%rbp)	# _4870, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r15d	# x2, x14_4884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %r13d	#, x13_4872, _4873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r14d	# _4873, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r12d	#, x14_4884, _4885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r15d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x9, x5_4875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x5_4875, _4876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r10d	# _4876, x1
	xorl	%r10d, %r13d	# x1, x13_4878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x13_4878, _4879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r14,%r13), %edi	#, x9
	xorl	%edi, %ecx	# x9, x5_4881
	movl	%edi, -624(%rbp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %eax	#, x5_4881, _4882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %ecx	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r9d	# _4882, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rcx,%r12), %r14d	#, x10
	xorl	%r14d, %edx	# x10, x6_4887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %ecx	#, x6_4887, _4888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%rsi,%rbx), %edx	#, x3
	movl	-432(%rbp), %ebx	# %sfp, _4819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _4888, x2
	xorl	%r11d, %r12d	# x2, x14_4890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%edx, %ebx	# x3, _4819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r12d, %r12d	#, x14_4890, _4891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r12d, %r14d	# _4891, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x15_4896, _4897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ebx, %r15d	# _4897, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x10, x6_4893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %esi	# x11, x7_4899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_4893, _4894
	rorx	$20, %esi, %edi	#, x7_4899, _4900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %edx	# _4900, x3
	xorl	%edx, %ebx	# x3, x15_4902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x15_4902, _4903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ebx, %r15d	# _4903, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %ebx	# x0, x15_4908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x15_4908, _4909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ebx, %r14d	# _4909, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %edi	# x11, x7_4905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %eax	# x10, x5_4911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4905, _4906
	rorx	$20, %eax, %esi	#, x5_4911, _4912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _4912, x0
	xorl	%r9d, %ebx	# x0, x15_4914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x15_4914, _4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ebx, %r14d	# _4915, x10
	movl	%ebx, -432(%rbp)	# _4915, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r10,%rcx), %ebx	#, x1
	xorl	%ebx, %r8d	# x1, x12_4920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %esi	# x10, x5_4917
	movl	%r14d, -496(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %eax	#, x12_4920, _4921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r15d	# _4921, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_4917, _4918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %ecx	# x11, x6_4923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4906, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x6_4923, _4924
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _4924, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r13d	# x2, x13_4932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_4926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r8d	#, x13_4932, _4933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-752(%rbp), %r13d	# %sfp, _4870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _4918, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_4926, _4927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rax), %r10d	#, x11
	movl	%r10d, -560(%rbp)	# x11, %sfp
	xorl	%r10d, %ecx	# x11, x6_4929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r10d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_4929, _4930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r10,%r8), %r14d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	0(%r13,%rdx), %r10d	#, x3
	xorl	%r10d, %r12d	# x3, x14_4944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x8, x7_4935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r12d, %edx	#, x14_4944, _4945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-624(%rbp), %r12d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4935, _4936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _4936, x2
	xorl	%r11d, %r8d	# x2, x13_4938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _4930, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r12,%rdx), %r15d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x13_4938, _4939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r14d	# _4939, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x13_4968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r13d	# x9, _4870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x8, x7_4941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r8d, %r8d	#, x13_4968, _4969
	rorx	$20, %r13d, %r13d	#, x4_4947, _4948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r10d	# _4948, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_4941, _4942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %edx	# x3, x14_4950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_4950, _4951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%rdx), %r12d	#, x9
	xorl	%r12d, %r13d	# x9, x4_4953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4969, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r13d	#, x4_4953, _4954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _4954, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x9, x5_4971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_4956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_4971, _4972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %ebx	# _4972, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_4956, _4957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _4957, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %r8d	# x1, x13_4974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %r13d	# x8, x4_4959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x13_4974, _4975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r12d	# _4975, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r13d, %r13d	#, x4_4959, _4960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r13d, %r9d	# _4960, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r12d, %esi	# x9, x5_4977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %eax	# x0, x12_4962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_4977, _4978
	rorx	$24, %eax, %eax	#, x12_4962, _4963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r14,%rax), %r15d	#, x8
	xorl	%r15d, %r13d	# x8, x4_4965
	movl	%r15d, -368(%rbp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edx	# x2, x14_4980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r10d	# _4942, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r13d, %r14d	#, x4_4965, _4966
	movl	%r14d, -624(%rbp)	# _4966, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-496(%rbp), %r14d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_4980, _4981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-432(%rbp), %r15d	# %sfp, _4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _4978, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r14,%rdx), %r13d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-560(%rbp), %r14d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, _4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x6_4983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %r15d	#, x15_4992, _4993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _4993, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x6_4983, _4984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %r11d	# _4984, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x11, x7_4995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %edx	# x2, x14_4986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_4995, _4996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r10d	# _4996, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_4986, _4987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r13d	# _4987, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %r15d	# x3, x15_4998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %ecx	# x10, x6_4989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_4998, _4999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r14d	# _4999, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x0, x15_5004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ecx, %ecx	#, x6_4989, _4990
	rorx	$16, %r15d, %r15d	#, x15_5004, _5005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _5005, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _4990, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %edi	# x11, x7_5001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %esi	# x10, x5_5007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_5016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_5001, _5002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _5002, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x5_5007, _5008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%esi, %r9d	# _5008, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_5016, _5017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _5017, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r9d, %r15d	# x0, x15_5010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x11, x6_5019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r11d, %r8d	# x2, x13_5028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r15d, %r15d	#, x15_5010, _5011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r15d, %r13d	# _5011, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ecx, %ecx	#, x6_5019, _5020
	rorx	$16, %r8d, %r8d	#, x13_5028, _5029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r15d, -432(%rbp)	# _5011, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-368(%rbp), %r15d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%ecx, %ebx	# _5020, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	%r13d, -496(%rbp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%ebx, %eax	# x1, x12_5022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r15,%r8), %r13d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_5022, _5023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%eax, %r14d	# _5023, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_5031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x7_5031, _5032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edi, %r11d	# _5032, x2
	xorl	%r11d, %r8d	# x2, x13_5034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r14d, %ecx	# x11, x6_5025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	addl	$1634760805, %r9d	#, _5051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:144:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	addl	$2036477234, %r11d	#, _5059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r8d, %r8d	#, x13_5034, _5035
	rorx	$25, %ecx, %ecx	#, x6_5025, _5026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r8d, %r13d	# _5035, x8
	movl	%r8d, -368(%rbp)	# _5035, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	-624(%rbp), %r10d	# %sfp, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	addl	-912(%rbp), %ecx	# %sfp, _5075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r13d, %edi	# x8, x7_5037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:143:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	addl	$857760878, %ebx	#, _5055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:149:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vmovd	%ecx, %xmm7	# _5075, _5075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	movl	-168(%rbp), %ecx	# %sfp, _31
	movl	-496(%rbp), %r8d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %edx	# x3, x14_5040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_5040, _5041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	leal	(%r12,%rdx), %r15d	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x7_5037, _5038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	movl	-624(%rbp), %r12d	# %sfp, _4966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	addl	%ecx, %r8d	# _31, _5091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:152:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	addl	-152(%rbp), %r13d	# %sfp, _5083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:155:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	addl	-172(%rbp), %r14d	# %sfp, _5095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:154:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	vmovd	%r8d, %xmm2	# _5091, _5091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	movl	-240(%rbp), %r8d	# %sfp, tmp.1656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r12d	# x9, _4966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	-496(%rbp), %esi	# %sfp, x5_5013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r12d, %r12d	#, x4_5043, _5044
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%r12d, %r10d	# _5044, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r14d, %xmm2, %xmm2	# _5095, _5091, tmp8066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x5_5013, _5014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	leal	(%r8,%rax), %ecx	#, _5099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r10d, %edx	# x3, x14_5046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	movl	-432(%rbp), %eax	# %sfp, _5011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	movl	-368(%rbp), %r8d	# %sfp, _5035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:157:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovd	%ecx, %xmm0	# _5099, _5099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	movl	-176(%rbp), %ecx	# %sfp, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_5046, _5047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	addl	%edx, %r15d	# _5047, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:159:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	addl	-924(%rbp), %edx	# %sfp, _5107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:158:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	addl	-920(%rbp), %r8d	# %sfp, _5035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%r15d, %r12d	# x9, x4_5049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:145:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	addl	$1797285236, %r10d	#, _5063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:160:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	addl	%ecx, %eax	# _36, _5111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%edx, %xmm6	# _5107, _5107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:53:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r12d, %r12d	#, x4_5049, _5050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r8d, %xmm0, %xmm0	# _5103, _5099, tmp8064
	vpinsrd	$1, %eax, %xmm6, %xmm1	# _5111, _5107, tmp8063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:153:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	addl	-164(%rbp), %r15d	# %sfp, _5087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r13d, %xmm6	# _5083, _5083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:147:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	addl	-148(%rbp), %r12d	# %sfp, _5067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm1, %xmm0, %xmm1	# tmp8063, tmp8064, tmp8062
	vpinsrd	$1, %r15d, %xmm6, %xmm0	# _5087, _5083, tmp8067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:150:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	addl	-916(%rbp), %edi	# %sfp, _5079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:148:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	addl	-908(%rbp), %esi	# %sfp, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm2, %xmm0, %xmm0	# tmp8066, tmp8067, tmp8065
	vmovd	%r12d, %xmm6	# _5067, _5067
	vpinsrd	$1, %edi, %xmm7, %xmm2	# _5079, _5075, tmp8070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	movq	-304(%rbp), %rax	# %sfp, tmp.1657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vinserti32x4	$0x1, %xmm1, %ymm0, %ymm1	# tmp8062, tmp8065, tmp8061
	vmovd	%r11d, %xmm7	# _5059, _5059
	vpinsrd	$1, %esi, %xmm6, %xmm0	# _5071, _5067, tmp8071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	movq	-160(%rbp), %rdi	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r9d, %xmm6	# _5051, _5051
	vpunpcklqdq	%xmm2, %xmm0, %xmm2	# tmp8070, tmp8071, tmp8069
	vpinsrd	$1, %r10d, %xmm7, %xmm3	# _5063, _5059, tmp8073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:300:         c12++;
	addl	$1, -240(%rbp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %ebx, %xmm6, %xmm0	# _5055, _5051, tmp8074
	movq	-688(%rbp), %rbx	# %sfp, ivtmp.3307
	vpunpcklqdq	%xmm3, %xmm0, %xmm0	# tmp8073, tmp8074, tmp8072
	vinserti32x4	$0x1, %xmm2, %ymm0, %ymm0	# tmp8069, tmp8072, tmp8068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rbx	#, ivtmp.3307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:142:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vinserti32x8	$0x1, %ymm1, %zmm0, %zmm0	# tmp8061, tmp8068, _5961
	vpxord	-64(%rbx), %zmm0, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_5889], _5961, vect__5053.3255_5964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	movq	%rbx, -688(%rbp)	# ivtmp.3307, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:63:     memcpy(p, &x, sizeof(x));
	vmovdqu32	%zmm0, (%rdi,%rax)	# vect__5053.3255_5964, MEM <vector(16) unsigned int> [(char * {ref-all})out_43(D) + offset_1454 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rax	#, tmp.1657
	movq	%rax, -304(%rbp)	# tmp.1657, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	cmpq	-944(%rbp), %rax	# %sfp, tmp.1657
	jb	.L18	#,
	jmp	.L61	#
	.p2align 4,,10
	.p2align 3
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:304:     if (offset < ptxt_size) {
	cmpq	$0, -936(%rbp)	#, %sfp
	je	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:308:         chacha20_keystream_block_scalar(
	subq	$8, %rsp	#,
	movl	-152(%rbp), %r9d	# %sfp,
	movl	%ebx, %edx	# _26,
	movl	%r10d, %r8d	# _28,
	pushq	%rax	# _36
	movl	-924(%rbp), %eax	# %sfp, _35
	leaq	-112(%rbp), %r12	#, tmp8319
	movl	%r11d, %ecx	# _27,
	movl	-148(%rbp), %esi	# %sfp,
	movq	%r12, %rdi	# tmp8319,
	pushq	%rax	# _35
	movl	-920(%rbp), %eax	# %sfp, _34
	pushq	%rax	# _34
	movl	-172(%rbp), %eax	# %sfp, _32
	pushq	$1	#
	pushq	%rax	# _32
	movl	-168(%rbp), %eax	# %sfp, _31
	pushq	%rax	# _31
	movl	-164(%rbp), %eax	# %sfp, _30
	pushq	%rax	# _30
	call	chacha20_keystream_block_scalar.constprop.0	#
	addq	$64, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:305:         const uint64_t rem = ptxt_size - offset;
	movq	-936(%rbp), %rbx	# %sfp, rem
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:286:     uint64_t offset = 0;
	movq	$0, -304(%rbp)	#, %sfp
	movq	-944(%rbp), %rdi	# %sfp, niters_vector_mult_vf.35
	jmp	.L20	#
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	vpbroadcastq	-304(%rbp), %ymm0	# %sfp, _10742
	vpaddq	.LC16(%rip), %ymm0, %ymm0	#, _10742, vect_offset_6112.3246_10748
	valignq	$3, %ymm0, %ymm0, %ymm7	#, vect_offset_6112.3246_10748, tmp.1657
	vmovq	%xmm7, -304(%rbp)	# tmp.1657, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:300:         c12++;
	vmovdqa	-1712(%rbp), %ymm7	# %sfp, tmp6573
	vpaddd	.LC17(%rip), %ymm7, %ymm0	#, tmp6573, vect_c12_6111.3244_10739
	valignd	$7, %ymm0, %ymm0, %ymm7	#, vect_c12_6111.3244_10739, tmp.1656
	vmovd	%xmm7, -240(%rbp)	# tmp.1656, %sfp
	jmp	.L19	#
.L64:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	addq	%rdx, -984(%rbp)	# ivtmp.3275, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	movq	%rax, %rdi	# aad_len, _4253
	subq	%rdx, %rdi	# ivtmp.3275, _4253
.L29:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:257:         memcpy(block, data + i, len - i);
	movq	-984(%rbp), %rsi	# %sfp,
	movq	%rdi, %rdx	# _4253,
	vpxor	%xmm1, %xmm1, %xmm1	# tmp8321
	leaq	-144(%rbp), %rdi	#,
	movq	%rcx, -368(%rbp)	# acc0, %sfp
	movq	%rbx, -360(%rbp)	# acc0, %sfp
	movq	%r10, -240(%rbp)	# acc1, %sfp
	movq	%r11, -232(%rbp)	# acc1, %sfp
	vmovdqa	%xmm2, -304(%rbp)	# _69, %sfp
	vmovdqa	%xmm1, -144(%rbp)	# tmp8321, MEM[(uint8_t[16] *)&block]
	call	memcpy@PLT	#
	movq	-136(%rbp), %r9	# MEM[(uint8_t[16] *)&block], block
	movq	-144(%rbp), %r8	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rsi	#, tmp8146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	-368(%rbp), %rcx	# %sfp, acc0
	movq	-360(%rbp), %rbx	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	movq	%r9, %rdx	# block, _1145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	%r9, %rax	# _1148, _1148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	movq	-240(%rbp), %r10	# %sfp, acc1
	movq	-232(%rbp), %r11	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	vmovdqa	-304(%rbp), %xmm2	# %sfp, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	andl	$1, %edx	#, _1145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:224:     *acc0 += n & mask65;
	addq	%r8, %rcx	# _1145, _1146
	adcq	%rdx, %rbx	# _1145, _1146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _1148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	# _1148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%rsi, %rax	# tmp8146, _1149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rbx, %rsi	# _1152, _1152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	adcq	%rdi, %rdx	#, _1149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:225:     *acc1 += (n >> 65) + pow63;
	addq	%r10, %rax	# acc1, _1150
	adcq	%r11, %rdx	# acc1, _1150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rax, %r10	# _1150, _1150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	shrq	%rsi	# _1152
	xorl	%edi, %edi	# _1152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	movq	%rdx, %r11	# _1150, _1150
	addq	%rsi, %r10	# _1152, _1150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %rsi	# pr1, tmp8150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:227:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %r11	# _1152, _1150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, -240(%rbp)	# _1153, %sfp
	movq	-240(%rbp), %rdx	# %sfp, tmp9157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:228:     *acc0 &= mask65;
	andl	$1, %ebx	#, _1155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %r8	# _1153, tmp8149
	imulq	%r10, %rsi	# _1153, tmp8150
	movq	%r11, -232(%rbp)	# _1153, %sfp
	imulq	%r12, %r8	# pr1, tmp8149
	mulx	%r12, %r10, %r11	# pr1, _5940, _5940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rcx, %rdx	# _1155, tmp9161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r8	# tmp8150, tmp8151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r15, %rsi	# pr0, tmp8158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%r11, %r8	# _5940, tmp8153
	movq	%r8, %r11	# tmp8153, _5940
	movq	%r10, %r8	# _5940, tmp8155
	movq	%r11, %r9	# _5940,
	salq	$2, %r8	#, tmp8155
	shldq	$2, %r10, %r9	#, tmp8155,
	addq	%r8, %r10	# tmp8155, _1159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rbx, %r8	# _1155, tmp8157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r9, %r11	#, _1159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%rcx, %rsi	# _1155, tmp8158
	imulq	%r14, %r8	# pr0, tmp8157
	addq	%rsi, %r8	# tmp8158, tmp8159
	mulx	%r14, %rsi, %rdi	# pr0, _1156, _1156
	addq	%rdi, %r8	# _1156, tmp8161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r10	# _1156, _1159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rdi	# pr1, tmp8163
	movq	%rbx, %rsi	# _1155, tmp8162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r8, %r11	# _1156, _1159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rcx, %rdi	# _1155, tmp8163
	mulx	%r12, %rcx, %rbx	# pr1, _1161, _1161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %r8	# _1159, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r12, %rsi	# pr1, tmp8162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-240(%rbp), %r10	# %sfp, _1153
	movq	%r15, %rdx	# pr0, tmp8168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:230:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %r9	# _1159, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rdx	# _1153, tmp8168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp8163, tmp8164
	addq	%rbx, %rsi	# _1161, tmp8166
	movq	%rsi, %rbx	# tmp8166, _1161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	-232(%rbp), %rsi	# %sfp, tmp8167
	imulq	%r14, %rsi	# pr0, tmp8167
	addq	%rdx, %rsi	# tmp8168, tmp8169
	movq	%r10, %rdx	# _1153, tmp9606
	mulx	%r14, %rax, %rdx	# pr0, _1162, _1162
	addq	%rdx, %rsi	# _1162, tmp8171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rax, %rcx	# _1162, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%r11, %rax	# _1164, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:231:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rbx	# _1162, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	shrq	%rax	# _1164
	xorl	%edx, %edx	# _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	addq	%rcx, %rax	# p1, _1164
	adcq	%rbx, %rdx	# p1, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:234:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movq	%rdx, %rsi	# p1, _1167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:233:     p1 += p0 >> 65;
	movq	%rdx, %r11	# _1164, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _1167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	shrq	%rsi	# _1167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rcx, %rbx	# _1167, _1168, _1168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:236:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rcx	# p0, p0
	adcq	%r9, %rbx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:237:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	xorl	%r11d, %r11d	# _1171
	movq	%rbx, %r10	# _1171, _1171
	shrq	%r10	# _1171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:239:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %r10	# p1_1170, acc1
	adcq	%rdx, %r11	# p1_1170, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:240:     *acc0 = p0 & mask65;
	andl	$1, %ebx	#, acc0
	jmp	.L31	#
.L36:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:286:     uint64_t offset = 0;
	movq	$0, -304(%rbp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:140:     CHACHA20_ROUNDS_SCALAR();
	xorl	%eax, %eax	# niters_vector_mult_vf.61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:280:     uint32_t c12 = 1;
	movl	$1, -240(%rbp)	#, %sfp
	jmp	.L7	#
.L62:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:290:     for (; offset < full_blocks_size; offset += 64) {
	movl	$576, %eax	#, tmp6562
	vpbroadcastq	%rax, %zmm2	# tmp6562, tmp6561
	vpaddq	%zmm2, %zmm1, %zmm1	# tmp6561, vect_vec_iv_.1651, vect_offset_68.1652_7925
	valignq	$7, %zmm1, %zmm1, %zmm7	#, vect_offset_68.1652_7925, tmp.1657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:300:         c12++;
	vpxor	%xmm1, %xmm1, %xmm1	# tmp6568
	vpternlogd	$0xFF, %zmm1, %zmm1, %zmm1	# tmp6568
	vpsrld	$31, %zmm1, %zmm1	#, tmp6568, tmp6567
	vpaddd	%zmm1, %zmm21, %zmm0	# tmp6567, vect_vec_iv_.64, vect_c12_67.1650_7918
	vmovq	%xmm7, -304(%rbp)	# tmp.1657, %sfp
	valignd	$15, %zmm0, %zmm0, %zmm7	#, vect_c12_67.1650_7918, tmp.1656
	vmovd	%xmm7, -240(%rbp)	# tmp.1656, %sfp
	jmp	.L19	#
.L65:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:246:     for (; i + 16 <= len; i += 16) {
	movq	-160(%rbp), %rsi	# %sfp, _4310
	movq	-936(%rbp), %rdi	# %sfp, _4308
	jmp	.L32	#
.L40:
	movq	-976(%rbp), %rdi	# %sfp, _4253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
	xorl	%ebx, %ebx	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:354:     unsigned __int128 acc1 = 0;
	xorl	%r10d, %r10d	# acc1
	xorl	%r11d, %r11d	# acc1
	jmp	.L29	#
.L21:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-176(%rbp), %eax	# %sfp, _36
	subq	$8, %rsp	#,
	movq	%r12, %rdi	# tmp8319,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-908(%rbp), %edx	# %sfp,
	movl	-152(%rbp), %r9d	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %r14	#, tmp8295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:328:     chacha20_keystream_block_scalar(
	movl	-916(%rbp), %r8d	# %sfp,
	movl	-912(%rbp), %ecx	# %sfp,
	pushq	%rax	# _36
	movl	-924(%rbp), %eax	# %sfp, _35
	movl	-148(%rbp), %esi	# %sfp,
	pushq	%rax	# _35
	movl	-920(%rbp), %eax	# %sfp, _34
	pushq	%rax	# _34
	movl	-172(%rbp), %eax	# %sfp, _32
	pushq	$0	#
	pushq	%rax	# _32
	movl	-168(%rbp), %eax	# %sfp, _31
	pushq	%rax	# _31
	movl	-164(%rbp), %eax	# %sfp, _30
	pushq	%rax	# _30
	call	chacha20_keystream_block_scalar.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:342:     memcpy(&r, poly1305_key, 16);
	movq	-104(%rbp), %r13	# MEM <uint128_t> [(char * {ref-all})_1303], _5873
	movq	-112(%rbp), %r12	# MEM <uint128_t> [(char * {ref-all})_1303], _5873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%edx, %edx	#
	movabsq	$576460743847706622, %rax	#, tmp8297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:345:     memcpy(&s, poly1305_key + 16, 16);
	vmovdqa	-96(%rbp), %xmm2	# MEM <uint128_t> [(char * {ref-all})_1303 + 16B], _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	addq	$64, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r12, %r14	# _5873, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	movq	%r13, %r12	# _5925, _5925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:350:     const unsigned __int128 pr0 = r & mask65;
	andq	%r13, %r15	# _5873, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:351:     const unsigned __int128 pr1 = r >> 65;
	xorl	%r13d, %r13d	# _5925
	shrq	%r12	# _5925
	andq	%rdx, %r13	#, pr1
	andq	%rax, %r12	# tmp8297, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:359:     if (aad_len > 0) {
	cmpq	$0, -976(%rbp)	#, %sfp
	jne	.L58	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:354:     unsigned __int128 acc1 = 0;
	xorl	%r10d, %r10d	# acc1
	xorl	%r11d, %r11d	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:353:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
	xorl	%ebx, %ebx	# acc0
	vzeroupper
	jmp	.L27	#
.L37:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/4_Advanced_opt.c:317:         for (uint64_t i = 0; i < rem; ++i) {
	xorl	%r10d, %r10d	#
	movq	%r10, -944(%rbp)	#, %sfp
	movq	-944(%rbp), %rdi	# %sfp, niters_vector_mult_vf.35
	jmp	.L20	#
	.cfi_endproc
.LFE30:
	.size	chacha20_poly1305_aead_adv_opt, .-chacha20_poly1305_aead_adv_opt
	.section	.rodata
	.align 64
.LC0:
	.quad	0
	.quad	64
	.quad	128
	.quad	192
	.quad	256
	.quad	320
	.quad	384
	.quad	448
	.align 64
.LC1:
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.long	8
	.long	9
	.long	10
	.long	11
	.long	12
	.long	13
	.long	14
	.long	15
	.long	16
	.align 64
.LC2:
	.long	1
	.long	3
	.long	5
	.long	7
	.long	9
	.long	11
	.long	13
	.long	15
	.long	17
	.long	19
	.long	21
	.long	23
	.long	25
	.long	27
	.long	29
	.long	31
	.align 64
.LC3:
	.long	0
	.long	2
	.long	4
	.long	6
	.long	8
	.long	10
	.long	12
	.long	14
	.long	16
	.long	18
	.long	20
	.long	22
	.long	24
	.long	26
	.long	28
	.long	30
	.align 64
.LC6:
	.long	0
	.long	16
	.long	1
	.long	17
	.long	2
	.long	18
	.long	3
	.long	19
	.long	4
	.long	20
	.long	5
	.long	21
	.long	6
	.long	22
	.long	7
	.long	23
	.align 64
.LC7:
	.long	8
	.long	24
	.long	9
	.long	25
	.long	10
	.long	26
	.long	11
	.long	27
	.long	12
	.long	28
	.long	13
	.long	29
	.long	14
	.long	30
	.long	15
	.long	31
	.align 64
.LC9:
	.long	0
	.long	1
	.long	16
	.long	17
	.long	2
	.long	3
	.long	18
	.long	19
	.long	4
	.long	5
	.long	20
	.long	21
	.long	6
	.long	7
	.long	22
	.long	23
	.align 64
.LC10:
	.long	8
	.long	9
	.long	24
	.long	25
	.long	10
	.long	11
	.long	26
	.long	27
	.long	12
	.long	13
	.long	28
	.long	29
	.long	14
	.long	15
	.long	30
	.long	31
	.align 64
.LC11:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	16
	.long	17
	.long	18
	.long	19
	.long	4
	.long	5
	.long	6
	.long	7
	.long	20
	.long	21
	.long	22
	.long	23
	.align 64
.LC12:
	.long	8
	.long	9
	.long	10
	.long	11
	.long	24
	.long	25
	.long	26
	.long	27
	.long	12
	.long	13
	.long	14
	.long	15
	.long	28
	.long	29
	.long	30
	.long	31
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC16:
	.quad	320
	.quad	384
	.quad	448
	.quad	512
	.set	.LC17,.LC1
	.align 32
.LC20:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.set	.LC21,.LC2
	.set	.LC22,.LC3
	.align 32
.LC25:
	.long	0
	.long	8
	.long	1
	.long	9
	.long	2
	.long	10
	.long	3
	.long	11
	.align 32
.LC26:
	.long	4
	.long	12
	.long	5
	.long	13
	.long	6
	.long	14
	.long	7
	.long	15
	.align 32
.LC28:
	.long	0
	.long	1
	.long	8
	.long	9
	.long	2
	.long	3
	.long	10
	.long	11
	.align 32
.LC29:
	.long	4
	.long	5
	.long	12
	.long	13
	.long	6
	.long	7
	.long	14
	.long	15
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC32:
	.quad	-9223372036854775808
	.quad	0
	.ident	"GCC: (Ubuntu 15.2.0-15ubuntu1~22~ppa2) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
