	.file	"6_Intrinsics.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.type	POLY350, @function
POLY350:
.LFB7304:
	.cfi_startproc
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r11	# r0, r0
	vmovq	%rdx, %xmm1	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovdqa	.LC0(%rip), %xmm3	#, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:138: static inline void POLY350(unsigned __int128* acc, const unsigned __int128 r0, const unsigned __int128 r1, const unsigned __int128 r2, const uint8_t *p) {
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm3, %rax	# tmp265, tmp265
	vpextrq	$1, %xmm3, %rdx	# tmp265,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	40(%rdi), %r13	# MEM[(__int128 unsigned *)acc_63(D) + 32B], _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:138: static inline void POLY350(unsigned __int128* acc, const unsigned __int128 r0, const unsigned __int128 r1, const unsigned __int128 r2, const uint8_t *p) {
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	32(%rdi), %r12	# MEM[(__int128 unsigned *)acc_63(D) + 32B], _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:138: static inline void POLY350(unsigned __int128* acc, const unsigned __int128 r0, const unsigned __int128 r1, const unsigned __int128 r2, const uint8_t *p) {
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rcx, %rbp	# r1, r1
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	8(%r9), %r15	# MEM <unsigned long> [(char * {ref-all})p_59(D) + 8B], _n
	movq	(%r9), %r14	# MEM <unsigned long> [(char * {ref-all})p_59(D)], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:138: static inline void POLY350(unsigned __int128* acc, const unsigned __int128 r0, const unsigned __int128 r1, const unsigned __int128 r2, const uint8_t *p) {
	movq	56(%rsp), %rcx	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%r15, %rsi	# _n, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%r15, %r10	# _n, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%r14, %rbx	# _n, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%r14, %r9	# _n, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%rdx, %rsi	#, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%r15, %r14	# _10, _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%rax, %rbx	# tmp265, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	(%rdi), %rbx	# *acc_63(D), a0
	adcq	8(%rdi), %rsi	# *acc_63(D), a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %r15, %r9	#, _7, _7
	shrq	$50, %r10	#, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rax, %r9	# tmp265, _8
	andq	%rdx, %r10	#, _8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	addq	16(%rdi), %r9	# MEM[(__int128 unsigned *)acc_63(D) + 16B], a1
	adcq	24(%rdi), %r10	# MEM[(__int128 unsigned *)acc_63(D) + 16B], a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	$268435456, %r12	#, _131
	adcq	$0, %r13	#, _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %r14	#, _10
	xorl	%r15d, %r15d	# _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	%r14, %r12	# _10, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rbx, %r14	# a0, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%r15, %r13	# _10, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %r15	# a0, _12
	shrdq	$50, %r15, %r14	#, _12, _12
	shrq	$50, %r15	#, _12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r9, %r14	# a1, a1
	adcq	%r10, %r15	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r14, %r9	# a1, _13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rax, %rbx	# tmp265, a0
	andq	%rdx, %rsi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r15, %r10	# a1, _13
	shrdq	$50, %r15, %r9	#, _13, _13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%rbx, %xmm4	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	shrq	$50, %r10	#, _13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r12, %r9	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rsi, %xmm4, %xmm4	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%r13, %r10	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r9, %r12	# a2, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rax, %r14	# tmp265, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r10, %r13	# a2, _14
	shrdq	$50, %r10, %r12	#, _14, _14
	shrq	$50, %r13	#, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	addq	48(%rdi), %r12	# MEM[(__int128 unsigned *)acc_63(D) + 48B], a3
	adcq	56(%rdi), %r13	# MEM[(__int128 unsigned *)acc_63(D) + 48B], a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rax, %r9	# tmp265, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r12, %rbx	# a3, _15
	movq	%r13, %rsi	# a3, _15
	shrdq	$50, %r13, %rbx	#, _15, _15
	shrq	$50, %rsi	#, _15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	addq	64(%rdi), %rbx	# MEM[(__int128 unsigned *)acc_63(D) + 64B], a4
	adcq	72(%rdi), %rsi	# MEM[(__int128 unsigned *)acc_63(D) + 64B], a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rax, %r12	# tmp265, a3
	andq	%rdx, %r13	#, a3
	vmovq	%r12, %xmm0	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rbx, %r12	# a4, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rsi, %r13	# a4, _16
	shrdq	$50, %rsi, %r12	#, _16, _16
	shrq	$50, %r13	#, _16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	addq	80(%rdi), %r12	# MEM[(__int128 unsigned *)acc_63(D) + 80B], a5
	adcq	88(%rdi), %r13	# MEM[(__int128 unsigned *)acc_63(D) + 80B], a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rax, %rbx	# tmp265, a4
	andq	%rdx, %rsi	#, a4
	vmovq	%rbx, %xmm10	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r12, %rbx	# a5, _17
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rsi, %xmm10, %xmm10	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r13, %rsi	# a5, _17
	shrdq	$50, %r13, %rbx	#, _17, _17
	shrq	$50, %rsi	#, _17
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	addq	96(%rdi), %rbx	# MEM[(__int128 unsigned *)acc_63(D) + 96B], _17
	adcq	104(%rdi), %rsi	# MEM[(__int128 unsigned *)acc_63(D) + 96B], _17
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rdx, %r13	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm4, %rdx	# a0, tmp399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rax, %r12	# tmp265, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rbx, -24(%rsp)	# _17, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	mulx	%r11, %rax, %rdx	# r0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rsi, -16(%rsp)	# _17, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%r12, %xmm5	# a5, a5
	vpinsrq	$1, %r13, %xmm5, %xmm5	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r11, %r13	# r0, tmp307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%rax, %xmm8	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm4, %rdx	# a0, tmp401
	mulx	%rbp, %rax, %rdx	# r1, _18, _18
	vmovq	%rax, %xmm6	# _18, _18
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _18, _18, _18
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	%r14, %rdx	# a1, tmp403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r11, %rbx, %rsi	# r0, _19, _19
	vmovq	%xmm6, %rax	# _18, _18
	vpextrq	$1, %xmm6, %rdx	# _18, _18
	addq	%rbx, %rax	# _19, _18
	adcq	%rsi, %rdx	# _19, _18
	vmovq	%rax, %xmm6	# _18, _p1
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _18, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm4, %rdx	# a0, tmp407
	mulx	%rcx, %rax, %rdx	# r2, _20, _20
	vmovq	%rax, %xmm4	# _20, _20
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _20, _20, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r14, %rdx	# a1, tmp409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%rbp, %rbx, %rsi	# r1, _21, _21
	vmovq	%xmm4, %rax	# _20, _20
	vpextrq	$1, %xmm4, %rdx	# _20, _20
	addq	%rbx, %rax	# _21, _20
	adcq	%rsi, %rdx	# _21, _20
	vmovq	%rax, %xmm4	# _20, _22
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _20, _22, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r9, %rdx	# a2, tmp413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%r11, %rbx, %rsi	# r0, _23, _23
	vmovq	%xmm4, %rax	# _22, _22
	vpextrq	$1, %xmm4, %rdx	# _22, _22
	addq	%rbx, %rax	# _23, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	-24(%rsp), %rbx	# %sfp, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	adcq	%rsi, %rdx	# _23, _22
	vmovq	%rax, %xmm4	# _22, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	-16(%rsp), %rsi	# %sfp, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _22, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r14, %rdx	# a1, tmp416
	mulx	%rcx, %r14, %r15	# r2, _24, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r9, %rdx	# a2, tmp418
	mulx	%rbp, %rax, %rdx	# r1, _25, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %r14	# _25, _26
	adcq	%rdx, %r15	# _25, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp421
	mulx	%r11, %rax, %rdx	# r0, _27, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %r14	# _27, _p3
	adcq	%rdx, %r15	# _27, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r9, %rdx	# a2, tmp424
	mulx	%rcx, %rax, %rdx	# r2, _28, _28
	vmovq	%rax, %xmm2	# _28, _28
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _28, _28, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp425
	mulx	%rbp, %r9, %r10	# r1, _29, _29
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm2, %rax	# _28, _28
	vpextrq	$1, %xmm2, %rdx	# _28, _28
	addq	%r9, %rax	# _29, _28
	adcq	%r10, %rdx	# _29, _28
	vmovq	%rax, %xmm2	# _28, _30
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _28, _30, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm10, %rdx	# a4, tmp427
	mulx	%r11, %r9, %r10	# r0, _31, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm2, %rax	# _30, _30
	vpextrq	$1, %xmm2, %rdx	# _30, _30
	addq	%r9, %rax	# _31, _30
	adcq	%r10, %rdx	# _31, _30
	vmovq	%rax, %xmm2	# _30, _p4
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _30, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp430
	mulx	%rcx, %rax, %rdx	# r2, _32, _32
	vmovq	%rax, %xmm0	# _32, _32
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _32, _32, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm10, %rdx	# a4, tmp431
	mulx	%rbp, %r9, %r10	# r1, _33, _33
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rax	# _32, _32
	vpextrq	$1, %xmm0, %rdx	# _32, _32
	addq	%r9, %rax	# _33, _32
	adcq	%r10, %rdx	# _33, _32
	vmovq	%rax, %xmm0	# _32, _34
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _32, _34, _34
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %rdx	# a5, tmp433
	mulx	%r11, %r9, %r10	# r0, _35, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rax	# _34, _34
	vpextrq	$1, %xmm0, %rdx	# _34, _34
	addq	%r9, %rax	# _35, _34
	adcq	%r10, %rdx	# _35, _34
	vmovq	%rax, %xmm0	# _34, _p5
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _34, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm10, %rdx	# a4, tmp436
	mulx	%rcx, %rax, %rdx	# r2, _36, _36
	vmovq	%rax, %xmm10	# _36, _36
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _36, _36, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm5, %rdx	# a5, tmp437
	mulx	%rbp, %r9, %r10	# r1, _37, _37
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm10, %rax	# _36, _36
	vpextrq	$1, %xmm10, %rdx	# _36, _36
	addq	%r9, %rax	# _37, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm1, %r9	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	adcq	%r10, %rdx	# _37, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	imulq	%rbx, %r9	# a6, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%rax, %xmm10	# _36, _38
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _36, _38, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	imulq	%rsi, %r13	# a6, tmp307
	movq	%rbx, %rdx	# a6, tmp441
	mulx	%r11, %r10, %r11	# r0, _39, _39
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm10, %rax	# _38, _38
	vpextrq	$1, %xmm10, %rdx	# _38, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r9, %r13	# tmp308, tmp309
	addq	%r11, %r13	# _39, tmp311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %r10	# _38, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r13, %r11	# tmp311, _39
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%rbp, %r13	# r1, tmp313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	adcq	%rdx, %r11	# _38, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	imulq	%rbx, %r8	# a6, tmp314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm5, %rdx	# a5, tmp444
	mulx	%rcx, %rax, %rdx	# r2, _40, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	imulq	%rsi, %r13	# a6, tmp313
	addq	%r8, %r13	# tmp314, tmp315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%rax, %xmm10	# _40, _40
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _40, _40, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%rbx, %rdx	# a6, tmp446
	mulx	%rbp, %r8, %r9	# r1, _41, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm10, %rax	# _40, _40
	vpextrq	$1, %xmm10, %rdx	# _40, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%r9, %r13	# _41, tmp317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%rax, %r8	# _40, _p7_93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm8, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r13, %r9	# tmp317, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%r8, %r12	# _p7_93, tmp320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	adcq	%rdx, %r9	# _40, _p7_93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	salq	$3, %r12	#, tmp320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vpextrq	$1, %xmm8, %rdx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%r9, %r13	# _p7_93,
	shldq	$3, %r8, %r13	#, tmp320,
	subq	%r8, %r12	# _p7_93, tmp321
	sbbq	%r9, %r13	# _p7_93,
	shldq	$4, %r12, %r13	#, tmp322,
	salq	$4, %r12	#, tmp322
	addq	%r8, %r12	# _p7_93, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	64(%rsp), %r8	# r2, tmp325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%r9, %r13	# _p7_93, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%rax, %r12	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm6, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%rdx, %r13	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	imulq	%rbx, %r8	# a6, tmp325
	movq	%rbx, %rdx	# a6, tmp452
	imulq	%rcx, %rsi	# r2, tmp324
	mulx	%rcx, %rcx, %rbx	# r2, _11, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm6, %rdx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%r8, %rsi	# tmp325, tmp326
	addq	%rbx, %rsi	# _11, tmp328
	movq	%rcx, %r8	# _11, tmp330
	movq	%rsi, %r9	# _11,
	salq	$3, %r8	#, tmp330
	movq	%rsi, %rbx	# tmp328, _11
	shldq	$3, %rcx, %r9	#, tmp330,
	subq	%rcx, %r8	# _11, tmp331
	sbbq	%rsi, %r9	# _11,
	shldq	$4, %r8, %r9	#, tmp332,
	salq	$4, %r8	#, tmp332
	addq	%r8, %rcx	# tmp332, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r12, %r8	# _p0, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%r9, %rbx	#, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%rax, %rcx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r13, %r9	# _p0, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%rdx, %rbx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrdq	$50, %r13, %r8	#, _44, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpextrq	$1, %xmm3, %rdx	# tmp265,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrq	$50, %r9	#, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rcx, %r8	# _p1, _p1
	adcq	%rbx, %r9	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r8, %rcx	# _p1, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rax, %r12	# tmp265, _p0
	andq	%rdx, %r13	#, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm4, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r9, %rbx	# _p1, _45
	shrdq	$50, %r9, %rcx	#, _45, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrq	$50, %rbx	#, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %rcx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %rbx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rax, %r8	# tmp265, _p1
	vpextrq	$1, %xmm3, %rdx	# tmp265,
	andq	%rdx, %r9	#, _p1
	vmovq	%r8, %xmm4	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rcx, %r8	# _p2, _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r9, %xmm4, %xmm4	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %rbx, %r8	#, _46, _46
	movq	%rbx, %r9	# _p2, _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%r12, %xmm6	# _p0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrq	$50, %r9	#, _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%r14, %r8	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %r13, %xmm6, %xmm6	#, _p0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	adcq	%r15, %r9	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rax, %rcx	# tmp265, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm2, %rax	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rdx, %rbx	#, _p2
	movq	%rcx, %r14	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r8, %rcx	# _p3, _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rbx, %r15	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r9, %rcx	#, _47, _47
	movq	%r9, %rbx	# _p3, _47
	shrq	$50, %rbx	#, _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %rcx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %rbx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rcx, %r12	# _p4, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm3, %rdx	# tmp265,
	andq	%rax, %r8	# tmp265, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rbx, %r13	# _p4, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm0, %rax	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %rbx, %r12	#, _48, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%rdx, %r9	#, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrq	$50, %r13	#, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm0, %rdx	# _p5, _p5
	addq	%rax, %r12	# _p5, _p5
	adcq	%rdx, %r13	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%r8, %xmm2	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r12, %r8	# _p5, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %r9, %xmm2, %xmm2	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r13, %r9	# _p5, _49
	shrdq	$50, %r13, %r8	#, _49, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm3, %rdx	# tmp265,
	andq	%rax, %rcx	# tmp265, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %r9	#, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%rdx, %rbx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%r10, %r8	# _p6, _p6
	adcq	%r11, %r9	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r8, %r10	# _p6, _50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%rax, %r12	# tmp265, _p5
	andq	%rdx, %r13	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %r9, %r10	#, _50, _50
	movq	%r9, %r11	# _p6, _50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%r12, %xmm0	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	shrq	$50, %r11	#, _50
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r10, %r12	# _50, tmp348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %r13, %xmm0, %xmm0	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	salq	$3, %r12	#, tmp348
	movq	%r11, %r13	# _50,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm6, %rax	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	shldq	$3, %r10, %r13	#, tmp348,
	subq	%r10, %r12	# _50, tmp349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vpextrq	$1, %xmm6, %rdx	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	sbbq	%r11, %r13	# _50,
	shldq	$4, %r12, %r13	#, tmp350,
	salq	$4, %r12	#, tmp350
	addq	%r10, %r12	# _50, _51
	adcq	%r11, %r13	# _50, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	addq	%rax, %r12	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %r13	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r12, %r10	# a0, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpextrq	$1, %xmm3, %rdx	# tmp265,
	andq	%rax, %r8	# tmp265, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r13, %r10	#, _52, _52
	movq	%r13, %r11	# a0, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm4, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%rdx, %r9	#, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r11	#, _52
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm4, %rdx	# a1, a1
	addq	%r10, %rax	# _52, a1
	adcq	%r11, %rdx	# _52, a1
	vmovq	%rax, %xmm6	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm2, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm6, %r11	# a1, _53
	vmovq	%xmm6, %r10	# a1, _53
	shrdq	$50, %r11, %r10	#, _53, _53
	shrq	$50, %r11	#, _53
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r14, %r10	# a2, _53
	adcq	%r15, %r11	# a2, _53
	vmovq	%r10, %xmm4	# _53, a2
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, _53, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm4, %r15	# a2, _54
	vmovq	%xmm4, %r14	# a2, _54
	shrdq	$50, %r15, %r14	#, _54, _54
	shrq	$50, %r15	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rax, %r14	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm0, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdx, %r15	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r14, %r10	# a3, _55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r15, %r11	# a3, _55
	shrdq	$50, %r15, %r10	#, _55, _55
	shrq	$50, %r11	#, _55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %r10	# a4, a4
	adcq	%rbx, %r11	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r10, %rcx	# a4, _56
	movq	%r11, %rbx	# a4, _56
	shrdq	$50, %r11, %rcx	#, _56, _56
	shrq	$50, %rbx	#, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm3, %rax	# tmp265, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm3, %rdx	# tmp265,
	andq	%rax, %r12	# tmp265, tmp359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rax, %r14	# tmp265, tmp365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rdx, %r13	#,
	movq	%r12, (%rdi)	# tmp359, *acc_63(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm6, %r12	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rax, %r10	# tmp265, tmp367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rax, %r12	# tmp265, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r13, 8(%rdi)	#, *acc_63(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rdx, %r15	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rdx, %r11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm6, %r13	# a1, a1
	movq	%r12, 16(%rdi)	# tmp361, MEM[(__int128 unsigned *)acc_63(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %r12	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rdx, %r13	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rax, %r12	# tmp265, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rcx, %rax	# a5, tmp265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rbx, %rcx	#, _57, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r13, 24(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm4, %r13	# a2, a2
	andq	%rdx, %r13	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rbx, %rdx	# a5,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rbx	#, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%r8, %rcx	# a6, tmp371
	adcq	%r9, %rbx	# a6,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r12, 32(%rdi)	# tmp363, MEM[(__int128 unsigned *)acc_63(D) + 32B]
	movq	%r13, 40(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r15, 56(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rbx, 104(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:190: }
	popq	%rbx	#
	.cfi_def_cfa_offset 48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r14, 48(%rdi)	# tmp365, MEM[(__int128 unsigned *)acc_63(D) + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:190: }
	popq	%rbp	#
	.cfi_def_cfa_offset 40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r10, 64(%rdi)	# tmp367, MEM[(__int128 unsigned *)acc_63(D) + 64B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:190: }
	popq	%r12	#
	.cfi_def_cfa_offset 32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r11, 72(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 64B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:190: }
	popq	%r13	#
	.cfi_def_cfa_offset 24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, 80(%rdi)	# tmp369, MEM[(__int128 unsigned *)acc_63(D) + 80B]
	movq	%rdx, 88(%rdi)	#, MEM[(__int128 unsigned *)acc_63(D) + 80B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, 96(%rdi)	# tmp371, MEM[(__int128 unsigned *)acc_63(D) + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:190: }
	popq	%r14	#
	.cfi_def_cfa_offset 16
	popq	%r15	#
	.cfi_def_cfa_offset 8
	ret	
	.cfi_endproc
.LFE7304:
	.size	POLY350, .-POLY350
	.p2align 4
	.type	CHACHA20.constprop.0, @function
CHACHA20.constprop.0:
.LFB7307:
	.cfi_startproc
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%r8), %eax	# *x4_5(D), _1037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:27: static inline void CHACHA20(uint32_t *restrict x0, uint32_t *restrict x1, uint32_t *restrict x2, uint32_t *restrict x3, uint32_t *restrict x4, uint32_t *restrict x5, uint32_t *restrict x6, uint32_t *restrict x7, uint32_t *restrict x8, uint32_t *restrict x9, uint32_t *restrict x10, uint32_t *restrict x11, uint32_t *restrict x12, uint32_t *restrict x13, uint32_t *restrict x14, uint32_t *restrict x15) { 
	vmovq	%rdi, %xmm3	# x0, x0
	vmovq	%rdx, %xmm1	# x2, x2
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	vmovq	%rcx, %xmm0	# x3, x3
	vmovq	%rsi, %xmm2	# x1, x1
	pushq	%r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	1634760805(%rax), %edx	#, _1038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:27: static inline void CHACHA20(uint32_t *restrict x0, uint32_t *restrict x1, uint32_t *restrict x2, uint32_t *restrict x3, uint32_t *restrict x4, uint32_t *restrict x5, uint32_t *restrict x6, uint32_t *restrict x7, uint32_t *restrict x8, uint32_t *restrict x9, uint32_t *restrict x10, uint32_t *restrict x11, uint32_t *restrict x12, uint32_t *restrict x13, uint32_t *restrict x14, uint32_t *restrict x15) { 
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	104(%rsp), %rbx	# x12, tmp1421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movq	80(%rsp), %rcx	# x9, tmp1430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rbx), %edi	# *x12_13(D), _1040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movq	72(%rsp), %rbx	# x8, tmp1423
	movl	(%rbx), %r12d	# *x8_9(D), _1043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _1038, _1040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _1040, _1041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _1041, _1043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _1043, _1044
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _1044, _1045
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	leal	(%rdx,%rax), %ebx	#, _1046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%r9), %edx	# *x5_6(D), _1053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %edi	# _1046, _1047
	movl	%ebx, -32(%rsp)	# _1046, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _1047, _1048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _1048, _1049
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _1049, _1050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %r14d	#, _1050, _1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	112(%rsp), %rax	# x13, tmp1428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%r14d, -12(%rsp)	# _1051, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	857760878(%rdx), %r14d	#, _1054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rax), %esi	# *x13_14(D), _1056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	(%rcx), %eax	# *x9_10(D), _1059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %esi	# _1054, _1056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _1056, _1057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %eax	# _1057, _1059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%eax, %edx	# _1059, _1060
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _1060, _1061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _1061, _1062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _1062, _1063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _1063, _1064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	leal	(%rax,%rsi), %ebx	#, _1065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	56(%rsp), %rax	# x6, tmp1432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ebx, -28(%rsp)	# _1065, %sfp
	xorl	%ebx, %edx	# _1065, _1066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rax), %r10d	# *x6_7(D), _1069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	120(%rsp), %rax	# x14, tmp1433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _1066, _1067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rax), %ecx	# *x14_15(D), _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movq	88(%rsp), %rax	# x10, tmp1435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	2036477234(%r10), %r13d	#, _1070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	(%rax), %r15d	# *x10_11(D), _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _1070, _1072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1072, _1073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _1073, _1075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _1075, _1076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _1076, _1077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _1077, _1078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _1078, _1079
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1079, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _1080, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	64(%rsp), %rax	# x7, tmp1437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _1080, _1081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movq	128(%rsp), %rcx	# x15, tmp1438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _1081, _1082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rax), %eax	# *x7_8(D), _1085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _1082, _1083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	(%rcx), %r11d	# *x15_16(D), _1088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movq	96(%rsp), %rcx	# x11, tmp1441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	1797285236(%rax), %ebp	#, _1086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %r11d	# _1086, _1088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r11d, %r11d	#, _1088, _1089
	movl	%r11d, %ebx	# _1089, _1089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	(%rcx), %r11d	# *x11_12(D), _1091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _1091, _1092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%ebx, %ecx	# _1089, _1089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %ebx	# %sfp, _1046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _1092, _1093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _1093, _1094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %ebx	# _1067, _1100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _1094, _1089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1095, _1096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _1096, _1097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %ecx	# _1100, _1096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1101, _1102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _1102, _1103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _1097, _1098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _1103, _1104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _1098, _1099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _1104, _1105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %ebx	# _1105, _1106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %ecx	# _1106, _1102
	movl	%ebx, -32(%rsp)	# _1106, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-28(%rsp), %ebx	# %sfp, _1065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1107, _1108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _1108, _1109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r14d	# _1083, _1112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -20(%rsp)	# _1108, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %edi	# _1112, _1113
	movl	-24(%rsp), %ecx	# %sfp, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _1099, _1124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _1109, _1110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _1113, _1114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _1114, _1115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _1124, _1125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _1110, _1111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _1115, _1116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _1125, _1126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _1126, _1127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _1116, _1117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _1117, _1118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _1127, _1128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%r14d, -16(%rsp)	# _1118, %sfp
	xorl	%r14d, %edi	# _1118, _1119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %r14d	# %sfp, _1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _1128, _1129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _1129, _1130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _1119, _1120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _1120, _1121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r14d, %ebp	# _1051, _1136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _1130, _1131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %r10d	# _1121, _1122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _1136, _1080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _1131, _1132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _1132, _1133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _1122, _1123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1137, _1138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _1138, _1065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _1133, _1134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %r14d	# _1139, _1051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _1134, _1135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r14d, %r14d	#, _1140, _1141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r14d, %ebp	# _1141, _1142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _1142, _1143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1143, _1144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _1144, _1145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ebx, -28(%rsp)	# _1145, %sfp
	xorl	%ebx, %r14d	# _1145, _1146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %ebx	# %sfp, _1106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r14d, %r14d	#, _1146, _1147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r14d, %ebx	# _1147, _926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %edi	# _926, _928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _928, _929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _929, _931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %r14d	# _931, _932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r14d, %r14d	#, _932, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r14d, %ebx	# _933, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %edi	# _934, _935
	movl	%ebx, -32(%rsp)	# _934, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %ebx	# %sfp, _1118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _935, _936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _936, _937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _1123, _958
	addl	%eax, %ebp	# _1135, _974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _958, _960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %r14d	# _937, _938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _960, _961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _961, _963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r14d, %r14d	#, _938, _939
	movl	%r14d, -12(%rsp)	# _939, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _963, _964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	(%rdx,%rbx), %r14d	#, _942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-28(%rsp), %ebx	# %sfp, _1145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %esi	# _942, _944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _964, _965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _965, _966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _966, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _944, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _945, _1145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _947, _948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _967, _968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _968, %sfp
	addl	%ecx, %r15d	# _968, _969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %ecx	# %sfp, _1108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _948, _949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _949, _950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _969, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _950, _951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _970, _971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _974, _1108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _951, _952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %ebx	# _952, _953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _976, _977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r11d	# _977, _979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ebx, -28(%rsp)	# _953, %sfp
	xorl	%ebx, %edx	# _953, _954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _979, _980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %ebx	# %sfp, _934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _954, _955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _980, _981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _981, _982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %ebx	# _955, _988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _982, _977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _983, _984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _984, _985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %ecx	# _988, _984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _989, _990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _990, _991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _985, _986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _991, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _986, _987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _992, _993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %ebx	# _993, _994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %ecx	# _994, _990
	movl	%ebx, -32(%rsp)	# _994, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-28(%rsp), %ebx	# %sfp, _953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _995, _996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _996, _997
	movl	%ecx, -20(%rsp)	# _996, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _997, _998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _987, _1012
	addl	%r10d, %r14d	# _971, _1000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _1012, _1013
	xorl	%r14d, %edi	# _1000, _1001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _998, _999
	movl	%edx, -8(%rsp)	# _999, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _1013, _1014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _1014, _1015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _1001, _1002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _1002, _1003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _1015, _1016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _1003, _1004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _1016, _1017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _1017, _1018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _1004, _1005
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _1005, _1006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _1018, _1019
	xorl	%r14d, %edi	# _1006, _1007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _1019, _1020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _1020, _1021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _1007, _1008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _1008, _1009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _1021, _1022
	xorl	%r11d, %r10d	# _1009, _1010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _1022, _1023
	movl	%eax, -4(%rsp)	# _1023, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %eax	# %sfp, _939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _1010, _1011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _939, _1024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _1024, _968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1025, _1026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _1026, _953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _1027, _939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _1028, _1029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _1029, _1030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _1030, _1031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1031, _1032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _1032, _1033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _1033, _1029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _1034, _1035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _1035, _814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _814, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _816, _817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _817, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _819, _1035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _820, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _821, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _822, _823
	movl	%edx, -32(%rsp)	# _822, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _823, _824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _824, _825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _825, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _1011, _846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _826, _827
	movl	%eax, -16(%rsp)	# _827, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-8(%rsp), %edx	# %sfp, _999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _846, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _848, _849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _849, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	-4(%rsp), %ebp	# %sfp, _862
	addl	%edx, %r14d	# _999, _830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _851, _852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %esi	# _830, _832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _852, _853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _853, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _862, _996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _832, _833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _833, _835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _854, _855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _864, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _835, _999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _865, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _855, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _856, %sfp
	addl	%ecx, %r15d	# _856, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _836, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _865, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _837, _838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-4(%rsp), %eax	# %sfp, _1023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _838, _839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _857, _858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _839, _840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _840, %sfp
	addl	%esi, %ebx	# _840, _841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _867, _1023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _841, _842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _858, _859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _868, _869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _869, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _842, _843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _843, _876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _870, _865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _871, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _872, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _876, _872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _877, _878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _878, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _873, _874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _879, _880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _874, _875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _880, _881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _881, _882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _882, _878
	movl	%esi, -32(%rsp)	# _882, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _883, _884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _884, _885
	movl	%ecx, -20(%rsp)	# _884, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _885, _886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _875, _900
	addl	%r10d, %r14d	# _859, _888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _900, _840
	xorl	%r14d, %edi	# _888, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _886, _887
	movl	%edx, -12(%rsp)	# _887, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _901, _902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _902, _903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _889, _890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _890, _891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _903, _904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _891, _892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _904, _905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _905, _906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _892, _893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _893, _894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _906, _907
	xorl	%r14d, %edi	# _894, _895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _907, _908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _908, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _895, _896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _896, _897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _909, _910
	xorl	%r11d, %r10d	# _897, _898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _910, _911
	movl	%eax, -8(%rsp)	# _911, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _898, _899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _827, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _912, _856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _913, _914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _914, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _915, _827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _916, _917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _917, _918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _918, _919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _919, _920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _920, _921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _921, _917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _922, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _923, _702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _702, _704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _704, _705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _705, _707
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _707, _923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _708, _709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _709, _710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _710, _711
	movl	%edx, -32(%rsp)	# _710, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _711, _712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _712, _713
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _713, _709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _899, _734
	addl	%edx, %r14d	# _887, _718
	addl	-8(%rsp), %ebp	# %sfp, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _734, _736
	xorl	%r14d, %esi	# _718, _720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _714, _715
	movl	%eax, -16(%rsp)	# _715, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _736, _737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _737, _739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _720, _721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _739, _740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _721, _723
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _740, _741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _741, _742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _723, _887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _750, _884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _742, _743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _752, _753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _724, _725
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _753, _755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _725, _726
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _743, _744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _744, %sfp
	addl	%ecx, %r15d	# _744, _745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _753, _753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _726, _727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _745, _746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _727, _728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _728, %sfp
	addl	%esi, %ebx	# _728, _729
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _710
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _755, _911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _729, _730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _746, _747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _756, _757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _757, _758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _730, _731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _731, _764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _758, _753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _759, _760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _760, _761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _764, _760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _765, _766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _766, _767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _761, _762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _767, _768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _762, _763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _768, _769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _769, _770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _770, _766
	movl	%esi, -32(%rsp)	# _770, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _771, _772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _772, _773
	movl	%ecx, -20(%rsp)	# _772, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _773, _774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _763, _788
	addl	%r10d, %r14d	# _747, _776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _788, _728
	xorl	%r14d, %edi	# _776, _777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _774, _775
	movl	%edx, -12(%rsp)	# _775, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _789, _790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _790, _791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _777, _778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _778, _779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _791, _792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _779, _780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _792, _793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _793, _794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _780, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _781, _782
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _794, _795
	xorl	%r14d, %edi	# _782, _783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _795, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _796, _797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _783, _784
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _784, _785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _797, _798
	xorl	%r11d, %r10d	# _785, _786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _798, _799
	movl	%eax, -8(%rsp)	# _799, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _786, _787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _715, _800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _800, _744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _801, _802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _802, _803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _803, _715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _804, _805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _805, _806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _806, _807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _807, _808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _808, _809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _809, _805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _810, _811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _811, _590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _590, _592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _592, _593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _593, _595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _595, _811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _596, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _597, _598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _598, _599
	movl	%edx, -32(%rsp)	# _598, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _599, _600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _600, _601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _601, _597
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _787, _622
	addl	%edx, %r14d	# _775, _606
	addl	-8(%rsp), %ebp	# %sfp, _638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _622, _624
	xorl	%r14d, %esi	# _606, _608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _602, _603
	movl	%eax, -16(%rsp)	# _603, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _624, _625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _625, _627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _608, _609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _627, _628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _609, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _628, _629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _629, _630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _611, _775
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _638, _772
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _630, _631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _640, _641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _612, _613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _641, _643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _613, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _631, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _632, %sfp
	addl	%ecx, %r15d	# _632, _633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _641, _641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _614, _615
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _633, _634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _615, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _616, %sfp
	addl	%esi, %ebx	# _616, _617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _643, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _617, _618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _634, _635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _644, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _645, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _618, _619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _619, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _646, _641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _647, _648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _648, _649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _652, _648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _653, _654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _654, _655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _649, _650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _655, _656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _650, _651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _656, _657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _657, _658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _658, _654
	movl	%esi, -32(%rsp)	# _658, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _659, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _660, _661
	movl	%ecx, -20(%rsp)	# _660, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _661, _662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _651, _676
	addl	%r10d, %r14d	# _635, _664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _676, _616
	xorl	%r14d, %edi	# _664, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _662, _663
	movl	%edx, -12(%rsp)	# _663, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _677, _678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _678, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _665, _666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _666, _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _679, _680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _667, _668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _680, _681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _681, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _668, _669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _669, _670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _682, _683
	xorl	%r14d, %edi	# _670, _671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _683, _684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _684, _685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _671, _672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _672, _673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _685, _686
	xorl	%r11d, %r10d	# _673, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _686, _687
	movl	%eax, -8(%rsp)	# _687, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _674, _675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _603, _688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _688, _632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _689, _690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _690, _691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _691, _603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _692, _693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _693, _694
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _694, _695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _695, _696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _696, _697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _697, _693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _698, _699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _699, _478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _478, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _480, _481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _481, _483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _483, _699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _484, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _485, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _486, _487
	movl	%edx, -32(%rsp)	# _486, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _487, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _488, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _489, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _675, _510
	addl	%edx, %r14d	# _663, _494
	addl	-8(%rsp), %ebp	# %sfp, _526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _510, _512
	xorl	%r14d, %esi	# _494, _496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _490, _491
	movl	%eax, -16(%rsp)	# _491, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _512, _513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _513, _515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _496, _497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _515, _516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _497, _499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _516, _517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _517, _518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _499, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _526, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _518, _519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _528, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _500, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _529, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _501, _502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _519, _520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _520, %sfp
	addl	%ecx, %r15d	# _520, _521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _529, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _502, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _521, _522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _503, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _504, %sfp
	addl	%esi, %ebx	# _504, _505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _531, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _505, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _522, _523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _532, _533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _533, _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _506, _507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _507, _540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _534, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _535, _536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _536, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _540, _536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _541, _542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _542, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _537, _538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _543, _544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _538, _539
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _544, _545
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _545, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _546, _542
	movl	%esi, -32(%rsp)	# _546, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _547, _548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _548, _549
	movl	%ecx, -20(%rsp)	# _548, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _549, _550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _539, _564
	addl	%r10d, %r14d	# _523, _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _564, _504
	xorl	%r14d, %edi	# _552, _553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _550, _551
	movl	%edx, -12(%rsp)	# _551, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _565, _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _566, _567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _553, _554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _554, _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _567, _568
	xorl	%r11d, %r10d	# _555, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _568, _569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _569, _570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _556, _557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _557, _558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _570, _571
	xorl	%r14d, %edi	# _558, _559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _571, _572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _572, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _559, _560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _560, _561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _573, _574
	xorl	%r11d, %r10d	# _561, _562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _574, _575
	movl	%eax, -8(%rsp)	# _575, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _562, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _546
	addl	%eax, %ebp	# _491, _576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _576, _520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _577, _578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _578, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _579, _491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _580, _581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _581, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _582, _583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _583, _584
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _584, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _585, _581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _586, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _587, _366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _366, _368
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _368, _369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _369, _371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _371, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _372, _373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _373, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _374, _375
	movl	%edx, -32(%rsp)	# _374, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _375, _376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _376, _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _377, _373
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _563, _398
	addl	%edx, %r14d	# _551, _382
	addl	-8(%rsp), %ebp	# %sfp, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _398, _400
	xorl	%r14d, %esi	# _382, _384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _378, _379
	movl	%eax, -16(%rsp)	# _379, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _400, _401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _401, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _384, _385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _403, _404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _385, _387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _404, _405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _405, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _387, _551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _414, _548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _406, _407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _416, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _388, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _417, _419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _389, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _407, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _408, %sfp
	addl	%ecx, %r15d	# _408, _409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _417, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _390, _391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _409, _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _391, _392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _392, %sfp
	addl	%esi, %ebx	# _392, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _419, _575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _393, _394
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _410, _411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _420, _421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _421, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _394, _395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _395, _428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _422, _417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _423, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _424, _425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _428, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _429, _430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _430, _431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _425, _426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _431, _432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _426, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _432, _433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _433, _434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _434, _430
	movl	%esi, -32(%rsp)	# _434, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _435, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _436, _437
	movl	%ecx, -20(%rsp)	# _436, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _437, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _427, _452
	addl	%r10d, %r14d	# _411, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _452, _392
	xorl	%r14d, %edi	# _440, _441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _438, _439
	movl	%edx, -12(%rsp)	# _439, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _453, _454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _454, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _441, _442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _442, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _455, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _443, _444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _456, _457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _457, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _444, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _445, _446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _458, _459
	xorl	%r14d, %edi	# _446, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _459, _460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _460, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _447, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _448, _449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _461, _462
	xorl	%r11d, %r10d	# _449, _450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _462, _463
	movl	%eax, -8(%rsp)	# _463, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _450, _451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _379, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _464, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _465, _466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _466, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _467, _379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _468, _469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _469, _470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _470, _471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _471, _472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _472, _473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _473, _469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _474, _475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _475, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _254, _256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _256, _257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _257, _259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _259, _475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _260, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _261, _262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _262, _263
	movl	%edx, -32(%rsp)	# _262, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _263, _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _264, _265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _265, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _451, _286
	addl	%edx, %r14d	# _439, _270
	addl	-8(%rsp), %ebp	# %sfp, _302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _286, _288
	xorl	%r14d, %esi	# _270, _272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _266, _267
	movl	%eax, -16(%rsp)	# _267, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _288, _289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _289, _291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _272, _273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _291, _292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _273, _275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _292, _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _293, _294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _275, _439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _302, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _294, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _304, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _276, _277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _305, _307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _277, _278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _295, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _296, _297
	movl	%ecx, -24(%rsp)	# _296, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _305, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _278, _279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _297, _298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _279, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _280, %sfp
	addl	%esi, %ebx	# _280, _281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _307, _463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _281, _282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _298, _299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _308, _309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _309, _310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _282, _283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _283, _316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _310, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _311, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _312, _313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _316, _312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _317, _318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _318, _319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _313, _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _319, _320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _314, _315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _320, _321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _321, _322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _322, _318
	movl	%esi, -32(%rsp)	# _322, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _323, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _324, _325
	movl	%ecx, -20(%rsp)	# _324, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _325, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _315, _340
	addl	%r10d, %r14d	# _299, _328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _340, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _326, _327
	movl	%edx, -12(%rsp)	# _327, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %edi	# _328, _329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _341, _342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _342, _343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _329, _330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _330, _331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _343, _344
	xorl	%r11d, %r10d	# _331, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _344, _345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _345, _346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _332, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _333, _334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _346, _347
	xorl	%r14d, %edi	# _334, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _347, _348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _348, _349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _335, _336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _336, _337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _349, _350
	xorl	%r11d, %r10d	# _337, _338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _350, _351
	movl	%eax, -8(%rsp)	# _351, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _338, _339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _322
	addl	%eax, %ebp	# _267, _352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _352, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _353, _354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _354, _355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _355, _267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _356, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _357, _358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _358, _359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _359, _360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _360, _361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _361, _357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _362, _363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _363, _142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _142, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _144, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _145, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _147, _363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _148, _149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _149, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _150, _151
	movl	%edx, -32(%rsp)	# _150, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _151, _152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _152, _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _153, _149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _339, _174
	addl	%edx, %r14d	# _327, _158
	addl	-8(%rsp), %ebp	# %sfp, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _174, _176
	xorl	%r14d, %esi	# _158, _160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _154, _155
	movl	%eax, -16(%rsp)	# _155, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _176, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _177, _179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _160, _161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _179, _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _161, _163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _180, _181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _181, _182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _163, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _190, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _182, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _192, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _164, _165
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _193, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _165, _166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _183, _184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ecx, -24(%rsp)	# _184, %sfp
	addl	%ecx, %r15d	# _184, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _193, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _166, _167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _185, _186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _167, _168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%esi, -28(%rsp)	# _168, %sfp
	addl	%esi, %ebx	# _168, _169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _195, _351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _169, _170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _186, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _196, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _197, _198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _170, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _171, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _198, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _199, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _200, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _204, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _205, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _206, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _201, _202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _207, _208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _202, _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _208, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _209, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _210, _206
	movl	%esi, -32(%rsp)	# _210, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _211, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _212, _213
	movl	%ecx, -20(%rsp)	# _212, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-24(%rsp), %ecx	# %sfp, _184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# _213, _214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %r13d	# _203, _228
	addl	%r10d, %r14d	# _187, _216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _228, _168
	xorl	%r14d, %edi	# _216, _217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _214, _215
	movl	%edx, -12(%rsp)	# _215, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _229, _230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _230, _231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _217, _218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _218, _219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _231, _232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %edx	# %sfp, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _219, _220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _232, _233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _233, _234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _220, _221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _221, _222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _234, _235
	xorl	%r14d, %edi	# _222, _223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _235, _236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _236, _237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _223, _224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _224, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _237, _238
	xorl	%r11d, %r10d	# _225, _226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _238, _239
	movl	%eax, -8(%rsp)	# _239, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _226, _227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _155, _240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _240, _184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _241, _242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _242, _243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _243, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _244, _245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _245, _246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _246, _247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _247, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _248, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _249, _245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _250, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %edx	# _251, _30
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edx, %edi	# _30, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _32, _33
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r12d	# _33, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _35, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _36, _37
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edx	# _37, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edx, %edi	# _38, _39
	movl	%edx, -32(%rsp)	# _38, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-12(%rsp), %edx	# %sfp, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _39, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r12d	# _40, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _41, _37
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r13d	# _227, _62
	addl	%edx, %r14d	# _215, _46
	addl	-8(%rsp), %ebp	# %sfp, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _62, _64
	xorl	%r14d, %esi	# _46, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _42, _43
	movl	%eax, -16(%rsp)	# _43, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _64, _65
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _65, _67
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-20(%rsp), %eax	# %sfp, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _48, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r10d	# _67, _68
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %ebx	# _49, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _68, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r13d	# _69, _70
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %edx	# _51, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %eax	# _78, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _70, _71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _80, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _52, _53
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _81, _83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r14d	# _53, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _71, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r15d	# _72, _73
	movl	%ecx, -24(%rsp)	# _72, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%eax, %ecx	# _81, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	-8(%rsp), %eax	# %sfp, _239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %esi	# _54, _55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r10d	# _73, _74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _55, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %ebx	# _56, _57
	movl	%esi, -28(%rsp)	# _56, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-32(%rsp), %esi	# %sfp, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %eax	# _83, _239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %edx	# _57, _58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _74, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _84, _85
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _85, _86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _58, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %esi	# _59, _92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _86, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _87, _88
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _88, _89
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%esi, %ecx	# _92, _88
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _93, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r15d	# _94, _95
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %eax	# _89, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _95, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _90, _91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _96, _97
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %esi	# _97, _98
	movl	%edx, -32(%rsp)	# _97, %sfp
	vmovq	%xmm3, %rdx	# x0, x0
	movl	%esi, (%rdx)	# _98, *x0_1(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movq	128(%rsp), %rdx	# x15, tmp1848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%esi, %ecx	# _98, _94
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %esi	#, _99, _100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r15d	# _100, _101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%esi, (%rdx)	# _100, *x15_16(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	88(%rsp), %rdx	# x10, tmp1851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-28(%rsp), %esi	# %sfp, _56
	movl	-24(%rsp), %ecx	# %sfp, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%r15d, (%rdx)	# _101, *x10_11(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	-32(%rsp), %edx	# %sfp, _97
	xorl	%r15d, %edx	# _101, _97
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%r10d, %r14d	# _75, _104
	addl	%eax, %r13d	# _91, _116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %edi	# _104, _105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _102, tmp1398
	movl	%edx, (%r9)	# tmp1398, *x5_6(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	vmovq	%xmm2, %rdx	# x1, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edi, %edi	#, _105, _106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edi, %r11d	# _106, _107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %esi	# _116, _56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _107, _108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %esi	#, _117, _118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r12d	# _118, _119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %r10d	#, _108, _109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r14d	# _109, _110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _119, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%r14d, (%rdx)	# _110, *x1_2(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movq	104(%rsp), %rdx	# x12, tmp1853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %edi	# _110, _111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _120, _121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edi, %edi	#, _111, _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edi, %r11d	# _112, _113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _121, _122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%edi, (%rdx)	# _112, *x12_13(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	96(%rsp), %rdi	# x11, tmp1854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %esi	# _122, _123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _123, _124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r12d	# _124, _125
	movl	%r11d, (%rdi)	# _113, *x11_12(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	56(%rsp), %rdi	# x6, tmp1855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r10d, %r11d	# _109, _114
	xorl	%r12d, %eax	# _125, _126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r11d, %r11d	#, _114, tmp1403
	rorx	$25, %eax, %eax	#, _126, tmp1408
	movl	%r11d, (%rdi)	# tmp1403, *x6_7(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	vmovq	%xmm1, %rdi	# x2, x2
	movl	%r13d, (%rdi)	# _122, *x2_3(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movq	112(%rsp), %rdi	# x13, tmp1857
	movl	%esi, (%rdi)	# _124, *x13_14(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	72(%rsp), %rdi	# x8, tmp1858
	movl	%r12d, (%rdi)	# _125, *x8_9(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	64(%rsp), %rdi	# x7, tmp1859
	movl	%eax, (%rdi)	# tmp1408, *x7_8(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	-16(%rsp), %eax	# %sfp, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	vmovq	%xmm0, %rdi	# x3, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebp	# _43, _128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebp, %ecx	# _128, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _129, _130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %ebx	# _130, _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%ebx, %eax	# _131, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _132, _133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebp	# _133, _134
	movl	%ebp, (%rdi)	# _134, *x3_4(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movq	120(%rsp), %rdi	# x14, tmp1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebp, %ecx	# _134, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _135, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %ebx	# _136, _137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%ecx, (%rdi)	# _136, *x14_15(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movq	80(%rsp), %rdi	# x9, tmp1864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%ebx, %eax	# _137, _138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _138, tmp1413
	movl	%eax, (%r8)	# tmp1413, *x4_5(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%ebx, (%rdi)	# _137, *x9_10(D)
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:38: }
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
.LFE7307:
	.size	CHACHA20.constprop.0, .-CHACHA20.constprop.0
	.p2align 4
	.globl	chacha20_poly350_aead_intrinsics
	.type	chacha20_poly350_aead_intrinsics, @function
