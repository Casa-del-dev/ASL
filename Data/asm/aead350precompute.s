	.file	"3_Precompute.c"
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vmovdqu	16(%rdi), %xmm3	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	(%rdi), %xmm3, %xmm5	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)], MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__154.25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	48(%rdi), %xmm5, %xmm1	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 48B], vect__154.25, vect__156.29
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	16(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 16B], _174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	(%rdi), %r15d	# *working_state_16(D), _175
	vprold	$16, %xmm1, %xmm1	#, vect__156.29, vect_patt_337.32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	48(%rdi), %r9d	# MEM[(uint32_t *)working_state_16(D) + 48B], _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	32(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 32B], _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r15d	# _174, _175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	20(%rdi), %edx	# MEM[(uint32_t *)working_state_16(D) + 20B], _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	52(%rdi), %r8d	# MEM[(uint32_t *)working_state_16(D) + 52B], _156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	32(%rdi), %xmm1, %xmm6	# MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B], vect_patt_337.32, vect__159.36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r9d	# _175, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	36(%rdi), %ebp	# MEM[(uint32_t *)working_state_16(D) + 36B], _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _177, _178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %esi	# _178, _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	8(%rdi), %r13d	# MEM[(uint32_t *)working_state_16(D) + 8B], _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	28(%r12), %ecx	# MEM[(uint32_t *)working_state_16(D) + 28B], _111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm6, %xmm3, %xmm3	# vect__159.36, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B], vect__161.37
	xorl	%esi, %eax	# _180, _182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	40(%r12), %r11d	# MEM[(uint32_t *)working_state_16(D) + 40B], _138
	vprold	$12, %xmm3, %xmm3	#, vect__161.37, vect_patt_340.40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _182, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r15d	# _183, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r15d, %r9d	# _185, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _187, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rsi,%r9), %ebx	#, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	4(%rdi), %esi	# MEM[(uint32_t *)working_state_16(D) + 4B], _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %eax	# _190, _192
	movl	%ebx, -16(%rsp)	# _190, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %esi	# _153, _154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r14d	#, _192, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	24(%rdi), %eax	# MEM[(uint32_t *)working_state_16(D) + 24B], _132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, -12(%rsp)	# _193, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r8d	# _154, _156
	movl	56(%rdi), %edi	# MEM[(uint32_t *)working_state_16(D) + 56B], _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_340.40, vect__154.25, vect__164.41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _156, _157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %ebp	# _157, _159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r13d	# _132, _133
	vpxord	%xmm5, %xmm1, %xmm1	# vect__164.41, vect_patt_337.32, _421
	vpshufd	$147, %xmm5, %xmm4	#, vect__164.41, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %edx	# _159, _161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %edi	# _133, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpshufd	$147, %xmm1, %xmm2	#, _421, vect__124.52
	vpshufd	$78, %xmm1, %xmm8	#, _421, _465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _161, _162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _135, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$8, %xmm1, %xmm1	#, _421, vect_patt_343.45_446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rdx), %r14d	#, _164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	12(%r12), %esi	# MEM[(uint32_t *)working_state_16(D) + 12B], _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %r11d	# _136, _138
	vprold	$8, %xmm8, %xmm8	#, _465, vect_patt_355.62
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	60(%r12), %r10d	# MEM[(uint32_t *)working_state_16(D) + 60B], _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	44(%r12), %ebx	# MEM[(uint32_t *)working_state_16(D) + 44B], _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r14d, %r8d	# _164, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _166, _167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vprold	$8, %xmm2, %xmm2	#, vect__124.52, vect_patt_367.55_459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %esi	# _111, _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %eax	# _138, _140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r10d	# _112, _114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %ebp	# _167, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _140, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r13d	# _141, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _114, _115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %ebx	# _115, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebp, %edx	# _169, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r13d, %edi	# _143, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %ecx	# _117, _119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _171, _172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _145, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r15d	# _172, _91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm6, %xmm1, %xmm1	# vect__159.36, vect_patt_343.45_446, vect__169.46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _119, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %esi	# _120, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edi, %r11d	# _146, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm1, %xmm3, %xmm3	# vect__169.46, vect_patt_340.40, vect__192.72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %r10d	# _122, _124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r11d, %eax	# _148, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, -20(%rsp)	# _122, %sfp
	vprold	$7, %xmm3, %xmm7	#, vect__192.72, vect_patt_334.75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$57, %xmm3, %xmm3	#, vect__192.72, vect__171.47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpshufd	$57, %xmm1, %xmm1	#, vect__169.46, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _150, _151
	vprold	$7, %xmm3, %xmm3	#, vect__171.47, vect_patt_346.50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r10d, %r10d	#, _124, _125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r10d, %ebx	# _125, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r15d, %r10d	# _91, _93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %ecx	# _127, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r10d, %r10d	#, _93, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r10d, %r11d	# _94, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r14d	# _151, _70
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r14d, %r9d	# _70, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _129, _130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r13d	# _130, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpshufd	$78, %xmm6, %xmm6	#, vect__159.36, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r9d, %r9d	#, _72, _73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r9d, %ebx	# _73, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r13d, %r8d	# _49, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpaddd	%xmm8, %xmm6, %xmm6	# vect_patt_355.62, _464, vect__148.63_469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebx, %eax	# _75, _77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _51, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %edx	# _96, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_334.75, _455, vect__28.76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _77, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %eax	# _70, _80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _98, _99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm4, %xmm8, %xmm9	# vect__28.76, vect_patt_355.62, vect__30.77
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %r9d	# _80, _82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	-16(%rsp), %eax	# %sfp, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r15d, %edx	# _91, _101
	vprold	$16, %xmm9, %xmm9	#, vect__30.77, vect_patt_409.80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpaddd	%xmm3, %xmm5, %xmm5	# vect_patt_346.50, vect__164.41, vect__91.51
	movl	-12(%rsp), %r14d	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _94, _103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	vpxord	%xmm5, %xmm2, %xmm2	# vect__91.51, vect_patt_367.55_459, vect__93.56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%rax), %esi	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _103, _104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r11d	# _104, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vprold	$16, %xmm2, %xmm2	#, vect__93.56, vect_patt_373.59_463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %ecx	# _54, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%r11d, %xmm0	# _106, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r9d, %r9d	#, _82, _83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %eax	#, _56, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	-20(%rsp), %ecx	# %sfp, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %eax	# _49, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %ebx	# _83, _85
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _52, _61
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 60(%r12)	# _104, MEM[(uint32_t *)working_state_16(D) + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %ecx	# _193, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _61, _62
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 52(%r12)	# _62, MEM[(uint32_t *)working_state_16(D) + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _62, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpaddd	%xmm9, %xmm1, %xmm1	# vect_patt_409.80, _448, vect__33.81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %edi	# _28, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	%r14d, %eax	# _193, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r9d, 48(%r12)	# _83, MEM[(uint32_t *)working_state_16(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vpxord	%xmm1, %xmm7, %xmm7	# vect__33.81, vect_patt_334.75, vect__35.82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _30, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edi, %ebp	# _31, _33
	vprold	$12, %xmm7, %xmm7	#, vect__35.82, vect_patt_412.85
	vpaddd	%xmm6, %xmm2, %xmm2	# vect__148.63_469, vect_patt_373.59_463, vect__96.64_470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ebp, %eax	# _33, _193
	vpxord	%xmm3, %xmm2, %xmm2	# vect_patt_346.50, vect__96.64_470, vect__98.65
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _35, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %eax	# _28, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebx, %xmm0, %xmm3	# _85, _106, tmp369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vprold	$12, %xmm2, %xmm2	#, vect__98.65, vect_patt_376.68_474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edi, %eax	# _31, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vmovd	%esi, %xmm0	# _64, _64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _40, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %ebp	# _41, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm7, %xmm4, %xmm4	# vect_patt_412.85, vect__28.76, vect__38.86_492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpxord	%xmm9, %xmm4, %xmm4	# vect_patt_409.80, vect__38.86_492, vect__40.87
	vprold	$8, %xmm4, %xmm4	#, vect__40.87, vect_patt_415.90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vpaddd	%xmm5, %xmm2, %xmm2	# vect__91.51, vect_patt_376.68_474, vect__101.69_475
	vmovdqu	%xmm2, (%r12)	# vect__101.69_475, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpinsrd	$1, %ebp, %xmm0, %xmm2	# _43, _64, tmp370
	vpunpcklqdq	%xmm3, %xmm2, %xmm2	# tmp369, tmp370, _509
	vmovdqu	%xmm2, 32(%r12)	# _509, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 32B]
	vpaddd	%xmm4, %xmm1, %xmm1	# vect_patt_415.90, vect__33.81, vect__43.91_498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%xmm4, 56(%r12)	# vect_patt_415.90, MEM[(uint32_t *)working_state_16(D) + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vpxord	%xmm7, %xmm1, %xmm1	# vect_patt_412.85, vect__43.91_498, vect__45.92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm1, %xmm1	#, vect__45.92, vect_patt_418.95_506
	vmovdqu	%xmm1, 16(%r12)	# vect_patt_418.95_506, MEM <vector(4) unsigned int> [(uint32_t *)working_state_16(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:34: }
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
	.globl	chacha20_poly350_aead_precompute
	.type	chacha20_poly350_aead_precompute, @function
