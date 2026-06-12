	.file	"1_Inlined.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.type	CHACHA_DOUBLE_ROUND, @function
CHACHA_DOUBLE_ROUND:
.LFB23:
	.cfi_startproc
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdi, %r12	# working_state, working_state
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovdqu	16(%rdi), %xmm3	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	(%rdi), %xmm3, %xmm5	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__154.27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	48(%rdi), %xmm5, %xmm1	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 48B], vect__154.27, vect__156.31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	16(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 16B], _174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	(%rdi), %r15d	# *working_state_16(D), _175
	vprold	$16, %xmm1, %xmm1	#, vect__156.31, vect_patt_337.34
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	48(%rdi), %r9d	# MEM[(uint32_t *)working_state_16(D) + 48B], _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	32(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 32B], _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r15d	# _174, _175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	20(%rdi), %edx	# MEM[(uint32_t *)working_state_16(D) + 20B], _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	52(%rdi), %r8d	# MEM[(uint32_t *)working_state_16(D) + 52B], _156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	32(%rdi), %xmm1, %xmm6	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B], vect_patt_337.34, vect__159.38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r9d	# _175, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	36(%rdi), %ebp	# MEM[(uint32_t *)working_state_16(D) + 36B], _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _177, _178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %esi	# _178, _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	8(%rdi), %r13d	# MEM[(uint32_t *)working_state_16(D) + 8B], _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	28(%r12), %ecx	# MEM[(uint32_t *)working_state_16(D) + 28B], _111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm6, %xmm3, %xmm3	# vect__159.38, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__161.39
	xorl	%esi, %eax	# _180, _182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	40(%r12), %r11d	# MEM[(uint32_t *)working_state_16(D) + 40B], _138
	vprold	$12, %xmm3, %xmm3	#, vect__161.39, vect_patt_340.42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _182, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r15d	# _183, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r15d, %r9d	# _185, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _187, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rsi,%r9), %ebx	#, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	4(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 4B], _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %eax	# _190, _192
	movl	%ebx, -16(%rsp)	# _190, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %esi	# _153, _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r14d	#, _192, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	24(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 24B], _132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, -12(%rsp)	# _193, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r8d	# _154, _156
	movl	56(%rdi), %edi	# MEM[(uint32_t *)working_state_16(D) + 56B], _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_340.42, vect__154.27, vect__164.43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _156, _157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %ebp	# _157, _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r13d	# _132, _133
	vpxord	%xmm5, %xmm1, %xmm1	# vect__164.43, vect_patt_337.34, _421
	vpshufd	$147, %xmm5, %xmm4	#, vect__164.43, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %edx	# _159, _161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %edi	# _133, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpshufd	$147, %xmm1, %xmm2	#, _421, vect__124.54
	vpshufd	$78, %xmm1, %xmm8	#, _421, _465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _161, _162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _135, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$8, %xmm1, %xmm1	#, _421, vect_patt_343.47_446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rdx), %r14d	#, _164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	12(%r12), %esi	# MEM[(uint32_t *)working_state_16(D) + 12B], _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r11d	# _136, _138
	vprold	$8, %xmm8, %xmm8	#, _465, vect_patt_355.64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	60(%r12), %r10d	# MEM[(uint32_t *)working_state_16(D) + 60B], _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	44(%r12), %ebx	# MEM[(uint32_t *)working_state_16(D) + 44B], _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r14d, %r8d	# _164, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _166, _167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vprold	$8, %xmm2, %xmm2	#, vect__124.54, vect_patt_367.57_459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %esi	# _111, _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %eax	# _138, _140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r10d	# _112, _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %ebp	# _167, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _140, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r13d	# _141, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _114, _115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %ebx	# _115, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebp, %edx	# _169, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r13d, %edi	# _143, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %ecx	# _117, _119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _171, _172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _145, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r15d	# _172, _91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm6, %xmm1, %xmm1	# vect__159.38, vect_patt_343.47_446, vect__169.48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _119, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %esi	# _120, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r11d	# _146, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm1, %xmm3, %xmm3	# vect__169.48, vect_patt_340.42, vect__192.74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %r10d	# _122, _124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r11d, %eax	# _148, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, -20(%rsp)	# _122, %sfp
	vprold	$7, %xmm3, %xmm7	#, vect__192.74, vect_patt_334.77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$57, %xmm3, %xmm3	#, vect__192.74, vect__171.49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpshufd	$57, %xmm1, %xmm1	#, vect__169.48, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _150, _151
	vprold	$7, %xmm3, %xmm3	#, vect__171.49, vect_patt_346.52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _124, _125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %ebx	# _125, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r10d	# _91, _93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %ecx	# _127, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _93, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r11d	# _94, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r14d	# _151, _70
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r14d, %r9d	# _70, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _129, _130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r13d	# _130, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$78, %xmm6, %xmm6	#, vect__159.38, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _72, _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %ebx	# _73, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %r8d	# _49, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm8, %xmm6, %xmm6	# vect_patt_355.64, _464, vect__148.65_469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %eax	# _75, _77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _51, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %edx	# _96, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_334.77, _455, vect__28.78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _77, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %eax	# _70, _80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _98, _99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm4, %xmm8, %xmm9	# vect__28.78, vect_patt_355.64, vect__30.79
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %r9d	# _80, _82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	-16(%rsp), %eax	# %sfp, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r15d, %edx	# _91, _101
	vprold	$16, %xmm9, %xmm9	#, vect__30.79, vect_patt_409.82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_346.52, vect__164.43, vect__91.53
	movl	-12(%rsp), %r14d	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _94, _103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm5, %xmm2, %xmm2	# vect__91.53, vect_patt_367.57_459, vect__93.58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%rax), %esi	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _103, _104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r11d	# _104, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vprold	$16, %xmm2, %xmm2	#, vect__93.58, vect_patt_373.61_463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %ecx	# _54, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%r11d, %xmm0	# _106, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _82, _83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %eax	#, _56, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	-20(%rsp), %ecx	# %sfp, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %eax	# _49, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %ebx	# _83, _85
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _52, _61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 60(%r12)	# _104, MEM[(uint32_t *)working_state_16(D) + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %ecx	# _193, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _61, _62
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 52(%r12)	# _62, MEM[(uint32_t *)working_state_16(D) + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _62, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	%xmm9, %xmm1, %xmm1	# vect_patt_409.82, _448, vect__33.83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %edi	# _28, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	%r14d, %eax	# _193, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r9d, 48(%r12)	# _83, MEM[(uint32_t *)working_state_16(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm1, %xmm7, %xmm7	# vect__33.83, vect_patt_334.77, vect__35.84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _30, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %ebp	# _31, _33
	vprold	$12, %xmm7, %xmm7	#, vect__35.84, vect_patt_412.87
	vpaddd	%xmm6, %xmm2, %xmm2	# vect__148.65_469, vect_patt_373.61_463, vect__96.66_470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %eax	# _33, _193
	vpxord	%xmm3, %xmm2, %xmm2	# vect_patt_346.52, vect__96.66_470, vect__98.67
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _35, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %eax	# _28, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebx, %xmm0, %xmm3	# _85, _106, tmp369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vprold	$12, %xmm2, %xmm2	#, vect__98.67, vect_patt_376.70_474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %eax	# _31, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%esi, %xmm0	# _64, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _40, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %ebp	# _41, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_412.87, vect__28.78, vect__38.88_492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpxord	%xmm9, %xmm4, %xmm4	# vect_patt_409.82, vect__38.88_492, vect__40.89
	vprold	$8, %xmm4, %xmm4	#, vect__40.89, vect_patt_415.92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm5, %xmm2, %xmm2	# vect__91.53, vect_patt_376.70_474, vect__101.71_475
	vmovdqu	%xmm2, (%r12)	# vect__101.71_475, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebp, %xmm0, %xmm2	# _43, _64, tmp370
	vpunpcklqdq	%xmm3, %xmm2, %xmm2	# tmp369, tmp370, _509
	vmovdqu	%xmm2, 32(%r12)	# _509, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B]
	vpaddd	%xmm4, %xmm1, %xmm1	# vect_patt_415.92, vect__33.83, vect__43.93_498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm4, 56(%r12)	# vect_patt_415.92, MEM[(uint32_t *)working_state_16(D) + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm7, %xmm1, %xmm1	# vect_patt_412.87, vect__43.93_498, vect__45.94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm1, %xmm1	#, vect__45.94, vect_patt_418.97_506
	vmovdqu	%xmm1, 16(%r12)	# vect_patt_418.97_506, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:33: }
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
.LFE23:
	.size	CHACHA_DOUBLE_ROUND, .-CHACHA_DOUBLE_ROUND
	.p2align 4
	.globl	chacha20_poly350_aead_inlined
	.type	chacha20_poly350_aead_inlined, @function