chacha20_poly350_aead_intrinsics:
.LFB7305:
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
	pushq	%r13	#
	pushq	%r12	#
	pushq	%r10	#
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	pushq	%rbx	#
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	movq	%rcx, %rbx	# aad, aad
	subq	$1544, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:200: ) {
	movq	(%r10), %rax	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:204:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	vmovd	(%rsi), %xmm17	# MEM <unsigned int> [(char * {ref-all})key_186(D)], _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:200: ) {
	movq	%rdi, -336(%rbp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:204:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	vmovd	4(%rsi), %xmm16	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 4B], _189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:204:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	vmovd	8(%rsi), %xmm13	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 8B], _191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:200: ) {
	movq	%r8, -1416(%rbp)	# aad_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-320(%rbp), %rdi	#, tmp6463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:200: ) {
	movq	%rax, -368(%rbp)	# out, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-300(%rbp), %rax	#, tmp6468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:204:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	vmovd	12(%rsi), %xmm15	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 12B], _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:205:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	vmovd	16(%rsi), %xmm18	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 16B], _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:205:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	vmovd	20(%rsi), %xmm11	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 20B], _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:200: ) {
	movq	%r9, -1408(%rbp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	vmovq	%rax, %xmm7	# tmp6468, tmp6468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:205:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	vmovd	24(%rsi), %xmm20	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 24B], _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-304(%rbp), %rax	#, tmp6467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:205:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	vmovd	28(%rsi), %xmm21	# MEM <unsigned int> [(char * {ref-all})key_186(D) + 28B], _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-260(%rbp), %r9	#, tmp6478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:209:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	vmovd	(%rdx), %xmm22	# MEM <unsigned int> [(char * {ref-all})nonce_202(D)], _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:209:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	vmovd	4(%rdx), %xmm23	# MEM <unsigned int> [(char * {ref-all})nonce_202(D) + 4B], _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-316(%rbp), %rsi	#, tmp6464
	vmovq	%rax, %xmm14	# tmp6467, tmp6467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:209:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	vmovd	8(%rdx), %xmm24	# MEM <unsigned int> [(char * {ref-all})nonce_202(D) + 8B], _205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	leaq	-308(%rbp), %rax	#, tmp6466
	leaq	-312(%rbp), %rdx	#, tmp6465
	movq	%rsi, -1312(%rbp)	# tmp6464, %sfp
	movq	%rax, -1328(%rbp)	# tmp6466, %sfp
	vmovq	%r9, %xmm25	# tmp6478, tmp6478
	movq	%rax, %rcx	# tmp6466,
	vmovq	%xmm14, %r8	# tmp6467,
	movq	%rdx, -1320(%rbp)	# tmp6465, %sfp
	movq	%rdi, -1304(%rbp)	# tmp6463, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:214:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	movl	$0, -272(%rbp)	#, x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:212:     uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
	vmovd	%xmm17, -304(%rbp)	# _187, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:212:     uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
	vmovd	%xmm16, -300(%rbp)	# _189, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:212:     uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
	vmovd	%xmm13, -296(%rbp)	# _191, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:212:     uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
	vmovd	%xmm15, -292(%rbp)	# _193, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:213:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	vmovd	%xmm18, -288(%rbp)	# _195, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:213:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	vmovd	%xmm11, -284(%rbp)	# _197, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:213:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	vmovd	%xmm20, -280(%rbp)	# _199, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:213:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	vmovd	%xmm21, -276(%rbp)	# _201, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:214:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	vmovd	%xmm22, -268(%rbp)	# _203, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:214:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	vmovd	%xmm23, -264(%rbp)	# _204, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:214:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	vmovd	%xmm24, -260(%rbp)	# _205, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:215:     CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	movq	%r9, (%rsp)	# tmp6478,
	leaq	-264(%rbp), %r9	#, tmp6477
	movq	%r9, -1400(%rbp)	# tmp6477, %sfp
	pushq	%r9	# tmp6477
	leaq	-268(%rbp), %r9	#, tmp6476
	movq	%r9, -1392(%rbp)	# tmp6476, %sfp
	pushq	%r9	# tmp6476
	leaq	-272(%rbp), %r9	#, tmp6475
	movq	%r9, -1384(%rbp)	# tmp6475, %sfp
	pushq	%r9	# tmp6475
	leaq	-276(%rbp), %r9	#, tmp6474
	movq	%r9, -1376(%rbp)	# tmp6474, %sfp
	pushq	%r9	# tmp6474
	leaq	-280(%rbp), %r9	#, tmp6473
	movq	%r9, -1368(%rbp)	# tmp6473, %sfp
	pushq	%r9	# tmp6473
	leaq	-284(%rbp), %r9	#, tmp6472
	movq	%r9, -1360(%rbp)	# tmp6472, %sfp
	pushq	%r9	# tmp6472
	leaq	-288(%rbp), %r9	#, tmp6471
	movq	%r9, -1352(%rbp)	# tmp6471, %sfp
	pushq	%r9	# tmp6471
	leaq	-292(%rbp), %r9	#, tmp6470
	movq	%r9, -1344(%rbp)	# tmp6470, %sfp
	pushq	%r9	# tmp6470
	leaq	-296(%rbp), %r9	#, tmp6469
	movq	%r9, -1336(%rbp)	# tmp6469, %sfp
	pushq	%r9	# tmp6469
	vmovq	%xmm7, %r9	# tmp6468,
	call	CHACHA20.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	movl	-308(%rbp), %eax	# x3, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	movl	-312(%rbp), %edx	# x2, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	movl	-320(%rbp), %ecx	# x0, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:224:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	vmovd	%xmm17, %esi	# _187, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:222:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413244, %r9	#,
	movabsq	$1152921487695413247, %r8	#, tmp4601
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	addl	$1797285236, %eax	#, _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	addl	$2036477234, %edx	#, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	addq	$80, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:224:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	addl	-304(%rbp), %esi	# x4, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	salq	$32, %rax	#, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	addl	$1634760805, %ecx	#, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	movq	-336(%rbp), %r11	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:220:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	orq	%rdx, %rax	# _14, hi_224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	movl	-316(%rbp), %edx	# x1, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:222:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	andq	%rax, %r9	# r, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:221:     unsigned __int128 r = ((unsigned __int128)hi << 64) | lo;
	movq	%rax, %r13	# hi_224, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:225:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	vmovd	%xmm15, %eax	# _193, _27
	addl	-292(%rbp), %eax	# x7, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	addl	$857760878, %edx	#, _3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	salq	$32, %rdx	#, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:219:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	orq	%rcx, %rdx	# _7, lo_223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:225:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	movq	%rax, %rcx	# _27, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:228:     const unsigned __int128 r0 = r & MASK50;
	movabsq	$1125882995408895, %rax	#, tmp4621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:222:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	andq	%rdx, %r8	# r, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:221:     unsigned __int128 r = ((unsigned __int128)hi << 64) | lo;
	movq	%rdx, %r12	# lo_223, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:225:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	salq	$32, %rcx	#, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:225:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	vmovd	%xmm13, %edx	# _191, _31
	addl	-296(%rbp), %edx	# x6, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:228:     const unsigned __int128 r0 = r & MASK50;
	andq	%rax, %r12	# tmp4621, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%r8, %rax	# r, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:225:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	orq	%rdx, %rcx	# _31, hi_228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:224:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	vmovd	%xmm16, %edx	# _189, _20
	addl	-300(%rbp), %edx	# x5, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	shrdq	$50, %r9, %rax	#, _35, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:224:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	salq	$32, %rdx	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:226:     const unsigned __int128 s = ((unsigned __int128)hi << 64) | lo;
	movq	%rcx, -1432(%rbp)	# hi_228, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	movq	-1416(%rbp), %rcx	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:224:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	orq	%rsi, %rdx	# _24, lo_227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movabsq	$1125899906842623, %rsi	#, tmp4623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:226:     const unsigned __int128 s = ((unsigned __int128)hi << 64) | lo;
	movq	%rdx, -1440(%rbp)	# lo_227, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:228:     const unsigned __int128 r0 = r & MASK50;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	andq	%rsi, %rax	# tmp4623, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:228:     const unsigned __int128 r0 = r & MASK50;
	andq	%rdx, %r13	#, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%r9, %rdx	# r, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rax, -528(%rbp)	# r1, %sfp
	movq	%rax, %r14	# _35, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	shrq	$50, %rdx	#, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:230:     const unsigned __int128 r2 = (r >> 100);
	movq	%r9, %rax	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	andq	%rdi, %rdx	#, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:230:     const unsigned __int128 r2 = (r >> 100);
	shrq	$36, %rax	#, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:229:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rdx, -520(%rbp)	# r1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:230:     const unsigned __int128 r2 = (r >> 100);
	xorl	%edx, %edx	# r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	cmpq	$15, %rcx	#, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:230:     const unsigned __int128 r2 = (r >> 100);
	movq	%rax, -512(%rbp)	# r2, %sfp
	movq	%rdx, -504(%rbp)	# r2, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	jbe	.L34	#,
	shrq	$4, %rcx	#, _18937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rbx, -336(%rbp)	# aad, %sfp
	movq	-512(%rbp), %r10	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:231:     unsigned __int128 acc[7] = {0};
	vpxord	%xmm30, %xmm30, %xmm30	# a6
	movq	%rcx, %rdx	# _18937, _18937
	leaq	-1(%rcx), %rcx	#, _18866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r14, %r8	# r1, r1
	movq	%r11, -400(%rbp)	# plaintext, %sfp
	salq	$4, %rdx	#, _18835
	movq	%rcx, -384(%rbp)	# _18866, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:231:     unsigned __int128 acc[7] = {0};
	vpxord	%xmm28, %xmm28, %xmm28	# a5
	vpxord	%xmm26, %xmm26, %xmm26	# acc$64
	addq	%rbx, %rdx	# aad, _18834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rbx, -416(%rbp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:231:     unsigned __int128 acc[7] = {0};
	vpxor	%xmm12, %xmm12, %xmm12	# acc$48
	vpxor	%xmm6, %xmm6, %xmm6	# a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rdx, -352(%rbp)	# _18834, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:231:     unsigned __int128 acc[7] = {0};
	vpxor	%xmm8, %xmm8, %xmm8	# acc$16
	vpxor	%xmm10, %xmm10, %xmm10	# a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovdqa32	%xmm16, %xmm9	# _189, _189
	vmovdqa32	%xmm18, %xmm29	# _195, _195
	vmovdqa64	%xmm14, %xmm31	# tmp6467, tmp6467
	.p2align 4
	.p2align 3
.L8:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-336(%rbp), %rax	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm10, %r14	# a0, a0
	vpextrq	$1, %xmm10, %r15	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	(%rax), %rcx	# MEM <unsigned long> [(char * {ref-all})aad_4199], _n
	movq	8(%rax), %rbx	# MEM <unsigned long> [(char * {ref-all})aad_4199 + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rcx, %rax	# _n, _386
	movq	%rbx, %rdx	# _n, _386
	andq	%rsi, %rax	# tmp4623, _386
	andq	%rdi, %rdx	#, _386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rax, %r14	# _386, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rcx, %rax	# _n, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rbx, %rcx	# _393, _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rdx, %r15	# _386, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rbx, %rax	#, _389, _389
	movq	%rbx, %rdx	# _n, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%r14, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %rdx	#, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r15, %r14	#, _400, _400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rsi, %rax	# tmp4623, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpinsrq	$1, %r15, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rdi, %rdx	#, _390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r15	#, _400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r14, %rax	# _400, _18962
	vmovq	%xmm8, %r14	# acc$16, acc$16
	adcq	%r15, %rdx	# _400, _18962
	addq	%r14, %rax	# acc$16, a1
	vpextrq	$1, %xmm8, %r15	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm10, %r14	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r15, %rdx	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rcx	#, _393
	xorl	%ebx, %ebx	# _393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rsi, %r14	# tmp4623, a0
	vpextrq	$1, %xmm10, %r15	# a0, a0
	andq	%rdi, %r15	#, a0
	vmovq	%r14, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	$268435456, %rcx	#, _18973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rax, %r14	# a1, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r15, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	$0, %rbx	#, _18973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rdx, %r15	# a1, _403
	shrdq	$50, %rdx, %r14	#, _403, _403
	shrq	$50, %r15	#, _403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r14, %rcx	# _403, _18975
	vmovq	%xmm6, %r14	# a2, a2
	adcq	%r15, %rbx	# _403, _18975
	addq	%r14, %rcx	# a2, a2
	vpextrq	$1, %xmm6, %r15	# a2, a2
	adcq	%r15, %rbx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rcx, %r14	# a2, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rsi, %rax	# tmp4623, a1
	andq	%rdi, %rdx	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %rbx, %r14	#, _406, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%rax, %xmm3	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rbx, %r15	# a2, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm12, %rax	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrq	$50, %r15	#, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm12, %rdx	# acc$48, acc$48
	addq	%r14, %rax	# _406, acc$48
	adcq	%r15, %rdx	# _406, acc$48
	vmovq	%rax, %xmm12	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rsi, %rcx	# tmp4623, a2
	andq	%rdi, %rbx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, acc$48, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm26, %rax	# acc$64, acc$64
	vpextrq	$1, %xmm26, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm12, %r15	# a3, _409
	vmovq	%xmm12, %r14	# a3, _409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%rcx, %xmm1	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %r15, %r14	#, _409, _409
	shrq	$50, %r15	#, _409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rbx, %xmm1, %xmm1	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%r14, %rax	# _409, acc$64
	adcq	%r15, %rdx	# _409, acc$64
	vmovq	%rax, %xmm26	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm12, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, acc$64, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rsi, %rax	# tmp4623, a3
	vpextrq	$1, %xmm12, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm26, %r15	# a4, _412
	vmovq	%xmm26, %r14	# a4, _412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rdi, %rdx	#, a3
	vmovq	%rax, %xmm12	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r15, %r14	#, _412, _412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm28, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrq	$50, %r15	#, _412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %r14	# a5, a5
	vpextrq	$1, %xmm28, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm26, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %r15	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm26, %rdx	# a4, a4
	andq	%rsi, %rax	# tmp4623, a4
	andq	%rdi, %rdx	#, a4
	vmovq	%rax, %xmm26	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r14, %rax	# a5, _415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %r15, %rax	#, _415, _415
	movq	%r15, %rdx	# a5, _415
	shrq	$50, %rdx	#, _415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %rcx	# _415, _415
	vmovq	%xmm30, %rax	# a6, a6
	addq	%rcx, %rax	# _415, a6
	movq	%rdx, %rbx	# _415, _415
	vpextrq	$1, %xmm30, %rdx	# a6, a6
	adcq	%rbx, %rdx	# _415, a6
	vmovq	%rax, %xmm30	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rsi, %r14	# tmp4623, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, a6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6710
	mulx	%r12, %rax, %rdx	# r0, _p0, _p0
	vmovq	%rax, %xmm16	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6712
	mulx	%r8, %rax, %rdx	# r1, _419, _419
	vmovq	%rax, %xmm14	# _419, _419
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _419, _419, _419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm3, %rdx	# a1, tmp7662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r12, %rcx, %rbx	# r0, _420, _420
	vmovq	%xmm14, %rax	# _419, _419
	vpextrq	$1, %xmm14, %rdx	# _419, _419
	addq	%rcx, %rax	# _420, _419
	adcq	%rbx, %rdx	# _420, _419
	vmovq	%rax, %xmm14	# _419, _p1
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _419, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6717
	mulx	%r10, %rax, %rdx	# r2, _422, _422
	vmovq	%rax, %xmm10	# _422, _422
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _422, _422, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm3, %rdx	# a1, tmp7661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%r8, %rcx, %rbx	# r1, _423, _423
	vmovq	%xmm10, %rax	# _422, _422
	vpextrq	$1, %xmm10, %rdx	# _422, _422
	addq	%rcx, %rax	# _423, _422
	adcq	%rbx, %rdx	# _423, _422
	vmovq	%rax, %xmm4	# _422, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm1, %rbx	# a2, tmp7660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _422, _424, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r12, %rdx	# r0, tmp6722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%rbx, %rcx, %rbx	# tmp7660, _425, _425
	vmovq	%xmm4, %rax	# _424, _424
	vpextrq	$1, %xmm4, %rdx	# _424, _424
	addq	%rcx, %rax	# _425, _424
	adcq	%rbx, %rdx	# _425, _424
	vmovq	%rax, %xmm4	# _424, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm1, %rax	# a2, tmp7658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _424, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm3, %rdx	# a1, tmp7659
	mulx	%r10, %rcx, %rbx	# r2, _427, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r8, %rdx	# r1, tmp6726
	mulx	%rax, %rax, %rdx	# tmp7658, _428, _428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %rcx	# _428, _429
	adcq	%rdx, %rbx	# _428, _429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6729
	mulx	%r12, %rax, %rdx	# r0, _430, _430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rcx, %rax	# _429, _430
	adcq	%rbx, %rdx	# _429, _430
	vmovq	%rax, %xmm2	# _430, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm1, %rbx	# a2, tmp7657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _430, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r10, %rdx	# r2, tmp6731
	mulx	%rbx, %rcx, %rbx	# tmp7657, _432, _432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6732
	mulx	%r8, %rax, %rdx	# r1, _433, _433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rcx	# _433, _434
	adcq	%rdx, %rbx	# _433, _434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm26, %rdx	# a4, tmp6733
	mulx	%r12, %rax, %rdx	# r0, _435, _435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rcx	# _435, _434
	adcq	%rdx, %rbx	# _435, _434
	vmovq	%rcx, %xmm0	# _434, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _434, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	mulx	%r10, %rcx, %rbx	# r2, _437, _437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm26, %rdx	# a4, tmp6736
	mulx	%r8, %rax, %rdx	# r1, _438, _438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rcx, %rax	# _437, _438
	adcq	%rbx, %rdx	# _437, _438
	vmovq	%rax, %xmm3	# _438, _439
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _438, _439, _439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r12, %rdx	# r0, tmp6737
	mulx	%r14, %rcx, %rbx	# a5, _440, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm3, %rax	# _439, _439
	vpextrq	$1, %xmm3, %rdx	# _439, _439
	addq	%rcx, %rax	# _440, _439
	adcq	%rbx, %rdx	# _440, _439
	vmovq	%rax, %xmm3	# _439, _p5
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _439, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm26, %rdx	# a4, tmp6738
	mulx	%r10, %rcx, %rbx	# r2, _442, _442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r8, %rdx	# r1, tmp6740
	mulx	%r14, %rax, %rdx	# a5, _443, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %rcx	# _443, _444
	adcq	%rdx, %rbx	# _443, _444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm30, %rdx	# a6, tmp6743
	mulx	%r12, %rax, %rdx	# r0, _445, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rcx, %rax	# _444, _445
	adcq	%rbx, %rdx	# _444, _445
	vmovq	%rax, %xmm18	# _445, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm16, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _445, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r10, %rdx	# r2, tmp6745
	mulx	%r14, %r14, %r15	# a5, _447, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm30, %rdx	# a6, tmp6746
	mulx	%r8, %rcx, %rbx	# r1, _448, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vpextrq	$1, %xmm16, %rdx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%rcx, %r14	# _448, _p7_449
	adcq	%rbx, %r15	# _448, _p7_449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%r14, %rcx	# _p7_449, tmp4675
	movq	%r15, %rbx	# _p7_449,
	salq	$3, %rcx	#, tmp4675
	shldq	$3, %r14, %rbx	#, tmp4675,
	subq	%r14, %rcx	# _p7_449, tmp4676
	sbbq	%r15, %rbx	# _p7_449,
	shldq	$4, %rcx, %rbx	#, tmp4677,
	salq	$4, %rcx	#, tmp4677
	addq	%r14, %rcx	# _p7_449, _451
	adcq	%r15, %rbx	# _p7_449, _451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%rax, %rcx	# _p0, _p0
	adcq	%rdx, %rbx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm30, %rdx	# a6, tmp6751
	mulx	%r10, %rax, %rdx	# r2, _18936, _18936
	movq	%rax, %r14	# _18936, tmp4681
	movq	%rdx, %r15	# _18936,
	salq	$3, %r14	#, tmp4681
	shldq	$3, %rax, %r15	#, tmp4681,
	subq	%rax, %r14	# _18936, tmp4682
	sbbq	%rdx, %r15	# _18936,
	shldq	$4, %r14, %r15	#, tmp4683,
	salq	$4, %r14	#, tmp4683
	addq	%rax, %r14	# _18936, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm14, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%rdx, %r15	# _18936, _453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%r14, %rax	# _453, _p1
	vpextrq	$1, %xmm14, %rdx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rcx, %r14	# _p0, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%r15, %rdx	# _453, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rbx, %r15	# _p0, _455
	shrdq	$50, %rbx, %r14	#, _455, _455
	shrq	$50, %r15	#, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rax, %r14	# _p1, _p1
	adcq	%rdx, %r15	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r14, %rax	# _p1, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rsi, %rcx	# tmp4623, _p0
	andq	%rdi, %rbx	#, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %r15, %rax	#, _458, _458
	movq	%r15, %rdx	# _p1, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%rcx, %xmm1	# _p0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrq	$50, %rdx	#, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rax, %rcx	# _458, _458
	vmovq	%xmm4, %rax	# _p2, _p2
	addq	%rcx, %rax	# _458, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rbx, %xmm1, %xmm1	#, _p0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rdx, %rbx	# _458, _458
	vpextrq	$1, %xmm4, %rdx	# _p2, _p2
	vmovq	%rax, %xmm6	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm2, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rbx, %rdx	# _458, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rsi, %r14	# tmp4623, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm3, %rcx	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rdi, %r15	#, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p2, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%r14, %xmm4	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm2, %rdx	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r15, %xmm4, %xmm4	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm6, %r14	# _p2, _461
	vpextrq	$1, %xmm6, %r15	# _p2, _461
	shrdq	$50, %r15, %r14	#, _461, _461
	shrq	$50, %r15	#, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm3, %rbx	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%r14, %rax	# _461, _p3
	adcq	%r15, %rdx	# _461, _p3
	vmovq	%rax, %xmm12	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm6, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rsi, %rax	# tmp4623, _p2
	vpextrq	$1, %xmm6, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm12, %r15	# _p3, _464
	vmovq	%xmm12, %r14	# _p3, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rdi, %rdx	#, _p2
	vmovq	%rax, %xmm6	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r15, %r14	#, _464, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm0, %rax	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrq	$50, %r15	#, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %r14	# _p4, _p4
	vpextrq	$1, %xmm0, %rdx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm12, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %r15	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm12, %rdx	# _p3, _p3
	andq	%rsi, %rax	# tmp4623, _p3
	andq	%rdi, %rdx	#, _p3
	vmovq	%rax, %xmm12	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r14, %rax	# _p4, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %r15, %rax	#, _467, _467
	movq	%r15, %rdx	# _p4, _467
	shrq	$50, %rdx	#, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%rax, %rcx	# _467, _p5
	adcq	%rdx, %rbx	# _467, _p5
	movq	%rcx, %rax	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%rsi, %r14	# tmp4623, _p4
	andq	%rdi, %r15	#, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %rbx, %rcx	#, _470, _470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rbx, %rdx	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%r14, %xmm3	# _p4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %rbx	#, _470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rcx, %r14	# _470, _470
	vmovq	%xmm18, %rcx	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %r15, %xmm3, %xmm3	#, _p4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rbx, %r15	# _470, _470
	addq	%r14, %rcx	# _470, _p6
	vpextrq	$1, %xmm18, %rbx	# _p6, _p6
	adcq	%r15, %rbx	# _470, _p6
	vmovq	%rcx, %xmm30	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%rsi, %rax	# tmp4623, _p5
	andq	%rdi, %rdx	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rbx, %xmm30, %xmm30	#, _p6, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%rax, %xmm5	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movl	$113, %ebx	#, tmp6777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm30, %rax	# _p6, _473
	vpextrq	$1, %xmm30, %rdx	# _p6, _473
	shrdq	$50, %rdx, %rax	#, _473, _473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm1, %rcx	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	mulq	%rbx	# tmp6777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vpextrq	$1, %xmm1, %rbx	# a0, a0
	addq	%rax, %rcx	# _474, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vmovq	%xmm30, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %rbx	# _474, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%rsi, %rax	# tmp4623, _p6
	vpextrq	$1, %xmm30, %rdx	# _p6, _p6
	andq	%rdi, %rdx	#, _p6
	vmovq	%rax, %xmm30	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rcx, %rax	# a0, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rbx, %rax	#, _477, _477
	movq	%rbx, %rdx	# a0, _477
	shrq	$50, %rdx	#, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rax, %r14	# _477, _477
	vmovq	%xmm4, %rax	# a1, a1
	addq	%r14, %rax	# _477, a1
	movq	%rdx, %r15	# _477, _477
	vpextrq	$1, %xmm4, %rdx	# a1, a1
	adcq	%r15, %rdx	# _477, a1
	vmovq	%rax, %xmm8	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rsi, %rcx	# tmp4623, a0
	andq	%rdi, %rbx	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%rcx, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm6, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm8, %rcx	# a1, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rbx, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm8, %rbx	# a1, _480
	shrdq	$50, %rbx, %rcx	#, _480, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	shrq	$50, %rbx	#, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rax, %rcx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm8, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rdx, %rbx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rsi, %rax	# tmp4623, a1
	vpextrq	$1, %xmm8, %rdx	# a1, a1
	andq	%rdi, %rdx	#, a1
	vmovq	%rax, %xmm8	# a1, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rcx, %rax	# a2, _483
	shrdq	$50, %rbx, %rax	#, _483, _483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rbx, %rdx	# a2, _483
	shrq	$50, %rdx	#, _483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %r14	# _483, _483
	vmovq	%xmm12, %rax	# a3, a3
	addq	%r14, %rax	# _483, a3
	movq	%rdx, %r15	# _483, _483
	vpextrq	$1, %xmm12, %rdx	# a3, a3
	adcq	%r15, %rdx	# _483, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rsi, %rcx	# tmp4623, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm3, %r14	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rdi, %rbx	#, a2
	vmovq	%rcx, %xmm6	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %rcx	# a3, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm3, %r15	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdx, %rcx	#, _486, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rbx, %xmm6, %xmm6	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdx, %rbx	# a3, _486
	shrq	$50, %rbx	#, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %r14	# _486, a4
	adcq	%rbx, %r15	# _486, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r14, %rcx	# a4, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rsi, %rax	# tmp4623, a3
	andq	%rdi, %rdx	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r15, %rcx	#, _489, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%rax, %xmm12	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r15, %rbx	# a4, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm5, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	shrq	$50, %rbx	#, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm5, %rdx	# a5, a5
	addq	%rcx, %rax	# _489, a5
	adcq	%rbx, %rdx	# _489, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %rcx	# a5, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rsi, %r14	# tmp4623, a4
	andq	%rdi, %r15	#, a4
	vmovq	%r14, %xmm26	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, %rbx	# a5, _492
	shrdq	$50, %rdx, %rcx	#, _492, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm30, %r14	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rbx	#, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r15, %xmm26, %xmm26	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rcx, %r14	# _492, a6
	vpextrq	$1, %xmm30, %r15	# a6, a6
	vmovq	%r14, %xmm30	# a6, a6
	adcq	%rbx, %r15	# _492, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rsi, %rax	# tmp4623, a5
	andq	%rdi, %rdx	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	movq	-352(%rbp), %rbx	# %sfp, _18834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%rax, %xmm28	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:237:         aad += 16;
	addq	$16, -336(%rbp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %r15, %xmm30, %xmm30	#, a6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:235:     while (remaining_aad >= 16) {
	cmpq	%rbx, -336(%rbp)	# _18834, %sfp
	jne	.L8	#,
	movq	-384(%rbp), %rcx	# %sfp, _18866
	movq	-416(%rbp), %rbx	# %sfp, aad
	vmovdqa32	%xmm9, %xmm16	# _189, _189
	vmovdqa32	%xmm29, %xmm18	# _195, _195
	movq	-1416(%rbp), %rax	# %sfp, remaining_aad
	movq	-400(%rbp), %r11	# %sfp, plaintext
	vmovdqa64	%xmm31, %xmm14	# tmp6467, tmp6467
	salq	$4, %rcx	#, _18866
	andl	$15, %eax	#, remaining_aad
	leaq	16(%rbx,%rcx), %rbx	#, aad
.L7:
	leaq	-240(%rbp), %rdi	#, tmp6479
	movq	%rdi, -1424(%rbp)	# tmp6479, %sfp
	leaq	-176(%rbp), %rdi	#, tmp6480
	movq	%rdi, -424(%rbp)	# tmp6480, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:240:     if (remaining_aad > 0) {
	testq	%rax, %rax	# remaining_aad
	jne	.L69	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	cmpq	$511, -1408(%rbp)	#, %sfp
	jbe	.L70	#,
.L19:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$857760878, %eax	#, tmp4747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm16, %ymm3	# _189, tmp4739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	xorl	%r15d, %r15d	#
	movq	-512(%rbp), %rdx	# %sfp, tmp6849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%eax, %ymm4	# tmp4747, tmp4746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm22, %ymm1	# _203, tmp4742
	vmovdqa	%ymm3, -1008(%rbp)	# tmp4739, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$2036477234, %eax	#, tmp4763
	vmovdqa	%ymm4, -1200(%rbp)	# tmp4746, %sfp
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp4739, tmp4746, _1084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm13, %ymm9	# _191, tmp4740
	vpbroadcastd	%xmm23, %ymm27	# _204, tmp4743
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm4, %ymm0	# tmp4742, _1084, _1088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm15, %ymm31	# _193, tmp4741
	vmovdqa	%ymm1, -1104(%rbp)	# tmp4742, %sfp
	vpbroadcastd	%xmm24, %ymm19	# _205, tmp4744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm0, %ymm1	#, _1088, tmp4749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm0, %ymm0	#, _1088, tmp4750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm9, -1040(%rbp)	# tmp4740, %sfp
	movl	$113, %r9d	#, tmp5888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm0, %ymm0	# tmp4749, tmp4750, _1094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm11, %ymm1	# _197, _1096
	vmovdqa32	%ymm27, -1136(%rbp)	# tmp4743, %sfp
	mulx	%r9, %rdx, %rcx	# tmp5888, _19008, _19008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm0, %ymm2	# _1096, _1094, _1098
	movq	-368(%rbp), %rbx	# %sfp, out
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm1, -912(%rbp)	# _1096, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movabsq	$1125899906842623, %r14	#, tmp5830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa32	%ymm19, -1168(%rbp)	# tmp4744, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm2, %ymm1	# tmp4739, _1098, _1101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm3	#, _1101, tmp4753
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1101, tmp4754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa32	%ymm31, -1072(%rbp)	# tmp4741, %sfp
	leaq	512(%rbx), %r8	#, ivtmp.309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm1, %ymm1	# tmp4753, tmp4754, _1107
	movq	%r8, -1448(%rbp)	# ivtmp.309, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm4, %ymm4	# _1107, _1084, _1109
	movq	%rdx, -368(%rbp)	# _19008, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm0, %ymm0	# _1109, _1094, _1112
	movq	%rcx, -360(%rbp)	# _19008, %sfp
	vmovd	%xmm17, -1452(%rbp)	# _187, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm0, %ymm3	#, _1112, tmp4756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm0, %ymm0	#, _1112, tmp4757
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm0, %ymm0	# tmp4756, tmp4757, _1118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm2, %ymm3	# _1118, _1098, _1121
	vmovdqa	%ymm3, -944(%rbp)	# _1121, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm1, %ymm1	# _1121, _1107, _1124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%eax, %ymm3	# tmp4763, tmp4762
	movl	$1797285236, %eax	#, tmp4779
	vmovdqa	%ymm3, -1232(%rbp)	# tmp4762, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _1124, tmp4759
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm3, %ymm3	# tmp4740, tmp4762, _1032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1124, tmp4760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm29	# tmp4759, tmp4760, _1130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm27, %ymm3, %ymm1	# tmp4743, _1032, _1036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm5	#, _1036, tmp4765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm2	#, _1036, tmp4766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm20, %ymm1	# _199, _1044
	vmovdqa	%ymm1, -784(%rbp)	# _1044, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm5, %ymm2, %ymm2	# tmp4765, tmp4766, _1042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm2, %ymm5	# _1044, _1042, _1046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm5, %ymm1	# tmp4740, _1046, _1049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm9	#, _1049, tmp4769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1049, tmp4770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm1, %ymm1	# tmp4769, tmp4770, _1055
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm3, %ymm3	# _1055, _1032, _1057
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm2, %ymm2	# _1057, _1042, _1060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm9	#, _1060, tmp4772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1060, tmp4773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm2, %ymm2	# tmp4772, tmp4773, _1066
	vmovdqa	%ymm2, -816(%rbp)	# _1066, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm5	# _1066, _1046, _1069
	vmovdqa	%ymm5, -848(%rbp)	# _1069, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm1, %ymm1	# _1069, _1055, _1072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _1072, tmp4775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1072, tmp4776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm27	# tmp4775, tmp4776, _1078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%eax, %ymm1	# tmp4779, tmp4778
	movl	$1634760805, %eax	#, tmp4799
	vmovdqa	%ymm1, -1264(%rbp)	# tmp4778, %sfp
	vpaddd	%ymm31, %ymm1, %ymm9	# tmp4741, tmp4778, _980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa64	%ymm27, -880(%rbp)	# _1078, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm19, %ymm9, %ymm1	# tmp4744, _980, _984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm5	#, _984, tmp4781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _984, tmp4782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm5, %ymm1, %ymm2	# tmp4781, tmp4782, _990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm21, %ymm1	# _201, _992
	vmovdqa	%ymm1, -624(%rbp)	# _992, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm2, %ymm5	# _992, _990, _994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm31, %ymm5, %ymm1	# tmp4741, _994, _997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm27, %ymm4, %ymm31	# _1078, _1109, _876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm17, %ymm27	# _187, tmp4796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm19	#, _997, tmp4785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _997, tmp4786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm19, %ymm1, %ymm1	# tmp4785, tmp4786, _1003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm9, %ymm9	# _1003, _980, _1005
	vmovdqa	%ymm9, -656(%rbp)	# _1005, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _1005, _990, _1008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm9	#, _1008, tmp4788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1008, tmp4789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm2, %ymm2	# tmp4788, tmp4789, _1014
	vmovdqa	%ymm2, -688(%rbp)	# _1014, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm5	# _1014, _994, _1017
	vmovdqa	%ymm5, -720(%rbp)	# _1017, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm1, %ymm1	# _1017, _1003, _1020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _1020, tmp4791
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1020, tmp4792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm1	# tmp4791, tmp4792, _1026
	vmovdqa	%ymm1, -752(%rbp)	# _1026, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm3, %ymm3	# _1026, _1057, _824
	vmovdqa	%ymm3, -560(%rbp)	# _824, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm0, %ymm0	# _824, _1118, _828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm0, %ymm1	#, _828, tmp4794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm0, %ymm0	#, _828, tmp4795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm0, %ymm3	# tmp4794, tmp4795, _834
	vmovdqa	%ymm3, -592(%rbp)	# _834, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%eax, %ymm3	# tmp4799, tmp4798
	movq	-1408(%rbp), %rax	# %sfp, _18943
	vmovdqa	%ymm3, -1296(%rbp)	# tmp4798, %sfp
	vpaddd	%ymm3, %ymm27, %ymm3	# tmp4798, tmp4796, _15386
	vmovdqa	%ymm3, -976(%rbp)	# _15386, %sfp
	shrq	$9, %rax	#, _18943
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%xmm18, %ymm3	# _195, _15388
	vmovdqa	%ymm3, -464(%rbp)	# _15388, %sfp
	subq	$1, %rax	#, _18958
	vmovd	%xmm16, -1456(%rbp)	# _189, %sfp
	movq	%rax, %rsi	# _18958, _18957
	salq	$9, %rsi	#, _18957
	movq	%rax, -1512(%rbp)	# _18958, %sfp
	leaq	1024(%rbx,%rsi), %rdi	#, _18901
	movq	%rsi, -1504(%rbp)	# _18957, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movq	%r11, %rbx	# plaintext, plaintext
	movq	%rdi, -432(%rbp)	# _18901, %sfp
	movq	%r8, -416(%rbp)	# ivtmp.309, %sfp
	movq	-528(%rbp), %r8	# %sfp, r1
	movq	%r9, -384(%rbp)	# tmp5888, %sfp
	movq	-520(%rbp), %r9	# %sfp, r1
	movq	%r11, -1520(%rbp)	# plaintext, %sfp
	movl	$1, %r11d	#, c12
	vmovd	%xmm13, -1460(%rbp)	# _191, %sfp
	vmovd	%xmm15, -1464(%rbp)	# _193, %sfp
	vmovd	%xmm18, -1468(%rbp)	# _195, %sfp
	vmovd	%xmm11, -1472(%rbp)	# _197, %sfp
	vmovd	%xmm20, -1476(%rbp)	# _199, %sfp
	vmovd	%xmm21, -1480(%rbp)	# _201, %sfp
	vmovd	%xmm22, -1484(%rbp)	# _203, %sfp
	vmovd	%xmm23, -1488(%rbp)	# _204, %sfp
	vmovd	%xmm24, -1492(%rbp)	# _205, %sfp
	vmovq	%xmm14, -1528(%rbp)	# tmp6467, %sfp
	vmovq	%xmm7, -1536(%rbp)	# tmp6468, %sfp
	vmovq	%xmm25, -1544(%rbp)	# tmp6478, %sfp
	.p2align 4
	.p2align 3
.L17:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	-976(%rbp), %ymm3	# %sfp, _15386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%r11d, %ymm19	# c12, _541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	.LC5(%rip), %ymm19, %ymm19	#, _541, _543
	vmovdqa	-592(%rbp), %ymm9	# %sfp, _834
	movq	-416(%rbp), %rax	# %sfp, ivtmp.309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm19, %ymm1	# _15386, _543, _1140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm0	#, _1140, tmp4806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _1140, tmp4807
	leaq	-512(%rax), %rdi	#, ivtmp.304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm0, %ymm1, %ymm1	# tmp4806, tmp4807, _1146
	movq	%rdi, -352(%rbp)	# ivtmp.304, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-464(%rbp), %ymm1, %ymm11	# %sfp, _1146, _1150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm27, %ymm0	# _1150, tmp4796, _1153
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm2	#, _1153, tmp4809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _1153, tmp4810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm0, %ymm0	# tmp4809, tmp4810, _1159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm0, %ymm14	# _15386, _1159, _1161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _1161, _1146, _1164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm29, %ymm14, %ymm14	# _1130, _1161, _928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-688(%rbp), %ymm14, %ymm4	# %sfp, _928, _932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm2	#, _1164, tmp4812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1164, tmp4813
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm1	# tmp4812, tmp4813, _1170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _1170, _1150, _1173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm31, %ymm1, %ymm1	# _876, _1170, _880
	vpxorq	%ymm11, %ymm0, %ymm0	# _1173, _1159, _1176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _834, _1173, _838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-752(%rbp), %ymm11, %ymm5	# %sfp, _838, _841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm2	#, _1176, tmp4815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _1176, tmp4816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm0, %ymm0	# tmp4815, tmp4816, _1182
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm2	#, _932, tmp4818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-656(%rbp), %ymm0, %ymm18	# %sfp, _1182, _772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _932, tmp4819
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm4, %ymm4	# tmp4818, tmp4819, _938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-848(%rbp), %ymm4, %ymm13	# %sfp, _938, _942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm29, %ymm7	# _942, _1130, _945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm2	#, _945, tmp4821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _945, tmp4822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm7, %ymm7	# tmp4821, tmp4822, _951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _951, _928, _953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _953, _938, _956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm2	#, _956, tmp4824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _956, tmp4825
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm4, %ymm4	# tmp4824, tmp4825, _962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _962, _942, _965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _965, _951, _968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm2	#, _968, tmp4827
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _968, tmp4828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm7, %ymm7	# tmp4827, tmp4828, _974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm2	#, _880, tmp4830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _880, tmp4831
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm1	# tmp4830, tmp4831, _886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-720(%rbp), %ymm1, %ymm16	# %sfp, _886, _890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-880(%rbp), %ymm16, %ymm3	# %sfp, _890, _893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm2	#, _893, tmp4833
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _893, tmp4834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm3, %ymm3	# tmp4833, tmp4834, _899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm31, %ymm25	# _899, _876, _901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _901, _886, _904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _974, _901, _1500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm2	#, _904, tmp4836
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _904, tmp4837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm1, %ymm1	# tmp4836, tmp4837, _910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _910, _890, _913
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _913, _899, _916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm2	#, _916, tmp4839
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _916, tmp4840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm3, %ymm3	# tmp4839, tmp4840, _922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm2	#, _841, tmp4842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _841, tmp4843
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm5, %ymm5	# tmp4842, tmp4843, _847
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-560(%rbp), %ymm5, %ymm15	# %sfp, _847, _849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm9	# _834, _849, _852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _922, _849, _1448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm2	#, _852, tmp4845
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _852, tmp4846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm9, %ymm9	# tmp4845, tmp4846, _858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _858, _838, _861
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _1500, _858, _1504
	vpxorq	%ymm11, %ymm5, %ymm5	# _861, _847, _864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm2	#, _864, tmp4848
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _864, tmp4849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm5, %ymm5	# tmp4848, tmp4849, _870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-816(%rbp), %ymm18, %ymm2	# %sfp, _772, _776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm17	#, _776, tmp4851
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _776, tmp4852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm2, %ymm2	# tmp4851, tmp4852, _782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-944(%rbp), %ymm2, %ymm17	# %sfp, _782, _786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _786, _1182, _789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _789, tmp4854
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _789, tmp4855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4854, tmp4855, _795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _795, _772, _797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _797, _782, _800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _870, _797, _1396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _800, tmp4857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _800, tmp4858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _1396, _962, _1400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4857, tmp4858, _806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _806, _786, _809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _1448, _806, _1452
	vpxorq	%ymm17, %ymm0, %ymm0	# _809, _795, _812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _812, tmp4860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _812, tmp4861
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4860, tmp4861, _818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _818, _953, _1552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _1552, _910, _1556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _1556, tmp4863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _1556, tmp4864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4863, tmp4864, _1562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _1562, _861, _1566
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _1566, _818, _1569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _1569, tmp4866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _1569, tmp4867
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4866, tmp4867, _1575
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _1575, _1552, _1577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _1577, _1562, _1580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _1580, tmp4869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1580, tmp4870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4869, tmp4870, _1586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _1586, _1566, _1589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _1589, _1575, _1592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _1592, tmp4872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _1592, tmp4873
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4872, tmp4873, _1598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _1504, tmp4875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _1504, tmp4876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4875, tmp4876, _1510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _1510, _809, _1514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _1514, _974, _1517
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _1517, tmp4878
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1517, tmp4879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4878, tmp4879, _1523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _1523, _1500, _1525
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _1525, _1510, _1528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _1528, tmp4881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _1528, tmp4882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4881, tmp4882, _1534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _1534, _1514, _1537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _1537, _1523, _1540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _1540, tmp4884
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1540, tmp4885
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4884, tmp4885, _1546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _1452, tmp4887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _1452, tmp4888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1546, _1577, _1344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4887, tmp4888, _1458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _1458, _965, _1462
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _1462, _922, _1465
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _1465, tmp4890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1465, tmp4891
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4890, tmp4891, _1471
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _1471, _1448, _1473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _1473, _1458, _1476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _1476, tmp4893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1476, tmp4894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4893, tmp4894, _1482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _1482, _1462, _1485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _1485, _1471, _1488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _1488, tmp4896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1488, tmp4897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4896, tmp4897, _1494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _1400, tmp4899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1400, tmp4900
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _1494, _1525, _1292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp4899, tmp4900, _1406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _1292, _1586, _1296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _1406, _913, _1410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _1410, _870, _1413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _1413, tmp4902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _1413, tmp4903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp4902, tmp4903, _1419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _1419, _1396, _1421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _1421, _1406, _1424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _1598, _1421, _1188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _1424, tmp4905
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1424, tmp4906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _1188, _1482, _1192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp4905, tmp4906, _1430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _1430, _1410, _1433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1344, _1430, _1348
	vpxorq	%ymm16, %ymm5, %ymm5	# _1433, _1419, _1436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _1436, tmp4908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _1436, tmp4909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp4908, tmp4909, _1442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _1348, tmp4911
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1348, tmp4912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _1442, _1473, _1240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp4911, tmp4912, _1354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _1240, _1534, _1244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _1354, _1485, _1358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _1358, _1546, _1361
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _1361, tmp4914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1361, tmp4915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4914, tmp4915, _1367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1367, _1344, _1369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1369, _1354, _1372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _1372, tmp4917
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1372, tmp4918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp4917, tmp4918, _1378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _1378, _1358, _1381
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _1381, _1367, _1384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _1384, tmp4920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1384, tmp4921
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4920, tmp4921, _1390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _1296, tmp4923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _1296, tmp4924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4923, tmp4924, _1302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _1302, _1433, _1306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1306, _1494, _1309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _1309, tmp4926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1309, tmp4927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4926, tmp4927, _1315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _1315, _1292, _1317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _1317, _1302, _1320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _1390, _1317, _1916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _1320, tmp4929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1320, tmp4930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4929, tmp4930, _1326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _1326, _1306, _1329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1329, _1315, _1332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _1332, tmp4932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1332, tmp4933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4932, tmp4933, _1338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _1244, tmp4935
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _1244, tmp4936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4935, tmp4936, _1250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _1250, _1589, _1254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _1254, _1442, _1257
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _1257, tmp4938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _1257, tmp4939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp4938, tmp4939, _1263
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _1263, _1240, _1265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _1265, _1250, _1268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _1338, _1265, _1864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _1268, tmp4941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _1268, tmp4942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4941, tmp4942, _1274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _1274, _1254, _1277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _1916, _1274, _1920
	vpxorq	%ymm11, %ymm5, %ymm5	# _1277, _1263, _1280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _1280, tmp4944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _1280, tmp4945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp4944, tmp4945, _1286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _1192, tmp4947
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _1192, tmp4948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4947, tmp4948, _1198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _1198, _1537, _1202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _1202, _1598, _1205
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _1205, tmp4950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _1205, tmp4951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4950, tmp4951, _1211
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _1211, _1188, _1213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _1213, _1198, _1216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _1286, _1213, _1812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _1216, tmp4953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1216, tmp4954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _1812, _1378, _1816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4953, tmp4954, _1222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _1222, _1202, _1225
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _1864, _1222, _1868
	vpxorq	%ymm17, %ymm0, %ymm0	# _1225, _1211, _1228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _1228, tmp4956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _1228, tmp4957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4956, tmp4957, _1234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _1234, _1369, _1968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _1968, _1326, _1972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _1972, tmp4959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _1972, tmp4960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4959, tmp4960, _1978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _1978, _1277, _1982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _1982, _1234, _1985
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _1985, tmp4962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _1985, tmp4963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4962, tmp4963, _1991
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _1991, _1968, _1993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _1993, _1978, _1996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _1996, tmp4965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1996, tmp4966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp4965, tmp4966, _2002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _2002, _1982, _2005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _2005, _1991, _2008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2008, tmp4968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2008, tmp4969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp4968, tmp4969, _2014
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _1920, tmp4971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _1920, tmp4972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4971, tmp4972, _1926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _1926, _1225, _1930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _1930, _1390, _1933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _1933, tmp4974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1933, tmp4975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4974, tmp4975, _1939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _1939, _1916, _1941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _1941, _1926, _1944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _1944, tmp4977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _1944, tmp4978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp4977, tmp4978, _1950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _1950, _1930, _1953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _1953, _1939, _1956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _1956, tmp4980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1956, tmp4981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp4980, tmp4981, _1962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _1868, tmp4983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _1868, tmp4984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1962, _1993, _1760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4983, tmp4984, _1874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _1874, _1381, _1878
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _1878, _1338, _1881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _1881, tmp4986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1881, tmp4987
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4986, tmp4987, _1887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _1887, _1864, _1889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _1889, _1874, _1892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _1892, tmp4989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1892, tmp4990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp4989, tmp4990, _1898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _1898, _1878, _1901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _1901, _1887, _1904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _1904, tmp4992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1904, tmp4993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp4992, tmp4993, _1910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _1816, tmp4995
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1816, tmp4996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _1910, _1941, _1708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp4995, tmp4996, _1822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _1708, _2002, _1712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _1822, _1329, _1826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _1826, _1286, _1829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _1829, tmp4998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _1829, tmp4999
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp4998, tmp4999, _1835
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _1835, _1812, _1837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _1837, _1822, _1840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2014, _1837, _1604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _1840, tmp5001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1840, tmp5002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _1604, _1898, _1608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5001, tmp5002, _1846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _1846, _1826, _1849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1760, _1846, _1764
	vpxorq	%ymm16, %ymm5, %ymm5	# _1849, _1835, _1852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _1852, tmp5004
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _1852, tmp5005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5004, tmp5005, _1858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _1764, tmp5007
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1764, tmp5008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _1858, _1889, _1656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5007, tmp5008, _1770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _1656, _1950, _1660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _1770, _1901, _1774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _1774, _1962, _1777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _1777, tmp5010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1777, tmp5011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5010, tmp5011, _1783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1783, _1760, _1785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1785, _1770, _1788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _1788, tmp5013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1788, tmp5014
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5013, tmp5014, _1794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _1794, _1774, _1797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _1797, _1783, _1800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _1800, tmp5016
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1800, tmp5017
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5016, tmp5017, _1806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _1712, tmp5019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _1712, tmp5020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5019, tmp5020, _1718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _1718, _1849, _1722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1722, _1910, _1725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _1725, tmp5022
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1725, tmp5023
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5022, tmp5023, _1731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _1731, _1708, _1733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _1733, _1718, _1736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _1806, _1733, _2332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _1736, tmp5025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1736, tmp5026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5025, tmp5026, _1742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _1742, _1722, _1745
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1745, _1731, _1748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _1748, tmp5028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1748, tmp5029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5028, tmp5029, _1754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _1660, tmp5031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _1660, tmp5032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5031, tmp5032, _1666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _1666, _2005, _1670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _1670, _1858, _1673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _1673, tmp5034
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _1673, tmp5035
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5034, tmp5035, _1679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _1679, _1656, _1681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _1681, _1666, _1684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _1754, _1681, _2280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _1684, tmp5037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _1684, tmp5038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5037, tmp5038, _1690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _1690, _1670, _1693
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _2332, _1690, _2336
	vpxorq	%ymm11, %ymm5, %ymm5	# _1693, _1679, _1696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _1696, tmp5040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _1696, tmp5041
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5040, tmp5041, _1702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _1608, tmp5043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _1608, tmp5044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5043, tmp5044, _1614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _1614, _1953, _1618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _1618, _2014, _1621
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _1621, tmp5046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _1621, tmp5047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5046, tmp5047, _1627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _1627, _1604, _1629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _1629, _1614, _1632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _1702, _1629, _2228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _1632, tmp5049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _1632, tmp5050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _2228, _1794, _2232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5049, tmp5050, _1638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _1638, _1618, _1641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _2280, _1638, _2284
	vpxorq	%ymm17, %ymm0, %ymm0	# _1641, _1627, _1644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _1644, tmp5052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _1644, tmp5053
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5052, tmp5053, _1650
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _1650, _1785, _2384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _2384, _1742, _2388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _2388, tmp5055
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _2388, tmp5056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5055, tmp5056, _2394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _2394, _1693, _2398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _2398, _1650, _2401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _2401, tmp5058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2401, tmp5059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5058, tmp5059, _2407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _2407, _2384, _2409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _2409, _2394, _2412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _2412, tmp5061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _2412, tmp5062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5061, tmp5062, _2418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _2418, _2398, _2421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _2421, _2407, _2424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2424, tmp5064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2424, tmp5065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5064, tmp5065, _2430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _2336, tmp5067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _2336, tmp5068
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5067, tmp5068, _2342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _2342, _1641, _2346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _2346, _1806, _2349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _2349, tmp5070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2349, tmp5071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5070, tmp5071, _2355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _2355, _2332, _2357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _2357, _2342, _2360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _2360, tmp5073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _2360, tmp5074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5073, tmp5074, _2366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _2366, _2346, _2369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _2369, _2355, _2372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _2372, tmp5076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _2372, tmp5077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5076, tmp5077, _2378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _2284, tmp5079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _2284, tmp5080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _2378, _2409, _2176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5079, tmp5080, _2290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _2290, _1797, _2294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _2294, _1754, _2297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _2297, tmp5082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2297, tmp5083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5082, tmp5083, _2303
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _2303, _2280, _2305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _2305, _2290, _2308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _2308, tmp5085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _2308, tmp5086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5085, tmp5086, _2314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _2314, _2294, _2317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _2317, _2303, _2320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _2320, tmp5088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2320, tmp5089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5088, tmp5089, _2326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _2232, tmp5091
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _2232, tmp5092
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _2326, _2357, _2124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5091, tmp5092, _2238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2124, _2418, _2128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _2238, _1745, _2242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _2242, _1702, _2245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _2245, tmp5094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2245, tmp5095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5094, tmp5095, _2251
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _2251, _2228, _2253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _2253, _2238, _2256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2430, _2253, _2020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _2256, tmp5097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _2256, tmp5098
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2020, _2314, _2024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5097, tmp5098, _2262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _2262, _2242, _2265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _2176, _2262, _2180
	vpxorq	%ymm16, %ymm5, %ymm5	# _2265, _2251, _2268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _2268, tmp5100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2268, tmp5101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5100, tmp5101, _2274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _2180, tmp5103
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _2180, tmp5104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _2274, _2305, _2072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5103, tmp5104, _2186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2072, _2366, _2076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _2186, _2317, _2190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _2190, _2378, _2193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _2193, tmp5106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2193, tmp5107
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5106, tmp5107, _2199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _2199, _2176, _2201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _2201, _2186, _2204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _2204, tmp5109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _2204, tmp5110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5109, tmp5110, _2210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _2210, _2190, _2213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _2213, _2199, _2216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _2216, tmp5112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _2216, tmp5113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5112, tmp5113, _2222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _2128, tmp5115
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _2128, tmp5116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5115, tmp5116, _2134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2134, _2265, _2138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2138, _2326, _2141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _2141, tmp5118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2141, tmp5119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5118, tmp5119, _2147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _2147, _2124, _2149
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2149, _2134, _2152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _2222, _2149, _2748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _2152, tmp5121
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _2152, tmp5122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5121, tmp5122, _2158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2158, _2138, _2161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2161, _2147, _2164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _2164, tmp5124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2164, tmp5125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5124, tmp5125, _2170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _2076, tmp5127
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _2076, tmp5128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5127, tmp5128, _2082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2082, _2421, _2086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _2086, _2274, _2089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _2089, tmp5130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2089, tmp5131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5130, tmp5131, _2095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _2095, _2072, _2097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2097, _2082, _2100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _2170, _2097, _2696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _2100, tmp5133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _2100, tmp5134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5133, tmp5134, _2106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2106, _2086, _2109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _2748, _2106, _2752
	vpxorq	%ymm11, %ymm5, %ymm5	# _2109, _2095, _2112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _2112, tmp5136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2112, tmp5137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5136, tmp5137, _2118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _2024, tmp5139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _2024, tmp5140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5139, tmp5140, _2030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2030, _2369, _2034
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _2034, _2430, _2037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _2037, tmp5142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2037, tmp5143
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5142, tmp5143, _2043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2043, _2020, _2045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2045, _2030, _2048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _2118, _2045, _2644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _2048, tmp5145
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _2048, tmp5146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _2644, _2210, _2648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5145, tmp5146, _2054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2054, _2034, _2057
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _2696, _2054, _2700
	vpxorq	%ymm17, %ymm0, %ymm0	# _2057, _2043, _2060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2060, tmp5148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2060, tmp5149
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5148, tmp5149, _2066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _2066, _2201, _2800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _2800, _2158, _2804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _2804, tmp5151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _2804, tmp5152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5151, tmp5152, _2810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _2810, _2109, _2814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _2814, _2066, _2817
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _2817, tmp5154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2817, tmp5155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5154, tmp5155, _2823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _2823, _2800, _2825
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _2825, _2810, _2828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _2828, tmp5157
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _2828, tmp5158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5157, tmp5158, _2834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _2834, _2814, _2837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _2837, _2823, _2840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2840, tmp5160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2840, tmp5161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5160, tmp5161, _2846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _2752, tmp5163
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _2752, tmp5164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5163, tmp5164, _2758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _2758, _2057, _2762
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _2762, _2222, _2765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _2765, tmp5166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2765, tmp5167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5166, tmp5167, _2771
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _2771, _2748, _2773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _2773, _2758, _2776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _2776, tmp5169
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _2776, tmp5170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5169, tmp5170, _2782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _2782, _2762, _2785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _2785, _2771, _2788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _2788, tmp5172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _2788, tmp5173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5172, tmp5173, _2794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _2700, tmp5175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _2700, tmp5176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _2794, _2825, _2592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5175, tmp5176, _2706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _2706, _2213, _2710
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _2710, _2170, _2713
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _2713, tmp5178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2713, tmp5179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5178, tmp5179, _2719
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _2719, _2696, _2721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _2721, _2706, _2724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _2724, tmp5181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _2724, tmp5182
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5181, tmp5182, _2730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _2730, _2710, _2733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _2733, _2719, _2736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _2736, tmp5184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2736, tmp5185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5184, tmp5185, _2742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _2648, tmp5187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _2648, tmp5188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _2742, _2773, _2540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5187, tmp5188, _2654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2540, _2834, _2544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _2654, _2161, _2658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _2658, _2118, _2661
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _2661, tmp5190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2661, tmp5191
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5190, tmp5191, _2667
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _2667, _2644, _2669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _2669, _2654, _2672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2846, _2669, _2436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _2672, tmp5193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _2672, tmp5194
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2436, _2730, _2440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5193, tmp5194, _2678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _2678, _2658, _2681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _2592, _2678, _2596
	vpxorq	%ymm16, %ymm5, %ymm5	# _2681, _2667, _2684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _2684, tmp5196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2684, tmp5197
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5196, tmp5197, _2690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _2596, tmp5199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _2596, tmp5200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _2690, _2721, _2488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5199, tmp5200, _2602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2488, _2782, _2492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _2602, _2733, _2606
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _2606, _2794, _2609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _2609, tmp5202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2609, tmp5203
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5202, tmp5203, _2615
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _2615, _2592, _2617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _2617, _2602, _2620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _2620, tmp5205
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _2620, tmp5206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5205, tmp5206, _2626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _2626, _2606, _2629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _2629, _2615, _2632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _2632, tmp5208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _2632, tmp5209
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5208, tmp5209, _2638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _2544, tmp5211
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _2544, tmp5212
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5211, tmp5212, _2550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2550, _2681, _2554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2554, _2742, _2557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _2557, tmp5214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2557, tmp5215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5214, tmp5215, _2563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _2563, _2540, _2565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2565, _2550, _2568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _2638, _2565, _3164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _2568, tmp5217
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _2568, tmp5218
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5217, tmp5218, _2574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2574, _2554, _2577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2577, _2563, _2580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _2580, tmp5220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2580, tmp5221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5220, tmp5221, _2586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _2492, tmp5223
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _2492, tmp5224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5223, tmp5224, _2498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2498, _2837, _2502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _2502, _2690, _2505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _2505, tmp5226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2505, tmp5227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5226, tmp5227, _2511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _2511, _2488, _2513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2513, _2498, _2516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _2586, _2513, _3112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _2516, tmp5229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _2516, tmp5230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5229, tmp5230, _2522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2522, _2502, _2525
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _3164, _2522, _3168
	vpxorq	%ymm11, %ymm5, %ymm5	# _2525, _2511, _2528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _2528, tmp5232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2528, tmp5233
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5232, tmp5233, _2534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _2440, tmp5235
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _2440, tmp5236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5235, tmp5236, _2446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2446, _2785, _2450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _2450, _2846, _2453
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _2453, tmp5238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2453, tmp5239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5238, tmp5239, _2459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2459, _2436, _2461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2461, _2446, _2464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _2534, _2461, _3060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _2464, tmp5241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _2464, tmp5242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3060, _2626, _3064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5241, tmp5242, _2470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2470, _2450, _2473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3112, _2470, _3116
	vpxorq	%ymm17, %ymm0, %ymm0	# _2473, _2459, _2476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2476, tmp5244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2476, tmp5245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5244, tmp5245, _2482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _2482, _2617, _3216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _3216, _2574, _3220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _3220, tmp5247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _3220, tmp5248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5247, tmp5248, _3226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _3226, _2525, _3230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _3230, _2482, _3233
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _3233, tmp5250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3233, tmp5251
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5250, tmp5251, _3239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _3239, _3216, _3241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _3241, _3226, _3244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _3244, tmp5253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _3244, tmp5254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5253, tmp5254, _3250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _3250, _3230, _3253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _3253, _3239, _3256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _3256, tmp5256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3256, tmp5257
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5256, tmp5257, _3262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _3168, tmp5259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _3168, tmp5260
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5259, tmp5260, _3174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _3174, _2473, _3178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _3178, _2638, _3181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _3181, tmp5262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3181, tmp5263
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5262, tmp5263, _3187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _3187, _3164, _3189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _3189, _3174, _3192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _3192, tmp5265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _3192, tmp5266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5265, tmp5266, _3198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _3198, _3178, _3201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _3201, _3187, _3204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _3204, tmp5268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3204, tmp5269
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5268, tmp5269, _3210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _3116, tmp5271
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _3116, tmp5272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _3210, _3241, _3008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5271, tmp5272, _3122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3122, _2629, _3126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3126, _2586, _3129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _3129, tmp5274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3129, tmp5275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5274, tmp5275, _3135
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3135, _3112, _3137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3137, _3122, _3140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _3140, tmp5277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _3140, tmp5278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5277, tmp5278, _3146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3146, _3126, _3149
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3149, _3135, _3152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _3152, tmp5280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3152, tmp5281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5280, tmp5281, _3158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3064, tmp5283
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3064, tmp5284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _3158, _3189, _2956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5283, tmp5284, _3070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2956, _3250, _2960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3070, _2577, _3074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _3074, _2534, _3077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _3077, tmp5286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3077, tmp5287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5286, tmp5287, _3083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _3083, _3060, _3085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3085, _3070, _3088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _3262, _3085, _2852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3088, tmp5289
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3088, tmp5290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2852, _3146, _2856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5289, tmp5290, _3094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3094, _3074, _3097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3008, _3094, _3012
	vpxorq	%ymm16, %ymm5, %ymm5	# _3097, _3083, _3100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _3100, tmp5292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3100, tmp5293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5292, tmp5293, _3106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3012, tmp5295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3012, tmp5296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _3106, _3137, _2904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5295, tmp5296, _3018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2904, _3198, _2908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3018, _3149, _3022
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3022, _3210, _3025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _3025, tmp5298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3025, tmp5299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5298, tmp5299, _3031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _3031, _3008, _3033
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3033, _3018, _3036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3036, tmp5301
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3036, tmp5302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5301, tmp5302, _3042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3042, _3022, _3045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3045, _3031, _3048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _3048, tmp5304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3048, tmp5305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5304, tmp5305, _3054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _2960, tmp5307
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _2960, tmp5308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5307, tmp5308, _2966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2966, _3097, _2970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2970, _3158, _2973
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _2973, tmp5310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2973, tmp5311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5310, tmp5311, _2979
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _2979, _2956, _2981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _2981, _2966, _2984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _3054, _2981, _3580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _2984, tmp5313
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _2984, tmp5314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5313, tmp5314, _2990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _2990, _2970, _2993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _2993, _2979, _2996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _2996, tmp5316
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2996, tmp5317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5316, tmp5317, _3002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _2908, tmp5319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _2908, tmp5320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5319, tmp5320, _2914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2914, _3253, _2918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _2918, _3106, _2921
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _2921, tmp5322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2921, tmp5323
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5322, tmp5323, _2927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _2927, _2904, _2929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _2929, _2914, _2932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3002, _2929, _3528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _2932, tmp5325
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _2932, tmp5326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5325, tmp5326, _2938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _2938, _2918, _2941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _3580, _2938, _3584
	vpxorq	%ymm11, %ymm5, %ymm5	# _2941, _2927, _2944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _2944, tmp5328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2944, tmp5329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5328, tmp5329, _2950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _2856, tmp5331
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _2856, tmp5332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5331, tmp5332, _2862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2862, _3201, _2866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _2866, _3262, _2869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _2869, tmp5334
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2869, tmp5335
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5334, tmp5335, _2875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _2875, _2852, _2877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _2877, _2862, _2880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _2950, _2877, _3476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _2880, tmp5337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _2880, tmp5338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3476, _3042, _3480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5337, tmp5338, _2886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _2886, _2866, _2889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3528, _2886, _3532
	vpxorq	%ymm17, %ymm0, %ymm0	# _2889, _2875, _2892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _2892, tmp5340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2892, tmp5341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5340, tmp5341, _2898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _2898, _3033, _3632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _3632, _2990, _3636
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _3636, tmp5343
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _3636, tmp5344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5343, tmp5344, _3642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _3642, _2941, _3646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _3646, _2898, _3649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _3649, tmp5346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3649, tmp5347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5346, tmp5347, _3655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _3655, _3632, _3657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _3657, _3642, _3660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _3660, tmp5349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _3660, tmp5350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5349, tmp5350, _3666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _3666, _3646, _3669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _3669, _3655, _3672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _3672, tmp5352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3672, tmp5353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5352, tmp5353, _3678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _3584, tmp5355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _3584, tmp5356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5355, tmp5356, _3590
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _3590, _2889, _3594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _3594, _3054, _3597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _3597, tmp5358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3597, tmp5359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5358, tmp5359, _3603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _3603, _3580, _3605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _3605, _3590, _3608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _3608, tmp5361
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _3608, tmp5362
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5361, tmp5362, _3614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _3614, _3594, _3617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _3617, _3603, _3620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _3620, tmp5364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3620, tmp5365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5364, tmp5365, _3626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _3532, tmp5367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _3532, tmp5368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _3626, _3657, _3424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5367, tmp5368, _3538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3538, _3045, _3542
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3542, _3002, _3545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _3545, tmp5370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3545, tmp5371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5370, tmp5371, _3551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3551, _3528, _3553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3553, _3538, _3556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _3556, tmp5373
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _3556, tmp5374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5373, tmp5374, _3562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3562, _3542, _3565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3565, _3551, _3568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _3568, tmp5376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3568, tmp5377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5376, tmp5377, _3574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3480, tmp5379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3480, tmp5380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _3574, _3605, _3372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5379, tmp5380, _3486
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _3372, _3666, _3376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3486, _2993, _3490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _3490, _2950, _3493
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _3493, tmp5382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3493, tmp5383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5382, tmp5383, _3499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _3499, _3476, _3501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3501, _3486, _3504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _3678, _3501, _3268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3504, tmp5385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3504, tmp5386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _3268, _3562, _3272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5385, tmp5386, _3510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3510, _3490, _3513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3424, _3510, _3428
	vpxorq	%ymm16, %ymm5, %ymm5	# _3513, _3499, _3516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _3516, tmp5388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3516, tmp5389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5388, tmp5389, _3522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3428, tmp5391
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3428, tmp5392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _3522, _3553, _3320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5391, tmp5392, _3434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _3320, _3614, _3324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3434, _3565, _3438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3438, _3626, _3441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _3441, tmp5394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3441, tmp5395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5394, tmp5395, _3447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _3447, _3424, _3449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3449, _3434, _3452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3452, tmp5397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3452, tmp5398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5397, tmp5398, _3458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3458, _3438, _3461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3461, _3447, _3464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _3464, tmp5400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3464, tmp5401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5400, tmp5401, _3470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _3376, tmp5403
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _3376, tmp5404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5403, tmp5404, _3382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _3382, _3513, _3386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _3386, _3574, _3389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _3389, tmp5406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3389, tmp5407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5406, tmp5407, _3395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _3395, _3372, _3397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _3397, _3382, _3400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _3470, _3397, _3996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _3400, tmp5409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _3400, tmp5410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5409, tmp5410, _3406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _3406, _3386, _3409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _3409, _3395, _3412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _3412, tmp5412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3412, tmp5413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5412, tmp5413, _3418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _3324, tmp5415
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _3324, tmp5416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5415, tmp5416, _3330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _3330, _3669, _3334
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _3334, _3522, _3337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _3337, tmp5418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3337, tmp5419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5418, tmp5419, _3343
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _3343, _3320, _3345
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _3345, _3330, _3348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3418, _3345, _3944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _3348, tmp5421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _3348, tmp5422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5421, tmp5422, _3354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _3354, _3334, _3357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _3996, _3354, _4000
	vpxorq	%ymm11, %ymm5, %ymm5	# _3357, _3343, _3360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _3360, tmp5424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3360, tmp5425
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5424, tmp5425, _3366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _3272, tmp5427
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _3272, tmp5428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5427, tmp5428, _3278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _3278, _3617, _3282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _3282, _3678, _3285
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _3285, tmp5430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3285, tmp5431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5430, tmp5431, _3291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _3291, _3268, _3293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _3293, _3278, _3296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _3366, _3293, _3892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _3296, tmp5433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _3296, tmp5434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3892, _3458, _3896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5433, tmp5434, _3302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _3302, _3282, _3305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3944, _3302, _3948
	vpxorq	%ymm17, %ymm0, %ymm0	# _3305, _3291, _3308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _3308, tmp5436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3308, tmp5437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5436, tmp5437, _3314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _3314, _3449, _4048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4048, _3406, _4052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _4052, tmp5439
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _4052, tmp5440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5439, tmp5440, _4058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4058, _3357, _4062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4062, _3314, _4065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4065, tmp5442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4065, tmp5443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5442, tmp5443, _4071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4071, _4048, _4073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4073, _4058, _4076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _4076, tmp5445
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _4076, tmp5446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5445, tmp5446, _4082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4082, _4062, _4085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4085, _4071, _4088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _4088, tmp5448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4088, tmp5449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5448, tmp5449, _4094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _4000, tmp5451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _4000, tmp5452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5451, tmp5452, _4006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4006, _3305, _4010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4010, _3470, _4013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _4013, tmp5454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4013, tmp5455
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5454, tmp5455, _4019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _4019, _3996, _4021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _4021, _4006, _4024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _4024, tmp5457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _4024, tmp5458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5457, tmp5458, _4030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4030, _4010, _4033
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4033, _4019, _4036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _4036, tmp5460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4036, tmp5461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5460, tmp5461, _4042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _3948, tmp5463
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _3948, tmp5464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _4042, _4073, _3840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5463, tmp5464, _3954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3954, _3461, _3958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3958, _3418, _3961
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _3961, tmp5466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3961, tmp5467
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5466, tmp5467, _3967
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3967, _3944, _3969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _3969, _3954, _3972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _3972, tmp5469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _3972, tmp5470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5469, tmp5470, _3978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3978, _3958, _3981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _3981, _3967, _3984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _3984, tmp5472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3984, tmp5473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5472, tmp5473, _3990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3896, tmp5475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3896, tmp5476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _3990, _4021, _3788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5475, tmp5476, _3902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _3788, _4082, _3792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3902, _3409, _3906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _3906, _3366, _3909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _3909, tmp5478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3909, tmp5479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5478, tmp5479, _3915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _3915, _3892, _3917
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _3917, _3902, _3920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _4094, _3917, _3684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3920, tmp5481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3920, tmp5482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _3684, _3978, _3688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5481, tmp5482, _3926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _3926, _3906, _3929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3840, _3926, _3844
	vpxorq	%ymm16, %ymm5, %ymm5	# _3929, _3915, _3932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _3932, tmp5484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3932, tmp5485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5484, tmp5485, _3938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _3844, tmp5487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _3844, tmp5488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _3938, _3969, _3736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5487, tmp5488, _3850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _3736, _4030, _3740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3850, _3981, _3854
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3854, _4042, _3857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _3857, tmp5490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3857, tmp5491
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5490, tmp5491, _3863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _3863, _3840, _3865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _3865, _3850, _3868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _3868, tmp5493
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _3868, tmp5494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5493, tmp5494, _3874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _3874, _3854, _3877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _3877, _3863, _3880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _3880, tmp5496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3880, tmp5497
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5496, tmp5497, _3886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _3792, tmp5499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _3792, tmp5500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5499, tmp5500, _3798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _3798, _3929, _3802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _3802, _3990, _3805
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _3805, tmp5502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3805, tmp5503
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5502, tmp5503, _3811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _3811, _3788, _3813
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _3813, _3798, _3816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _3886, _3813, _4412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _3816, tmp5505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _3816, tmp5506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5505, tmp5506, _3822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _3822, _3802, _3825
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _3825, _3811, _3828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _3828, tmp5508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3828, tmp5509
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5508, tmp5509, _3834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _3740, tmp5511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _3740, tmp5512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5511, tmp5512, _3746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _3746, _4085, _3750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _3750, _3938, _3753
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _3753, tmp5514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3753, tmp5515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5514, tmp5515, _3759
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _3759, _3736, _3761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _3761, _3746, _3764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _3834, _3761, _4360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _3764, tmp5517
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _3764, tmp5518
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5517, tmp5518, _3770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _3770, _3750, _3773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _4412, _3770, _4416
	vpxorq	%ymm11, %ymm5, %ymm5	# _3773, _3759, _3776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _3776, tmp5520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3776, tmp5521
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5520, tmp5521, _3782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _3688, tmp5523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _3688, tmp5524
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5523, tmp5524, _3694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _3694, _4033, _3698
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _3698, _4094, _3701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _3701, tmp5526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3701, tmp5527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5526, tmp5527, _3707
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _3707, _3684, _3709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _3709, _3694, _3712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _3782, _3709, _4308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _3712, tmp5529
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _3712, tmp5530
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _4308, _3874, _4312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5529, tmp5530, _3718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _3718, _3698, _3721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _4360, _3718, _4364
	vpxorq	%ymm17, %ymm0, %ymm0	# _3721, _3707, _3724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _3724, tmp5532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3724, tmp5533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5532, tmp5533, _3730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _3730, _3865, _4464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4464, _3822, _4468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _4468, tmp5535
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _4468, tmp5536
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5535, tmp5536, _4474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4474, _3773, _4478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4478, _3730, _4481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4481, tmp5538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4481, tmp5539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5538, tmp5539, _4487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4487, _4464, _4489
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4489, _4474, _4492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _4492, tmp5541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _4492, tmp5542
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5541, tmp5542, _4498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4498, _4478, _4501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4501, _4487, _4504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _4504, tmp5544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4504, tmp5545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5544, tmp5545, _4510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _4416, tmp5547
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _4416, tmp5548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5547, tmp5548, _4422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4422, _3721, _4426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4426, _3886, _4429
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _4429, tmp5550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4429, tmp5551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5550, tmp5551, _4435
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _4435, _4412, _4437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _4437, _4422, _4440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _4440, tmp5553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _4440, tmp5554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5553, tmp5554, _4446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4446, _4426, _4449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4449, _4435, _4452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _4452, tmp5556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4452, tmp5557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5556, tmp5557, _4458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _4364, tmp5559
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _4364, tmp5560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _4458, _4489, _4256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5559, tmp5560, _4370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _4370, _3877, _4374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4374, _3834, _4377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4377, tmp5562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4377, tmp5563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5562, tmp5563, _4383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _4383, _4360, _4385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _4385, _4370, _4388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _4388, tmp5565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _4388, tmp5566
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5565, tmp5566, _4394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _4394, _4374, _4397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4397, _4383, _4400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _4400, tmp5568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4400, tmp5569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5568, tmp5569, _4406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _4312, tmp5571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _4312, tmp5572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _4406, _4437, _4204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5571, tmp5572, _4318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _4204, _4498, _4208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _4318, _3825, _4322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _4322, _3782, _4325
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _4325, tmp5574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _4325, tmp5575
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5574, tmp5575, _4331
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _4331, _4308, _4333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _4333, _4318, _4336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _4510, _4333, _4100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _4336, tmp5577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _4336, tmp5578
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _4100, _4394, _4104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5577, tmp5578, _4342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _4342, _4322, _4345
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _4256, _4342, _4260
	vpxorq	%ymm16, %ymm5, %ymm5	# _4345, _4331, _4348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _4348, tmp5580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4348, tmp5581
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5580, tmp5581, _4354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _4260, tmp5583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _4260, tmp5584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _4354, _4385, _4152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5583, tmp5584, _4266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _4152, _4446, _4156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _4266, _4397, _4270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _4270, _4458, _4273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _4273, tmp5586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4273, tmp5587
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5586, tmp5587, _4279
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _4279, _4256, _4281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _4281, _4266, _4284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _4284, tmp5589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _4284, tmp5590
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5589, tmp5590, _4290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _4290, _4270, _4293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _4293, _4279, _4296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _4296, tmp5592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4296, tmp5593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5592, tmp5593, _4302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _4208, tmp5595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _4208, tmp5596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5595, tmp5596, _4214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _4214, _4345, _4218
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _4218, _4406, _4221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4221, tmp5598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4221, tmp5599
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5598, tmp5599, _4227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _4227, _4204, _4229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _4229, _4214, _4232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _4302, _4229, _4828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _4232, tmp5601
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _4232, tmp5602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5601, tmp5602, _4238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _4238, _4218, _4241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _4241, _4227, _4244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _4244, tmp5604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4244, tmp5605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5604, tmp5605, _4250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _4156, tmp5607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _4156, tmp5608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5607, tmp5608, _4162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _4162, _4501, _4166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4166, _4354, _4169
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _4169, tmp5610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _4169, tmp5611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5610, tmp5611, _4175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _4175, _4152, _4177
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _4177, _4162, _4180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _4250, _4177, _4776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _4180, tmp5613
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _4180, tmp5614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5613, tmp5614, _4186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _4186, _4166, _4189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _4828, _4186, _4832
	vpxorq	%ymm11, %ymm5, %ymm5	# _4189, _4175, _4192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _4192, tmp5616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4192, tmp5617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5616, tmp5617, _4198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _4104, tmp5619
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _4104, tmp5620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5619, tmp5620, _4110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _4110, _4449, _4114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _4114, _4510, _4117
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4117, tmp5622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4117, tmp5623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5622, tmp5623, _4123
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _4123, _4100, _4125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _4125, _4110, _4128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _4198, _4125, _4724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _4128, tmp5625
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _4128, tmp5626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _4724, _4290, _4728
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5625, tmp5626, _4134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _4134, _4114, _4137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _4776, _4134, _4780
	vpxorq	%ymm17, %ymm0, %ymm0	# _4137, _4123, _4140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _4140, tmp5628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4140, tmp5629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5628, tmp5629, _4146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4146, _4281, _4880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4880, _4238, _4884
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _4884, tmp5631
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _4884, tmp5632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5631, tmp5632, _4890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4890, _4189, _4894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4894, _4146, _4897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4897, tmp5634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4897, tmp5635
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5634, tmp5635, _4903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4903, _4880, _4905
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm1, %ymm1	# _4905, _4890, _4908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _4908, tmp5637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _4908, tmp5638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5637, tmp5638, _4914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4914, _4894, _4917
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm0, %ymm0	# _4917, _4903, _4920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _4920, tmp5640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4920, tmp5641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5640, tmp5641, _4926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _4832, tmp5643
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _4832, tmp5644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5643, tmp5644, _4838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4838, _4137, _4842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4842, _4302, _4845
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _4845, tmp5646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4845, tmp5647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5646, tmp5647, _4851
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm25, %ymm25	# _4851, _4828, _4853
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm9, %ymm9	# _4853, _4838, _4856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _4856, tmp5649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _4856, tmp5650
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5649, tmp5650, _4862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm17, %ymm17	# _4862, _4842, _4865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm7, %ymm7	# _4865, _4851, _4868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm20	#, _4868, tmp5652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4868, tmp5653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5652, tmp5653, _4874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _4780, tmp5655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _4780, tmp5656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _4874, _4905, _4672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5655, tmp5656, _4786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _4786, _4293, _4790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4790, _4250, _4793
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4793, tmp5658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4793, tmp5659
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5658, tmp5659, _4799
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _4799, _4776, _4801
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm2, %ymm2	# _4801, _4786, _4804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _4804, tmp5661
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _4804, tmp5662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5661, tmp5662, _4810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _4810, _4790, _4813
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4813, _4799, _4816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _4816, tmp5664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4816, tmp5665
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5664, tmp5665, _4822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _4728, tmp5667
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _4728, tmp5668
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _4822, _4853, _4620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5667, tmp5668, _4734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _4620, _4914, _4624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _4734, _4241, _4738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm5, %ymm5	# _4738, _4198, _4741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _4741, tmp5670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _4741, tmp5671
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5670, tmp5671, _4747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm18, %ymm18	# _4747, _4724, _4749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm4, %ymm4	# _4749, _4734, _4752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _4926, _4749, _4516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _4752, tmp5673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _4752, tmp5674
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _4516, _4810, _4520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5673, tmp5674, _4758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm16, %ymm16	# _4758, _4738, _4761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _4672, _4758, _4676
	vpxorq	%ymm16, %ymm5, %ymm5	# _4761, _4747, _4764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm20	#, _4764, tmp5676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4764, tmp5677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5676, tmp5677, _4770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm20	#, _4676, tmp5679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _4676, tmp5680
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _4770, _4801, _4568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5679, tmp5680, _4682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _4568, _4862, _4572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _4682, _4813, _4686
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _4686, _4874, _4689
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm20	#, _4689, tmp5682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4689, tmp5683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm7, %ymm7	# tmp5682, tmp5683, _4695
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _4695, _4672, _4697
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _4697, _4682, _4700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1296(%rbp), %ymm14, %ymm14	# %sfp, _4697, _548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm20	#, _4700, tmp5685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _4700, tmp5686
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm4, %ymm4	# tmp5685, tmp5686, _4706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm20	#, _4624, tmp5692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm1	#, _4624, tmp5693
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# _4706, _4686, _4709
	vpaddd	-1168(%rbp), %ymm4, %ymm4	# %sfp, _4706, _607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5692, tmp5693, _4630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm7, %ymm7	# _4709, _4695, _4712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-784(%rbp), %ymm13, %ymm13	# %sfp, _4709, _588
	vpaddd	%ymm1, %ymm16, %ymm16	# _4630, _4761, _4634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm24	#, _4712, tmp5689
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _4634, _4822, _4637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4712, tmp5690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4637, tmp5695
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4637, tmp5696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm24, %ymm7, %ymm7	# tmp5689, tmp5690, _4718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1008(%rbp), %ymm7, %ymm7	# %sfp, _4718, _568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp5695, tmp5696, _4643
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm25, %ymm25	# _4643, _4620, _4645
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm1, %ymm1	# _4645, _4630, _4648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1200(%rbp), %ymm25, %ymm25	# %sfp, _4645, _552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm20	#, _4648, tmp5698
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _4648, tmp5699
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp5698, tmp5699, _4654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm9, %ymm20	#, _4572, tmp5705
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm9, %ymm9	#, _4572, tmp5706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm16, %ymm16	# _4654, _4634, _4657
	vpaddd	%ymm1, %ymm19, %ymm19	# _4654, _543, _595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5705, tmp5706, _4578
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _4657, _4643, _4660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-624(%rbp), %ymm16, %ymm16	# %sfp, _4657, _592
	vpaddd	%ymm9, %ymm11, %ymm11	# _4578, _4917, _4582
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm21	#, _4660, tmp5702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4582, _4770, _4585
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4660, tmp5703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm20	#, _4585, tmp5708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _4585, tmp5709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm21, %ymm3, %ymm3	# tmp5702, tmp5703, _4666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1040(%rbp), %ymm3, %ymm3	# %sfp, _4666, _572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm5, %ymm5	# tmp5708, tmp5709, _4591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# _4591, _4568, _4593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm9, %ymm9	# _4593, _4578, _4596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1232(%rbp), %ymm15, %ymm15	# %sfp, _4593, _556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm9, %ymm20	#, _4596, tmp5711
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm9, %ymm9	#, _4596, tmp5712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm9, %ymm9	# tmp5711, tmp5712, _4602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm2, %ymm20	#, _4520, tmp5718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm2, %ymm2	#, _4520, tmp5719
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm11, %ymm11	# _4602, _4582, _4605
	vpaddd	-1104(%rbp), %ymm9, %ymm9	# %sfp, _4602, _599
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5718, tmp5719, _4526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4605, _4591, _4608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-464(%rbp), %ymm11, %ymm11	# %sfp, _4605, _580
	vpaddd	%ymm2, %ymm17, %ymm17	# _4526, _4865, _4530
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm22	#, _4608, tmp5715
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm9, %ymm19, %ymm1	# _599, _595, tmp5788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _4530, _4926, _4533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4608, tmp5716
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm9, %ymm19, %ymm19	# _599, _595, tmp5789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4533, tmp5721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4533, tmp5722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm22, %ymm5, %ymm5	# tmp5715, tmp5716, _4614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1072(%rbp), %ymm5, %ymm5	# %sfp, _4614, _576
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp5721, tmp5722, _4539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm18, %ymm18	# _4539, _4516, _4541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm2, %ymm2	# _4541, _4526, _4544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1264(%rbp), %ymm18, %ymm18	# %sfp, _4541, _560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm2, %ymm20	#, _4544, tmp5724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm2, %ymm2	#, _4544, tmp5725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp5724, tmp5725, _4550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm25, %ymm14, %ymm20	# _552, _548, tmp5738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm25, %ymm14, %ymm14	# _552, _548, tmp5739
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm17, %ymm17	# _4550, _4530, _4553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm18, %ymm15, %ymm25	# _560, _556, tmp5748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm18, %ymm15, %ymm15	# _560, _556, tmp5749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-1136(%rbp), %ymm2, %ymm2	# %sfp, _4550, _603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm17, %ymm0, %ymm0	# _4553, _4539, _4556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	-912(%rbp), %ymm17, %ymm17	# %sfp, _4553, _584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm23	#, _4556, tmp5728
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4556, tmp5729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm0, %ymm0	# tmp5728, tmp5729, _4562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm4, %ymm2, %ymm9	# _607, _603, tmp5792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm4, %ymm2, %ymm2	# _607, _603, tmp5793
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm27, %ymm0	# _4562, tmp4796, _564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm0, %ymm18	# _568, _564, tmp5754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm7, %ymm0, %ymm0	# _568, _564, tmp5755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm5, %ymm3, %ymm7	# _576, _572, tmp5760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm5, %ymm3, %ymm3	# _576, _572, tmp5761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm25, %ymm20, %ymm5	# tmp5748, tmp5738, tmp5762
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm25, %ymm20, %ymm25	# tmp5748, tmp5738, tmp5763
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm15, %ymm14, %ymm20	# tmp5749, tmp5739, tmp5764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm15, %ymm14, %ymm15	# tmp5749, tmp5739, tmp5765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm7, %ymm18, %ymm14	# tmp5760, tmp5754, tmp5766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm7, %ymm18, %ymm18	# tmp5760, tmp5754, tmp5767
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm3, %ymm0, %ymm7	# tmp5761, tmp5755, tmp5768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm3, %ymm0, %ymm3	# tmp5761, tmp5755, tmp5769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm14, %ymm5, %ymm0	#, tmp5766, tmp5762, tmp5770
	vperm2i128	$49, %ymm14, %ymm5, %ymm14	#, tmp5766, tmp5762, tmp5771
	vmovdqa64	%ymm25, %ymm5	# tmp5763, tmp5763
	vmovdqa64	%ymm0, %ymm23	# tmp5770, tmp5770
	vmovdqa64	%ymm18, %ymm0	# tmp5767, tmp5767
	vperm2i128	$32, %ymm0, %ymm5, %ymm5	#, tmp5767, tmp5763, tmp5772
	vmovdqa64	%ymm25, %ymm0	# tmp5763, tmp5763
	vmovdqa64	%ymm5, %ymm24	# tmp5772, tmp5772
	vmovdqa64	%ymm18, %ymm5	# tmp5767, tmp5767
	vperm2i128	$49, %ymm5, %ymm0, %ymm0	#, tmp5767, tmp5763, tmp5773
	vmovdqa64	%ymm20, %ymm5	# tmp5764, tmp5764
	vperm2i128	$32, %ymm7, %ymm5, %ymm5	#, tmp5768, tmp5764, tmp5774
	vmovdqa64	%ymm0, %ymm18	# tmp5773, tmp5773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	(%rbx), %ymm23, %ymm0	# MEM[(const __m256i * {ref-all})plaintext_6132], tmp5770, _691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm5, %ymm21	# tmp5774, tmp5774
	vmovdqa64	%ymm20, %ymm5	# tmp5764, tmp5764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -512(%rax)	# _691, MEM[(__m256i * {ref-all})_18852 + -512B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm7, %ymm5, %ymm7	#, tmp5768, tmp5764, tmp5775
	vperm2i128	$32, %ymm3, %ymm15, %ymm5	#, tmp5769, tmp5765, tmp5776
	vperm2i128	$49, %ymm3, %ymm15, %ymm3	#, tmp5769, tmp5765, tmp5777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm17, %ymm11, %ymm15	# _584, _580, tmp5780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm17, %ymm11, %ymm11	# _584, _580, tmp5781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm16, %ymm13, %ymm17	# _592, _588, tmp5784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm16, %ymm13, %ymm13	# _592, _588, tmp5785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm17, %ymm15, %ymm4	# tmp5784, tmp5780, tmp5794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm17, %ymm15, %ymm17	# tmp5784, tmp5780, tmp5795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm13, %ymm11, %ymm15	# tmp5785, tmp5781, tmp5796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm13, %ymm11, %ymm13	# tmp5785, tmp5781, tmp5797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm9, %ymm1, %ymm11	# tmp5792, tmp5788, tmp5798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm5, %ymm20	# tmp5776, tmp5776
	vperm2i128	$32, %ymm11, %ymm4, %ymm5	#, tmp5798, tmp5794, tmp5802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm9, %ymm1, %ymm9	# tmp5792, tmp5788, tmp5799
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm5, %ymm16	# tmp5802, tmp5802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm2, %ymm19, %ymm1	# tmp5793, tmp5789, tmp5800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm17, %ymm5	# tmp5795, tmp5795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	32(%rbx), %ymm16, %ymm16	# MEM[(const __m256i * {ref-all})plaintext_6132 + 32B], tmp5802, _696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm2, %ymm19, %ymm2	# tmp5793, tmp5789, tmp5801
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm11, %ymm4, %ymm11	#, tmp5798, tmp5794, tmp5803
	vperm2i128	$32, %ymm9, %ymm5, %ymm4	#, tmp5799, tmp5795, tmp5804
	vperm2i128	$49, %ymm9, %ymm5, %ymm9	#, tmp5799, tmp5795, tmp5805
	vperm2i128	$32, %ymm1, %ymm15, %ymm5	#, tmp5800, tmp5796, tmp5806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm16, -480(%rax)	# _696, MEM[(__m256i * {ref-all})_18852 + -480B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm5, %ymm17	# tmp5806, tmp5806
	vperm2i128	$49, %ymm1, %ymm15, %ymm15	#, tmp5800, tmp5796, tmp5807
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	384(%rbx), %ymm7, %ymm7	# MEM[(const __m256i * {ref-all})plaintext_6132 + 384B], tmp5775, _751
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm2, %ymm13, %ymm1	#, tmp5801, tmp5797, tmp5808
	vperm2i128	$49, %ymm2, %ymm13, %ymm2	#, tmp5801, tmp5797, tmp5809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	64(%rbx), %ymm24, %ymm5	# MEM[(const __m256i * {ref-all})plaintext_6132 + 64B], tmp5772, _701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	movl	%r11d, -480(%rbp)	# c12, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	96(%rbx), %ymm4, %ymm4	# MEM[(const __m256i * {ref-all})plaintext_6132 + 96B], tmp5804, _706
	vpxorq	128(%rbx), %ymm21, %ymm21	# MEM[(const __m256i * {ref-all})plaintext_6132 + 128B], tmp5774, _711
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm7, -128(%rax)	# _751, MEM[(__m256i * {ref-all})_18852 + -128B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	160(%rbx), %ymm17, %ymm17	# MEM[(const __m256i * {ref-all})plaintext_6132 + 160B], tmp5806, _716
	vpxorq	192(%rbx), %ymm20, %ymm20	# MEM[(const __m256i * {ref-all})plaintext_6132 + 192B], tmp5776, _721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	movq	%rbx, -496(%rbp)	# plaintext, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	224(%rbx), %ymm1, %ymm1	# MEM[(const __m256i * {ref-all})plaintext_6132 + 224B], tmp5808, _726
	vpxorq	256(%rbx), %ymm14, %ymm14	# MEM[(const __m256i * {ref-all})plaintext_6132 + 256B], tmp5771, _731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, -448(%rax)	# _701, MEM[(__m256i * {ref-all})_18852 + -448B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	288(%rbx), %ymm11, %ymm11	# MEM[(const __m256i * {ref-all})plaintext_6132 + 288B], tmp5803, _736
	vpxorq	320(%rbx), %ymm18, %ymm18	# MEM[(const __m256i * {ref-all})plaintext_6132 + 320B], tmp5773, _741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm4, -416(%rax)	# _706, MEM[(__m256i * {ref-all})_18852 + -416B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	352(%rbx), %ymm9, %ymm9	# MEM[(const __m256i * {ref-all})plaintext_6132 + 352B], tmp5805, _746
	vpxorq	416(%rbx), %ymm15, %ymm15	# MEM[(const __m256i * {ref-all})plaintext_6132 + 416B], tmp5807, _756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm21, -384(%rax)	# _711, MEM[(__m256i * {ref-all})_18852 + -384B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	448(%rbx), %ymm3, %ymm3	# MEM[(const __m256i * {ref-all})plaintext_6132 + 448B], tmp5777, _761
	vpxorq	480(%rbx), %ymm2, %ymm2	# MEM[(const __m256i * {ref-all})plaintext_6132 + 480B], tmp5809, _766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm17, -352(%rax)	# _716, MEM[(__m256i * {ref-all})_18852 + -352B]
	vmovdqa	-512(%rbp), %xmm7	# %sfp, r2
	vmovdqa64	%ymm20, -320(%rax)	# _721, MEM[(__m256i * {ref-all})_18852 + -320B]
	vmovdqa	%ymm1, -288(%rax)	# _726, MEM[(__m256i * {ref-all})_18852 + -288B]
	vmovdqa	%ymm14, -256(%rax)	# _731, MEM[(__m256i * {ref-all})_18852 + -256B]
	vmovdqa	%ymm11, -224(%rax)	# _736, MEM[(__m256i * {ref-all})_18852 + -224B]
	vmovdqa64	%ymm18, -192(%rax)	# _741, MEM[(__m256i * {ref-all})_18852 + -192B]
	vmovdqa	%ymm9, -160(%rax)	# _746, MEM[(__m256i * {ref-all})_18852 + -160B]
	vmovdqa	%ymm15, -96(%rax)	# _756, MEM[(__m256i * {ref-all})_18852 + -96B]
	vmovdqa	%ymm3, -64(%rax)	# _761, MEM[(__m256i * {ref-all})_18852 + -64B]
	vmovdqa	%ymm2, -32(%rax)	# _766, MEM[(__m256i * {ref-all})_18852 + -32B]
	vmovdqa	%xmm7, -336(%rbp)	# r2, %sfp
	.p2align 4
	.p2align 3
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-352(%rbp), %rbx	# %sfp, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm10, %r10	# a0, a0
	vpextrq	$1, %xmm10, %r11	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm26, %rax	# acc$64, acc$64
	vpextrq	$1, %xmm26, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, -400(%rbp)	# r0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	(%rbx), %rsi	# MEM <unsigned long> [(char * {ref-all})_18819], _n
	movq	8(%rbx), %rdi	# MEM <unsigned long> [(char * {ref-all})_18819 + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r13, -392(%rbp)	# r0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rsi, %rcx	# _n, _5283
	movq	%rdi, %rbx	# _n, _5283
	andq	%r14, %rcx	# tmp5830, _5283
	andq	%r15, %rbx	#, _5283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rcx, %r10	# _5283, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rsi, %rcx	# _n, _5286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdi, %rsi	# _5290, _5290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rbx, %r11	# _5283, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdi, %rcx	#, _5286, _5286
	movq	%rdi, %rbx	# _n, _5286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%r10, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %rbx	#, _5286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r11, %r10	#, _5297, _5297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r14, %rcx	# tmp5830, _5287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpinsrq	$1, %r11, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r15, %rbx	#, _5287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r11	#, _5297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rcx	# _5297, _18965
	vmovq	%xmm8, %r10	# acc$16, acc$16
	adcq	%r11, %rbx	# _5297, _18965
	addq	%r10, %rcx	# acc$16, a1
	vpextrq	$1, %xmm8, %r11	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm10, %r10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r11, %rbx	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rsi	#, _5290
	xorl	%edi, %edi	# _5290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %r10	# tmp5830, a0
	vpextrq	$1, %xmm10, %r11	# a0, a0
	andq	%r15, %r11	#, a0
	vmovq	%r10, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	$268435456, %rsi	#, _19010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rcx, %r10	# a1, _5300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r11, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	$0, %rdi	#, _19010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rbx, %r11	# a1, _5300
	shrdq	$50, %rbx, %r10	#, _5300, _5300
	shrq	$50, %r11	#, _5300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r10, %rsi	# _5300, _18963
	vmovq	%xmm6, %r10	# a2, a2
	adcq	%r11, %rdi	# _5300, _18963
	addq	%r10, %rsi	# a2, a2
	vpextrq	$1, %xmm6, %r11	# a2, a2
	adcq	%r11, %rdi	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rcx	# tmp5830, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm12, %r10	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r15, %rbx	#, a1
	vmovq	%rcx, %xmm8	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rsi, %rcx	# a2, _5303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm12, %r11	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rbx, %xmm8, %xmm8	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %rdi, %rcx	#, _5303, _5303
	movq	%rdi, %rbx	# a2, _5303
	shrq	$50, %rbx	#, _5303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%r10, %rcx	# acc$48, a3
	adcq	%r11, %rbx	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rcx, %r10	# a3, _5306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a2
	andq	%r15, %rdi	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rbx, %r11	# a3, _5306
	shrdq	$50, %rbx, %r10	#, _5306, _5306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%rsi, %xmm5	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrq	$50, %r11	#, _5306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %r10	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm28, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %r11	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rcx	# tmp5830, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm28, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r15, %rbx	#, a3
	vmovq	%rcx, %xmm12	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r10, %rcx	# a4, _5309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm5, %xmm5	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rbx, %xmm12, %xmm12	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r11, %rcx	#, _5309, _5309
	movq	%r11, %rbx	# a4, _5309
	shrq	$50, %rbx	#, _5309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rcx, %rax	# _5309, a5
	adcq	%rbx, %rdx	# _5309, a5
	vmovq	%rax, %xmm28	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm30, %rax	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %r10	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm30, %rdx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm28, %rbx	# a5, _5312
	vmovq	%xmm28, %rcx	# a5, _5312
	shrdq	$50, %rbx, %rcx	#, _5312, _5312
	shrq	$50, %rbx	#, _5312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %rcx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm28, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%rdx, %rbx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %rax	# tmp5830, a5
	vpextrq	$1, %xmm28, %rdx	# a5, a5
	andq	%r15, %rdx	#, a5
	vmovq	%rax, %xmm28	# a5, a5
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6929
	mulx	%r12, %rax, %rdx	# r0, _p0, _p0
	vmovq	%rax, %xmm4	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6931
	mulx	%r8, %rax, %rdx	# r1, _5316, _5316
	vmovq	%rax, %xmm2	# _5316, _5316
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _5316, _5316, _5316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm8, %rdx	# a1, tmp6933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r12, %rsi, %rdi	# r0, _5317, _5317
	vmovq	%xmm2, %rax	# _5316, _5316
	vpextrq	$1, %xmm2, %rdx	# _5316, _5316
	addq	%rsi, %rax	# _5317, _5316
	adcq	%rdi, %rdx	# _5317, _5316
	vmovq	%rax, %xmm2	# _5316, _p1
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _5316, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm10, %rdx	# a0, tmp6937
	mulx	-336(%rbp), %rax, %rdx	# %sfp, _5319, _5319
	vmovq	%rax, %xmm0	# _5319, _5319
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5319, _5319, _5319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm8, %rdx	# a1, tmp6939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%r8, %rsi, %rdi	# r1, _5320, _5320
	vmovq	%xmm0, %rax	# _5319, _5319
	vpextrq	$1, %xmm0, %rdx	# _5319, _5319
	addq	%rsi, %rax	# _5320, _5319
	adcq	%rdi, %rdx	# _5320, _5319
	vmovq	%rax, %xmm10	# _5319, _5321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm5, %rdi	# a2, tmp7618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5319, _5321, _5321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r12, %rdx	# r0, tmp6943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%rdi, %rsi, %rdi	# tmp7618, _5322, _5322
	vmovq	%xmm10, %rax	# _5321, _5321
	vpextrq	$1, %xmm10, %rdx	# _5321, _5321
	addq	%rsi, %rax	# _5322, _5321
	adcq	%rdi, %rdx	# _5322, _5321
	vmovq	%rax, %xmm10	# _5321, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %rdi	# a2, tmp7617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5321, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm8, %rdx	# a1, tmp6947
	mulx	-336(%rbp), %rax, %rdx	# %sfp, _5324, _5324
	vmovq	%rax, %xmm0	# _5324, _5324
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5324, _5324, _5324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r8, %rdx	# r1, tmp6949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	mulx	%rdi, %rsi, %rdi	# tmp7617, _5325, _5325
	vmovq	%xmm0, %rax	# _5324, _5324
	vpextrq	$1, %xmm0, %rdx	# _5324, _5324
	addq	%rsi, %rax	# _5325, _5324
	adcq	%rdi, %rdx	# _5325, _5324
	vmovq	%rax, %xmm8	# _5324, _5326
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5324, _5326, _5326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	mulx	%r12, %rsi, %rdi	# r0, _5327, _5327
	vmovq	%xmm8, %rax	# _5326, _5326
	vpextrq	$1, %xmm8, %rdx	# _5326, _5326
	addq	%rsi, %rax	# _5327, _5326
	adcq	%rdi, %rdx	# _5327, _5326
	vmovq	%rax, %xmm8	# _5326, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm5, %rdi	# a2, tmp7616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5326, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp6956
	mulx	%rdi, %rsi, %rdi	# tmp7616, _5329, _5329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6958
	mulx	%r8, %rax, %rdx	# r1, _5330, _5330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rsi	# _5330, _5331
	adcq	%rdx, %rdi	# _5330, _5331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r12, %rdx	# r0, tmp6961
	mulx	%r10, %rax, %rdx	# a4, _5332, _5332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rsi, %rax	# _5331, _5332
	adcq	%rdi, %rdx	# _5331, _5332
	vmovq	%rax, %xmm6	# _5332, _p4
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _5332, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp6963
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5334, _5334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r8, %rdx	# r1, tmp6965
	mulx	%r10, %rax, %rdx	# a4, _5335, _5335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %rsi	# _5335, _5336
	adcq	%rdx, %rdi	# _5335, _5336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm28, %rdx	# a5, tmp6968
	mulx	%r12, %rax, %rdx	# r0, _5337, _5337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rsi, %rax	# _5336, _5337
	adcq	%rdi, %rdx	# _5336, _5337
	vmovq	%rax, %xmm0	# _5337, _p5
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5337, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp6970
	mulx	%r10, %r10, %r11	# a4, _5339, _5339
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm28, %rdx	# a5, tmp6971
	mulx	%r8, %rsi, %rdi	# r1, _5340, _5340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rdx	# r0, tmp6975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r10, %rsi	# _5339, _5341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%rbx, %r10	# a6, tmp5872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	adcq	%r11, %rdi	# _5339, _5341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	imulq	%r12, %r10	# r0, tmp5872
	movq	%r13, %r11	# r0, tmp5871
	imulq	%rcx, %r11	# a6, tmp5871
	leaq	(%r11,%r10), %rax	#, tmp5873
	mulx	%rcx, %r10, %r11	# a6, _5342, _5342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm28, %rdx	# a5, tmp6980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r11, %rax	# _5342, tmp5875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r10, %rsi	# _5342, _5341
	adcq	%rax, %rdi	# _5342, _5341
	vmovq	%rsi, %xmm14	# _5341, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	-368(%rbp), %rax	# %sfp, _19008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vpinsrq	$1, %rdi, %xmm14, %xmm14	#, _5341, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5344, _5344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r8, %rdx	# r1, tmp6983
	mulx	%rcx, %r10, %r11	# a6, _5345, _5345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	-360(%rbp), %rdx	# %sfp, _19008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%rsi, %xmm28	# _5344, _5344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r9, %rsi	# r1, tmp5877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vpinsrq	$1, %rdi, %xmm28, %xmm28	#, _5344, _5344, _5344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	imulq	%rcx, %rsi	# a6, tmp5877
	movq	%rbx, %rdi	# a6, tmp5878
	imulq	%r8, %rdi	# r1, tmp5878
	addq	%rdi, %rsi	# tmp5878, tmp5879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vpextrq	$1, %xmm28, %rdi	# _5344, _5344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%r11, %rsi	# _5345, tmp5881
	movq	%rsi, %r11	# tmp5881, _5345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm28, %rsi	# _5344, _5344
	addq	%rsi, %r10	# _5344, _p7_5346
	adcq	%rdi, %r11	# _5344, _p7_5346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%r10, %rsi	# _p7_5346, tmp5884
	movq	%r11, %rdi	# _p7_5346,
	salq	$3, %rsi	#, tmp5884
	shldq	$3, %r10, %rdi	#, tmp5884,
	subq	%r10, %rsi	# _p7_5346, tmp5885
	sbbq	%r11, %rdi	# _p7_5346,
	shldq	$4, %rsi, %rdi	#, tmp5886,
	salq	$4, %rsi	#, tmp5886
	addq	%r10, %rsi	# _p7_5346, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm4, %r10	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%r11, %rdi	# _p7_5346, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%r10, %rsi	# _p0, _p0
	vpextrq	$1, %xmm4, %r11	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	%rax, %r10	# _19008, tmp5889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%r11, %rdi	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	imulq	%rbx, %r10	# a6, tmp5889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm10, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	%rdx, %r11	# _19008, tmp5890
	movq	-368(%rbp), %rdx	# %sfp, tmp6990
	imulq	%rcx, %r11	# a6, tmp5890
	mulx	%rcx, %rcx, %rbx	# a6, _5350, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm10, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%r11, %r10	# tmp5890, tmp5891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm2, %r11	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%rbx, %r10	# _5350, tmp5893
	movq	%r10, %rbx	# tmp5893, _5350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm2, %r10	# _p1, _p1
	addq	%r10, %rcx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rsi, %r10	# _p0, _5352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%r11, %rbx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rdi, %r11	# _p0, _5352
	shrdq	$50, %rdi, %r10	#, _5352, _5352
	shrq	$50, %r11	#, _5352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rcx, %r10	# _p1, _p1
	adcq	%rbx, %r11	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r10, %rcx	# _p1, _5355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r14, %rsi	# tmp5830, a0
	andq	%r15, %rdi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r11, %rbx	# _p1, _5355
	shrdq	$50, %r11, %rcx	#, _5355, _5355
	shrq	$50, %rbx	#, _5355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %rcx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm8, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %rbx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r14, %r10	# tmp5830, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r15, %r11	#, _p1
	vmovq	%r10, %xmm2	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rcx, %r10	# _p2, _5358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %rbx, %r10	#, _5358, _5358
	movq	%rbx, %r11	# _p2, _5358
	shrq	$50, %r11	#, _5358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%r10, %rax	# _5358, _p3
	adcq	%r11, %rdx	# _5358, _p3
	vmovq	%rax, %xmm8	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r14, %rcx	# tmp5830, _p2
	andq	%r15, %rbx	#, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm6, %rax	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rcx, %r12	# _p2, a2
	movq	%rbx, %r13	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm8, %r11	# _p3, _5361
	vmovq	%xmm8, %r10	# _p3, _5361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r11, %r10	#, _5361, _5361
	shrq	$50, %r11	#, _5361
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %r10	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm8, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %r11	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r14, %rax	# tmp5830, _p3
	vpextrq	$1, %xmm8, %rdx	# _p3, _p3
	andq	%r15, %rdx	#, _p3
	vmovq	%rax, %xmm8	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r10, %rax	# _p4, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %r11, %rax	#, _5364, _5364
	movq	%r11, %rdx	# _p4, _5364
	shrq	$50, %rdx	#, _5364
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rax, %rcx	# _5364, _5364
	vmovq	%xmm0, %rax	# _p5, _p5
	addq	%rcx, %rax	# _5364, _p5
	movq	%rdx, %rbx	# _5364, _5364
	vpextrq	$1, %xmm0, %rdx	# _p5, _p5
	adcq	%rbx, %rdx	# _5364, _p5
	vmovq	%rax, %xmm12	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r14, %r10	# tmp5830, _p4
	andq	%r15, %r11	#, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p5, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%r10, %xmm0	# _p4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm14, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, _p4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm12, %r10	# _p5, _5367
	vpextrq	$1, %xmm12, %r11	# _p5, _5367
	shrdq	$50, %r11, %r10	#, _5367, _5367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpextrq	$1, %xmm14, %rdx	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %r11	#, _5367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%r10, %rax	# _5367, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm12, %r10	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	adcq	%r11, %rdx	# _5367, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r14, %r10	# tmp5830, _p5
	vpextrq	$1, %xmm12, %r11	# _p5, _p5
	andq	%r15, %r11	#, _p5
	vmovq	%r10, %xmm12	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rax, %r10	# _p6, _5370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %r11, %xmm12, %xmm12	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rdx, %r11	# _p6, _5370
	shrdq	$50, %rdx, %r10	#, _5370, _5370
	shrq	$50, %r11	#, _5370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r10, %rcx	# _5370, _5370
	movq	%r11, %rbx	# _5370, _5370
	shldq	$3, %r10, %r11	#, tmp5908,
	salq	$3, %r10	#, tmp5908
	subq	%rcx, %r10	# _5370, tmp5909
	sbbq	%rbx, %r11	# _5370,
	shldq	$4, %r10, %r11	#, tmp5910,
	salq	$4, %r10	#, tmp5910
	addq	%rcx, %r10	# _5370, _5371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm2, %rcx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%rbx, %r11	# _5370, _5371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	addq	%rsi, %r10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	movq	%rax, %rsi	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%rdi, %r11	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%r14, %rsi	# tmp5830, _p6
	movq	%rdx, %rdi	# _p6, _p6
	andq	%r15, %rdi	#, _p6
	vmovq	%rsi, %xmm26	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r10, %rsi	# a0, _5374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpinsrq	$1, %rdi, %xmm26, %xmm26	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r11, %rsi	#, _5374, _5374
	movq	%r11, %rdi	# a0, _5374
	shrq	$50, %rdi	#, _5374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rcx, %rsi	# a1, a1
	adcq	%rbx, %rdi	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rsi, %rax	# a1, _5377
	movq	%rdi, %rdx	# a1, _5377
	shrdq	$50, %rdi, %rax	#, _5377, _5377
	shrq	$50, %rdx	#, _5377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r12, %rax	# a2, _5377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	movq	-400(%rbp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%r13, %rdx	# a2, _5377
	vmovq	%rax, %xmm10	# _5377, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm8, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-352(%rbp), %r13	# %sfp, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5377, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm10, %rbx	# a2, _5380
	vmovq	%xmm10, %rcx	# a2, _5380
	shrdq	$50, %rbx, %rcx	#, _5380, _5380
	shrq	$50, %rbx	#, _5380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rcx, %rax	# _5380, a3
	adcq	%rbx, %rdx	# _5380, a3
	vmovq	%rax, %xmm8	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm0, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm8, %rbx	# a3, _5383
	vmovq	%xmm8, %rcx	# a3, _5383
	shrdq	$50, %rbx, %rcx	#, _5383, _5383
	shrq	$50, %rbx	#, _5383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %rax	# _5383, a4
	adcq	%rbx, %rdx	# _5383, a4
	vmovq	%rax, %xmm6	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm12, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm12, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm6, %rbx	# a4, _5386
	vmovq	%xmm6, %rcx	# a4, _5386
	shrdq	$50, %rbx, %rcx	#, _5386, _5386
	shrq	$50, %rbx	#, _5386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	16(%r13), %rax	# MEM <unsigned long> [(char * {ref-all})_18819 + 16B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	24(%r13), %rdx	# MEM <unsigned long> [(char * {ref-all})_18819 + 24B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %r10	# tmp5830, a0_5376
	andq	%r15, %r11	#, a0_5376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovq	%rax, %xmm2	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r14, %rax	# tmp5830, _5167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _n, _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r15, %rdx	#, _5167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%r10, %rax	# a0_5376, _5167
	adcq	%r11, %rdx	# a0_5376, _5167
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vpextrq	$1, %xmm2, %r11	# _n, _5174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%rax, %xmm0	# _5167, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%r11, %r10	# _5174, _5174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm10, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	xorl	%r11d, %r11d	# _5174
	shrq	$36, %r10	#, _5174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5167, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm10, %rdx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	$268435456, %r10	#, _5793
	adcq	$0, %r11	#, _5793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rax	# tmp5830, a2
	andq	%r15, %rdx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	%r10, %rax	# _5793, a2_5382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm0, %r10	# a0, _5181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%r11, %rdx	# _5793, a2_5382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm0, %r11	# a0, _5181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a1_5379
	andq	%r15, %rdi	#, a1_5379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r11, %r10	#, _5181, _5181
	shrq	$50, %r11	#, _5181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rsi	# _5181, _5792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm2, %r10	# _n, _5170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r11, %rdi	# _5181, _5792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm2, %r11	# _n, _5170
	shrdq	$50, %r11, %r10	#, _5170, _5170
	shrq	$50, %r11	#, _5170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r14, %r10	# tmp5830, _5171
	andq	%r15, %r11	#, _5171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rsi	# _5171, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm0, %r10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r11, %rdi	# _5171, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %r10	# tmp5830, a0
	vpextrq	$1, %xmm0, %r11	# a0, a0
	andq	%r15, %r11	#, a0
	vmovq	%r10, %xmm0	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rsi, %r10	# a1, _5184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r11, %xmm0, %xmm0	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdi, %r10	#, _5184, _5184
	movq	%rdi, %r11	# a1, _5184
	shrq	$50, %r11	#, _5184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r10, %rax	# _5184, a2
	adcq	%r11, %rdx	# _5184, a2
	vmovq	%rax, %xmm4	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a1
	andq	%r15, %rdi	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%rsi, %xmm1	# a1, a1
	vpinsrq	$1, %rdi, %xmm1, %xmm1	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %rsi	# a2, _5187
	vpextrq	$1, %xmm4, %rdi	# a2, _5187
	shrdq	$50, %rdi, %rsi	#, _5187, _5187
	shrq	$50, %rdi	#, _5187
	vmovq	%rsi, %xmm2	# _5187, _5187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm8, %rsi	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _5187, _5187, _5187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a3
	vpextrq	$1, %xmm8, %rdi	# a3, a3
	andq	%r15, %rdi	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rsi, %rax	# a3, a3_5385
	vmovq	%xmm2, %rsi	# _5187, _5187
	addq	%rax, %rsi	# a3_5385, _5187
	movq	%rdi, %rdx	# a3, a3_5385
	vpextrq	$1, %xmm2, %rdi	# _5187, _5187
	adcq	%rdx, %rdi	# a3_5385, _5187
	vmovq	%rsi, %xmm2	# _5187, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %rsi	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _5187, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a2
	vpextrq	$1, %xmm4, %rdi	# a2, a2
	andq	%r15, %rdi	#, a2
	vmovq	%rsi, %xmm4	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm6, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm2, %rsi	# a3, _5190
	vpextrq	$1, %xmm2, %rdi	# a3, _5190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %rax	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdi, %rsi	#, _5190, _5190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrq	$50, %rdi	#, _5190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r15, %rdx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %rsi	# a4_5388, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm2, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %rdi	# a4_5388, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rax	# tmp5830, a3
	vpextrq	$1, %xmm2, %rdx	# a3, a3
	andq	%r15, %rdx	#, a3
	vmovq	%rax, %xmm2	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rsi, %rax	# a4, _5193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %rdi, %rax	#, _5193, _5193
	movq	%rdi, %rdx	# a4, _5193
	shrq	$50, %rdx	#, _5193
	vmovq	%rax, %xmm6	# _5193, _5193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, %rax	# a5, a5_5391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _5193, _5193, _5193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %rax	# tmp5830, a5_5391
	movq	%rbx, %rdx	# a5, a5_5391
	andq	%r15, %rdx	#, a5_5391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rax, %r10	# a5_5391, a5_5391
	vmovq	%xmm6, %rax	# _5193, _5193
	addq	%r10, %rax	# a5_5391, _5193
	movq	%rdx, %r11	# a5_5391, a5_5391
	vpextrq	$1, %xmm6, %rdx	# _5193, _5193
	adcq	%r11, %rdx	# a5_5391, _5193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm26, %r10	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%rax, %xmm6	# _5193, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rbx, %rcx	#, _5389, _5389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _5193, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%r10, %rcx	# a6, a6_5390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _5196, _5196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %rcx	# _5196, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm6, %rax	# a5, a5
	andq	%r15, %rdx	#, a5
	andq	%r14, %rax	# tmp5830, a5
	vmovq	%rax, %xmm6	# a5, a5
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm0, %rdx	# a0, tmp7056
	mulx	%r12, %r10, %r11	# r0, _p0, _p0
	vmovq	%r10, %xmm12	# _p0, _p0
	vpinsrq	$1, %r11, %xmm12, %xmm12	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r8, %r10, %r11	# r1, _5200, _5200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm1, %rdx	# a1, tmp7060
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%r10, %xmm10	# _5200, _5200
	vpinsrq	$1, %r11, %xmm10, %xmm10	#, _5200, _5200, _5200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r12, %r10, %r11	# r0, _5201, _5201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm10, %rax	# _5200, _5200
	vpextrq	$1, %xmm10, %rdx	# _5200, _5200
	addq	%r10, %rax	# _5201, _5200
	adcq	%r11, %rdx	# _5201, _5200
	vmovq	%rax, %xmm10	# _5200, _p1
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5200, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm0, %rdx	# a0, tmp7064
	mulx	-336(%rbp), %r10, %r11	# %sfp, _5203, _5203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm1, %rdx	# a1, tmp7066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%r10, %xmm8	# _5203, _5203
	vpinsrq	$1, %r11, %xmm8, %xmm8	#, _5203, _5203, _5203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%r8, %r10, %r11	# r1, _5204, _5204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm8, %rax	# _5203, _5203
	vpextrq	$1, %xmm8, %rdx	# _5203, _5203
	addq	%r10, %rax	# _5204, _5203
	adcq	%r11, %rdx	# _5204, _5203
	vmovq	%rax, %xmm0	# _5203, _5205
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5203, _5205, _5205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm4, %rdx	# a2, tmp7070
	mulx	%r12, %r10, %r11	# r0, _5206, _5206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm0, %rax	# _5205, _5205
	vpextrq	$1, %xmm0, %rdx	# _5205, _5205
	addq	%r10, %rax	# _5206, _5205
	adcq	%r11, %rdx	# _5206, _5205
	vmovq	%rax, %xmm0	# _5205, _p2
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5205, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm1, %rdx	# a1, tmp7073
	mulx	-336(%rbp), %r10, %r11	# %sfp, _5208, _5208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm4, %rdx	# a2, tmp7075
	mulx	%r8, %rax, %rdx	# r1, _5209, _5209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%r10, %rax	# _5208, _5209
	adcq	%r11, %rdx	# _5208, _5209
	vmovq	%rax, %xmm8	# _5209, _5210
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5209, _5210, _5210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm2, %rdx	# a3, tmp7077
	mulx	%r12, %r10, %r11	# r0, _5211, _5211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm8, %rax	# _5210, _5210
	vpextrq	$1, %xmm8, %rdx	# _5210, _5210
	addq	%r10, %rax	# _5211, _5210
	adcq	%r11, %rdx	# _5211, _5210
	vmovq	%rax, %xmm8	# _5210, _p3
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5210, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm4, %rdx	# a2, tmp7079
	mulx	-336(%rbp), %r10, %r11	# %sfp, _5213, _5213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm2, %rdx	# a3, tmp7081
	mulx	%r8, %rax, %rdx	# r1, _5214, _5214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%r10, %rax	# _5213, _5214
	adcq	%r11, %rdx	# _5213, _5214
	vmovq	%rax, %xmm4	# _5214, _5215
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5214, _5215, _5215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r12, %rdx	# r0, tmp7083
	mulx	%rsi, %r10, %r11	# a4, _5216, _5216
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm4, %rax	# _5215, _5215
	vpextrq	$1, %xmm4, %rdx	# _5215, _5215
	addq	%r10, %rax	# _5216, _5215
	adcq	%r11, %rdx	# _5216, _5215
	vmovq	%rax, %xmm4	# _5215, _p4
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5215, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm2, %rdx	# a3, tmp7085
	mulx	-336(%rbp), %r10, %r11	# %sfp, _5218, _5218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r8, %rdx	# r1, tmp7087
	mulx	%rsi, %rax, %rdx	# a4, _5219, _5219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %r10	# _5219, _5220
	adcq	%rdx, %r11	# _5219, _5220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm6, %rdx	# a5, tmp7090
	mulx	%r12, %rax, %rdx	# r0, _5221, _5221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %r10	# _5221, _p5
	adcq	%rdx, %r11	# _5221, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp7092
	mulx	%rsi, %rsi, %rdi	# a4, _5223, _5223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm6, %rdx	# a5, tmp7094
	mulx	%r8, %rax, %rdx	# r1, _5224, _5224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %rsi	# _5224, _5225
	adcq	%rdx, %rdi	# _5224, _5225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rdx	# r0, tmp7097
	mulx	%rcx, %rax, %rdx	# a6, _5226, _5226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rsi, %rax	# _5225, _5226
	adcq	%rdi, %rdx	# _5225, _5226
	vmovq	%rax, %xmm2	# _5226, _p6
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _5226, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm6, %rdx	# a5, tmp7100
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5228, _5228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r8, %rdx	# r1, tmp7101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%rsi, %xmm6	# _5228, _5228
	vpinsrq	$1, %rdi, %xmm6, %xmm6	#, _5228, _5228, _5228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	mulx	%rcx, %rsi, %rdi	# a6, _5229, _5229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm6, %rax	# _5228, _5228
	vpextrq	$1, %xmm6, %rdx	# _5228, _5228
	addq	%rsi, %rax	# _5229, _5228
	adcq	%rdi, %rdx	# _5229, _5228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%rax, %rsi	# _5228, tmp5981
	movq	%rdx, %rdi	# _5228,
	salq	$3, %rsi	#, tmp5981
	shldq	$3, %rax, %rdi	#, tmp5981,
	subq	%rax, %rsi	# _p7_5230, tmp5982
	sbbq	%rdx, %rdi	# _p7_5230,
	shldq	$4, %rsi, %rdi	#, tmp5983,
	salq	$4, %rsi	#, tmp5983
	addq	%rax, %rsi	# _p7_5230, _5232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm12, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%rdx, %rdi	# _p7_5230, _5232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%rax, %rsi	# _p0, _p0
	vpextrq	$1, %xmm12, %rdx	# _p0, _p0
	adcq	%rdx, %rdi	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	-368(%rbp), %rdx	# %sfp, tmp7108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm10, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	mulx	%rcx, %rcx, %rbx	# a6, _5234, _5234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm10, %rdx	# _p1, _p1
	addq	%rax, %rcx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rsi, %rax	# _p0, _5236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%rdx, %rbx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rdi, %rdx	# _p0, _5236
	shrdq	$50, %rdi, %rax	#, _5236, _5236
	shrq	$50, %rdx	#, _5236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rcx, %rax	# _p1, _5236
	adcq	%rbx, %rdx	# _p1, _5236
	vmovq	%rax, %xmm12	# _5236, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r14, %rsi	# tmp5830, _p0
	andq	%r15, %rdi	#, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5236, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm0, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rsi, %r12	# _p0, a0
	movq	%rdi, %r13	# _p0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm12, %rbx	# _p1, _5239
	vmovq	%xmm12, %rcx	# _p1, _5239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm0, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %rbx, %rcx	#, _5239, _5239
	shrq	$50, %rbx	#, _5239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %rcx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm12, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %rbx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r14, %rax	# tmp5830, _p1
	vpextrq	$1, %xmm12, %rdx	# _p1, _p1
	andq	%r15, %rdx	#, _p1
	vmovq	%rax, %xmm12	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rcx, %rax	# _p2, _5242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %rbx, %rax	#, _5242, _5242
	movq	%rbx, %rdx	# _p2, _5242
	shrq	$50, %rdx	#, _5242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rax, %rsi	# _5242, _5242
	vmovq	%xmm8, %rax	# _p3, _p3
	addq	%rsi, %rax	# _5242, _p3
	movq	%rdx, %rdi	# _5242, _5242
	vpextrq	$1, %xmm8, %rdx	# _p3, _p3
	adcq	%rdi, %rdx	# _5242, _p3
	vmovq	%rax, %xmm0	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r14, %rcx	# tmp5830, a2
	andq	%r15, %rbx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %rdx, %rax	#, _5245, _5245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrq	$50, %rdx	#, _5245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%rax, %rsi	# _5245, _5245
	vmovq	%xmm4, %rax	# _p4, _p4
	movq	%rdx, %rdi	# _5245, _5245
	addq	%rsi, %rax	# _5245, _p4
	vpextrq	$1, %xmm4, %rdx	# _p4, _p4
	adcq	%rdi, %rdx	# _5245, _p4
	vmovq	%rax, %xmm4	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm0, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p4, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r14, %rax	# tmp5830, _p3
	vpextrq	$1, %xmm0, %rdx	# _p3, _p3
	andq	%r15, %rdx	#, _p3
	vmovq	%rax, %xmm0	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm4, %rax	# _p4, _5248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p4, _5248
	shrdq	$50, %rdx, %rax	#, _5248, _5248
	shrq	$50, %rdx	#, _5248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%rax, %r10	# _5248, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm4, %rax	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	adcq	%rdx, %r11	# _5248, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r14, %rax	# tmp5830, _p4
	vpextrq	$1, %xmm4, %rdx	# _p4, _p4
	andq	%r15, %rdx	#, _p4
	vmovq	%rax, %xmm4	# _p4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r10, %rax	# _p5, _5251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %r11, %rax	#, _5251, _5251
	movq	%r11, %rdx	# _p5, _5251
	shrq	$50, %rdx	#, _5251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rax, %rsi	# _5251, _5251
	vmovq	%xmm2, %rax	# _p6, _p6
	addq	%rsi, %rax	# _5251, _p6
	movq	%rdx, %rdi	# _5251, _5251
	vpextrq	$1, %xmm2, %rdx	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r12, %rsi	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	adcq	%rdi, %rdx	# _5251, _p6
	vmovq	%rax, %xmm6	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r14, %r10	# tmp5830, _p5
	andq	%r15, %r11	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p6, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%r10, %xmm10	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%r13, %rdi	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	-384(%rbp), %rdx	# %sfp, tmp5888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %r11, %xmm10, %xmm10	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm6, %r10	# _p6, _5254
	vpextrq	$1, %xmm6, %r11	# _p6, _5254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-352(%rbp), %r13	# %sfp, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %r11, %r10	#, _5254, _5254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm12, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	movq	-400(%rbp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	mulx	%r10, %r10, %r11	# _5254, _5255, _5255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm12, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	addq	%r10, %rsi	# _5255, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vmovq	%xmm6, %r10	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%r11, %rdi	# _5255, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%r14, %r10	# tmp5830, _p6
	vpextrq	$1, %xmm6, %r11	# _p6, _p6
	andq	%r15, %r11	#, _p6
	vmovq	%r10, %xmm6	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %r10	# a0, _5258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %r10	#, _5258, _5258
	movq	%rdi, %r11	# a0, _5258
	shrq	$50, %r11	#, _5258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rax, %r10	# a1, a1
	adcq	%rdx, %r11	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, _5261
	movq	%r11, %rdx	# a1, _5261
	shrdq	$50, %r11, %rax	#, _5261, _5261
	shrq	$50, %rdx	#, _5261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rcx, %rax	# a2, _5261
	adcq	%rbx, %rdx	# a2, _5261
	vmovq	%rax, %xmm14	# _5261, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm0, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _5261, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm14, %rbx	# a2, _5264
	vmovq	%xmm14, %rcx	# a2, _5264
	shrdq	$50, %rbx, %rcx	#, _5264, _5264
	shrq	$50, %rbx	#, _5264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rcx, %rax	# _5264, a3
	adcq	%rbx, %rdx	# _5264, a3
	vmovq	%rax, %xmm12	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm4, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm4, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm12, %rbx	# a3, _5267
	vmovq	%xmm12, %rcx	# a3, _5267
	shrdq	$50, %rbx, %rcx	#, _5267, _5267
	shrq	$50, %rbx	#, _5267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %rax	# _5267, a4
	adcq	%rbx, %rdx	# _5267, a4
	vmovq	%rax, %xmm8	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm10, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm10, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm8, %rbx	# a4, _5270
	vmovq	%xmm8, %rcx	# a4, _5270
	shrdq	$50, %rbx, %rcx	#, _5270, _5270
	shrq	$50, %rbx	#, _5270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	32(%r13), %rax	# MEM <unsigned long> [(char * {ref-all})_18819 + 32B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	40(%r13), %rdx	# MEM <unsigned long> [(char * {ref-all})_18819 + 40B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a0_5260
	andq	%r15, %rdi	#, a0_5260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovq	%rax, %xmm0	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r14, %rax	# tmp5830, _5051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _n, _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r15, %rdx	#, _5051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rsi, %rax	# a0_5260, _5051
	adcq	%rdi, %rdx	# a0_5260, _5051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vpextrq	$1, %xmm0, %rdi	# _n, _5058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%rax, %xmm4	# _5051, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdi, %rsi	# _5058, _5058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm14, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	xorl	%edi, %edi	# _5058
	shrq	$36, %rsi	#, _5058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5051, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm14, %rdx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	$268435456, %rsi	#, _6091
	adcq	$0, %rdi	#, _6091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rax	# tmp5830, a2
	andq	%r15, %rdx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	%rsi, %rax	# _6091, a2_5266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm4, %rsi	# a0, _5065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%rdi, %rdx	# _6091, a2_5266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm4, %rdi	# a0, _5065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %r10	# tmp5830, a1_5263
	andq	%r15, %r11	#, a1_5263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %rsi	#, _5065, _5065
	shrq	$50, %rdi	#, _5065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rsi, %r10	# _5065, _6090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm0, %rsi	# _n, _5054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%rdi, %r11	# _5065, _6090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm0, %rdi	# _n, _5054
	shrdq	$50, %rdi, %rsi	#, _5054, _5054
	shrq	$50, %rdi	#, _5054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r14, %rsi	# tmp5830, _5055
	andq	%r15, %rdi	#, _5055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rsi	# _6090, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm4, %r10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r11, %rdi	# _6090, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %r10	# tmp5830, a0
	vpextrq	$1, %xmm4, %r11	# a0, a0
	andq	%r15, %r11	#, a0
	vmovq	%r10, %xmm4	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rsi, %r10	# a1, _5068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdi, %r10	#, _5068, _5068
	movq	%rdi, %r11	# a1, _5068
	shrq	$50, %r11	#, _5068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rax, %r10	# a2, a2
	adcq	%rdx, %r11	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r10, %rax	# a2, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a1
	andq	%r15, %rdi	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %r11, %rax	#, _5071, _5071
	movq	%r11, %rdx	# a2, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%rsi, %xmm3	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrq	$50, %rdx	#, _5071
	vmovq	%rax, %xmm0	# _5071, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm12, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5071, _5071, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rax	# tmp5830, a3
	vpextrq	$1, %xmm12, %rdx	# a3, a3
	andq	%r15, %rdx	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %rsi	# a3, a3_5269
	vmovq	%xmm0, %rax	# _5071, _5071
	addq	%rsi, %rax	# a3_5269, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdi, %xmm3, %xmm3	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rdx, %rdi	# a3, a3_5269
	vpextrq	$1, %xmm0, %rdx	# _5071, _5071
	vmovq	%rax, %xmm0	# _5071, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm8, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdi, %rdx	# a3_5269, _5071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %r10	# tmp5830, a2
	andq	%r15, %r11	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %rax	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5071, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%r10, %xmm2	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm0, %r10	# a3, _5074
	vpextrq	$1, %xmm0, %r11	# a3, _5074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r15, %rdx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %r11, %r10	#, _5074, _5074
	shrq	$50, %r11	#, _5074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %r10	# a4_5272, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm0, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %r11	# a4_5272, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rax	# tmp5830, a3
	vpextrq	$1, %xmm0, %rdx	# a3, a3
	andq	%r15, %rdx	#, a3
	vmovq	%rax, %xmm0	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r10, %rax	# a4, _5077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r11, %rax	#, _5077, _5077
	movq	%r11, %rdx	# a4, _5077
	shrq	$50, %rdx	#, _5077
	vmovq	%rax, %xmm8	# _5077, _5077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, %rax	# a5, a5_5275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5077, _5077, _5077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %rax	# tmp5830, a5_5275
	movq	%rbx, %rdx	# a5, a5_5275
	andq	%r15, %rdx	#, a5_5275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rax, %rsi	# a5_5275, a5_5275
	vmovq	%xmm8, %rax	# _5077, _5077
	addq	%rsi, %rax	# a5_5275, _5077
	movq	%rdx, %rdi	# a5_5275, a5_5275
	vpextrq	$1, %xmm8, %rdx	# _5077, _5077
	adcq	%rdi, %rdx	# a5_5275, _5077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm6, %rsi	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%rax, %xmm8	# _5077, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %r10	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rbx, %rcx	#, _5273, _5273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5077, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rsi, %rcx	# a6, a6_5274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _5080, _5080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %rcx	# _5080, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm8, %rax	# a5, a5
	andq	%r15, %rdx	#, a5
	andq	%r14, %rax	# tmp5830, a5
	vmovq	%rax, %xmm8	# a5, a5
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm4, %rdx	# a0, tmp7173
	mulx	%r12, %rsi, %rdi	# r0, _p0, _p0
	vmovq	%rsi, %xmm12	# _p0, _p0
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r8, %rsi, %rdi	# r1, _5084, _5084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	%r12, %rdx	# r0, tmp7177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%rsi, %xmm10	# _5084, _5084
	vpinsrq	$1, %rdi, %xmm10, %xmm10	#, _5084, _5084, _5084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm3, %rdi	# a1, tmp7611
	mulx	%rdi, %rsi, %rdi	# tmp7611, _5085, _5085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm10, %rax	# _5084, _5084
	vpextrq	$1, %xmm10, %rdx	# _5084, _5084
	addq	%rsi, %rax	# _5085, _5084
	adcq	%rdi, %rdx	# _5085, _5084
	vmovq	%rax, %xmm10	# _5084, _p1
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5084, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm4, %rdx	# a0, tmp7181
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5087, _5087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r8, %rdx	# r1, tmp7183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%rsi, %xmm6	# _5087, _5087
	vpinsrq	$1, %rdi, %xmm6, %xmm6	#, _5087, _5087, _5087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm3, %rdi	# a1, tmp7610
	mulx	%rdi, %rsi, %rdi	# tmp7610, _5088, _5088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm6, %rax	# _5087, _5087
	vpextrq	$1, %xmm6, %rdx	# _5087, _5087
	addq	%rsi, %rax	# _5088, _5087
	adcq	%rdi, %rdx	# _5088, _5087
	vmovq	%rax, %xmm4	# _5087, _5089
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5087, _5089, _5089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm2, %rdx	# a2, tmp7187
	mulx	%r12, %rsi, %rdi	# r0, _5090, _5090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm4, %rax	# _5089, _5089
	vpextrq	$1, %xmm4, %rdx	# _5089, _5089
	addq	%rsi, %rax	# _5090, _5089
	adcq	%rdi, %rdx	# _5090, _5089
	vmovq	%rax, %xmm4	# _5089, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm3, %rdi	# a1, tmp7609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5089, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp7190
	mulx	%rdi, %rsi, %rdi	# tmp7609, _5092, _5092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm2, %rdx	# a2, tmp7192
	mulx	%r8, %rax, %rdx	# r1, _5093, _5093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %rsi	# _5093, _5094
	adcq	%rdx, %rdi	# _5093, _5094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7195
	mulx	%r12, %rax, %rdx	# r0, _5095, _5095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rsi, %rax	# _5094, _5095
	adcq	%rdi, %rdx	# _5094, _5095
	vmovq	%rax, %xmm6	# _5095, _p3
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _5095, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm2, %rdx	# a2, tmp7197
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5097, _5097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7199
	mulx	%r8, %rax, %rdx	# r1, _5098, _5098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rsi	# _5098, _5099
	adcq	%rdx, %rdi	# _5098, _5099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r12, %rdx	# r0, tmp7202
	mulx	%r10, %rax, %rdx	# a4, _5100, _5100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rsi, %rax	# _5099, _5100
	adcq	%rdi, %rdx	# _5099, _5100
	vmovq	%rax, %xmm2	# _5100, _p4
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _5100, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7205
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _5102, _5102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r8, %rdx	# r1, tmp7206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%rsi, %xmm0	# _5102, _5102
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _5102, _5102, _5102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	mulx	%r10, %rsi, %rdi	# a4, _5103, _5103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rax	# _5102, _5102
	vpextrq	$1, %xmm0, %rdx	# _5102, _5102
	addq	%rax, %rsi	# _5102, _5104
	adcq	%rdx, %rdi	# _5102, _5104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm8, %rdx	# a5, tmp7209
	mulx	%r12, %rax, %rdx	# r0, _5105, _5105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %rsi	# _5105, _p5
	adcq	%rdx, %rdi	# _5105, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp7211
	mulx	%r10, %r10, %r11	# a4, _5107, _5107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm8, %rdx	# a5, tmp7213
	mulx	%r8, %rax, %rdx	# r1, _5108, _5108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r10, %rax	# _5107, _5108
	adcq	%r11, %rdx	# _5107, _5108
	vmovq	%rax, %xmm14	# _5108, _5109
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _5108, _5109, _5109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rdx	# r0, tmp7215
	mulx	%rcx, %r10, %r11	# a6, _5110, _5110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm14, %rax	# _5109, _5109
	vpextrq	$1, %xmm14, %rdx	# _5109, _5109
	addq	%r10, %rax	# _5110, _5109
	adcq	%r11, %rdx	# _5110, _5109
	vmovq	%rax, %xmm14	# _5109, _p6
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _5109, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm8, %rdx	# a5, tmp7218
	mulx	-336(%rbp), %r10, %r11	# %sfp, _5112, _5112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r8, %rdx	# r1, tmp7219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%r10, %xmm8	# _5112, _5112
	vpinsrq	$1, %r11, %xmm8, %xmm8	#, _5112, _5112, _5112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	mulx	%rcx, %r10, %r11	# a6, _5113, _5113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm8, %rax	# _5112, _5112
	vpextrq	$1, %xmm8, %rdx	# _5112, _5112
	addq	%r10, %rax	# _5113, _5112
	adcq	%r11, %rdx	# _5113, _5112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%rax, %r10	# _5112, tmp6070
	movq	%rdx, %r11	# _5112,
	salq	$3, %r10	#, tmp6070
	shldq	$3, %rax, %r11	#, tmp6070,
	subq	%rax, %r10	# _p7_5114, tmp6071
	sbbq	%rdx, %r11	# _p7_5114,
	shldq	$4, %r10, %r11	#, tmp6072,
	salq	$4, %r10	#, tmp6072
	addq	%rax, %r10	# _p7_5114, _5116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm12, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%rdx, %r11	# _p7_5114, _5116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%rax, %r10	# _p0, _p0
	vpextrq	$1, %xmm12, %rdx	# _p0, _p0
	adcq	%rdx, %r11	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	-368(%rbp), %rdx	# %sfp, tmp7226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm10, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	mulx	%rcx, %rcx, %rbx	# a6, _5118, _5118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm10, %rdx	# _p1, _p1
	addq	%rax, %rcx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r10, %rax	# _p0, _5120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	adcq	%rdx, %rbx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r11, %rdx	# _p0, _5120
	shrdq	$50, %r11, %rax	#, _5120, _5120
	shrq	$50, %rdx	#, _5120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rcx, %rax	# _p1, _5120
	adcq	%rbx, %rdx	# _p1, _5120
	vmovq	%rax, %xmm0	# _5120, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r14, %r10	# tmp5830, _p0
	andq	%r15, %r11	#, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5120, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm4, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r10, %r12	# _p0, a0
	movq	%r11, %r13	# _p0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm0, %rbx	# _p1, _5123
	vmovq	%xmm0, %rcx	# _p1, _5123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %rbx, %rcx	#, _5123, _5123
	shrq	$50, %rbx	#, _5123
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %rcx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm0, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %rbx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r14, %rax	# tmp5830, _p1
	vpextrq	$1, %xmm0, %rdx	# _p1, _p1
	andq	%r15, %rdx	#, _p1
	vmovq	%rax, %xmm4	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rcx, %rax	# _p2, _5126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %rbx, %rax	#, _5126, _5126
	movq	%rbx, %rdx	# _p2, _5126
	shrq	$50, %rdx	#, _5126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rax, %r10	# _5126, _5126
	vmovq	%xmm6, %rax	# _p3, _p3
	addq	%r10, %rax	# _5126, _p3
	movq	%rdx, %r11	# _5126, _5126
	vpextrq	$1, %xmm6, %rdx	# _p3, _p3
	adcq	%r11, %rdx	# _5126, _p3
	vmovq	%rax, %xmm0	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r14, %rcx	# tmp5830, a2
	andq	%r15, %rbx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %rdx, %rax	#, _5129, _5129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrq	$50, %rdx	#, _5129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%rax, %r10	# _5129, _5129
	vmovq	%xmm2, %rax	# _p4, _p4
	movq	%rdx, %r11	# _5129, _5129
	addq	%r10, %rax	# _5129, _p4
	vpextrq	$1, %xmm2, %rdx	# _p4, _p4
	adcq	%r11, %rdx	# _5129, _p4
	vmovq	%rax, %xmm6	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm0, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p4, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r14, %rax	# tmp5830, _p3
	vpextrq	$1, %xmm0, %rdx	# _p3, _p3
	andq	%r15, %rdx	#, _p3
	vmovq	%rax, %xmm2	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm6, %rax	# _p4, _5132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# _p4, _5132
	shrdq	$50, %rdx, %rax	#, _5132, _5132
	shrq	$50, %rdx	#, _5132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%rax, %rsi	# _5132, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm6, %rax	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	adcq	%rdx, %rdi	# _5132, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r14, %rax	# tmp5830, _p4
	vpextrq	$1, %xmm6, %rdx	# _p4, _p4
	andq	%r15, %rdx	#, _p4
	vmovq	%rax, %xmm6	# _p4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rsi, %rax	# _p5, _5135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %rdi, %rax	#, _5135, _5135
	movq	%rdi, %rdx	# _p5, _5135
	shrq	$50, %rdx	#, _5135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rax, %r10	# _5135, _5135
	vmovq	%xmm14, %rax	# _p6, _p6
	addq	%r10, %rax	# _5135, _p6
	movq	%rdx, %r11	# _5135, _5135
	vpextrq	$1, %xmm14, %rdx	# _p6, _p6
	adcq	%r11, %rdx	# _5135, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r14, %rsi	# tmp5830, _p5
	andq	%r15, %rdi	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	movq	%rax, %r10	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%rsi, %xmm0	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	%rax, %rsi	# _p6, _5138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	movq	%rdx, %r11	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %rdx, %rsi	#, _5138, _5138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	movq	-384(%rbp), %rdx	# %sfp, tmp5888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm4, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	mulx	%rsi, %rsi, %rdi	# _5138, _5139, _5139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm4, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	addq	%r12, %rsi	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	movq	-400(%rbp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%r13, %rdi	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%r14, %r10	# tmp5830, _p6
	andq	%r15, %r11	#, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-352(%rbp), %r13	# %sfp, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vmovq	%r10, %xmm8	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %r10	# a0, _5142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpinsrq	$1, %r11, %xmm8, %xmm8	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %r10	#, _5142, _5142
	movq	%rdi, %r11	# a0, _5142
	shrq	$50, %r11	#, _5142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rax, %r10	# a1, a1
	adcq	%rdx, %r11	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, _5145
	movq	%r11, %rdx	# a1, _5145
	shrdq	$50, %r11, %rax	#, _5145, _5145
	shrq	$50, %rdx	#, _5145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rcx, %rax	# a2, _5145
	adcq	%rbx, %rdx	# a2, _5145
	vmovq	%rax, %xmm10	# _5145, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm2, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5145, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm2, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm10, %rbx	# a2, _5148
	vmovq	%xmm10, %rcx	# a2, _5148
	shrdq	$50, %rbx, %rcx	#, _5148, _5148
	shrq	$50, %rbx	#, _5148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rcx, %rax	# _5148, a3
	adcq	%rbx, %rdx	# _5148, a3
	vmovq	%rax, %xmm4	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm6, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm4, %rbx	# a3, _5151
	vmovq	%xmm4, %rcx	# a3, _5151
	shrdq	$50, %rbx, %rcx	#, _5151, _5151
	shrq	$50, %rbx	#, _5151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %rax	# _5151, a4
	adcq	%rbx, %rdx	# _5151, a4
	vmovq	%rax, %xmm2	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm0, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# a4, _5154
	vmovq	%xmm2, %rcx	# a4, _5154
	shrdq	$50, %rbx, %rcx	#, _5154, _5154
	shrq	$50, %rbx	#, _5154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	48(%r13), %rax	# MEM <unsigned long> [(char * {ref-all})_18819 + 48B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	56(%r13), %rdx	# MEM <unsigned long> [(char * {ref-all})_18819 + 56B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a0_5144
	andq	%r15, %rdi	#, a0_5144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovq	%rax, %xmm0	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r14, %rax	# tmp5830, _4935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	movq	-392(%rbp), %r13	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:141:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _n, _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r15, %rdx	#, _4935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rsi, %rax	# a0_5144, _4935
	adcq	%rdi, %rdx	# a0_5144, _4935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vpextrq	$1, %xmm0, %rdi	# _n, _4942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%rax, %xmm6	# _4935, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdi, %rsi	# _4942, _4942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm10, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	xorl	%edi, %edi	# _4942
	shrq	$36, %rsi	#, _4942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:143:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _4935, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm10, %rdx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	$268435456, %rsi	#, _6094
	adcq	$0, %rdi	#, _6094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rax	# tmp5830, a2
	andq	%r15, %rdx	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	%rsi, %rax	# _6094, a2_5150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm6, %rsi	# a0, _4949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:145:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%rdi, %rdx	# _6094, a2_5150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm6, %rdi	# a0, _4949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %r10	# tmp5830, a1_5147
	andq	%r15, %r11	#, a1_5147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %rsi	#, _4949, _4949
	shrq	$50, %rdi	#, _4949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rsi, %r10	# _4949, _6093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm0, %rsi	# _n, _4938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%rdi, %r11	# _4949, _6093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm0, %rdi	# _n, _4938
	shrdq	$50, %rdi, %rsi	#, _4938, _4938
	shrq	$50, %rdi	#, _4938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:144:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r14, %rsi	# tmp5830, _4939
	andq	%r15, %rdi	#, _4939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rsi	# _6093, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm6, %r10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r11, %rdi	# _6093, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %r10	# tmp5830, a0
	vpextrq	$1, %xmm6, %r11	# a0, a0
	andq	%r15, %r11	#, a0
	vmovq	%r10, %xmm6	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rsi, %r10	# a1, _4952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:151:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdi, %r10	#, _4952, _4952
	movq	%rdi, %r11	# a1, _4952
	shrq	$50, %r11	#, _4952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r10, %rax	# _4952, a2
	adcq	%r11, %rdx	# _4952, a2
	vmovq	%rax, %xmm26	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a1
	andq	%r15, %rdi	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%rsi, %xmm7	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm26, %r11	# a2, _4955
	vmovq	%xmm26, %r10	# a2, _4955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:152:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdi, %xmm7, %xmm7	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %r11, %r10	#, _4955, _4955
	shrq	$50, %r11	#, _4955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r10, %rax	# _4955, _4955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm4, %r10	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r11, %rdx	# _4955, _4955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %r10	# tmp5830, a3
	vpextrq	$1, %xmm4, %r11	# a3, a3
	andq	%r15, %r11	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rax, %r10	# _4955, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm26, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdx, %r11	# _4955, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %rax	# tmp5830, a2
	vpextrq	$1, %xmm26, %rdx	# a2, a2
	andq	%r15, %rdx	#, a2
	vmovq	%rax, %xmm26	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r10, %rax	# a3, _4958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:153:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %r11, %rax	#, _4958, _4958
	movq	%r11, %rdx	# a3, _4958
	shrq	$50, %rdx	#, _4958
	vmovq	%rax, %xmm30	# _4958, _4958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm2, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4958, _4958, _4958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %rax	# tmp5830, a4
	vpextrq	$1, %xmm2, %rdx	# a4, a4
	andq	%r15, %rdx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %rsi	# a4, a4_5156
	vmovq	%xmm30, %rax	# _4958, _4958
	addq	%rsi, %rax	# a4_5156, _4958
	movq	%rdx, %rdi	# a4, a4_5156
	vpextrq	$1, %xmm30, %rdx	# _4958, _4958
	adcq	%rdi, %rdx	# a4_5156, _4958
	vmovq	%rax, %xmm30	# _4958, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %r10	# tmp5830, a3
	andq	%r15, %r11	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4958, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%r10, %xmm28	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, %rax	# a5, a5_5159
	movq	%rbx, %rdx	# a5, a5_5159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:154:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %r11, %xmm28, %xmm28	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm30, %r10	# a4, _4961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %rax	# tmp5830, a5_5159
	andq	%r15, %rdx	#, a5_5159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm30, %r11	# a4, _4961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm8, %rsi	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r11, %r10	#, _4961, _4961
	shrq	$50, %r11	#, _4961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %r10	# a5_5159, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm30, %rax	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %r11	# a5_5159, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %rax	# tmp5830, a4
	vpextrq	$1, %xmm30, %rdx	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rbx, %rcx	#, _5157, _5157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r15, %rdx	#, a4
	vmovq	%rax, %xmm30	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rsi, %rcx	# a6, a6_5158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r10, %rax	# a5, _4964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:155:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm6, %rdx	# a0, tmp7290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %r11, %rax	#, _4964, _4964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	mulx	%r12, %rsi, %rdi	# r0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %rcx	# _4964, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:156:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %r10	# tmp5830, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:158:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%rsi, %xmm0	# _p0, _p0
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	%r8, %rsi, %rdi	# r1, _4968, _4968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	%r12, %rdx	# r0, tmp7294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%rsi, %xmm8	# _4968, _4968
	vpinsrq	$1, %rdi, %xmm8, %xmm8	#, _4968, _4968, _4968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm7, %rdi	# a1, tmp7606
	mulx	%rdi, %rsi, %rdi	# tmp7606, _4969, _4969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:159:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm8, %rax	# _4968, _4968
	vpextrq	$1, %xmm8, %rdx	# _4968, _4968
	addq	%rsi, %rax	# _4969, _4968
	adcq	%rdi, %rdx	# _4969, _4968
	vmovq	%rax, %xmm8	# _4968, _p1
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _4968, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm6, %rdx	# a0, tmp7298
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _4971, _4971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r8, %rdx	# r1, tmp7300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%rsi, %xmm2	# _4971, _4971
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _4971, _4971, _4971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm7, %rdi	# a1, tmp7605
	mulx	%rdi, %rsi, %rdi	# tmp7605, _4972, _4972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm2, %rax	# _4971, _4971
	vpextrq	$1, %xmm2, %rdx	# _4971, _4971
	addq	%rsi, %rax	# _4972, _4971
	adcq	%rdi, %rdx	# _4972, _4971
	vmovq	%rax, %xmm6	# _4971, _4973
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _4971, _4973, _4973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm26, %rdx	# a2, tmp7304
	mulx	%r12, %rsi, %rdi	# r0, _4974, _4974
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm6, %rax	# _4973, _4973
	vpextrq	$1, %xmm6, %rdx	# _4973, _4973
	addq	%rsi, %rax	# _4974, _4973
	adcq	%rdi, %rdx	# _4974, _4973
	vmovq	%rax, %xmm6	# _4973, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm7, %rdi	# a1, tmp7604
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:160:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _4973, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	-336(%rbp), %rdx	# %sfp, tmp7307
	mulx	%rdi, %rsi, %rdi	# tmp7604, _4976, _4976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm26, %rdx	# a2, tmp7309
	mulx	%r8, %rax, %rdx	# r1, _4977, _4977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %rsi	# _4977, _4978
	adcq	%rdx, %rdi	# _4977, _4978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm28, %rdx	# a3, tmp7312
	mulx	%r12, %rax, %rdx	# r0, _4979, _4979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:161:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rsi, %rax	# _4978, _4979
	adcq	%rdi, %rdx	# _4978, _4979
	vmovq	%rax, %xmm12	# _4979, _p3
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _4979, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm26, %rdx	# a2, tmp7314
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _4981, _4981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm28, %rdx	# a3, tmp7316
	mulx	%r8, %rax, %rdx	# r1, _4982, _4982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rsi	# _4982, _4983
	adcq	%rdx, %rdi	# _4982, _4983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm30, %rdx	# a4, tmp7319
	mulx	%r12, %rax, %rdx	# r0, _4984, _4984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:162:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rsi, %rax	# _4983, _4984
	adcq	%rdi, %rdx	# _4983, _4984
	vmovq	%rax, %xmm26	# _4984, _p4
	vpinsrq	$1, %rdx, %xmm26, %xmm26	#, _4984, _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm28, %rdx	# a3, tmp7321
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _4986, _4986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm30, %rdx	# a4, tmp7323
	mulx	%r8, %rax, %rdx	# r1, _4987, _4987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %rsi	# _4987, _4988
	adcq	%rdx, %rdi	# _4987, _4988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r12, %rdx	# r0, tmp7326
	mulx	%r10, %rax, %rdx	# a5, _4989, _4989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:163:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rsi, %rax	# _4988, _4989
	adcq	%rdi, %rdx	# _4988, _4989
	vmovq	%rax, %xmm28	# _4989, _p5
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, _4989, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm30, %rdx	# a4, tmp7328
	mulx	-336(%rbp), %rsi, %rdi	# %sfp, _4991, _4991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r8, %rdx	# r1, tmp7330
	mulx	%r10, %rax, %rdx	# a5, _4992, _4992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %rsi	# _4992, _4993
	adcq	%rdx, %rdi	# _4992, _4993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rdx	# r0, tmp7333
	mulx	%rcx, %rax, %rdx	# a6, _4994, _4994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rsi, %rax	# _4993, _4994
	adcq	%rdi, %rdx	# _4993, _4994
	vmovq	%rax, %xmm30	# _4994, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vmovq	%xmm8, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:164:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4994, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	-336(%rbp), %rdx	# %sfp, tmp7335
	mulx	%r10, %r10, %r11	# a5, _4996, _4996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r8, %rdx	# r1, tmp7336
	mulx	%rcx, %rsi, %rdi	# a6, _4997, _4997
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	movq	-368(%rbp), %rdx	# %sfp, tmp7340
	mulx	%rcx, %rcx, %rbx	# a6, _5002, _5002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm8, %rdx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:165:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%rsi, %r10	# _4997, _p7_4998
	adcq	%rdi, %r11	# _4997, _p7_4998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	movq	%r10, %rsi	# _p7_4998, tmp6159
	movq	%r11, %rdi	# _p7_4998,
	salq	$3, %rsi	#, tmp6159
	shldq	$3, %r10, %rdi	#, tmp6159,
	subq	%r10, %rsi	# _p7_4998, tmp6160
	sbbq	%r11, %rdi	# _p7_4998,
	shldq	$4, %rsi, %rdi	#, tmp6161,
	salq	$4, %rsi	#, tmp6161
	addq	%r10, %rsi	# _p7_4998, _5000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	vmovq	%xmm0, %r10	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	adcq	%r11, %rdi	# _p7_4998, _5000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:168:     _p0 += _p7 * 113;
	addq	%r10, %rsi	# _p0, _p0
	vpextrq	$1, %xmm0, %r11	# _p0, _p0
	adcq	%r11, %rdi	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rsi, %r10	# _p0, _5004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:169:     _p1 += _p8 * 113;
	addq	%rax, %rcx	# _p1, _p1
	adcq	%rdx, %rbx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rdi, %r11	# _p0, _5004
	shrdq	$50, %rdi, %r10	#, _5004, _5004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm6, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrq	$50, %r11	#, _5004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%r10, %rcx	# _5004, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	adcq	%r11, %rbx	# _5004, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rcx, %r10	# _p1, _5007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:171:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r14, %rsi	# tmp5830, a0
	andq	%r15, %rdi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rbx, %r11	# _p1, _5007
	shrdq	$50, %rbx, %r10	#, _5007, _5007
	shrq	$50, %r11	#, _5007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %r10	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm12, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %r11	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r14, %rcx	# tmp5830, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm12, %rdx	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r15, %rbx	#, _p1
	vmovq	%rcx, %xmm0	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%r10, %rcx	# _p2, _5010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:172:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %r11, %rcx	#, _5010, _5010
	movq	%r11, %rbx	# _p2, _5010
	shrq	$50, %rbx	#, _5010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%rcx, %rax	# _5010, _p3
	adcq	%rbx, %rdx	# _5010, _p3
	vmovq	%rax, %xmm12	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r14, %r10	# tmp5830, _p2
	andq	%r15, %r11	#, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm26, %rax	# _p4, _p4
	vpextrq	$1, %xmm26, %rdx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm12, %rbx	# _p3, _5013
	vmovq	%xmm12, %rcx	# _p3, _5013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%r10, %xmm7	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %rbx, %rcx	#, _5013, _5013
	shrq	$50, %rbx	#, _5013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:173:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, _p2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %rcx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm12, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %rbx	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r14, %rax	# tmp5830, _p3
	vpextrq	$1, %xmm12, %rdx	# _p3, _p3
	andq	%r15, %rdx	#, _p3
	vmovq	%rax, %xmm12	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rcx, %rax	# _p4, _5016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:174:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %rbx, %rax	#, _5016, _5016
	movq	%rbx, %rdx	# _p4, _5016
	shrq	$50, %rdx	#, _5016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rax, %r10	# _5016, _5016
	vmovq	%xmm28, %rax	# _p5, _p5
	addq	%r10, %rax	# _5016, _p5
	movq	%rdx, %r11	# _5016, _5016
	vpextrq	$1, %xmm28, %rdx	# _p5, _p5
	adcq	%r11, %rdx	# _5016, _p5
	vmovq	%rax, %xmm28	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r14, %rcx	# tmp5830, a4
	andq	%r15, %rbx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %rdx, %rax	#, _5019, _5019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:175:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, _p5, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %rdx	#, _5019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rax, %r10	# _5019, _5019
	vmovq	%xmm30, %rax	# _p6, _p6
	movq	%rdx, %r11	# _5019, _5019
	addq	%r10, %rax	# _5019, _p6
	vpextrq	$1, %xmm30, %rdx	# _p6, _p6
	adcq	%r11, %rdx	# _5019, _p6
	vmovq	%rax, %xmm30	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm28, %rax	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _p6, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r14, %rax	# tmp5830, _p5
	vpextrq	$1, %xmm28, %rdx	# _p5, _p5
	andq	%r15, %rdx	#, _p5
	vmovq	%rax, %xmm28	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm30, %rax	# _p6, _5022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:176:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	vpextrq	$1, %xmm30, %rdx	# _p6, _5022
	shrdq	$50, %rdx, %rax	#, _5022, _5022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	mulq	-384(%rbp)	# %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	addq	%rax, %rsi	# _5023, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vmovq	%xmm30, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:178:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %rdi	# _5023, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	andq	%r14, %rax	# tmp5830, _p6
	vpextrq	$1, %xmm30, %rdx	# _p6, _p6
	andq	%r15, %rdx	#, _p6
	vmovq	%rax, %xmm30	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %rax	# a0, _5026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:179:     a6 = _p6 & MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %rax	#, _5026, _5026
	movq	%rdi, %rdx	# a0, _5026
	shrq	$50, %rdx	#, _5026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rax, %r10	# _5026, _5026
	vmovq	%xmm0, %rax	# a1, a1
	addq	%r10, %rax	# _5026, a1
	movq	%rdx, %r11	# _5026, _5026
	vpextrq	$1, %xmm0, %rdx	# a1, a1
	adcq	%r11, %rdx	# _5026, a1
	vmovq	%rax, %xmm0	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a0
	andq	%r15, %rdi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _5029, _5029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm7, %r10	# a2, a2
	vpextrq	$1, %xmm7, %r11	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	shrq	$50, %rdx	#, _5029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rax, %r10	# _5029, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm0, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rdx, %r11	# _5029, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%rsi, %xmm10	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r14, %rax	# tmp5830, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r10, %rsi	# a2, _5032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# a1, a1
	vmovq	%rax, %xmm8	# a1, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %r11, %rsi	#, _5032, _5032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm12, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r15, %rdx	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:181:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdi, %xmm10, %xmm10	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r11, %rdi	# a2, _5032
	shrq	$50, %rdi	#, _5032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:182:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rax, %rsi	# a3, a3
	vpextrq	$1, %xmm12, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm28, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdx, %rdi	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r14, %r10	# tmp5830, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm28, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r15, %r11	#, a2
	vmovq	%r10, %xmm6	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rsi, %r10	# a3, _5035
	shrdq	$50, %rdi, %r10	#, _5035, _5035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:183:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdi, %r11	# a3, _5035
	shrq	$50, %r11	#, _5035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %r10	# a4, a4
	adcq	%rbx, %r11	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r10, %rcx	# a4, _5038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r14, %rsi	# tmp5830, a3
	andq	%r15, %rdi	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r11, %rbx	# a4, _5038
	shrdq	$50, %r11, %rcx	#, _5038, _5038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%rsi, %xmm12	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	shrq	$50, %rbx	#, _5038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:184:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	%rdx, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, %rsi	# a5, _5041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm30, %rax	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r14, %r10	# tmp5830, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rbx, %rdi	# a5, _5041
	shrdq	$50, %rbx, %rsi	#, _5041, _5041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r15, %r11	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm30, %rdx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rdi	#, _5041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rsi, %rax	# _5041, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%r10, %xmm26	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%rdi, %rdx	# _5041, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r14, %rcx	# tmp5830, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%rax, %xmm30	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r15, %rbx	#, a5
	vmovq	%rcx, %xmm28	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:255:         for (int i = 0; i < 512; i += 64) {
	addq	$64, -352(%rbp)	#, %sfp
	movq	-416(%rbp), %rax	# %sfp, ivtmp.309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:185:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r11, %xmm26, %xmm26	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, a6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:186:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rbx, %xmm28, %xmm28	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:255:         for (int i = 0; i < 512; i += 64) {
	cmpq	%rax, -352(%rbp)	# ivtmp.309, %sfp
	jne	.L16	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	movq	-352(%rbp), %rax	# %sfp, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:263:         plaintext += 512;
	movl	-480(%rbp), %r11d	# %sfp, c12
	movq	-496(%rbp), %rbx	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	addq	$512, %rax	#, ivtmp.304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:264:         c12 += 8;
	addl	$8, %r11d	#, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	movq	%rax, -416(%rbp)	# ivtmp.309, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:263:         plaintext += 512;
	addq	$512, %rbx	#, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	cmpq	-432(%rbp), %rax	# %sfp, ivtmp.309
	jne	.L17	#,
	movq	-1504(%rbp), %rsi	# %sfp, _18957
	movq	-1512(%rbp), %rax	# %sfp, _18958
	movq	-1448(%rbp), %rbx	# %sfp, ivtmp.309
	movq	-1520(%rbp), %r11	# %sfp, plaintext
	leal	9(,%rax,8), %eax	#, c12
	movq	-1408(%rbp), %r10	# %sfp, remaining_ptxt
	vmovd	-1452(%rbp), %xmm17	# %sfp, _187
	addq	%rsi, %rbx	# _18957, ivtmp.309
	movl	%eax, -400(%rbp)	# c12, %sfp
	vmovd	-1456(%rbp), %xmm16	# %sfp, _189
	leaq	512(%r11,%rsi), %r11	#, plaintext
	movq	%rbx, -368(%rbp)	# out, %sfp
	vmovd	-1460(%rbp), %xmm13	# %sfp, _191
	andl	$511, %r10d	#, remaining_ptxt
	vmovd	-1464(%rbp), %xmm15	# %sfp, _193
	vmovd	-1468(%rbp), %xmm18	# %sfp, _195
	vmovd	-1472(%rbp), %xmm11	# %sfp, _197
	vmovd	-1476(%rbp), %xmm20	# %sfp, _199
	vmovd	-1480(%rbp), %xmm21	# %sfp, _201
	vmovd	-1484(%rbp), %xmm22	# %sfp, _203
	vmovd	-1488(%rbp), %xmm23	# %sfp, _204
	vmovd	-1492(%rbp), %xmm24	# %sfp, _205
	vmovq	-1528(%rbp), %xmm14	# %sfp, tmp6467
	vmovq	-1536(%rbp), %xmm7	# %sfp, tmp6468
	vmovq	-1544(%rbp), %xmm25	# %sfp, tmp6478
.L18:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:269:     while (remaining_ptxt >= 64) {
	cmpq	$63, %r10	#, remaining_ptxt
	jbe	.L20	#,
	movq	%r10, %rax	# remaining_ptxt, _18942
	movq	-368(%rbp), %rbx	# %sfp, out
	movl	-400(%rbp), %r14d	# %sfp, c12
	movq	%r11, -336(%rbp)	# plaintext, %sfp
	shrq	$6, %rax	#, _18942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	movq	%r12, -352(%rbp)	# r0, %sfp
	vmovq	-528(%rbp), %xmm9	# %sfp, r1
	leaq	-1(%rax), %rdx	#, _344
	salq	$6, %rax	#, _342
	movq	%r10, -416(%rbp)	# remaining_ptxt, %sfp
	movq	-504(%rbp), %r15	# %sfp, r2
	addq	%rbx, %rax	# out, _341
	movq	%rdx, -464(%rbp)	# _344, %sfp
	movq	%rax, -384(%rbp)	# _341, %sfp
	movq	%r11, -480(%rbp)	# plaintext, %sfp
	movq	%r13, -344(%rbp)	# r0, %sfp
	movl	%r14d, %r13d	# c12, c12
	movq	-512(%rbp), %r14	# %sfp, r2
	.p2align 4
	.p2align 3
.L21:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:275:         CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	subq	$8, %rsp	#,
	vmovq	%xmm7, %r9	# tmp6468,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:274:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%r13d, -272(%rbp)	# c12, x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:275:         CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	vmovq	%xmm14, %r8	# tmp6467,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:272:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm17, -304(%rbp)	# _187, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:272:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm16, -300(%rbp)	# _189, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:272:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm13, -296(%rbp)	# _191, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:272:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm15, -292(%rbp)	# _193, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:273:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm18, -288(%rbp)	# _195, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:273:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm11, -284(%rbp)	# _197, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:273:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm20, -280(%rbp)	# _199, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:273:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm21, -276(%rbp)	# _201, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:274:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm22, -268(%rbp)	# _203, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:274:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm23, -264(%rbp)	# _204, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:274:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm24, -260(%rbp)	# _205, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:275:         CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	vmovq	%xmm25, (%rsp)	# tmp6478,
	pushq	-1400(%rbp)	# %sfp
	pushq	-1392(%rbp)	# %sfp
	pushq	-1384(%rbp)	# %sfp
	pushq	-1376(%rbp)	# %sfp
	pushq	-1368(%rbp)	# %sfp
	pushq	-1360(%rbp)	# %sfp
	pushq	-1352(%rbp)	# %sfp
	movq	-1328(%rbp), %rcx	# %sfp,
	pushq	-1344(%rbp)	# %sfp
	movq	-1320(%rbp), %rdx	# %sfp,
	pushq	-1336(%rbp)	# %sfp
	movq	-1312(%rbp), %rsi	# %sfp,
	movq	-1304(%rbp), %rdi	# %sfp,
	call	CHACHA20.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movl	-312(%rbp), %edi	# x2, tmp7398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	addq	$80, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%xmm20, %r9d	# _199, _75
	addl	-280(%rbp), %r9d	# x10, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movl	-320(%rbp), %eax	# x0, tmp7395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%xmm23, %r10d	# _204, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%xmm16, %ecx	# _189, _60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	addl	$2036477234, %edi	#, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%r9d, %xmm19	# _75, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	movl	-272(%rbp), %r9d	# x12, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	-264(%rbp), %r10d	# x14, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vmovd	%edi, %xmm2	# _51, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movl	-308(%rbp), %edi	# x3, tmp7399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%r10d, %xmm4	# _87, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%xmm24, %r10d	# _205, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	%r13d, %r9d	# c12, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	addl	-300(%rbp), %ecx	# x5, _60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:293:         c12++;
	addl	$1, %r13d	#, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	-260(%rbp), %r10d	# x15, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	leal	1797285236(%rdi), %edx	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%xmm17, %edi	# _187, _57
	addl	-304(%rbp), %edi	# x4, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movq	-336(%rbp), %r12	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%edi, %xmm1	# _57, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%xmm13, %edi	# _191, _63
	addl	-296(%rbp), %edi	# x6, _63
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa	%xmm10, -176(%rbp)	# a0, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%edi, %xmm5	# _63, _63
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%r9d, %xmm3	# _81, _81
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:292:         plaintext += 64;
	addq	$64, %r12	#, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa	%xmm8, -160(%rbp)	# acc$16, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%xmm18, %edi	# _195, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%xmm22, %r9d	# _203, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	addl	-288(%rbp), %edi	# x8, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:282:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	-268(%rbp), %r9d	# x13, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	leal	1634760805(%rax), %r11d	#, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r10d, %xmm4, %xmm4	# _90, _87, tmp6246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movl	-316(%rbp), %eax	# x1, tmp7396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%edi, %xmm0	# _69, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r9d, %xmm3, %xmm3	# _84, _81, tmp6247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%xmm15, %esi	# _193, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	movq	%rbx, %r9	# out,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:280:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	addl	-292(%rbp), %esi	# x7, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%xmm11, %edi	# _197, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%xmm21, %r8d	# _201, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	addl	-284(%rbp), %edi	# x9, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:281:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	addl	-276(%rbp), %r8d	# x11, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %esi, %xmm5, %xmm5	# _66, _63, tmp6253
	vpunpcklqdq	%xmm4, %xmm3, %xmm3	# tmp6246, tmp6247, tmp6245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	addl	$857760878, %eax	#, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa	%xmm6, -144(%rbp)	# a2, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r8d, %xmm19, %xmm4	# _78, _75, tmp6249
	vpinsrd	$1, %edi, %xmm0, %xmm0	# _72, _69, tmp6250
	vpinsrd	$1, %ecx, %xmm1, %xmm1	# _60, _57, tmp6254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	movq	-344(%rbp), %rdi	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpunpcklqdq	%xmm4, %xmm0, %xmm0	# tmp6249, tmp6250, tmp6248
	vpunpcklqdq	%xmm5, %xmm1, %xmm1	# tmp6253, tmp6254, tmp6252
	vmovd	%r11d, %xmm5	# _45, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	movq	-520(%rbp), %r8	# %sfp, tmp6261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vinserti32x4	$0x1, %xmm3, %ymm0, %ymm3	# tmp6245, tmp6248, tmp6244
	vpinsrd	$1, %edx, %xmm2, %xmm2	# _54, _51, tmp6256
	vpinsrd	$1, %eax, %xmm5, %xmm0	# _48, _45, tmp6257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	movq	-352(%rbp), %rsi	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpunpcklqdq	%xmm2, %xmm0, %xmm0	# tmp6256, tmp6257, tmp6255
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa	%xmm12, -128(%rbp)	# acc$48, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
	movq	%rdi, %rdx	# tmp6263,
	vmovq	%rdi, %xmm12	# r0, tmp6263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vinserti32x4	$0x1, %xmm1, %ymm0, %ymm0	# tmp6252, tmp6255, tmp6251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa64	%xmm26, -112(%rbp)	# acc$64, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B]
	vmovq	%xmm9, %rcx	# r1,
	vmovq	%rsi, %xmm19	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:279:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vinserti32x8	$0x1, %ymm3, %zmm0, %zmm0	# tmp6244, tmp6251, _18899
	vpxord	-64(%r12), %zmm0, %zmm0	# MEM <vector(64) unsigned char> [(char * {ref-all})plaintext_4615], _18899, vect__46.271_18859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	vmovdqa64	%xmm28, -96(%rbp)	# a5, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B]
	vmovdqa64	%xmm30, -80(%rbp)	# a6, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:283:         memcpy(out, block, 64);
	vmovdqu8	%zmm0, (%rbx)	# vect__46.271_18859, MEM <vector(64) unsigned char> [(char * {ref-all})out_206]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:286:         POLY350(acc, r0, r1, r2, out);
	pushq	%r15	# r2
	pushq	%r14	# r2
	movq	-424(%rbp), %rdi	# %sfp,
	movq	%r8, -336(%rbp)	# tmp6261, %sfp
	call	POLY350	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:287:         POLY350(acc, r0, r1, r2, out + 16);
	pushq	%r15	# r2
	movq	-336(%rbp), %r8	# %sfp, tmp6261
	leaq	16(%rbx), %r9	#,
	pushq	%r14	# r2
	movq	-424(%rbp), %rdi	# %sfp,
	vmovq	%xmm12, %rdx	# tmp6263,
	vmovq	%xmm9, %rcx	# r1,
	vmovq	%xmm19, %rsi	# r0,
	call	POLY350	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:288:         POLY350(acc, r0, r1, r2, out + 32);
	addq	$32, %rsp	#,
	movq	-336(%rbp), %r8	# %sfp, tmp6261
	movq	-424(%rbp), %rdi	# %sfp,
	pushq	%r15	# r2
	leaq	32(%rbx), %r9	#,
	vmovq	%xmm12, %rdx	# tmp6263,
	vmovq	%xmm9, %rcx	# r1,
	pushq	%r14	# r2
	vmovq	%xmm19, %rsi	# r0,
	call	POLY350	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:289:         POLY350(acc, r0, r1, r2, out + 48);
	pushq	%r15	# r2
	movq	-336(%rbp), %r8	# %sfp, tmp6261
	leaq	48(%rbx), %r9	#,
	pushq	%r14	# r2
	vmovq	%xmm12, %rdx	# tmp6263,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:291:         out += 64;
	addq	$64, %rbx	#, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:289:         POLY350(acc, r0, r1, r2, out + 48);
	movq	-424(%rbp), %rdi	# %sfp,
	vmovq	%xmm9, %rcx	# r1,
	vmovq	%xmm19, %rsi	# r0,
	call	POLY350	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:292:         plaintext += 64;
	movq	%r12, -336(%rbp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:269:     while (remaining_ptxt >= 64) {
	addq	$32, %rsp	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:289:         POLY350(acc, r0, r1, r2, out + 48);
	vmovdqa	-176(%rbp), %xmm10	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], a0
	vmovdqa	-128(%rbp), %xmm12	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], acc$48
	vmovdqa64	-112(%rbp), %xmm26	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B], acc$64
	vmovdqa64	-96(%rbp), %xmm28	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], a5
	vmovdqa64	-80(%rbp), %xmm30	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], a6
	vmovdqa	-160(%rbp), %xmm8	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], acc$16
	vmovdqa	-144(%rbp), %xmm6	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:269:     while (remaining_ptxt >= 64) {
	cmpq	%rbx, -384(%rbp)	# out, %sfp
	jne	.L21	#,
	movq	-464(%rbp), %rdx	# %sfp, _344
	movq	-368(%rbp), %rbx	# %sfp, out
	movq	-416(%rbp), %r10	# %sfp, remaining_ptxt
	movq	-480(%rbp), %r11	# %sfp, plaintext
	movq	%rdx, %rax	# _344, _18947
	movq	-352(%rbp), %r12	# %sfp, r0
	movq	-344(%rbp), %r13	# %sfp, r0
	salq	$6, %rax	#, _18947
	andl	$63, %r10d	#, remaining_ptxt
	leaq	64(%rbx,%rax), %rbx	#, out
	leaq	64(%r11,%rax), %r11	#, plaintext
	movq	%rbx, -368(%rbp)	# out, %sfp
	movl	-400(%rbp), %ebx	# %sfp, c12
	leal	1(%rbx,%rdx), %ebx	#, c12
	movl	%ebx, -400(%rbp)	# c12, %sfp
.L20:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:298:     if (remaining_ptxt > 0) {
	testq	%r10, %r10	# remaining_ptxt
	jne	.L71	#,
.L22:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:335:     uint64_t len_block[2] = { aad_len, ptxt_size };
	movq	-1416(%rbp), %rax	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	%r12, %rsi	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r12d, %r12d	# _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	-520(%rbp), %rdx	# %sfp, r1
	vmovdqa	%xmm12, -128(%rbp)	# acc$48, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
	movq	-1424(%rbp), %r9	# %sfp,
	movq	-424(%rbp), %rdi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:335:     uint64_t len_block[2] = { aad_len, ptxt_size };
	movq	%rax, -240(%rbp)	# aad_len, MEM[(uint64_t[2] *)_18723][0]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	%rdx, %r8	# r1, tmp6429
	movq	%r13, %rdx	# r0, tmp6431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:335:     uint64_t len_block[2] = { aad_len, ptxt_size };
	movq	-1408(%rbp), %rax	# %sfp, ptxt_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	vmovdqa	%xmm10, -176(%rbp)	# a0, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:335:     uint64_t len_block[2] = { aad_len, ptxt_size };
	movq	%rax, -232(%rbp)	# ptxt_size, MEM[(uint64_t[2] *)_18723][1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	-528(%rbp), %rax	# %sfp, r1
	vmovdqa	%xmm8, -160(%rbp)	# acc$16, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
	vmovdqa	%xmm6, -144(%rbp)	# a2, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B]
	movq	%rax, %rcx	# r1, r1
	vmovdqa64	%xmm26, -112(%rbp)	# acc$64, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B]
	vmovdqa64	%xmm28, -96(%rbp)	# a5, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B]
	vmovdqa64	%xmm30, -80(%rbp)	# a6, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
	pushq	-504(%rbp)	# %sfp
	pushq	-512(%rbp)	# %sfp
	call	POLY350	#
	movq	-144(%rbp), %rsi	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	-160(%rbp), %rcx	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	xorl	%eax, %eax	# _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	-152(%rbp), %rbx	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	-136(%rbp), %rdi	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rsi, %rdx	# _141, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:336:     POLY350(acc, r0, r1, r2, (uint8_t*)len_block);
	movq	-96(%rbp), %r8	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], acc$80
	movq	-88(%rbp), %r9	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	shldq	$50, %rcx, %rbx	#, _139, _139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$36, %rdx	#, _141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$50, %rcx	#, _139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rdx, %rbx	# _141, _6096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	-120(%rbp), %rdx	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shrdq	$28, %rdi, %rsi	#, _143, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%rax, %rcx	# _141, _6096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	-128(%rbp), %rax	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shrq	$28, %rdi	#, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	-176(%rbp), %rcx	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], _142
	orq	-168(%rbp), %rbx	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], _142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shldq	$22, %rax, %rdx	#, _144, _144
	salq	$22, %rax	#, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _143, _145
	orq	%rdi, %rdx	# _143, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movl	$8, %edi	#, tmp7460
	shlx	%rdi, -112(%rbp), %r13	# tmp7460, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B], _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r8, %rdi	# _148, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r12, %rax	# _146, _147
	orq	%r13, %rdx	# _146, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%esi, %esi	# _148
	salq	$58, %rdi	#, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rsi, %rax	# _148, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	movq	-80(%rbp), %rsi	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrdq	$6, %r9, %r8	#, _149, _149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:343:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%rdi, %rdx	# _148, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	movq	-72(%rbp), %rdi	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrq	$6, %r9	#, _149
	movq	%rcx, %r12	# _142, tmp6448
	movq	%rbx, %r13	# _142,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shldq	$44, %rsi, %rdi	#, _150, _150
	salq	$44, %rsi	#, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:344:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	orq	%r9, %rdi	# _149, _150
	orq	%r8, %rsi	# _149, _150
	xorl	%r9d, %r9d	# _18725
	movq	%rsi, %r14	# _150, v2
	movq	%rdi, %r15	# _150, v2
	popq	%rsi	#
	popq	%rdi	#
	xorl	%edi, %edi	# _18725
	addq	$113, %r12	#, tmp6448
	adcq	$0, %r13	#,
	jc	.L72	#,
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:347:     unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
	orq	%r9, %rdi	# _18725, tmp6491
	setne	%sil	#, _4823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:348:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	andq	%rdx, %rax	# v1, tmp6492
	cmpq	$-1, %rax	#, tmp6492
	sete	%al	#, _4667
	movzbl	%al, %eax	# _4667, _4667
	andq	%rsi, %rax	# _4823, _4667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:348:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	addq	%rax, %r14	# _4667, t2_300
	adcq	$0, %r15	#, t2_300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:350:     if (t2 >> 94) {
	xorl	%edx, %edx	# _153
	movq	%r15, %rax	# t2_300, _153
	shrq	$30, %rax	#, _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:350:     if (t2 >> 94) {
	orq	%rdx, %rax	# _153, tmp6493
	jne	.L33	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:342:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rcx, %r12	# _142, t0
	movq	%rbx, %r13	# _142, t0
.L33:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:354:     v0 += s;
	movq	-368(%rbp), %rax	# %sfp, out
	addq	-1440(%rbp), %r12	# %sfp, tmp6458
	adcq	-1432(%rbp), %r13	# %sfp,
	movq	%r12, (%rax)	# tmp6458, MEM <uint128_t> [(char * {ref-all})out_161]
	movq	%r13, 8(%rax)	#, MEM <uint128_t> [(char * {ref-all})out_161]
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:356: }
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
.L69:
	.cfi_restore_state
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:241:         uint8_t pad_block[16] = {0};
	vpxor	%xmm0, %xmm0, %xmm0	# tmp6482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:242:         memcpy(pad_block, aad, remaining_aad);
	movq	-1424(%rbp), %rsi	# %sfp, tmp4717
	movl	%eax, %ecx	# remaining_aad, remaining_aad
	movq	%rbx, %rdx	# aad, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:241:         uint8_t pad_block[16] = {0};
	vmovdqa	%xmm0, -240(%rbp)	# tmp6482, MEM[(uint8_t[16] *)_18723]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:242:         memcpy(pad_block, aad, remaining_aad);
	cmpl	$8, %eax	#, remaining_aad
	jnb	.L73	#,