chacha20_poly350_aead_precompute:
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:114:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	(%rdx), %rax	# MEM <char[1:12]> [(void *)nonce_63(D)], MEM <char[1:12]> [(void *)nonce_63(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:112:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	(%rsi), %ymm13	# MEM <vector(32) unsigned char> [(char * {ref-all})key_59(D)], _60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:111:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	CHACHA20_CONSTANTS(%rip), %xmm0	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:106: ) {
	movq	%rdi, 136(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:37:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:114:     memcpy(&ctx_key.state[13], nonce, 12);    
	movq	%rax, 308(%rsp)	# MEM <char[1:12]> [(void *)nonce_63(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
	movl	8(%rdx), %eax	# MEM <char[1:12]> [(void *)nonce_63(D)], MEM <char[1:12]> [(void *)nonce_63(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:111:     memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
	vmovdqa	%xmm0, 256(%rsp)	# MEM <unsigned char[16]> [(char * {ref-all})&CHACHA20_CONSTANTS], MEM <unsigned char[16]> [(char * {ref-all})&ctx_key]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:114:     memcpy(&ctx_key.state[13], nonce, 12);    
	movl	%eax, 316(%rsp)	# MEM <char[1:12]> [(void *)nonce_63(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:113:     ctx_key.state[12] = 0;
	movl	$0, 304(%rsp)	#, ctx_key.state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:112:     memcpy(&ctx_key.state[4], key, 32);
	vmovdqu8	%ymm13, 272(%rsp)	# _60, MEM <vector(32) unsigned char> [(char * {ref-all})&ctx_key + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:117:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	256(%rsp), %zmm11	# MEM <vector(64) unsigned char> [(char * {ref-all})&ctx_key], _65
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:106: ) {
	movq	%r8, 24(%rsp)	# aad_len, %sfp
	movq	%r9, 16(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:117:     memcpy(working_state, ctx_key.state, sizeof(working_state));
	vmovdqa64	%zmm11, 320(%rsp)	# _65, MEM <vector(64) unsigned char> [(char * {ref-all})&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:37:     CHACHA_DOUBLE_ROUND(working_state);
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:38:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:39:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:40:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:41:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:42:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:43:     CHACHA_DOUBLE_ROUND(working_state);
	leaq	320(%rsp), %rdi	#,
	call	CHACHA_DOUBLE_ROUND	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	336(%rsp), %eax	# MEM[(uint32_t *)&working_state + 16B], _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	320(%rsp), %r10d	# MEM[(uint32_t *)&working_state], _328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	368(%rsp), %edx	# MEM[(uint32_t *)&working_state + 48B], _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	352(%rsp), %ecx	# MEM[(uint32_t *)&working_state + 32B], _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r10d	# _327, _328
	movl	324(%rsp), %esi	# MEM[(uint32_t *)&working_state + 4B], _307
	movl	328(%rsp), %r9d	# MEM[(uint32_t *)&working_state + 8B], _286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _328, _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	332(%rsp), %r11d	# MEM[(uint32_t *)&working_state + 12B], _265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _330, _331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %ecx	# _331, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ecx, %eax	# _333, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _335, _336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r10d	# _336, _338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _338, _340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %ebx	#, _340, _341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rcx,%rbx), %r14d	#, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	340(%rsp), %ecx	# MEM[(uint32_t *)&working_state + 20B], _306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	356(%rsp), %edx	# MEM[(uint32_t *)&working_state + 36B], _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %eax	# _343, _345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %edi	#, _345, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	372(%rsp), %eax	# MEM[(uint32_t *)&working_state + 52B], _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %esi	# _306, _307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edi, 148(%rsp)	# _346, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	380(%rsp), %edi	# MEM[(uint32_t *)&working_state + 60B], _267
	xorl	%esi, %eax	# _307, _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _309, _310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edx	# _310, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edx, %ecx	# _312, _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _314, _315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rcx), %r8d	#, _317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _317, _319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r13d	#, _319, _320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdx,%r13), %esi	#, _322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	344(%rsp), %edx	# MEM[(uint32_t *)&working_state + 24B], _285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	376(%rsp), %eax	# MEM[(uint32_t *)&working_state + 56B], _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 160(%rsp)	# _322, %sfp
	xorl	%esi, %ecx	# _322, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r9d	# _285, _286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _324, _325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%r9d, %esi	# _286, _286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _286, _288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	360(%rsp), %r9d	# MEM[(uint32_t *)&working_state + 40B], _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _288, _289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r9d	# _289, _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %edx	# _291, _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _293, _294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rdx), %r12d	#, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _296, _298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %esi	#, _298, _299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	348(%rsp), %eax	# MEM[(uint32_t *)&working_state + 28B], _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %r9d	# _299, _301
	movl	%esi, 176(%rsp)	# _299, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %edx	# _301, _303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%eax, %r11d	# _264, _265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %edx	#, _303, _304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edi	# _265, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %esi	#, _267, _268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	364(%rsp), %edi	# MEM[(uint32_t *)&working_state + 44B], _270
	addl	%esi, %edi	# _268, _270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %eax	# _270, _272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r10d	# _325, _244
	addl	%edx, %r8d	# _304, _223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _272, _273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r11d	# _273, _275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r8d, %ebx	# _223, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %esi	# _275, _277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %esi	#, _277, _278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %edi	# _278, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %esi	# _244, _246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %esi	#, _246, _247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%esi, %r9d	# _247, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %eax	# _280, _282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %ecx	# _249, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _282, _283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _251, _252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r10d	# _252, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %esi	# _254, _256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %esi	#, _256, _257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%esi, %r9d	# _257, _259
	movl	%esi, 192(%rsp)	# _257, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %ecx	# _259, _261
	movl	%r9d, 184(%rsp)	# _259, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _261, _262
	movl	%ecx, 152(%rsp)	# _262, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ebx, %ecx	#, _225, _226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _226, _228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %edx	# _228, _230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _230, _231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r8d	# _231, _233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %ecx	# _233, _235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %ecx	#, _235, _236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdi,%rcx), %ebx	#, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %edx	# _238, _240
	movl	%ebx, 208(%rsp)	# _238, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %r9d	#, _240, _241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r12), %edx	#, _202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	160(%rsp), %r12d	# %sfp, _322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r9d, 128(%rsp)	# _241, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %r13d	# _202, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %esi	#, _204, _205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rsi,%r14), %edi	#, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	148(%rsp), %r14d	# %sfp, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %eax	# _207, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _209, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rax), %ebx	#, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %esi	# _212, _214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %edx	#, _214, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _215, _217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %esi	# %sfp, _299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %eax	# _217, _219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r13d	#, _219, _220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r11,%r14), %eax	#, _181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	%r14d, %r11d	# _346, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %esi	# _181, _299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %esi, %esi	#, _183, _184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rsi,%r12), %r9d	#, _186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _186, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %r11d	#, _188, _189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%r11), %r12d	#, _191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %esi	# _191, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %esi, %eax	#, _193, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r9d	# _194, _196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _196, _198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %esi	#, _198, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r10d	# _199, _496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _496, _498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _498, _499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %edi	# _499, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %esi	# _501, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _503, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r10d	# _504, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _506, _508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r14d	#, _508, _509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %edi	# _509, _511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _511, _513
	movl	%edi, 148(%rsp)	# _511, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %r11d	#, _513, _514
	movl	%r11d, 144(%rsp)	# _514, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	152(%rsp), %r11d	# %sfp, _262
	leal	(%r8,%r11), %ecx	#, _475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %edx	# _475, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _477, _478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r9d	# _478, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _480, _262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %esi	#, _262, _483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%rsi), %r8d	#, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %edx	# _485, _487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %ecx	#, _487, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r9,%rcx), %edx	#, _490
	movl	%ecx, 160(%rsp)	# _488, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edx, 152(%rsp)	# _490, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r9d	# %sfp, _241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edx, %esi	# _490, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %edx	#, _492, _493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edx, %r10d	# _493, _412
	leal	(%rbx,%r9), %ecx	#, _454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %ebx	# %sfp, _259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _454, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _456, _457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rbx,%rax), %esi	#, _459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %r9d	# _459, _241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r9d, %edi	#, _241, _462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%rdi), %ebx	#, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r13), %ecx	#, _433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r12d	# %sfp, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %eax	# _464, _466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r9d	#, _466, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %esi	# _467, _469
	movl	%r9d, 176(%rsp)	# _467, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _469, _471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %eax	#, _471, _472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %edi	# %sfp, _257
	xorl	%ecx, %edi	# _433, _257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _435, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r12,%rdi), %r9d	#, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r13d	# _438, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r11d	#, _440, _441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%r11), %r12d	#, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %edi	# _443, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %ecx	#, _445, _446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r9d	# _446, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %ecx	# _412, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _414, _415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %esi	# _415, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _448, _450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edx	# _417, _419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %edi	#, _450, _451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	144(%rsp), %r11d	# %sfp, _514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _419, _420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %r10d	# _420, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %ecx	# _422, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r13d	#, _424, _425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %esi	# _425, _427
	movl	%r13d, 192(%rsp)	# _425, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edx	# _427, _429
	movl	%esi, 184(%rsp)	# _427, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	148(%rsp), %esi	# %sfp, _511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %r13d	#, _429, _430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r8), %edx	#, _391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %r14d	# _391, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %ecx	#, _393, _394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %r9d	# _394, _396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %eax	# _396, _398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _398, _399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rax), %r8d	#, _401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %ecx	# _401, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %edx	#, _403, _404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r9,%rdx), %r14d	#, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	160(%rsp), %ecx	# %sfp, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %eax	# _406, _408
	movl	%r14d, 208(%rsp)	# _406, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %r14d	#, _408, _409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rdi,%rbx), %eax	#, _370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %ecx	# _370, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _372, _373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%ecx, %esi	# _373, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edi	# _375, _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _377, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%rdi), %ebx	#, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %ecx	# _380, _382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %eax	#, _382, _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _383, _385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r11), %ecx	#, _349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	152(%rsp), %r12d	# %sfp, _490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _385, _387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _387, _388
	movl	%edi, 148(%rsp)	# _388, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %edi	# %sfp, _467
	xorl	%ecx, %edi	# _349, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edi, %edi	#, _351, _352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdi,%r12), %r9d	#, _354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r11d	# _354, _514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %r11d	#, _356, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rcx,%r11), %r12d	#, _359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %edi	# _359, _361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %ecx	#, _361, _362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %r9d	# _362, _364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %r11d	# _364, _366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r11d, %edi	#, _366, _367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r10d	# _367, _664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r10d, %edx	# _664, _666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _666, _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %esi	# _667, _669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %edi	# _669, _671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _671, _672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r10d	# _672, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r10d, %edx	# _674, _676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r11d	#, _676, _677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rsi,%r11), %edx	#, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edx, %edi	# _679, _681
	movl	%edx, 152(%rsp)	# _679, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r8,%r13), %edx	#, _643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %eax	# _643, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %esi	#, _681, _682
	movl	%esi, 128(%rsp)	# _682, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _645, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r9d	# _646, _648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %r13d	# _648, _650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %esi	#, _650, _651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rsi), %r8d	#, _653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r8d, %eax	# _653, _655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %edx	#, _655, _656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r9d	# _656, _658
	movl	%edx, 176(%rsp)	# _656, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rbx,%r14), %edx	#, _622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %ebx	# %sfp, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %esi	# _658, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %ecx	# _622, _624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r9d, 160(%rsp)	# _658, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %eax	#, _660, _661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _624, _625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	148(%rsp), %r9d	# %sfp, _388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rbx,%rcx), %esi	#, _627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %r14d	# _627, _629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %edi	#, _629, _630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%rdi), %r13d	#, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%r9), %edx	#, _601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r12d	# %sfp, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r13d, %ecx	# _632, _634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %r14d	#, _634, _635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %ecx	# %sfp, _425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %esi	# _635, _637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %edi	# _637, _639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edx, %ecx	# _601, _425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %ebx	#, _639, _640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %ecx, %ecx	#, _603, _604
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r12,%rcx), %edi	#, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %r9d	# _606, _388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r9d, %r9d	#, _608, _609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rdx,%r9), %r12d	#, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %ecx	# _611, _613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %ecx, %edx	#, _613, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %edi	# _614, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %r9d	# _616, _618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r9d, %ecx	#, _618, _619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rax,%r10), %r9d	#, _580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _580, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _582, _583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %esi	# _583, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %eax	# _585, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %eax, %eax	#, _587, _588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%eax, %r9d	# _588, _590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _590, _592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r9d, 320(%rsp)	# _590, MEM[(uint32_t *)&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _592, _593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %esi	# _593, _595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%edx, 380(%rsp)	# _593, MEM[(uint32_t *)&working_state + 60B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %eax	# _595, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 360(%rsp)	# _595, MEM[(uint32_t *)&working_state + 40B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _597, tmp2276
	movl	%eax, 340(%rsp)	# tmp2276, MEM[(uint32_t *)&working_state + 20B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rbx,%r8), %eax	#, _559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %r11d	# _559, _561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r11d, %edx	#, _561, _562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %edi	# _562, _564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %ebx	# _564, _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %esi	#, _566, _567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %eax	# _567, _569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	152(%rsp), %ebx	# %sfp, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%eax, %edx	# _569, _571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 324(%rsp)	# _569, MEM[(uint32_t *)&working_state + 4B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %eax	#, _571, _572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %edi	# _572, _574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 368(%rsp)	# _572, MEM[(uint32_t *)&working_state + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%rcx,%r13), %edx	#, _538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%edi, %esi	# _574, _576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%edi, 364(%rsp)	# _574, MEM[(uint32_t *)&working_state + 44B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %eax	#, _576, tmp2281
	movl	%eax, 344(%rsp)	# tmp2281, MEM[(uint32_t *)&working_state + 24B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	176(%rsp), %eax	# %sfp, _656
	xorl	%edx, %eax	# _538, _656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _540, _541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %esi	#, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%esi, %ecx	# _543, _545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _545, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %edx	# _546, _548
	movl	%edx, 328(%rsp)	# _548, MEM[(uint32_t *)&working_state + 8B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%edx, %eax	# _548, _550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %edi	# %sfp, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _550, _551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %esi	# _551, _553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	160(%rsp), %r9d	# %sfp, _658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 372(%rsp)	# _551, MEM[(uint32_t *)&working_state + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%esi, %ecx	# _553, _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 352(%rsp)	# _553, MEM[(uint32_t *)&working_state + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	(%r12,%rdi), %esi	#, _517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:131:     unsigned __int128 r1 = (r >> 50) & MASK50;
	movabsq	$1125899906842623, %r12	#, tmp2295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %r14d	# _517, _519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %eax	#, _555, tmp2286
	movl	%eax, 348(%rsp)	# tmp2286, MEM[(uint32_t *)&working_state + 28B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %eax	#, _519, _520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%r9), %ecx	#, _522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%ecx, %edi	# _522, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edx	#, _682, _525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %esi	# _525, _527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %eax	# _527, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%esi, 332(%rsp)	# _527, MEM[(uint32_t *)&working_state + 12B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:130:     unsigned __int128 r0 = r & MASK50;
	movabsq	$1125882995408895, %rsi	#, tmp2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _529, _530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%eax, 376(%rsp)	# _530, MEM[(uint32_t *)&working_state + 56B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%ecx, %eax	# _522, _532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%eax, %edx	# _532, _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%eax, 356(%rsp)	# _532, MEM[(uint32_t *)&working_state + 36B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %eax	#, _534, tmp2291
	movl	%eax, 336(%rsp)	# tmp2291, MEM[(uint32_t *)&working_state + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:121:         working_state[i] += ctx_key.state[i];
	vpaddd	320(%rsp), %zmm11, %zmm0	# MEM <vector(16) unsigned int> [(unsigned int *)&working_state], _65, vect__3.147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:129:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413247, %rax	#, tmp2292
	movabsq	$1152921487695413244, %rdx	#,
	vmovq	%xmm0, %rcx	# _98, _98
	vpextrq	$1, %xmm0, %rbx	# _98, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:121:         working_state[i] += ctx_key.state[i];
	vmovdqa32	%zmm0, 320(%rsp)	# vect__3.147, MEM <vector(16) unsigned int> [(unsigned int *)&working_state]
	vextracti32x4	$1, %zmm0, %xmm16	#, vect__3.147, _97
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:129:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	andq	%rbx, %rdx	# _98, _4
	andq	%rcx, %rax	# _98, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:135:         poly_ctx.accumulator[i] = 0;
	vpxor	%xmm0, %xmm0, %xmm0	# tmp3263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:130:     unsigned __int128 r0 = r & MASK50;
	xorl	%edi, %edi	#
	andq	%rdi, %rbx	#, _98
	andq	%rsi, %rcx	# tmp2293, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:131:     unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rdx, %rdi	# _4, _5
	movq	%rax, %rsi	# _4, _5
	shrdq	$50, %rdx, %rsi	#, _5, _5
	shrq	$50, %rdi	#, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:131:     unsigned __int128 r1 = (r >> 50) & MASK50;
	xorl	%r13d, %r13d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:132:     unsigned __int128 r2 = (r >> 100);
	movq	%rdx, %r9	# _4, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	movq	24(%rsp), %rax	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:131:     unsigned __int128 r1 = (r >> 50) & MASK50;
	andq	%r12, %rsi	# tmp2295, _5
	andq	%r13, %rdi	#, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:132:     unsigned __int128 r2 = (r >> 100);
	shrq	$36, %r9	#, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:130:     unsigned __int128 r0 = r & MASK50;
	movq	%rcx, 160(%rsp)	# _98, %sfp
	movq	%rbx, 168(%rsp)	# _98, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:131:     unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rsi, 112(%rsp)	# _5, %sfp
	movq	%rdi, 120(%rsp)	# _5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:132:     unsigned __int128 r2 = (r >> 100);
	movq	%r9, 176(%rsp)	# r2, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:135:         poly_ctx.accumulator[i] = 0;
	vmovdqa	%xmm0, 528(%rsp)	# tmp3263, poly_ctx.accumulator[3]
	vmovdqa	%xmm0, 544(%rsp)	# tmp3263, poly_ctx.accumulator[4]
	vmovdqa	%xmm0, 560(%rsp)	# tmp3263, poly_ctx.accumulator[5]
	vmovdqa	%xmm0, 576(%rsp)	# tmp3263, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	cmpq	$15, %rax	#, aad_len
	jbe	.L32	#,
	shrq	$4, %rax	#, _5590
	vmovq	%rsi, %xmm1	# _5, r1
	xorl	%r10d, %r10d	# poly_ctx_accumulator_I_lsm.126
	xorl	%r11d, %r11d	# poly_ctx_accumulator_I_lsm.126
	leaq	-1(%rax), %rdx	#, _5807
	salq	$4, %rax	#, _5805
	vpinsrq	$1, %rdi, %xmm1, %xmm1	#, _5, r1, r1
	xorl	%esi, %esi	# poly_ctx_accumulator_I_lsm.127
	addq	%r15, %rax	# aad, _5804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rdx, 184(%rsp)	# _5807, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:139:     const uint8_t *aad_ptr = aad;
	movq	%r15, %r8	# aad, aad_ptr
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	xorl	%edi, %edi	# poly_ctx_accumulator_I_lsm.127
	movq	%rax, 208(%rsp)	# _5804, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vmovq	%r10, %xmm7	# poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
	movq	160(%rsp), %rcx	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm2, %xmm2, %xmm2	# poly_ctx_accumulator_I_lsm.128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r15, 152(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm4, %xmm4, %xmm4	# poly_ctx_accumulator_I_lsm.125
	vpxor	%xmm12, %xmm12, %xmm12	# poly_ctx_accumulator_I_lsm.117
	vpxor	%xmm6, %xmm6, %xmm6	# poly_ctx_accumulator_I_lsm.116
	vpxor	%xmm0, %xmm0, %xmm0	# poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
	vmovdqa	%xmm1, 192(%rsp)	# r1, %sfp
	.p2align 4
	.p2align 3
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:52:     memcpy(&n, ptr, sizeof(n));
	movq	(%r8), %rax	# MEM <uint128_t> [(char * {ref-all})aad_ptr_3016], _683
	movq	8(%r8), %rdx	# MEM <uint128_t> [(char * {ref-all})aad_ptr_3016], _683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rax, %r10	# _683, m0_684
	movq	%rdx, %r11	# _683, m0_684
	andq	%r12, %r10	# tmp2295, m0_684
	andq	%r13, %r11	#, m0_684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	movq	%r10, %r14	# m0_684, m0_684
	vmovq	%xmm0, %r10	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
	movq	%r11, %r15	# m0_684, m0_684
	addq	%r14, %r10	# m0_684, poly_ctx_accumulator_I_lsm.115
	vpextrq	$1, %xmm0, %r11	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
	adcq	%r15, %r11	# m0_684, poly_ctx_accumulator_I_lsm.115
	vmovq	%r10, %xmm0	# poly_ctx_accumulator_I_lsm.115, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r10	# _683, _685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_687, m2_687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, poly_ctx_accumulator_I_lsm.115, _690, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r10	#, _685, _685
	movq	%rdx, %r11	# _683, _685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r12, %r10	# tmp2295, _685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r11	#, _685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r13, %r11	#, _685
	vmovq	%r10, %xmm8	# _685, m1_686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm0, %r10	# _690, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpinsrq	$1, %r11, %xmm8, %xmm8	#, _685, m1_686, m1_686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r11	# _690, _4227
	shrdq	$50, %r11, %r10	#, _4227, _4227
	shrq	$50, %r11	#, _4227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r14	# _4227, _4227
	vmovq	%xmm8, %r10	# m1_686, m1_686
	movq	%r11, %r15	# _4227, _4227
	addq	%r14, %r10	# _4227, m1_686
	vpextrq	$1, %xmm8, %r11	# m1_686, m1_686
	adcq	%r15, %r11	# _4227, m1_686
	movq	%r10, %r14	# m1_686, _789
	vmovq	%xmm6, %r10	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	addq	%r14, %r10	# _789, poly_ctx_accumulator_I_lsm.116
	movq	%r11, %r15	# m1_686, _789
	vpextrq	$1, %xmm6, %r11	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	adcq	%r15, %r11	# _789, poly_ctx_accumulator_I_lsm.116
	vmovq	%r10, %xmm6	# poly_ctx_accumulator_I_lsm.116, _4228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_687
	xorl	%edx, %edx	# m2_687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %r10	# _690, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, poly_ctx_accumulator_I_lsm.116, _4228, _4228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm0, %r11	# _690, _690
	andq	%r12, %r10	# tmp2295, _690
	andq	%r13, %r11	#, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	$268435456, %rax	#, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm0	# _690, _4231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm6, %r10	# _4228, _4238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	$0, %rdx	#, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, _690, _4231, _4231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %r11	# _4228, _4238
	shrdq	$50, %r11, %r10	#, _4238, _4238
	shrq	$50, %r11	#, _4238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _4238, _3004
	vmovq	%xmm12, %r10	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	%r11, %rdx	# _4238, _3004
	addq	%r10, %rax	# poly_ctx_accumulator_I_lsm.117, _4239
	vpextrq	$1, %xmm12, %r11	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm6, %r10	# _4228, _4228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdx	# poly_ctx_accumulator_I_lsm.117, _4239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm6, %r11	# _4228, _4228
	andq	%r12, %r10	# tmp2295, _4228
	andq	%r13, %r11	#, _4228
	vmovq	%r10, %xmm6	# _4228, _4242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r10	# _4239, _4249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _4228, _4242, _4242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r10	#, _4249, _4249
	movq	%rdx, %r11	# _4239, _4249
	shrq	$50, %r11	#, _4249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r14	# _4249, _4249
	vmovq	%xmm4, %r10	# poly_ctx_accumulator_I_lsm.125, poly_ctx_accumulator_I_lsm.125
	addq	%r14, %r10	# _4249, poly_ctx_accumulator_I_lsm.125
	movq	%r11, %r15	# _4249, _4249
	vpextrq	$1, %xmm4, %r11	# poly_ctx_accumulator_I_lsm.125, poly_ctx_accumulator_I_lsm.125
	adcq	%r15, %r11	# _4249, poly_ctx_accumulator_I_lsm.125
	vmovq	%r10, %xmm4	# poly_ctx_accumulator_I_lsm.125, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4239
	andq	%r13, %rdx	#, _4239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, poly_ctx_accumulator_I_lsm.125, _4250, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm1	# _4239, _4253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm7, %r10	# poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _4239, _4253, _4253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# _4250, _4260
	vpextrq	$1, %xmm4, %rdx	# _4250, _4260
	shrdq	$50, %rdx, %rax	#, _4260, _4260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm7, %r11	# poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _4260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4260, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %rax	# _4250, _4250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r11	# _4260, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4250
	vpextrq	$1, %xmm4, %rdx	# _4250, _4250
	andq	%r13, %rdx	#, _4250
	vmovq	%rax, %xmm4	# _4250, _4264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rax	# _4261, _4271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4250, _4264, _4264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rax	#, _4271, _4271
	movq	%r11, %rdx	# _4261, _4271
	shrq	$50, %rdx	#, _4271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _4271, _4272
	adcq	%rdx, %rdi	# _4271, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4272, _4282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4282, _4282
	movq	%rdi, %rdx	# _4272, _4282
	shrq	$50, %rdx	#, _4282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r14	# _4282, _4282
	vmovq	%xmm2, %rax	# poly_ctx_accumulator_I_lsm.128, poly_ctx_accumulator_I_lsm.128
	addq	%r14, %rax	# _4282, poly_ctx_accumulator_I_lsm.128
	movq	%rdx, %r15	# _4282, _4282
	vpextrq	$1, %xmm2, %rdx	# poly_ctx_accumulator_I_lsm.128, poly_ctx_accumulator_I_lsm.128
	adcq	%r15, %rdx	# _4282, poly_ctx_accumulator_I_lsm.128
	vmovq	%rax, %xmm2	# poly_ctx_accumulator_I_lsm.128, _4283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, _4272
	andq	%r13, %rdi	#, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, poly_ctx_accumulator_I_lsm.128, _4283, _4283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm0, %rdx	# _4231, tmp3481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm7	# _4272, _4286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	192(%rsp), %rsi	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%rcx, %rax, %rdx	# r0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm7, %xmm7	#, _4272, _4286, _4286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%rax, %xmm14	# p0, p0
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _4231, tmp3483
	mulx	%rsi, %rax, %rdx	# r1, _705, _705
	vmovq	%rax, %xmm10	# _705, _705
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _705, _705, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rdx	# _4242, tmp3485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%rcx, %r14, %r15	# r0, _707, _707
	vmovq	%xmm10, %rax	# _705, _705
	vpextrq	$1, %xmm10, %rdx	# _705, _705
	addq	%r14, %rax	# _707, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%rsi, %r14	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	adcq	%r15, %rdx	# _707, _705
	vmovq	%rax, %xmm10	# _705, p1
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _705, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _4231, tmp3489
	mulx	%r9, %rax, %rdx	# r2, _709, _709
	vmovq	%rax, %xmm8	# _709, _709
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _709, _709, _709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rdx	# _4242, tmp3491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rsi, %rsi, %rdi	# r1, _710, _710
	vmovq	%xmm8, %rax	# _709, _709
	vpextrq	$1, %xmm8, %rdx	# _709, _709
	addq	%rsi, %rax	# _710, _709
	adcq	%rdi, %rdx	# _710, _709
	vmovq	%rax, %xmm8	# _709, _711
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _709, _711, _711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm1, %rdx	# _4253, tmp4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rcx, %rsi, %rdi	# r0, _713, _713
	vmovq	%xmm8, %rax	# _711, _711
	vpextrq	$1, %xmm8, %rdx	# _711, _711
	addq	%rsi, %rax	# _713, _711
	adcq	%rdi, %rdx	# _713, _711
	vmovq	%rax, %xmm8	# _711, p2
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _711, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm6, %rdx	# _4242, tmp3498
	mulx	%r9, %rax, %rdx	# r2, _715, _715
	vmovq	%rax, %xmm18	# _715, _715
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _715, _715, _715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm1, %rdx	# _4253, tmp4568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r14, %rsi, %rdi	# r1, _716, _716
	vmovq	%xmm18, %rax	# _715, _715
	vpextrq	$1, %xmm18, %rdx	# _715, _715
	addq	%rsi, %rax	# _716, _715
	adcq	%rdi, %rdx	# _716, _715
	vmovq	%rax, %xmm18	# _715, _717
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _715, _717, _717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rdx	# _4264, tmp3503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%rcx, %rsi, %rdi	# r0, _719, _719
	vmovq	%xmm18, %rax	# _717, _717
	vpextrq	$1, %xmm18, %rdx	# _717, _717
	addq	%rsi, %rax	# _719, _717
	adcq	%rdi, %rdx	# _719, _717
	vmovq	%rax, %xmm18	# _717, p3
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _717, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm1, %rdx	# _4253, tmp4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r9, %rsi, %rdi	# r2, _721, _721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm4, %rdx	# _4264, tmp3507
	mulx	%r14, %rax, %rdx	# r1, _722, _722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rax, %rsi	# _722, _723
	adcq	%rdx, %rdi	# _722, _723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rcx, %rdx	# r0, tmp3510
	mulx	%r10, %rax, %rdx	# _4275, _725, _725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rsi, %rax	# _723, _725
	adcq	%rdi, %rdx	# _723, _725
	vmovq	%rax, %xmm20	# _725, p4
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _725, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm4, %rdx	# _4264, tmp3512
	mulx	%r9, %rsi, %rdi	# r2, _727, _727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r14, %rdx	# r1, tmp3514
	mulx	%r10, %rax, %rdx	# _4275, _728, _728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %rsi	# _728, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm7, %rax	# _4286, tmp4566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%rdx, %rdi	# _728, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%rcx, %rdx	# r0, tmp3517
	mulx	%rax, %rax, %rdx	# tmp4566, _731, _731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %rsi	# _731, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm7, %rax	# _4286, tmp4564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%rdx, %rdi	# _731, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r9, %rdx	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%rsi, %xmm1	# _729, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%r10, %r10, %r11	# _4275, _733, _733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r14, %rdx	# r1, tmp3521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vpinsrq	$1, %rdi, %xmm1, %xmm1	#, _729, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%rax, %rax, %rdx	# tmp4564, _734, _734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r10, %rax	# _733, _734
	adcq	%r11, %rdx	# _733, _734
	vmovq	%rax, %xmm22	# _734, _735
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, _734, _735, _735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm2, %rdx	# _4283, tmp3523
	mulx	%rcx, %r10, %r11	# r0, _737, _737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm22, %rax	# _735, _735
	vpextrq	$1, %xmm22, %rdx	# _735, _735
	addq	%r10, %rax	# _737, _735
	adcq	%r11, %rdx	# _737, _735
	vmovq	%rax, %xmm22	# _735, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm7, %rax	# _4286, tmp4563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, _735, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r9, %rdx	# r2, r2
	mulx	%rax, %rsi, %rdi	# tmp4563, _739, _739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm2, %rdx	# _4283, tmp3526
	mulx	%r14, %r10, %r11	# r1, _740, _740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	mulx	%r9, %rax, %rdx	# r2, _42, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r10, %rsi	# _740, p7_741
	adcq	%r11, %rdi	# _740, p7_741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%rsi, %r10	# p7_741, tmp2344
	movq	%rdi, %r11	# p7_741,
	salq	$3, %r10	#, tmp2344
	shldq	$3, %rsi, %r11	#, tmp2344,
	subq	%rsi, %r10	# p7_741, tmp2345
	sbbq	%rdi, %r11	# p7_741,
	shldq	$4, %r10, %r11	#, tmp2346,
	salq	$4, %r10	#, tmp2346
	addq	%r10, %rsi	# tmp2346, _743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vmovq	%xmm14, %r10	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%r11, %rdi	#, _743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	addq	%rsi, %r10	# _743, p0
	vpextrq	$1, %xmm14, %r11	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rax, %rsi	# _42, tmp2350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%rdi, %r11	# _743, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rdx, %rdi	# _42,
	salq	$3, %rsi	#, tmp2350
	shldq	$3, %rax, %rdi	#, tmp2350,
	subq	%rax, %rsi	# _42, tmp2351
	sbbq	%rdx, %rdi	# _42,
	shldq	$4, %rsi, %rdi	#, tmp2352,
	salq	$4, %rsi	#, tmp2352
	addq	%rax, %rsi	# _42, _745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	vmovq	%xmm10, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# _42, _745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rax, %rsi	# p1, p1
	vpextrq	$1, %xmm10, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r10, %rax	# p0, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r11, %rdx	# p0, _747
	shrdq	$50, %r11, %rax	#, _747, _747
	shrq	$50, %rdx	#, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rsi, %rax	# p1, _747
	adcq	%rdi, %rdx	# p1, _747
	vmovq	%rax, %xmm6	# _747, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm8, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _747, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdi	# p1, _750
	vmovq	%xmm6, %rsi	# p1, _750
	shrdq	$50, %rdi, %rsi	#, _750, _750
	shrq	$50, %rdi	#, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %rsi	# p2, p2
	adcq	%rdx, %rdi	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%rsi, %rax	# p2, _753
	shrdq	$50, %rdi, %rax	#, _753, _753
	movq	%rdi, %rdx	# p2, _753
	shrq	$50, %rdx	#, _753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%rax, %r14	# _753, _753
	vmovq	%xmm18, %rax	# p3, p3
	addq	%r14, %rax	# _753, p3
	movq	%rdx, %r15	# _753, _753
	vpextrq	$1, %xmm18, %rdx	# p3, p3
	adcq	%r15, %rdx	# _753, p3
	vmovq	%rax, %xmm4	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrdq	$50, %rdx, %rax	#, _756, _756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, p3, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrq	$50, %rdx	#, _756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rax, %r14	# _756, _756
	vmovq	%xmm20, %rax	# p4, p4
	movq	%rdx, %r15	# _756, _756
	addq	%r14, %rax	# _756, p4
	vpextrq	$1, %xmm20, %rdx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm1, %r14	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	adcq	%r15, %rdx	# _756, p4
	vmovq	%rax, %xmm8	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm1, %r15	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrdq	$50, %rdx, %rax	#, _759, _759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	shrq	$50, %rdx	#, _759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rax, %r14	# _759, p5
	adcq	%rdx, %r15	# _759, p5
	vmovq	%r14, %xmm1	# p5, p5
	vpinsrq	$1, %r15, %xmm1, %xmm1	#, p5, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %rdx	# p5, _762
	vmovq	%xmm1, %rax	# p5, _762
	shrdq	$50, %rdx, %rax	#, _762, _762
	shrq	$50, %rdx	#, _762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rax, %r14	# _762, _762
	vmovq	%xmm22, %rax	# p6, p6
	movq	%rdx, %r15	# _762, _762
	addq	%r14, %rax	# _762, p6
	vpextrq	$1, %xmm22, %rdx	# p6, p6
	adcq	%r15, %rdx	# _762, p6
	vmovq	%rax, %xmm2	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%r12, %r10	# tmp2295, _749
	andq	%r13, %r11	#, _749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shrdq	$50, %rdx, %rax	#, _765, _765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, p6, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rax, %rdx	# _765, tmp3554
	movl	$113, %eax	#, tmp3555
	mulx	%rax, %rax, %rdx	# tmp3555, _766, _766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %rax	# _749, _766
	adcq	%r11, %rdx	# _749, _766
	vmovq	%rax, %xmm0	# _766, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _766, _767, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r12, %rax	# tmp2295, p1
	vpextrq	$1, %xmm6, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r11	# _767, _4161
	vmovq	%xmm0, %r10	# _767, _4161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r13, %rdx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r10	#, _4161, _4161
	shrq	$50, %r11	#, _4161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _4161, _752
	adcq	%r11, %rdx	# _4161, _752
	vmovq	%rax, %xmm6	# _752, _4162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r12, %rsi	# tmp2295, _755
	andq	%r13, %rdi	#, _755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _752, _4162, _4162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %rax	# _767, _767
	vpextrq	$1, %xmm0, %rdx	# _767, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %r11	# _4162, _4172
	vmovq	%xmm6, %r10	# _4162, _4172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _767
	andq	%r13, %rdx	#, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r10	#, _4172, _4172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm0	# _767, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _4172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm6, %rax	# _4162, _4162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r10	# _755, _4173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _767, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
	vpextrq	$1, %xmm6, %rdx	# _4162, _4162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %r11	# _755, _4173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rax	# tmp2295, _4162
	andq	%r13, %rdx	#, _4162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _4173, _4183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm6	# _4162, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm4, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %rdi	# _4173, _4183
	shrdq	$50, %r11, %rsi	#, _4183, _4183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r12, %rax	# tmp2295, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _4162, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _4183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r13, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _758, _4184
	adcq	%rdx, %rdi	# _758, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4173
	andq	%r13, %r11	#, _4173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4184, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm12	# _4173, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm8, %r10	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4194, _4194
	movq	%rdi, %rdx	# _4184, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm12, %xmm12	#, _4173, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r12, %r10	# tmp2295, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm8, %r11	# p4, p4
	andq	%r13, %r11	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4194, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm1, %rax	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r11	# _4194, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, _4184
	andq	%r13, %rdi	#, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r12, %rax	# tmp2295, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm4	# _4184, poly_ctx_accumulator_I_lsm.125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _4195, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rsi	#, _4205, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _4184, poly_ctx_accumulator_I_lsm.125, poly_ctx_accumulator_I_lsm.125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %rdi	# _4195, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r13, %rdx	#, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdi	#, _4205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _764, _4206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm2, %rax	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rdi	# _764, _4206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r10	# tmp2295, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r12, %rax	# tmp2295, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r13, %r11	#, _4195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm7	# _4195, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r10	# p6, _768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rax	# _4206, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r13, %rdx	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4216, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, _4195, poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r11	# p6, _768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %rdx	# _4206, _4216
	shrq	$50, %rdx	#, _4216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r10	# _4216, _768
	adcq	%rdx, %r11	# _4216, _768
	vmovq	%r10, %xmm2	# _768, poly_ctx_accumulator_I_lsm.128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rsi	# tmp2295, poly_ctx_accumulator_I_lsm.127
	andq	%r13, %rdi	#, poly_ctx_accumulator_I_lsm.127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _768, poly_ctx_accumulator_I_lsm.128, poly_ctx_accumulator_I_lsm.128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:143:         aad_ptr += 16;
	addq	$16, %r8	#, aad_ptr
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	cmpq	208(%rsp), %r8	# %sfp, aad_ptr
	jne	.L6	#,
	movq	184(%rsp), %rdx	# %sfp, _5807
	vpextrq	$1, %xmm7, %r11	# poly_ctx_accumulator_I_lsm.126, poly_ctx_accumulator_I_lsm.126
	movq	152(%rsp), %r15	# %sfp, aad
	movq	%rsi, 560(%rsp)	# poly_ctx_accumulator_I_lsm.127, poly_ctx.accumulator[5]
	movq	24(%rsp), %rax	# %sfp, remaining_aad
	movq	%r11, 552(%rsp)	# poly_ctx_accumulator_I_lsm.126, poly_ctx.accumulator[4]
	movq	%rdi, 568(%rsp)	# poly_ctx_accumulator_I_lsm.127, poly_ctx.accumulator[5]
	salq	$4, %rdx	#, _5608
	andl	$15, %eax	#, remaining_aad
	leaq	16(%r15,%rdx), %r15	#, aad
	vmovdqa	%xmm4, 528(%rsp)	# poly_ctx_accumulator_I_lsm.125, poly_ctx.accumulator[3]
	vmovq	%xmm7, 544(%rsp)	# poly_ctx_accumulator_I_lsm.126, poly_ctx.accumulator[4]
	vmovdqa	%xmm2, 576(%rsp)	# poly_ctx_accumulator_I_lsm.128, poly_ctx.accumulator[6]
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:146:     if (remaining_aad > 0) {
	testq	%rax, %rax	# remaining_aad
	jne	.L71	#,
.L7:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:157:     while (remaining_ptxt > 0) {
	movq	16(%rsp), %r14	# %sfp, ptxt_size
	testq	%r14, %r14	# ptxt_size
	je	.L14	#,
	valignd	$7, %ymm13, %ymm13, %ymm9	#, _60, _5647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	316(%rsp), %esi	# ctx_key.state[15], pretmp_4620
	vpextrd	$3, %xmm13, %edi	#, tmp2526, _5648
	vpextrd	$1, %xmm13, 108(%rsp)	#, tmp2526, %sfp
	valignd	$6, %ymm13, %ymm13, %ymm11	#, _60, _5652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	1797285236(%rdi), %eax	#, _4619
	movl	%edi, 40(%rsp)	# _5648, %sfp
	vmovdqa	528(%rsp), %xmm10	# poly_ctx.accumulator[3], poly_ctx_accumulator_I_lsm.118
	vextracti32x4	$1, %ymm13, %xmm7	#, _60, _5650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%esi, %edx	# pretmp_4620, _4622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%esi, 104(%rsp)	# pretmp_4620, %sfp
	vmovdqa	544(%rsp), %xmm4	# poly_ctx.accumulator[4], poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%eax, %edx	# _4619, _4622
	vmovd	%xmm13, 144(%rsp)	# _5649, %sfp
	vmovdqa	560(%rsp), %xmm8	# poly_ctx.accumulator[5], poly_ctx_accumulator_I_lsm.120
	vmovdqa	576(%rsp), %xmm14	# poly_ctx.accumulator[6], poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %r8d	#, _4622, _4623
	movl	108(%rsp), %edx	# %sfp, _5653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:154:     size_t remaining_ptxt = ptxt_size;
	movq	%r14, 152(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	$1, 148(%rsp)	#, %sfp
	vmovdqa	.LC0(%rip), %xmm1	#, tmp3257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm9, %esi	# _5647, _5647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	857760878(%rdx), %ecx	#, _4656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm2	#, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%rsi), %r9d	#, _4624
	vmovd	%xmm11, %ebx	# _5652, _5652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %edi	# _4624, _4625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %r10d	#, _4625, _4626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rax,%r10), %r15d	#, _4627
	vmovd	%xmm13, %eax	# tmp2526, _5649
	vpextrd	$2, %xmm13, %edi	#, tmp2526, _5651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	$1634760805, %eax	#, _4632
	leal	2036477234(%rdi), %esi	#, _4639
	movl	%edi, 36(%rsp)	# _5651, %sfp
	valignd	$5, %ymm13, %ymm13, %ymm13	#, _60, _5654
	movl	%eax, 96(%rsp)	# _4632, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	312(%rsp), %eax	# ctx_key.state[14], pretmp_4640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r15d, 100(%rsp)	# _4627, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%eax, 92(%rsp)	# pretmp_4640, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%esi, %eax	# _4639, _4642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4642, _4643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %r11d	#, _4646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r11d, %edi	# _4646, _4647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %ebx	#, _4647, _4648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ebx, %esi	# _4648, _4649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%esi, %eax	# _4649, _4650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm13, %edi	# _5654, _5654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %r13d	#, _4650, _4651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	308(%rsp), %eax	# ctx_key.state[13], pretmp_4657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r13d, 88(%rsp)	# _4651, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:159:         for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
	movl	%eax, 84(%rsp)	# pretmp_4657, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _4656, _4659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4659, _4660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edi	# _4660, _4663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edi, %edx	# _4663, _4664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edx, %edx	#, _4664, _4665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edx, %ecx	# _4665, _4666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ecx, %eax	# _4666, _4667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _4667, _4668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdi,%rax), %r12d	#, _4669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	%r15d, %edi	# _4627, _4670
	xorl	%r8d, %edi	# _4623, _4670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r12d, %edx	# _4669, _4682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r12d, 80(%rsp)	# _4669, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edi, %edi	#, _4670, _4671
	movl	%edi, 76(%rsp)	# _4671, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r9d, %edi	# _4624, _4672
	movl	%edi, 72(%rsp)	# _4672, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _4626, _4673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _4673, _4674
	movl	%edi, 68(%rsp)	# _4674, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %edi	# _4649, _4675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %eax	# _4675, _4676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	%edi, 64(%rsp)	# _4675, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _4676, _4677
	movl	%eax, 60(%rsp)	# _4677, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r11,%r13), %eax	#, _4678
	movl	%eax, 56(%rsp)	# _4678, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%ebx, %eax	# _4648, _4679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %eax, %eax	#, _4679, _4680
	movl	%eax, 52(%rsp)	# _4680, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %eax	# _4666, _4681
	movl	%eax, 48(%rsp)	# _4681, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edx, %eax	#, _4682, _4683
	movl	%eax, 44(%rsp)	# _4683, %sfp
	.p2align 4
	.p2align 3
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	96(%rsp), %edi	# %sfp, _4632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	vmovd	%xmm7, %ebx	# _5650, _5650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	76(%rsp), %edx	# %sfp, _1088
	movl	148(%rsp), %eax	# %sfp, _1172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	144(%rsp), %r13d	# %sfp, _1177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	56(%rsp), %ecx	# %sfp, _4678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	52(%rsp), %r11d	# %sfp, _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%edi, %eax	# _4632, _1172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	80(%rsp), %r15d	# %sfp, _4669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1172, _1173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rax,%rbx), %r14d	#, _1175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _1175, _1177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1177, _1178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	0(%r13,%rdi), %r9d	#, _1180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	44(%rsp), %edi	# %sfp, _4683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1180, _1182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _4683, _1086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1182, _1183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _1183, _1185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _1086, _1088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _1185, _1187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1088, _1089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%rdx,%rcx), %r10d	#, _1091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	48(%rsp), %ecx	# %sfp, _4681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1187, _1188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1091, _1093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1093, _1094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1094, _1096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ecx, %eax	# _4681, _1067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _1096, _1098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1067, _1068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %esi	#, _1098, _1099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	72(%rsp), %edx	# %sfp, _4672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%esi, 192(%rsp)	# _1099, %sfp
	addl	%esi, %r10d	# _1099, _1101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1101, _1103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %edx	# _1068, _1070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1103, _1104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%edx, %r11d	# _1070, _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %esi	#, _1072, _1073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rsi,%rcx), %r12d	#, _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	68(%rsp), %r11d	# %sfp, _1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1075, _1077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1077, _1078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%rdx,%rax), %ecx	#, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	60(%rsp), %edx	# %sfp, _4677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%ecx, 208(%rsp)	# _1080, %sfp
	xorl	%ecx, %esi	# _1080, _1082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r14d	# _4677, _1049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1082, _1083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r11d	# _1049, _1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r11d, %ecx	#, _1051, _1052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	movl	64(%rsp), %r11d	# %sfp, _4675
	leal	(%rcx,%r11), %ebx	#, _1054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1054, _1056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r8d	#, _1056, _1057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	100(%rsp), %edx	# %sfp, _4627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r14d	# _1057, _1059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %ecx	# _1059, _1061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	leal	0(%r13,%rdx), %r11d	#, _1023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	88(%rsp), %edx	# %sfp, _1025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1061, _1062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1023, _1025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1025, _1026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1026, _1028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r13d	# _1028, _1030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1030, _1031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r11d	# _1031, _1033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1033, _1035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1035, _1036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1036, _1038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r13d	# _1038, _1040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r13d	#, _1040, _1041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r13d, %r9d	# _1041, _1338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1338, _1340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1340, _1341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r14d	# _1341, _1343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r14d, %r13d	# _1343, _1345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1104, _1317
	addl	%ecx, %r11d	# _1062, _1275
	addl	%esi, %ebx	# _1083, _1296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1317, _1319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r13d, %r13d	#, _1345, _1346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r13d, %r9d	# _1346, _1348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1296, _1298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1319, _1320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1320, _1322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1348, _1350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1298, _1299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1322, _1324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1350, _1351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r14d	# _1351, _1353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1299, _1301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1324, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1325, _1327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %r13d	# _1353, _1355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1301, _1303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1327, _1329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _1353, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r13d, %r14d	#, _1355, _1356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1303, _1304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1329, _1330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%r8), %r13d	#, _1332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r15d	# %sfp, _1099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1304, _1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 184(%rsp)	# _1332, %sfp
	xorl	%r13d, %edi	# _1332, _1334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1306, _1308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r15d	# _1275, _1099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1334, _1335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1335, _1254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1308, _1309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r15d, %r13d	#, _1099, _1278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1309, _1311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1311, _1313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r15d	# _1278, _1280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1313, _1314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1280, _1282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1282, _1283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1283, _1285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r13d	# _1285, _1287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1287, _1288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r13d, %r15d	# _1288, _1290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r13d	# _1254, _1256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r13d, %r13d	#, _1256, _1257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r13d, %r10d	# _1257, _1259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1290, _1292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1259, _1261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1292, _1293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1261, _1262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1262, _1264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1314, _1233
	addl	%ecx, %ebx	# _1293, _1212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1233, _1235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r13d	# _1264, _1266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1212, _1214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1356, _1191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1235, _1236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1236, _1238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r13d, %r13d	#, _1266, _1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1214, _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1238, _1240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r13d, 192(%rsp)	# _1267, %sfp
	addl	%r13d, %r10d	# _1267, _1269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1191, _1193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1240, _1241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1241, _1243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1193, _1194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1269, _1271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1243, _1245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1271, _1272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1245, _1246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1246, _1248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1248, %sfp
	xorl	%r15d, %esi	# _1248, _1250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	128(%rsp), %r15d	# %sfp, _1353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1250, _1251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	leal	(%r8,%r15), %r13d	#, _1217
	movl	184(%rsp), %r15d	# %sfp, _1332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1217, _1219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1194, _1196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1219, _1220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1220, _1222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1196, _1198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1222, _1224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1198, _1199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1199, _1201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1224, _1225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1225, _1227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1201, _1203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1227, _1229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1203, _1204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1204, _1206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1229, _1230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1206, _1208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1208, _1209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1209, _1506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1506, _1508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1508, _1509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1509, _1511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1511, _1513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1513, _1514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1514, _1516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1516, _1518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1272, _1485
	addl	%esi, %ebx	# _1251, _1464
	addl	%ecx, %r11d	# _1230, _1443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1485, _1487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1518, _1519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1519, _1521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1464, _1466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1487, _1488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1488, _1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1521, _1523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1466, _1467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1490, _1492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1523, _1524
	movl	%r14d, 128(%rsp)	# _1524, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1467, _1469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1492, _1493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1493, _1495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1469, _1471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1495, _1497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1471, _1472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1472, _1474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1497, _1498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	leal	(%r15,%r8), %r14d	#, _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1474, _1476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r14d, %edi	# _1500, _1502
	movl	%r14d, 184(%rsp)	# _1500, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1476, _1477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1502, _1503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1503, _1422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1477, _1479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1443, _1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1479, _1481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1445, _1446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1446, _1448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1481, _1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1448, _1450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1450, _1451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1451, _1453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1453, _1455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1455, _1456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1456, _1458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1422, _1424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1424, _1425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1425, _1427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1458, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1427, _1429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1460, _1461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1429, _1430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1430, _1432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1432, _1434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1434, _1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1435, _1437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1482, _1401
	addl	%ecx, %ebx	# _1461, _1380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1401, _1403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1435, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1380, _1382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1437, _1439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1403, _1404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1404, _1406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1382, _1383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1383, _1385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1406, _1408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1385, _1387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1439, _1440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1408, _1409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1409, _1411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1387, _1388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1388, _1390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1411, _1413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1524, _1359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1390, _1392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1413, _1414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1414, _1416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1359, _1361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1392, _1393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _1416, _1418
	movl	%r15d, 208(%rsp)	# _1416, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1361, _1362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1393, _1395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1395, _1397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1418, _1419
	rorx	$25, %ecx, %ecx	#, _1397, _1398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1362, _1364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1364, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1366, _1367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1367, _1369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1369, _1371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1371, _1372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1372, _1374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1374, _1376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1376, _1377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1377, _1674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1674, _1676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1676, _1677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1677, _1679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1679, _1681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1681, _1682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1682, _1684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1684, _1686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1686, _1687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1687, _1689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1440, _1653
	addl	%esi, %ebx	# _1419, _1632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1653, _1655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1689, _1691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1398, _1611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1632, _1634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1655, _1656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1656, _1658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1691, _1692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1634, _1635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1658, _1660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _1692, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1635, _1637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1660, _1661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1661, _1663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1637, _1639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1663, _1665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1611, _1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1639, _1640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1640, _1642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1665, _1666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _1666, _1668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1613, _1614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1642, _1644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _1668, %sfp
	xorl	%r15d, %edi	# _1668, _1670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1644, _1645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1670, _1671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1671, _1590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1645, _1647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1614, _1616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1647, _1649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1616, _1618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1649, _1650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1618, _1619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1619, _1621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1621, _1623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1623, _1624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1624, _1626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1590, _1592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1592, _1593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1593, _1595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1626, _1628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1595, _1597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1628, _1629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1597, _1598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1598, _1600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1600, _1602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1602, _1603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1603, _1605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1650, _1569
	addl	%ecx, %ebx	# _1629, _1548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1569, _1571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1603, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1548, _1550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1605, _1607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1571, _1572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1572, _1574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1550, _1551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1551, _1553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1574, _1576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _1692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1553, _1555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1607, _1608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1576, _1577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1577, _1579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1555, _1556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1556, _1558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1579, _1581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1692, _1527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1558, _1560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1581, _1582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1582, _1584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1527, _1529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1560, _1561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1584, %sfp
	xorl	%r15d, %esi	# _1584, _1586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1529, _1530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1561, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1563, _1565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1586, _1587
	rorx	$25, %ecx, %ecx	#, _1565, _1566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1530, _1532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1532, _1692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1534, _1535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1535, _1537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1537, _1539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1539, _1540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1540, _1542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1542, _1544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1544, _1545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1545, _1842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _1842, _1844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1844, _1845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _1845, _1847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _1847, _1849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1849, _1850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _1850, _1852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _1852, _1854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1854, _1855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _1855, _1857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1608, _1821
	addl	%esi, %ebx	# _1587, _1800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1821, _1823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _1857, _1859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1566, _1779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1800, _1802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1823, _1824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1824, _1826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1859, _1860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1802, _1803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1826, _1828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _1860, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1803, _1805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1828, _1829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1829, _1831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1805, _1807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1831, _1833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1779, _1603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1807, _1808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1808, _1810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1833, _1834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _1834, _1836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1781, _1782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1810, _1812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _1836, %sfp
	xorl	%r15d, %edi	# _1836, _1838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1812, _1813
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1838, _1839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _1839, _1758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1813, _1815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1782, _1784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1815, _1817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1784, _1786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1817, _1818
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1786, _1787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1787, _1789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1789, _1791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1791, _1792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1792, _1794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1758, _1760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1760, _1761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1761, _1763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1794, _1796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1763, _1765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1796, _1797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1765, _1766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1766, _1768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1768, _1770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1770, _1771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1771, _1773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1818, _1737
	addl	%ecx, %ebx	# _1797, _1716
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1737, _1739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1771, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1716, _1718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1773, _1775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1739, _1740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1740, _1742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1718, _1719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1719, _1721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1742, _1744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _1860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1721, _1723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1775, _1776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1744, _1745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1745, _1747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1723, _1724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1724, _1726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1747, _1749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _1860, _1695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1726, _1728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1749, _1750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1750, _1752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1695, _1697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1728, _1729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1752, %sfp
	xorl	%r15d, %esi	# _1752, _1754
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1697, _1698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1729, _1731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _1836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1731, _1733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1754, _1755
	rorx	$25, %ecx, %ecx	#, _1733, _1734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1698, _1700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1700, _1860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1702, _1703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1703, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1705, _1707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1707, _1708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1708, _1710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1710, _1712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1712, _1713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1713, _2010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2010, _2012
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2012, _2013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2013, _2015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2015, _2017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2017, _2018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2018, _2020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2020, _2022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2022, _2023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2023, _2025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1776, _1989
	addl	%esi, %ebx	# _1755, _1968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _1989, _1991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2025, _2027
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1734, _1947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _1968, _1970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1991, _1992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _1992, _1994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2027, _2028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1970, _1971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _1994, _1996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _2028, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _1971, _1973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1996, _1997
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _1997, _1999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _1973, _1975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _1999, _2001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _1947, _1771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1975, _1976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _1976, _1978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2001, _2002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2002, _2004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1949, _1950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _1978, _1980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2004, %sfp
	xorl	%r15d, %edi	# _2004, _2006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1980, _1981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2006, _2007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2007, _1926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _1981, _1983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _1950, _1952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _1983, _1985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _1952, _1954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1985, _1986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1954, _1955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _1955, _1957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _1957, _1959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1959, _1960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _1960, _1962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _1926, _1928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _1928, _1929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _1929, _1931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _1962, _1964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _1931, _1933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _1964, _1965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _1933, _1934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _1934, _1936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _1936, _1938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _1938, _1939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _1939, _1941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _1986, _1905
	addl	%ecx, %ebx	# _1965, _1884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _1905, _1907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _1939, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _1884, _1886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _1941, _1943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _1907, _1908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _1908, _1910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _1886, _1887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _1887, _1889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _1910, _1912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _2028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _1889, _1891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _1943, _1944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _1912, _1913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _1913, _1915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _1891, _1892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _1892, _1894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _1915, _1917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2028, _1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _1894, _1896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _1917, _1918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _1918, _1920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _1863, _1865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _1896, _1897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _1920, %sfp
	xorl	%r15d, %esi	# _1920, _1922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _1865, _1866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _1897, _1899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _1899, _1901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _1922, _1923
	rorx	$25, %ecx, %ecx	#, _1901, _1902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _1866, _1868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _1868, _2028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _1870, _1871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _1871, _1873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _1873, _1875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _1875, _1876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _1876, _1878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _1878, _1880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _1880, _1881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _1881, _2178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2178, _2180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2180, _2181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2181, _2183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2183, _2185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2185, _2186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2186, _2188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2188, _2190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2190, _2191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2191, _2193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _1944, _2157
	addl	%esi, %ebx	# _1923, _2136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2157, _2159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2193, _2195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _1902, _2115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2136, _2138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2159, _2160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2160, _2162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2195, _2196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2138, _2139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2162, _2164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _2196, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2139, _2141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _1939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2164, _2165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2165, _2167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2141, _2143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2167, _2169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2115, _1939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2143, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2144, _2146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2169, _2170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2170, _2172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2117, _2118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2146, _2148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %edi	# _2172, _2174
	movl	%r15d, 184(%rsp)	# _2172, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2148, _2149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _1920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2174, _2175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2175, _2094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2149, _2151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2118, _2120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2151, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2120, _2122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2153, _2154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2122, _2123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2123, _2125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2125, _2127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2127, _2128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2128, _2130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2094, _2096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2096, _2097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2097, _2099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2130, _2132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2099, _2101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2132, _2133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2101, _2102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2102, _2104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2104, _2106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2106, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2107, _2109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2154, _2073
	addl	%ecx, %ebx	# _2133, _2052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2073, _2075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2107, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2052, _2054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2109, _2111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2075, _2076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2076, _2078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2054, _2055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2055, _2057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2078, _2080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _2196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2057, _2059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2111, _2112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2080, _2081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2081, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2059, _2060
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2060, _2062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2083, _2085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2196, _2031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2062, _2064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2085, _2086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2086, _2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2031, _2033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2064, _2065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2088, _2090
	movl	%r15d, 208(%rsp)	# _2088, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2033, _2034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2065, _2067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2067, _2069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2090, _2091
	rorx	$25, %ecx, %ecx	#, _2069, _2070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2034, _2036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2036, _2196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2038, _2039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2039, _2041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2041, _2043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2043, _2044
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2044, _2046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2046, _2048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2048, _2049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2049, _2346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2346, _2348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2348, _2349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2349, _2351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2351, _2353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2353, _2354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2354, _2356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2356, _2358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2358, _2359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2359, _2361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2112, _2325
	addl	%esi, %ebx	# _2091, _2304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2325, _2327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2361, _2363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2070, _2283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2304, _2306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2327, _2328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2328, _2330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2363, _2364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2306, _2307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2330, _2332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _2364, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2307, _2309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2332, _2333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2333, _2335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2309, _2311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2335, _2337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2283, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2311, _2312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2312, _2314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2337, _2338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2338, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2285, _2286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2314, _2316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2340, %sfp
	xorl	%r15d, %edi	# _2340, _2342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2316, _2317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2342, _2343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2343, _2262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2317, _2319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2286, _2288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2319, _2321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2288, _2290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2321, _2322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2290, _2291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2291, _2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2293, _2295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2295, _2296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2296, _2298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2262, _2264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2264, _2265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2265, _2267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2298, _2300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2267, _2269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2300, _2301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2269, _2270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2270, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2272, _2274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2274, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2275, _2277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2322, _2241
	addl	%ecx, %ebx	# _2301, _2220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2241, _2243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2275, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2220, _2222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2277, _2279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2243, _2244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2244, _2246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2222, _2223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2223, _2225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2246, _2248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _2364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2225, _2227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2279, _2280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2248, _2249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2249, _2251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2227, _2228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2228, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2251, _2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2364, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2230, _2232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2253, _2254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2254, _2256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2199, _2201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2232, _2233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _2256, %sfp
	xorl	%r15d, %esi	# _2256, _2258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2201, _2202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2233, _2235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2235, _2237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2258, _2259
	rorx	$25, %ecx, %ecx	#, _2237, _2238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2202, _2204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2204, _2364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2206, _2207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2207, _2209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2209, _2211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2211, _2212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2212, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2214, _2216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2216, _2217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2217, _2514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2514, _2516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2516, _2517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2517, _2519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2519, _2521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2521, _2522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2522, _2524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2524, _2526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2526, _2527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2527, _2529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2280, _2493
	addl	%esi, %ebx	# _2259, _2472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2493, _2495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2529, _2531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2238, _2451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %edx	# _2472, _2474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2495, _2496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2496, _2498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2531, _2532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2474, _2475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2498, _2500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 128(%rsp)	# _2532, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2475, _2477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %r14d	# %sfp, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2500, _2501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2501, _2503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %esi	# _2477, _2479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %r8d	# _2503, _2505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2451, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2479, _2480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %ebx	# _2480, _2482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2505, _2506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2506, _2508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2453, _2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2482, _2484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2508, %sfp
	xorl	%r15d, %edi	# _2508, _2510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2484, _2485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2510, _2511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2511, _2430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2485, _2487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r15d	# _2454, _2456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %esi	# _2487, _2489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2456, _2458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2489, _2490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2458, _2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2459, _2461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2461, _2463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2463, _2464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r15d	# _2464, _2466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %r14d	# _2430, _2432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2432, _2433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r10d	# _2433, _2435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2466, _2468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2435, _2437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2468, _2469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2437, _2438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2438, _2440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r14d	# _2440, _2442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2442, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r10d	# _2443, _2445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%esi, %r12d	# _2490, _2409
	addl	%ecx, %ebx	# _2469, _2388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %eax	# _2409, _2411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r14d, 192(%rsp)	# _2443, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2388, _2390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2445, _2447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2411, _2412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2412, _2414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2390, _2391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2391, _2393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %esi	# _2414, _2416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %r14d	# %sfp, _2532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2393, _2395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2447, _2448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2416, _2417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2417, _2419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2395, _2396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %ebx	# _2396, _2398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2419, _2421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r11d	# _2532, _2367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %r8d	# _2398, _2400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2421, _2422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2422, _2424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2367, _2369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2400, _2401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 208(%rsp)	# _2424, %sfp
	xorl	%r15d, %esi	# _2424, _2426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2369, _2370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2401, _2403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r15d	# %sfp, _2508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2403, _2405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2426, _2427
	rorx	$25, %ecx, %ecx	#, _2405, _2406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2370, _2372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %r14d	# _2372, _2532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2374, _2375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r11d	# _2375, _2377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2377, _2379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2379, _2380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2380, _2382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %r14d	# _2382, _2384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2384, _2385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%r14d, %r9d	# _2385, _2682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %eax	# _2682, _2684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2684, _2685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r13d	# _2685, _2687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %r14d	# _2687, _2689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %r14d, %r14d	#, _2689, _2690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%r14d, %r9d	# _2690, _2692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %eax	# _2692, _2694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2694, _2695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r13d	# _2695, _2697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r12d	# _2448, _2661
	addl	%esi, %ebx	# _2427, _2640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r12d, %r8d	# _2661, _2663
	xorl	%ebx, %edx	# _2640, _2642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %r14d	# _2697, _2699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %r11d	# _2406, _2619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2663, _2664
	rorx	$16, %edx, %edx	#, _2642, _2643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r15d	# _2664, _2666
	addl	%edx, %r10d	# _2643, _2645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %edi	# _2666, _2668
	xorl	%r10d, %esi	# _2645, _2647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %r14d, %r14d	#, _2699, _2700
	movl	%r14d, 128(%rsp)	# _2700, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2668, _2669
	rorx	$20, %esi, %esi	#, _2647, _2648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r12d	# _2669, _2671
	addl	%esi, %ebx	# _2648, _2650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%ebx, %edx	# _2650, _2652
	xorl	%r12d, %r8d	# _2671, _2673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %r14d	#, _2652, _2653
	rorx	$24, %r8d, %r8d	#, _2673, _2674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r15d	# _2674, _2676
	addl	%r14d, %r10d	# _2653, _2655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	192(%rsp), %edx	# %sfp, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	movl	%r15d, 184(%rsp)	# _2676, %sfp
	xorl	%r15d, %edi	# _2676, _2678
	xorl	%r10d, %esi	# _2655, _2657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	208(%rsp), %r15d	# %sfp, _2424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2678, _2679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%edi, %r9d	# _2679, _2598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2657, _2658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %edx	# _2619, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2621, _2622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r15d	# _2622, _2624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r15d, %ecx	# _2624, _2626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2626, _2627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ecx, %r11d	# _2627, _2629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %edx	# _2629, _2631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2631, _2632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r15d	# _2632, _2634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r9d, %edx	# _2598, _2600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %edx, %edx	#, _2600, _2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%edx, %r10d	# _2601, _2603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %ecx	# _2634, _2636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r10d, %edi	# _2603, _2605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ecx, %ecx	#, _2636, _2637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %edi, %edi	#, _2605, _2606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%edi, %r9d	# _2606, _2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %edx	# _2608, _2610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%r9d, %xmm5	# _2608, _2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %edx, %edx	#, _2610, _2611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%edx, %r10d	# _2611, _2613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ecx, %ebx	# _2637, _2556
	addl	%esi, %r12d	# _2658, _2577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%ebx, %r8d	# _2556, _2558
	xorl	%r12d, %eax	# _2577, _2579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r10d, %edi	# _2613, _2615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r8d, %r8d	#, _2558, _2559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r8d, %r13d	# _2559, _2561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %eax, %eax	#, _2579, _2580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%eax, %r15d	# _2580, _2582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r13d, %ecx	# _2561, _2563
	xorl	%r15d, %esi	# _2582, _2584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %edi, %edi	#, _2615, _2616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	108(%rsp), %edi	# %sfp, tmp3100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ecx, %ecx	#, _2563, _2564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	leal	(%rbx,%rcx), %r9d	#, _2566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %esi, %esi	#, _2584, _2585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%esi, %r12d	# _2585, _2587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	movl	128(%rsp), %ebx	# %sfp, _2700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r9d, %r8d	# _2566, _2568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	vmovd	%r9d, %xmm3	# _2566, _2566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	movl	184(%rsp), %r9d	# %sfp, _2676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%edi, 340(%rsp)	# tmp3100, working_state[5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r12d, %eax	# _2587, _2589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r8d, %r8d	#, _2568, _2569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vmovd	%xmm7, %edi	# _5650, _5650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	addl	%ebx, %r11d	# _2700, _2535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r8d, %r13d	# _2569, _2571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %eax, %eax	#, _2589, _2590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpinsrd	$1, %r12d, %xmm5, %xmm5	# _2587, _2608, tmp3092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	xorl	%r11d, %r14d	# _2535, _2537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%eax, %r15d	# _2590, _2592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r13d, %ecx	# _2571, _2573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	%edi, %r13d	# _5650, tmp3107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:18:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
	rorx	$16, %r14d, %r14d	#, _2537, _2538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	addl	%r14d, %r9d	# _2538, _2540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vmovd	%xmm13, %edi	# _5654, _5654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r15d, %esi	# _2592, _2594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	xorl	%r9d, %ebx	# _2540, _2700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %esi, %esi	#, _2594, _2595
	rorx	$25, %ecx, %ecx	#, _2573, _2574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	36(%rsp), %esi	# %sfp, tmp3103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:19:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
	rorx	$20, %ebx, %ebx	#, _2542, _2543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	addl	%ebx, %r11d	# _2543, _2545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	40(%rsp), %ecx	# %sfp, tmp3106
	movl	%esi, 344(%rsp)	# tmp3103, working_state[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	xorl	%r11d, %r14d	# _2545, _2547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpinsrd	$1, %r11d, %xmm3, %xmm3	# _2545, _2566, tmp3091
	movl	%ecx, 348(%rsp)	# tmp3106, working_state[7]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movl	$64, %ecx	#, tmp3278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:20:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
	rorx	$24, %r14d, %r14d	#, _2547, _2548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	addl	%r14d, %r9d	# _2548, _2550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	vpunpcklqdq	%xmm3, %xmm5, %xmm3	# tmp3091, tmp3092, _5820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	xorl	%r9d, %ebx	# _2550, _2552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	%edi, %r9d	# _5654, tmp3108
	vmovd	%xmm11, %edi	# _5652, _5652
	addl	%edi, %r10d	# _5652, tmp3109
	vpaddd	%xmm1, %xmm3, %xmm3	# tmp3257, _5820, vect__3968.162_5821
	vmovd	%xmm9, %edi	# _5647, _5647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:21:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
	rorx	$25, %ebx, %r11d	#, _2552, _2553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	144(%rsp), %r11d	# %sfp, tmp3097
	addl	%edi, %r15d	# _5647, tmp3110
	vmovdqa	%xmm3, 320(%rsp)	# vect__3968.162_5821, MEM <vector(4) unsigned int> [(unsigned int *)&working_state]
	movl	%r11d, 336(%rsp)	# tmp3097, working_state[4]
	movl	%r13d, 352(%rsp)	# tmp3107, working_state[8]
	addl	148(%rsp), %eax	# %sfp, tmp3111
	addl	84(%rsp), %r8d	# %sfp, tmp3112
	addl	92(%rsp), %r14d	# %sfp, tmp3113
	movl	%eax, 368(%rsp)	# tmp3111, working_state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movq	152(%rsp), %rax	# %sfp, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	addl	104(%rsp), %edx	# %sfp, tmp3114
	movl	%r9d, 356(%rsp)	# tmp3108, working_state[9]
	movl	%r10d, 360(%rsp)	# tmp3109, working_state[10]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmpq	%rcx, %rax	# tmp3278, remaining_ptxt
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%r15d, 364(%rsp)	# tmp3110, working_state[11]
	movl	%r8d, 372(%rsp)	# tmp3112, working_state[13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	cmovbe	%rax, %rcx	# remaining_ptxt,, tmp3278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:161:         for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];
	movl	%r14d, 376(%rsp)	# tmp3113, working_state[14]
	movl	%edx, 380(%rsp)	# tmp3114, working_state[15]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:163:         memcpy(keystream, working_state, 16 * sizeof(uint32_t));
	vmovdqa64	320(%rsp), %zmm3	# MEM <vector(64) unsigned char> [(char * {ref-all})&working_state], _107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:165:         size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
	movq	%rcx, 184(%rsp)	# tmp3278, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:163:         memcpy(keystream, working_state, 16 * sizeof(uint32_t));
	vmovdqa64	%zmm3, 384(%rsp)	# _107, MEM <vector(64) unsigned char> [(char * {ref-all})&keystream]
	cmpq	$63, %rax	#, remaining_ptxt
	jbe	.L27	#,
	movq	16(%rbp), %rax	# out, tmp4128
	subq	$1, %rax	#, _5803
	subq	136(%rsp), %rax	# %sfp, _5589
	cmpq	$62, %rax	#, _5589
	jbe	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movq	136(%rsp), %rax	# %sfp, plaintext
	vpxorq	(%rax), %zmm3, %zmm3	# MEM <const vector(64) unsigned char> [(const uint8_t *)plaintext_3010], _107, vect__14.138_5569
	movq	16(%rbp), %rax	# out, tmp3714
	vmovdqu8	%zmm3, (%rax)	# vect__14.138_5569, MEM <vector(64) unsigned char> [(uint8_t *)out_3013]
.L17:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:173:         while (chunk_remaining >= 16) {
	cmpq	$15, 152(%rsp)	#, %sfp
	jbe	.L33	#,
	movq	184(%rsp), %rdi	# %sfp, _54
	movq	16(%rbp), %rsi	# out, out
	vmovdqa	160(%rsp), %xmm5	# %sfp, r0
	movq	120(%rsp), %r9	# %sfp, r1
	shrq	$4, %rdi	#, _54
	movq	176(%rsp), %r10	# %sfp, r2
	vmovdqa	%xmm5, 208(%rsp)	# r0, %sfp
	leaq	-1(%rdi), %r8	#, _5818
	salq	$4, %rdi	#, _5816
	addq	16(%rbp), %rdi	# out, _5815
	movq	%r8, 128(%rsp)	# _5818, %sfp
	movq	112(%rsp), %r8	# %sfp, r1
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:52:     memcpy(&n, ptr, sizeof(n));
	movq	(%rsi), %rax	# MEM <uint128_t> [(char * {ref-all})out_3011], _2701
	movq	8(%rsi), %rdx	# MEM <uint128_t> [(char * {ref-all})out_3011], _2701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovq	%xmm2, %r12	# tmp3261, m0_2702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %r14	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vpextrq	$1, %xmm2, %r13	# tmp3261, m0_2702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vpextrq	$1, %xmm0, %r15	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rax, %r12	# _2701, m0_2702
	andq	%rdx, %r13	# _2701, m0_2702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%r12, %r14	# m0_2702, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r12	# _2701, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_2705, m2_2705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%r13, %r15	# m0_2702, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r12	#, _2703, _2703
	movq	%rdx, %r13	# _2701, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%r14, %xmm0	# poly_ctx_accumulator_I_lsm.115, _2708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rcx, %r12	# tmp3261, m1_2704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r13	#, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, poly_ctx_accumulator_I_lsm.115, _2708, _2708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm6, %rcx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r14	#, _3903, _3903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rbx, %r13	#, m1_2704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _3903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm6, %rbx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	addq	%r12, %r14	# m1_2704, _5798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %r11	# _2708, _2708
	vpextrq	$1, %xmm0, %r12	# _2708, _2708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %r15	# m1_2704, _5798
	addq	%rcx, %r14	# poly_ctx_accumulator_I_lsm.116, _3904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %r15	# poly_ctx_accumulator_I_lsm.116, _3904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r11	# tmp3261, _2708
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_2705
	shrq	$36, %rax	#, m2_2705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r12	#, _2708
	vmovq	%r11, %xmm0	# _2708, _3907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	$268435456, %rax	#, m2_2705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r12, %xmm0, %xmm0	#, _2708, _3907, _3907
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rbx	# poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
	adcq	$0, %rdx	#, m2_2705
	movq	%rax, %r12	# m2_2705, _5800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rax	# _3904, _3914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# m2_2705, _5800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rax	#, _3914, _3914
	movq	%r15, %rdx	# _3904, _3914
	shrq	$50, %rdx	#, _3914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _5800, _5799
	vmovq	%xmm12, %r12	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	%r13, %rdx	# _5800, _5799
	addq	%rax, %r12	# _5799, poly_ctx_accumulator_I_lsm.117
	vpextrq	$1, %xmm12, %r13	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	%rdx, %r13	# _5799, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _3915, _3925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rcx, %r14	# tmp3261, _3904
	andq	%rdx, %r15	#, _3904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rcx	# poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _3915, _3925
	shrdq	$50, %r13, %rax	#, _3925, _3925
	shrq	$50, %rdx	#, _3925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.118, _3926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm6	# _3904, _3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.118, _3926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r14	# _3926, _3936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r12	# tmp3261, _3929
	vpinsrq	$1, %r15, %xmm6, %xmm6	#, _3904, _3918, _3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r14	#, _3936, _3936
	movq	%rdx, %r15	# _3926, _3936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rcx	# poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r15	#, _3936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm4, %rbx	# poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
	addq	%r14, %rcx	# _3936, poly_ctx_accumulator_I_lsm.119
	adcq	%r15, %rbx	# _3936, poly_ctx_accumulator_I_lsm.119
	vmovq	%rcx, %xmm4	# poly_ctx_accumulator_I_lsm.119, _3937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, poly_ctx_accumulator_I_lsm.119, _3937, _3937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261, _3940
	andq	%rax, %rcx	# _3926, _3940
	andq	%rdx, %rbx	# _3926, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# _3937, _3947
	vpextrq	$1, %xmm4, %rdx	# _3937, _3947
	shrdq	$50, %rdx, %rax	#, _3947, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rcx, %xmm5	# _3940, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
	addq	%rax, %rcx	# _3947, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm5, %xmm5	#, _3940, _3940, _3940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
	adcq	%rdx, %rbx	# _3947, poly_ctx_accumulator_I_lsm.120
	vmovq	%rcx, %xmm8	# poly_ctx_accumulator_I_lsm.120, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %r14	# _3937, _3937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm8, %xmm8	#, poly_ctx_accumulator_I_lsm.120, _3948, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm14, %rcx	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r14	# tmp3261, _3937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _3948, _3958
	vmovq	%xmm8, %rax	# _3948, _3958
	shrdq	$50, %rdx, %rax	#, _3958, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm14, %rbx	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.121, _3958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.121, _3958
	movq	%rax, 192(%rsp)	# _3958, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm8, %rax	# _3948, _3948
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, 200(%rsp)	# _3958, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# _3948, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	208(%rsp), %rcx	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdx	#, _3948
	vmovq	%rax, %xmm8	# _3948, _3962
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _3948, _3962, _3962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm0, %rdx	# _3907, tmp3746
	mulx	%rcx, %rax, %rdx	# r0, p0, p0
	vmovq	%rax, %xmm22	# p0, p0
	vpinsrq	$1, %rdx, %xmm22, %xmm22	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _3907, tmp3748
	mulx	%r8, %rax, %rdx	# r1, _2723, _2723
	vmovq	%rax, %xmm20	# _2723, _2723
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _2723, _2723, _2723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rdx	# _3918, tmp3750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2725, _2725
	vmovq	%xmm20, %rax	# _2723, _2723
	vpextrq	$1, %xmm20, %rdx	# _2723, _2723
	addq	%rcx, %rax	# _2725, _2723
	adcq	%rbx, %rdx	# _2725, _2723
	vmovq	%rax, %xmm20	# _2723, p1
	vpinsrq	$1, %rdx, %xmm20, %xmm20	#, _2723, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _3907, tmp3754
	mulx	%r10, %rax, %rdx	# r2, _2727, _2727
	vmovq	%rax, %xmm0	# _2727, _2727
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2727, _2727, _2727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rdx	# _3918, tmp3756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r8, %rcx, %rbx	# r1, _2728, _2728
	vmovq	%xmm0, %rax	# _2727, _2727
	vpextrq	$1, %xmm0, %rdx	# _2727, _2727
	addq	%rcx, %rax	# _2728, _2727
	adcq	%rbx, %rdx	# _2728, _2727
	vmovq	%rax, %xmm0	# _2727, _2729
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2727, _2729, _2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	208(%rsp), %rdx	# %sfp, tmp3760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rax	# _2729, _2729
	mulx	%r12, %rcx, %rbx	# _3929, _2731, _2731
	vpextrq	$1, %xmm0, %rdx	# _2729, _2729
	addq	%rcx, %rax	# _2731, _2729
	adcq	%rbx, %rdx	# _2731, _2729
	vmovq	%rax, %xmm0	# _2729, p2
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2729, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm6, %rdx	# _3918, tmp3764
	mulx	%r10, %rax, %rdx	# r2, _2733, _2733
	vmovq	%rax, %xmm6	# _2733, _2733
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2733, _2733, _2733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r8, %rdx	# r1, tmp3766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r12, %rcx, %rbx	# _3929, _2734, _2734
	vmovq	%xmm6, %rax	# _2733, _2733
	vpextrq	$1, %xmm6, %rdx	# _2733, _2733
	addq	%rcx, %rax	# _2734, _2733
	adcq	%rbx, %rdx	# _2734, _2733
	vmovq	%rax, %xmm18	# _2733, _2735
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _2733, _2735, _2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm5, %rdx	# _3940, tmp3770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2737, _2737
	vmovq	%xmm18, %rax	# _2735, _2735
	vpextrq	$1, %xmm18, %rdx	# _2735, _2735
	addq	%rcx, %rax	# _2737, _2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	208(%rsp), %rcx	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	adcq	%rbx, %rdx	# _2737, _2735
	vmovq	%rax, %xmm18	# _2735, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	216(%rsp), %rbx	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _2735, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rdx	# r2, r2
	mulx	%r12, %rax, %rdx	# _3929, _2739, _2739
	vmovq	%rax, %xmm24	# _2739, _2739
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2739, _2739, _2739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm5, %rdx	# _3940, tmp3775
	mulx	%r8, %r11, %r12	# r1, _2740, _2740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm24, %rax	# _2739, _2739
	vpextrq	$1, %xmm24, %rdx	# _2739, _2739
	addq	%r11, %rax	# _2740, _2739
	adcq	%r12, %rdx	# _2740, _2739
	vmovq	%rax, %xmm24	# _2739, _2741
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2739, _2741, _2741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r14, %rdx	# _3951, tmp3777
	mulx	%rcx, %r11, %r12	# r0, _2743, _2743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm24, %rax	# _2741, _2741
	vpextrq	$1, %xmm24, %rdx	# _2741, _2741
	addq	%r11, %rax	# _2743, _2741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %r11	# _3940, tmp4519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	adcq	%r12, %rdx	# _2743, _2741
	vmovq	%rax, %xmm24	# _2741, p4
	vpinsrq	$1, %rdx, %xmm24, %xmm24	#, _2741, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r10, %rdx	# r2, r2
	mulx	%r11, %r12, %r13	# tmp4519, _2745, _2745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r14, %rdx	# _3951, tmp3781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %r11	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r8, %rax, %rdx	# r1, _2746, _2746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r12, %rax	# _2745, _2746
	adcq	%r13, %rdx	# _2745, _2746
	vmovq	%rax, %xmm26	# _2746, _2747
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, _2746, _2747, _2747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm8, %rdx	# _3962, tmp3783
	mulx	%rcx, %r12, %r13	# r0, _2749, _2749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm26, %rax	# _2747, _2747
	vpextrq	$1, %xmm26, %rdx	# _2747, _2747
	addq	%r12, %rax	# _2749, _2747
	adcq	%r13, %rdx	# _2749, _2747
	vmovq	%rax, %xmm26	# _2747, p5
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, _2747, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %rdx	# r2, r2
	mulx	%r14, %r14, %r15	# _3951, _2751, _2751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm8, %rdx	# _3962, tmp3786
	mulx	%r8, %r12, %r13	# r1, _2752, _2752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r12, %r14	# _2752, _2751
	adcq	%r13, %r15	# _2752, _2751
	vmovq	%r14, %xmm14	# _2751, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rcx, %r13	# r0, r0
	movq	192(%rsp), %rcx	# %sfp, _3959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %r15, %xmm14, %xmm14	#, _2751, _2753, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rbx, %r15	# r0, tmp2595
	movq	%r13, %rdx	# r0, tmp3790
	movq	200(%rsp), %rbx	# %sfp, _3959
	imulq	%rcx, %r15	# _3959, tmp2595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm14, %rax	# _2753, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%rbx, %r12	# _3959, tmp2596
	imulq	%r13, %r12	# r0, tmp2596
	addq	%r12, %r15	# tmp2596, tmp2597
	mulx	%rcx, %r12, %r13	# _3959, _2755, _2755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpextrq	$1, %xmm14, %rdx	# _2753, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r13, %r15	# _2755, tmp2599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%r12, %rax	# _2755, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rbx, %r12	# _3959, tmp2602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r15, %rdx	# _2755, _2753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%r8, %r12	# r1, tmp2602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%rax, %xmm14	# _2753, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r9, %r15	# r1, tmp2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _2753, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rcx, %r15	# _3959, tmp2601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %rdx	# _3962, tmp3793
	mulx	%r10, %rax, %rdx	# r2, _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %r15	# tmp2602, tmp2603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%rax, %xmm8	# _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vmovq	%xmm22, %rax	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2757, _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r8, %rdx	# r1, tmp3796
	mulx	%rcx, %r12, %r13	# _3959, _2758, _2758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %r14	# _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vpextrq	$1, %xmm22, %rdx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r13, %r15	# _2758, tmp2605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %r14	# _2758, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r15, %r13	# tmp2605, _2758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vpextrq	$1, %xmm8, %r15	# _2757, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%r14, %r12	# p7_2759, tmp2608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	adcq	%r13, %r15	# _2758, _2757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	salq	$3, %r12	#, tmp2608
	movq	%r15, %r13	# p7_2759,
	shldq	$3, %r14, %r13	#, tmp2608,
	subq	%r14, %r12	# p7_2759, tmp2609
	sbbq	%r15, %r13	# p7_2759,
	shldq	$4, %r12, %r13	#, tmp2610,
	salq	$4, %r12	#, tmp2610
	addq	%r14, %r12	# p7_2759, _2761
	adcq	%r15, %r13	# p7_2759, _2761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	addq	%rax, %r12	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rbx, %r15	# _3959, tmp2613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%rdx, %r13	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rcx, %rdx	# _3959, tmp4515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm0, %rcx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	mulx	%r10, %rax, %rdx	# r2, _31, _31
	imulq	%r10, %r15	# r2, tmp2613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm0, %rbx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rax, %r14	# _31, tmp2618
	addq	%rdx, %r15	# _31, tmp2616
	salq	$3, %r14	#, tmp2618
	movq	%r15, %rdx	# tmp2616, _31
	shldq	$3, %rax, %r15	#, tmp2618,
	subq	%rax, %r14	# _31, tmp2619
	sbbq	%rdx, %r15	# _31,
	shldq	$4, %r14, %r15	#, tmp2620,
	salq	$4, %r14	#, tmp2620
	addq	%r14, %rax	# tmp2620, _2763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	vmovq	%xmm20, %r14	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%r15, %rdx	#, _2763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rax, %r14	# _2763, p1
	vpextrq	$1, %xmm20, %r15	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r12, %rax	# p0, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %r15	# _2763, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r13, %rdx	# p0, _2765
	shrdq	$50, %r13, %rax	#, _2765, _2765
	shrq	$50, %rdx	#, _2765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%r14, %rax	# p1, _2765
	adcq	%r15, %rdx	# p1, _2765
	vmovq	%rax, %xmm3	# _2765, p1
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _2765, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm3, %r15	# p1, _2768
	vmovq	%xmm3, %r14	# p1, _2768
	shrdq	$50, %r15, %r14	#, _2768, _2768
	shrq	$50, %r15	#, _2768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%r14, %rcx	# _2768, p2
	adcq	%r15, %rbx	# _2768, p2
	vmovq	%rcx, %xmm20	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm18, %rcx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpinsrq	$1, %rbx, %xmm20, %xmm20	#, p2, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm18, %rbx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %r15	# p2, _2771
	vmovq	%xmm20, %r14	# p2, _2771
	shrdq	$50, %r15, %r14	#, _2771, _2771
	shrq	$50, %r15	#, _2771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%r14, %rcx	# _2771, p3
	adcq	%r15, %rbx	# _2771, p3
	vmovq	%rcx, %xmm18	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm24, %rcx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rbx, %xmm18, %xmm18	#, p3, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm24, %rbx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %r15	# p3, _2774
	vmovq	%xmm18, %r14	# p3, _2774
	shrdq	$50, %r15, %r14	#, _2774, _2774
	shrq	$50, %r15	#, _2774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%r14, %rcx	# _2774, p4
	adcq	%r15, %rbx	# _2774, p4
	vmovq	%rcx, %xmm22	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm26, %rcx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rbx, %xmm22, %xmm22	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm26, %rbx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm22, %r15	# p4, _2777
	vmovq	%xmm22, %r14	# p4, _2777
	shrdq	$50, %r15, %r14	#, _2777, _2777
	shrq	$50, %r15	#, _2777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%r14, %rcx	# _2777, p5
	adcq	%r15, %rbx	# _2777, p5
	vmovq	%rcx, %xmm24	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm14, %rcx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpinsrq	$1, %rbx, %xmm24, %xmm24	#, p5, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm14, %rbx	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm24, %r15	# p5, _2780
	vmovq	%xmm24, %r14	# p5, _2780
	shrdq	$50, %r15, %r14	#, _2780, _2780
	shrq	$50, %r15	#, _2780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rcx, %r14	# p6, p6
	adcq	%rbx, %r15	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r14, %rcx	# p6, _2783
	shrdq	$50, %r15, %rcx	#, _2783, _2783
	movq	%r15, %rbx	# p6, _2783
	shrq	$50, %rbx	#, _2783
	vmovq	%rcx, %xmm4	# _2783, _2783
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, _2783, _2783, _2783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shldq	$3, %rcx, %rbx	#, tmp2630,
	vmovq	%xmm4, %rax	# _2783, _2783
	salq	$3, %rcx	#, tmp2630
	vpextrq	$1, %xmm4, %rdx	# _2783, _2783
	subq	%rax, %rcx	# _2783, tmp2630
	sbbq	%rdx, %rbx	# _2783,
	shldq	$4, %rcx, %rbx	#, tmp2632,
	salq	$4, %rcx	#, tmp2632
	movq	%rcx, %rax	# tmp2632, tmp2632
	vmovq	%xmm4, %rcx	# _2783, _2783
	movq	%rbx, %rdx	#,
	addq	%rax, %rcx	# tmp2632, _2783
	vpextrq	$1, %xmm4, %rbx	# _2783, _2783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%rdx, %rbx	#, _2783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rax, %r12	# tmp3261, _2767
	andq	%rdx, %r13	#, _2767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r12, %rcx	# _2767, _2784
	adcq	%r13, %rbx	# _2767, _2784
	vmovq	%rcx, %xmm0	# _2784, _2785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm3, %rcx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _2784, _2785, _2785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%rax, %rcx	# tmp3261, p1
	vpextrq	$1, %xmm3, %rbx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r13	# _2785, _883
	vmovq	%xmm0, %r12	# _2785, _883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%rdx, %rbx	#, p1
	movq	%rcx, %rax	# p1, _2770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %r12	#, _883, _883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	movq	%rbx, %rdx	# p1, _2770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm0, %rcx	# _2785, _2785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %rax	# _883, _882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm0, %rbx	# _2785, _2785
	vpextrq	$1, %xmm2, %r12	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %rdx	# _883, _882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r11, %rcx	# tmp3261, _2785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %r13	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %rbx	#, _2785
	vmovq	%rcx, %xmm0	# _2785, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _882, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm20, %r12	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _872, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _2785, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rbx	# _882, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r11, %r12	# tmp3261, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _872
	vmovq	%rcx, %xmm12	# _872, _872
	vpinsrq	$1, %rbx, %xmm12, %xmm12	#, _872, _872, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm12, %rcx	# _872, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%rbx, %r13	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm12, %rbx	# _872, _872
	addq	%rcx, %r12	# _872, _871
	adcq	%rbx, %r13	# _872, _871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %rax	# tmp3261, _882
	andq	%rbx, %rdx	#, _882
	vmovq	%rax, %xmm6	# _882, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _871, _169
	shrdq	$50, %r13, %rax	#, _169, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _882, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _871, _169
	shrq	$50, %rdx	#, _169
	vmovq	%rax, %xmm10	# _169, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm18, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _169, _169, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r11, %rax	# tmp3261, p3
	vpextrq	$1, %xmm18, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rcx	# _169, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%rbx, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rbx	# _169, _169
	addq	%rcx, %rax	# _169, _168
	adcq	%rbx, %rdx	# _169, _168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _168, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %r12	# tmp3261, _871
	andq	%rbx, %r13	#, _871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _158, _158
	movq	%rdx, %rbx	# _168, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r12, %xmm12	# _871, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _158
	vmovq	%rcx, %xmm4	# _158, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm22, %r12	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, _158, _158, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm12, %xmm12	#, _871, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r11, %r12	# tmp3261, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rcx	# _158, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	vpextrq	$1, %xmm22, %r13	# p4, p4
	andq	%rbx, %r13	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %r12	# _158, _157
	vpextrq	$1, %xmm4, %rbx	# _158, _158
	adcq	%rbx, %r13	# _158, _157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %rax	# tmp3261, _168
	andq	%rbx, %rdx	#, _168
	vmovq	%rax, %xmm10	# _168, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _157, _147
	shrdq	$50, %r13, %rax	#, _147, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _168, poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdx	# _157, _147
	shrq	$50, %rdx	#, _147
	vmovq	%rax, %xmm8	# _147, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm24, %rax	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _147, _147, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r11, %rax	# tmp3261, p5
	vpextrq	$1, %xmm24, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# _147, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rbx, %rdx	#, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# _147, _147
	addq	%rcx, %rax	# _147, _146
	adcq	%rbx, %rdx	# _147, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r11, %r12	# tmp3261, _157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r11, %r14	# tmp3261, _2786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r13	#, _157
	vmovq	%r12, %xmm4	# _157, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _146, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rbx, %r15	#, _2786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _136, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm4, %xmm4	#, _157, poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _146, _136
	shrq	$50, %r13	#, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r14, %r12	# _2786, _136
	adcq	%r15, %r13	# _2786, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r11, %rax	# tmp3261, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%r12, %xmm14	# _136, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdx	#, _146
	vmovq	%rax, %xmm8	# _146, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:175:             out += 16;
	addq	$16, %rsi	#, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm14, %xmm14	#, _136, poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _146, poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:173:         while (chunk_remaining >= 16) {
	cmpq	%rdi, %rsi	# _5815, out
	jne	.L19	#,
	movq	128(%rsp), %r8	# %sfp, _5818
	movq	16(%rbp), %rax	# out, tmp3858
	vmovdqa	%xmm10, 528(%rsp)	# poly_ctx_accumulator_I_lsm.118, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:178:         if (chunk_remaining > 0) {
	movq	184(%rsp), %rsi	# %sfp, chunk_remaining
	vmovdqa	%xmm4, 544(%rsp)	# poly_ctx_accumulator_I_lsm.119, poly_ctx.accumulator[4]
	vmovdqa	%xmm14, 576(%rsp)	# poly_ctx_accumulator_I_lsm.121, poly_ctx.accumulator[6]
	salq	$4, %r8	#, _5614
	vmovdqa	%xmm8, 560(%rsp)	# poly_ctx_accumulator_I_lsm.120, poly_ctx.accumulator[5]
	leaq	16(%rax,%r8), %rax	#, tmp3859
	movq	%rax, 16(%rbp)	# tmp3859, out
	andl	$15, %esi	#, chunk_remaining
	jne	.L18	#,
.L20:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:185:         plaintext += chunk_size;
	movq	184(%rsp), %rdi	# %sfp, chunk_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:157:     while (remaining_ptxt > 0) {
	addl	$1, 148(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:185:         plaintext += chunk_size;
	addq	%rdi, 136(%rsp)	# chunk_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:157:     while (remaining_ptxt > 0) {
	subq	%rdi, 152(%rsp)	# chunk_size, %sfp
	jne	.L15	#,
.L14:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm1	#, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:193:     memcpy(len_block + 8, &ptxt_size, 8);
	movq	24(%rsp), %rsi	# %sfp, len_block
	movq	16(%rsp), %rdi	# %sfp, len_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rsi, %rcx	# len_block, m0_2890
	vmovq	%xmm1, %rax	# tmp3118, tmp3118
	vpextrq	$1, %xmm1, %rdx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rsi, %r13	# len_block, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rdi, %rbx	# len_block, m0_2890
	andq	%rax, %rcx	# tmp3118, m0_2890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rax	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rdi, %r14	# len_block, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rdx, %rbx	#, m0_2890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rax, %rcx	# poly_ctx_accumulator_I_lsm.115, _2896
	vpextrq	$1, %xmm0, %rdx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdi, %rsi	# m2_2893, m2_2893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rdx, %rbx	# poly_ctx_accumulator_I_lsm.115, _2896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm1, %rax	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdi, %r13	#, _2891, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm1, %rdx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r14	#, _2891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rax, %r13	# tmp3118, m1_2892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %rax	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rdx, %r14	#, m1_2892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%rax, %r13	# poly_ctx_accumulator_I_lsm.116, _2898
	vpextrq	$1, %xmm6, %rdx	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rax	# _2896, _5452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	adcq	%rdx, %r14	# poly_ctx_accumulator_I_lsm.116, _2898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rbx, %rdx	# _2896, _5452
	shrdq	$50, %rbx, %rax	#, _5452, _5452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm1, %r9	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _5452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r13, %rax	# _2898, _5451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	vpextrq	$1, %xmm12, %rbx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r14, %rdx	# _2898, _5451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rcx	# tmp3118, _2896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rsi	#, m2_2893
	xorl	%edi, %edi	# m2_2893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rcx, %r12	# _2896, _5447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	addq	$268435456, %rsi	#, _117
	vmovq	%xmm12, %rcx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	$0, %rdi	#, _117
	addq	%rcx, %rsi	# poly_ctx_accumulator_I_lsm.117, _2900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _5451, _5441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	%rbx, %rdi	# poly_ctx_accumulator_I_lsm.117, _2900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _5441, _5441
	movq	%rdx, %rbx	# _5451, _5441
	shrq	$50, %rbx	#, _5441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rsi	# _5441, _5440
	adcq	%rbx, %rdi	# _5441, _5440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rcx	# _5440, _5426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rax	# tmp3118, _5451
	andq	%rbx, %rdx	#, _5451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %rbx	# _5440, _5426
	shrdq	$50, %rdi, %rcx	#, _5426, _5426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm7	# _5451, _5436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _5426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	528(%rsp), %rcx	# poly_ctx.accumulator[3], _5425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm7, %xmm7	#, _5451, _5436, _5436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	536(%rsp), %rbx	# poly_ctx.accumulator[3], _5425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %r10	# _5425, _5415
	movq	%rbx, %r11	# _5425, _5415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rsi	# tmp3118, _5421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %r10	#, _5415, _5415
	shrq	$50, %r11	#, _5415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	544(%rsp), %r10	# poly_ctx.accumulator[4], _5414
	adcq	552(%rsp), %r11	# poly_ctx.accumulator[4], _5414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %r14	# _5414, _2905
	movq	%r11, %r15	# _5414, _2905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rcx	# tmp3118, _5410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r14	#, _2905, _2905
	shrq	$50, %r15	#, _2905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	560(%rsp), %r14	# poly_ctx.accumulator[5], _2906
	adcq	568(%rsp), %r15	# poly_ctx.accumulator[5], _2906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rax	# _2906, _5503
	movq	%r15, %rdx	# _2906, _5503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r10	# tmp3118, _2908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rax	#, _5503, _5503
	shrq	$50, %rdx	#, _5503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	576(%rsp), %rax	# poly_ctx.accumulator[6], _5503
	adcq	584(%rsp), %rdx	# poly_ctx.accumulator[6], _5503
	movq	%rdx, 216(%rsp)	# _5503, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r14	# tmp3118, _5498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm7, %r9	# _5436, tmp4490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, 208(%rsp)	# _5503, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%r12, %rax, %rdx	# _5447, p0, p0
	vmovq	%rax, %xmm8	# p0, p0
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r12, %rax, %rdx	# _5447, _2915, _2915
	vmovq	%rax, %xmm6	# _2915, _2915
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2915, _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	112(%rsp), %rdx	# %sfp, tmp4149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rax	# _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r9, %r8, %r9	# tmp4490, _2916, _2916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpextrq	$1, %xmm6, %rdx	# _2915, _2915
	addq	%r8, %rax	# _2916, _2915
	adcq	%r9, %rdx	# _2916, _2915
	vmovq	%rax, %xmm6	# _2915, _3063
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2915, _3063, _3063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm6, %rax	# _3063, _3063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%rsi, %r8, %r9	# _5421, _2919, _2919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpextrq	$1, %xmm6, %rdx	# _3063, _3063
	addq	%r8, %rax	# _2919, _3063
	adcq	%r9, %rdx	# _2919, _3063
	vmovq	%rax, %xmm6	# _3063, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm7, %r9	# _5436, tmp4489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _3063, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r9, %r8, %r9	# tmp4489, _2921, _2921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	112(%rsp), %rdx	# %sfp, tmp4159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%r8, %xmm4	# _2921, _2921
	vpinsrq	$1, %r9, %xmm4, %xmm4	#, _2921, _2921, _2921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%rsi, %r8, %r9	# _5421, _2922, _2922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _2921, _2921
	vpextrq	$1, %xmm4, %rdx	# _2921, _2921
	addq	%r8, %rax	# _2922, _2921
	adcq	%r9, %rdx	# _2922, _2921
	vmovq	%rax, %xmm4	# _2921, _3075
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2921, _3075, _3075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _3075, _3075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%rcx, %r8, %r9	# _5410, _2925, _2925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpextrq	$1, %xmm4, %rdx	# _3075, _3075
	addq	%r8, %rax	# _2925, _3075
	adcq	%r9, %rdx	# _2925, _3075
	vmovq	%rax, %xmm4	# _3075, p3
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3075, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rsi, %rsi, %rdi	# _5421, _2927, _2927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	112(%rsp), %rdx	# %sfp, tmp4168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rsi, %r8	# _2927, _2927
	movq	%rdi, %r9	# _2927, _2927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%rcx, %rsi, %rdi	# _5410, _2928, _2928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r10, %rax, %rdx	# _2908, _2931, _2931
	addq	%r8, %rsi	# _2927, _3073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	112(%rsp), %r8	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	adcq	%r9, %rdi	# _2927, _3073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	120(%rsp), %r9	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rsi, %rax	# _3073, _2931
	adcq	%rdi, %rdx	# _3073, _2931
	vmovq	%rax, %xmm2	# _2931, p4
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2931, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rcx, %rsi, %rdi	# _5410, _2933, _2933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r8, %rdx	# r1, tmp4174
	mulx	%r10, %rcx, %rbx	# _2908, _2934, _2934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rsi, %rcx	# _2933, _4290
	adcq	%rdi, %rbx	# _2933, _4290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r14, %rsi, %rdi	# _5498, _2937, _2937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rsi, %rcx	# _2937, _4290
	adcq	%rdi, %rbx	# _2937, _4290
	vmovq	%rcx, %xmm0	# _4290, p5
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _4290, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%r10, %rcx, %rbx	# _2908, _2939, _2939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r8, %rdx	# r1, tmp4178
	mulx	%r14, %r10, %r11	# _5498, _2940, _2940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rcx, %r10	# _2939, _4294
	adcq	%rbx, %r11	# _2939, _4294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	160(%rsp), %rbx	# %sfp, r0
	movq	208(%rsp), %rax	# %sfp, _5502
	movq	168(%rsp), %rdi	# %sfp, tmp3161
	movq	216(%rsp), %rcx	# %sfp, tmp3162
	movq	160(%rsp), %rdx	# %sfp, tmp4181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	216(%rsp), %rsi	# %sfp, _5502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rax, %rdi	# _5502, tmp3161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm7, %rax	# _5436, tmp4484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rbx, %rcx	# r0, tmp3162
	addq	%rcx, %rdi	# tmp3162, tmp3163
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2943, _2943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r14, %r14, %r15	# _5498, _2945, _2945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r8, %rdx	# r1, tmp4186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rbx, %rdi	# _2943, tmp3165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rcx, %r10	# _2943, _4294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	208(%rsp), %rbx	# %sfp, _5502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rdi, %r11	# _2943, _4294
	vmovq	%r10, %xmm10	# _4294, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r9, %rdi	# r1, tmp3167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	216(%rsp), %r9	# %sfp, _5502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %r11, %xmm10, %xmm10	#, _4294, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rbx, %rdi	# _5502, tmp3167
	movq	%r8, %r11	# r1, tmp3168
	mulx	208(%rsp), %rcx, %rbx	# %sfp, _2946, _2946
	imulq	%rsi, %r11	# _5502, tmp3168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vmovq	%xmm8, %rsi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	208(%rsp), %r8	# %sfp, _5502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r11, %rdi	# tmp3168, tmp3169
	addq	%rbx, %rdi	# _2946, tmp3171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r14, %rcx	# _2945, p7_2947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rdi, %rbx	# tmp3171, _2946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%rcx, %r10	# p7_2947, tmp3174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vpextrq	$1, %xmm8, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	adcq	%r15, %rbx	# _2945, p7_2947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	salq	$3, %r10	#, tmp3174
	movq	%rbx, %r11	# p7_2947,
	shldq	$3, %rcx, %r11	#, tmp3174,
	subq	%rcx, %r10	# p7_2947, tmp3175
	sbbq	%rbx, %r11	# p7_2947,
	shldq	$4, %r10, %r11	#, tmp3176,
	salq	$4, %r10	#, tmp3176
	addq	%rcx, %r10	# p7_2947, _2949
	adcq	%rbx, %r11	# p7_2947, _2949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%r12, %rcx, %rbx	# _5447, _2911, _2911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp4191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	addq	%rsi, %r10	# p0, p0
	adcq	%rdi, %r11	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%rax, %rsi, %rdi	# tmp4484, _2913, _2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	176(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rsi, %rcx	# _2913, _3076
	adcq	%rdi, %rbx	# _2913, _3076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rdx, %rdi	# r2, tmp3182
	mulx	%r8, %rax, %rdx	# _5502, _3025, _3025
	imulq	%r9, %rdi	# _5502, tmp3182
	movq	%rax, %rsi	# _3025, tmp3187
	addq	%rdx, %rdi	# _3025, tmp3185
	salq	$3, %rsi	#, tmp3187
	movq	%rdi, %rdx	# tmp3185, _3025
	shldq	$3, %rax, %rdi	#, tmp3187,
	subq	%rax, %rsi	# _3025, tmp3188
	sbbq	%rdx, %rdi	# _3025,
	shldq	$4, %rsi, %rdi	#, tmp3189,
	salq	$4, %rsi	#, tmp3189
	addq	%rsi, %rax	# tmp3189, _2951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm4, %rsi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdi, %rdx	#, _2951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rax, %rcx	# _2951, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm4, %rdi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r10, %rax	# p0, _2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %rbx	# _2951, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r11, %rdx	# p0, _2953
	shrdq	$50, %r11, %rax	#, _2953, _2953
	shrq	$50, %rdx	#, _2953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rcx, %rax	# p1, _2953
	adcq	%rbx, %rdx	# p1, _2953
	vmovq	%rax, %xmm8	# _2953, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2953, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %r13	# p1, _2956
	vmovq	%xmm8, %r12	# p1, _2956
	shrdq	$50, %r13, %r12	#, _2956, _2956
	shrq	$50, %r13	#, _2956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %r12	# p2, p2
	adcq	%rdx, %r13	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r12, %rax	# p2, _2959
	movq	%r13, %rdx	# p2, _2959
	shrdq	$50, %r13, %rax	#, _2959, _2959
	shrq	$50, %rdx	#, _2959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%rsi, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm2, %rsi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	adcq	%rdi, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rax, %rcx	# p3, _2962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm2, %rdi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	shrdq	$50, %rdx, %rcx	#, _2962, _2962
	movq	%rdx, %rbx	# p3, _2962
	shrq	$50, %rbx	#, _2962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rcx, %rsi	# _2962, p4
	adcq	%rbx, %rdi	# _2962, p4
	vmovq	%rsi, %xmm6	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm0, %rsi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpinsrq	$1, %rdi, %xmm6, %xmm6	#, p4, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm0, %rdi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm6, %rbx	# p4, _2965
	vmovq	%xmm6, %rcx	# p4, _2965
	shrdq	$50, %rbx, %rcx	#, _2965, _2965
	shrq	$50, %rbx	#, _2965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rsi, %rcx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm10, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	adcq	%rdi, %rbx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rcx, %r14	# p5, _2968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm10, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rbx, %r15	# p5, _2968
	shrdq	$50, %rbx, %r14	#, _2968, _2968
	shrq	$50, %r15	#, _2968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rsi, %r14	# p6, p6
	adcq	%rdi, %r15	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r14, %rsi	# p6, _2971
	movq	%r15, %rdi	# p6, _2971
	shrdq	$50, %r15, %rsi	#, _2971, _2971
	shrq	$50, %rdi	#, _2971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rsi, %r8	# _2971, tmp3199
	movq	%rdi, %r9	# _2971,
	shldq	$3, %r8, %r9	#, tmp3199,
	salq	$3, %r8	#, tmp3199
	subq	%rsi, %r8	# _2971, tmp3199
	sbbq	%rdi, %r9	# _2971,
	shldq	$4, %r8, %r9	#, tmp3201,
	salq	$4, %r8	#, tmp3201
	addq	%r8, %rsi	# tmp3201, _2972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm1, %r8	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %rdi	#, _2972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%r8, %r10	# tmp3118, _2955
	vpextrq	$1, %xmm1, %r9	# tmp3118,
	andq	%r9, %r11	#, _2955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %rsi	# _2955, _2972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r11, %rdi	# _2955, _2972
	vmovq	%rsi, %xmm4	# _2972, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm8, %rsi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _2972, _2973, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm8, %rdi	# p1, p1
	andq	%r8, %rsi	# tmp3118, p1
	andq	%r10, %rdi	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm4, %r11	# _2973, _5510
	vmovq	%xmm4, %r10	# _2973, _5510
	shrdq	$50, %r11, %r10	#, _5510, _5510
	shrq	$50, %r11	#, _5510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm1, %r9	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rsi	# _5510, _5595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r12, %r10	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdi	# _5510, _5595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r12	# _5595, _5493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r8, %r10	# tmp3118, p2
	movq	%r13, %r11	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %r12	#, _5493, _5493
	movq	%rdi, %r13	# _5595, _5493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r9, %r11	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %r12	# _2961, _5492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %r13	# _2961, _5492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r10, %rdx	#, _2964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %r10	# _5492, _5478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r8, %rax	# tmp3118, _2964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %r10	#, _5478, _5478
	movq	%r13, %r11	# _5492, _5478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %r9	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _5478, _5477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdx	# _5478, _5477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r12	# tmp3118, _5492
	andq	%r10, %r13	#, _5492
	vmovq	%r12, %xmm2	# _5492, _5473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm6, %r12	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r11	# _5477, _5467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm2, %xmm2	#, _5492, _5473, _5473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm6, %r13	# p4, p4
	andq	%r8, %r12	# tmp3118, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r10, %r13	#, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r10	# _5477, _5467
	shrdq	$50, %rdx, %r10	#, _5467, _5467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %r12	# _5467, _2967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm1, %r10	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %r13	# _5467, _2967
	vmovq	%r12, %xmm0	# _2967, _5466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r10, %rbx	#, _2970
	andq	%r8, %rcx	# tmp3118, _2970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, _2967, _5466, _5466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm0, %r11	# _5466, _2979
	vmovq	%xmm0, %r10	# _5466, _2979
	shrdq	$50, %r11, %r10	#, _2979, _2979
	shrq	$50, %r11	#, _2979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %r10	# _2970, _2980
	adcq	%rbx, %r11	# _2970, _2980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	shldq	$50, %rsi, %rdi	#, _3031, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm1, %rbx	# tmp3118,
	movq	%r10, %r12	# _2980, _5516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$50, %rsi	#, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r11, %r13	# _2980, _5516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shldq	$22, %rax, %rdx	#, _32, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r12	# tmp3118, _5516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rcx	# _3031, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %r13	#, _5516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rdi, %rbx	# _3031, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	salq	$22, %rax	#, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$-1125899906842624, %rsi	#, tmp3224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andq	$-4194304, %rax	#, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$68719476735, %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andl	$255, %edx	#, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%rsi, %rcx	# tmp3224, _17
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm4, %rsi	# _2973, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%rdi, %rbx	#, _17
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp3118, _2973
	vpextrq	$1, %xmm4, %rdi	# _2973, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r8d, %r8d	# tmp3235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rdi	#, _2973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rsi, %rcx	# _5543, _4298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vmovq	%xmm2, %rsi	# _5473, _19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movabsq	$288230376151711488, %r9	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rdi, %rbx	# _5543, _4298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rdi	# _19, _19
	xorl	%esi, %esi	# _19
	salq	$36, %rdi	#, _19
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rsi, %rcx	# _19, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm2, %rsi	# _5473, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rdi, %rbx	# _19, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vpextrq	$1, %xmm2, %rdi	# _5473, _21
	shrdq	$28, %rdi, %rsi	#, _21, _21
	shrq	$28, %rdi	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _21, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm0, %rsi	# _5466, _692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _21, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%rsi, %rdi	# _692, _692
	xorl	%esi, %esi	# _692
	salq	$8, %rdi	#, _692
	andq	%r8, %rsi	# tmp3235, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm1, %r8	# tmp3118, tmp3118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andq	%r9, %rdi	#, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _24, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm1, %r9	# tmp3118,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%esi, %esi	# _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _24, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r12, %rdi	# _26, _26
	salq	$58, %rdi	#, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _26, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	movq	%r14, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %r10	#, _5521, _5521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:206:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _26, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r8, %rsi	# tmp3118, p6
	movq	%r15, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r9, %rdi	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rsi	# _5521, _5520
	movq	%rcx, %r8	# _20, tmp3244
	movq	%rbx, %r9	# _20,
	adcq	%r11, %rdi	# _5521, _5520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrdq	$6, %r13, %r12	#, _27, _27
	xorl	%r10d, %r10d	# _2899
	xorl	%r11d, %r11d	# _2899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shldq	$44, %rsi, %rdi	#, _28, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrq	$6, %r13	#, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	salq	$44, %rsi	#, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:207:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	orq	%r13, %rdi	# _27, v2
	orq	%r12, %rsi	# _27, v2
	addq	$113, %r8	#, tmp3244
	adcq	$0, %r9	#,
	jc	.L72	#,
.L29:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:210:     unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
	orq	%r11, %r10	# _2899, tmp3275
	setne	%r11b	#, _4295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:211:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	andq	%rdx, %rax	# v1, tmp3276
	xorl	%r10d, %r10d	# _4291
	cmpq	$-1, %rax	#, tmp3276
	sete	%r10b	#, _4291
	andq	%r11, %r10	# _4295, _4291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:211:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	addq	%r10, %rsi	# _4291, t2_96
	adcq	$0, %rdi	#, t2_96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:213:     if (t2 >> 94) {
	xorl	%edx, %edx	# _29
	movq	%rdi, %rax	# t2_96, _29
	shrq	$30, %rax	#, _29
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:213:     if (t2 >> 94) {
	orq	%rdx, %rax	# _29, tmp3277
	jne	.L31	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:205:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rcx, %r8	# _20, t0
	movq	%rbx, %r9	# _20, t0
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:217:     v0 += poly_ctx.s;
	vmovq	%xmm16, %rax	# _97, _97
	vpextrq	$1, %xmm16, %rdx	# _97, _97
	addq	%rax, %r8	# _97, tmp3254
	movq	16(%rbp), %rax	# out, tmp4240
	adcq	%rdx, %r9	# _97,
	movq	%r8, (%rax)	# tmp3254, MEM <uint128_t> [(char * {ref-all})out_3014]
	movq	%r9, 8(%rax)	#, MEM <uint128_t> [(char * {ref-all})out_3014]
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:219: }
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:172:         size_t chunk_remaining = chunk_size;
	movq	184(%rsp), %rsi	# %sfp, chunk_remaining
.L18:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:180:             memcpy(pad_block, out, chunk_remaining);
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovq	%xmm2, %r10	# tmp3261, m0_2796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:180:             memcpy(pad_block, out, chunk_remaining);
	movq	240(%rsp), %rax	# MEM[(uint8_t[16] *)&pad_block], pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:181:             out += chunk_remaining;
	addq	%rsi, 16(%rbp)	# chunk_remaining, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vpextrq	$1, %xmm2, %r11	# tmp3261, m0_2796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:180:             memcpy(pad_block, out, chunk_remaining);
	movq	248(%rsp), %rdx	# MEM[(uint8_t[16] *)&pad_block], pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rsi	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
	vpextrq	$1, %xmm0, %rdi	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm8, %rcx	# poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rax, %r10	# pad_block, m0_2796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %r8	# pad_block, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rbx	# poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rdx, %r11	# pad_block, m0_2796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rsi, %r10	# poly_ctx_accumulator_I_lsm.115, _2802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rdx, %r9	# pad_block, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_2799, m2_2799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rdi, %r11	# poly_ctx_accumulator_I_lsm.115, _2802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm2, %rsi	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %r8	#, _2797, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm2, %rdi	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %r9	#, _2797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rsi, %r8	# tmp3261, m1_2798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %rsi	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%rdi, %r9	#, m1_2798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%rsi, %r8	# poly_ctx_accumulator_I_lsm.116, _2804
	vpextrq	$1, %xmm6, %rdi	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rsi	# _2802, _949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	adcq	%rdi, %r9	# poly_ctx_accumulator_I_lsm.116, _2804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rsi	#, _949, _949
	movq	%r11, %rdi	# _2802, _949
	shrq	$50, %rdi	#, _949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r8	# _949, _948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rsi	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %r9	# _949, _948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_2799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %r10	# tmp3261, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_2799
	movq	%rax, %rsi	# m2_2799, m2_2799
	movq	%rdx, %rdi	# m2_2799, m2_2799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	vmovq	%xmm12, %rax	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	addq	$268435456, %rsi	#, _5796
	vpextrq	$1, %xmm12, %rdx	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	$0, %rdi	#, _5796
	addq	%rax, %rsi	# poly_ctx_accumulator_I_lsm.117, _2806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r8, %rax	# _948, _938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	%rdx, %rdi	# poly_ctx_accumulator_I_lsm.117, _2806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r9, %rax	#, _938, _938
	movq	%r9, %rdx	# _948, _938
	shrq	$50, %rdx	#, _938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rsi	# _938, _937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rdi	# _938, _937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r14	# _937, _927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm10, %rdx	# poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r8	# tmp3261, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r15	# _937, _927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm10, %rax	# poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %r14	#, _927, _927
	shrq	$50, %r15	#, _927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r14	# poly_ctx_accumulator_I_lsm.118, _926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r15	# poly_ctx_accumulator_I_lsm.118, _926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %r12	# _926, _916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm4, %rdx	# poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %rsi	# tmp3261, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %r13	# _926, _916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm4, %rax	# poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %r12	#, _916, _916
	shrq	$50, %r13	#, _916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# poly_ctx_accumulator_I_lsm.119, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %r13	# poly_ctx_accumulator_I_lsm.119, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rax, %r14	# tmp3261, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _915, _905
	shrdq	$50, %r13, %rax	#, _905, _905
	movq	%r13, %rdx	# _915, _905
	shrq	$50, %rdx	#, _905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %rcx	# _905, poly_ctx_accumulator_I_lsm.120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rax	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdx, %rbx	# _905, poly_ctx_accumulator_I_lsm.120
	vmovq	%rcx, %xmm8	# poly_ctx_accumulator_I_lsm.120, _904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	andq	%rax, %r12	# tmp3261, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rbx, %xmm8, %xmm8	#, poly_ctx_accumulator_I_lsm.120, _904, _904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r13	#, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovq	%xmm14, %rcx	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _904, _894
	vmovq	%xmm8, %rax	# _904, _894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpextrq	$1, %xmm14, %rbx	# poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rax	#, _894, _894
	shrq	$50, %rdx	#, _894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r12, %xmm5	# _915, _901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# poly_ctx_accumulator_I_lsm.121, _894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
	vpinsrq	$1, %r13, %xmm5, %xmm5	#, _915, _901, _901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# poly_ctx_accumulator_I_lsm.121, _894
	movq	%rax, 208(%rsp)	# _894, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm8, %rax	# _904, _904
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, 216(%rsp)	# _894, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	112(%rsp), %rcx	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# _904, _904
	andq	%rbx, %rdx	#, _904
	vmovq	%rax, %xmm8	# _904, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	120(%rsp), %rbx	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _904, _890, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp3887
	mulx	%r10, %rax, %rdx	# _945, p0, p0
	vmovq	%rax, %xmm18	# p0, p0
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%rcx, %rdx	# r1, tmp3889
	mulx	%r10, %rax, %rdx	# _945, _2817, _2817
	vmovq	%rax, %xmm6	# _2817, _2817
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2817, _2817, _2817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp3891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm6, %rax	# _2817, _2817
	mulx	%r8, %r12, %r13	# _934, _2819, _2819
	vpextrq	$1, %xmm6, %rdx	# _2817, _2817
	addq	%r12, %rax	# _2819, _2817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	160(%rsp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	adcq	%r13, %rdx	# _2819, _2817
	vmovq	%rax, %xmm6	# _2817, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	168(%rsp), %r13	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2817, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r10, %r10, %r11	# _945, _2821, _2821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%rcx, %rdx	# r1, tmp3896
	mulx	%r8, %rax, %rdx	# _934, _2822, _2822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	addq	%rax, %r10	# _2822, _2823
	adcq	%rdx, %r11	# _2822, _2823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	%r12, %rdx	# r0, tmp3899
	mulx	%rsi, %rax, %rdx	# _923, _2825, _2825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	addq	%r10, %rax	# _2823, _2825
	adcq	%r11, %rdx	# _2823, _2825
	vmovq	%rax, %xmm12	# _2825, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	208(%rsp), %rax	# %sfp, _893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _2825, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r8, %r8, %r9	# _934, _2827, _2827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%rcx, %rdx	# r1, tmp3902
	mulx	%rsi, %r10, %r11	# _923, _2828, _2828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	%r12, %rdx	# r0, tmp3903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r10, %r8	# _2828, _2829
	adcq	%r11, %r9	# _2828, _2829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r14, %r10, %r11	# _912, _2831, _2831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rsi, %rsi, %rdi	# _923, _2833, _2833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%rcx, %rdx	# r1, tmp3905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	addq	%r8, %r10	# _2829, p3
	adcq	%r9, %r11	# _2829, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%r14, %r8, %r9	# _912, _2834, _2834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r12, %rdx	# r0, tmp3906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r8, %rsi	# _2834, _2835
	adcq	%r9, %rdi	# _2834, _2835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm5, %r9	# _901, tmp4510
	mulx	%r9, %r8, %r9	# tmp4510, _2837, _2837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%r14, %r14, %r15	# _912, _2839, _2839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%rcx, %rdx	# r1, tmp3909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r8, %rsi	# _2837, _2835
	adcq	%r9, %rdi	# _2837, _2835
	vmovq	%rsi, %xmm22	# _2835, p4
	vpinsrq	$1, %rdi, %xmm22, %xmm22	#, _2835, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %rdi	# _901, tmp4509
	mulx	%rdi, %rsi, %rdi	# tmp4509, _2840, _2840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm8, %rdx	# _890, tmp3910
	mulx	%r12, %r8, %r9	# r0, _2843, _2843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r14, %rsi	# _2839, _2841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r12, %r14	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%r15, %rdi	# _2839, _2841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r8, %rsi	# _2843, _2841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r13, %r15	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	adcq	%r9, %rdi	# _2843, _2841
	vmovq	%rsi, %xmm14	# _2841, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r15, %r8	# r0, tmp2722
	movq	216(%rsp), %r15	# %sfp, _893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vpinsrq	$1, %rdi, %xmm14, %xmm14	#, _2841, p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm5, %rdi	# _901, tmp4508
	mulx	%rdi, %r12, %r13	# tmp4508, _2845, _2845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%xmm8, %rdx	# _890, tmp3913
	mulx	%rcx, %rsi, %rdi	# r1, _2846, _2846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r14, %rdx	# r0, tmp3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rsi, %r12	# _2846, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	216(%rsp), %rsi	# %sfp, tmp2723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rdi, %r13	# _2846, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rax, %r8	# _893, tmp2722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rax	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%r14, %rsi	# r0, tmp2723
	movq	208(%rsp), %r14	# %sfp, _893
	addq	%rsi, %r8	# tmp2723, tmp2724
	mulx	%r14, %rsi, %rdi	# _893, _2849, _2849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm8, %rdx	# _890, tmp3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rdi, %r8	# _2849, tmp2726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rsi, %r12	# _2849, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %rsi	# r1, tmp2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r8, %r13	# _2849, _2847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%r15, %rsi	# _893, tmp2729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%r12, %xmm0	# _2847, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rbx, %r8	# r1, tmp2728
	imulq	%r14, %r8	# _893, tmp2728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, _2847, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	mulx	%rax, %r12, %r13	# r2, _2851, _2851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%rcx, %rdx	# r1, tmp3922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm12, %rcx	# p2, p2
	vpextrq	$1, %xmm12, %rbx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rsi, %r8	# tmp2729, tmp2730
	mulx	%r14, %rsi, %rdi	# _893, _2852, _2852
	addq	%rdi, %r8	# _2852, tmp2732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%r12, %rsi	# _2851, p7_2853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r8, %rdi	# tmp2732, _2852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%rsi, %r8	# p7_2853, tmp2735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	adcq	%r13, %rdi	# _2851, p7_2853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	salq	$3, %r8	#, tmp2735
	movq	%rdi, %r9	# p7_2853,
	shldq	$3, %rsi, %r9	#, tmp2735,
	subq	%rsi, %r8	# p7_2853, tmp2736
	sbbq	%rdi, %r9	# p7_2853,
	shldq	$4, %r8, %r9	#, tmp2737,
	salq	$4, %r8	#, tmp2737
	addq	%r8, %rsi	# tmp2737, _2855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vmovq	%xmm18, %r8	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%r9, %rdi	#, _2855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	addq	%rsi, %r8	# _2855, p0
	vpextrq	$1, %xmm18, %r9	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	%rax, %rsi	# r2, tmp2740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%rdi, %r9	# _2855, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	mulq	%r14	# _893
	imulq	%r15, %rsi	# _893, tmp2740
	addq	%rdx, %rsi	# _34, tmp2743
	movq	%rsi, %rdx	# tmp2743, _34
	movq	%rax, %rsi	# _34, tmp2745
	movq	%rdx, %rdi	# _34,
	salq	$3, %rsi	#, tmp2745
	shldq	$3, %rax, %rdi	#, tmp2745,
	subq	%rax, %rsi	# _34, tmp2746
	sbbq	%rdx, %rdi	# _34,
	shldq	$4, %rsi, %rdi	#, tmp2747,
	salq	$4, %rsi	#, tmp2747
	addq	%rax, %rsi	# _34, _2857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	vmovq	%xmm6, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# _34, _2857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rax, %rsi	# p1, p1
	vpextrq	$1, %xmm6, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r8, %rax	# p0, _2859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r9, %rdx	# p0, _2859
	shrdq	$50, %r9, %rax	#, _2859, _2859
	shrq	$50, %rdx	#, _2859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rsi, %rax	# p1, p1
	adcq	%rdi, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	movq	%rax, %rsi	# p1, _2862
	shrdq	$50, %rdx, %rsi	#, _2862, _2862
	movq	%rdx, %rdi	# p1, _2862
	shrq	$50, %rdi	#, _2862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rsi, %rcx	# _2862, p2
	adcq	%rdi, %rbx	# _2862, p2
	vmovq	%rcx, %xmm20	# p2, p2
	vpinsrq	$1, %rbx, %xmm20, %xmm20	#, p2, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %rdi	# p2, _2865
	vmovq	%xmm20, %rsi	# p2, _2865
	shrdq	$50, %rdi, %rsi	#, _2865, _2865
	shrq	$50, %rdi	#, _2865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%r10, %rsi	# p3, _2865
	adcq	%r11, %rdi	# p3, _2865
	vmovq	%rsi, %xmm18	# _2865, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm22, %rsi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpinsrq	$1, %rdi, %xmm18, %xmm18	#, _2865, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm22, %rdi	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %r15	# p3, _2868
	vmovq	%xmm18, %r14	# p3, _2868
	shrdq	$50, %r15, %r14	#, _2868, _2868
	shrq	$50, %r15	#, _2868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rsi, %r14	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vmovq	%xmm14, %rsi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	adcq	%rdi, %r15	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r14, %r12	# p4, _2871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	vpextrq	$1, %xmm14, %rdi	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%r15, %r13	# p4, _2871
	shrdq	$50, %r15, %r12	#, _2871, _2871
	shrq	$50, %r13	#, _2871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%rsi, %r12	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm0, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	adcq	%rdi, %r13	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r12, %r10	# p5, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm0, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%r13, %r11	# p5, _2874
	shrdq	$50, %r13, %r10	#, _2874, _2874
	shrq	$50, %r11	#, _2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%rsi, %r10	# p6, p6
	adcq	%rdi, %r11	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r10, %rsi	# p6, _2877
	movq	%r11, %rdi	# p6, _2877
	shrdq	$50, %r11, %rsi	#, _2877, _2877
	shrq	$50, %rdi	#, _2877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%rsi, %rcx	# _2877, _2877
	movq	%rdi, %rbx	# _2877, _2877
	shldq	$3, %rsi, %rdi	#, tmp2757,
	salq	$3, %rsi	#, tmp2757
	subq	%rcx, %rsi	# _2877, tmp2758
	sbbq	%rbx, %rdi	# _2877,
	shldq	$4, %rsi, %rdi	#, tmp2759,
	salq	$4, %rsi	#, tmp2759
	addq	%rcx, %rsi	# _2877, _2878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%rbx, %rdi	# _2877, _2878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	andq	%rcx, %r8	# tmp3261, _2861
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%rbx, %r9	#, _2861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r8, %rsi	# _2861, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm2, %r8	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %rdi	# _2861, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %rcx	# _2879, _1015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm2, %r9	# tmp3261,
	andq	%r8, %rax	# tmp3261, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdi, %rcx	#, _1015, _1015
	movq	%rdi, %rbx	# _2879, _1015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r9, %rdx	#, _2864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _1015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rcx, %rax	# _1015, _1014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm2, %rcx	# tmp3261, tmp3261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rbx, %rdx	# _1015, _1014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# tmp3261,
	andq	%r8, %rsi	# tmp3261, _2879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r8	# _1014, _1004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rbx, %rdi	#, _2879
	vmovq	%rsi, %xmm0	# _2879, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm20, %rsi	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r9	# _1014, _1004
	shrdq	$50, %rdx, %r8	#, _1004, _1004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _2879, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%rcx, %rsi	# tmp3261, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r9	#, _1004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm20, %rdi	# p2, p2
	andq	%rbx, %rdi	#, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r8, %rsi	# _1004, _1003
	adcq	%r9, %rdi	# _1004, _1003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %rax	# tmp3261, _1014
	andq	%rbx, %rdx	#, _1014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r8	# _1003, _993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm6	# _1014, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm18, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r9	# _1003, _993
	shrdq	$50, %rdi, %r8	#, _993, _993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _1014, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%rcx, %rax	# tmp3261, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r9	#, _993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm18, %rdx	# p3, p3
	andq	%rbx, %rdx	#, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r8, %rax	# _993, _992
	adcq	%r9, %rdx	# _993, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %rsi	# tmp3261, _1003
	andq	%rbx, %rdi	#, _1003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%rcx, %r14	# tmp3261, _2873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rsi, %xmm12	# _1003, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rsi	# _992, _982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%rbx, %r15	#, _2873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rsi	#, _982, _982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _1003, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rdi	# _992, _982
	shrq	$50, %rdi	#, _982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %r14	# _982, _981
	adcq	%rdi, %r15	# _982, _981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdi	# tmp3261,
	andq	%rcx, %rax	# tmp3261, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rcx, %r12	# tmp3261, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rdx	#, _992
	vmovq	%rax, %xmm10	# _992, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %rax	# _981, _971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rdi, %r13	#, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r15, %rax	#, _971, _971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _992, poly_ctx_accumulator_I_lsm.118, poly_ctx_accumulator_I_lsm.118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %rdx	# _981, _971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovdqa	%xmm10, 528(%rsp)	# poly_ctx_accumulator_I_lsm.118, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rax, %r12	# _971, _970
	adcq	%rdx, %r13	# _971, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rax	# _970, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rcx, %r10	# tmp3261, _2880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r15	#, _981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %rax	#, _960, _960
	movq	%r13, %rdx	# _970, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r14	# tmp3261, _981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rdx	#, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%rdi, %r11	#, _2880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm4	# _981, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rax	# _2880, _960
	adcq	%r11, %rdx	# _2880, _960
	vmovq	%rax, %xmm14	# _960, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rcx, %r12	# tmp3261, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _960, poly_ctx_accumulator_I_lsm.121, poly_ctx_accumulator_I_lsm.121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# tmp3261,
	vmovq	%r12, %xmm8	# _970, poly_ctx_accumulator_I_lsm.120
	andq	%rdx, %r13	#, _970
	vpinsrq	$1, %r15, %xmm4, %xmm4	#, _981, poly_ctx_accumulator_I_lsm.119, poly_ctx_accumulator_I_lsm.119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	vmovdqa	%xmm14, 576(%rsp)	# poly_ctx_accumulator_I_lsm.121, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r13, %xmm8, %xmm8	#, _970, poly_ctx_accumulator_I_lsm.120, poly_ctx_accumulator_I_lsm.120
	vmovdqa	%xmm4, 544(%rsp)	# poly_ctx_accumulator_I_lsm.119, poly_ctx.accumulator[4]
	vmovdqa	%xmm8, 560(%rsp)	# poly_ctx_accumulator_I_lsm.120, poly_ctx.accumulator[5]
	jmp	.L20	#
.L27:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	movq	184(%rsp), %rsi	# %sfp, chunk_size
	movq	16(%rbp), %r8	# out, out
	xorl	%eax, %eax	# i
	leaq	384(%rsp), %rdx	#, ivtmp.178
	movq	136(%rsp), %rdi	# %sfp, plaintext
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movzbl	(%rdx), %ecx	# MEM[(unsigned char *)_5811], MEM[(unsigned char *)_5811]
	xorb	(%rdi,%rax), %cl	# MEM[(const uint8_t *)plaintext_3010 + i_5586 * 1], _5580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	addq	$1, %rdx	#, ivtmp.178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:168:             out[i] = plaintext[i] ^ keystream[i];
	movb	%cl, (%r8,%rax)	# _5580, MEM[(uint8_t *)out_3013 + i_5586 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	addq	$1, %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:167:         for (size_t i = 0; i < chunk_size; i++) {
	cmpq	%rax, %rsi	# i, chunk_size
	jne	.L16	#,
	jmp	.L17	#
.L73:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:180:             memcpy(pad_block, out, chunk_remaining);
	movl	%esi, %edi	# chunk_remaining, tmp2667
	movq	%rax, %r9	# out, out
	xorl	%eax, %eax	# tmp2666
	andl	$-8, %edi	#, tmp2667
.L22:
	movl	%eax, %ecx	# tmp2666, tmp2668
	addl	$8, %eax	#,
	movq	(%r9,%rcx), %r8	# MEM <char[1:(sizetype) chunk_remaining_56]> [(void *)out_74], tmp2669
	movq	%r8, 240(%rsp,%rcx)	# tmp2669, MEM <char[1:(sizetype) chunk_remaining_56]> [(void *)&pad_block]
	cmpl	%edi, %eax	# tmp2667, tmp2666
	jb	.L22	#,
	leaq	240(%rsp,%rax), %r9	#, tmp2664
	addq	16(%rbp), %rax	# out, out
	jmp	.L21	#
.L71:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:148:         memcpy(pad_block, aad_ptr, remaining_aad);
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	vmovdqa	.LC2(%rip), %xmm7	#, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	176(%rsp), %r15	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	movq	%rax, %rsi	# pad_block, m0_778
	movq	%rdx, %rdi	# pad_block, m0_778
	vmovq	%xmm7, %rcx	# tmp2410, tmp2410
	vpextrq	$1, %xmm7, %rbx	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vmovq	%xmm7, %r9	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rcx, %rsi	# tmp2410, m0_778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	vmovq	%xmm0, %rcx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:54:     unsigned __int128 m0 = n & MASK50;
	andq	%rbx, %rdi	#, m0_778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	addq	%rcx, %rsi	# poly_ctx_accumulator_I_lsm.115, _784
	vpextrq	$1, %xmm0, %rbx	# poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	movq	%rax, %rcx	# pad_block, _779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	movq	%rdx, %rax	# m2_781, m2_781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:60:     poly_ctx->accumulator[0] += m0;
	adcq	%rbx, %rdi	# poly_ctx_accumulator_I_lsm.115, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrdq	$50, %rdx, %rcx	#, _779, _779
	movq	%rdx, %rbx	# pad_block, _779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	shrq	$50, %rbx	#, _779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r9, %rcx	# tmp2410, m1_780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	vmovq	%xmm6, %r9	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r11	# _784, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:55:     unsigned __int128 m1 = (n >> 50) & MASK50;
	andq	%r10, %rbx	#, m1_780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:61:     poly_ctx->accumulator[1] += m1;
	addq	%r9, %rcx	# poly_ctx_accumulator_I_lsm.116, _786
	vpextrq	$1, %xmm6, %r10	# poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
	adcq	%r10, %rbx	# poly_ctx_accumulator_I_lsm.116, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _784, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm7, %r9	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5348
	shrdq	$50, %rdi, %r10	#, _5348, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rcx	# _5348, _5347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rbx	# _5348, _5347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rsi	# tmp2410, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	shrq	$36, %rax	#, m2_781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r10, %rdi	#, _784
	vmovq	%rsi, %xmm3	# _784, _5343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:56:     unsigned __int128 m2 = (n >> 100);
	xorl	%edx, %edx	# m2_781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	vmovq	%xmm12, %rsi	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	addq	$268435456, %rax	#, _5584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm3, %xmm3	#, _784, _5343, _5343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	adcq	$0, %rdx	#, _5584
	addq	%rsi, %rax	# poly_ctx_accumulator_I_lsm.117, _788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rsi	# _5347, _5337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:62:     poly_ctx->accumulator[2] += m2;
	vpextrq	$1, %xmm12, %rdi	# poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
	adcq	%rdi, %rdx	# poly_ctx_accumulator_I_lsm.117, _788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rsi	#, _5337, _5337
	movq	%rbx, %rdi	# _5347, _5337
	shrq	$50, %rdi	#, _5337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rax	# _5337, _5336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rsi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rdx	# _5337, _5336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %r12	# _5336, _5322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
	andq	%r9, %rcx	# tmp2410, _5347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %r13	# _5336, _5322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rbx	#, _5347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %r12	#, _5322, _5322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rcx, %xmm0	# _5347, _5332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	528(%rsp), %r12	# poly_ctx.accumulator[3], _5321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _5347, _5332, _5332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	536(%rsp), %r13	# poly_ctx.accumulator[3], _5321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r13, %rdi	# _5321, _5311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rsi, %rdx	#, _5336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r12, %rsi	# _5321, _5311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rax	# tmp2410, _5336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %rsi	#, _5311, _5311
	shrq	$50, %rdi	#, _5311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%rax, %xmm1	# _5336, _5317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	544(%rsp), %rsi	# poly_ctx.accumulator[4], _5310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _5310, _793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	552(%rsp), %rdi	# poly_ctx.accumulator[4], _5310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r12	# tmp2410, _5306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdi, %r11	# _5310, _793
	shrdq	$50, %rdi, %r10	#, _793, _793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _5336, _5317, _5317
	vpextrq	$1, %xmm7, %rdx	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	560(%rsp), %r10	# poly_ctx.accumulator[5], _794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%xmm3, %rax	# _5343, tmp4758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	568(%rsp), %r11	# poly_ctx.accumulator[5], _794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r10, %rcx	# _794, _5539
	movq	%r11, %rbx	# _794, _5539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %rsi	# tmp2410, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r11, %rcx	#, _5539, _5539
	shrq	$50, %rbx	#, _5539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:65:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	576(%rsp), %rcx	# poly_ctx.accumulator[6], _5538
	adcq	584(%rsp), %rbx	# poly_ctx.accumulator[6], _5538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdx, %r11	#, _794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp3593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r9, %r10	# tmp2410, _794
	vmovq	%r10, %xmm5	# _794, _5534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	112(%rsp), %r10	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	mulx	%rax, %rax, %rdx	# tmp4758, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:66:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm5, %xmm5	#, _794, _5534, _5534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	120(%rsp), %r11	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vmovq	%rax, %xmm2	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm3, %rax	# _5343, tmp4757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:69:     unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, p0, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rax, %rax, %rdx	# tmp4757, _803, _803
	vmovq	%rax, %xmm6	# _803, _803
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _803, _803, _803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm0, %rdx	# _5332, tmp3597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	%r10, %r8, %r9	# r1, _804, _804
	vmovq	%xmm6, %rax	# _803, _803
	vpextrq	$1, %xmm6, %rdx	# _803, _803
	addq	%r8, %rax	# _804, _803
	adcq	%r9, %rdx	# _804, _803
	vmovq	%rax, %xmm6	# _803, _120
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _803, _120, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	vmovq	%xmm1, %rdx	# _5317, tmp4549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:71:     unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
	mulx	160(%rsp), %r8, %r9	# %sfp, _807, _807
	vmovq	%xmm6, %rax	# _120, _120
	vpextrq	$1, %xmm6, %rdx	# _120, _120
	addq	%r8, %rax	# _807, _120
	adcq	%r9, %rdx	# _807, _120
	vmovq	%rax, %xmm6	# _120, p2
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _120, p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm0, %rdx	# _5332, tmp3604
	mulx	%r15, %rax, %rdx	# r2, _809, _809
	vmovq	%rax, %xmm4	# _809, _809
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _809, _809, _809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm1, %rdx	# _5317, tmp4547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	mulx	%r10, %r8, %r9	# r1, _810, _810
	vmovq	%xmm4, %rax	# _809, _809
	vpextrq	$1, %xmm4, %rdx	# _809, _809
	addq	%r8, %rax	# _810, _809
	adcq	%r9, %rdx	# _810, _809
	vmovq	%rax, %xmm4	# _809, _16
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _809, _16, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp3610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vmovq	%xmm4, %rax	# _16, _16
	mulx	%r12, %r8, %r9	# _5306, _813, _813
	vpextrq	$1, %xmm4, %rdx	# _16, _16
	addq	%r8, %rax	# _813, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	160(%rsp), %r8	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	adcq	%r9, %rdx	# _813, _16
	vmovq	%rax, %xmm4	# _16, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vmovq	%xmm1, %rax	# _5317, tmp4546
	movq	%r15, %r9	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:72:     unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _16, p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r15, %rdx	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	mulx	%rax, %r14, %r15	# tmp4546, _815, _815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	%r10, %rdx	# r1, tmp3615
	mulx	%r12, %rax, %rdx	# _5306, _816, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%rax, %r14	# _816, _815
	adcq	%rdx, %r15	# _816, _815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	movq	160(%rsp), %rdx	# %sfp, tmp3618
	mulx	%rsi, %rax, %rdx	# _796, _819, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	addq	%r14, %rax	# _3022, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %r14	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	adcq	%r15, %rdx	# _3022, _819
	vmovq	%rax, %xmm8	# _819, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm5, %r15	# _5534, tmp4541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:73:     unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _819, p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r9, %rdx	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	168(%rsp), %r9	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	mulx	%r12, %r12, %r13	# _5306, _821, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r10, %rdx	# r1, tmp3621
	mulx	%rsi, %rax, %rdx	# _796, _822, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%r12, %rax	# _821, _822
	adcq	%r13, %rdx	# _821, _822
	vmovq	%rax, %xmm1	# _822, _3018
	vpinsrq	$1, %rdx, %xmm1, %xmm1	#, _822, _3018, _3018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	movq	%r8, %rdx	# r0, tmp3622
	mulx	%r15, %r12, %r13	# tmp4541, _825, _825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	vmovq	%xmm1, %rax	# _3018, _3018
	vpextrq	$1, %xmm1, %rdx	# _3018, _3018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r11, %r15	# r1, r1
	vmovq	%xmm5, %r11	# _5534, tmp4539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:74:     unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
	addq	%rax, %r12	# _3018, p5
	adcq	%rdx, %r13	# _3018, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rsi, %rsi, %rdi	# _796, _827, _827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %rdx	# r1, tmp3624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r8, %r10	# r0, r0
	movq	%r9, %r8	# r0, tmp2453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	mulx	%r11, %rax, %rdx	# tmp4539, _828, _828
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rax, %rsi	# _828, _3047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	movq	%r10, %rax	# r0, tmp2454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%rdx, %rdi	# _828, _3047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	imulq	%rcx, %r8	# _5538, tmp2453
	movq	160(%rsp), %rdx	# %sfp, tmp3627
	imulq	%rbx, %rax	# _5538, tmp2454
	leaq	(%r8,%rax), %r11	#, tmp2455
	mulx	%rcx, %rax, %rdx	# _5538, _831, _831
	addq	%rdx, %r11	# _831, tmp2457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	addq	%rax, %rsi	# _831, _3047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r14, %rax	# r1, tmp2460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	176(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vmovq	%rsi, %xmm12	# _3047, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r15, %rsi	# r1, tmp2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	adcq	%r11, %rdi	# _831, _3047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rbx, %rax	# _5538, tmp2460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:75:     unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _3047, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	vmovq	%xmm5, %rdi	# _5534, tmp4538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	imulq	%rcx, %rsi	# _5538, tmp2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	mulx	%rdi, %r10, %r11	# tmp4538, _833, _833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	movq	%r14, %rdx	# r1, tmp3632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vpextrq	$1, %xmm2, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vmovq	%xmm12, %r8	# p6, p6
	vpextrq	$1, %xmm12, %r9	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rax, %rsi	# tmp2460, tmp2461
	mulx	%rcx, %rax, %rdx	# _5538, _834, _834
	addq	%rdx, %rsi	# _834, tmp2463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:76:     unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
	addq	%rax, %r10	# _834, p7_835
	adcq	%rsi, %r11	# _834, p7_835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%r10, %rax	# p7_835, tmp2466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	vmovq	%xmm2, %rsi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%r11, %rdx	# p7_835,
	salq	$3, %rax	#, tmp2466
	shldq	$3, %r10, %rdx	#, tmp2466,
	subq	%r10, %rax	# p7_835, tmp2467
	sbbq	%r11, %rdx	# p7_835,
	shldq	$4, %rax, %rdx	#, tmp2468,
	salq	$4, %rax	#, tmp2468
	addq	%r10, %rax	# p7_835, _837
	adcq	%r11, %rdx	# p7_835, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	addq	%rax, %rsi	# _837, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm3, %rax	# _5343, tmp4756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	adcq	%rdx, %rdi	# _837, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	movq	%r14, %rdx	# r1, tmp3636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%rsi, %r10	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	%rax, %r14, %r15	# tmp4756, _799, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	vmovq	%xmm0, %rdx	# _5332, tmp3637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:79:     p0 += p7 * 113;
	movq	%rdi, %r11	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:70:     unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
	mulx	160(%rsp), %rax, %rdx	# %sfp, _801, _801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%rax, %r14	# _801, _129
	adcq	%rdx, %r15	# _801, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	movq	176(%rsp), %rdx	# %sfp, tmp2474
	imulq	%rbx, %rdx	# _5538, tmp2474
	movq	%rdx, %rsi	# tmp2474, tmp2474
	movq	176(%rsp), %rdx	# %sfp, r2
	mulx	%rcx, %rax, %rdx	# _5538, _43, _43
	addq	%rdx, %rsi	# _43, tmp2477
	movq	%rax, %rcx	# _43, tmp2479
	movq	%rsi, %rbx	# _43,
	salq	$3, %rcx	#, tmp2479
	movq	%rsi, %rdx	# tmp2477, _43
	shldq	$3, %rax, %rbx	#, tmp2479,
	subq	%rax, %rcx	# _43, tmp2480
	sbbq	%rsi, %rbx	# _43,
	shldq	$4, %rcx, %rbx	#, tmp2481,
	salq	$4, %rcx	#, tmp2481
	addq	%rcx, %rax	# tmp2481, _839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%r10, %rcx	# p0, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%rbx, %rdx	#, _839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	addq	%r14, %rax	# _129, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	movq	%rdi, %rbx	# p0, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:80:     p1 += p8 * 113;
	adcq	%r15, %rdx	# _129, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	shrdq	$50, %rdi, %rcx	#, _841, _841
	shrq	$50, %rbx	#, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	addq	%rax, %rcx	# p1, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm6, %rax	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	adcq	%rdx, %rbx	# p1, _841
	vmovq	%rcx, %xmm2	# _841, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _841, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vpextrq	$1, %xmm2, %r15	# p1, _844
	vmovq	%xmm2, %r14	# p1, _844
	shrdq	$50, %r15, %r14	#, _844, _844
	shrq	$50, %r15	#, _844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	addq	%rax, %r14	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm4, %rax	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	adcq	%rdx, %r15	# p2, p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r14, %rsi	# p2, _847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	movq	%r15, %rdi	# p2, _847
	shrdq	$50, %r15, %rsi	#, _847, _847
	shrq	$50, %rdi	#, _847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	addq	%rax, %rsi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vmovq	%xmm8, %rax	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	adcq	%rdx, %rdi	# p3, p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rsi, %rcx	# p3, _850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	movq	%rdi, %rbx	# p3, _850
	shrdq	$50, %rdi, %rcx	#, _850, _850
	shrq	$50, %rbx	#, _850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	addq	%rax, %rcx	# p4, p4
	adcq	%rdx, %rbx	# p4, p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	movq	%rcx, %rax	# p4, _853
	movq	%rbx, %rdx	# p4, _853
	shrdq	$50, %rbx, %rax	#, _853, _853
	shrq	$50, %rdx	#, _853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	addq	%r12, %rax	# p5, p5
	adcq	%r13, %rdx	# p5, p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	movq	%rax, %r12	# p5, _856
	shrdq	$50, %rdx, %r12	#, _856, _856
	movq	%rdx, %r13	# p5, _856
	shrq	$50, %r13	#, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	addq	%r12, %r8	# _856, p6
	adcq	%r13, %r9	# _856, p6
	vmovq	%r8, %xmm8	# p6, p6
	vpinsrq	$1, %r9, %xmm8, %xmm8	#, p6, p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	shrdq	$50, %r9, %r8	#, _859, _859
	shrq	$50, %r9	#, _859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	movq	%r8, %r12	# _859, tmp2491
	movq	%r9, %r13	# _859,
	shldq	$3, %r12, %r13	#, tmp2491,
	salq	$3, %r12	#, tmp2491
	subq	%r8, %r12	# _859, tmp2492
	sbbq	%r9, %r13	# _859,
	shldq	$4, %r12, %r13	#, tmp2493,
	salq	$4, %r12	#, tmp2493
	addq	%r8, %r12	# _859, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vmovq	%xmm7, %r8	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r9, %r13	# _859, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:82:     p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
	vpextrq	$1, %xmm7, %r9	# tmp2410,
	andq	%r8, %r10	# tmp2410, _843
	andq	%r9, %r11	#, _843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	addq	%r10, %r12	# _843, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	vmovq	%xmm2, %r10	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:89:     poly_ctx->accumulator[0] += (p6 >> 50) * 113;
	adcq	%r11, %r13	# _843, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r8, %r10	# tmp2410, p1
	vpextrq	$1, %xmm2, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r12, %r8	# _860, _861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %r13, %r12	#, _5400, _5400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:83:     p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
	andq	%r9, %r11	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%r13, %r9	# _860, _861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %r10	# _5400, _5399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%xmm7, %r12	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r13, %r11	# _5400, _5399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r12, %r8	# tmp2410, _861
	vpextrq	$1, %xmm7, %r13	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	andq	%r12, %r14	# tmp2410, _849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r13, %r9	#, _861
	vmovq	%r8, %xmm0	# _861, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r11, %r13	# _5399, _5389
	movq	%r10, %r12	# _5399, _5389
	shrdq	$50, %r13, %r12	#, _5389, _5389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#, _861, poly_ctx_accumulator_I_lsm.115, poly_ctx_accumulator_I_lsm.115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vmovq	%xmm7, %r8	# tmp2410, tmp2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r13	#, _5389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:84:     p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
	vpextrq	$1, %xmm7, %r9	# tmp2410,
	andq	%r9, %r15	#, _849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r12, %r14	# _5389, _5388
	adcq	%r13, %r15	# _5389, _5388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r10	# tmp2410, _5399
	andq	%r9, %r11	#, _5399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	andq	%r8, %rsi	# tmp2410, _852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r10, %xmm6	# _5399, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:85:     p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
	andq	%r10, %rdi	#, _852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r14, %r10	# _5388, _5374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _5399, poly_ctx_accumulator_I_lsm.116, poly_ctx_accumulator_I_lsm.116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%r15, %r11	# _5388, _5374
	shrdq	$50, %r15, %r10	#, _5374, _5374
	shrq	$50, %r11	#, _5374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rsi	# _5374, _5373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rdi	# _5374, _5373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r10, %r15	#, _5388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r10, %rbx	#, _855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rsi, %r10	# _5373, _5363
	shrdq	$50, %rdi, %r10	#, _5363, _5363
	movq	%rdi, %r11	# _5373, _5363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:86:     p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
	andq	%r8, %rcx	# tmp2410, _855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %r14	# tmp2410, _5388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %r11	#, _5363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%r10, %rcx	# _5363, _5362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %r10	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%r11, %rbx	# _5363, _5362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rsi	# tmp2410, tmp2513
	andq	%r10, %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%r8, %rax	# tmp2410, _858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rsi, 528(%rsp)	# tmp2513, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, %rsi	# _5362, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vmovq	%r14, %xmm12	# _5388, poly_ctx_accumulator_I_lsm.117
	movq	%rdi, 536(%rsp)	#, poly_ctx.accumulator[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rbx, %rsi	#, _867, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpinsrq	$1, %r15, %xmm12, %xmm12	#, _5388, poly_ctx_accumulator_I_lsm.117, poly_ctx_accumulator_I_lsm.117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:87:     p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
	andq	%rdi, %rdx	#, _858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rbx, %rdi	# _5362, _867
	shrq	$50, %rdi	#, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rax	# _867, _868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vmovq	%xmm8, %rsi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rdx	# _867, _868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rcx	# tmp2410, tmp2518
	vpextrq	$1, %xmm7, %rdi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r8, %rsi	# tmp2410, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%rdi, %rbx	#,
	movq	%rcx, 544(%rsp)	# tmp2518, poly_ctx.accumulator[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rax, %rcx	# _868, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	vpextrq	$1, %xmm8, %rdi	# p6, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _12, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rbx, 552(%rsp)	#, poly_ctx.accumulator[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rdx, %rbx	# _868, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:90:     poly_ctx->accumulator[6] = p6 & MASK50;
	andq	%r10, %rdi	#, p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	shrq	$50, %rbx	#, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	addq	%rsi, %rcx	# _862, tmp2522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	vpextrq	$1, %xmm7, %rsi	# tmp2410,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	adcq	%rdi, %rbx	# _862,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	andq	%r8, %rax	# tmp2410, tmp2524
	andq	%rsi, %rdx	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:93:         poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
	movq	%rcx, 576(%rsp)	# tmp2522, poly_ctx.accumulator[6]
	movq	%rbx, 584(%rsp)	#, poly_ctx.accumulator[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:94:         poly_ctx->accumulator[i] &= MASK50;
	movq	%rax, 560(%rsp)	# tmp2524, poly_ctx.accumulator[5]
	movq	%rdx, 568(%rsp)	#, poly_ctx.accumulator[5]
	jmp	.L7	#
.L74:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:148:         memcpy(pad_block, aad_ptr, remaining_aad);
	movl	%eax, %edx	# remaining_aad, tmp2396
	xorl	%eax, %eax	# tmp2395
	andl	$-8, %edx	#, tmp2396
.L9:
	movl	%eax, %esi	# tmp2395, tmp2397
	addl	$8, %eax	#,
	movq	(%r15,%rsi), %rdi	# MEM <char[1:(sizetype) remaining_aad_3019]> [(void *)aad_ptr_3017], tmp2398
	movq	%rdi, 224(%rsp,%rsi)	# tmp2398, MEM <char[1:(sizetype) remaining_aad_3019]> [(void *)&pad_block]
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/3_Precompute.c:141:     while (remaining_aad >= 16) {
	vpxor	%xmm12, %xmm12, %xmm12	# poly_ctx_accumulator_I_lsm.117
	vpxor	%xmm6, %xmm6, %xmm6	# poly_ctx_accumulator_I_lsm.116
	vpxor	%xmm0, %xmm0, %xmm0	# poly_ctx_accumulator_I_lsm.115
	jmp	.L5	#
.L72:
	movl	$1, %r10d	#, _2899
	jmp	.L29	#
	.cfi_endproc
.LFE26:
	.size	chacha20_poly350_aead_precompute, .-chacha20_poly350_aead_precompute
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
