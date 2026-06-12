	.file	"2_Cache.c"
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovdqu	16(%rdi), %xmm3	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	(%rdi), %xmm3, %xmm5	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__154.21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	48(%rdi), %xmm5, %xmm1	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 48B], vect__154.21, vect__156.25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	16(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 16B], _174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	(%rdi), %r15d	# *working_state_16(D), _175
	vprold	$16, %xmm1, %xmm1	#, vect__156.25, vect_patt_337.28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	48(%rdi), %r9d	# MEM[(uint32_t *)working_state_16(D) + 48B], _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	32(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 32B], _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r15d	# _174, _175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	20(%rdi), %edx	# MEM[(uint32_t *)working_state_16(D) + 20B], _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	52(%rdi), %r8d	# MEM[(uint32_t *)working_state_16(D) + 52B], _156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	32(%rdi), %xmm1, %xmm6	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B], vect_patt_337.28, vect__159.32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r9d	# _175, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	36(%rdi), %ebp	# MEM[(uint32_t *)working_state_16(D) + 36B], _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _177, _178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %esi	# _178, _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	8(%rdi), %r13d	# MEM[(uint32_t *)working_state_16(D) + 8B], _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	28(%r12), %ecx	# MEM[(uint32_t *)working_state_16(D) + 28B], _111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm6, %xmm3, %xmm3	# vect__159.32, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__161.33
	xorl	%esi, %eax	# _180, _182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	40(%r12), %r11d	# MEM[(uint32_t *)working_state_16(D) + 40B], _138
	vprold	$12, %xmm3, %xmm3	#, vect__161.33, vect_patt_340.36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _182, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r15d	# _183, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r15d, %r9d	# _185, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _187, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rsi,%r9), %ebx	#, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	4(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 4B], _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %eax	# _190, _192
	movl	%ebx, -16(%rsp)	# _190, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %esi	# _153, _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r14d	#, _192, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	24(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 24B], _132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, -12(%rsp)	# _193, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r8d	# _154, _156
	movl	56(%rdi), %edi	# MEM[(uint32_t *)working_state_16(D) + 56B], _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_340.36, vect__154.21, vect__164.37
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _156, _157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %ebp	# _157, _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r13d	# _132, _133
	vpxord	%xmm5, %xmm1, %xmm1	# vect__164.37, vect_patt_337.28, _421
	vpshufd	$147, %xmm5, %xmm4	#, vect__164.37, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %edx	# _159, _161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %edi	# _133, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpshufd	$147, %xmm1, %xmm2	#, _421, vect__124.48
	vpshufd	$78, %xmm1, %xmm8	#, _421, _465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _161, _162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _135, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$8, %xmm1, %xmm1	#, _421, vect_patt_343.41_446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rdx), %r14d	#, _164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	12(%r12), %esi	# MEM[(uint32_t *)working_state_16(D) + 12B], _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r11d	# _136, _138
	vprold	$8, %xmm8, %xmm8	#, _465, vect_patt_355.58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	60(%r12), %r10d	# MEM[(uint32_t *)working_state_16(D) + 60B], _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	44(%r12), %ebx	# MEM[(uint32_t *)working_state_16(D) + 44B], _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r14d, %r8d	# _164, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _166, _167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vprold	$8, %xmm2, %xmm2	#, vect__124.48, vect_patt_367.51_459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %esi	# _111, _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %eax	# _138, _140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r10d	# _112, _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %ebp	# _167, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _140, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r13d	# _141, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _114, _115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %ebx	# _115, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebp, %edx	# _169, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r13d, %edi	# _143, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %ecx	# _117, _119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _171, _172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _145, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r15d	# _172, _91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm6, %xmm1, %xmm1	# vect__159.32, vect_patt_343.41_446, vect__169.42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _119, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %esi	# _120, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r11d	# _146, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm1, %xmm3, %xmm3	# vect__169.42, vect_patt_340.36, vect__192.68
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %r10d	# _122, _124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r11d, %eax	# _148, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, -20(%rsp)	# _122, %sfp
	vprold	$7, %xmm3, %xmm7	#, vect__192.68, vect_patt_334.71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$57, %xmm3, %xmm3	#, vect__192.68, vect__171.43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpshufd	$57, %xmm1, %xmm1	#, vect__169.42, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _150, _151
	vprold	$7, %xmm3, %xmm3	#, vect__171.43, vect_patt_346.46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _124, _125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %ebx	# _125, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r10d	# _91, _93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %ecx	# _127, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _93, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r11d	# _94, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r14d	# _151, _70
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r14d, %r9d	# _70, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _129, _130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r13d	# _130, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$78, %xmm6, %xmm6	#, vect__159.32, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _72, _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %ebx	# _73, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %r8d	# _49, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm8, %xmm6, %xmm6	# vect_patt_355.58, _464, vect__148.59_469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %eax	# _75, _77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _51, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %edx	# _96, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_334.71, _455, vect__28.72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _77, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %eax	# _70, _80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _98, _99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm4, %xmm8, %xmm9	# vect__28.72, vect_patt_355.58, vect__30.73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %r9d	# _80, _82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	-16(%rsp), %eax	# %sfp, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r15d, %edx	# _91, _101
	vprold	$16, %xmm9, %xmm9	#, vect__30.73, vect_patt_409.76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_346.46, vect__164.37, vect__91.47
	movl	-12(%rsp), %r14d	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _94, _103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm5, %xmm2, %xmm2	# vect__91.47, vect_patt_367.51_459, vect__93.52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%rax), %esi	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _103, _104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r11d	# _104, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vprold	$16, %xmm2, %xmm2	#, vect__93.52, vect_patt_373.55_463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %ecx	# _54, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%r11d, %xmm0	# _106, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _82, _83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %eax	#, _56, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	-20(%rsp), %ecx	# %sfp, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %eax	# _49, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %ebx	# _83, _85
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _52, _61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 60(%r12)	# _104, MEM[(uint32_t *)working_state_16(D) + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %ecx	# _193, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _61, _62
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 52(%r12)	# _62, MEM[(uint32_t *)working_state_16(D) + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _62, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	%xmm9, %xmm1, %xmm1	# vect_patt_409.76, _448, vect__33.77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %edi	# _28, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	%r14d, %eax	# _193, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r9d, 48(%r12)	# _83, MEM[(uint32_t *)working_state_16(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm1, %xmm7, %xmm7	# vect__33.77, vect_patt_334.71, vect__35.78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _30, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %ebp	# _31, _33
	vprold	$12, %xmm7, %xmm7	#, vect__35.78, vect_patt_412.81
	vpaddd	%xmm6, %xmm2, %xmm2	# vect__148.59_469, vect_patt_373.55_463, vect__96.60_470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %eax	# _33, _193
	vpxord	%xmm3, %xmm2, %xmm2	# vect_patt_346.46, vect__96.60_470, vect__98.61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _35, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %eax	# _28, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebx, %xmm0, %xmm3	# _85, _106, tmp369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vprold	$12, %xmm2, %xmm2	#, vect__98.61, vect_patt_376.64_474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %eax	# _31, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%esi, %xmm0	# _64, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _40, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %ebp	# _41, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_412.81, vect__28.72, vect__38.82_492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpxord	%xmm9, %xmm4, %xmm4	# vect_patt_409.76, vect__38.82_492, vect__40.83
	vprold	$8, %xmm4, %xmm4	#, vect__40.83, vect_patt_415.86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm5, %xmm2, %xmm2	# vect__91.47, vect_patt_376.64_474, vect__101.65_475
	vmovdqu	%xmm2, (%r12)	# vect__101.65_475, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebp, %xmm0, %xmm2	# _43, _64, tmp370
	vpunpcklqdq	%xmm3, %xmm2, %xmm2	# tmp369, tmp370, _509
	vmovdqu	%xmm2, 32(%r12)	# _509, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B]
	vpaddd	%xmm4, %xmm1, %xmm1	# vect_patt_415.86, vect__33.77, vect__43.87_498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm4, 56(%r12)	# vect_patt_415.86, MEM[(uint32_t *)working_state_16(D) + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm7, %xmm1, %xmm1	# vect_patt_412.81, vect__43.87_498, vect__45.88
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm1, %xmm1	#, vect__45.88, vect_patt_418.91_506
	vmovdqu	%xmm1, 16(%r12)	# vect_patt_418.91_506, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:34: }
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
	.globl	chacha20_poly350_aead_cache
	.type	chacha20_poly350_aead_cache, @function