.L10:
	xorl	%eax, %eax	# tmp4724
	testb	$4, %cl	#, remaining_aad
	jne	.L74	#,
	testb	$2, %cl	#, remaining_aad
	jne	.L75	#,
.L14:
	andl	$1, %ecx	#, remaining_aad
	jne	.L76	#,
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:243:         POLY350(acc, r0, r1, r2, pad_block);
	leaq	-176(%rbp), %rdi	#, tmp6480
	movq	-528(%rbp), %rax	# %sfp, r1
	movq	-520(%rbp), %rdx	# %sfp, r1
	movq	%r11, -336(%rbp)	# plaintext, %sfp
	vmovdqa	%xmm10, -176(%rbp)	# a0, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc]
	movq	-1424(%rbp), %r9	# %sfp,
	movq	%r12, %rsi	# r0, r0
	vmovdqa	%xmm8, -160(%rbp)	# acc$16, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
	movq	%rax, %rcx	# r1, r1
	movq	%rdx, %r8	# r1, tmp4735
	movq	%r13, %rdx	# r0, tmp4737
	vmovdqa	%xmm6, -144(%rbp)	# a2, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B]
	vmovdqa	%xmm12, -128(%rbp)	# acc$48, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
	vmovdqa64	%xmm26, -112(%rbp)	# acc$64, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B]
	vmovdqa64	%xmm28, -96(%rbp)	# a5, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B]
	vmovdqa64	%xmm30, -80(%rbp)	# a6, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
	movq	%rdi, -424(%rbp)	# tmp6480, %sfp
	pushq	-504(%rbp)	# %sfp
	pushq	-512(%rbp)	# %sfp
	call	POLY350	#
	popq	%rax	#
	popq	%rdx	#
	vmovdqa	-128(%rbp), %xmm12	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], acc$48
	vmovdqa64	-112(%rbp), %xmm26	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B], acc$64
	vmovdqa64	-96(%rbp), %xmm28	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], a5
	vmovdqa64	-80(%rbp), %xmm30	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], a6
	vmovdqa	-176(%rbp), %xmm10	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], a0
	movq	-336(%rbp), %r11	# %sfp, plaintext
	vmovdqa	-160(%rbp), %xmm8	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], acc$16
	vmovdqa	-144(%rbp), %xmm6	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:250:     while (remaining_ptxt >= 512) {
	cmpq	$511, -1408(%rbp)	#, %sfp
	ja	.L19	#,
.L70:
	movl	$1, -400(%rbp)	#, %sfp
	movq	-1408(%rbp), %r10	# %sfp, remaining_ptxt
	jmp	.L18	#
.L71:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:303:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	-400(%rbp), %ebx	# %sfp, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:304:         CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	subq	$8, %rsp	#,
	movq	%r11, -352(%rbp)	# plaintext, %sfp
	vmovq	%xmm7, %r9	# tmp6468,
	movq	%r10, -336(%rbp)	# remaining_ptxt, %sfp
	vmovq	%xmm14, %r8	# tmp6467,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:303:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%ebx, -272(%rbp)	# c12, x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:301:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm17, -304(%rbp)	# _187, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:301:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm16, -300(%rbp)	# _189, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:301:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm13, -296(%rbp)	# _191, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:301:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	vmovd	%xmm15, -292(%rbp)	# _193, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:302:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm18, -288(%rbp)	# _195, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:302:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm11, -284(%rbp)	# _197, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:302:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm20, -280(%rbp)	# _199, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:302:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	vmovd	%xmm21, -276(%rbp)	# _201, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:303:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm22, -268(%rbp)	# _203, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:303:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm23, -264(%rbp)	# _204, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:303:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	vmovd	%xmm24, -260(%rbp)	# _205, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:304:         CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
	vmovq	%xmm25, (%rsp)	# tmp6478,
	pushq	-1400(%rbp)	# %sfp
	pushq	-1392(%rbp)	# %sfp
	pushq	-1384(%rbp)	# %sfp
	pushq	-1376(%rbp)	# %sfp
	pushq	-1368(%rbp)	# %sfp
	pushq	-1360(%rbp)	# %sfp
	movq	-1328(%rbp), %rcx	# %sfp,
	pushq	-1352(%rbp)	# %sfp
	movq	-1320(%rbp), %rdx	# %sfp,
	pushq	-1344(%rbp)	# %sfp
	movq	-1312(%rbp), %rsi	# %sfp,
	pushq	-1336(%rbp)	# %sfp
	movq	-1304(%rbp), %rdi	# %sfp,
	call	CHACHA20.constprop.0	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	-320(%rbp), %eax	# x0, tmp7422
	addq	$80, %rsp	#,
	addl	$1634760805, %eax	#, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	%eax, -240(%rbp)	# _96, MEM[(uint32_t[16] *)_18723][0]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	-316(%rbp), %eax	# x1, tmp7423
	addl	$857760878, %eax	#, _98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	%eax, -236(%rbp)	# _98, MEM[(uint32_t[16] *)_18723][1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	-312(%rbp), %eax	# x2, tmp7424
	addl	$2036477234, %eax	#, _100
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	%eax, -232(%rbp)	# _100, MEM[(uint32_t[16] *)_18723][2]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	-308(%rbp), %eax	# x3, tmp7425
	addl	$1797285236, %eax	#, _102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:307:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	%eax, -228(%rbp)	# _102, MEM[(uint32_t[16] *)_18723][3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	vmovd	%xmm17, %eax	# _187, _187
	addl	-304(%rbp), %eax	# x4, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	%eax, -224(%rbp)	# _104, MEM[(uint32_t[16] *)_18723][4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	vmovd	%xmm16, %eax	# _189, _189
	addl	-300(%rbp), %eax	# x5, _189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	%eax, -220(%rbp)	# _106, MEM[(uint32_t[16] *)_18723][5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	vmovd	%xmm13, %eax	# _191, _191
	addl	-296(%rbp), %eax	# x6, _191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	%eax, -216(%rbp)	# _108, MEM[(uint32_t[16] *)_18723][6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	vmovd	%xmm15, %eax	# _193, _193
	addl	-292(%rbp), %eax	# x7, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:308:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	%eax, -212(%rbp)	# _110, MEM[(uint32_t[16] *)_18723][7]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	vmovd	%xmm18, %eax	# _195, _195
	addl	-288(%rbp), %eax	# x8, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	%eax, -208(%rbp)	# _112, MEM[(uint32_t[16] *)_18723][8]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	vmovd	%xmm11, %eax	# _197, _197
	addl	-284(%rbp), %eax	# x9, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	%eax, -204(%rbp)	# _114, MEM[(uint32_t[16] *)_18723][9]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	vmovd	%xmm20, %eax	# _199, _199
	addl	-280(%rbp), %eax	# x10, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	%eax, -200(%rbp)	# _116, MEM[(uint32_t[16] *)_18723][10]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	vmovd	%xmm21, %eax	# _201, _201
	addl	-276(%rbp), %eax	# x11, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:309:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	%eax, -196(%rbp)	# _118, MEM[(uint32_t[16] *)_18723][11]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	-272(%rbp), %eax	# x12, c12
	addl	%ebx, %eax	# c12, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	%eax, -192(%rbp)	# _120, MEM[(uint32_t[16] *)_18723][12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	vmovd	%xmm22, %eax	# _203, _203
	addl	-268(%rbp), %eax	# x13, _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	%eax, -188(%rbp)	# _122, MEM[(uint32_t[16] *)_18723][13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	vmovd	%xmm23, %eax	# _204, _204
	addl	-264(%rbp), %eax	# x14, _204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	%eax, -184(%rbp)	# _125, MEM[(uint32_t[16] *)_18723][14]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	vmovd	%xmm24, %eax	# _205, _205
	addl	-260(%rbp), %eax	# x15, _205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:310:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	%eax, -180(%rbp)	# _128, MEM[(uint32_t[16] *)_18723][15]
	movq	-336(%rbp), %r10	# %sfp, remaining_ptxt
	movq	-352(%rbp), %r11	# %sfp, plaintext
	leaq	-1(%r10), %rax	#, _18907
	cmpq	$30, %rax	#, _18907
	jbe	.L35	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovdqu8	(%r11), %ymm0	# MEM <const vector(32) unsigned char> [(const uint8_t *)plaintext_4459], vect__130.234_18898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	-368(%rbp), %rax	# %sfp, out
	vpxorq	-240(%rbp), %ymm0, %ymm0	# MEM <vector(32) unsigned char> [(uint8_t *)_18723], vect__130.234_18898, vect__134.238_18894
	vmovdqu8	%ymm0, (%rax)	# vect__134.238_18894, MEM <vector(32) unsigned char> [(uint8_t *)out_207]
	cmpq	$32, %r10	#, remaining_ptxt
	je	.L24	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	movl	$32, %esi	#, i
.L23:
	movq	%r10, %rcx	# remaining_ptxt, niters.241
	subq	%rsi, %rcx	# i, niters.241
	leaq	-1(%rcx), %rax	#, _18873
	cmpq	$14, %rax	#, _18873
	jbe	.L36	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovdqu8	(%r11,%rsi), %xmm0	# MEM <const vector(16) unsigned char> [(const uint8_t *)vectp_plaintext.246_18865], vect__18916.247_18862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	-368(%rbp), %rax	# %sfp, out
	vpxorq	-240(%rbp,%rsi), %xmm0, %xmm0	# MEM <vector(16) unsigned char> [(uint8_t *)vectp_stream.249_18861], vect__18916.247_18862, vect__18912.251_18857
	vmovdqu8	%xmm0, (%rax,%rsi)	# vect__18912.251_18857, MEM <vector(16) unsigned char> [(uint8_t *)vectp_out.253_18856]
	testb	$15, %cl	#, niters.241
	je	.L24	#,
	movq	%rcx, %rdi	# niters.241, niters_vector_mult_vf.243
	andq	$-16, %rdi	#, niters_vector_mult_vf.243
	leaq	(%rdi,%rsi), %rdx	#, tmp.244
.L25:
	subq	%rdi, %rcx	# niters_vector_mult_vf.243, niters.254
	leaq	-1(%rcx), %r8	#, _18833
	cmpq	$6, %r8	#, _18833
	jbe	.L26	#,
	addq	%rsi, %rdi	# i, _18826
	movq	-368(%rbp), %rax	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovq	(%r11,%rdi), %xmm0	# MEM <const vector(8) unsigned char> [(const uint8_t *)vectp_plaintext.259_18827], vect__18883.260_18823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovq	-240(%rbp,%rdi), %xmm1	# MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.262_18822], MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.262_18822]
	vpxor	%xmm1, %xmm0, %xmm0	# MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.262_18822], vect__18883.260_18823, vect__18879.264_18817
	vmovq	%xmm0, (%rax,%rdi)	# vect__18879.264_18817, MEM <vector(8) unsigned char> [(uint8_t *)vectp_out.266_18816]
	testb	$7, %cl	#, niters.254
	je	.L27	#,
	andq	$-8, %rcx	#, niters_vector_mult_vf.256_18829
	addq	%rcx, %rdx	# niters_vector_mult_vf.256_18829, tmp.244
.L26:
	movq	-368(%rbp), %rbx	# %sfp, out
	movzbl	(%r11,%rdx), %eax	# *_130, *_130
	xorb	-240(%rbp,%rdx), %al	# *_132, _284
	movb	%al, (%rbx,%rdx)	# _284, *_134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	1(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-239(%rbp,%rdx), %eax	# *_18912, *_18912
	xorb	1(%r11,%rdx), %al	# *_18914, _18886
	movb	%al, 1(%rbx,%rdx)	# _18886, *_18908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	2(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-238(%rbp,%rdx), %eax	# *_18877, *_18877
	xorb	2(%r11,%rdx), %al	# *_18880, _18821
	movb	%al, 2(%rbx,%rdx)	# _18821, *_18836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	3(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-237(%rbp,%rdx), %eax	# *_18807, *_18807
	xorb	3(%r11,%rdx), %al	# *_18809, _18804
	movb	%al, 3(%rbx,%rdx)	# _18804, *_18805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	4(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-236(%rbp,%rdx), %eax	# *_18797, *_18797
	xorb	4(%r11,%rdx), %al	# *_18799, _18794
	movb	%al, 4(%rbx,%rdx)	# _18794, *_18795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	5(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-235(%rbp,%rdx), %eax	# *_18787, *_18787
	xorb	5(%r11,%rdx), %al	# *_18789, _18784
	movb	%al, 5(%rbx,%rdx)	# _18784, *_18785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	6(%rdx), %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r10, %rax	# remaining_ptxt, i
	jnb	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:314:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	-234(%rbp,%rdx), %eax	# *_18843, *_18843
	xorb	6(%r11,%rdx), %al	# *_18845, _18840
	movb	%al, 6(%rbx,%rdx)	# _18840, *_18841
.L27:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	cmpq	$15, %r10	#, remaining_ptxt
	jbe	.L37	#,
.L24:
	movq	-368(%rbp), %rax	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:320:             POLY350(acc, r0, r1, r2, out + poly_offset);
	movq	-424(%rbp), %rdi	# %sfp, tmp6480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	movl	$16, %ebx	#, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:320:             POLY350(acc, r0, r1, r2, out + poly_offset);
	movq	%r10, %r14	# remaining_ptxt, remaining_ptxt
	vmovq	-528(%rbp), %xmm7	# %sfp, r1
	leaq	-16(%rax), %r15	#, _18970
.L29:
	vmovdqa	%xmm10, -176(%rbp)	# a0, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc]
	leaq	(%r15,%rbx), %r9	#,
	movq	%r12, %rsi	# r0, r0
	movq	%r13, %rdx	# r0, tmp6411
	vmovdqa	%xmm8, -160(%rbp)	# acc$16, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
	movq	-520(%rbp), %r8	# %sfp, tmp6409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	addq	$16, %rbx	#, _136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:320:             POLY350(acc, r0, r1, r2, out + poly_offset);
	vmovq	%xmm7, %rcx	# r1,
	vmovdqa	%xmm6, -144(%rbp)	# a2, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B]
	vmovdqa	%xmm12, -128(%rbp)	# acc$48, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
	vmovdqa64	%xmm26, -112(%rbp)	# acc$64, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B]
	vmovdqa64	%xmm28, -96(%rbp)	# a5, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B]
	vmovdqa64	%xmm30, -80(%rbp)	# a6, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
	pushq	-504(%rbp)	# %sfp
	pushq	-512(%rbp)	# %sfp
	call	POLY350	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	popq	%r10	#
	popq	%r11	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:320:             POLY350(acc, r0, r1, r2, out + poly_offset);
	vmovdqa	-128(%rbp), %xmm12	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], acc$48
	vmovdqa64	-112(%rbp), %xmm26	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B], acc$64
	vmovdqa64	-96(%rbp), %xmm28	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], a5
	vmovdqa64	-80(%rbp), %xmm30	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], a6
	vmovdqa	-176(%rbp), %xmm10	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], a0
	vmovdqa	-160(%rbp), %xmm8	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], acc$16
	vmovdqa	-144(%rbp), %xmm6	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	cmpq	%rbx, %r14	# _136, remaining_ptxt
	jnb	.L29	#,
	leaq	-16(%r14), %rax	#, _18961
	movq	%r14, %r10	# remaining_ptxt, remaining_ptxt
	andq	$-16, %rax	#, _18960
	addq	$16, %rax	#, _18976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:323:         if (poly_offset < remaining_ptxt) {
	cmpq	%r14, %rax	# remaining_ptxt, _18976
	jb	.L77	#,