chacha20_poly350_aead_inlined:
.LFB26:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm13	# plaintext, plaintext
	vmovq	%rdx, %xmm10	# nonce, nonce
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	andq	$-64, %rsp	#,
	subq	$512, %rsp	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:109: ) {
	movq	16(%rbp), %rax	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:115:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	(%rsi), %ymm6	# MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:114:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	CHACHA20_CONSTANTS(%rip), %xmm11	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:36:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:109: ) {
	movq	%rcx, 88(%rsp)	# aad, %sfp
	movq	%rax, 104(%rsp)	# out, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:117:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	(%rdx), %rax	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)nonce_59(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:115:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	%ymm6, 272(%rsp)	# MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], MEM <vector(32) unsigned char> [(char * {ref-all})&ctx_key + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:117:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	%rax, 308(%rsp)	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
	movl	8(%rdx), %eax	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)nonce_59(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:114:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	%xmm11, 256(%rsp)	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&ctx_key]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:117:     memcpy(&ctx_key.state[13], nonce, 12);    
	movl	%eax, 316(%rsp)	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:116:     ctx_key.state[12] = 0;
	movl	$0, 304(%rsp)	#, ctx_key.state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:120:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	256(%rsp), %zmm12	# MEM <vector(64) unsigned char> [(char * {ref-all})&ctx_key], _61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:109: ) {
	movq	%r8, 80(%rsp)	# aad_len, %sfp
	movq	%r9, 96(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:115:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqa	%ymm6, 128(%rsp)	# MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:120:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	%zmm12, 320(%rsp)	# _61, MEM <vector(64) unsigned char> [(char * {ref-all})&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:36:     CHACHA_DOUBLE_ROUND(working_state);
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:37:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:38:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:39:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:40:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	340(%rsp), %edx	# MEM[(uint32_t *)&working_state + 20B], _329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	324(%rsp), %r11d	# MEM[(uint32_t *)&working_state + 4B], _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	372(%rsp), %edi	# MEM[(uint32_t *)&working_state + 52B], _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	356(%rsp), %esi	# MEM[(uint32_t *)&working_state + 36B], _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r11d	# _329, _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	336(%rsp), %eax	# MEM[(uint32_t *)&working_state + 16B], _350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	320(%rsp), %ebx	# MEM[(uint32_t *)&working_state], _351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edi	# _330, _332
	movl	368(%rsp), %r8d	# MEM[(uint32_t *)&working_state + 48B], _353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	352(%rsp), %r13d	# MEM[(uint32_t *)&working_state + 32B], _356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _332, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %esi	# _333, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %ebx	# _350, _351
	movl	328(%rsp), %r10d	# MEM[(uint32_t *)&working_state + 8B], _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edx	# _335, _337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _351, _353
	movl	376(%rsp), %ecx	# MEM[(uint32_t *)&working_state + 56B], _311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	360(%rsp), %r15d	# MEM[(uint32_t *)&working_state + 40B], _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _337, _338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r11d	# _338, _340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _353, _354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _354, _356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edi	# _340, _342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %eax	# _356, _358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	332(%rsp), %r9d	# MEM[(uint32_t *)&working_state + 12B], _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	380(%rsp), %r12d	# MEM[(uint32_t *)&working_state + 60B], _290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _342, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %esi	# _343, _345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _358, _359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %ebx	# _359, _361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 208(%rsp)	# _345, %sfp
	xorl	%esi, %edx	# _345, _347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	344(%rsp), %esi	# MEM[(uint32_t *)&working_state + 24B], _308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _361, _363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _363, _364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _364, _366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	364(%rsp), %r14d	# MEM[(uint32_t *)&working_state + 44B], _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _347, _348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _308, _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %eax	# _366, _368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _309, _311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _368, _369
	movl	%eax, 192(%rsp)	# _369, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	348(%rsp), %eax	# MEM[(uint32_t *)&working_state + 28B], _287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _311, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _312, _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _314, _316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r9d	# _287, _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _316, _317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _317, _319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _319, _321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _321, _322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _322, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _324, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r12d	# _288, _290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %ebx	# _348, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _290, _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r14d	# _291, _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _326, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r11d	# _327, _246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %eax	# _293, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r8d	# _246, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _295, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r9d	# _296, _298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _248, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r12d	# _298, _300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	192(%rsp), %r9d	# %sfp, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _300, _301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r14d	# _301, _303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r12d	# _267, _269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %eax	# _303, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r14d	# _249, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _269, _270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r15d	# _270, _272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _251, _253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _305, _306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _306, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edx	# _272, _274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _253, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r11d	# _254, _256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edi	# _225, _227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _274, _275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r8d	# _256, _258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %ebx	# _275, _277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _227, _228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r13d	# _228, _230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _258, _259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r14d	# _259, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %eax	# _230, _232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r12d	# _277, _279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %esi	# _261, _263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _279, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r15d	# _280, _282
	movl	%r12d, 216(%rsp)	# _280, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %r12d	#, _263, _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %esi	#, _232, _233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _233, _235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edx	# _282, _284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edi	# _235, _237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 224(%rsp)	# _261, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _284, _285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r14d	# %sfp, _345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _237, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r13d	# _238, _240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %esi	# _240, _242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _204, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r11d	# _285, _498
	addl	%r12d, %r10d	# _264, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %eax	#, _206, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %ecx	# %sfp, _369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _207, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edi	# _498, _500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _500, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _242, _243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %ecx	# _209, _369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _211, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r9d	# _212, _214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _214, _216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r9d	# _243, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _216, _217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _217, _219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %eax	# _477, _479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %ecx	# _219, _221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r14d	# _501, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _479, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _221, _222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %ebx	# _222, _519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %edx	# _503, _505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _519, _521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _505, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r11d	# _506, _508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _521, _522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _522, _524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edi	# _508, _510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _524, _526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _510, _511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _526, _527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _527, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _529, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _531, _532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _532, _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _534, _536
	movl	%r13d, 192(%rsp)	# _534, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %r13d	#, _536, _537
	movl	%r13d, 184(%rsp)	# _537, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r15,%rax), %r13d	#, _482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r14,%rdi), %ecx	#, _513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r12d	# _482, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ecx, %edx	# _513, _515
	movl	%ecx, 208(%rsp)	# _513, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	224(%rsp), %r14d	# %sfp, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %ecx	#, _484, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	216(%rsp), %r12d	# %sfp, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r10d	# _485, _487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _515, _516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %eax	# _487, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r12d	# _456, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _489, _490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _490, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _458, _459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r14d	# _459, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _492, _494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _461, _463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %ebx	# _516, _435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _494, _495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _495, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _463, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r9d	# _464, _466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r8d	# _414, _416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r12d	# _466, _468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _416, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _468, _469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r14d	# _469, _471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r12d	# _435, _437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _437, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r13d	# _438, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %esi	# _471, _473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r14d	# _417, _419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %edx	# _440, _442
	xorl	%r14d, %ecx	# _419, _421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _473, _474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _442, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %ebx	# _443, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _421, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _422, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r12d	# _445, _447
	xorl	%r11d, %r8d	# _424, _426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r15d	#, _447, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 216(%rsp)	# _448, %sfp
	addl	%r13d, %r15d	# _440, _450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _426, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edx	# _450, _452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %r12d	#, _452, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r14,%r8), %edx	#, _429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rsi,%r10), %r14d	#, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edx, %ecx	# _429, _431
	movl	%edx, 224(%rsp)	# _429, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %edx	# %sfp, _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r14d, %edi	# _393, _395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %r13d	#, _395, _396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _431, _432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	0(%r13,%rdx), %r10d	#, _398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _398, _400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %edx	#, _400, _401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%r14,%rdx), %edi	#, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %r13d	# _403, _405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %esi	#, _405, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %r10d	# _406, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r14d	# %sfp, _513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edx	# _408, _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _537, _372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _410, _411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _372, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _374, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _375, _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _377, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _379, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _380, _382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _382, _384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _384, _385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _385, _387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _387, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r12d, %r11d	# _453, _666
	addl	%ecx, %edi	# _432, _645
	addl	%edx, %r9d	# _411, _624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _389, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _390, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %esi	# _666, _668
	xorl	%edi, %eax	# _645, _647
	xorl	%ebx, %r8d	# _687, _689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _647, _648
	rorx	$16, %r8d, %r8d	#, _689, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r10d	# _690, _692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %r13d	# _692, _694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _694, _695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _695, _697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _697, _699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _699, _700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r10d	# _700, _702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r10d, 192(%rsp)	# _702, %sfp
	xorl	%r10d, %r13d	# _702, _704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %r10d	#, _668, _669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r14d	# _669, _671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r12d	# _671, _673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _704, _705
	movl	%r13d, 184(%rsp)	# _705, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r15,%rax), %r13d	#, _650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %esi	#, _673, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r11d	# _674, _676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	216(%rsp), %r12d	# %sfp, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _650, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r10d	# _676, _678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _652, _653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %edi	# _653, _655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _678, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r14d	# _679, _681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r12d	# _624, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %eax	# _655, _657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 208(%rsp)	# _681, %sfp
	xorl	%r14d, %esi	# _681, _683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _626, _627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _657, _658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	224(%rsp), %r14d	# %sfp, _429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _658, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _683, _684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _660, _662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r14d	# _627, _629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _662, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %edx	# _629, _631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _631, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r9d	# _632, _634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r12d	# _634, _636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _636, _637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r14d	# _637, _639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %edx	# _639, _641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %ebx	# _684, _603
	addl	%ecx, %r11d	# _663, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r12d	# _603, _605
	xorl	%r11d, %r8d	# _582, _584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _641, _642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _605, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r13d	# _606, _608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _584, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r14d	# _585, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %esi	# _608, _610
	xorl	%r14d, %ecx	# _587, _589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _610, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _611, _613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _589, _590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _590, _592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r12d	# _613, _615
	xorl	%r11d, %r8d	# _592, _594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r15d	#, _615, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 216(%rsp)	# _616, %sfp
	addl	%r13d, %r15d	# _608, _618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rdx,%rdi), %r13d	#, _561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %r10d	# _561, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _594, _595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r14,%r8), %r12d	#, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _618, _620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %edi	#, _563, _564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %ecx	# _597, _599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r10d	# %sfp, _702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 224(%rsp)	# _597, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r14d	# %sfp, _681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _620, _621
	rorx	$25, %ecx, %ecx	#, _599, _600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdi,%r10), %r12d	#, _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %edx	# _566, _568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _568, _569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	0(%r13,%rdx), %r10d	#, _571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edi	# _571, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _705, _540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _573, _574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r12d	# _574, _576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _540, _542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %edx	# _576, _578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _542, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _543, _545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _578, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _545, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _547, _548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _548, _550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _550, _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _552, _553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _553, _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _555, _557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _557, _558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _558, _855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _855, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _857, _858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r12d	# _858, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r13d	# _860, _862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _862, _863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _863, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r11d	# _621, _834
	addl	%ecx, %r10d	# _600, _813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edi	# _834, _836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _865, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r9d	# _579, _792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %eax	# _813, _815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _836, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r14d	# _837, _839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _867, _868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r12d	# _868, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _839, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 192(%rsp)	# _870, %sfp
	xorl	%r12d, %r13d	# _870, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _815, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _841, _842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r11d	# _842, _844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	216(%rsp), %r12d	# %sfp, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _872, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edi	# _844, _846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _873, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _846, _847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r14,%rdi), %r13d	#, _849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	224(%rsp), %r14d	# %sfp, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r12d	# _792, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 208(%rsp)	# _849, %sfp
	xorl	%r13d, %esi	# _849, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _794, _795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r15,%rax), %r13d	#, _818
	addl	%r12d, %r14d	# _795, _797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _818, _820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _851, _852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %ebx	# _852, _771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %edx	# _797, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _820, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r10d	# _821, _823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _799, _800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r9d	# _800, _802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %eax	# _823, _825
	xorl	%r9d, %r12d	# _802, _804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _825, _826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _826, _828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _804, _805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r14d	# _805, _807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r12d	# _771, _773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _828, _830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _773, _774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r13d	# _774, _776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %edx	# _807, _809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _830, _831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %esi	# _776, _778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _809, _810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _778, _779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _779, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r12d	# _781, _783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r15d	#, _783, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 216(%rsp)	# _784, %sfp
	addl	%r13d, %r15d	# _776, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _831, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r8d	# _750, _752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rdx,%r10), %r12d	#, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _786, _788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _752, _753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r14d	# _753, _755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %edi	# _729, _731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _788, _789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %ecx	# _755, _757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %r10d	#, _731, _732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _757, _758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _758, _760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r8d	# _760, _762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r11d	# _789, _1002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _762, _763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r14d	# _763, _765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 224(%rsp)	# _765, %sfp
	xorl	%r14d, %ecx	# _765, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r14d	# %sfp, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _767, _768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r10,%r14), %r13d	#, _734
	movl	208(%rsp), %r14d	# %sfp, _849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %edx	# _734, _736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _736, _737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%r12,%rdx), %edi	#, _739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r12d	# %sfp, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %r10d	# _739, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r12d, %r9d	# _873, _708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _741, _742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r13d	# _742, _744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _708, _710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %edx	# _744, _746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _710, _711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _711, _713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _746, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r12d	# _713, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %r12d	#, _715, _716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r12d, %r9d	# _716, _718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _718, _720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _720, _721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _721, _723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r12d	# _723, _725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r12d, %r12d	#, _725, _726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r12d, %ebx	# _726, _1023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1023, _1025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1025, _1026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1026, _1028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r12d	# _1028, _1030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %r12d	#, _1030, _1031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r12d, %ebx	# _1031, _1033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1033, _1035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1035, _1036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1036, _1038
	movl	%r8d, 208(%rsp)	# _1036, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r12d	# _1038, _1040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r10d	# _1002, _1004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %edi	# _768, _981
	addl	%edx, %r9d	# _747, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r8d	#, _1004, _1005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r14d	# _1005, _1007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %eax	# _981, _983
	movl	216(%rsp), %r10d	# %sfp, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _1007, _1009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 192(%rsp)	# _1038, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _983, _984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r12d, %r12d	#, _1040, _1041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1009, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r11d	# _1010, _1012
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r10d	# _960, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 184(%rsp)	# _1041, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r8d	# _1012, _1014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _962, _963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r13d	#, _1014, _1015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r15,%rax), %r8d	#, _986
	movl	224(%rsp), %r15d	# %sfp, _765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r14d	# _1015, _1017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r8d, %ecx	# _986, _988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %esi	# _1017, _1019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r15,%r10), %r12d	#, _965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _988, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %edi	# _989, _991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1019, _1020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %edx	# _965, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %ebx	# _1020, _939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %eax	# _991, _993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _967, _968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r9d	# _968, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _993, _994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r8d	# _994, _996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r10d	# _970, _972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r8d, %ecx	# _996, _998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _972, _973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r12d	# _973, _975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r10d	# _939, _941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _998, _999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _941, _942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r8d	# _942, _944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _999, _918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %edx	# _975, _977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r8d, %esi	# _944, _946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _977, _978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _946, _947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _947, _949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r10d	# _949, _951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%ebx, 320(%rsp)	# _949, MEM[(uint32_t *)&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _951, _952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r8d	# _952, _954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r10d, 380(%rsp)	# _952, MEM[(uint32_t *)&working_state + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r8d, %esi	# _954, _956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r8d, 360(%rsp)	# _954, MEM[(uint32_t *)&working_state + 40B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _956, tmp1985
	movl	%esi, 340(%rsp)	# tmp1985, MEM[(uint32_t *)&working_state + 20B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	208(%rsp), %esi	# %sfp, _1036
	xorl	%r11d, %esi	# _918, _1036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %esi	#, _920, _921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%esi, %r12d	# _921, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %ecx	# _923, _925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %edi	# _978, _897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _925, _926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _926, _928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %r13d	# _897, _899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %esi	# _928, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r11d, 324(%rsp)	# _928, MEM[(uint32_t *)&working_state + 4B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %esi	#, _930, _931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, 368(%rsp)	# _931, MEM[(uint32_t *)&working_state + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %esi	# _923, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %ebx	# %sfp, _1041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 364(%rsp)	# _933, MEM[(uint32_t *)&working_state + 44B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ecx, %esi	# _926, _935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:131:     memcpy(&cipher.state[4], key, 32);
	vmovdqa	128(%rsp), %ymm6	# %sfp, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %ecx	#, _935, tmp1990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ebx, %r9d	# _1041, _876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%ecx, 344(%rsp)	# tmp1990, MEM[(uint32_t *)&working_state + 24B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %ecx	#, _899, _900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r13d	# %sfp, _1038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _876, _878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:132:     cipher.state[12] = 1;
	movl	$1, 496(%rsp)	#, cipher.state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:131:     memcpy(&cipher.state[4], key, 32);
	vmovdqu8	%ymm6, 464(%rsp)	# MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], MEM <vector(32) unsigned char> [(char * {ref-all})&cipher + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _878, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:131:     memcpy(&cipher.state[4], key, 32);
	vmovdqa	%ymm6, 224(%rsp)	# MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rcx,%r13), %esi	#, _902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:130:     memcpy(&cipher.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	%xmm11, 448(%rsp)	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&cipher]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edx	# _902, _904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %r8d	#, _904, _905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %edi	# _905, _907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %ecx	# _907, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edi, 328(%rsp)	# _907, MEM[(uint32_t *)&working_state + 8B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:135:     memcpy(out, plaintext, ptxt_size);
	movq	104(%rsp), %rdi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %edx	#, _909, _910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%r14), %ecx	#, _881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %esi	# _910, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 372(%rsp)	# _910, MEM[(uint32_t *)&working_state + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %r8d	# _912, _914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ecx, %ebx	# _881, _1041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 352(%rsp)	# _912, MEM[(uint32_t *)&working_state + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %edx	#, _914, tmp1995
	movl	%edx, 348(%rsp)	# tmp1995, MEM[(uint32_t *)&working_state + 28B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %edx	#, _1041, _884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%r9,%rdx), %esi	#, _886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %eax	# _886, _888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, 332(%rsp)	# _886, MEM[(uint32_t *)&working_state + 12B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:135:     memcpy(out, plaintext, ptxt_size);
	movq	96(%rsp), %rbx	# %sfp, ptxt_size
	vmovq	%xmm13, %rsi	# plaintext,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _888, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 376(%rsp)	# _889, MEM[(uint32_t *)&working_state + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %eax	# _881, _891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:133:     memcpy(&cipher.state[13], nonce, 12);
	vmovq	%xmm10, %rcx	# nonce, nonce
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%eax, %edx	# _891, _893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%eax, 356(%rsp)	# _891, MEM[(uint32_t *)&working_state + 36B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %eax	#, _893, tmp2000
	movl	%eax, 336(%rsp)	# tmp2000, MEM[(uint32_t *)&working_state + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:133:     memcpy(&cipher.state[13], nonce, 12);
	movq	(%rcx), %rax	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)nonce_59(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:135:     memcpy(out, plaintext, ptxt_size);
	movq	%rbx, %rdx	# ptxt_size,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:124:         working_state[i] += ctx_key.state[i];
	vpaddd	320(%rsp), %zmm12, %zmm7	# MEM <vector(16) unsigned int> [(unsigned int *)&working_state], _61, vect__3.150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:133:     memcpy(&cipher.state[13], nonce, 12);
	movq	%rax, 500(%rsp)	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
	movl	8(%rcx), %eax	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)nonce_59(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:124:         working_state[i] += ctx_key.state[i];
	vmovdqa32	%zmm7, (%rsp)	# vect__3.150, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:133:     memcpy(&cipher.state[13], nonce, 12);
	movl	%eax, 508(%rsp)	# MEM <char[1:12]> [(void *)nonce_59(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:124:         working_state[i] += ctx_key.state[i];
	vmovdqa32	%zmm7, 320(%rsp)	# vect__3.150, MEM <vector(16) unsigned int> [(unsigned int *)&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:135:     memcpy(out, plaintext, ptxt_size);
	vzeroupper
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:140:     while (remaining_ptxt > 0) {
	testq	%rbx, %rbx	# ptxt_size
	vmovdqa	224(%rsp), %ymm6	# %sfp, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)]
	je	.L14	#,
	vextracti32x4	$1, %ymm6, %xmm17	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], _107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:138:     size_t remaining_ptxt = ptxt_size;
	movq	96(%rsp), %rax	# %sfp, ptxt_size
	vmovdqa32	%xmm6, %xmm18	# tmp2028, _135
	vpextrd	$1, %xmm6, 160(%rsp)	#, tmp2028, %sfp
	valignd	$5, %ymm6, %ymm6, %ymm16	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], _3953
	vpextrd	$2, %xmm6, 164(%rsp)	#, tmp2028, %sfp
	vpextrd	$3, %xmm6, 168(%rsp)	#, tmp2028, %sfp
	movl	476(%rsp), %ebx	# cipher, _4023
	valignd	$6, %ymm6, %ymm6, %ymm15	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], _3954
	movq	%rax, 208(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:137:     uint8_t *encryption_ptr = out; 
	movq	104(%rsp), %rax	# %sfp, out
	valignd	$7, %ymm6, %ymm6, %ymm6	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_55(D)], _3956
	movl	%ebx, 112(%rsp)	# _4023, %sfp
	movl	472(%rsp), %edi	# cipher, _4015
	movl	468(%rsp), %ecx	# cipher, _4007
	movq	%rax, 216(%rsp)	# out, %sfp
	movl	464(%rsp), %eax	# cipher, _3999
	movl	%edi, 116(%rsp)	# _4015, %sfp
	movl	%ecx, 120(%rsp)	# _4007, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	456(%rsp), %edi	# cipher, _1299
	movl	%eax, 124(%rsp)	# _3999, %sfp
	addl	452(%rsp), %ecx	# cipher, _1320
	vmovd	%edi, %xmm3	# _1299, _1299
	addl	448(%rsp), %eax	# cipher, _1341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	movl	$1, 224(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%ecx, %xmm4	# _1320, _1320
	addl	460(%rsp), %ebx	# cipher, _1278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vmovd	500(%rsp), %xmm14	# cipher.state[13], _3978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%eax, %xmm5	# _1341, _1341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vmovd	504(%rsp), %xmm13	# cipher.state[14], _3985
	vmovd	508(%rsp), %xmm12	# cipher.state[15], _3992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%ebx, %xmm2	# _1278, _1278
	vmovd	480(%rsp), %xmm11	# cipher, cipher
	vmovd	484(%rsp), %xmm10	# cipher, cipher
	vmovd	488(%rsp), %xmm9	# cipher, cipher
	vmovd	492(%rsp), %xmm8	# cipher, cipher
	vmovdqa	.LC0(%rip), %xmm7	#, tmp2526
	.p2align 4
	.p2align 3