chacha20_poly350_aead_cache:
.LFB26:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	.cfi_offset 15, -24
	movq	%rcx, %r15	# aad, aad
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	andq	$-64, %rsp	#,
	subq	$640, %rsp	#,
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:118:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	(%rdx), %rax	# MEM <char[1:12]> [(void *)nonce_62(D)], MEM <char[1:12]> [(void *)nonce_62(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:116:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	(%rsi), %ymm13	# MEM <vector(32) unsigned char> [(char * {ref-all})key_58(D)], _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:115:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	CHACHA20_CONSTANTS(%rip), %xmm0	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:110: ) {
	movq	%rdi, 152(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:37:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:118:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	%rax, 308(%rsp)	# MEM <char[1:12]> [(void *)nonce_62(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
	movl	8(%rdx), %eax	# MEM <char[1:12]> [(void *)nonce_62(D)], MEM <char[1:12]> [(void *)nonce_62(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:115:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	%xmm0, 256(%rsp)	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&ctx_key]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:118:     memcpy(&ctx_key.state[13], nonce, 12);    
	movl	%eax, 316(%rsp)	# MEM <char[1:12]> [(void *)nonce_62(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:117:     ctx_key.state[12] = 0;
	movl	$0, 304(%rsp)	#, ctx_key.state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:116:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	%ymm13, 272(%rsp)	# _59, MEM <vector(32) unsigned char> [(char * {ref-all})&ctx_key + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:121:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	256(%rsp), %zmm11	# MEM <vector(64) unsigned char> [(char * {ref-all})&ctx_key], _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:110: ) {
	movq	%r8, 24(%rsp)	# aad_len, %sfp
	movq	%r9, 16(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:121:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	%zmm11, 320(%rsp)	# _64, MEM <vector(64) unsigned char> [(char * {ref-all})&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:37:     CHACHA_DOUBLE_ROUND(working_state);
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:38:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:39:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:40:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:41:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:42:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:43:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	336(%rsp), %eax	# MEM[(uint32_t *)&working_state + 16B], _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	320(%rsp), %r10d	# MEM[(uint32_t *)&working_state], _325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	368(%rsp), %edx	# MEM[(uint32_t *)&working_state + 48B], _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	352(%rsp), %ecx	# MEM[(uint32_t *)&working_state + 32B], _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _324, _325
	movl	324(%rsp), %esi	# MEM[(uint32_t *)&working_state + 4B], _304
	movl	328(%rsp), %r9d	# MEM[(uint32_t *)&working_state + 8B], _283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _325, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	332(%rsp), %r11d	# MEM[(uint32_t *)&working_state + 12B], _262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _327, _328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %ecx	# _328, _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ecx, %eax	# _330, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _332, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _333, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _335, _337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %ebx	#, _337, _338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rcx,%rbx), %r14d	#, _340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	340(%rsp), %ecx	# MEM[(uint32_t *)&working_state + 20B], _303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	356(%rsp), %edx	# MEM[(uint32_t *)&working_state + 36B], _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %eax	# _340, _342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %edi	#, _342, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	372(%rsp), %eax	# MEM[(uint32_t *)&working_state + 52B], _306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %esi	# _303, _304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edi, 144(%rsp)	# _343, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	380(%rsp), %edi	# MEM[(uint32_t *)&working_state + 60B], _264
	xorl	%esi, %eax	# _304, _306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _306, _307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edx	# _307, _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edx, %ecx	# _309, _311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _311, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rcx), %r8d	#, _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _314, _316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r13d	#, _316, _317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdx,%r13), %esi	#, _319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	344(%rsp), %edx	# MEM[(uint32_t *)&working_state + 24B], _282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	376(%rsp), %eax	# MEM[(uint32_t *)&working_state + 56B], _285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 168(%rsp)	# _319, %sfp
	xorl	%esi, %ecx	# _319, _321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r9d	# _282, _283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _321, _322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%r9d, %esi	# _283, _283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _283, _285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	360(%rsp), %r9d	# MEM[(uint32_t *)&working_state + 40B], _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _285, _286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r9d	# _286, _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %edx	# _288, _290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _290, _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rdx), %r12d	#, _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _293, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %esi	#, _295, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	348(%rsp), %eax	# MEM[(uint32_t *)&working_state + 28B], _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %r9d	# _296, _298
	movl	%esi, 176(%rsp)	# _296, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %edx	# _298, _300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _261, _262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _300, _301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edi	# _262, _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %esi	#, _264, _265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	364(%rsp), %edi	# MEM[(uint32_t *)&working_state + 44B], _267
	addl	%esi, %edi	# _265, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %eax	# _267, _269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r10d	# _322, _241
	addl	%edx, %r8d	# _301, _220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _269, _270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _270, _272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r8d, %ebx	# _220, _222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %esi	# _272, _274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %esi	#, _274, _275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %edi	# _275, _277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %esi	# _241, _243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %esi	#, _243, _244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%esi, %r9d	# _244, _246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %eax	# _277, _279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %ecx	# _246, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _279, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _248, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r10d	# _249, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %esi	# _251, _253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %esi	#, _253, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %r9d	# _254, _256
	movl	%esi, 192(%rsp)	# _254, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %ecx	# _256, _258
	movl	%r9d, 184(%rsp)	# _256, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _258, _259
	movl	%ecx, 164(%rsp)	# _259, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ebx, %ecx	#, _222, _223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _223, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %edx	# _225, _227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _227, _228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r8d	# _228, _230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %ecx	# _230, _232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _232, _233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdi,%rcx), %ebx	#, _235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %edx	# _235, _237
	movl	%ebx, 208(%rsp)	# _235, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %r9d	#, _237, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r12), %edx	#, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	168(%rsp), %r12d	# %sfp, _319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r9d, 128(%rsp)	# _238, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %r13d	# _199, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %esi	#, _201, _202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rsi,%r14), %edi	#, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %eax	# _204, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _206, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rax), %ebx	#, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %esi	# _209, _211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %edx	#, _211, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _212, _214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %esi	# %sfp, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %eax	# _214, _216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r13d	#, _216, _217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r11,%r14), %eax	#, _178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	%r14d, %r11d	# _343, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %esi	# _178, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %esi	#, _180, _181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rsi,%r12), %r9d	#, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _183, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %r11d	#, _185, _186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%r11), %r12d	#, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %esi	# _188, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %eax	#, _190, _191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r9d	# _191, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _193, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %esi	#, _195, _196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _196, _493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _493, _495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _495, _496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _496, _498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _498, _500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _500, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _501, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _503, _505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r14d	#, _505, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %edi	# _506, _508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _508, _510
	movl	%edi, 144(%rsp)	# _508, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %r11d	#, _510, _511
	movl	%r11d, 160(%rsp)	# _511, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	164(%rsp), %r11d	# %sfp, _259
	leal	(%r8,%r11), %ecx	#, _472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %edx	# _472, _474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _474, _475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r9d	# _475, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _477, _259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %esi	#, _259, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%rsi), %r8d	#, _482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %edx	# _482, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %ecx	#, _484, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r9,%rcx), %edx	#, _487
	movl	%ecx, 168(%rsp)	# _485, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edx, 164(%rsp)	# _487, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r9d	# %sfp, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edx, %esi	# _487, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %edx	#, _489, _490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r10d	# _490, _409
	leal	(%rbx,%r9), %ecx	#, _451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %ebx	# %sfp, _256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _451, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _453, _454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rbx,%rax), %esi	#, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %r9d	# _456, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r9d, %edi	#, _238, _459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%rdi), %ebx	#, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r13), %ecx	#, _430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r12d	# %sfp, _235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %eax	# _461, _463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r9d	#, _463, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %esi	# _464, _466
	movl	%r9d, 176(%rsp)	# _464, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _466, _468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %eax	#, _468, _469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %edi	# %sfp, _254
	xorl	%ecx, %edi	# _430, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _432, _433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r12,%rdi), %r9d	#, _435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r13d	# _435, _437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r11d	#, _437, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%r11), %r12d	#, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %edi	# _440, _442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %ecx	#, _442, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r9d	# _443, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _409, _411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _411, _412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %esi	# _412, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _445, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edx	# _414, _416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %edi	#, _447, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	160(%rsp), %r11d	# %sfp, _511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _416, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r10d	# _417, _419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _419, _421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r13d	#, _421, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %esi	# _422, _424
	movl	%r13d, 192(%rsp)	# _422, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edx	# _424, _426
	movl	%esi, 184(%rsp)	# _424, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	144(%rsp), %esi	# %sfp, _508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %r13d	#, _426, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r8), %edx	#, _388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %r14d	# _388, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %ecx	#, _390, _391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r9d	# _391, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %eax	# _393, _395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _395, _396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rax), %r8d	#, _398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %ecx	# _398, _400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %edx	#, _400, _401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r9,%rdx), %r14d	#, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	168(%rsp), %ecx	# %sfp, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %eax	# _403, _405
	movl	%r14d, 208(%rsp)	# _403, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r14d	#, _405, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rdi,%rbx), %eax	#, _367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %ecx	# _367, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _369, _370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %esi	# _370, _372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edi	# _372, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _374, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%rdi), %ebx	#, _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %ecx	# _377, _379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %eax	#, _379, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _380, _382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r11), %ecx	#, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	164(%rsp), %r12d	# %sfp, _487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _382, _384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _384, _385
	movl	%edi, 144(%rsp)	# _385, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %edi	# %sfp, _464
	xorl	%ecx, %edi	# _346, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _348, _349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdi,%r12), %r9d	#, _351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _351, _511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %r11d	#, _353, _354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%r11), %r12d	#, _356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %edi	# _356, _358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %ecx	#, _358, _359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r9d	# _359, _361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _361, _363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %edi	#, _363, _364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r10d	# _364, _661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _661, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _663, _664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %esi	# _664, _666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edi	# _666, _668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _668, _669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r10d	# _669, _671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _671, _673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r11d	#, _673, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rsi,%r11), %edx	#, _676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edx, %edi	# _676, _678
	movl	%edx, 164(%rsp)	# _676, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r8,%r13), %edx	#, _640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %eax	# _640, _642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %esi	#, _678, _679
	movl	%esi, 128(%rsp)	# _679, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _642, _643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r9d	# _643, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r13d	# _645, _647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %esi	#, _647, _648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rsi), %r8d	#, _650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _650, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %edx	#, _652, _653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r9d	# _653, _655
	movl	%edx, 176(%rsp)	# _653, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rbx,%r14), %edx	#, _619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %ebx	# %sfp, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %esi	# _655, _657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %ecx	# _619, _621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r9d, 168(%rsp)	# _655, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %eax	#, _657, _658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _621, _622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r9d	# %sfp, _385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rbx,%rcx), %esi	#, _624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %r14d	# _624, _626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %edi	#, _626, _627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rdi), %r13d	#, _629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r9), %edx	#, _598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r12d	# %sfp, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r13d, %ecx	# _629, _631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r14d	#, _631, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %ecx	# %sfp, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %esi	# _632, _634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _634, _636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %ecx	# _598, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %ebx	#, _636, _637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _600, _601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r12,%rcx), %edi	#, _603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r9d	# _603, _385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r9d, %r9d	#, _605, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%r9), %r12d	#, _608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %ecx	# _608, _610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %edx	#, _610, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _611, _613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r9d	# _613, _615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r9d, %ecx	#, _615, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r10), %r9d	#, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _577, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _579, _580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %esi	# _580, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %eax	# _582, _584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _584, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r9d	# _585, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _587, _589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r9d, 320(%rsp)	# _587, MEM[(uint32_t *)&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _589, _590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %esi	# _590, _592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 380(%rsp)	# _590, MEM[(uint32_t *)&working_state + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %eax	# _592, _594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 360(%rsp)	# _592, MEM[(uint32_t *)&working_state + 40B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _594, tmp2276
	movl	%eax, 340(%rsp)	# tmp2276, MEM[(uint32_t *)&working_state + 20B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rbx,%r8), %eax	#, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %r11d	# _556, _558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r11d, %edx	#, _558, _559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _559, _561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %ebx	# _561, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %esi	#, _563, _564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %eax	# _564, _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	164(%rsp), %ebx	# %sfp, _676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %edx	# _566, _568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 324(%rsp)	# _566, MEM[(uint32_t *)&working_state + 4B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %eax	#, _568, _569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %edi	# _569, _571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 368(%rsp)	# _569, MEM[(uint32_t *)&working_state + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rcx,%r13), %edx	#, _535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _571, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edi, 364(%rsp)	# _571, MEM[(uint32_t *)&working_state + 44B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %eax	#, _573, tmp2281
	movl	%eax, 344(%rsp)	# tmp2281, MEM[(uint32_t *)&working_state + 24B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %eax	# %sfp, _653
	xorl	%edx, %eax	# _535, _653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _537, _538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %esi	#, _540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %ecx	# _540, _542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _542, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %edx	# _543, _545
	movl	%edx, 328(%rsp)	# _545, MEM[(uint32_t *)&working_state + 8B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edx, %eax	# _545, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %edi	# %sfp, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _547, _548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _548, _550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	168(%rsp), %r9d	# %sfp, _655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 372(%rsp)	# _548, MEM[(uint32_t *)&working_state + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %ecx	# _550, _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 352(%rsp)	# _550, MEM[(uint32_t *)&working_state + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%rdi), %esi	#, _514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:70:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movabsq	$1125899906842623, %r12	#, tmp2295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r14d	# _514, _516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %eax	#, _552, tmp2286
	movl	%eax, 348(%rsp)	# tmp2286, MEM[(uint32_t *)&working_state + 28B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %eax	#, _516, _517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%r9), %ecx	#, _519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ecx, %edi	# _519, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edx	#, _679, _522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %esi	# _522, _524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %eax	# _524, _526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, 332(%rsp)	# _524, MEM[(uint32_t *)&working_state + 12B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:69:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	movabsq	$1125882995408895, %rsi	#, tmp2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _526, _527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 376(%rsp)	# _527, MEM[(uint32_t *)&working_state + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %eax	# _519, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%eax, %edx	# _529, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%eax, 356(%rsp)	# _529, MEM[(uint32_t *)&working_state + 36B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %eax	#, _531, tmp2291
	movl	%eax, 336(%rsp)	# tmp2291, MEM[(uint32_t *)&working_state + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:125:         working_state[i] += ctx_key.state[i];
	vpaddd	320(%rsp), %zmm11, %zmm0	# MEM <vector(16) unsigned int> [(unsigned int *)&working_state], _64, vect__3.143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:132:     poly_ctx.r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413247, %rax	#, tmp2292
	movabsq	$1152921487695413244, %rdx	#,
	vmovq	%xmm0, %rcx	# _94, _94
	vpextrq	$1, %xmm0, %rbx	# _94, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:125:         working_state[i] += ctx_key.state[i];
	vmovdqa32	%zmm0, 320(%rsp)	# vect__3.143, MEM <vector(16) unsigned int> [(unsigned int *)&working_state]
	vextracti32x4	$1, %zmm0, %xmm16	#, vect__3.143, _92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:132:     poly_ctx.r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	andq	%rbx, %rdx	# _94, _4
	andq	%rcx, %rax	# _94, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:135:         poly_ctx.accumulator[i] = 0;
	vpxor	%xmm0, %xmm0, %xmm0	# tmp3263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:69:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	xorl	%edi, %edi	#
	andq	%rdi, %rbx	#, _94
	andq	%rsi, %rcx	# tmp2293, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:70:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%rdx, %rdi	# _4, _5676
	movq	%rax, %rsi	# _4, _5676
	shrdq	$50, %rdx, %rsi	#, _5676, _5676
	shrq	$50, %rdi	#, _5676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:70:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	xorl	%r13d, %r13d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:71:     unsigned __int128 r2 = (poly_ctx->r >> 100);
	movq	%rdx, %r9	# _4, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	movq	24(%rsp), %rax	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:70:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	andq	%r12, %rsi	# tmp2295, _5676
	andq	%r13, %rdi	#, _5676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:71:     unsigned __int128 r2 = (poly_ctx->r >> 100);
	shrq	$36, %r9	#, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:69:     unsigned __int128 r0 = poly_ctx->r & MASK50;
	movq	%rcx, 128(%rsp)	# _94, %sfp
	movq	%rbx, 136(%rsp)	# _94, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:70:     unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
	movq	%rsi, 112(%rsp)	# _5676, %sfp
	movq	%rdi, 120(%rsp)	# _5676, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:71:     unsigned __int128 r2 = (poly_ctx->r >> 100);
	movq	%r9, 176(%rsp)	# _5678, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:135:         poly_ctx.accumulator[i] = 0;
	vmovdqa	%xmm0, 528(%rsp)	# tmp3263, poly_ctx.accumulator[3]
	vmovdqa	%xmm0, 544(%rsp)	# tmp3263, poly_ctx.accumulator[4]
	vmovdqa	%xmm0, 560(%rsp)	# tmp3263, poly_ctx.accumulator[5]
	vmovdqa	%xmm0, 576(%rsp)	# tmp3263, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	cmpq	$15, %rax	#, aad_len
	jbe	.L32	#,
	shrq	$4, %rax	#, _5618
	vmovq	%rsi, %xmm1	# _5676, _5677
	xorl	%r10d, %r10d	# poly_ctx_accumulator_I_lsm.122
	xorl	%r11d, %r11d	# poly_ctx_accumulator_I_lsm.122
	leaq	-1(%rax), %rdx	#, _5807
	salq	$4, %rax	#, _5805
	vpinsrq	$1, %rdi, %xmm1, %xmm1	#, _5676, _5677, _5677
	xorl	%esi, %esi	# poly_ctx_accumulator_I_lsm.123
	addq	%r15, %rax	# aad, _5804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rdx, 184(%rsp)	# _5807, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:139:     const uint8_t *aad_ptr = aad;
	movq	%r15, %r8	# aad, aad_ptr
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	xorl	%edi, %edi	# poly_ctx_accumulator_I_lsm.123
	movq	%rax, 208(%rsp)	# _5804, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vmovq	%r10, %xmm7	# poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
	movq	128(%rsp), %rcx	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm2, %xmm2, %xmm2	# poly_ctx_accumulator_I_lsm.124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r15, 168(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm4, %xmm4, %xmm4	# poly_ctx_accumulator_I_lsm.121
	vpxor	%xmm12, %xmm12, %xmm12	# poly_ctx_accumulator_I_lsm.113
	vpxor	%xmm6, %xmm6, %xmm6	# poly_ctx_accumulator_I_lsm.112
	vpxor	%xmm0, %xmm0, %xmm0	# poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
	vmovdqa	%xmm1, 192(%rsp)	# _5677, %sfp
	.p2align 4
	.p2align 3
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:52:     memcpy(&n, ptr, sizeof(n));
	movq	(%r8), %rax	# MEM <uint128_t> [(char * {ref-all})aad_ptr_3038], _680
	movq	8(%r8), %rdx	# MEM <uint128_t> [(char * {ref-all})aad_ptr_3038], _680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rax, %r10	# _680, m0_681
	movq	%rdx, %r11	# _680, m0_681
	andq	%r12, %r10	# tmp2295, m0_681
	andq	%r13, %r11	#, m0_681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	movq	%r10, %r14	# m0_681, m0_681
	vmovq	%xmm0, %r10	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
	movq	%r11, %r15	# m0_681, m0_681
	addq	%r14, %r10	# m0_681, poly_ctx_accumulator_I_lsm.111
	vpextrq	$1, %xmm0, %r11	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
	adcq	%r15, %r11	# m0_681, poly_ctx_accumulator_I_lsm.111
	vmovq	%r10, %xmm0	# poly_ctx_accumulator_I_lsm.111, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r10	# _680, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_684, m2_684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, poly_ctx_accumulator_I_lsm.111, _687, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r10	#, _682, _682
	movq	%rdx, %r11	# _680, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r12, %r10	# tmp2295, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r11	#, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r13, %r11	#, _682
	vmovq	%r10, %xmm8	# _682, m1_683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm0, %r10	# _687, _4249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpinsrq	$1, %r11, %xmm8, %xmm8	#, _682, m1_683, m1_683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r11	# _687, _4249
	shrdq	$50, %r11, %r10	#, _4249, _4249
	shrq	$50, %r11	#, _4249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r14	# _4249, _4249
	vmovq	%xmm8, %r10	# m1_683, m1_683
	movq	%r11, %r15	# _4249, _4249
	addq	%r14, %r10	# _4249, m1_683
	vpextrq	$1, %xmm8, %r11	# m1_683, m1_683
	adcq	%r15, %r11	# _4249, m1_683
	movq	%r10, %r14	# m1_683, _791
	vmovq	%xmm6, %r10	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
	addq	%r14, %r10	# _791, poly_ctx_accumulator_I_lsm.112
	movq	%r11, %r15	# m1_683, _791
	vpextrq	$1, %xmm6, %r11	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
	adcq	%r15, %r11	# _791, poly_ctx_accumulator_I_lsm.112
	vmovq	%r10, %xmm6	# poly_ctx_accumulator_I_lsm.112, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_684
	xorl	%edx, %edx	# m2_684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %r10	# _687, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, poly_ctx_accumulator_I_lsm.112, _4250, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm0, %r11	# _687, _687
	andq	%r12, %r10	# tmp2295, _687
	andq	%r13, %r11	#, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	$268435456, %rax	#, _1017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm0	# _687, _4253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm6, %r10	# _4250, _4260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	$0, %rdx	#, _1017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, _687, _4253, _4253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %r11	# _4250, _4260
	shrdq	$50, %r11, %r10	#, _4260, _4260
	shrq	$50, %r11	#, _4260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _4260, _3026
	vmovq	%xmm12, %r10	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	adcq	%r11, %rdx	# _4260, _3026
	addq	%r10, %rax	# poly_ctx_accumulator_I_lsm.113, _4261
	vpextrq	$1, %xmm12, %r11	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm6, %r10	# _4250, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdx	# poly_ctx_accumulator_I_lsm.113, _4261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm6, %r11	# _4250, _4250
	andq	%r12, %r10	# tmp2295, _4250
	andq	%r13, %r11	#, _4250
	vmovq	%r10, %xmm6	# _4250, _4264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r10	# _4261, _4271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _4250, _4264, _4264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r10	#, _4271, _4271
	movq	%rdx, %r11	# _4261, _4271
	shrq	$50, %r11	#, _4271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r14	# _4271, _4271
	vmovq	%xmm4, %r10	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
	addq	%r14, %r10	# _4271, poly_ctx_accumulator_I_lsm.121
	movq	%r11, %r15	# _4271, _4271
	vpextrq	$1, %xmm4, %r11	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
	adcq	%r15, %r11	# _4271, poly_ctx_accumulator_I_lsm.121
	vmovq	%r10, %xmm4	# poly_ctx_accumulator_I_lsm.121, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4261
	andq	%r13, %rdx	#, _4261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, poly_ctx_accumulator_I_lsm.121, _4272, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm1	# _4261, _4275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm7, %r10	# poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _4261, _4275, _4275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# _4272, _4282
	vpextrq	$1, %xmm4, %rdx	# _4272, _4282
	shrdq	$50, %rdx, %rax	#, _4282, _4282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm7, %r11	# poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _4282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4282, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %rax	# _4272, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r11	# _4282, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4272
	vpextrq	$1, %xmm4, %rdx	# _4272, _4272
	andq	%r13, %rdx	#, _4272
	vmovq	%rax, %xmm4	# _4272, _4286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rax	# _4283, _4293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4272, _4286, _4286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rax	#, _4293, _4293
	movq	%r11, %rdx	# _4283, _4293
	shrq	$50, %rdx	#, _4293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _4293, _4294
	adcq	%rdx, %rdi	# _4293, _4294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4294, _4304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4304, _4304
	movq	%rdi, %rdx	# _4294, _4304
	shrq	$50, %rdx	#, _4304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r14	# _4304, _4304
	vmovq	%xmm2, %rax	# poly_ctx_accumulator_I_lsm.124, poly_ctx_accumulator_I_lsm.124
	addq	%r14, %rax	# _4304, poly_ctx_accumulator_I_lsm.124
	movq	%rdx, %r15	# _4304, _4304
	vpextrq	$1, %xmm2, %rdx	# poly_ctx_accumulator_I_lsm.124, poly_ctx_accumulator_I_lsm.124
	adcq	%r15, %rdx	# _4304, poly_ctx_accumulator_I_lsm.124
	vmovq	%rax, %xmm2	# poly_ctx_accumulator_I_lsm.124, _4305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, _4294
	andq	%r13, %rdi	#, _4294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, poly_ctx_accumulator_I_lsm.124, _4305, _4305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm0, %rdx	# _4253, tmp3481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm7	# _4294, _4308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	192(%rsp), %rsi	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%rcx, %rax, %rdx	# _5675, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm7, %xmm7	#, _4294, _4308, _4308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%rax, %xmm14	# p0, p0
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _4253, tmp3483
	mulx	%rsi, %rax, %rdx	# _5677, _707, _707
	vmovq	%rax, %xmm10	# _707, _707
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _707, _707, _707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rdx	# _4264, tmp3485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%rcx, %r14, %r15	# _5675, _709, _709
	vmovq	%xmm10, %rax	# _707, _707
	vpextrq	$1, %xmm10, %rdx	# _707, _707
	addq	%r14, %rax	# _709, _707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%rsi, %r14	# _5677, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	adcq	%r15, %rdx	# _709, _707
	vmovq	%rax, %xmm10	# _707, p1
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _707, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _4253, tmp3489
	mulx	%r9, %rax, %rdx	# _5678, _711, _711
	vmovq	%rax, %xmm8	# _711, _711
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _711, _711, _711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rdx	# _4264, tmp3491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rsi, %rsi, %rdi	# _5677, _712, _712
	vmovq	%xmm8, %rax	# _711, _711
	vpextrq	$1, %xmm8, %rdx	# _711, _711
	addq	%rsi, %rax	# _712, _711
	adcq	%rdi, %rdx	# _712, _711
	vmovq	%rax, %xmm8	# _711, _713
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _711, _713, _713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm1, %rdx	# _4275, tmp4575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rcx, %rsi, %rdi	# _5675, _715, _715
	vmovq	%xmm8, %rax	# _713, _713
	vpextrq	$1, %xmm8, %rdx	# _713, _713
	addq	%rsi, %rax	# _715, _713
	adcq	%rdi, %rdx	# _715, _713
	vmovq	%rax, %xmm8	# _713, p2
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _713, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm6, %rdx	# _4264, tmp3498
	mulx	%r9, %rax, %rdx	# _5678, _717, _717
	vmovq	%rax, %xmm18	# _717, _717
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _717, _717, _717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm1, %rdx	# _4275, tmp4574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r14, %rsi, %rdi	# _5677, _718, _718
	vmovq	%xmm18, %rax	# _717, _717
	vpextrq	$1, %xmm18, %rdx	# _717, _717
	addq	%rsi, %rax	# _718, _717
	adcq	%rdi, %rdx	# _718, _717
	vmovq	%rax, %xmm18	# _717, _719
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _717, _719, _719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rdx	# _4286, tmp3503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%rcx, %rsi, %rdi	# _5675, _721, _721
	vmovq	%xmm18, %rax	# _719, _719
	vpextrq	$1, %xmm18, %rdx	# _719, _719
	addq	%rsi, %rax	# _721, _719
	adcq	%rdi, %rdx	# _721, _719
	vmovq	%rax, %xmm18	# _719, p3
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _719, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm1, %rdx	# _4275, tmp4573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r9, %rsi, %rdi	# _5678, _723, _723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm4, %rdx	# _4286, tmp3507
	mulx	%r14, %rax, %rdx	# _5677, _724, _724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rax, %rsi	# _724, _725
	adcq	%rdx, %rdi	# _724, _725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rdx	# _4297, tmp3510
	mulx	%rcx, %rax, %rdx	# _5675, _727, _727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rsi, %rax	# _725, _727
	adcq	%rdi, %rdx	# _725, _727
	vmovq	%rax, %xmm20	# _727, p4
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _727, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm4, %rdx	# _4286, tmp3512
	mulx	%r9, %rsi, %rdi	# _5678, _729, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r10, %rdx	# _4297, tmp3514
	mulx	%r14, %rax, %rdx	# _5677, _730, _730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %rsi	# _730, _731
	adcq	%rdx, %rdi	# _730, _731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm7, %rdx	# _4308, tmp3517
	mulx	%rcx, %rax, %rdx	# _5675, _733, _733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %rsi	# _733, _731
	adcq	%rdx, %rdi	# _733, _731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %rdx	# _4297, tmp3519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%rsi, %xmm1	# _731, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%r9, %r10, %r11	# _5678, _735, _735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm7, %rdx	# _4308, tmp3521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vpinsrq	$1, %rdi, %xmm1, %xmm1	#, _731, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%r14, %rax, %rdx	# _5677, _736, _736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r10, %rax	# _735, _736
	adcq	%r11, %rdx	# _735, _736
	vmovq	%rax, %xmm22	# _736, _737
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, _736, _737, _737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm2, %rdx	# _4305, tmp3523
	mulx	%rcx, %r10, %r11	# _5675, _739, _739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm22, %rax	# _737, _737
	vpextrq	$1, %xmm22, %rdx	# _737, _737
	addq	%r10, %rax	# _739, _737
	adcq	%r11, %rdx	# _739, _737
	vmovq	%rax, %xmm22	# _737, p6
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, _737, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm7, %rdx	# _4308, tmp3525
	mulx	%r9, %rsi, %rdi	# _5678, _741, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm2, %rdx	# _4305, tmp3526
	mulx	%r14, %r10, %r11	# _5677, _742, _742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	mulx	%r9, %rax, %rdx	# _5678, _41, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r10, %rsi	# _742, p7_743
	adcq	%r11, %rdi	# _742, p7_743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%rsi, %r10	# p7_743, tmp2344
	movq	%rdi, %r11	# p7_743,
	salq	$3, %r10	#, tmp2344
	shldq	$3, %rsi, %r11	#, tmp2344,
	subq	%rsi, %r10	# p7_743, tmp2345
	sbbq	%rdi, %r11	# p7_743,
	shldq	$4, %r10, %r11	#, tmp2346,
	salq	$4, %r10	#, tmp2346
	addq	%r10, %rsi	# tmp2346, _745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vmovq	%xmm14, %r10	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%r11, %rdi	#, _745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	addq	%rsi, %r10	# _745, p0
	vpextrq	$1, %xmm14, %r11	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rax, %rsi	# _41, tmp2350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%rdi, %r11	# _745, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rdx, %rdi	# _41,
	salq	$3, %rsi	#, tmp2350
	shldq	$3, %rax, %rdi	#, tmp2350,
	subq	%rax, %rsi	# _41, tmp2351
	sbbq	%rdx, %rdi	# _41,
	shldq	$4, %rsi, %rdi	#, tmp2352,
	salq	$4, %rsi	#, tmp2352
	addq	%rax, %rsi	# _41, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	vmovq	%xmm10, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# _41, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%rax, %rsi	# p1, p1
	vpextrq	$1, %xmm10, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r10, %rax	# p0, _749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r11, %rdx	# p0, _749
	shrdq	$50, %r11, %rax	#, _749, _749
	shrq	$50, %rdx	#, _749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rsi, %rax	# p1, _749
	adcq	%rdi, %rdx	# p1, _749
	vmovq	%rax, %xmm6	# _749, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm8, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _749, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdi	# p1, _752
	vmovq	%xmm6, %rsi	# p1, _752
	shrdq	$50, %rdi, %rsi	#, _752, _752
	shrq	$50, %rdi	#, _752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %rsi	# p2, p2
	adcq	%rdx, %rdi	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%rsi, %rax	# p2, _755
	shrdq	$50, %rdi, %rax	#, _755, _755
	movq	%rdi, %rdx	# p2, _755
	shrq	$50, %rdx	#, _755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%rax, %r14	# _755, _755
	vmovq	%xmm18, %rax	# p3, p3
	addq	%r14, %rax	# _755, p3
	movq	%rdx, %r15	# _755, _755
	vpextrq	$1, %xmm18, %rdx	# p3, p3
	adcq	%r15, %rdx	# _755, p3
	vmovq	%rax, %xmm4	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrdq	$50, %rdx, %rax	#, _758, _758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, p3, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrq	$50, %rdx	#, _758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rax, %r14	# _758, _758
	vmovq	%xmm20, %rax	# p4, p4
	movq	%rdx, %r15	# _758, _758
	addq	%r14, %rax	# _758, p4
	vpextrq	$1, %xmm20, %rdx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm1, %r14	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	adcq	%r15, %rdx	# _758, p4
	vmovq	%rax, %xmm8	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm1, %r15	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrdq	$50, %rdx, %rax	#, _761, _761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrq	$50, %rdx	#, _761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rax, %r14	# _761, p5
	adcq	%rdx, %r15	# _761, p5
	vmovq	%r14, %xmm1	# p5, p5
	vpinsrq	$1, %r15, %xmm1, %xmm1	#, p5, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %rdx	# p5, _764
	vmovq	%xmm1, %rax	# p5, _764
	shrdq	$50, %rdx, %rax	#, _764, _764
	shrq	$50, %rdx	#, _764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rax, %r14	# _764, _764
	vmovq	%xmm22, %rax	# p6, p6
	movq	%rdx, %r15	# _764, _764
	addq	%r14, %rax	# _764, p6
	vpextrq	$1, %xmm22, %rdx	# p6, p6
	adcq	%r15, %rdx	# _764, p6
	vmovq	%rax, %xmm2	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%r12, %r10	# tmp2295, _751
	andq	%r13, %r11	#, _751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shrdq	$50, %rdx, %rax	#, _767, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, p6, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rax, %rdx	# _767, tmp3554
	movl	$113, %eax	#, tmp3555
	mulx	%rax, %rax, %rdx	# tmp3555, _768, _768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %rax	# _751, _768
	adcq	%r11, %rdx	# _751, _768
	vmovq	%rax, %xmm0	# _768, _769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _768, _769, _769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r12, %rax	# tmp2295, p1
	vpextrq	$1, %xmm6, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r11	# _769, _4183
	vmovq	%xmm0, %r10	# _769, _4183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r13, %rdx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r10	#, _4183, _4183
	shrq	$50, %r11	#, _4183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _4183, _754
	adcq	%r11, %rdx	# _4183, _754
	vmovq	%rax, %xmm6	# _754, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r12, %rsi	# tmp2295, _757
	andq	%r13, %rdi	#, _757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _754, _4184, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %rax	# _769, _769
	vpextrq	$1, %xmm0, %rdx	# _769, _769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %r11	# _4184, _4194
	vmovq	%xmm6, %r10	# _4184, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _769
	andq	%r13, %rdx	#, _769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r10	#, _4194, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm0	# _769, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm6, %rax	# _4184, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r10	# _757, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _769, poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
	vpextrq	$1, %xmm6, %rdx	# _4184, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %r11	# _757, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4184
	andq	%r13, %rdx	#, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _4195, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm6	# _4184, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm4, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %rdi	# _4195, _4205
	shrdq	$50, %r11, %rsi	#, _4205, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r12, %rax	# tmp2295, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _4184, poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r13, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _760, _4206
	adcq	%rdx, %rdi	# _760, _4206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4195
	andq	%r13, %r11	#, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4206, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm12	# _4195, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm8, %r10	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4216, _4216
	movq	%rdi, %rdx	# _4206, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm12, %xmm12	#, _4195, poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r12, %r10	# tmp2295, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm8, %r11	# p4, p4
	andq	%r13, %r11	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4216, _4217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm1, %rax	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r11	# _4216, _4217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, _4206
	andq	%r13, %rdi	#, _4206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r12, %rax	# tmp2295, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm4	# _4206, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _4217, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rsi	#, _4227, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _4206, poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %rdi	# _4217, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r13, %rdx	#, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _766, _4228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm2, %rax	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rdi	# _766, _4228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r12, %rax	# tmp2295, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r13, %r11	#, _4217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm7	# _4217, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r10	# p6, _770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4228, _4238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r13, %rdx	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4238, _4238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, _4217, poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r11	# p6, _770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %rdx	# _4228, _4238
	shrq	$50, %rdx	#, _4238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4238, _770
	adcq	%rdx, %r11	# _4238, _770
	vmovq	%r10, %xmm2	# _770, poly_ctx_accumulator_I_lsm.124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, poly_ctx_accumulator_I_lsm.123
	andq	%r13, %rdi	#, poly_ctx_accumulator_I_lsm.123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _770, poly_ctx_accumulator_I_lsm.124, poly_ctx_accumulator_I_lsm.124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:143:         aad_ptr += 16;
	addq	$16, %r8	#, aad_ptr
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	cmpq	208(%rsp), %r8	# %sfp, aad_ptr
	jne	.L6	#,
	movq	184(%rsp), %rdx	# %sfp, _5807
	vpextrq	$1, %xmm7, %r11	# poly_ctx_accumulator_I_lsm.122, poly_ctx_accumulator_I_lsm.122
	movq	168(%rsp), %r15	# %sfp, aad
	movq	%rsi, 560(%rsp)	# poly_ctx_accumulator_I_lsm.123, poly_ctx.accumulator[5]
	movq	24(%rsp), %rax	# %sfp, remaining_aad
	movq	%r11, 552(%rsp)	# poly_ctx_accumulator_I_lsm.122, poly_ctx.accumulator[4]
	movq	%rdi, 568(%rsp)	# poly_ctx_accumulator_I_lsm.123, poly_ctx.accumulator[5]
	salq	$4, %rdx	#, _5636
	andl	$15, %eax	#, remaining_aad
	leaq	16(%r15,%rdx), %r15	#, aad
	vmovdqa	%xmm4, 528(%rsp)	# poly_ctx_accumulator_I_lsm.121, poly_ctx.accumulator[3]
	vmovq	%xmm7, 544(%rsp)	# poly_ctx_accumulator_I_lsm.122, poly_ctx.accumulator[4]
	vmovdqa	%xmm2, 576(%rsp)	# poly_ctx_accumulator_I_lsm.124, poly_ctx.accumulator[6]
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:146:     if (remaining_aad > 0) {
	testq	%rax, %rax	# remaining_aad
	jne	.L71	#,
.L7:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:157:     while (remaining_ptxt > 0) {
	movq	16(%rsp), %r14	# %sfp, ptxt_size
	testq	%r14, %r14	# ptxt_size
	je	.L14	#,
	valignd	$7, %ymm13, %ymm13, %ymm9	#, _59, _5679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	316(%rsp), %esi	# ctx_key.state[15], pretmp_4648
	vpextrd	$3, %xmm13, %edi	#, tmp2526, _5680
	vpextrd	$1, %xmm13, 108(%rsp)	#, tmp2526, %sfp
	valignd	$6, %ymm13, %ymm13, %ymm11	#, _59, _5684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	1797285236(%rdi), %eax	#, _4647
	movl	%edi, 40(%rsp)	# _5680, %sfp
	vmovdqa	528(%rsp), %xmm10	# poly_ctx.accumulator[3], poly_ctx_accumulator_I_lsm.114
	vextracti32x4	$1, %ymm13, %xmm7	#, _59, _5682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%esi, %edx	# pretmp_4648, _4650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%esi, 104(%rsp)	# pretmp_4648, %sfp
	vmovdqa	544(%rsp), %xmm4	# poly_ctx.accumulator[4], poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %edx	# _4647, _4650
	vmovd	%xmm13, 160(%rsp)	# _5681, %sfp
	vmovdqa	560(%rsp), %xmm8	# poly_ctx.accumulator[5], poly_ctx_accumulator_I_lsm.116
	vmovdqa	576(%rsp), %xmm14	# poly_ctx.accumulator[6], poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %r8d	#, _4650, _4651
	movl	108(%rsp), %edx	# %sfp, _5685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:154:     size_t remaining_ptxt = ptxt_size;
	movq	%r14, 168(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	$1, 164(%rsp)	#, %sfp
	vmovdqa	.LC0(%rip), %xmm1	#, tmp3257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm9, %esi	# _5679, _5679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	857760878(%rdx), %ecx	#, _4684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm2	#, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%rsi), %r9d	#, _4652
	vmovd	%xmm11, %ebx	# _5684, _5684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %edi	# _4652, _4653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %r10d	#, _4653, _4654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%r10), %r15d	#, _4655
	vmovd	%xmm13, %eax	# tmp2526, _5681
	vpextrd	$2, %xmm13, %edi	#, tmp2526, _5683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	$1634760805, %eax	#, _4660
	leal	2036477234(%rdi), %esi	#, _4667
	movl	%edi, 36(%rsp)	# _5683, %sfp
	valignd	$5, %ymm13, %ymm13, %ymm13	#, _59, _5686
	movl	%eax, 96(%rsp)	# _4660, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	312(%rsp), %eax	# ctx_key.state[14], pretmp_4668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r15d, 100(%rsp)	# _4655, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%eax, 92(%rsp)	# pretmp_4668, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %eax	# _4667, _4670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4670, _4671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %r11d	#, _4674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %edi	# _4674, _4675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %ebx	#, _4675, _4676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ebx, %esi	# _4676, _4677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %eax	# _4677, _4678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm13, %edi	# _5686, _5686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r13d	#, _4678, _4679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	308(%rsp), %eax	# ctx_key.state[13], pretmp_4685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r13d, 88(%rsp)	# _4679, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%eax, 84(%rsp)	# pretmp_4685, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _4684, _4687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4687, _4688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edi	# _4688, _4691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %edx	# _4691, _4692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _4692, _4693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %ecx	# _4693, _4694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ecx, %eax	# _4694, _4695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _4695, _4696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdi,%rax), %r12d	#, _4697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r15d, %edi	# _4655, _4698
	xorl	%r8d, %edi	# _4651, _4698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %edx	# _4697, _4710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 80(%rsp)	# _4697, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _4698, _4699
	movl	%edi, 76(%rsp)	# _4699, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %edi	# _4652, _4700
	movl	%edi, 72(%rsp)	# _4700, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _4654, _4701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _4701, _4702
	movl	%edi, 68(%rsp)	# _4702, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %edi	# _4677, _4703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %eax	# _4703, _4704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%edi, 64(%rsp)	# _4703, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4704, _4705
	movl	%eax, 60(%rsp)	# _4705, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r11,%r13), %eax	#, _4706
	movl	%eax, 56(%rsp)	# _4706, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %eax	# _4676, _4707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _4707, _4708
	movl	%eax, 52(%rsp)	# _4708, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %eax	# _4694, _4709
	movl	%eax, 48(%rsp)	# _4709, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %eax	#, _4710, _4711
	movl	%eax, 44(%rsp)	# _4711, %sfp
	.p2align 4
	.p2align 3
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	96(%rsp), %edi	# %sfp, _4660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm7, %ebx	# _5682, _5682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	76(%rsp), %edx	# %sfp, _1095
	movl	164(%rsp), %eax	# %sfp, _1179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	160(%rsp), %r13d	# %sfp, _1184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	56(%rsp), %ecx	# %sfp, _4706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	52(%rsp), %r11d	# %sfp, _1079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %eax	# _4660, _1179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	80(%rsp), %r15d	# %sfp, _4697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1179, _1180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %r14d	#, _1182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _1182, _1184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1184, _1185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	0(%r13,%rdi), %r9d	#, _1187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	44(%rsp), %edi	# %sfp, _4711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1187, _1189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _4711, _1093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1189, _1190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _1190, _1192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _1093, _1095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _1192, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1095, _1096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdx,%rcx), %r10d	#, _1098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	48(%rsp), %ecx	# %sfp, _4709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1194, _1195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1098, _1100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1100, _1101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1101, _1103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _4709, _1074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _1103, _1105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1074, _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %esi	#, _1105, _1106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	72(%rsp), %edx	# %sfp, _4700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 192(%rsp)	# _1106, %sfp
	addl	%esi, %r10d	# _1106, _1108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1108, _1110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edx	# _1075, _1077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1110, _1111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edx, %r11d	# _1077, _1079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %esi	#, _1079, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rcx), %r12d	#, _1082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	68(%rsp), %r11d	# %sfp, _1058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1082, _1084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1084, _1085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdx,%rax), %ecx	#, _1087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	60(%rsp), %edx	# %sfp, _4705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%ecx, 208(%rsp)	# _1087, %sfp
	xorl	%ecx, %esi	# _1087, _1089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r14d	# _4705, _1056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1089, _1090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r11d	# _1056, _1058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %ecx	#, _1058, _1059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	64(%rsp), %r11d	# %sfp, _4703
	leal	(%rcx,%r11), %ebx	#, _1061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1061, _1063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r8d	#, _1063, _1064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	100(%rsp), %edx	# %sfp, _4655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r14d	# _1064, _1066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %ecx	# _1066, _1068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	0(%r13,%rdx), %r11d	#, _1030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	88(%rsp), %edx	# %sfp, _1032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1068, _1069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1030, _1032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1032, _1033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1033, _1035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1035, _1037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1037, _1038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r11d	# _1038, _1040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1040, _1042
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1042, _1043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1043, _1045
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1045, _1047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1047, _1048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1048, _1345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1345, _1347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1347, _1348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _1348, _1350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _1350, _1352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1111, _1324
	addl	%ecx, %r11d	# _1069, _1282
	addl	%esi, %ebx	# _1090, _1303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1324, _1326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1352, _1353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _1353, _1355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1303, _1305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1326, _1327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1327, _1329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1355, _1357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1305, _1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1329, _1331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1357, _1358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _1358, _1360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1306, _1308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1331, _1332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1332, _1334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _1360, _1362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1308, _1310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1334, _1336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _1360, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r14d	#, _1362, _1363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1310, _1311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1336, _1337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%r8), %r13d	#, _1339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r15d	# %sfp, _1106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1311, _1313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _1339, %sfp
	xorl	%r13d, %edi	# _1339, _1341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1313, _1315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r15d	# _1282, _1106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1341, _1342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1342, _1261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1315, _1316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r15d, %r13d	#, _1106, _1285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1316, _1318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1318, _1320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _1285, _1287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1320, _1321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1287, _1289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1289, _1290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1290, _1292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r13d	# _1292, _1294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1294, _1295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _1295, _1297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _1261, _1263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1263, _1264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r10d	# _1264, _1266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1297, _1299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1266, _1268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1299, _1300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1268, _1269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1269, _1271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1321, _1240
	addl	%ecx, %ebx	# _1300, _1219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1240, _1242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _1271, _1273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1219, _1221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1363, _1198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1242, _1243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1243, _1245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1273, _1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1221, _1222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1245, _1247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 192(%rsp)	# _1274, %sfp
	addl	%r13d, %r10d	# _1274, _1276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1198, _1200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1247, _1248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1248, _1250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1200, _1201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1276, _1278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1250, _1252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1278, _1279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1252, _1253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1253, _1255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1255, %sfp
	xorl	%r15d, %esi	# _1255, _1257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	144(%rsp), %r15d	# %sfp, _1360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1257, _1258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%r15), %r13d	#, _1224
	movl	184(%rsp), %r15d	# %sfp, _1339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1224, _1226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1201, _1203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1226, _1227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1227, _1229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1203, _1205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1229, _1231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1205, _1206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1206, _1208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1231, _1232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1232, _1234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1208, _1210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1234, _1236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1210, _1211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1211, _1213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1236, _1237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1213, _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1215, _1216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1216, _1513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1513, _1515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1515, _1516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1516, _1518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1518, _1520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1520, _1521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1521, _1523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1523, _1525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1279, _1492
	addl	%esi, %ebx	# _1258, _1471
	addl	%ecx, %r11d	# _1237, _1450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1492, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1525, _1526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1526, _1528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1471, _1473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1494, _1495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1495, _1497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1528, _1530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1473, _1474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1497, _1499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1530, _1531
	movl	%r14d, 144(%rsp)	# _1531, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1474, _1476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1499, _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1500, _1502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1476, _1478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1502, _1504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1478, _1479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1479, _1481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1504, _1505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%r8), %r14d	#, _1507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1481, _1483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %edi	# _1507, _1509
	movl	%r14d, 184(%rsp)	# _1507, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1483, _1484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1509, _1510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1510, _1429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1484, _1486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1450, _1274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1486, _1488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1452, _1453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1453, _1455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1488, _1489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1455, _1457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1457, _1458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1458, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1460, _1462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1462, _1463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1463, _1465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1429, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1431, _1432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1432, _1434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1465, _1467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1434, _1436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1467, _1468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1436, _1437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1437, _1439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1439, _1441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1441, _1442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1442, _1444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1489, _1408
	addl	%ecx, %ebx	# _1468, _1387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1408, _1410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1442, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1387, _1389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1444, _1446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1410, _1411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1411, _1413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1389, _1390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1390, _1392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1413, _1415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _1531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1392, _1394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1446, _1447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1415, _1416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1416, _1418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1394, _1395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1395, _1397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1418, _1420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1531, _1366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1397, _1399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1420, _1421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1421, _1423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1366, _1368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1399, _1400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1423, _1425
	movl	%r15d, 208(%rsp)	# _1423, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1368, _1369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1400, _1402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1402, _1404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1425, _1426
	rorx	$25, %ecx, %ecx	#, _1404, _1405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1369, _1371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1371, _1531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1373, _1374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1374, _1376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1376, _1378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1378, _1379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1379, _1381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1381, _1383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1383, _1384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1384, _1681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1681, _1683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1683, _1684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1684, _1686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1686, _1688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1688, _1689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1689, _1691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1691, _1693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1693, _1694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1694, _1696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1447, _1660
	addl	%esi, %ebx	# _1426, _1639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1660, _1662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1696, _1698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1405, _1618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1639, _1641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1662, _1663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1663, _1665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1698, _1699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1641, _1642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1665, _1667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _1699, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1642, _1644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1667, _1668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1668, _1670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1644, _1646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1670, _1672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1618, _1442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1646, _1647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1647, _1649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1672, _1673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _1673, _1675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1620, _1621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1649, _1651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _1675, %sfp
	xorl	%r15d, %edi	# _1675, _1677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1651, _1652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1677, _1678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1678, _1597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1652, _1654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1621, _1623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1654, _1656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1623, _1625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1656, _1657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1625, _1626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1626, _1628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1628, _1630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1630, _1631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1631, _1633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1597, _1599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1599, _1600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1600, _1602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1633, _1635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1602, _1604
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1635, _1636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1604, _1605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1605, _1607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1607, _1609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1609, _1610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1610, _1612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1657, _1576
	addl	%ecx, %ebx	# _1636, _1555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1576, _1578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1610, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1555, _1557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1612, _1614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1578, _1579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1579, _1581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1557, _1558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1558, _1560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1581, _1583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _1699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1560, _1562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1614, _1615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1583, _1584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1584, _1586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1562, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1563, _1565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1586, _1588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1699, _1534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1565, _1567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1588, _1589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1589, _1591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1534, _1536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1567, _1568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1591, %sfp
	xorl	%r15d, %esi	# _1591, _1593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1536, _1537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1568, _1570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1570, _1572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1593, _1594
	rorx	$25, %ecx, %ecx	#, _1572, _1573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1537, _1539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1539, _1699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1541, _1542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1542, _1544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1544, _1546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1546, _1547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1547, _1549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1549, _1551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1551, _1552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1552, _1849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1849, _1851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1851, _1852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1852, _1854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1854, _1856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1856, _1857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1857, _1859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1859, _1861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1861, _1862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1862, _1864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1615, _1828
	addl	%esi, %ebx	# _1594, _1807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1828, _1830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1864, _1866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1573, _1786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1807, _1809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1830, _1831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1831, _1833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1866, _1867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1809, _1810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1833, _1835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _1867, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1810, _1812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1835, _1836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1836, _1838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1812, _1814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1838, _1840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1786, _1610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1814, _1815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1815, _1817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1840, _1841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _1841, _1843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1788, _1789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1817, _1819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _1843, %sfp
	xorl	%r15d, %edi	# _1843, _1845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1819, _1820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1845, _1846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1846, _1765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1820, _1822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1789, _1791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1822, _1824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1791, _1793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1824, _1825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1793, _1794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1794, _1796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1796, _1798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1798, _1799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1799, _1801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1765, _1767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1767, _1768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1768, _1770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1801, _1803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1770, _1772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1803, _1804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1772, _1773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1773, _1775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1775, _1777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1777, _1778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1778, _1780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1825, _1744
	addl	%ecx, %ebx	# _1804, _1723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1744, _1746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1778, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1723, _1725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1780, _1782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1746, _1747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1747, _1749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1725, _1726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1726, _1728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1749, _1751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _1867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1728, _1730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1782, _1783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1751, _1752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1752, _1754
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1730, _1731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1731, _1733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1754, _1756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1867, _1702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1733, _1735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1756, _1757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1757, _1759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1702, _1704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1735, _1736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1759, %sfp
	xorl	%r15d, %esi	# _1759, _1761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1704, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1736, _1738
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1738, _1740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1761, _1762
	rorx	$25, %ecx, %ecx	#, _1740, _1741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1705, _1707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1707, _1867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1709, _1710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1710, _1712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1712, _1714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1714, _1715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1715, _1717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1717, _1719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1719, _1720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1720, _2017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2017, _2019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2019, _2020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2020, _2022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2022, _2024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2024, _2025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2025, _2027
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2027, _2029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2029, _2030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2030, _2032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1783, _1996
	addl	%esi, %ebx	# _1762, _1975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1996, _1998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2032, _2034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1741, _1954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1975, _1977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1998, _1999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1999, _2001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2034, _2035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1977, _1978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2001, _2003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _2035, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1978, _1980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2003, _2004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2004, _2006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1980, _1982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2006, _2008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1954, _1778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1982, _1983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1983, _1985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2008, _2009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2009, _2011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1956, _1957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1985, _1987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2011, %sfp
	xorl	%r15d, %edi	# _2011, _2013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1987, _1988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2013, _2014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2014, _1933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1988, _1990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1957, _1959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1990, _1992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1959, _1961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1992, _1993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1961, _1962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1962, _1964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1964, _1966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1966, _1967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1967, _1969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1933, _1935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1935, _1936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1936, _1938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1969, _1971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1938, _1940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1971, _1972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1940, _1941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1941, _1943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1943, _1945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1945, _1946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1946, _1948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1993, _1912
	addl	%ecx, %ebx	# _1972, _1891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1912, _1914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1946, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1891, _1893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1948, _1950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1914, _1915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1915, _1917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1893, _1894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1894, _1896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1917, _1919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _2035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1896, _1898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1950, _1951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1919, _1920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1920, _1922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1898, _1899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1899, _1901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1922, _1924
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2035, _1870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1901, _1903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1924, _1925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1925, _1927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1870, _1872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1903, _1904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1927, %sfp
	xorl	%r15d, %esi	# _1927, _1929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1872, _1873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1904, _1906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1906, _1908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1929, _1930
	rorx	$25, %ecx, %ecx	#, _1908, _1909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1873, _1875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1875, _2035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1877, _1878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1878, _1880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1880, _1882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1882, _1883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1883, _1885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1885, _1887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1887, _1888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1888, _2185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2185, _2187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2187, _2188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2188, _2190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2190, _2192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2192, _2193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2193, _2195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2195, _2197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2197, _2198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2198, _2200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1951, _2164
	addl	%esi, %ebx	# _1930, _2143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2164, _2166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2200, _2202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1909, _2122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2143, _2145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2166, _2167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2167, _2169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2202, _2203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2145, _2146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2169, _2171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _2203, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2146, _2148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2171, _2172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2172, _2174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2148, _2150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2174, _2176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2122, _1946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2150, _2151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2151, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2176, _2177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2177, _2179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2124, _2125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2153, _2155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edi	# _2179, _2181
	movl	%r15d, 184(%rsp)	# _2179, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2155, _2156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2181, _2182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2182, _2101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2156, _2158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2125, _2127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2158, _2160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2127, _2129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2160, _2161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2129, _2130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2130, _2132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2132, _2134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2134, _2135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2135, _2137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2101, _2103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2103, _2104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2104, _2106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2137, _2139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2106, _2108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2139, _2140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2108, _2109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2109, _2111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2111, _2113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2113, _2114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2114, _2116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2161, _2080
	addl	%ecx, %ebx	# _2140, _2059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2080, _2082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2114, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2059, _2061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2116, _2118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2082, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2083, _2085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2061, _2062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2062, _2064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2085, _2087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _2203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2064, _2066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2118, _2119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2087, _2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2088, _2090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2066, _2067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2067, _2069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2090, _2092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2203, _2038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2069, _2071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2092, _2093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2093, _2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2038, _2040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2071, _2072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2095, _2097
	movl	%r15d, 208(%rsp)	# _2095, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2040, _2041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2072, _2074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2074, _2076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2097, _2098
	rorx	$25, %ecx, %ecx	#, _2076, _2077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2041, _2043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2043, _2203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2045, _2046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2046, _2048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2048, _2050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2050, _2051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2051, _2053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2053, _2055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2055, _2056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2056, _2353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2353, _2355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2355, _2356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2356, _2358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2358, _2360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2360, _2361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2361, _2363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2363, _2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2365, _2366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2366, _2368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2119, _2332
	addl	%esi, %ebx	# _2098, _2311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2332, _2334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2368, _2370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2077, _2290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2311, _2313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2334, _2335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2335, _2337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2370, _2371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2313, _2314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2337, _2339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _2371, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2314, _2316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _2114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2339, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2340, _2342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2316, _2318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2342, _2344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2290, _2114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2318, _2319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2319, _2321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2344, _2345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2345, _2347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2292, _2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2321, _2323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2347, %sfp
	xorl	%r15d, %edi	# _2347, _2349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2323, _2324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2349, _2350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2350, _2269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2324, _2326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2293, _2295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2326, _2328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2295, _2297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2328, _2329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2297, _2298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2298, _2300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2300, _2302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2302, _2303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2303, _2305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2269, _2271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2271, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2272, _2274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2305, _2307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2274, _2276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2307, _2308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2276, _2277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2277, _2279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2279, _2281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2281, _2282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2282, _2284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2329, _2248
	addl	%ecx, %ebx	# _2308, _2227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2248, _2250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2282, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2227, _2229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2284, _2286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2250, _2251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2251, _2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2229, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2230, _2232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2253, _2255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _2371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2232, _2234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2286, _2287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2255, _2256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2256, _2258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2234, _2235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2235, _2237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2258, _2260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2371, _2206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2237, _2239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2260, _2261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2261, _2263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2206, _2208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2239, _2240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _2263, %sfp
	xorl	%r15d, %esi	# _2263, _2265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2208, _2209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2240, _2242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2242, _2244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2265, _2266
	rorx	$25, %ecx, %ecx	#, _2244, _2245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2209, _2211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2211, _2371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2213, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2214, _2216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2216, _2218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2218, _2219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2219, _2221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2221, _2223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2223, _2224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2224, _2521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2521, _2523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2523, _2524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2524, _2526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2526, _2528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2528, _2529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2529, _2531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2531, _2533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2533, _2534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2534, _2536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2287, _2500
	addl	%esi, %ebx	# _2266, _2479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2500, _2502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2536, _2538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2245, _2458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2479, _2481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2502, _2503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2503, _2505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2538, _2539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2481, _2482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2505, _2507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 144(%rsp)	# _2539, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2482, _2484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _2282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2507, _2508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2508, _2510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2484, _2486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2510, _2512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2458, _2282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2486, _2487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2487, _2489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2512, _2513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2513, _2515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2460, _2461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2489, _2491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2515, %sfp
	xorl	%r15d, %edi	# _2515, _2517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2491, _2492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2517, _2518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2518, _2437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2492, _2494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2461, _2463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2494, _2496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2463, _2465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2496, _2497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2465, _2466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2466, _2468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2468, _2470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2470, _2471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2471, _2473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2437, _2439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2439, _2440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2440, _2442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2473, _2475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2442, _2444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2475, _2476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2444, _2445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2445, _2447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2447, _2449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2449, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2450, _2452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2497, _2416
	addl	%ecx, %ebx	# _2476, _2395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2416, _2418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2450, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2395, _2397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2452, _2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2418, _2419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2419, _2421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2397, _2398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2398, _2400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2421, _2423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r14d	# %sfp, _2539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2400, _2402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2454, _2455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2423, _2424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2424, _2426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2402, _2403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2403, _2405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2426, _2428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2539, _2374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2405, _2407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2428, _2429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2429, _2431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2374, _2376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2407, _2408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _2431, %sfp
	xorl	%r15d, %esi	# _2431, _2433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2376, _2377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2408, _2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2410, _2412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2433, _2434
	rorx	$25, %ecx, %ecx	#, _2412, _2413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2377, _2379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2379, _2539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2381, _2382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2382, _2384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2384, _2386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2386, _2387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2387, _2389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2389, _2391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2391, _2392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2392, _2689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2689, _2691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2691, _2692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2692, _2694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2694, _2696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2696, _2697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2697, _2699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2699, _2701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2701, _2702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2702, _2704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2455, _2668
	addl	%esi, %ebx	# _2434, _2647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2668, _2670
	xorl	%ebx, %edx	# _2647, _2649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2704, _2706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2413, _2626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2670, _2671
	rorx	$16, %edx, %edx	#, _2649, _2650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2671, _2673
	addl	%edx, %r10d	# _2650, _2652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2673, _2675
	xorl	%r10d, %esi	# _2652, _2654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2706, _2707
	movl	%r14d, 144(%rsp)	# _2707, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2675, _2676
	rorx	$20, %esi, %esi	#, _2654, _2655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2676, _2678
	addl	%esi, %ebx	# _2655, _2657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2657, _2659
	xorl	%r12d, %r8d	# _2678, _2680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r14d	#, _2659, _2660
	rorx	$24, %r8d, %r8d	#, _2680, _2681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2681, _2683
	addl	%r14d, %r10d	# _2660, _2662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %edx	# %sfp, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2683, %sfp
	xorl	%r15d, %edi	# _2683, _2685
	xorl	%r10d, %esi	# _2662, _2664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2685, _2686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2686, _2605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2664, _2665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2626, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2628, _2629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2629, _2631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2631, _2633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2633, _2634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2634, _2636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2636, _2638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2638, _2639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2639, _2641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _2605, _2607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2607, _2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2608, _2610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2641, _2643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2610, _2612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2643, _2644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2612, _2613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2613, _2615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _2615, _2617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%r9d, %xmm5	# _2615, _2615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2617, _2618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2618, _2620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %ebx	# _2644, _2563
	addl	%esi, %r12d	# _2665, _2584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2563, _2565
	xorl	%r12d, %eax	# _2584, _2586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2620, _2622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2565, _2566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2566, _2568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2586, _2587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2587, _2589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2568, _2570
	xorl	%r15d, %esi	# _2589, _2591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2622, _2623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	108(%rsp), %edi	# %sfp, tmp3100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2570, _2571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%rcx), %r9d	#, _2573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2591, _2592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2592, _2594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %ebx	# %sfp, _2707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r8d	# _2573, _2575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%r9d, %xmm3	# _2573, _2573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r9d	# %sfp, _2683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%edi, 340(%rsp)	# tmp3100, working_state[5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2594, _2596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2575, _2576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vmovd	%xmm7, %edi	# _5682, _5682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ebx, %r11d	# _2707, _2542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2576, _2578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2596, _2597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpinsrd	$1, %r12d, %xmm5, %xmm5	# _2594, _2615, tmp3092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2542, _2544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2597, _2599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2578, _2580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	%edi, %r13d	# _5682, tmp3107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2544, _2545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r9d	# _2545, _2547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vmovd	%xmm13, %edi	# _5686, _5686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2599, _2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %ebx	# _2547, _2707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2601, _2602
	rorx	$25, %ecx, %ecx	#, _2580, _2581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	36(%rsp), %esi	# %sfp, tmp3103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %ebx	#, _2549, _2550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ebx, %r11d	# _2550, _2552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	40(%rsp), %ecx	# %sfp, tmp3106
	movl	%esi, 344(%rsp)	# tmp3103, working_state[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2552, _2554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpinsrd	$1, %r11d, %xmm3, %xmm3	# _2552, _2573, tmp3091
	movl	%ecx, 348(%rsp)	# tmp3106, working_state[7]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movl	$64, %ecx	#, tmp3278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2554, _2555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r9d	# _2555, _2557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpunpcklqdq	%xmm3, %xmm5, %xmm3	# tmp3091, tmp3092, _5820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %ebx	# _2557, _2559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	%edi, %r9d	# _5686, tmp3108
	vmovd	%xmm11, %edi	# _5684, _5684
	addl	%edi, %r10d	# _5684, tmp3109
	vpaddd	%xmm1, %xmm3, %xmm3	# tmp3257, _5820, vect__3990.158_5821
	vmovd	%xmm9, %edi	# _5679, _5679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ebx, %r11d	#, _2559, _2560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	160(%rsp), %r11d	# %sfp, tmp3097
	addl	%edi, %r15d	# _5679, tmp3110
	vmovdqa	%xmm3, 320(%rsp)	# vect__3990.158_5821, MEM <vector(4) unsigned int> [(unsigned int *)&working_state]
	movl	%r11d, 336(%rsp)	# tmp3097, working_state[4]
	movl	%r13d, 352(%rsp)	# tmp3107, working_state[8]
	addl	164(%rsp), %eax	# %sfp, tmp3111
	addl	84(%rsp), %r8d	# %sfp, tmp3112
	addl	92(%rsp), %r14d	# %sfp, tmp3113
	movl	%eax, 368(%rsp)	# tmp3111, working_state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movq	168(%rsp), %rax	# %sfp, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	104(%rsp), %edx	# %sfp, tmp3114
	movl	%r9d, 356(%rsp)	# tmp3108, working_state[9]
	movl	%r10d, 360(%rsp)	# tmp3109, working_state[10]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmpq	%rcx, %rax	# tmp3278, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%r15d, 364(%rsp)	# tmp3110, working_state[11]
	movl	%r8d, 372(%rsp)	# tmp3112, working_state[13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmovbe	%rax, %rcx	# remaining_ptxt,, tmp3278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%r14d, 376(%rsp)	# tmp3113, working_state[14]
	movl	%edx, 380(%rsp)	# tmp3114, working_state[15]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:163:         memcpy(keystream, working_state, 16 * sizeof(uint32_t));
	vmovdqa64	320(%rsp), %zmm3	# MEM <vector(64) unsigned char> [(char * {ref-all})&working_state], _104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movq	%rcx, 184(%rsp)	# tmp3278, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:163:         memcpy(keystream, working_state, 16 * sizeof(uint32_t));
	vmovdqa64	%zmm3, 384(%rsp)	# _104, MEM <vector(64) unsigned char> [(char * {ref-all})&keystream]
	cmpq	$63, %rax	#, remaining_ptxt
	jbe	.L27	#,
	movq	16(%rbp), %rax	# out, tmp4128
	subq	$1, %rax	#, _5803
	subq	152(%rsp), %rax	# %sfp, _5617
	cmpq	$62, %rax	#, _5617
	jbe	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movq	152(%rsp), %rax	# %sfp, plaintext
	vpxorq	(%rax), %zmm3, %zmm3	# MEM <const vector(64) unsigned char> [(const uint8_t *)plaintext_3032], _104, vect__13.134_5597
	movq	16(%rbp), %rax	# out, tmp3714
	vmovdqu8	%zmm3, (%rax)	# vect__13.134_5597, MEM <vector(64) unsigned char> [(uint8_t *)out_3035]
.L17:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:173:         while (chunk_remaining >= 16) {
	cmpq	$15, 168(%rsp)	#, %sfp
	jbe	.L33	#,
	movq	184(%rsp), %rdi	# %sfp, _53
	movq	16(%rbp), %rsi	# out, out
	vmovdqa	128(%rsp), %xmm5	# %sfp, _5675
	movq	120(%rsp), %r9	# %sfp, _5677
	shrq	$4, %rdi	#, _53
	movq	176(%rsp), %r10	# %sfp, _5678
	vmovdqa	%xmm5, 208(%rsp)	# _5675, %sfp
	leaq	-1(%rdi), %r8	#, _5818
	salq	$4, %rdi	#, _5816
	addq	16(%rbp), %rdi	# out, _5815
	movq	%r8, 144(%rsp)	# _5818, %sfp
	movq	112(%rsp), %r8	# %sfp, _5677
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:52:     memcpy(&n, ptr, sizeof(n));
	movq	(%rsi), %rax	# MEM <uint128_t> [(char * {ref-all})out_3033], _2708
	movq	8(%rsi), %rdx	# MEM <uint128_t> [(char * {ref-all})out_3033], _2708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovq	%xmm2, %r12	# tmp3261, m0_2709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %r14	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vpextrq	$1, %xmm2, %r13	# tmp3261, m0_2709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vpextrq	$1, %xmm0, %r15	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rax, %r12	# _2708, m0_2709
	andq	%rdx, %r13	# _2708, m0_2709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%r12, %r14	# m0_2709, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r12	# _2708, _2710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_2712, m2_2712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%r13, %r15	# m0_2709, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r12	#, _2710, _2710
	movq	%rdx, %r13	# _2708, _2710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%r14, %xmm0	# poly_ctx_accumulator_I_lsm.111, _2715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rcx, %r12	# tmp3261, m1_2711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r13	#, _2710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, poly_ctx_accumulator_I_lsm.111, _2715, _2715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm6, %rcx	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r14	#, _3925, _3925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rbx, %r13	#, m1_2711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _3925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %rbx	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
	addq	%r12, %r14	# m1_2711, _5798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %r11	# _2715, _2715
	vpextrq	$1, %xmm0, %r12	# _2715, _2715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %r15	# m1_2711, _5798
	addq	%rcx, %r14	# poly_ctx_accumulator_I_lsm.112, _3926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %r15	# poly_ctx_accumulator_I_lsm.112, _3926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r11	# tmp3261, _2715
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_2712
	shrq	$36, %rax	#, m2_2712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r12	#, _2715
	vmovq	%r11, %xmm0	# _2715, _3929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	$268435456, %rax	#, m2_2712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r12, %xmm0, %xmm0	#, _2715, _3929, _3929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rbx	# poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
	adcq	$0, %rdx	#, m2_2712
	movq	%rax, %r12	# m2_2712, _5800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rax	# _3926, _3936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# m2_2712, _5800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rax	#, _3936, _3936
	movq	%r15, %rdx	# _3926, _3936
	shrq	$50, %rdx	#, _3936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _5800, _5799
	vmovq	%xmm12, %r12	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	adcq	%r13, %rdx	# _5800, _5799
	addq	%rax, %r12	# _5799, poly_ctx_accumulator_I_lsm.113
	vpextrq	$1, %xmm12, %r13	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	adcq	%rdx, %r13	# _5799, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _3937, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rcx, %r14	# tmp3261, _3926
	andq	%rdx, %r15	#, _3926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rcx	# poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _3937, _3947
	shrdq	$50, %r13, %rax	#, _3947, _3947
	shrq	$50, %rdx	#, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.114, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm6	# _3926, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.114, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r14	# _3948, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r12	# tmp3261, _3951
	vpinsrq	$1, %r15, %xmm6, %xmm6	#, _3926, _3940, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r14	#, _3958, _3958
	movq	%rdx, %r15	# _3948, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rcx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm4, %rbx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
	addq	%r14, %rcx	# _3958, poly_ctx_accumulator_I_lsm.115
	adcq	%r15, %rbx	# _3958, poly_ctx_accumulator_I_lsm.115
	vmovq	%rcx, %xmm4	# poly_ctx_accumulator_I_lsm.115, _3959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, _3962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, poly_ctx_accumulator_I_lsm.115, _3959, _3959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261, _3962
	andq	%rax, %rcx	# _3948, _3962
	andq	%rdx, %rbx	# _3948, _3962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# _3959, _3969
	vpextrq	$1, %xmm4, %rdx	# _3959, _3969
	shrdq	$50, %rdx, %rax	#, _3969, _3969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rcx, %xmm5	# _3962, _3962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _3969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	addq	%rax, %rcx	# _3969, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm5, %xmm5	#, _3962, _3962, _3962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	adcq	%rdx, %rbx	# _3969, poly_ctx_accumulator_I_lsm.116
	vmovq	%rcx, %xmm8	# poly_ctx_accumulator_I_lsm.116, _3970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %r14	# _3959, _3959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm8, %xmm8	#, poly_ctx_accumulator_I_lsm.116, _3970, _3970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm14, %rcx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r14	# tmp3261, _3959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _3970, _3980
	vmovq	%xmm8, %rax	# _3970, _3980
	shrdq	$50, %rdx, %rax	#, _3980, _3980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm14, %rbx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _3980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.117, _3980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.117, _3980
	movq	%rax, 192(%rsp)	# _3980, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm8, %rax	# _3970, _3970
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _3970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, 200(%rsp)	# _3980, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# _3970, _3970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	208(%rsp), %rcx	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdx	#, _3970
	vmovq	%rax, %xmm8	# _3970, _3984
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _3970, _3984, _3984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm0, %rdx	# _3929, tmp3746
	mulx	%rcx, %rax, %rdx	# _5675, p0, p0
	vmovq	%rax, %xmm22	# p0, p0
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _3929, tmp3748
	mulx	%r8, %rax, %rdx	# _5677, _2735, _2735
	vmovq	%rax, %xmm20	# _2735, _2735
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _2735, _2735, _2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rdx	# _3940, tmp3750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2737, _2737
	vmovq	%xmm20, %rax	# _2735, _2735
	vpextrq	$1, %xmm20, %rdx	# _2735, _2735
	addq	%rcx, %rax	# _2737, _2735
	adcq	%rbx, %rdx	# _2737, _2735
	vmovq	%rax, %xmm20	# _2735, p1
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _2735, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _3929, tmp3754
	mulx	%r10, %rax, %rdx	# _5678, _2739, _2739
	vmovq	%rax, %xmm0	# _2739, _2739
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2739, _2739, _2739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rdx	# _3940, tmp3756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r8, %rcx, %rbx	# _5677, _2740, _2740
	vmovq	%xmm0, %rax	# _2739, _2739
	vpextrq	$1, %xmm0, %rdx	# _2739, _2739
	addq	%rcx, %rax	# _2740, _2739
	adcq	%rbx, %rdx	# _2740, _2739
	vmovq	%rax, %xmm0	# _2739, _2741
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2739, _2741, _2741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%r12, %rdx	# _3951, tmp3760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2743, _2743
	vmovq	%xmm0, %rax	# _2741, _2741
	vpextrq	$1, %xmm0, %rdx	# _2741, _2741
	addq	%rcx, %rax	# _2743, _2741
	adcq	%rbx, %rdx	# _2743, _2741
	vmovq	%rax, %xmm0	# _2741, p2
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2741, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm6, %rdx	# _3940, tmp3764
	mulx	%r10, %rax, %rdx	# _5678, _2745, _2745
	vmovq	%rax, %xmm6	# _2745, _2745
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2745, _2745, _2745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r12, %rdx	# _3951, tmp3766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r8, %rcx, %rbx	# _5677, _2746, _2746
	vmovq	%xmm6, %rax	# _2745, _2745
	vpextrq	$1, %xmm6, %rdx	# _2745, _2745
	addq	%rcx, %rax	# _2746, _2745
	adcq	%rbx, %rdx	# _2746, _2745
	vmovq	%rax, %xmm18	# _2745, _2747
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _2745, _2747, _2747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm5, %rdx	# _3962, tmp3770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2749, _2749
	vmovq	%xmm18, %rax	# _2747, _2747
	vpextrq	$1, %xmm18, %rdx	# _2747, _2747
	addq	%rcx, %rax	# _2749, _2747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	208(%rsp), %rcx	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	adcq	%rbx, %rdx	# _2749, _2747
	vmovq	%rax, %xmm18	# _2747, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	200(%rsp), %rbx	# %sfp, _3981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _2747, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r12, %rdx	# _3951, tmp3774
	mulx	%r10, %rax, %rdx	# _5678, _2751, _2751
	vmovq	%rax, %xmm24	# _2751, _2751
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2751, _2751, _2751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm5, %rdx	# _3962, tmp3775
	mulx	%r8, %r11, %r12	# _5677, _2752, _2752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm24, %rax	# _2751, _2751
	vpextrq	$1, %xmm24, %rdx	# _2751, _2751
	addq	%r11, %rax	# _2752, _2751
	adcq	%r12, %rdx	# _2752, _2751
	vmovq	%rax, %xmm24	# _2751, _2753
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2751, _2753, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r14, %rdx	# _3973, tmp3777
	mulx	%rcx, %r11, %r12	# _5675, _2755, _2755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm24, %rax	# _2753, _2753
	vpextrq	$1, %xmm24, %rdx	# _2753, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	192(%rsp), %rcx	# %sfp, _3981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r11, %rax	# _2755, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %r11	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	adcq	%r12, %rdx	# _2755, _2753
	vmovq	%rax, %xmm24	# _2753, p4
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2753, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %rdx	# _3962, tmp3779
	mulx	%r10, %r12, %r13	# _5678, _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r14, %rdx	# _3973, tmp3781
	mulx	%r8, %rax, %rdx	# _5677, _2758, _2758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r12, %rax	# _2757, _2758
	adcq	%r13, %rdx	# _2757, _2758
	vmovq	%rax, %xmm26	# _2758, _2759
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, _2758, _2759, _2759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm8, %rdx	# _3984, tmp3783
	mulx	208(%rsp), %r12, %r13	# %sfp, _2761, _2761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm26, %rax	# _2759, _2759
	vpextrq	$1, %xmm26, %rdx	# _2759, _2759
	addq	%r12, %rax	# _2761, _2759
	adcq	%r13, %rdx	# _2761, _2759
	vmovq	%rax, %xmm26	# _2759, p5
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, _2759, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r14, %rdx	# _3973, tmp3785
	mulx	%r10, %r14, %r15	# _5678, _2763, _2763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm8, %rdx	# _3984, tmp3786
	mulx	%r8, %r12, %r13	# _5677, _2764, _2764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rcx, %rdx	# _3981, tmp3790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r12, %r14	# _2764, _2763
	vmovq	%r14, %xmm14	# _2763, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	216(%rsp), %r14	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r13, %r15	# _2764, _2763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	208(%rsp), %r13	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %r15, %xmm14, %xmm14	#, _2763, _2765, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rbx, %r15	# _3981, tmp2595
	movq	%r14, %r12	# _5675, tmp2596
	imulq	%r13, %r15	# _5675, tmp2595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm14, %rax	# _2765, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rcx, %r12	# _3981, tmp2596
	addq	%r12, %r15	# tmp2596, tmp2597
	mulx	%r13, %r12, %r13	# _5675, _2767, _2767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpextrq	$1, %xmm14, %rdx	# _2765, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r13, %r15	# _2767, tmp2599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r12, %rax	# _2767, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r9, %r12	# _5677, tmp2602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r15, %rdx	# _2767, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rcx, %r12	# _3981, tmp2602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%rax, %xmm14	# _2765, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rbx, %r15	# _3981, tmp2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _2765, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%r8, %r15	# _5677, tmp2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %rdx	# _3984, tmp3793
	mulx	%r10, %rax, %rdx	# _5678, _2769, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %r15	# tmp2602, tmp2603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%rax, %xmm8	# _2769, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vmovq	%xmm22, %rax	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2769, _2769, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %rdx	# _3981, tmp3796
	mulx	%r8, %r12, %r13	# _5677, _2770, _2770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %r14	# _2769, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vpextrq	$1, %xmm22, %rdx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r13, %r15	# _2770, tmp2605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %r14	# _2770, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r15, %r13	# tmp2605, _2770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vpextrq	$1, %xmm8, %r15	# _2769, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%r14, %r12	# p7_2771, tmp2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	adcq	%r13, %r15	# _2770, _2769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	salq	$3, %r12	#, tmp2608
	movq	%r15, %r13	# p7_2771,
	shldq	$3, %r14, %r13	#, tmp2608,
	subq	%r14, %r12	# p7_2771, tmp2609
	sbbq	%r15, %r13	# p7_2771,
	shldq	$4, %r12, %r13	#, tmp2610,
	salq	$4, %r12	#, tmp2610
	addq	%r14, %r12	# p7_2771, _2773
	adcq	%r15, %r13	# p7_2771, _2773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	addq	%rax, %r12	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rbx, %r15	# _3981, tmp2612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%rdx, %r13	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rcx, %rdx	# _3981, tmp4525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm0, %rcx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	mulx	%r10, %rax, %rdx	# _5678, _30, _30
	imulq	%r10, %r15	# _5678, tmp2612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm0, %rbx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rax, %r14	# _30, tmp2618
	addq	%rdx, %r15	# _30, tmp2616
	salq	$3, %r14	#, tmp2618
	movq	%r15, %rdx	# tmp2616, _30
	shldq	$3, %rax, %r15	#, tmp2618,
	subq	%rax, %r14	# _30, tmp2619
	sbbq	%rdx, %r15	# _30,
	shldq	$4, %r14, %r15	#, tmp2620,
	salq	$4, %r14	#, tmp2620
	addq	%r14, %rax	# tmp2620, _2775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	vmovq	%xmm20, %r14	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%r15, %rdx	#, _2775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%rax, %r14	# _2775, p1
	vpextrq	$1, %xmm20, %r15	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r12, %rax	# p0, _2777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdx, %r15	# _2775, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r13, %rdx	# p0, _2777
	shrdq	$50, %r13, %rax	#, _2777, _2777
	shrq	$50, %rdx	#, _2777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%r14, %rax	# p1, _2777
	adcq	%r15, %rdx	# p1, _2777
	vmovq	%rax, %xmm3	# _2777, p1
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _2777, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm3, %r15	# p1, _2780
	vmovq	%xmm3, %r14	# p1, _2780
	shrdq	$50, %r15, %r14	#, _2780, _2780
	shrq	$50, %r15	#, _2780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%r14, %rcx	# _2780, p2
	adcq	%r15, %rbx	# _2780, p2
	vmovq	%rcx, %xmm20	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm18, %rcx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpinsrq	$1, %rbx, %xmm20, %xmm20	#, p2, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm18, %rbx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %r15	# p2, _2783
	vmovq	%xmm20, %r14	# p2, _2783
	shrdq	$50, %r15, %r14	#, _2783, _2783
	shrq	$50, %r15	#, _2783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%r14, %rcx	# _2783, p3
	adcq	%r15, %rbx	# _2783, p3
	vmovq	%rcx, %xmm18	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm24, %rcx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rbx, %xmm18, %xmm18	#, p3, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm24, %rbx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %r15	# p3, _2786
	vmovq	%xmm18, %r14	# p3, _2786
	shrdq	$50, %r15, %r14	#, _2786, _2786
	shrq	$50, %r15	#, _2786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%r14, %rcx	# _2786, p4
	adcq	%r15, %rbx	# _2786, p4
	vmovq	%rcx, %xmm22	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm26, %rcx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rbx, %xmm22, %xmm22	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm26, %rbx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm22, %r15	# p4, _2789
	vmovq	%xmm22, %r14	# p4, _2789
	shrdq	$50, %r15, %r14	#, _2789, _2789
	shrq	$50, %r15	#, _2789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%r14, %rcx	# _2789, p5
	adcq	%r15, %rbx	# _2789, p5
	vmovq	%rcx, %xmm24	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm14, %rcx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpinsrq	$1, %rbx, %xmm24, %xmm24	#, p5, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm14, %rbx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm24, %r15	# p5, _2792
	vmovq	%xmm24, %r14	# p5, _2792
	shrdq	$50, %r15, %r14	#, _2792, _2792
	shrq	$50, %r15	#, _2792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rcx, %r14	# p6, p6
	adcq	%rbx, %r15	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r14, %rcx	# p6, _2795
	shrdq	$50, %r15, %rcx	#, _2795, _2795
	movq	%r15, %rbx	# p6, _2795
	shrq	$50, %rbx	#, _2795
	vmovq	%rcx, %xmm4	# _2795, _2795
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, _2795, _2795, _2795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shldq	$3, %rcx, %rbx	#, tmp2630,
	vmovq	%xmm4, %rax	# _2795, _2795
	salq	$3, %rcx	#, tmp2630
	vpextrq	$1, %xmm4, %rdx	# _2795, _2795
	subq	%rax, %rcx	# _2795, tmp2630
	sbbq	%rdx, %rbx	# _2795,
	shldq	$4, %rcx, %rbx	#, tmp2632,
	salq	$4, %rcx	#, tmp2632
	movq	%rcx, %rax	# tmp2632, tmp2632
	vmovq	%xmm4, %rcx	# _2795, _2795
	movq	%rbx, %rdx	#,
	addq	%rax, %rcx	# tmp2632, _2795
	vpextrq	$1, %xmm4, %rbx	# _2795, _2795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%rdx, %rbx	#, _2795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rax, %r12	# tmp3261, _2779
	andq	%rdx, %r13	#, _2779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r12, %rcx	# _2779, _2796
	adcq	%r13, %rbx	# _2779, _2796
	vmovq	%rcx, %xmm0	# _2796, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm3, %rcx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _2796, _2797, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%rax, %rcx	# tmp3261, p1
	vpextrq	$1, %xmm3, %rbx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r13	# _2797, _890
	vmovq	%xmm0, %r12	# _2797, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%rdx, %rbx	#, p1
	movq	%rcx, %rax	# p1, _2782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %r12	#, _890, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	movq	%rbx, %rdx	# p1, _2782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %rcx	# _2797, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _890, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm0, %rbx	# _2797, _2797
	vpextrq	$1, %xmm2, %r12	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %rdx	# _890, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r11, %rcx	# tmp3261, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %r13	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rbx	#, _2797
	vmovq	%rcx, %xmm0	# _2797, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _889, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm20, %r12	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _879, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _2797, poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rbx	# _889, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r11, %r12	# tmp3261, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _879
	vmovq	%rcx, %xmm12	# _879, _879
	vpinsrq	$1, %rbx, %xmm12, %xmm12	#, _879, _879, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm12, %rcx	# _879, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%rbx, %r13	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm12, %rbx	# _879, _879
	addq	%rcx, %r12	# _879, _878
	adcq	%rbx, %r13	# _879, _878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %rax	# tmp3261, _889
	andq	%rbx, %rdx	#, _889
	vmovq	%rax, %xmm6	# _889, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _878, _166
	shrdq	$50, %r13, %rax	#, _166, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _889, poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _878, _166
	shrq	$50, %rdx	#, _166
	vmovq	%rax, %xmm10	# _166, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm18, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _166, _166, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r11, %rax	# tmp3261, p3
	vpextrq	$1, %xmm18, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rcx	# _166, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%rbx, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rbx	# _166, _166
	addq	%rcx, %rax	# _166, _165
	adcq	%rbx, %rdx	# _166, _165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _165, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %r12	# tmp3261, _878
	andq	%rbx, %r13	#, _878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _155, _155
	movq	%rdx, %rbx	# _165, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r12, %xmm12	# _878, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _155
	vmovq	%rcx, %xmm4	# _155, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm22, %r12	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, _155, _155, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm12, %xmm12	#, _878, poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r11, %r12	# tmp3261, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rcx	# _155, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	vpextrq	$1, %xmm22, %r13	# p4, p4
	andq	%rbx, %r13	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %r12	# _155, _154
	vpextrq	$1, %xmm4, %rbx	# _155, _155
	adcq	%rbx, %r13	# _155, _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %rax	# tmp3261, _165
	andq	%rbx, %rdx	#, _165
	vmovq	%rax, %xmm10	# _165, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _154, _144
	shrdq	$50, %r13, %rax	#, _144, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _165, poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _154, _144
	shrq	$50, %rdx	#, _144
	vmovq	%rax, %xmm8	# _144, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm24, %rax	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _144, _144, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r11, %rax	# tmp3261, p5
	vpextrq	$1, %xmm24, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# _144, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rbx, %rdx	#, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# _144, _144
	addq	%rcx, %rax	# _144, _143
	adcq	%rbx, %rdx	# _144, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %r12	# tmp3261, _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r11, %r14	# tmp3261, _2798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r13	#, _154
	vmovq	%r12, %xmm4	# _154, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _143, _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rbx, %r15	#, _2798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _133, _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm4, %xmm4	#, _154, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _143, _133
	shrq	$50, %r13	#, _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r14, %r12	# _2798, _133
	adcq	%r15, %r13	# _2798, _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r11, %rax	# tmp3261, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%r12, %xmm14	# _133, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdx	#, _143
	vmovq	%rax, %xmm8	# _143, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:175:             out += 16;
	addq	$16, %rsi	#, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm14, %xmm14	#, _133, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _143, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:173:         while (chunk_remaining >= 16) {
	cmpq	%rdi, %rsi	# _5815, out
	jne	.L19	#,
	movq	144(%rsp), %r8	# %sfp, _5818
	movq	16(%rbp), %rax	# out, tmp3858
	vmovdqa	%xmm10, 528(%rsp)	# poly_ctx_accumulator_I_lsm.114, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:178:         if (chunk_remaining > 0) {
	movq	184(%rsp), %rsi	# %sfp, chunk_remaining
	vmovdqa	%xmm4, 544(%rsp)	# poly_ctx_accumulator_I_lsm.115, poly_ctx.accumulator[4]
	vmovdqa	%xmm14, 576(%rsp)	# poly_ctx_accumulator_I_lsm.117, poly_ctx.accumulator[6]
	salq	$4, %r8	#, _5642
	vmovdqa	%xmm8, 560(%rsp)	# poly_ctx_accumulator_I_lsm.116, poly_ctx.accumulator[5]
	leaq	16(%rax,%r8), %rax	#, tmp3859
	movq	%rax, 16(%rbp)	# tmp3859, out
	andl	$15, %esi	#, chunk_remaining
	jne	.L18	#,
.L20:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:185:         plaintext += chunk_size;
	movq	184(%rsp), %rdi	# %sfp, chunk_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:157:     while (remaining_ptxt > 0) {
	addl	$1, 164(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:185:         plaintext += chunk_size;
	addq	%rdi, 152(%rsp)	# chunk_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:157:     while (remaining_ptxt > 0) {
	subq	%rdi, 168(%rsp)	# chunk_size, %sfp
	jne	.L15	#,
.L14:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm1	#, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:193:     memcpy(len_block + 8, &ptxt_size, 8);
	movq	24(%rsp), %rcx	# %sfp, len_block
	movq	16(%rsp), %rbx	# %sfp, len_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rcx, %r10	# len_block, m0_2907
	vmovq	%xmm1, %rax	# tmp3118, tmp3118
	vpextrq	$1, %xmm1, %rdx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rcx, %r12	# len_block, _2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rbx, %r11	# len_block, m0_2907
	andq	%rax, %r10	# tmp3118, m0_2907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rax	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rbx, %r13	# len_block, _2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rdx, %r11	#, m0_2907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rax, %r10	# poly_ctx_accumulator_I_lsm.111, _2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rbx, %rcx	# m2_2910, m2_2910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vpextrq	$1, %xmm0, %rdx	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm1, %rax	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm1, %rsi	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rdx, %r11	# poly_ctx_accumulator_I_lsm.111, _2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rbx, %r12	#, _2908, _2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm1, %r9	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm1, %rdx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r13	#, _2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rax, %r12	# tmp3118, m1_2909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %rax	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rdx, %r13	#, m1_2909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%rax, %r12	# poly_ctx_accumulator_I_lsm.112, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rax	# _2913, _5480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	vpextrq	$1, %xmm6, %rdx	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %rdi	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	adcq	%rdx, %r13	# poly_ctx_accumulator_I_lsm.112, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %rdx	# _2913, _5480
	shrdq	$50, %r11, %rax	#, _5480, _5480
	shrq	$50, %rdx	#, _5480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _2915, _5479
	adcq	%r13, %rdx	# _2915, _5479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rcx	#, m2_2910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %r10	# tmp3118, _2913
	andq	%rdi, %r11	#, _2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%ebx, %ebx	# m2_2910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	vmovq	%xmm12, %rsi	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	addq	$268435456, %rcx	#, _114
	adcq	$0, %rbx	#, _114
	vpextrq	$1, %xmm12, %rdi	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	addq	%rsi, %rcx	# poly_ctx_accumulator_I_lsm.113, _2917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rsi	# _5479, _5469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	%rdi, %rbx	# poly_ctx_accumulator_I_lsm.113, _2917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rsi	#, _5469, _5469
	movq	%rdx, %rdi	# _5479, _5469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %rdx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _5469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rcx	# _5469, _5468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm1, %rsi	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rbx	# _5469, _5468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %r14	# _5468, _5454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm5	# _2913, _5475
	andq	%rsi, %rax	# tmp3118, _5479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rbx, %r15	# _5468, _5454
	shrdq	$50, %rbx, %r14	#, _5454, _5454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rax, %r12	# _5479, _5464
	vmovq	%xmm1, %rax	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _5454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	528(%rsp), %r14	# poly_ctx.accumulator[3], _5453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm5, %xmm5	#, _2913, _5475, _5475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	536(%rsp), %r15	# poly_ctx.accumulator[3], _5453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %rdi	# _5453, _5443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %rcx	# tmp3118, _5449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rsi	# _5453, _5443
	shrdq	$50, %r15, %rsi	#, _5443, _5443
	shrq	$50, %rdi	#, _5443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	544(%rsp), %rsi	# poly_ctx.accumulator[4], _5442
	adcq	552(%rsp), %rdi	# poly_ctx.accumulator[4], _5442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r14	# tmp3118, _5453
	andq	%rdx, %r15	#, _5453
	vmovq	%r14, %xmm7	# _5453, _5438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r14	# _5442, _2922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r15, %xmm7, %xmm7	#, _5453, _5438, _5438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r15	# _5442, _2922
	shrdq	$50, %rdi, %r14	#, _2922, _2922
	shrq	$50, %r15	#, _2922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	560(%rsp), %r14	# poly_ctx.accumulator[5], _2923
	adcq	568(%rsp), %r15	# poly_ctx.accumulator[5], _2923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %rsi	# tmp3118, _2925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %rdx	# _2923, _5531
	movq	%r14, %rax	# _2923, _5531
	shrdq	$50, %r15, %rax	#, _5531, _5531
	shrq	$50, %rdx	#, _5531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	576(%rsp), %rax	# poly_ctx.accumulator[6], _5531
	adcq	584(%rsp), %rdx	# poly_ctx.accumulator[6], _5531
	movq	%rdx, 216(%rsp)	# _5531, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp4145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r14	# tmp3118, _5526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm5, %r9	# _5475, tmp4499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, 208(%rsp)	# _5531, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%r9, %r9, %r10	# tmp4499, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%r9, %xmm8	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm5, %r9	# _5475, tmp4498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vpinsrq	$1, %r10, %xmm8, %xmm8	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r9, %r9, %r10	# tmp4498, _2937, _2937
	vmovq	%r9, %xmm6	# _2937, _2937
	vpinsrq	$1, %r10, %xmm6, %xmm6	#, _2937, _2937, _2937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	112(%rsp), %r10	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rax	# _2937, _2937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%r10, %rdx	# _5677, tmp4149
	mulx	%r12, %r8, %r9	# _5464, _2938, _2938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpextrq	$1, %xmm6, %rdx	# _2937, _2937
	addq	%r8, %rax	# _2938, _2937
	adcq	%r9, %rdx	# _2938, _2937
	vmovq	%rax, %xmm6	# _2937, _3085
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2937, _3085, _3085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rax	# _3085, _3085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rcx, %r8, %r9	# _5449, _2941, _2941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpextrq	$1, %xmm6, %rdx	# _3085, _3085
	addq	%r8, %rax	# _2941, _3085
	adcq	%r9, %rdx	# _2941, _3085
	vmovq	%rax, %xmm6	# _3085, p2
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _3085, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%r12, %r8, %r9	# _5464, _2943, _2943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r10, %rdx	# _5677, tmp4159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%r8, %xmm4	# _2943, _2943
	vpinsrq	$1, %r9, %xmm4, %xmm4	#, _2943, _2943, _2943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%rcx, %r8, %r9	# _5449, _2944, _2944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _2943, _2943
	vpextrq	$1, %xmm4, %rdx	# _2943, _2943
	addq	%r8, %rax	# _2944, _2943
	adcq	%r9, %rdx	# _2944, _2943
	vmovq	%rax, %xmm4	# _2943, _3097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm7, %r9	# _5438, tmp4497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2943, _3097, _3097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp4163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _3097, _3097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r9, %r8, %r9	# tmp4497, _2947, _2947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpextrq	$1, %xmm4, %rdx	# _3097, _3097
	addq	%r8, %rax	# _2947, _3097
	adcq	%r9, %rdx	# _2947, _3097
	vmovq	%rax, %xmm4	# _3097, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm7, %r9	# _5438, tmp4496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3097, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rcx, %rcx, %rbx	# _5449, _2949, _2949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rdx	# _5677, tmp4169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r9, %r8, %r9	# tmp4496, _2950, _2950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp4173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%rcx, %xmm2	# _2949, _2949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rcx	# _5677, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _2949, _2949, _2949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm2, %r10	# _2949, _2949
	vpextrq	$1, %xmm2, %r11	# _2949, _2949
	addq	%r8, %r10	# _2950, _2949
	adcq	%r9, %r11	# _2950, _2949
	mulx	%rsi, %r8, %r9	# _2925, _2953, _2953
	vmovq	%r10, %xmm2	# _2949, _3095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _2949, _3095, _3095
	vmovq	%xmm2, %r10	# _3095, _3095
	vpextrq	$1, %xmm2, %r11	# _3095, _3095
	addq	%r8, %r10	# _2953, _3095
	adcq	%r9, %r11	# _2953, _3095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm7, %r9	# _5438, tmp4495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%r10, %xmm2	# _3095, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r9, %r8, %r9	# tmp4495, _2955, _2955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%rcx, %rdx	# _5677, tmp4178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _3095, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%rsi, %rcx, %rbx	# _2925, _2956, _2956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp4181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r14, %rax, %rdx	# _5526, _2959, _2959
	addq	%r8, %rcx	# _2955, _4312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	128(%rsp), %r8	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%r9, %rbx	# _2955, _4312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	136(%rsp), %r9	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rcx, %rax	# _4312, _2959
	adcq	%rbx, %rdx	# _4312, _2959
	vmovq	%rax, %xmm10	# _2959, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r9, %r11	# _5675, tmp3162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _2959, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rsi, %rsi, %rdi	# _2925, _2961, _2961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	112(%rsp), %rdx	# %sfp, tmp4184
	mulx	%r14, %rcx, %rbx	# _5526, _2962, _2962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r8, %rdx	# _5675, tmp4188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rcx, %rsi	# _2962, _2961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	208(%rsp), %rcx	# %sfp, _5530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rbx, %rdi	# _2962, _2961
	vmovq	%rsi, %xmm0	# _2961, _4316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	216(%rsp), %rbx	# %sfp, _5530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	216(%rsp), %rax	# %sfp, tmp3181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _2961, _4316, _4316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rcx, %r11	# _5530, tmp3162
	movq	%r8, %rdi	# _5675, tmp3161
	imulq	%rbx, %rdi	# _5530, tmp3161
	leaq	(%rdi,%r11), %rsi	#, tmp3163
	movq	%rbx, %r11	# _5530, _5530
	mulx	%rcx, %rcx, %rbx	# _5530, _2965, _2965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rdx	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpextrq	$1, %xmm0, %rdi	# _4316, _4316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	mulx	%r14, %r14, %r15	# _5526, _2967, _2967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rbx, %rsi	# _2965, tmp3165
	movq	%rsi, %rbx	# tmp3165, _2965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm0, %rsi	# _4316, _4316
	addq	%rcx, %rsi	# _2965, _4316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	112(%rsp), %rcx	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rbx, %rdi	# _2965, _4316
	vmovq	%rsi, %xmm0	# _4316, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	120(%rsp), %rbx	# %sfp, _5677
	movq	208(%rsp), %rsi	# %sfp, tmp4491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _4316, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %rdi	# _5677, tmp3167
	movq	%rcx, %rdx	# _5677, tmp4193
	imulq	%r11, %rdi	# _5530, tmp3167
	movq	%rbx, %r11	# _5677, tmp3168
	mulx	%rsi, %rcx, %rbx	#, _2968, _2968
	imulq	%rsi, %r11	# tmp4491, tmp3168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vmovq	%xmm8, %rsi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r11, %rdi	# tmp3168, tmp3169
	addq	%rbx, %rdi	# _2968, tmp3171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rcx, %r14	# _2968, p7_2969
	adcq	%rdi, %r15	# _2968, p7_2969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%r14, %rcx	# p7_2969, tmp3174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vpextrq	$1, %xmm8, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%r15, %rbx	# p7_2969,
	salq	$3, %rcx	#, tmp3174
	shldq	$3, %r14, %rbx	#, tmp3174,
	subq	%r14, %rcx	# p7_2969, tmp3175
	sbbq	%r15, %rbx	# p7_2969,
	shldq	$4, %rcx, %rbx	#, tmp3176,
	salq	$4, %rcx	#, tmp3176
	addq	%r14, %rcx	# p7_2969, _2971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm2, %r14	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%r15, %rbx	# p7_2969, _2971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	addq	%rsi, %rcx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	208(%rsp), %rsi	# %sfp, _5530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm2, %r15	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%rdi, %rbx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm5, %rdi	# _5475, tmp4490
	mulx	%rdi, %r10, %r11	# tmp4490, _2933, _2933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%r8, %rdx	# _5675, tmp4198
	mulx	%r12, %r12, %r13	# _5464, _2935, _2935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rsi, %rsi, %rdi	# _5530, _3047, _3047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%r12, %r10	# _2935, _3098
	adcq	%r13, %r11	# _2935, _3098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	imulq	%rdx, %rax	# _5678, tmp3181
	leaq	(%rax,%rdi), %rdx	#, tmp3185
	movq	%rsi, %rax	# _3047, tmp3187
	salq	$3, %rax	#, tmp3187
	movq	%rdx, %rdi	# tmp3185, _3047
	shldq	$3, %rsi, %rdx	#, tmp3187,
	subq	%rsi, %rax	# _3047, tmp3188
	sbbq	%rdi, %rdx	# _3047,
	shldq	$4, %rax, %rdx	#, tmp3189,
	salq	$4, %rax	#, tmp3189
	addq	%rsi, %rax	# _3047, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%rcx, %rsi	# p0, _2975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdi, %rdx	# _3047, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%r10, %rax	# _3098, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%rbx, %rdi	# p0, _2975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%r11, %rdx	# _3098, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	shrdq	$50, %rbx, %rsi	#, _2975, _2975
	shrq	$50, %rdi	#, _2975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rax, %rsi	# p1, _2975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	adcq	%rdx, %rdi	# p1, _2975
	vmovq	%rsi, %xmm8	# _2975, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rdi, %xmm8, %xmm8	#, _2975, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm4, %rsi	# p3, p3
	vpextrq	$1, %xmm4, %rdi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %r11	# p1, _2978
	vmovq	%xmm8, %r10	# p1, _2978
	shrdq	$50, %r11, %r10	#, _2978, _2978
	shrq	$50, %r11	#, _2978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %r10	# p2, p2
	adcq	%rdx, %r11	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r10, %rax	# p2, _2981
	movq	%r11, %rdx	# p2, _2981
	shrdq	$50, %r11, %rax	#, _2981, _2981
	shrq	$50, %rdx	#, _2981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%rsi, %rax	# p3, p3
	adcq	%rdi, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rax, %rsi	# p3, _2984
	shrdq	$50, %rdx, %rsi	#, _2984, _2984
	movq	%rdx, %rdi	# p3, _2984
	shrq	$50, %rdi	#, _2984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rsi, %r14	# _2984, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm10, %rsi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	adcq	%rdi, %r15	# _2984, p4
	vmovq	%r14, %xmm6	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm10, %rdi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrdq	$50, %r15, %r14	#, _2987, _2987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %r15, %xmm6, %xmm6	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrq	$50, %r15	#, _2987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rsi, %r14	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm0, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	adcq	%rdi, %r15	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r14, %r12	# p5, _2990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm0, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r15, %r13	# p5, _2990
	shrdq	$50, %r15, %r12	#, _2990, _2990
	shrq	$50, %r13	#, _2990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rsi, %r12	# p6, p6
	adcq	%rdi, %r13	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r12, %rsi	# p6, _2993
	movq	%r13, %rdi	# p6, _2993
	shrdq	$50, %r13, %rsi	#, _2993, _2993
	shrq	$50, %rdi	#, _2993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rsi, %r8	# _2993, tmp3199
	movq	%rdi, %r9	# _2993,
	shldq	$3, %r8, %r9	#, tmp3199,
	salq	$3, %r8	#, tmp3199
	subq	%rsi, %r8	# _2993, tmp3199
	sbbq	%rdi, %r9	# _2993,
	shldq	$4, %r8, %r9	#, tmp3201,
	salq	$4, %r8	#, tmp3201
	addq	%r8, %rsi	# tmp3201, _2994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm1, %r8	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %rdi	#, _2994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%r8, %rcx	# tmp3118, _2977
	vpextrq	$1, %xmm1, %r9	# tmp3118,
	andq	%r9, %rbx	#, _2977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%rcx, %rsi	# _2977, _2994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %r9	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%rbx, %rdi	# _2977, _2994
	vmovq	%rsi, %xmm4	# _2994, _2995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _2994, _2995, _2995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %rdi	# p1, p1
	vmovq	%xmm8, %rsi	# p1, p1
	andq	%rbx, %rdi	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rcx	# _2995, _5538
	vpextrq	$1, %xmm4, %rbx	# _2995, _5538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r8, %rsi	# tmp3118, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rcx	#, _5538, _5538
	shrq	$50, %rbx	#, _5538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rsi	# _5538, _5623
	adcq	%rbx, %rdi	# _5538, _5623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rcx	# _5623, _5521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
	andq	%r8, %r10	# tmp3118, _2983
	andq	%rbx, %r11	#, _2983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rcx	#, _5521, _5521
	movq	%rdi, %rbx	# _5623, _5521
	shrq	$50, %rbx	#, _5521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rcx	# _2983, _5520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rbx	# _2983, _5520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r10, %rdx	#, _2986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %r10	# _5520, _5506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r8, %rax	# tmp3118, _2986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %r10	#, _5506, _5506
	movq	%rbx, %r11	# _5520, _5506
	shrq	$50, %r11	#, _5506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _5506, _5505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdx	# _5506, _5505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rcx	# tmp3118, _5520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm6, %r11	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r10, %rbx	#, _5520
	vmovq	%rcx, %xmm2	# _5520, _5501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm6, %r10	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _5505, _5495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _5520, _5501, _5501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _5495, _5495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r8, %r10	# tmp3118, p4
	andq	%rbx, %r11	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rbx	# _5505, _5495
	shrq	$50, %rbx	#, _5495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %r10	# _5495, _2989
	adcq	%rbx, %r11	# _5495, _2989
	vmovq	%r10, %xmm0	# _2989, _5494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
	andq	%r8, %r14	# tmp3118, _2992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, _2989, _5494, _5494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rbx, %r15	#, _2992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm0, %rcx	# _5494, _3001
	vpextrq	$1, %xmm0, %rbx	# _5494, _3001
	shrdq	$50, %rbx, %rcx	#, _3001, _3001
	shrq	$50, %rbx	#, _3001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %r14	# _3001, _3002
	adcq	%rbx, %r15	# _3001, _3002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	shldq	$50, %rsi, %rdi	#, _3053, _3053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
	movq	%r14, %r10	# _3002, _5544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$50, %rsi	#, _3053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r15, %r11	# _3002, _5544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shldq	$22, %rax, %rdx	#, _31, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r10	# tmp3118, _5544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rcx	# _3053, _3053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r11	#, _5544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rdi, %rbx	# _3053, _3053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	salq	$22, %rax	#, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$-1125899906842624, %rsi	#, tmp3224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andq	$-4194304, %rax	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$68719476735, %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andl	$255, %edx	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%rsi, %rcx	# tmp3224, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %rsi	# _2995, _2995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%rdi, %rbx	#, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp3118, _2995
	vpextrq	$1, %xmm4, %rdi	# _2995, _2995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r8d, %r8d	# tmp3235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rdi	#, _2995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rsi, %rcx	# _5571, _4320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vmovq	%xmm2, %rsi	# _5501, _18
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movabsq	$288230376151711488, %r9	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rdi, %rbx	# _5571, _4320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rdi	# _18, _18
	xorl	%esi, %esi	# _18
	salq	$36, %rdi	#, _18
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rsi, %rcx	# _18, _19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm2, %rsi	# _5501, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rdi, %rbx	# _18, _19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vpextrq	$1, %xmm2, %rdi	# _5501, _20
	shrdq	$28, %rdi, %rsi	#, _20, _20
	shrq	$28, %rdi	#, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _20, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm0, %rsi	# _5494, _689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _20, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%rsi, %rdi	# _689, _689
	xorl	%esi, %esi	# _689
	salq	$8, %rdi	#, _689
	andq	%r8, %rsi	# tmp3235, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm1, %r8	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andq	%r9, %rdi	#, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _23, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm1, %r9	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%esi, %esi	# _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _23, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r10, %rdi	# _25, _25
	salq	$58, %rdi	#, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _25, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	movq	%r12, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r14	#, _5549, _5549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _25, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r8, %rsi	# tmp3118, p6
	movq	%r13, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _5549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r9, %rdi	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r14, %rsi	# _5549, _5548
	movq	%rcx, %r8	# _19, tmp3244
	movq	%rbx, %r9	# _19,
	adcq	%r15, %rdi	# _5549, _5548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrdq	$6, %r11, %r10	#, _26, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shldq	$44, %rsi, %rdi	#, _27, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrq	$6, %r11	#, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	salq	$44, %rsi	#, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	orq	%r11, %rdi	# _26, v2
	xorl	%r11d, %r11d	# _2963
	orq	%r10, %rsi	# _26, v2
	xorl	%r10d, %r10d	# _2963
	addq	$113, %r8	#, tmp3244
	adcq	$0, %r9	#,
	jc	.L72	#,
.L29:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:210:     unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
	orq	%r11, %r10	# _2963, tmp3275
	setne	%r11b	#, _4317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:211:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	andq	%rdx, %rax	# v1, tmp3276
	xorl	%r10d, %r10d	# _4313
	cmpq	$-1, %rax	#, tmp3276
	sete	%r10b	#, _4313
	andq	%r11, %r10	# _4317, _4313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:211:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	addq	%r10, %rsi	# _4313, t2_95
	adcq	$0, %rdi	#, t2_95
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:213:     if (t2 >> 94) {
	xorl	%edx, %edx	# _28
	movq	%rdi, %rax	# t2_95, _28
	shrq	$30, %rax	#, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:213:     if (t2 >> 94) {
	orq	%rdx, %rax	# _28, tmp3277
	jne	.L31	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rcx, %r8	# _19, t0
	movq	%rbx, %r9	# _19, t0
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:219:     v0 += poly_ctx.s;
	vmovq	%xmm16, %rax	# _92, _92
	vpextrq	$1, %xmm16, %rdx	# _92, _92
	addq	%rax, %r8	# _92, tmp3254
	movq	16(%rbp), %rax	# out, tmp4246
	adcq	%rdx, %r9	# _92,
	movq	%r8, (%rax)	# tmp3254, MEM <uint128_t> [(char * {ref-all})out_3036]
	movq	%r9, 8(%rax)	#, MEM <uint128_t> [(char * {ref-all})out_3036]
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:221: }
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
.L33:
	.cfi_restore_state
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:172:         size_t chunk_remaining = chunk_size;
	movq	184(%rsp), %rsi	# %sfp, chunk_remaining
.L18:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:180:             memcpy(pad_block, out, chunk_remaining);
	vpxor	%xmm3, %xmm3, %xmm3	# tmp3268
	movq	16(%rbp), %rax	# out, out
	movl	%esi, %edx	# chunk_remaining, chunk_remaining
	leaq	240(%rsp), %r9	#, tmp2664
	vmovdqa	%xmm3, 240(%rsp)	# tmp3268, MEM[(uint8_t[16] *)&pad_block]
	cmpl	$8, %esi	#, chunk_remaining
	jnb	.L73	#,
.L21:
	xorl	%edi, %edi	# tmp2671
	testb	$4, %dl	#, chunk_remaining
	je	.L24	#,
	movl	(%rax), %edi	#* out, tmp2673
	movl	%edi, (%r9)	# tmp2673,
	movl	$4, %edi	#, tmp2671
.L24:
	testb	$2, %dl	#, chunk_remaining
	je	.L25	#,
	movzwl	(%rax,%rdi), %r8d	#, tmp2676
	movw	%r8w, (%r9,%rdi)	# tmp2676,
	addq	$2, %rdi	#, tmp2671
.L25:
	andl	$1, %edx	#, chunk_remaining
	je	.L26	#,
	movzbl	(%rax,%rdi), %eax	#, tmp2679
	movb	%al, (%r9,%rdi)	# tmp2679,
.L26:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovq	%xmm2, %r10	# tmp3261, m0_2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:180:             memcpy(pad_block, out, chunk_remaining);
	movq	240(%rsp), %rax	# MEM[(uint8_t[16] *)&pad_block], pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:181:             out += chunk_remaining;
	addq	%rsi, 16(%rbp)	# chunk_remaining, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vpextrq	$1, %xmm2, %r11	# tmp3261, m0_2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:180:             memcpy(pad_block, out, chunk_remaining);
	movq	248(%rsp), %rdx	# MEM[(uint8_t[16] *)&pad_block], pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rsi	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
	vpextrq	$1, %xmm0, %rdi	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rax, %r10	# pad_block, m0_2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r8	# pad_block, _2809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rdx, %r11	# pad_block, m0_2808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rsi, %r10	# poly_ctx_accumulator_I_lsm.111, _2814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rdx, %r9	# pad_block, _2809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_2811, m2_2811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rdi, %r11	# poly_ctx_accumulator_I_lsm.111, _2814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm2, %rsi	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r8	#, _2809, _2809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm2, %rdi	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r9	#, _2809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rsi, %r8	# tmp3261, m1_2810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %rsi	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rdi, %r9	#, m1_2810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%rsi, %r8	# poly_ctx_accumulator_I_lsm.112, _2816
	vpextrq	$1, %xmm6, %rdi	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _2814, _956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	adcq	%rdi, %r9	# poly_ctx_accumulator_I_lsm.112, _2816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rsi	#, _956, _956
	movq	%r11, %rdi	# _2814, _956
	shrq	$50, %rdi	#, _956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r8	# _956, _955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rsi	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %r9	# _956, _955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_2811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %r10	# tmp3261, _952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_2811
	movq	%rax, %rsi	# m2_2811, m2_2811
	movq	%rdx, %rdi	# m2_2811, m2_2811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	vmovq	%xmm12, %rax	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	addq	$268435456, %rsi	#, _5796
	vpextrq	$1, %xmm12, %rdx	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	adcq	$0, %rdi	#, _5796
	addq	%rax, %rsi	# poly_ctx_accumulator_I_lsm.113, _2818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r8, %rax	# _955, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	%rdx, %rdi	# poly_ctx_accumulator_I_lsm.113, _2818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r9, %rax	#, _945, _945
	movq	%r9, %rdx	# _955, _945
	shrq	$50, %rdx	#, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _945, _944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rdi	# _945, _944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r14	# _944, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rdx	# poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r8	# tmp3261, _941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r15	# _944, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rax	# poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %r14	#, _934, _934
	shrq	$50, %r15	#, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r14	# poly_ctx_accumulator_I_lsm.114, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r15	# poly_ctx_accumulator_I_lsm.114, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %r12	# _933, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm4, %rdx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %rsi	# tmp3261, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %r13	# _933, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r12	#, _923, _923
	shrq	$50, %r13	#, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# poly_ctx_accumulator_I_lsm.115, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r13	# poly_ctx_accumulator_I_lsm.115, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r14	# tmp3261, _919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _922, _912
	shrdq	$50, %r13, %rax	#, _912, _912
	movq	%r13, %rdx	# _922, _912
	shrq	$50, %rdx	#, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rcx	# _912, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rbx	# _912, poly_ctx_accumulator_I_lsm.116
	vmovq	%rcx, %xmm8	# poly_ctx_accumulator_I_lsm.116, _911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rax, %r12	# tmp3261, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm8, %xmm8	#, poly_ctx_accumulator_I_lsm.116, _911, _911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r13	#, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm14, %rcx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _911, _901
	vmovq	%xmm8, %rax	# _911, _901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm14, %rbx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rax	#, _901, _901
	shrq	$50, %rdx	#, _901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r12, %xmm5	# _922, _908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.117, _901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
	vpinsrq	$1, %r13, %xmm5, %xmm5	#, _922, _908, _908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.117, _901
	movq	%rax, 208(%rsp)	# _901, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm8, %rax	# _911, _911
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, 216(%rsp)	# _901, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	112(%rsp), %rcx	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# _911, _911
	andq	%rbx, %rdx	#, _911
	vmovq	%rax, %xmm8	# _911, _897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	120(%rsp), %rbx	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _911, _897, _897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp3887
	mulx	%r10, %rax, %rdx	# _952, p0, p0
	vmovq	%rax, %xmm18	# p0, p0
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%rcx, %rdx	# _5677, tmp3889
	mulx	%r10, %rax, %rdx	# _952, _2834, _2834
	vmovq	%rax, %xmm6	# _2834, _2834
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2834, _2834, _2834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp3891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rax	# _2834, _2834
	mulx	%r8, %r12, %r13	# _941, _2836, _2836
	vpextrq	$1, %xmm6, %rdx	# _2834, _2834
	addq	%r12, %rax	# _2836, _2834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	128(%rsp), %r12	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	adcq	%r13, %rdx	# _2836, _2834
	vmovq	%rax, %xmm6	# _2834, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	136(%rsp), %r13	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2834, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%r10, %r10, %r11	# _952, _2838, _2838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%rcx, %rdx	# _5677, tmp3896
	mulx	%r8, %rax, %rdx	# _941, _2839, _2839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	addq	%rax, %r10	# _2839, _2840
	adcq	%rdx, %r11	# _2839, _2840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%r12, %rdx	# _5675, tmp3899
	mulx	%rsi, %rax, %rdx	# _930, _2842, _2842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	addq	%r10, %rax	# _2840, _2842
	adcq	%r11, %rdx	# _2840, _2842
	vmovq	%rax, %xmm12	# _2842, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rax	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _2842, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%r8, %r8, %r9	# _941, _2844, _2844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%rcx, %rdx	# _5677, tmp3902
	mulx	%rsi, %r10, %r11	# _930, _2845, _2845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r12, %rdx	# _5675, tmp3903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r10, %r8	# _2845, _2846
	adcq	%r11, %r9	# _2845, _2846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r14, %r10, %r11	# _919, _2848, _2848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rsi, %rsi, %rdi	# _930, _2850, _2850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rcx, %rdx	# _5677, tmp3905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r8, %r10	# _2846, p3
	adcq	%r9, %r11	# _2846, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r14, %r8, %r9	# _919, _2851, _2851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r12, %rdx	# _5675, tmp3906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r8, %rsi	# _2851, _2852
	adcq	%r9, %rdi	# _2851, _2852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm5, %r9	# _908, tmp4520
	mulx	%r9, %r8, %r9	# tmp4520, _2854, _2854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%r14, %r14, %r15	# _919, _2856, _2856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%rcx, %rdx	# _5677, tmp3909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r8, %rsi	# _2854, _2852
	adcq	%r9, %rdi	# _2854, _2852
	vmovq	%rsi, %xmm22	# _2852, p4
	vpinsrq	$1, %rdi, %xmm22, %xmm22	#, _2852, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %rdi	# _908, tmp4519
	mulx	%rdi, %rsi, %rdi	# tmp4519, _2857, _2857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm8, %rdx	# _897, tmp3910
	mulx	%r12, %r8, %r9	# _5675, _2860, _2860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r14, %rsi	# _2856, _2858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r12, %r14	# _5675, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%r15, %rdi	# _2856, _2858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r8, %rsi	# _2860, _2858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r13, %r15	# _5675, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r14, %r8	# _5675, tmp2722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%r9, %rdi	# _2860, _2858
	vmovq	%rsi, %xmm14	# _2858, p5
	vpinsrq	$1, %rdi, %xmm14, %xmm14	#, _2858, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm5, %rdi	# _908, tmp4518
	mulx	%rdi, %r12, %r13	# tmp4518, _2862, _2862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm8, %rdx	# _897, tmp3913
	mulx	%rcx, %rsi, %rdi	# _5677, _2863, _2863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	216(%rsp), %rdx	# %sfp, _900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rsi, %r12	# _2863, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	208(%rsp), %rsi	# %sfp, tmp2723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rdi, %r13	# _2863, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rdx, %r8	# _900, tmp2722
	movq	%r14, %rdx	# _5675, tmp3916
	movq	208(%rsp), %r14	# %sfp, _900
	imulq	%r15, %rsi	# _5675, tmp2723
	movq	216(%rsp), %r15	# %sfp, _900
	addq	%rsi, %r8	# tmp2723, tmp2724
	mulx	%r14, %rsi, %rdi	# _900, _2866, _2866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %rdx	# _897, tmp3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rdi, %r8	# _2866, tmp2726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rsi, %r12	# _2866, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rbx, %rsi	# _5677, tmp2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r8, %r13	# _2866, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%r14, %rsi	# _900, tmp2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%r12, %xmm0	# _2864, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %r8	# _5677, tmp2728
	imulq	%r15, %r8	# _900, tmp2728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, _2864, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	mulx	%rax, %r12, %r13	# _5678, _2868, _2868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %rdx	# _5677, tmp3922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm12, %rcx	# p2, p2
	vpextrq	$1, %xmm12, %rbx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rsi, %r8	# tmp2729, tmp2730
	mulx	%r14, %rsi, %rdi	# _900, _2869, _2869
	addq	%rdi, %r8	# _2869, tmp2732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %rsi	# _2868, p7_2870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r8, %rdi	# tmp2732, _2869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%rsi, %r8	# p7_2870, tmp2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	adcq	%r13, %rdi	# _2868, p7_2870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	salq	$3, %r8	#, tmp2735
	movq	%rdi, %r9	# p7_2870,
	shldq	$3, %rsi, %r9	#, tmp2735,
	subq	%rsi, %r8	# p7_2870, tmp2736
	sbbq	%rdi, %r9	# p7_2870,
	shldq	$4, %r8, %r9	#, tmp2737,
	salq	$4, %r8	#, tmp2737
	addq	%r8, %rsi	# tmp2737, _2872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vmovq	%xmm18, %r8	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%r9, %rdi	#, _2872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	addq	%rsi, %r8	# _2872, p0
	vpextrq	$1, %xmm18, %r9	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	%rax, %rsi	# _5678, tmp2739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%rdi, %r9	# _2872, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	mulq	%r14	# _900
	imulq	%r15, %rsi	# _900, tmp2739
	addq	%rdx, %rsi	# _33, tmp2743
	movq	%rsi, %rdx	# tmp2743, _33
	movq	%rax, %rsi	# _33, tmp2745
	movq	%rdx, %rdi	# _33,
	salq	$3, %rsi	#, tmp2745
	shldq	$3, %rax, %rdi	#, tmp2745,
	subq	%rax, %rsi	# _33, tmp2746
	sbbq	%rdx, %rdi	# _33,
	shldq	$4, %rsi, %rdi	#, tmp2747,
	salq	$4, %rsi	#, tmp2747
	addq	%rax, %rsi	# _33, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	vmovq	%xmm6, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# _33, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%rax, %rsi	# p1, p1
	vpextrq	$1, %xmm6, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r8, %rax	# p0, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r9, %rdx	# p0, _2876
	shrdq	$50, %r9, %rax	#, _2876, _2876
	shrq	$50, %rdx	#, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rsi, %rax	# p1, p1
	adcq	%rdi, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	movq	%rax, %rsi	# p1, _2879
	shrdq	$50, %rdx, %rsi	#, _2879, _2879
	movq	%rdx, %rdi	# p1, _2879
	shrq	$50, %rdi	#, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rsi, %rcx	# _2879, p2
	adcq	%rdi, %rbx	# _2879, p2
	vmovq	%rcx, %xmm20	# p2, p2
	vpinsrq	$1, %rbx, %xmm20, %xmm20	#, p2, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %rdi	# p2, _2882
	vmovq	%xmm20, %rsi	# p2, _2882
	shrdq	$50, %rdi, %rsi	#, _2882, _2882
	shrq	$50, %rdi	#, _2882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%r10, %rsi	# p3, _2882
	adcq	%r11, %rdi	# p3, _2882
	vmovq	%rsi, %xmm18	# _2882, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm22, %rsi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rdi, %xmm18, %xmm18	#, _2882, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm22, %rdi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %r15	# p3, _2885
	vmovq	%xmm18, %r14	# p3, _2885
	shrdq	$50, %r15, %r14	#, _2885, _2885
	shrq	$50, %r15	#, _2885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rsi, %r14	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm14, %rsi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	adcq	%rdi, %r15	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r14, %r12	# p4, _2888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm14, %rdi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r15, %r13	# p4, _2888
	shrdq	$50, %r15, %r12	#, _2888, _2888
	shrq	$50, %r13	#, _2888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rsi, %r12	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm0, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	adcq	%rdi, %r13	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r12, %r10	# p5, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm0, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r13, %r11	# p5, _2891
	shrdq	$50, %r13, %r10	#, _2891, _2891
	shrq	$50, %r11	#, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rsi, %r10	# p6, p6
	adcq	%rdi, %r11	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r10, %rsi	# p6, _2894
	movq	%r11, %rdi	# p6, _2894
	shrdq	$50, %r11, %rsi	#, _2894, _2894
	shrq	$50, %rdi	#, _2894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rsi, %rcx	# _2894, _2894
	movq	%rdi, %rbx	# _2894, _2894
	shldq	$3, %rsi, %rdi	#, tmp2757,
	salq	$3, %rsi	#, tmp2757
	subq	%rcx, %rsi	# _2894, tmp2758
	sbbq	%rbx, %rdi	# _2894,
	shldq	$4, %rsi, %rdi	#, tmp2759,
	salq	$4, %rsi	#, tmp2759
	addq	%rcx, %rsi	# _2894, _2895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%rbx, %rdi	# _2894, _2895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%rcx, %r8	# tmp3261, _2878
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rbx, %r9	#, _2878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r8, %rsi	# _2878, _2896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm2, %r8	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %rdi	# _2878, _2896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rcx	# _2896, _1022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm2, %r9	# tmp3261,
	andq	%r8, %rax	# tmp3261, _2881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rcx	#, _1022, _1022
	movq	%rdi, %rbx	# _2896, _1022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r9, %rdx	#, _2881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _1022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# _1022, _1021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# _1022, _1021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r8, %rsi	# tmp3261, _2896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r8	# _1021, _1011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdi	#, _2896
	vmovq	%rsi, %xmm0	# _2896, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm20, %rsi	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r9	# _1021, _1011
	shrdq	$50, %rdx, %r8	#, _1011, _1011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _2896, poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%rcx, %rsi	# tmp3261, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r9	#, _1011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %rdi	# p2, p2
	andq	%rbx, %rdi	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r8, %rsi	# _1011, _1010
	adcq	%r9, %rdi	# _1011, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %rax	# tmp3261, _1021
	andq	%rbx, %rdx	#, _1021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r8	# _1010, _1000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm6	# _1021, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm18, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r9	# _1010, _1000
	shrdq	$50, %rdi, %r8	#, _1000, _1000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _1021, poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%rcx, %rax	# tmp3261, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r9	#, _1000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %rdx	# p3, p3
	andq	%rbx, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r8, %rax	# _1000, _999
	adcq	%r9, %rdx	# _1000, _999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %rsi	# tmp3261, _1010
	andq	%rbx, %rdi	#, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%rcx, %r14	# tmp3261, _2890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm12	# _1010, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rsi	# _999, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%rbx, %r15	#, _2890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rsi	#, _989, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _1010, poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rdi	# _999, _989
	shrq	$50, %rdi	#, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r14	# _989, _988
	adcq	%rdi, %r15	# _989, _988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdi	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rcx, %r12	# tmp3261, _2893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rdx	#, _999
	vmovq	%rax, %xmm10	# _999, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rax	# _988, _978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rdi, %r13	#, _2893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rax	#, _978, _978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _999, poly_ctx_accumulator_I_lsm.114, poly_ctx_accumulator_I_lsm.114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %rdx	# _988, _978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovdqa	%xmm10, 528(%rsp)	# poly_ctx_accumulator_I_lsm.114, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# _978, _977
	adcq	%rdx, %r13	# _978, _977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _977, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rcx, %r10	# tmp3261, _2897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r15	#, _988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %rax	#, _967, _967
	movq	%r13, %rdx	# _977, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r14	# tmp3261, _988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rdi, %r11	#, _2897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm4	# _988, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _2897, _967
	adcq	%r11, %rdx	# _2897, _967
	vmovq	%rax, %xmm14	# _967, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r12	# tmp3261, _977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _967, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	vmovq	%r12, %xmm8	# _977, poly_ctx_accumulator_I_lsm.116
	andq	%rdx, %r13	#, _977
	vpinsrq	$1, %r15, %xmm4, %xmm4	#, _988, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovdqa	%xmm14, 576(%rsp)	# poly_ctx_accumulator_I_lsm.117, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm8, %xmm8	#, _977, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	vmovdqa	%xmm4, 544(%rsp)	# poly_ctx_accumulator_I_lsm.115, poly_ctx.accumulator[4]
	vmovdqa	%xmm8, 560(%rsp)	# poly_ctx_accumulator_I_lsm.116, poly_ctx.accumulator[5]
	jmp	.L20	#
.L27:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	movq	184(%rsp), %rsi	# %sfp, chunk_size
	movq	16(%rbp), %r8	# out, out
	xorl	%eax, %eax	# i
	leaq	384(%rsp), %rdx	#, ivtmp.174
	movq	152(%rsp), %rdi	# %sfp, plaintext
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movzbl	(%rdx), %ecx	# MEM[(unsigned char *)_5811], MEM[(unsigned char *)_5811]
	xorb	(%rdi,%rax), %cl	# MEM[(const uint8_t *)plaintext_3032 + i_5614 * 1], _5608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	addq	$1, %rdx	#, ivtmp.174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movb	%cl, (%r8,%rax)	# _5608, MEM[(uint8_t *)out_3035 + i_5614 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	addq	$1, %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	cmpq	%rax, %rsi	# i, chunk_size
	jne	.L16	#,
	jmp	.L17	#
.L73:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:180:             memcpy(pad_block, out, chunk_remaining);
	movl	%esi, %edi	# chunk_remaining, tmp2667
	movq	%rax, %r9	# out, out
	xorl	%eax, %eax	# tmp2666
	andl	$-8, %edi	#, tmp2667
.L22:
	movl	%eax, %ecx	# tmp2666, tmp2668
	addl	$8, %eax	#,
	movq	(%r9,%rcx), %r8	# MEM <char[1:(sizetype) chunk_remaining_55]> [(void *)out_71], tmp2669
	movq	%r8, 240(%rsp,%rcx)	# tmp2669, MEM <char[1:(sizetype) chunk_remaining_55]> [(void *)&pad_block]
	cmpl	%edi, %eax	# tmp2667, tmp2666
	jb	.L22	#,
	leaq	240(%rsp,%rax), %r9	#, tmp2664
	addq	16(%rbp), %rax	# out, out
	jmp	.L21	#
.L71:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:148:         memcpy(pad_block, aad_ptr, remaining_aad);
	vpxor	%xmm1, %xmm1, %xmm1	# tmp3267
	movl	%eax, %ecx	# remaining_aad, remaining_aad
	leaq	224(%rsp), %rdi	#, tmp2393
	movq	%r15, %rdx	# aad, aad
	vmovdqa	%xmm1, 224(%rsp)	# tmp3267, MEM[(uint8_t[16] *)&pad_block]
	cmpl	$8, %eax	#, remaining_aad
	jnb	.L74	#,
.L8:
	xorl	%eax, %eax	# tmp2400
	testb	$4, %cl	#, remaining_aad
	jne	.L75	#,
	testb	$2, %cl	#, remaining_aad
	jne	.L76	#,
.L12:
	andl	$1, %ecx	#, remaining_aad
	jne	.L77	#,
.L13:
	movq	224(%rsp), %rax	# MEM[(uint8_t[16] *)&pad_block], pad_block
	movq	232(%rsp), %rdx	# MEM[(uint8_t[16] *)&pad_block], pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm7	#, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %r15	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rax, %rsi	# pad_block, m0_780
	movq	%rdx, %rdi	# pad_block, m0_780
	vmovq	%xmm7, %rcx	# tmp2410, tmp2410
	vpextrq	$1, %xmm7, %rbx	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm7, %r9	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rcx, %rsi	# tmp2410, m0_780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rcx	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rbx, %rdi	#, m0_780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rcx, %rsi	# poly_ctx_accumulator_I_lsm.111, _786
	vpextrq	$1, %xmm0, %rbx	# poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %rcx	# pad_block, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_783, m2_783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rbx, %rdi	# poly_ctx_accumulator_I_lsm.111, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %rcx	#, _781, _781
	movq	%rdx, %rbx	# pad_block, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %rbx	#, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r9, %rcx	# tmp2410, m1_782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %r9	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r11	# _786, _5376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r10, %rbx	#, m1_782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%r9, %rcx	# poly_ctx_accumulator_I_lsm.112, _788
	vpextrq	$1, %xmm6, %r10	# poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
	adcq	%r10, %rbx	# poly_ctx_accumulator_I_lsm.112, _788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _786, _5376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm7, %r9	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5376
	shrdq	$50, %rdi, %r10	#, _5376, _5376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rcx	# _5376, _5375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rbx	# _5376, _5375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rsi	# tmp2410, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r10, %rdi	#, _786
	vmovq	%rsi, %xmm3	# _786, _5371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	vmovq	%xmm12, %rsi	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	addq	$268435456, %rax	#, _5612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm3, %xmm3	#, _786, _5371, _5371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	$0, %rdx	#, _5612
	addq	%rsi, %rax	# poly_ctx_accumulator_I_lsm.113, _790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rsi	# _5375, _5365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:62:     poly_ctx->accumulator[2] += m2;
	vpextrq	$1, %xmm12, %rdi	# poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
	adcq	%rdi, %rdx	# poly_ctx_accumulator_I_lsm.113, _790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rsi	#, _5365, _5365
	movq	%rbx, %rdi	# _5375, _5365
	shrq	$50, %rdi	#, _5365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rax	# _5365, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rsi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rdx	# _5365, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _5364, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
	andq	%r9, %rcx	# tmp2410, _5375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _5364, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rbx	#, _5375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _5350, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rcx, %xmm0	# _5375, _5360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	528(%rsp), %r12	# poly_ctx.accumulator[3], _5349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _5375, _5360, _5360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	536(%rsp), %r13	# poly_ctx.accumulator[3], _5349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdi	# _5349, _5339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %rdx	#, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rsi	# _5349, _5339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rax	# tmp2410, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %rsi	#, _5339, _5339
	shrq	$50, %rdi	#, _5339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm1	# _5364, _5345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	544(%rsp), %rsi	# poly_ctx.accumulator[4], _5338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _5338, _795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	552(%rsp), %rdi	# poly_ctx.accumulator[4], _5338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r12	# tmp2410, _5334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r11	# _5338, _795
	shrdq	$50, %rdi, %r10	#, _795, _795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _5364, _5345, _5345
	vpextrq	$1, %xmm7, %rdx	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	560(%rsp), %r10	# poly_ctx.accumulator[5], _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm3, %rax	# _5371, tmp4761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	568(%rsp), %r11	# poly_ctx.accumulator[5], _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rcx	# _796, _5567
	movq	%r11, %rbx	# _796, _5567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rsi	# tmp2410, _798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rcx	#, _5567, _5567
	shrq	$50, %rbx	#, _5567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	576(%rsp), %rcx	# poly_ctx.accumulator[6], _5566
	adcq	584(%rsp), %rbx	# poly_ctx.accumulator[6], _5566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r11	#, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp3593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r10	# tmp2410, _796
	vmovq	%r10, %xmm5	# _796, _5562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	112(%rsp), %r10	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%rax, %rax, %rdx	# tmp4761, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm5, %xmm5	#, _796, _5562, _5562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	120(%rsp), %r11	# %sfp, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%rax, %xmm2	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm3, %rax	# _5371, tmp4760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:73:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rax, %rax, %rdx	# tmp4760, _810, _810
	vmovq	%rax, %xmm6	# _810, _810
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _810, _810, _810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _5360, tmp3597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r10, %r8, %r9	# _5677, _811, _811
	vmovq	%xmm6, %rax	# _810, _810
	vpextrq	$1, %xmm6, %rdx	# _810, _810
	addq	%r8, %rax	# _811, _810
	adcq	%r9, %rdx	# _811, _810
	vmovq	%rax, %xmm6	# _810, _117
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _810, _117, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm1, %rdx	# _5345, tmp4558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:75:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	128(%rsp), %r8, %r9	# %sfp, _814, _814
	vmovq	%xmm6, %rax	# _117, _117
	vpextrq	$1, %xmm6, %rdx	# _117, _117
	addq	%r8, %rax	# _814, _117
	adcq	%r9, %rdx	# _814, _117
	vmovq	%rax, %xmm6	# _117, p2
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _117, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm0, %rdx	# _5360, tmp3604
	mulx	%r15, %rax, %rdx	# _5678, _816, _816
	vmovq	%rax, %xmm4	# _816, _816
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _816, _816, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm1, %rdx	# _5345, tmp4556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r10, %r8, %r9	# _5677, _817, _817
	vmovq	%xmm4, %rax	# _816, _816
	vpextrq	$1, %xmm4, %rdx	# _816, _816
	addq	%r8, %rax	# _817, _816
	adcq	%r9, %rdx	# _817, _816
	vmovq	%rax, %xmm4	# _816, _15
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _816, _15, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp3610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _15, _15
	mulx	%r12, %r8, %r9	# _5334, _820, _820
	vpextrq	$1, %xmm4, %rdx	# _15, _15
	addq	%r8, %rax	# _820, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	128(%rsp), %r8	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	adcq	%r9, %rdx	# _820, _15
	vmovq	%rax, %xmm4	# _15, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm1, %rax	# _5345, tmp4555
	movq	%r15, %r9	# _5678, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:76:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _15, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r15, %rdx	# _5678, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%rax, %r14, %r15	# tmp4555, _822, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rdx	# _5677, tmp3615
	mulx	%r12, %rax, %rdx	# _5334, _823, _823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rax, %r14	# _823, _822
	adcq	%rdx, %r15	# _823, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	128(%rsp), %rdx	# %sfp, tmp3618
	mulx	%rsi, %rax, %rdx	# _798, _826, _826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r14, %rax	# _3044, _826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %r14	# _5677, _5677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	adcq	%r15, %rdx	# _3044, _826
	vmovq	%rax, %xmm8	# _826, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %r15	# _5562, tmp4550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:77:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _826, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r9, %rdx	# _5678, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	136(%rsp), %r9	# %sfp, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r12, %r12, %r13	# _5334, _828, _828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r10, %rdx	# _5677, tmp3621
	mulx	%rsi, %rax, %rdx	# _798, _829, _829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r12, %rax	# _828, _829
	adcq	%r13, %rdx	# _828, _829
	vmovq	%rax, %xmm1	# _829, _3040
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _829, _3040, _3040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r8, %rdx	# _5675, tmp3622
	mulx	%r15, %r12, %r13	# tmp4550, _832, _832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm1, %rax	# _3040, _3040
	vpextrq	$1, %xmm1, %rdx	# _3040, _3040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r11, %r15	# _5677, _5677
	vmovq	%xmm5, %r11	# _5562, tmp4548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:78:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %r12	# _3040, p5
	adcq	%rdx, %r13	# _3040, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rsi, %rsi, %rdi	# _798, _834, _834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %rdx	# _5677, tmp3624
	mulx	%r11, %rax, %rdx	# tmp4548, _835, _835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rax, %rsi	# _835, _3069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r9, %rax	# _5675, tmp2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rdx, %rdi	# _835, _3069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rbx, %r8	# _5566, tmp2453
	movq	128(%rsp), %rdx	# %sfp, tmp3627
	imulq	%rcx, %rax	# _5566, tmp2454
	leaq	(%r8,%rax), %r11	#, tmp2455
	mulx	%rcx, %rax, %rdx	# _5566, _838, _838
	addq	%rdx, %r11	# _838, tmp2457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rax, %rsi	# _838, _3069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r15, %rax	# _5677, tmp2460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rdx	# %sfp, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%rsi, %xmm12	# _3069, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r14, %rsi	# _5677, tmp2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r11, %rdi	# _838, _3069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rcx, %rax	# _5566, tmp2460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:79:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _3069, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm5, %rdi	# _5562, tmp4547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rbx, %rsi	# _5566, tmp2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	mulx	%rdi, %r10, %r11	# tmp4547, _840, _840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r14, %rdx	# _5677, tmp3632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vpextrq	$1, %xmm2, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm12, %r8	# p6, p6
	vpextrq	$1, %xmm12, %r9	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rax, %rsi	# tmp2460, tmp2461
	mulx	%rcx, %rax, %rdx	# _5566, _841, _841
	addq	%rdx, %rsi	# _841, tmp2463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:80:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rax, %r10	# _841, p7_842
	adcq	%rsi, %r11	# _841, p7_842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%r10, %rax	# p7_842, tmp2466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	vmovq	%xmm2, %rsi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%r11, %rdx	# p7_842,
	salq	$3, %rax	#, tmp2466
	shldq	$3, %r10, %rdx	#, tmp2466,
	subq	%r10, %rax	# p7_842, tmp2467
	sbbq	%r11, %rdx	# p7_842,
	shldq	$4, %rax, %rdx	#, tmp2468,
	salq	$4, %rax	#, tmp2468
	addq	%r10, %rax	# p7_842, _844
	adcq	%r11, %rdx	# p7_842, _844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	addq	%rax, %rsi	# _844, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm3, %rax	# _5371, tmp4759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	adcq	%rdx, %rdi	# _844, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%r14, %rdx	# _5677, tmp3636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%rsi, %r10	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%rax, %r14, %r15	# tmp4759, _806, _806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _5360, tmp3637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:83:     p0 += p7 * 113;
	movq	%rdi, %r11	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:74:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	128(%rsp), %rax, %rdx	# %sfp, _808, _808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%rax, %r14	# _808, _126
	adcq	%rdx, %r15	# _808, _126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	movq	176(%rsp), %rdx	# %sfp, tmp2473
	imulq	%rbx, %rdx	# _5566, tmp2473
	movq	%rdx, %rsi	# tmp2473, tmp2473
	movq	176(%rsp), %rdx	# %sfp, _5678
	mulx	%rcx, %rax, %rdx	# _5566, _42, _42
	addq	%rdx, %rsi	# _42, tmp2477
	movq	%rax, %rcx	# _42, tmp2479
	movq	%rsi, %rbx	# _42,
	salq	$3, %rcx	#, tmp2479
	movq	%rsi, %rdx	# tmp2477, _42
	shldq	$3, %rax, %rbx	#, tmp2479,
	subq	%rax, %rcx	# _42, tmp2480
	sbbq	%rsi, %rbx	# _42,
	shldq	$4, %rcx, %rbx	#, tmp2481,
	salq	$4, %rcx	#, tmp2481
	addq	%rcx, %rax	# tmp2481, _846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r10, %rcx	# p0, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%rbx, %rdx	#, _846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	addq	%r14, %rax	# _126, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%rdi, %rbx	# p0, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:84:     p1 += p8 * 113;
	adcq	%r15, %rdx	# _126, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	shrdq	$50, %rdi, %rcx	#, _848, _848
	shrq	$50, %rbx	#, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rax, %rcx	# p1, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	adcq	%rdx, %rbx	# p1, _848
	vmovq	%rcx, %xmm2	# _848, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _848, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm2, %r15	# p1, _851
	vmovq	%xmm2, %r14	# p1, _851
	shrdq	$50, %r15, %r14	#, _851, _851
	shrq	$50, %r15	#, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %r14	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm4, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	adcq	%rdx, %r15	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r14, %rsi	# p2, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r15, %rdi	# p2, _854
	shrdq	$50, %r15, %rsi	#, _854, _854
	shrq	$50, %rdi	#, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%rax, %rsi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm8, %rax	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	adcq	%rdx, %rdi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rsi, %rcx	# p3, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rdi, %rbx	# p3, _857
	shrdq	$50, %rdi, %rcx	#, _857, _857
	shrq	$50, %rbx	#, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rax, %rcx	# p4, p4
	adcq	%rdx, %rbx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%rcx, %rax	# p4, _860
	movq	%rbx, %rdx	# p4, _860
	shrdq	$50, %rbx, %rax	#, _860, _860
	shrq	$50, %rdx	#, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%r12, %rax	# p5, p5
	adcq	%r13, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rax, %r12	# p5, _863
	shrdq	$50, %rdx, %r12	#, _863, _863
	movq	%rdx, %r13	# p5, _863
	shrq	$50, %r13	#, _863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%r12, %r8	# _863, p6
	adcq	%r13, %r9	# _863, p6
	vmovq	%r8, %xmm8	# p6, p6
	vpinsrq	$1, %r9, %xmm8, %xmm8	#, p6, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shrdq	$50, %r9, %r8	#, _866, _866
	shrq	$50, %r9	#, _866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r8, %r12	# _866, tmp2491
	movq	%r9, %r13	# _866,
	shldq	$3, %r12, %r13	#, tmp2491,
	salq	$3, %r12	#, tmp2491
	subq	%r8, %r12	# _866, tmp2492
	sbbq	%r9, %r13	# _866,
	shldq	$4, %r12, %r13	#, tmp2493,
	salq	$4, %r12	#, tmp2493
	addq	%r8, %r12	# _866, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm7, %r8	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %r13	# _866, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:86:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm7, %r9	# tmp2410,
	andq	%r8, %r10	# tmp2410, _850
	andq	%r9, %r11	#, _850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %r12	# _850, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm2, %r10	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:93:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r11, %r13	# _850, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r8, %r10	# tmp2410, p1
	vpextrq	$1, %xmm2, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r12, %r8	# _867, _868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %r12	#, _5428, _5428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:87:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r9, %r11	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r13, %r9	# _867, _868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %r10	# _5428, _5427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm7, %r12	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %r11	# _5428, _5427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r8	# tmp2410, _868
	vpextrq	$1, %xmm7, %r13	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r12, %r14	# tmp2410, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r13, %r9	#, _868
	vmovq	%r8, %xmm0	# _868, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %r13	# _5427, _5417
	movq	%r10, %r12	# _5427, _5417
	shrdq	$50, %r13, %r12	#, _5417, _5417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#, _868, poly_ctx_accumulator_I_lsm.111, poly_ctx_accumulator_I_lsm.111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm7, %r8	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:88:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm7, %r9	# tmp2410,
	andq	%r9, %r15	#, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %r14	# _5417, _5416
	adcq	%r13, %r15	# _5417, _5416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r10	# tmp2410, _5427
	andq	%r9, %r11	#, _5427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r8, %rsi	# tmp2410, _859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm6	# _5427, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:89:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
	andq	%r10, %rdi	#, _859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %r10	# _5416, _5402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _5427, poly_ctx_accumulator_I_lsm.112, poly_ctx_accumulator_I_lsm.112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %r11	# _5416, _5402
	shrdq	$50, %r15, %r10	#, _5402, _5402
	shrq	$50, %r11	#, _5402
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rsi	# _5402, _5401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdi	# _5402, _5401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r10, %r15	#, _5416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r10, %rbx	#, _862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _5401, _5391
	shrdq	$50, %rdi, %r10	#, _5391, _5391
	movq	%rdi, %r11	# _5401, _5391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:90:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r8, %rcx	# tmp2410, _862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r14	# tmp2410, _5416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rcx	# _5391, _5390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rbx	# _5391, _5390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp2410, tmp2513
	andq	%r10, %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r8, %rax	# tmp2410, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rsi, 528(%rsp)	# tmp2513, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rsi	# _5390, _874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm12	# _5416, poly_ctx_accumulator_I_lsm.113
	movq	%rdi, 536(%rsp)	#, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rsi	#, _874, _874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r15, %xmm12, %xmm12	#, _5416, poly_ctx_accumulator_I_lsm.113, poly_ctx_accumulator_I_lsm.113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:91:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rdi, %rdx	#, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rbx, %rdi	# _5390, _874
	shrq	$50, %rdi	#, _874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rax	# _874, _875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm8, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rdx	# _874, _875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rcx	# tmp2410, tmp2518
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r8, %rsi	# tmp2410, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rbx	#,
	movq	%rcx, 544(%rsp)	# tmp2518, poly_ctx.accumulator[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _875, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm8, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _11, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rbx, 552(%rsp)	#, poly_ctx.accumulator[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rbx	# _875, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:94:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r10, %rdi	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rcx	# _869, tmp2522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rsi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rbx	# _869,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2410, tmp2524
	andq	%rsi, %rdx	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:97:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, 576(%rsp)	# tmp2522, poly_ctx.accumulator[6]
	movq	%rbx, 584(%rsp)	#, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:98:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rax, 560(%rsp)	# tmp2524, poly_ctx.accumulator[5]
	movq	%rdx, 568(%rsp)	#, poly_ctx.accumulator[5]
	jmp	.L7	#
.L74:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:148:         memcpy(pad_block, aad_ptr, remaining_aad);
	movl	%eax, %edx	# remaining_aad, tmp2396
	xorl	%eax, %eax	# tmp2395
	andl	$-8, %edx	#, tmp2396
.L9:
	movl	%eax, %esi	# tmp2395, tmp2397
	addl	$8, %eax	#,
	movq	(%r15,%rsi), %rdi	# MEM <char[1:(sizetype) remaining_aad_3041]> [(void *)aad_ptr_3039], tmp2398
	movq	%rdi, 224(%rsp,%rsi)	# tmp2398, MEM <char[1:(sizetype) remaining_aad_3041]> [(void *)&pad_block]
	cmpl	%edx, %eax	# tmp2396, tmp2395
	jb	.L9	#,
	leaq	224(%rsp,%rax), %rdi	#, tmp2393
	leaq	(%r15,%rax), %rdx	#, aad
	jmp	.L8	#
.L77:
	movzbl	(%rdx,%rax), %edx	#, tmp2408
	movb	%dl, (%rdi,%rax)	# tmp2408,
	jmp	.L13	#
.L76:
	movzwl	(%rdx,%rax), %esi	#, tmp2405
	movw	%si, (%rdi,%rax)	# tmp2405,
	addq	$2, %rax	#, tmp2400
	andl	$1, %ecx	#, remaining_aad
	je	.L13	#,
	jmp	.L77	#
.L75:
	movl	(%rdx), %eax	#* aad, tmp2402
	movl	%eax, (%rdi)	# tmp2402,
	movl	$4, %eax	#, tmp2400
	testb	$2, %cl	#, remaining_aad
	je	.L12	#,
	jmp	.L76	#
.L32:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/2_Cache.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm12, %xmm12, %xmm12	# poly_ctx_accumulator_I_lsm.113
	vpxor	%xmm6, %xmm6, %xmm6	# poly_ctx_accumulator_I_lsm.112
	vpxor	%xmm0, %xmm0, %xmm0	# poly_ctx_accumulator_I_lsm.111
	jmp	.L5	#
.L72:
	movl	$1, %r10d	#, _2963
	jmp	.L29	#
	.cfi_endproc
.LFE26:
	.size	chacha20_poly350_aead_cache, .-chacha20_poly350_aead_cache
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
	.align 16
.LC2:
	.quad	1125899906842623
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