.L30:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:329:         out += remaining_ptxt;
	addq	%r10, -368(%rbp)	# remaining_ptxt, %sfp
	jmp	.L22	#
.L73:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:242:         memcpy(pad_block, aad, remaining_aad);
	movl	%eax, %esi	# remaining_aad, tmp4720
	xorl	%eax, %eax	# tmp4719
	andl	$-8, %esi	#, tmp4720
.L11:
	movl	%eax, %edx	# tmp4719, tmp4721
	movq	-1424(%rbp), %r9	# %sfp, tmp6479
	addl	$8, %eax	#,
	movq	(%rbx,%rdx), %rdi	# MEM <char[1:(sizetype) remaining_aad_246]> [(void *)aad_571], tmp4722
	movq	%rdi, (%r9,%rdx)	# tmp4722, MEM <char[1:(sizetype) remaining_aad_246]> [(void *)_18723]
	cmpl	%esi, %eax	# tmp4720, tmp4719
	jb	.L11	#,
	leaq	(%r9,%rax), %rsi	#, tmp4717
	leaq	(%rbx,%rax), %rdx	#, aad
	jmp	.L10	#
.L76:
	movzbl	(%rdx,%rax), %edx	#, tmp4732
	movb	%dl, (%rsi,%rax)	# tmp4732,
	jmp	.L15	#