.L13:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm11, %eax	# cipher, cipher
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%xmm5, %ecx	# _1341, _1343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	120(%rsp), %r8d	# %sfp, _1327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	496(%rsp), %ecx	# cipher, _1343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1343, _1344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rcx,%rax), %r13d	#, _1346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	124(%rsp), %eax	# %sfp, _1348
	movl	116(%rsp), %edi	# %sfp, _1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm5, %ebx	# _1341, _1341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%xmm4, %edx	# _1320, _1322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	112(%rsp), %esi	# %sfp, _1285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	500(%rsp), %edx	# cipher, _1322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %eax	# _1346, _1348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1322, _1323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%xmm2, %r12d	# _1278, _1280
	xorl	508(%rsp), %r12d	# cipher, _1280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1348, _1349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%rax), %r9d	#, _1351
	vmovd	%xmm4, %ebx	# _1320, _1320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _1280, _1281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _1351, _1353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1353, _1354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r13d	# _1354, _1356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %eax	# _1356, _1358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r15d	#, _1358, _1359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm10, %eax	# cipher, cipher
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 180(%rsp)	# _1359, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %eax	# _1323, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%eax, %r8d	# _1325, _1327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1327, _1328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%r8), %r11d	#, _1330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovd	%xmm3, %ebx	# _1299, _1301
	xorl	504(%rsp), %ebx	# cipher, _1301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1330, _1332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1332, _1333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %eax	# _1333, _1335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%eax, 128(%rsp)	# _1335, %sfp
	xorl	%eax, %r8d	# _1335, _1337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ebx, %eax	#, _1301, _1302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm9, %ebx	# cipher, cipher
	leal	(%rax,%rbx), %r15d	#, _1304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm3, %ebx	# _1299, _1299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1337, _1338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _1338, _1257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1304, _1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1306, _1307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%rdi), %r10d	#, _1309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm8, %ebx	# cipher, cipher
	leal	(%r12,%rbx), %r14d	#, _1283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm2, %ebx	# _1278, _1278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %eax	# _1309, _1311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _1283, _1285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1311, _1312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1312, _1314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1285, _1286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1286, _1288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edi	# _1314, _1316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r12d	# _1288, _1290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1316, _1317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r11d	# _1317, _1236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _1290, _1291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r12d, %r14d	# _1291, _1293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r12d	# _1257, _1259
	xorl	%r11d, %ecx	# _1236, _1238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r12d, %r12d	#, _1259, _1260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r12d, %r15d	# _1260, _1262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %esi	# _1293, _1295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1238, _1239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _1262, _1264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1295, _1296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1264, _1265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _1265, _1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r12d	# _1267, _1269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r12d, %r12d	#, _1269, _1270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 184(%rsp)	# _1270, %sfp
	addl	%r15d, %r12d	# _1262, _1272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r15d	# %sfp, _1359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _1272, _1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r14d	# _1239, _1241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _1296, _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %edi	# _1241, _1243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r15d, %ebx	# _1359, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _1215, _1217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1274, _1275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1243, _1244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r11d	# _1244, _1246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %eax	# _1194, _1196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1217, _1218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _1246, _1248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1196, _1197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r13d	# _1218, _1220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _1275, _1488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1248, _1249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r14d	# _1249, _1251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %esi	# _1220, _1222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1251, %sfp
	xorl	%r14d, %edi	# _1251, _1253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1222, _1223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	128(%rsp), %r14d	# %sfp, _1335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _1223, _1225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1253, _1254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _1197, _1199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _1225, _1227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r15d	# _1199, _1359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1227, _1228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r13d	# _1228, _1230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1488, _1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r15d, %r15d	#, _1201, _1202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r15d, %ebx	# _1202, _1204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %esi	# _1230, _1232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1490, _1491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %eax	# _1204, _1206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1232, _1233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1206, _1207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _1207, _1209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r15d	# _1209, _1211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r15d, %r15d	#, _1211, _1212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r15d, %r9d	# _1212, _1509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _1509, _1511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1511, _1512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r13d	# _1512, _1514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r15d	# _1514, _1516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r15d, %r15d	#, _1516, _1517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r15d, %r9d	# _1517, _1519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _1519, _1521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1521, _1522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r13d	# _1522, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r15d	# _1524, _1526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r14d	# _1491, _1493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r10d	# _1254, _1467
	addl	%esi, %ebx	# _1233, _1446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r8d	# _1493, _1495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %eax	# _1467, _1469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _1524, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r15d, %r13d	#, _1526, _1527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1495, _1496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _1496, _1498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1498, _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1500, _1501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r14,%rdx), %r15d	#, _1503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %r14d	#, _1469, _1470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _1470, _1472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %edi	# _1472, _1474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _1503, %sfp
	xorl	%r15d, %r8d	# _1503, _1505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _1251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %eax	#, _1474, _1475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %edi	# %sfp, _1270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _1475, _1477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1505, _1506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _1477, _1479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _1506, _1425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edi	# _1446, _1270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1479, _1480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _1480, _1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _1448, _1449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r15d	# _1449, _1451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _1482, _1484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1451, _1453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1484, _1485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _1485, _1404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1453, _1454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1454, _1456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _1404, _1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edi	# _1456, _1458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1406, _1407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _1458, _1459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r15d	# _1459, _1461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edi	# _1425, _1427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _1427, _1428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r12d	# _1428, _1430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1461, _1463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _1407, _1409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _1430, _1432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1463, _1464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1432, _1433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _1433, _1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edi	# _1435, _1437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _1437, _1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r12d	# _1438, _1440
	movl	%edi, 184(%rsp)	# _1438, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _1440, _1442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %eax	# _1409, _1411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _1464, _1383
	addl	%r13d, %ebx	# _1527, _1362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1411, _1412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _1412, _1414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _1383, _1385
	xorl	%ebx, %r14d	# _1362, _1364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _1414, _1416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1385, _1386
	rorx	$16, %r14d, %r14d	#, _1364, _1365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1442, _1443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1416, _1417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%rcx), %edi	#, _1419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	180(%rsp), %r15d	# %sfp, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _1443, _1656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edi, 192(%rsp)	# _1419, %sfp
	xorl	%edi, %eax	# _1419, _1421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdx,%r15), %edi	#, _1388
	movl	128(%rsp), %r15d	# %sfp, _1503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1421, _1422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _1388, _1390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1365, _1367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1390, _1391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _1391, _1393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1367, _1369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _1393, _1395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1369, _1370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _1370, _1372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1395, _1396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _1396, _1398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _1372, _1374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _1398, _1400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1656, _1658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1374, _1375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1375, _1377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1658, _1659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1400, _1401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1377, _1379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1659, _1661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1379, _1380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1380, _1677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _1661, _1663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _1677, _1679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1663, _1664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _1664, _1666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1679, _1680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _1680, _1682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _1682, _1684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1684, _1685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _1685, _1687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _1687, _1689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1689, _1690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _1690, _1692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _1692, _1694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1666, _1668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _1422, _1635
	addl	%esi, %ebx	# _1401, _1614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1694, _1695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1668, _1669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1669, _1671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _1635, _1637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _1695, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r8d	# _1671, _1673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1637, _1638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _1671, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _1638, _1640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1673, _1674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _1419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _1614, _1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _1640, _1642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _1674, _1593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1616, _1617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _1617, _1619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1642, _1643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _1643, _1645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1619, _1621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _1645, _1647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1621, _1622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1622, _1624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1647, _1648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _1648, _1650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _1624, _1626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _1650, _1652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1626, _1627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _1627, _1629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _1593, _1595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1652, _1653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1595, _1596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _1653, _1572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _1596, _1598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1629, _1631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _1598, _1600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _1572, _1574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1631, _1632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1600, _1601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1574, _1575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _1601, _1603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _1575, _1577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _1603, _1605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %eax	# _1577, _1579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1605, _1606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1579, _1580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _1606, _1608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _1580, _1582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _1608, _1610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _1606, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _1582, _1584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r13d	# %sfp, _1695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1584, _1585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _1585, _1587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _1632, _1551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1610, _1611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _1695, _1530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _1587, _1589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _1551, _1553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _1611, _1824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 192(%rsp)	# _1587, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _1530, _1532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1553, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _1554, _1556
	movl	128(%rsp), %r15d	# %sfp, _1671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1532, _1533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _1556, _1558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1589, _1590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1558, _1559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _1559, _1561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1533, _1535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _1561, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1535, _1695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1563, _1564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _1564, _1566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1824, _1826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1537, _1538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _1538, _1540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _1566, _1568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1826, _1827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _1540, _1542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1568, _1569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1542, _1543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1543, _1545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1545, _1547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1827, _1829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1547, _1548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1548, _1845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _1829, _1831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _1845, _1847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1831, _1832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _1832, _1834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1847, _1848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _1848, _1850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _1850, _1852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1852, _1853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _1853, _1855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _1855, _1857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1857, _1858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _1858, _1860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _1860, _1862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1834, _1836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _1590, _1803
	addl	%esi, %ebx	# _1569, _1782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1836, _1837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1837, _1839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1862, _1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _1803, _1805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _1839, %sfp
	xorl	%r15d, %r8d	# _1839, _1841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1805, _1806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _1806, _1808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _1863, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _1808, _1810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1841, _1842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _1606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _1587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1810, _1811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _1811, _1813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _1842, _1761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _1782, _1606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _1813, _1815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1784, _1785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _1785, _1787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1815, _1816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _1816, _1818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1787, _1789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _1818, _1820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1789, _1790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1790, _1792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1820, _1821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _1821, _1740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _1792, _1794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _1740, _1742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1794, _1795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _1795, _1797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _1761, _1763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1742, _1743
	rorx	$16, %r13d, %r13d	#, _1763, _1764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _1764, _1766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1797, _1799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _1743, _1745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _1766, _1768
	xorl	%r15d, %eax	# _1745, _1747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1799, _1800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1768, _1769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _1769, _1771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1747, _1748
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _1748, _1750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _1771, _1773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1773, _1774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _1774, _1776
	movl	%r13d, 184(%rsp)	# _1774, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r13d	# %sfp, _1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _1776, _1778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _1750, _1752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _1800, _1719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1752, _1753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _1753, _1755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _1863, _1698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _1719, _1721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _1755, _1757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _1698, _1700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1721, _1722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _1722, _1724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1700, _1701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _1724, _1726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1778, _1779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _1779, _1992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 192(%rsp)	# _1755, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1726, _1727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _1727, _1729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	128(%rsp), %r15d	# %sfp, _1839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _1729, _1731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1757, _1758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1701, _1703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1731, _1732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _1732, _1734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1992, _1994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1703, _1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _1734, _1736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1994, _1995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1705, _1706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _1706, _1708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1736, _1737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _1708, _1710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1710, _1711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1711, _1713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1713, _1715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1995, _1997
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1715, _1716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1716, _2013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _1997, _1999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _2013, _2015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1999, _2000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _2000, _2002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2015, _2016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _2016, _2018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _2018, _2020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2020, _2021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _2021, _2023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _2023, _2025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2025, _2026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _2026, _2028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _2028, _2030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2002, _2004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _1758, _1971
	addl	%esi, %ebx	# _1737, _1950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2030, _2031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2004, _2005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2005, _2007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _1971, _1973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _2031, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _1774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r8d	# _2007, _2009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1973, _1974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _2007, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _1974, _1976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2009, _2010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _1755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _1950, _1774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _1976, _1978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _2010, _1929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1952, _1953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _1953, _1955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1978, _1979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _1979, _1981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1955, _1957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _1981, _1983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1957, _1958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1958, _1960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1983, _1984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _1984, _1986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _1960, _1962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _1986, _1988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1962, _1963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _1963, _1965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _1929, _1931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1988, _1989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1931, _1932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _1989, _1908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _1932, _1934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1965, _1967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _1934, _1936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _1908, _1910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1967, _1968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _1936, _1937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _1910, _1911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _1937, _1939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _1911, _1913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _1939, _1941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %eax	# _1913, _1915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1941, _1942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _1915, _1916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _1942, _1944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _1916, _1918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _1942, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _1944, _1946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r13d	# %sfp, _2031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _1918, _1920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _1920, _1921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _1921, _1923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _1968, _1887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _1946, _1947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _2031, _1866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _1923, _1925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _1887, _1889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _1947, _2160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 192(%rsp)	# _1923, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _1866, _1868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1889, _1890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _1890, _1892
	movl	128(%rsp), %r15d	# %sfp, _2007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1868, _1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _1892, _1894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _1925, _1926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1894, _1895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _1895, _1897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1869, _1871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _1897, _1899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1871, _2031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1899, _1900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _1900, _1902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2160, _2162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1873, _1874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _1874, _1876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _1902, _1904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2162, _2163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _1876, _1878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1904, _1905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1878, _1879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1879, _1881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1881, _1883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2163, _2165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1883, _1884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1884, _2181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _2165, _2167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _2181, _2183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2167, _2168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _2168, _2170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2183, _2184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _2184, _2186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _2186, _2188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2188, _2189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _2189, _2191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _2191, _2193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2193, _2194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _2194, _2196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _2196, _2198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2170, _2172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _1926, _2139
	addl	%esi, %ebx	# _1905, _2118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2198, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2172, _2173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2173, _2175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _2139, _2141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _2199, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _1942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r8d	# _2175, _2177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2141, _2142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _2175, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _2142, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2177, _2178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _1923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _2118, _1942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _2144, _2146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _2178, _2097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2120, _2121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _2121, _2123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2146, _2147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _2147, _2149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2123, _2125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _2149, _2151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2125, _2126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2126, _2128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2151, _2152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _2152, _2154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _2128, _2130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _2154, _2156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2130, _2131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _2131, _2133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _2097, _2099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2156, _2157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2099, _2100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _2157, _2076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _2100, _2102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2133, _2135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _2102, _2104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _2076, _2078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2135, _2136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2104, _2105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2078, _2079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _2105, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _2079, _2081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _2107, _2109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %eax	# _2081, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2109, _2110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2083, _2084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _2110, _2112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _2084, _2086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _2110, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _2112, _2114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r13d	# %sfp, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _2086, _2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2088, _2089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _2089, _2091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _2136, _2055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2114, _2115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _2199, _2034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _2091, _2093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _2055, _2057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _2115, _2328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 192(%rsp)	# _2091, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _2034, _2036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2057, _2058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _2058, _2060
	movl	128(%rsp), %r15d	# %sfp, _2175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2036, _2037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _2060, _2062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2093, _2094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2062, _2063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _2063, _2065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2037, _2039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _2065, _2067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _2039, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2067, _2068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _2068, _2070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2328, _2330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2041, _2042
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _2042, _2044
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _2070, _2072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2330, _2331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _2044, _2046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2072, _2073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2046, _2047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2047, _2049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _2049, _2051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2331, _2333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2051, _2052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _2052, _2349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _2333, _2335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _2349, _2351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2335, _2336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _2336, _2338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2351, _2352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _2352, _2354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _2354, _2356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2356, _2357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _2357, _2359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _2359, _2361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2361, _2362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _2362, _2364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _2364, _2366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2338, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _2094, _2307
	addl	%esi, %ebx	# _2073, _2286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2366, _2367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2340, _2341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2341, _2343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _2307, _2309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _2367, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _2110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r8d	# _2343, _2345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2309, _2310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _2343, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _2310, _2312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2345, _2346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _2091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _2286, _2110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _2312, _2314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _2346, _2265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2288, _2289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _2289, _2291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2314, _2315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _2315, _2317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2291, _2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _2317, _2319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2293, _2294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2294, _2296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2319, _2320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _2320, _2322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _2296, _2298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _2322, _2324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2298, _2299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _2299, _2301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _2265, _2267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2324, _2325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2267, _2268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _2325, _2244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _2268, _2270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2301, _2303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _2270, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _2244, _2246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2303, _2304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2272, _2273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2246, _2247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _2273, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _2247, _2249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _2275, _2277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %eax	# _2249, _2251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2277, _2278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2251, _2252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _2278, _2280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _2252, _2254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r8d	# _2280, _2282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _2278, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _2254, _2256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r13d	# %sfp, _2367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2256, _2257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _2257, _2259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _2304, _2223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2282, _2283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %ebx	# _2367, _2202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _2259, _2261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _2223, _2225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _2283, _2496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 192(%rsp)	# _2259, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _2202, _2204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2225, _2226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _2226, _2228
	movl	128(%rsp), %r15d	# %sfp, _2343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2204, _2205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _2228, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2261, _2262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2230, _2231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _2231, _2233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2205, _2207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _2233, _2235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _2207, _2367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2235, _2236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _2236, _2238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2496, _2498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2209, _2210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %ebx	# _2210, _2212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _2238, _2240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2498, _2499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r14d	# _2212, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2240, _2241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2214, _2215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2215, _2217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _2217, _2219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2499, _2501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2219, _2220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _2220, _2517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _2501, _2503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _2517, _2519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2503, _2504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r11d	# _2504, _2506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2519, _2520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _2520, _2522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r13d	# _2522, _2524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _2524, _2525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _2525, _2527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _2527, _2529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2529, _2530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _2530, _2532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r13d	# _2532, _2534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2506, _2508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _2262, _2475
	addl	%esi, %ebx	# _2241, _2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2508, _2509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2509, _2511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _2534, _2535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _2475, _2477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 128(%rsp)	# _2511, %sfp
	xorl	%r15d, %r8d	# _2511, _2513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2477, _2478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r12d	# _2478, _2480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 180(%rsp)	# _2535, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %eax	# _2480, _2482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2513, _2514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _2278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	192(%rsp), %r15d	# %sfp, _2259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2482, _2483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _2483, _2485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r9d	# _2514, _2433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _2454, _2278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %r14d	# _2485, _2487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2456, _2457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _2457, _2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2487, _2488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r12d	# _2488, _2490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2459, _2461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %eax	# _2490, _2492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2461, _2462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2462, _2464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2492, _2493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _2493, _2412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _2464, _2466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %ecx	# _2412, _2414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2466, _2467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _2467, _2469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _2433, _2435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2414, _2415
	rorx	$16, %r13d, %r13d	#, _2435, _2436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r12d	# _2436, _2438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2469, _2471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _2415, _2417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r8d	# _2438, _2440
	xorl	%r15d, %eax	# _2417, _2419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2471, _2472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2440, _2441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r9d	# _2441, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _2419, _2420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _2420, _2422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _2443, _2445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2445, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r12d	# _2446, _2448
	movl	%r13d, 192(%rsp)	# _2446, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	128(%rsp), %r13d	# %sfp, _2511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 184(%rsp)	# _2448, %sfp
	xorl	%r12d, %r8d	# _2448, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %ecx	# _2422, _2424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	180(%rsp), %r12d	# %sfp, _2535
	addl	%esi, %r10d	# _2472, _2391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2424, _2425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r15d	# _2425, _2427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2450, _2451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r12d, %ebx	# _2535, _2370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _2391, _2393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r11d	# _2451, _2664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %eax	# _2427, _2429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r14d	# _2370, _2372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2393, _2394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _2394, _2396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _2429, _2430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2372, _2373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r13d	# _2373, _2375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _2396, _2398
	xorl	%r13d, %r12d	# _2375, _2535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2398, _2399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _2399, _2401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %r12d	#, _2377, _2378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r12d, %ebx	# _2378, _2380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _2401, _2403
	xorl	%ebx, %r14d	# _2380, _2382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2403, _2404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _2404, _2406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2664, _2666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2382, _2383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r13d	# _2383, _2385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _2406, _2408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2666, _2667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r12d	# _2385, _2387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r13d	# _2667, _2669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2408, _2409
	rorx	$25, %r12d, %r12d	#, _2387, _2388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r12d, %r9d	# _2388, _2685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r8d	# _2669, _2671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %ecx	# _2685, _2687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2687, _2688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _2688, _2690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r12d	# _2690, _2692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r12d, %r12d	#, _2692, _2693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r12d, %r9d	# _2693, _2695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %ecx	# _2695, _2697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2697, _2698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %edi	# _2698, _2700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r12d	# _2700, _2702
	movl	%edi, 176(%rsp)	# _2700, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r12d, %edi	#, _2702, _2703
	movl	%edi, 172(%rsp)	# _2703, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %edi	#, _2671, _2672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r11d	# _2672, _2674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2674, _2676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r12d	# %sfp, _2448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _2430, _2643
	addl	%esi, %ebx	# _2409, _2622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %r14d	# _2643, _2645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2676, _2677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	0(%r13,%rdx), %r8d	#, _2679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r8d, 180(%rsp)	# _2679, %sfp
	xorl	%r8d, %edi	# _2679, _2681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r13d	#, _2645, _2646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r12,%r13), %r8d	#, _2648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r8d, %eax	# _2648, _2650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2681, _2682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %r14d	#, _2650, _2651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%r10,%r14), %r12d	#, _2653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r10d	# %sfp, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r13d	# _2653, _2655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r10d	# _2622, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2655, _2656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r8d	# _2656, _2658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _2624, _2625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r15d	# _2625, _2627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r8d, %r14d	# _2658, _2660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2627, _2629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2660, _2661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2629, _2630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%rsi), %eax	#, _2632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rdi,%r9), %ebx	#, _2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %r10d	# _2632, _2634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _2634, _2635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r15d	# _2635, _2637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r10d	# _2601, _2603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _2603, _2604
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r10,%r8), %r9d	#, _2606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2637, _2639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %edi	# _2606, _2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2639, _2640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %r8d	#, _2608, _2609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %ebx	# _2609, _2611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r10d	# _2611, _2613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _2613, _2614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %r9d	# _2614, _2616
	movl	%r10d, 184(%rsp)	# _2614, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r14,%r11), %r10d	#, _2580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _2580, _2582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r9d, 128(%rsp)	# _2616, %sfp
	xorl	%r9d, %r8d	# _2616, _2618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rsi,%r12), %r9d	#, _2559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2582, _2583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r15d	# _2583, _2585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _2559, _2561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2618, _2619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2585, _2587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2561, _2562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %edi	#, _2587, _2588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r10d	# _2588, _2590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	172(%rsp), %r14d	# %sfp, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _2590, _2592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2592, _2593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%rcx), %r11d	#, _2595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	180(%rsp), %r15d	# %sfp, _2679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r11d, 192(%rsp)	# _2595, %sfp
	xorl	%r11d, %edi	# _2595, _2597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	176(%rsp), %r11d	# %sfp, _2700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2597, _2598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdx,%r11), %r12d	#, _2564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r14), %r11d	#, _2538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %esi	# _2564, _2566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2566, _2567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r9d	# _2567, _2569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _2569, _2571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2571, _2572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r12d	# _2572, _2574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %esi	# _2574, _2576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r13d	# _2538, _2540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %r10d	# _2619, _2832
	addl	%edi, %r9d	# _2598, _2811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %eax	#, _2540, _2541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2541, _2543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _2832, _2834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2576, _2577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2543, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2834, _2835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2545, _2546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2546, _2548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %eax	# _2548, _2550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r11d	# _2577, _2790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2550, _2551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%rax), %r13d	#, _2553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2811, _2813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2553, _2555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r13d	# _2835, _2837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2813, _2814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2555, _2556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %ebx	# _2556, _2853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r8d	# _2837, _2839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %ecx	# _2853, _2855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2839, _2840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %r10d	# _2840, _2842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2855, _2856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r12d	# _2856, _2858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _2842, _2844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %r14d	# _2858, _2860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2844, _2845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2860, _2861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %ebx	# _2861, _2863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %ecx	# _2863, _2865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2865, _2866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r12d	# _2866, _2868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %r14d	# _2868, _2870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r15d	#, _2870, _2871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	128(%rsp), %r14d	# %sfp, _2616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 176(%rsp)	# _2871, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	0(%r13,%rdx), %r15d	#, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 180(%rsp)	# _2847, %sfp
	xorl	%r15d, %r8d	# _2847, _2849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	184(%rsp), %r13d	# %sfp, _2614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r14,%rax), %r15d	#, _2816
	movl	192(%rsp), %r14d	# %sfp, _2595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2849, _2850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2816, _2818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r13d	# _2790, _2614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2818, _2819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2819, _2821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2792, _2793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r14d	# _2793, _2795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2821, _2823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2823, _2824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2824, _2826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edi	# _2826, _2828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %esi	# _2795, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r8d, %ebx	# _2850, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2797, _2798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r11d	# _2798, _2800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2828, _2829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r10d	# _2829, _2748
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r13d	# _2800, _2802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _2748, _2750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2802, _2803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r14d	# _2803, _2805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r13d	# _2769, _2771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _2750, _2751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %esi	# _2805, _2807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _2771, _2772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _2772, _2774
	addl	%ecx, %r14d	# _2751, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2807, _2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r9d	# _2808, _2727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r8d	# _2774, _2776
	xorl	%r14d, %edi	# _2753, _2755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _2727, _2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r8d, %r8d	#, _2776, _2777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r8d, %ebx	# _2777, _2779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2755, _2756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2729, _2730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r12d	# _2730, _2732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r13d	# _2779, _2781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%ebx, %xmm1	# _2779, _2779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r12d, %esi	# _2732, _2734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r10d	# _2756, _2758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _2781, _2782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _2782, _2784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2734, _2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%r9,%rsi), %ebx	#, _2737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _2758, _2760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	180(%rsp), %r9d	# %sfp, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2737, _2739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%ebx, %xmm0	# _2737, _2737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _2760, _2761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %ebx	# %sfp, _2871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r14d	# _2761, _2763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2739, _2740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r12d	# _2740, _2742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vpinsrd	$1, %r10d, %xmm1, %xmm1	# _2758, _2779, tmp2362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ebx, %r11d	# _2871, _2706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %eax	# _2706, _2708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:17:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2708, _2709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r9d	# _2709, _2711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %ebx	# _2711, _2871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:18:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %ebx	#, _2713, _2714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ebx, %r11d	# _2714, _2716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %eax	# _2716, _2718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vpinsrd	$1, %r11d, %xmm0, %xmm0	# _2716, _2737, tmp2361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:19:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2718, _2719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r9d	# _2719, _2721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vpunpcklqdq	%xmm0, %xmm1, %xmm0	# tmp2361, tmp2362, _6105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %ebx	# _2721, _2723
	xorl	%r12d, %esi	# _2742, _2744
	xorl	%r15d, %r8d	# _2784, _2786
	xorl	%r14d, %edi	# _2763, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ebx, %r10d	#, _2723, _2724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	vmovd	%xmm18, %ebx	# _135, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r8d, %r8d	#, _2786, _2787
	rorx	$25, %edi, %edi	#, _2765, _2766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	addl	%ebx, %r10d	# _135, tmp2367
	vmovd	%xmm17, %ebx	# _107, _107
	addl	164(%rsp), %edi	# %sfp, tmp2373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:20:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2744, _2745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	addl	%ebx, %r12d	# _107, tmp2377
	vmovd	%xmm16, %ebx	# _3953, _3953
	addl	160(%rsp), %r8d	# %sfp, tmp2370
	addl	168(%rsp), %esi	# %sfp, tmp2376
	addl	%ebx, %r9d	# _3953, tmp2378
	vmovd	%xmm15, %ebx	# _3954, _3954
	vpaddd	%xmm7, %xmm0, %xmm0	# tmp2526, _6105, vect__187.158_6106
	movl	%r10d, 336(%rsp)	# tmp2367, working_state[4]
	addl	%ebx, %r15d	# _3954, tmp2379
	vmovd	%xmm6, %ebx	# _3956, _3956
	vmovdqa	%xmm0, 320(%rsp)	# vect__187.158_6106, MEM <vector(4) unsigned int> [(unsigned int *)&working_state]
	addl	%ebx, %r14d	# _3956, tmp2380
	vmovd	%xmm14, %ebx	# _3978, _3978
	movl	%r8d, 340(%rsp)	# tmp2370, working_state[5]
	addl	%ebx, %edx	# _3978, tmp2382
	vmovd	%xmm13, %ebx	# _3985, _3985
	movl	%edi, 344(%rsp)	# tmp2373, working_state[6]
	addl	%ebx, %eax	# _3985, tmp2383
	movl	%esi, 348(%rsp)	# tmp2376, working_state[7]
	movl	%r12d, 352(%rsp)	# tmp2377, working_state[8]
	addl	224(%rsp), %ecx	# %sfp, tmp2381
	movl	%eax, 376(%rsp)	# tmp2383, working_state[14]
	vmovd	%xmm12, %eax	# _3992, _3992
	addl	%r13d, %eax	# _2782, tmp2384
	movl	%edx, 372(%rsp)	# tmp2382, working_state[13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:147:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movl	$64, %edx	#, tmp2537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	movl	%eax, 380(%rsp)	# tmp2384, working_state[15]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:147:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movq	208(%rsp), %rax	# %sfp, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	movl	%r9d, 356(%rsp)	# tmp2378, working_state[9]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:147:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmpq	%rdx, %rax	# tmp2537, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	movl	%r15d, 360(%rsp)	# tmp2379, working_state[10]
	movl	%r14d, 364(%rsp)	# tmp2380, working_state[11]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:147:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmovbe	%rax, %rdx	# remaining_ptxt,, chunk_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:144:             working_state[i] += cipher.state[i];
	movl	%ecx, 368(%rsp)	# tmp2381, working_state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:146:         memcpy(keystream, working_state, 64);
	vmovdqa64	320(%rsp), %zmm0	# MEM <vector(64) unsigned char> [(char * {ref-all})&working_state], _115
	leaq	-1(%rdx), %rax	#, _3962
	vmovdqa64	%zmm0, 384(%rsp)	# _115, MEM <vector(64) unsigned char> [(char * {ref-all})&keystream]
	cmpq	$64, %rdx	#, chunk_size
	jne	.L8	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:149:             encryption_ptr[i] ^= keystream[i];
	movq	216(%rsp), %rax	# %sfp, encryption_ptr
	vpxorq	(%rax), %zmm0, %zmm0	# MEM <vector(64) unsigned char> [(uint8_t *)encryption_ptr_2988], _115, vect__10.128_4022
	vmovdqu8	%zmm0, (%rax)	# vect__10.128_4022, MEM <vector(64) unsigned char> [(uint8_t *)encryption_ptr_2988]