.L75:
	movzwl	(%rdx,%rax), %edi	#, tmp4729
	movw	%di, (%rsi,%rax)	# tmp4729,
	addq	$2, %rax	#, tmp4724
	andl	$1, %ecx	#, remaining_aad
	je	.L15	#,
	jmp	.L76	#
.L74:
	movl	(%rdx), %eax	#* aad, tmp4726
	movl	%eax, (%rsi)	# tmp4726,
	movl	$4, %eax	#, tmp4724
	testb	$2, %cl	#, remaining_aad
	je	.L14	#,
	jmp	.L75	#
.L34:
	movq	%rcx, %rax	# aad_len, remaining_aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:231:     unsigned __int128 acc[7] = {0};
	vpxord	%xmm30, %xmm30, %xmm30	# a6
	vpxord	%xmm28, %xmm28, %xmm28	# a5
	vpxord	%xmm26, %xmm26, %xmm26	# acc$64
	vpxor	%xmm12, %xmm12, %xmm12	# acc$48
	vpxor	%xmm6, %xmm6, %xmm6	# a2
	vpxor	%xmm8, %xmm8, %xmm8	# acc$16
	vpxor	%xmm10, %xmm10, %xmm10	# a0
	jmp	.L7	#
.L37:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:319:         while (poly_offset + 16 <= remaining_ptxt) {
	movq	-368(%rbp), %rsi	# %sfp, _19013
	movq	%r10, %rdx	# remaining_ptxt, _19011
.L28:
	movq	%r10, -400(%rbp)	# remaining_ptxt, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:324:             uint8_t pad_block[16] = {0};
	vpxor	%xmm0, %xmm0, %xmm0	# tmp6483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:325:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	leaq	-256(%rbp), %rdi	#,
	vmovdqa64	%xmm28, -496(%rbp)	# a5, %sfp
	vmovdqa64	%xmm30, -480(%rbp)	# a6, %sfp
	vmovdqa	%xmm6, -464(%rbp)	# a2, %sfp
	vmovdqa	%xmm10, -416(%rbp)	# a0, %sfp
	vmovdqa	%xmm12, -384(%rbp)	# acc$48, %sfp
	vmovdqa64	%xmm26, -352(%rbp)	# acc$64, %sfp
	vmovdqa	%xmm8, -336(%rbp)	# acc$16, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:324:             uint8_t pad_block[16] = {0};
	vmovdqa	%xmm0, -256(%rbp)	# tmp6483, pad_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:325:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	vzeroupper
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:326:             POLY350(acc, r0, r1, r2, pad_block);
	movq	-520(%rbp), %rdx	# %sfp, r1
	movq	%r12, %rsi	# r0, r0
	vmovdqa	-416(%rbp), %xmm10	# %sfp, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:325:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	movq	%rax, %r9	#, tmp6415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:326:             POLY350(acc, r0, r1, r2, pad_block);
	vmovdqa	-336(%rbp), %xmm8	# %sfp, acc$16
	vmovdqa	-464(%rbp), %xmm6	# %sfp, a2
	movq	%rdx, %r8	# r1, tmp6423
	movq	%r13, %rdx	# r0, tmp6425
	vmovdqa	-384(%rbp), %xmm12	# %sfp, acc$48
	movq	-528(%rbp), %rax	# %sfp, r1
	movq	-424(%rbp), %rdi	# %sfp,
	vmovdqa	%xmm10, -176(%rbp)	# a0, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc]
	vmovdqa64	-352(%rbp), %xmm26	# %sfp, acc$64
	vmovdqa64	-496(%rbp), %xmm28	# %sfp, a5
	vmovdqa	%xmm8, -160(%rbp)	# acc$16, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B]
	vmovdqa64	-480(%rbp), %xmm30	# %sfp, a6
	vmovdqa	%xmm12, -128(%rbp)	# acc$48, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B]
	movq	%rax, %rcx	# r1, r1
	vmovdqa	%xmm6, -144(%rbp)	# a2, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B]
	vmovdqa64	%xmm26, -112(%rbp)	# acc$64, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B]
	vmovdqa64	%xmm28, -96(%rbp)	# a5, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B]
	vmovdqa64	%xmm30, -80(%rbp)	# a6, MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B]
	pushq	-504(%rbp)	# %sfp
	pushq	-512(%rbp)	# %sfp
	call	POLY350	#
	popq	%r8	#
	popq	%r9	#
	vmovdqa	-128(%rbp), %xmm12	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 48B], acc$48
	vmovdqa64	-112(%rbp), %xmm26	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 64B], acc$64
	vmovdqa64	-96(%rbp), %xmm28	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 80B], a5
	vmovdqa64	-80(%rbp), %xmm30	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 96B], a6
	vmovdqa	-176(%rbp), %xmm10	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc], a0
	movq	-400(%rbp), %r10	# %sfp, remaining_ptxt
	vmovdqa	-160(%rbp), %xmm8	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 16B], acc$16
	vmovdqa	-144(%rbp), %xmm6	# MEM <__int128 unsigned> [(__int128 unsigned[7] *)&acc + 32B], a2
	jmp	.L30	#
.L35:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	xorl	%esi, %esi	# i
	jmp	.L23	#
.L77:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:325:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	movq	-368(%rbp), %rbx	# %sfp, out
	movq	%r14, %rdx	# remaining_ptxt, _19011
	subq	%rax, %rdx	# _18976, _19011
	leaq	(%rbx,%rax), %rsi	#, _19013
	jmp	.L28	#
.L36:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/6_Intrinsics.c:313:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	movq	%rsi, %rdx	# i, tmp.244
	xorl	%edi, %edi	# niters_vector_mult_vf.243
	jmp	.L25	#
.L72:
	movl	$1, %edi	#, _18725
	jmp	.L31	#
	.cfi_endproc
.LFE7305:
	.size	chacha20_poly350_aead_intrinsics, .-chacha20_poly350_aead_intrinsics
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	1125899906842623
	.quad	0
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC5:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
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