.L9:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:153:         cipher.state[12]++;
	addl	$1, 224(%rsp)	#, %sfp
	movl	224(%rsp), %eax	# %sfp, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:151:         encryption_ptr   += chunk_size;
	addq	%rdx, 216(%rsp)	# chunk_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:140:     while (remaining_ptxt > 0) {
	subq	%rdx, 208(%rsp)	# chunk_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:153:         cipher.state[12]++;
	movl	%eax, 496(%rsp)	# _12, cipher.state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:140:     while (remaining_ptxt > 0) {
	jne	.L13	#,
.L14:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:157:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	movq	80(%rsp), %r13	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:158:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	movq	96(%rsp), %r15	# %sfp, ptxt_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:160:     uint8_t *mac_data = calloc(1, mac_data_len);
	movl	$1, %edi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:157:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	leaq	15(%r13), %r12	#, _13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:158:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	leaq	15(%r15), %rbx	#, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:157:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	andq	$-16, %r12	#, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:158:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	andq	$-16, %rbx	#, ptxt_padded_len_75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:159:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	addq	%r12, %rbx	# aad_padded_len, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:159:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	leaq	16(%rbx), %rsi	#, mac_data_len_76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:160:     uint8_t *mac_data = calloc(1, mac_data_len);
	vzeroupper
	call	calloc@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:163:     memcpy(mac_data, aad, aad_len);
	movq	88(%rsp), %rsi	# %sfp,
	movq	%r13, %rdx	# aad_len,
	movq	%rax, %rdi	# mac_data,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:160:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %r14	#, mac_data
	movq	%rax, 184(%rsp)	# mac_data, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:163:     memcpy(mac_data, aad, aad_len);
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:164:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	104(%rsp), %rsi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:164:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	leaq	(%r14,%r12), %rdi	#, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:164:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	%r15, %rdx	# ptxt_size,
	call	memcpy@PLT	#
	vmovdqa64	(%rsp), %zmm7	# %sfp, tmp2683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:165:     memcpy(&mac_data[aad_padded_len + ptxt_padded_len], &aad_len, 8);
	movq	%r13, (%r14,%rbx)	# aad_len, MEM <unsigned long> [(char * {ref-all})_17]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:166:     memcpy(&mac_data[aad_padded_len + ptxt_padded_len + 8], &ptxt_size, 8);
	movq	%r15, 8(%r14,%rbx)	# ptxt_size, MEM <unsigned long> [(char * {ref-all})_19]
	vextracti32x4	$1, %zmm7, %xmm14	#, tmp2683, prephitmp_136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:177:     while (mac_data_len >= 16) {
	cmpq	$-17, %rbx	#, _15
	ja	.L7	#,
	vmovq	%xmm7, %rsi	# _96, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	xorl	%r9d, %r9d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	xorl	%ecx, %ecx	# poly_ctx$accumulator$5
	xorl	%r14d, %r14d	# poly_ctx$accumulator$1
	vpextrq	$1, %xmm7, %rdi	# _96, _96
	movq	184(%rsp), %r13	# %sfp, mac_data
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:171:     poly_ctx.r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413247, %rax	#, tmp2391
	movabsq	$1152921487695413244, %rdx	#,
	andq	%rdi, %rdx	# _96, _20
	andq	%rsi, %rax	# _96, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	vpxor	%xmm6, %xmm6, %xmm6	# poly_ctx$accumulator$6
	xorl	%r15d, %r15d	# poly_ctx$accumulator$1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%rax, %r10	# _20, _2894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:70:     unsigned __int128 r2 = (poly_ctx->r >> 100);
	movq	%rdx, %r12	# _20, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	vpxor	%xmm4, %xmm4, %xmm4	# poly_ctx$accumulator$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%rdx, %r11	# _20, _2894
	shrdq	$50, %rdx, %r10	#, _2894, _2894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:70:     unsigned __int128 r2 = (poly_ctx->r >> 100);
	shrq	$36, %r12	#, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	vpxor	%xmm8, %xmm8, %xmm8	# poly_ctx$accumulator$3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	andq	%rdx, %rdi	#, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	shrq	$50, %r11	#, _2894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	movabsq	$1125882995408895, %rax	#, tmp2394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movabsq	$1125899906842623, %r8	#, tmp2393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	andq	%rax, %rsi	# tmp2394, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r13, 216(%rsp)	# mac_data, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	andq	%r8, %r10	# tmp2393, _2894
	andq	%r9, %r11	#, _2894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	movq	%rsi, 224(%rsp)	# _96, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	xorl	%esi, %esi	# poly_ctx$accumulator$2
	leaq	16(%r13,%rbx), %rax	#, _6101
	xorl	%ebx, %ebx	# poly_ctx$accumulator$5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r12, 208(%rsp)	# r2, %sfp
	vmovq	%rsi, %xmm7	# poly_ctx$accumulator$2, poly_ctx$accumulator$2
	vmovq	%rax, %xmm1	# _6101, _6101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:68:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	movq	%rdi, 232(%rsp)	# _96, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	xorl	%edi, %edi	# poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%r10, 192(%rsp)	# _2894, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rdi, %xmm7, %xmm7	#, poly_ctx$accumulator$2, poly_ctx$accumulator$2, poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	xorl	%r10d, %r10d	# poly_ctx$accumulator$0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:69:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%r11, 200(%rsp)	# _2894, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:174:         poly_ctx.accumulator[i] = 0;
	xorl	%r11d, %r11d	# poly_ctx$accumulator$0
	.p2align 4
	.p2align 3
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:51:     memcpy(&n, ptr, sizeof(n));
	movq	216(%rsp), %rax	# %sfp, mac_data
	movq	8(%rax), %rdx	# MEM <uint128_t> [(char * {ref-all})mac_data_2992], _2872
	movq	(%rax), %rax	# MEM <uint128_t> [(char * {ref-all})mac_data_2992], _2872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:53:     unsigned __int128 m0 = n & MASK50;
	movq	%rax, %r12	# _2872, m0_2873
	movq	%rdx, %r13	# _2872, m0_2873
	andq	%r8, %r12	# tmp2393, m0_2873
	andq	%r9, %r13	#, m0_2873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:59:     poly_ctx->accumulator[0] += m0;
	addq	%r12, %r10	# m0_2873, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r12	# _2872, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:55:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_2876, m2_2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:59:     poly_ctx->accumulator[0] += m0;
	adcq	%r13, %r11	# m0_2873, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r12	#, _2874, _2874
	movq	%rdx, %r13	# _2872, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r8, %r12	# tmp2393, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r13	#, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r9, %r13	#, _2874
	vmovq	%r12, %xmm0	# _2874, m1_2875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r12	# _2879, _1120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:54:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, _2874, m1_2875, m1_2875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r12	#, _1120, _1120
	movq	%r11, %r13	# _2879, _1120
	shrq	$50, %r13	#, _1120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rsi	# _1120, _1120
	vmovq	%xmm0, %r12	# m1_2875, m1_2875
	addq	%rsi, %r12	# _1120, m1_2875
	movq	%r13, %rdi	# _1120, _1120
	vpextrq	$1, %xmm0, %r13	# m1_2875, m1_2875
	adcq	%rdi, %r13	# _1120, m1_2875
	addq	%r12, %r14	# _4018, _1119
	vmovq	%xmm7, %rsi	# poly_ctx$accumulator$2, poly_ctx$accumulator$2
	adcq	%r13, %r15	# _4018, _1119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:55:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r10	# tmp2393, _1116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:55:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %r12	# _1119, _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	$268435456, %rax	#, _4014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %r13	# _1119, _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	$0, %rdx	#, _4014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r12	#, _1109, _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm7, %rdi	# poly_ctx$accumulator$2, poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _1109, _4016
	vmovq	%xmm8, %r12	# poly_ctx$accumulator$3, poly_ctx$accumulator$3
	adcq	%r13, %rdx	# _1109, _4016
	addq	%rax, %rsi	# _4016, poly_ctx$accumulator$2
	vpextrq	$1, %xmm8, %r13	# poly_ctx$accumulator$3, poly_ctx$accumulator$3
	adcq	%rdx, %rdi	# _4016, poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _1108, _1098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r14	# tmp2393, _1105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _1098, _1098
	movq	%rdi, %rdx	# _1108, _1098
	shrq	$50, %rdx	#, _1098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# _1098, poly_ctx$accumulator$3
	adcq	%rdx, %r13	# _1098, poly_ctx$accumulator$3
	vmovq	%r12, %xmm8	# poly_ctx$accumulator$3, _1097
	vmovq	%xmm4, %r12	# poly_ctx$accumulator$4, poly_ctx$accumulator$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp2393, _1094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm8, %xmm8	#, poly_ctx$accumulator$3, _1097, _1097
	vpextrq	$1, %xmm4, %r13	# poly_ctx$accumulator$4, poly_ctx$accumulator$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _1097, _1087
	vmovq	%xmm8, %rax	# _1097, _1087
	shrdq	$50, %rdx, %rax	#, _1087, _1087
	shrq	$50, %rdx	#, _1087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# poly_ctx$accumulator$4, _1086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm8, %r12	# _1097, _1097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %rdx	# poly_ctx$accumulator$4, _1086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r12	# tmp2393, _1097
	vpextrq	$1, %xmm8, %r13	# _1097, _1097
	andq	%r9, %r13	#, _1097
	vmovq	%r12, %xmm8	# _1097, _1083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _1086, _1076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm8, %xmm8	#, _1097, _1083, _1083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _1076, _1076
	movq	%rdx, %r13	# _1086, _1076
	shrq	$50, %r13	#, _1076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rcx	# _1076, _1075
	adcq	%r13, %rbx	# _1076, _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2393, _1086
	andq	%r9, %rdx	#, _1086
	vmovq	%rax, %xmm3	# _1086, _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rax	# _1075, _1065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _1086, _1072, _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rax	#, _1065, _1065
	movq	%rbx, %rdx	# _1075, _1065
	shrq	$50, %rdx	#, _1065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _1065, _1065
	vmovq	%xmm6, %rax	# poly_ctx$accumulator$6, poly_ctx$accumulator$6
	addq	%r12, %rax	# _1065, poly_ctx$accumulator$6
	movq	%rdx, %r13	# _1065, _1065
	vpextrq	$1, %xmm6, %rdx	# poly_ctx$accumulator$6, poly_ctx$accumulator$6
	adcq	%r13, %rdx	# _1065, poly_ctx$accumulator$6
	vmovq	%rax, %xmm6	# poly_ctx$accumulator$6, _1064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rcx	# tmp2393, _1075
	andq	%r9, %rbx	#, _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:64:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, poly_ctx$accumulator$6, _1064, _1064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:72:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	224(%rsp), %rdx	# %sfp, tmp2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rcx, %xmm7	# _1075, _1061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:73:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	192(%rsp), %rcx	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:65:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm7, %xmm7	#, _1075, _1061, _1061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm3, %rbx	# _1072, tmp3162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:72:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%r10, %rax, %rdx	# _1116, p0, p0
	vmovq	%rax, %xmm10	# p0, p0
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:73:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%rcx, %rdx	# r1, tmp2893
	mulx	%r10, %rax, %rdx	# _1116, _2899, _2899
	vmovq	%rax, %xmm2	# _2899, _2899
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2899, _2899, _2899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:73:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	224(%rsp), %rdx	# %sfp, tmp2895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:73:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm2, %rax	# _2899, _2899
	mulx	%r14, %r12, %r13	# _1105, _2901, _2901
	vpextrq	$1, %xmm2, %rdx	# _2899, _2899
	addq	%r12, %rax	# _2901, _2899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rcx, %r12	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:73:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	adcq	%r13, %rdx	# _2901, _2899
	vmovq	%rax, %xmm2	# _2899, p1
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2899, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%r10, %rdx	# _1116, tmp2899
	mulx	208(%rsp), %rax, %rdx	# %sfp, _2903, _2903
	vmovq	%rax, %xmm0	# _2903, _2903
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2903, _2903, _2903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%rcx, %rdx	# r1, tmp2900
	mulx	%r14, %r10, %r11	# _1105, _2904, _2904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rax	# _2903, _2903
	vpextrq	$1, %xmm0, %rdx	# _2903, _2903
	addq	%r10, %rax	# _2904, _2903
	adcq	%r11, %rdx	# _2904, _2903
	vmovq	%rax, %xmm0	# _2903, _2905
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2903, _2905, _2905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	224(%rsp), %rdx	# %sfp, tmp2902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rax	# _2905, _2905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rsi, %r10, %r11	# _1094, _2907, _2907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpextrq	$1, %xmm0, %rdx	# _2905, _2905
	addq	%r10, %rax	# _2907, _2905
	adcq	%r11, %rdx	# _2907, _2905
	vmovq	%rax, %xmm0	# _2905, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	208(%rsp), %rax	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:74:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2905, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r14, %rdx	# _1105, tmp2904
	mulx	%rax, %r14, %r15	# r2, _2909, _2909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%rcx, %rdx	# r1, tmp2905
	mulx	%rsi, %r10, %r11	# _1094, _2910, _2910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm8, %rdx	# _1083, tmp2906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r14, %r10	# _2909, _2911
	adcq	%r15, %r11	# _2909, _2911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	224(%rsp), %r14, %r15	# %sfp, _2913, _2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rsi, %rdx	# _1094, tmp2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r14, %r10	# _2913, _2911
	adcq	%r15, %r11	# _2913, _2911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%rax, %r14, %r15	# r2, _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm8, %rdx	# _1083, tmp2909
	mulx	%rcx, %rsi, %rdi	# r1, _2916, _2916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	224(%rsp), %rdx	# %sfp, tmp2910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:75:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%r10, %xmm12	# _2911, p3
	vpinsrq	$1, %r11, %xmm12, %xmm12	#, _2911, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%rbx, %r10, %r11	# tmp3162, _2919, _2919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm8, %rdx	# _1083, tmp2912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r14, %rsi	# _2915, _2917
	adcq	%r15, %rdi	# _2915, _2917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r10, %rsi	# _2919, _2917
	adcq	%r11, %rdi	# _2919, _2917
	movq	%rsi, %r14	# _2917, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%rax, %rbx, %rsi	# r2, _2921, _2921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%rcx, %rdx	# r1, tmp2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:76:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rdi, %r15	# _2917, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm3, %rdi	# _1072, tmp3160
	mulx	%rdi, %r10, %r11	# tmp3160, _2922, _2922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	224(%rsp), %rdx	# %sfp, tmp2914
	vmovq	%xmm7, %rdi	# _1061, tmp3159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r10, %rbx	# _2922, _2923
	adcq	%r11, %rsi	# _2922, _2923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%rdi, %r10, %r11	# tmp3159, _2925, _2925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm3, %rdx	# _1072, tmp2915
	movq	%rax, %rdi	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:77:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r10, %rbx	# _2925, p5
	adcq	%r11, %rsi	# _2925, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%rax, %r10, %r11	# r2, _2927, _2927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rcx, %rdx	# r1, tmp2916
	vmovq	%xmm7, %rcx	# _1061, tmp3157
	mulx	%rcx, %rax, %rdx	# tmp3157, _2928, _2928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r10, %rax	# _2927, _2928
	adcq	%r11, %rdx	# _2927, _2928
	vmovq	%rax, %xmm5	# _2928, _2929
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2928, _2929, _2929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm6, %rdx	# _1064, tmp2917
	mulx	224(%rsp), %r10, %r11	# %sfp, _2931, _2931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:78:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm5, %rax	# _2929, _2929
	vpextrq	$1, %xmm5, %rdx	# _2929, _2929
	addq	%rax, %r10	# _2929, p6
	adcq	%rdx, %r11	# _2929, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:79:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm7, %rdx	# _1061, tmp2919
	mulx	%rdi, %rax, %rdx	# r2, _2933, _2933
	vmovq	%rax, %xmm4	# _2933, _2933
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2933, _2933, _2933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:79:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm6, %rdx	# _1064, tmp2920
	mulx	%r12, %rax, %rdx	# r1, _2934, _2934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:79:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm4, %r12	# _2933, _2933
	vpextrq	$1, %xmm4, %r13	# _2933, _2933
	addq	%r12, %rax	# _2933, p7_2935
	adcq	%r13, %rdx	# _2933, p7_2935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:82:     p0 += p7 * 113;
	movq	%rax, %r12	# p7_2935, tmp2445
	movq	%rdx, %r13	# p7_2935,
	salq	$3, %r12	#, tmp2445
	shldq	$3, %rax, %r13	#, tmp2445,
	subq	%rax, %r12	# p7_2935, tmp2445
	sbbq	%rdx, %r13	# p7_2935,
	shldq	$4, %r12, %r13	#, tmp2447,
	salq	$4, %r12	#, tmp2447
	addq	%r12, %rax	# tmp2447, _2937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:82:     p0 += p7 * 113;
	vmovq	%xmm10, %r12	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:82:     p0 += p7 * 113;
	adcq	%r13, %rdx	#, _2937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:82:     p0 += p7 * 113;
	addq	%r12, %rax	# p0, _2937
	vpextrq	$1, %xmm10, %r13	# p0, p0
	adcq	%r13, %rdx	# p0, _2937
	vmovq	%rax, %xmm5	# _2937, p0
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2937, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:83:     p1 += p8 * 113;
	vmovq	%xmm6, %rdx	# _1064, tmp2928
	mulx	%rdi, %rax, %rdx	# r2, _2991, _2991
	vmovq	%rax, %xmm4	# _2991, _2991
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2991, _2991, _2991
	shldq	$3, %rax, %rdx	#, tmp2451,
	vmovq	%xmm4, %r12	# _2991, _2991
	salq	$3, %rax	#, tmp2451
	vpextrq	$1, %xmm4, %r13	# _2991, _2991
	subq	%r12, %rax	# _2991, tmp2451
	sbbq	%r13, %rdx	# _2991,
	shldq	$4, %rax, %rdx	#, tmp2453,
	salq	$4, %rax	#, tmp2453
	movq	%rax, %r12	# tmp2453, tmp2453
	vmovq	%xmm4, %rax	# _2991, _2991
	movq	%rdx, %r13	#,
	addq	%r12, %rax	# tmp2453, _2991
	vpextrq	$1, %xmm4, %rdx	# _2991, _2991
	adcq	%r13, %rdx	#, _2991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:83:     p1 += p8 * 113;
	movq	%rax, %r12	# _2991, _2939
	vmovq	%xmm2, %rax	# p1, p1
	addq	%r12, %rax	# _2939, p1
	movq	%rdx, %r13	# _2991, _2939
	vpextrq	$1, %xmm2, %rdx	# p1, p1
	adcq	%r13, %rdx	# _2939, p1
	vmovq	%rax, %xmm6	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm5, %rax	# p0, _2941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:83:     p1 += p8 * 113;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, p1, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm5, %rdx	# p0, _2941
	shrdq	$50, %rdx, %rax	#, _2941, _2941
	shrq	$50, %rdx	#, _2941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%rax, %r12	# _2941, _2941
	vmovq	%xmm6, %rax	# p1, p1
	movq	%rdx, %r13	# _2941, _2941
	addq	%r12, %rax	# _2941, p1
	vpextrq	$1, %xmm6, %rdx	# p1, p1
	adcq	%r13, %rdx	# _2941, p1
	vmovq	%rax, %xmm16	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2944, _2944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, p1, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	shrq	$50, %rdx	#, _2944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	movq	%rax, %r12	# _2944, _2944
	vmovq	%xmm0, %rax	# p2, p2
	movq	%rdx, %r13	# _2944, _2944
	addq	%r12, %rax	# _2944, p2
	vpextrq	$1, %xmm0, %rdx	# p2, p2
	adcq	%r13, %rdx	# _2944, p2
	vmovq	%rax, %xmm10	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2947, _2947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, p2, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	shrq	$50, %rdx	#, _2947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%rax, %r12	# _2947, _2947
	vmovq	%xmm12, %rax	# p3, p3
	movq	%rdx, %r13	# _2947, _2947
	addq	%r12, %rax	# _2947, p3
	vpextrq	$1, %xmm12, %rdx	# p3, p3
	adcq	%r13, %rdx	# _2947, p3
	vmovq	%rax, %xmm12	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2950, _2950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, p3, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrq	$50, %rdx	#, _2950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%r14, %rax	# p4, _2950
	adcq	%r15, %rdx	# p4, _2950
	vmovq	%rax, %xmm2	# _2950, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm5, %rax	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2950, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movl	$113, %edx	#, tmp2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm2, %r15	# p4, _2953
	vmovq	%xmm2, %r14	# p4, _2953
	shrdq	$50, %r15, %r14	#, _2953, _2953
	shrq	$50, %r15	#, _2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rbx, %r14	# p5, _2953
	adcq	%rsi, %r15	# p5, _2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r14, %rsi	# p5, _2956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r14, %rcx	# _2953, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r15, %rdi	# p5, _2956
	shrdq	$50, %r15, %rsi	#, _2956, _2956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r15, %rbx	# _2953, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	shrq	$50, %rdi	#, _2956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%r10, %rsi	# p6, _2956
	adcq	%r11, %rdi	# p6, _2956
	vmovq	%rsi, %xmm0	# _2956, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%r8, %rax	# tmp2393, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _2956, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm16, %rsi	# p1, p1
	vpextrq	$1, %xmm16, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpextrq	$1, %xmm0, %r11	# p6, _2959
	vmovq	%xmm0, %r10	# p6, _2959
	shrdq	$50, %r11, %r10	#, _2959, _2959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	mulx	%r10, %r10, %r11	# _2959, _2960, _2960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:85:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm5, %rdx	# p0, p0
	andq	%r9, %rdx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:92:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %rax	# _2960, _2961
	adcq	%r11, %rdx	# _2960, _2961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r14	# _2961, _1186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:86:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r8, %rsi	# tmp2393, p1
	andq	%r9, %rdi	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r15	# _2961, _1186
	shrdq	$50, %rdx, %r14	#, _1186, _1186
	shrq	$50, %r15	#, _1186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r14	# _2946, _1185
	adcq	%rdi, %r15	# _2946, _1185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2393, _2961
	andq	%r9, %rdx	#, _2961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rsi	# _1185, _1175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rax, %r10	# _2961, poly_ctx$accumulator$0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm10, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %rdi	# _1185, _1175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rdx, %r11	# _2961, poly_ctx$accumulator$0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rsi	#, _1175, _1175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r8, %rax	# tmp2393, p2
	vpextrq	$1, %xmm10, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _1175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:87:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r9, %rdx	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _2949, _1174
	adcq	%rdx, %rdi	# _2949, _1174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _1174, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r14	# tmp2393, poly_ctx$accumulator$1
	andq	%r9, %r15	#, poly_ctx$accumulator$1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _1164, _1164
	movq	%rdi, %rdx	# _1174, _1164
	shrq	$50, %rdx	#, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _1164, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm12, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _1164, _1164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:88:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r8, %rax	# tmp2393, p3
	vpextrq	$1, %xmm12, %rdx	# p3, p3
	andq	%r9, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _1164, _1163
	adcq	%r13, %rdx	# _1164, _1163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _1163, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp2393, _1174
	andq	%r9, %rdi	#, _1174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _1153, _1153
	movq	%rdx, %r13	# _1163, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm7	# _1174, poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _1153
	vmovq	%r12, %xmm4	# _1153, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm2, %r12	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm4, %xmm4	#, _1153, _1153, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:89:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r8, %r12	# tmp2393, p4
	vpextrq	$1, %xmm2, %r13	# p4, p4
	andq	%r9, %r13	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rsi	# p4, _2955
	vmovq	%xmm4, %r12	# _1153, _1153
	addq	%rsi, %r12	# _2955, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm7, %xmm7	#, _1174, poly_ctx$accumulator$2, poly_ctx$accumulator$2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdi	# p4, _2955
	vpextrq	$1, %xmm4, %r13	# _1153, _1153
	adcq	%rdi, %r13	# _2955, _1153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2393, _1163
	andq	%r9, %rdx	#, _1163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r8, %rcx	# tmp2393, _2958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm8	# _1163, poly_ctx$accumulator$3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _1153, _1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:90:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r9, %rbx	#, _2958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %rax	#, _1142, _1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _1163, poly_ctx$accumulator$3, poly_ctx$accumulator$3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _1153, _1142
	shrq	$50, %rdx	#, _1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rcx	# _1142, _1141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:177:     while (mac_data_len >= 16) {
	vmovq	%xmm1, %rdi	# _6101, _6101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r12, %rax	# _1153, _1152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rbx	# _1142, _1141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2393, _1152
	movq	%r13, %rdx	# _1153, _1152
	andq	%r9, %rdx	#, _1152
	vmovq	%rax, %xmm4	# _1152, poly_ctx$accumulator$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rax	# _1141, _1131
	shrdq	$50, %rbx, %rax	#, _1131, _1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _1152, poly_ctx$accumulator$4, poly_ctx$accumulator$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rbx, %rdx	# _1141, _1131
	shrq	$50, %rdx	#, _1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _1131, _1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:93:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm0, %rax	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _1131, _1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:93:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r8, %rax	# tmp2393, p6
	vpextrq	$1, %xmm0, %rdx	# p6, p6
	andq	%r9, %rdx	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# _2962, _1131
	adcq	%rdx, %r13	# _2962, _1131
	vmovq	%r12, %xmm6	# _1131, poly_ctx$accumulator$6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:97:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rcx	# tmp2393, poly_ctx$accumulator$5
	andq	%r9, %rbx	#, poly_ctx$accumulator$5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:179:         mac_data += 16;
	addq	$16, 216(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:96:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm6, %xmm6	#, _1131, poly_ctx$accumulator$6, poly_ctx$accumulator$6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:177:     while (mac_data_len >= 16) {
	cmpq	%rdi, 216(%rsp)	# _6101, %sfp
	jne	.L15	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vmovq	%xmm7, %rsi	# poly_ctx$accumulator$2, poly_ctx$accumulator$2
	shldq	$50, %r14, %r15	#, _21, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	xorl	%eax, %eax	# _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vpextrq	$1, %xmm7, %rdi	# poly_ctx$accumulator$2, poly_ctx$accumulator$2
	salq	$50, %r14	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rdx	# _23, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r15, %r11	# _21, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shrdq	$28, %rdi, %rsi	#, _25, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$36, %rdx	#, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r14, %r10	# _21, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm4, %r14	# poly_ctx$accumulator$4, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shrq	$28, %rdi	#, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:197:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rax, %r10	# _23, _24
	orq	%rdx, %r11	# _23, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm8, %rax	# poly_ctx$accumulator$3, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r14, %r15	# _28, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vpextrq	$1, %xmm8, %rdx	# poly_ctx$accumulator$3, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r14d, %r14d	# _28
	movq	%r10, %r8	# _24, tmp2501
	movq	%r11, %r9	# _24,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shldq	$22, %rax, %rdx	#, _26, _26
	salq	$22, %rax	#, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rax, %rsi	# _26, _27
	orq	%rdx, %rdi	# _26, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	salq	$8, %r15	#, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%rcx, %rdx	# _30, _30
	xorl	%eax, %eax	# _30
	salq	$58, %rdx	#, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r14, %rsi	# _28, _29
	orq	%r15, %rdi	# _28, _29
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:198:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rax, %rsi	# _30, v1
	orq	%rdx, %rdi	# _30, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	vmovq	%xmm6, %rax	# poly_ctx$accumulator$6, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrdq	$6, %rbx, %rcx	#, _31, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	vpextrq	$1, %xmm6, %rdx	# poly_ctx$accumulator$6, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrq	$6, %rbx	#, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shldq	$44, %rax, %rdx	#, _32, _32
	salq	$44, %rax	#, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:199:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	orq	%rax, %rcx	# _32, v2
	orq	%rdx, %rbx	# _32, v2
	xorl	%eax, %eax	# _3951
	xorl	%edx, %edx	# _3951
	addq	$113, %r8	#, tmp2501
	adcq	$0, %r9	#,
	jc	.L27	#,
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:202:     unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
	orq	%rdx, %rax	# _3951, tmp2534
	setne	%dl	#, _1168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:203:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	andq	%rdi, %rsi	# v1, tmp2535
	xorl	%eax, %eax	# _1157
	cmpq	$-1, %rsi	#, tmp2535
	sete	%al	#, _1157
	andq	%rdx, %rax	# _1168, _1157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:203:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	addq	%rax, %rcx	# _1157, t2_98
	adcq	$0, %rbx	#, t2_98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:205:     if (t2 >> 94) {
	xorl	%edx, %edx	# _33
	movq	%rbx, %rax	# t2_98, _33
	shrq	$30, %rax	#, _33
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:205:     if (t2 >> 94) {
	orq	%rdx, %rax	# _33, tmp2536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:211:     v0 += poly_ctx.s;
	vmovq	%xmm14, %rax	# prephitmp_136, prephitmp_136
	vpextrq	$1, %xmm14, %rdx	# prephitmp_136, prephitmp_136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:205:     if (t2 >> 94) {
	je	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:211:     v0 += poly_ctx.s;
	addq	%r8, %rax	# tmp2501, prephitmp_136
	adcq	%r9, %rdx	#, prephitmp_136
	vmovq	%rax, %xmm14	# prephitmp_136, prephitmp_136
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, prephitmp_136, prephitmp_136, prephitmp_136
.L7:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:212:     memcpy(out + ptxt_size, &v0, 16);
	movq	96(%rsp), %rbx	# %sfp, ptxt_size
	movq	104(%rsp), %rax	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:214:     free(mac_data_ptr);
	movq	184(%rsp), %rdi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:212:     memcpy(out + ptxt_size, &v0, 16);
	vmovdqu	%xmm14, (%rax,%rbx)	# prephitmp_136, MEM <uint128_t> [(char * {ref-all})_35]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:214:     free(mac_data_ptr);
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:215: }
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:214:     free(mac_data_ptr);
	jmp	free@PLT	#
.L8:
	.cfi_restore_state
	cmpq	$30, %rax	#, _3962
	jbe	.L19	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:149:             encryption_ptr[i] ^= keystream[i];
	movq	216(%rsp), %rax	# %sfp, encryption_ptr
	vmovdqu8	(%rax), %ymm0	# MEM <vector(32) unsigned char> [(uint8_t *)encryption_ptr_2988], vect__4000.137_3912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:149:             encryption_ptr[i] ^= keystream[i];
	vpxorq	384(%rsp), %ymm0, %ymm0	# MEM <vector(32) unsigned char> [(unsigned char *)&keystream], vect__4000.137_3912, vect__3996.141_3907
	vmovdqu8	%ymm0, (%rax)	# vect__3996.141_3907, MEM <vector(32) unsigned char> [(uint8_t *)encryption_ptr_2988]
	cmpq	$32, 208(%rsp)	#, %sfp
	je	.L9	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:148:         for (size_t i = 0; i < chunk_size; i++) {
	movl	$32, %eax	#, i
.L10:
	movq	216(%rsp), %rsi	# %sfp, encryption_ptr
	leaq	384(%rsp), %rcx	#, tmp2525
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:149:             encryption_ptr[i] ^= keystream[i];
	movzbl	(%rcx,%rax), %edi	# MEM[(unsigned char *)&keystream + i_3932 * 1], MEM[(unsigned char *)&keystream + i_3932 * 1]
	xorb	%dil, (%rsi,%rax)	# MEM[(unsigned char *)&keystream + i_3932 * 1], MEM[(uint8_t *)encryption_ptr_2988 + i_3932 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:148:         for (size_t i = 0; i < chunk_size; i++) {
	addq	$1, %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:148:         for (size_t i = 0; i < chunk_size; i++) {
	cmpq	%rdx, %rax	# chunk_size, i
	jb	.L12	#,
	jmp	.L9	#
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:148:         for (size_t i = 0; i < chunk_size; i++) {
	xorl	%eax, %eax	# i
	jmp	.L10	#
.L28:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/1_Inlined.c:211:     v0 += poly_ctx.s;
	addq	%r10, %rax	# _24, prephitmp_136
	adcq	%r11, %rdx	# _24, prephitmp_136
	vmovq	%rax, %xmm14	# prephitmp_136, prephitmp_136
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, prephitmp_136, prephitmp_136, prephitmp_136
	jmp	.L7	#
.L27:
	movl	$1, %eax	#, _3951
	jmp	.L16	#
	.cfi_endproc
.LFE26:
	.size	chacha20_poly350_aead_inlined, .-chacha20_poly350_aead_inlined
	.section	.rodata
	.align 16
	.type	CHACHA20_CONSTANTS, @object
	.size	CHACHA20_CONSTANTS, 16
CHACHA20_CONSTANTS:
	.long	1634760805
	.long	857760878
	.long	2036477234
	.long	1797285236
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1634760805
	.long	857760878
	.long	2036477234
	.long	1797285236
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
