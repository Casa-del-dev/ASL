	.file	"3_Aliasing.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_aliasing
	.type	chacha20_poly1305_aead_aliasing, @function
chacha20_poly1305_aead_aliasing:
.LFB30:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	andq	$-64, %rsp	#,
	subq	$384, %rsp	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:39:     memcpy(&x, p, sizeof(x));
	movl	(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D)], _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:241: void chacha20_poly1305_aead_aliasing(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%r9, 80(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	andq	$-64, %r9	#, full_blocks_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:39:     memcpy(&x, p, sizeof(x));
	movl	%eax, 144(%rsp)	# _22, %sfp
	movl	4(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 4B], _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:241: void chacha20_poly1305_aead_aliasing(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%rcx, 64(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:39:     memcpy(&x, p, sizeof(x));
	movl	%eax, 140(%rsp)	# _23, %sfp
	movl	8(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 8B], _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:241: void chacha20_poly1305_aead_aliasing(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
	movq	%r8, 72(%rsp)	# aad_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:39:     memcpy(&x, p, sizeof(x));
	movl	%eax, 136(%rsp)	# _24, %sfp
	movl	12(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 12B], _25
	movl	%eax, 132(%rsp)	# _25, %sfp
	movl	16(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 16B], x8
	movl	%eax, 116(%rsp)	# x8, %sfp
	movl	20(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 20B], x9
	movl	%eax, 108(%rsp)	# x9, %sfp
	movl	24(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 24B], x10
	movl	%eax, 156(%rsp)	# x10, %sfp
	movl	28(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_21(D) + 28B], x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	movq	%r9, 88(%rsp)	# full_blocks_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:39:     memcpy(&x, p, sizeof(x));
	movl	%eax, 152(%rsp)	# x11, %sfp
	movl	(%rdx), %eax	# MEM <unsigned int> [(char * {ref-all})nonce_30(D)], _491
	movl	%eax, 128(%rsp)	# _491, %sfp
	movl	4(%rdx), %eax	# MEM <unsigned int> [(char * {ref-all})nonce_30(D) + 4B], _503
	movl	%eax, 112(%rsp)	# _503, %sfp
	movl	8(%rdx), %eax	# MEM <unsigned int> [(char * {ref-all})nonce_30(D) + 8B], _467
	movl	%eax, 160(%rsp)	# _467, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	je	.L15	#,
	movq	%rdi, 96(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:263:     uint64_t offset = 0;
	movq	$0, 120(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:257:     uint32_t c12 = 1;
	movl	$1, 148(%rsp)	#, %sfp
	movq	%rdi, 56(%rsp)	# plaintext, %sfp
	.p2align 4
	.p2align 3
.L4:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:82:     uint32_t x7  = c7;
	movl	132(%rsp), %eax	# %sfp, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:81:     uint32_t x6  = c6;
	movl	136(%rsp), %ecx	# %sfp, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:79:     uint32_t x4  = c4;
	movl	$10, 164(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:78:     uint32_t x3  = c3;
	movl	$1797285236, %ebx	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:86:     uint32_t x11 = c11;
	movl	152(%rsp), %r12d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:84:     uint32_t x9  = c9;
	movl	108(%rsp), %esi	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:77:     uint32_t x2  = c2;
	movl	$2036477234, %r8d	#, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:76:     uint32_t x1  = c1;
	movl	$857760878, %r9d	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:82:     uint32_t x7  = c7;
	movl	%eax, 168(%rsp)	# _25, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:90:     uint32_t x15 = c15;
	movl	160(%rsp), %r15d	# %sfp, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:75:     uint32_t x0  = c0;
	movl	$1634760805, %r14d	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:89:     uint32_t x14 = c14;
	movl	112(%rsp), %eax	# %sfp, _179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:81:     uint32_t x6  = c6;
	movl	%ecx, 172(%rsp)	# _24, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:85:     uint32_t x10 = c10;
	movl	156(%rsp), %r13d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:88:     uint32_t x13 = c13;
	movl	128(%rsp), %ecx	# %sfp, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:80:     uint32_t x5  = c5;
	movl	140(%rsp), %r11d	# %sfp, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:83:     uint32_t x8  = c8;
	movl	116(%rsp), %edi	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:87:     uint32_t x12 = c12;
	movl	148(%rsp), %edx	# %sfp, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:79:     uint32_t x4  = c4;
	movl	144(%rsp), %r10d	# %sfp, _182
	.p2align 4
	.p2align 3
.L3:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%r11d, %r9d	# _146, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%r10d, %r14d	# _182, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%r9d, %ecx	# x1, x13_91
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %edx	# x0, x12_75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x13_91, _92
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%ecx, %esi	# _92, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x12_75, _76
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%edx, %edi	# _76, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%esi, %r11d	# x9, x5_95
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%edi, %r10d	# x8, x4_79
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r11d, %r11d	#, x5_95, _96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%r11d, %r9d	# _96, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r10d, %r10d	#, x4_79, _80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%r10d, %r14d	# _80, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%r9d, %ecx	# x1, x13_98
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %edx	# x0, x12_82
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_98, _99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%ecx, %esi	# _99, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x12_82, _83
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%edx, %edi	# _83, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%esi, %r11d	# x9, x5_101
	movl	%esi, 176(%rsp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	movl	172(%rsp), %esi	# %sfp, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%edi, %r10d	# x8, x4_85
	movl	%edi, 208(%rsp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r10d, %edi	#, x4_85, _86
	rorx	$25, %r11d, %r11d	#, x5_101, _102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r11d, %r14d	# _102, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%esi, %r8d	# _158, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	movl	%edi, 192(%rsp)	# _86, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r8d, %eax	# x2, x14_107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x14_107, _108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%eax, %r13d	# _108, x10
	xorl	%r13d, %esi	# x10, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %edi	#, _158, _112
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	movl	168(%rsp), %esi	# %sfp, _170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%edi, %r8d	# _112, x2
	xorl	%r8d, %eax	# x2, x14_114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	leal	(%rsi,%rbx), %r10d	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x14_114, _115
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%eax, %r13d	# _115, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	xorl	%r10d, %r15d	# x3, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r13d, %edi	# x10, x6_117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %ebx	#, _143, _124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%ebx, %r12d	# _124, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x6_117, _118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	xorl	%r12d, %esi	# x11, _170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x7_127, _128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%esi, %r10d	# _128, x3
	xorl	%r10d, %ebx	# x3, x15_130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x15_130, _131
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%ebx, %r12d	# _131, x11
	xorl	%r12d, %esi	# x11, x7_133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r14d, %ebx	# x0, x15_136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%edi, %r9d	# _118, x1
	xorl	%r9d, %edx	# x1, x12_148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x15_136, _137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%ebx, %r13d	# _137, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x7_133, _134
	rorx	$16, %edx, %edx	#, x12_148, _149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%edx, %r12d	# _149, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r13d, %r11d	# x10, x5_139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%esi, %r8d	# _134, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%r12d, %edi	# x11, x6_151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r11d, %r11d	#, x5_139, _140
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r11d, %r14d	# _140, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	xorl	%r8d, %ecx	# x2, x13_160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %edi	#, x6_151, _152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%edi, %r9d	# _152, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r14d, %ebx	# x0, x15_142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x13_160, _161
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%r9d, %edx	# x1, x12_154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %r15d	#, x15_142, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r15d, %r13d	# _143, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x12_154, _155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%edx, %r12d	# _155, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r13d, %r11d	# x10, x5_145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%r12d, %edi	# x11, x6_157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r11d, %r11d	#, x5_145, _146
	rorx	$25, %edi, %ebx	#, x6_157, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	movl	208(%rsp), %edi	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	movl	%ebx, 172(%rsp)	# _158, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%ecx, %edi	# _161, x8
	xorl	%edi, %esi	# x8, x7_163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x7_163, _164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%esi, %r8d	# _164, x2
	xorl	%r8d, %ecx	# x2, x13_166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_166, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%ecx, %edi	# x13, x8
	xorl	%edi, %esi	# x8, x7_169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %ebx	#, x7_169, _170
	movl	%ebx, 168(%rsp)	# _170, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	movl	192(%rsp), %ebx	# %sfp, _86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	movl	176(%rsp), %esi	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%r10d, %ebx	# x3, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	movl	192(%rsp), %r10d	# %sfp, _86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	xorl	%ebx, %eax	# x3, x14_172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x14_172, _173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%eax, %esi	# _173, x9
	xorl	%esi, %r10d	# x9, _86
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r10d, %r10d	#, x4_175, _176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%r10d, %ebx	# _176, x3
	xorl	%ebx, %eax	# x3, x14_178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x14_178, _179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%eax, %esi	# _179, x9
	xorl	%esi, %r10d	# x9, x4_181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:92:     for (int i = 0; i < 10; ++i) {
	subl	$1, 164(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r10d, %r10d	#, x4_181, _182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:92:     for (int i = 0; i < 10; ++i) {
	jne	.L3	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	addl	$1634760805, %r14d	#, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:121:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	addl	112(%rsp), %eax	# %sfp, _227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:114:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	addl	116(%rsp), %edi	# %sfp, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:106:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	addl	$2036477234, %r8d	#, _191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r14d, %xmm0	# _185, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:109:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	movl	144(%rsp), %r14d	# %sfp, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%eax, %xmm6	# _227, _227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:120:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	addl	128(%rsp), %ecx	# %sfp, _224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:116:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	addl	156(%rsp), %r13d	# %sfp, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:122:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	addl	160(%rsp), %r15d	# %sfp, _230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:105:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	addl	$857760878, %r9d	#, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:107:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	addl	$1797285236, %ebx	#, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:109:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	addl	%r10d, %r14d	# _182, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r15d, %xmm6, %xmm5	# _230, _227, tmp653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:115:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	addl	108(%rsp), %esi	# %sfp, _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:117:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	addl	152(%rsp), %r12d	# %sfp, _218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:109:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	vmovd	%r14d, %xmm4	# _197, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:111:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	movl	172(%rsp), %r14d	# %sfp, _158
	addl	136(%rsp), %r14d	# %sfp, _158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r13d, %xmm6	# _215, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:111:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	vmovd	%r14d, %xmm3	# _158, _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:119:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	movl	148(%rsp), %r14d	# %sfp, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:112:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	movl	168(%rsp), %r10d	# %sfp, _170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r9d, %xmm0, %xmm0	# _188, _185, tmp664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:110:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	addl	140(%rsp), %r11d	# %sfp, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:112:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	addl	132(%rsp), %r10d	# %sfp, _170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:119:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	addl	%r14d, %edx	# c12, _221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r10d, %xmm3, %xmm3	# _206, _203, tmp660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:44:     memcpy(p, &x, sizeof(x));
	movq	120(%rsp), %rax	# %sfp, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:277:         c12++;
	addl	$1, %r14d	#, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:119:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	vmovd	%edx, %xmm7	# _221, _221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:44:     memcpy(p, &x, sizeof(x));
	movq	16(%rbp), %rdx	# out, tmp1121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:277:         c12++;
	movl	%r14d, 148(%rsp)	# c12, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %ecx, %xmm7, %xmm2	# _224, _221, tmp654
	vmovd	%edi, %xmm7	# _209, _209
	movq	96(%rsp), %rcx	# %sfp, ivtmp.96
	vpunpcklqdq	%xmm5, %xmm2, %xmm2	# tmp653, tmp654, tmp652
	vpinsrd	$1, %esi, %xmm7, %xmm1	# _212, _209, tmp657
	vpinsrd	$1, %r12d, %xmm6, %xmm5	# _218, _215, tmp656
	vpunpcklqdq	%xmm5, %xmm1, %xmm1	# tmp656, tmp657, tmp655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rcx	#, ivtmp.96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vinserti32x4	$0x1, %xmm2, %ymm1, %ymm1	# tmp652, tmp655, tmp651
	vpinsrd	$1, %r11d, %xmm4, %xmm2	# _200, _197, tmp661
	vmovd	%r8d, %xmm4	# _191, _191
	vpunpcklqdq	%xmm3, %xmm2, %xmm2	# tmp660, tmp661, tmp659
	vpinsrd	$1, %ebx, %xmm4, %xmm3	# _194, _191, tmp663
	vpunpcklqdq	%xmm3, %xmm0, %xmm0	# tmp663, tmp664, tmp662
	vinserti32x4	$0x1, %xmm2, %ymm0, %ymm0	# tmp659, tmp662, tmp658
	vinserti32x8	$0x1, %ymm1, %zmm0, %zmm0	# tmp651, tmp658, _1481
	vpxord	-64(%rcx), %zmm0, %zmm0	# MEM <vector(16) unsigned int> [(char * {ref-all})_1473], _1481, vect__187.51_1484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	movq	%rcx, 96(%rsp)	# ivtmp.96, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:44:     memcpy(p, &x, sizeof(x));
	vmovdqu32	%zmm0, (%rdx,%rax)	# vect__187.51_1484, MEM <vector(16) unsigned int> [(char * {ref-all})out_41(D) + offset_736 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	addq	$64, %rax	#, offset
	movq	%rax, 120(%rsp)	# offset, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:267:     for (; offset < full_blocks_size; offset += 64) {
	cmpq	88(%rsp), %rax	# %sfp, offset
	jb	.L4	#,
	movq	56(%rsp), %rdi	# %sfp, plaintext
.L2:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:280:     if (offset < ptxt_size) {
	movq	80(%rsp), %rcx	# %sfp, ptxt_size
	cmpq	%rcx, 120(%rsp)	# ptxt_size, %sfp
	jb	.L32	#,
	vzeroupper
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:151:     uint32_t x6  = c6;
	movl	136(%rsp), %esi	# %sfp, _482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:152:     uint32_t x7  = c7;
	movl	132(%rsp), %r9d	# %sfp, _494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:149:     uint32_t x4  = c4;
	movl	$10, 176(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:148:     uint32_t x3  = c3;
	movl	$1797285236, %r11d	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:145:     uint32_t x0  = c0;
	movl	116(%rsp), %r13d	# %sfp, x8
	movl	112(%rsp), %ebx	# %sfp, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:147:     uint32_t x2  = c2;
	movl	$2036477234, %edi	#, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:157:     uint32_t x12 = c12;
	xorl	%eax, %eax	# _479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:150:     uint32_t x5  = c5;
	movl	140(%rsp), %r10d	# %sfp, _470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:145:     uint32_t x0  = c0;
	movl	108(%rsp), %r12d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:146:     uint32_t x1  = c1;
	movl	$857760878, %r8d	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:145:     uint32_t x0  = c0;
	movl	$1634760805, %r14d	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:149:     uint32_t x4  = c4;
	movl	144(%rsp), %edx	# %sfp, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:145:     uint32_t x0  = c0;
	movl	128(%rsp), %ecx	# %sfp, _491
	.p2align 4
	.p2align 3
.L7:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	addl	%edx, %r14d	# _506, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	addl	%r10d, %r8d	# _470, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	addl	%esi, %edi	# _482, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	addl	%r9d, %r11d	# _494, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %eax	# x0, x12_399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	xorl	%r8d, %ecx	# x1, x13_415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	xorl	%edi, %ebx	# x2, x14_431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_399, _400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	addl	%eax, %r13d	# _400, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x13_415, _416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	addl	%ecx, %r12d	# _416, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	xorl	%r13d, %edx	# x8, x4_403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	xorl	%r12d, %r10d	# x9, x5_419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x14_431, _432
	rorx	$20, %edx, %edx	#, x4_403, _404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	addl	%edx, %r14d	# _404, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r10d, %r10d	#, x5_419, _420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	addl	%r10d, %r8d	# _420, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %eax	# x0, x12_406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	xorl	%r8d, %ecx	# x1, x13_422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_406, _407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	leal	0(%r13,%rax), %r15d	#, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	movl	156(%rsp), %r13d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_422, _423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	addl	%ecx, %r12d	# _423, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:163:         QR(x0, x4, x8,  x12);
	xorl	%r15d, %edx	# x8, x4_409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:164:         QR(x1, x5, x9,  x13);
	xorl	%r12d, %r10d	# x9, x5_425
	movl	%r12d, 208(%rsp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	leal	0(%r13,%rbx), %r12d	#, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	movl	160(%rsp), %r13d	# %sfp, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x4_409, _410
	movl	%edx, 192(%rsp)	# _410, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	xorl	%r12d, %esi	# x10, x6_435
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r10d, %r10d	#, x5_425, _426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	movl	152(%rsp), %edx	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	xorl	%r11d, %r13d	# x3, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x6_435, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	addl	%esi, %edi	# _436, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r13d	#, x15_447, _448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	xorl	%edi, %ebx	# x2, x14_438
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	addl	%r10d, %r14d	# _426, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	addl	%r13d, %edx	# _448, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x14_438, _439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	addl	%ebx, %r12d	# _439, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	xorl	%edx, %r9d	# x11, x7_451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:165:         QR(x2, x6, x10, x14);
	xorl	%r12d, %esi	# x10, x6_441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r9d, %r9d	#, x7_451, _452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	addl	%r9d, %r11d	# _452, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x6_441, _442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	xorl	%r11d, %r13d	# x3, x15_454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_454, _455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	addl	%r13d, %edx	# _455, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	xorl	%r14d, %r13d	# x0, x15_460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:166:         QR(x3, x7, x11, x15);
	xorl	%edx, %r9d	# x11, x7_457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r13d, %r13d	#, x15_460, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	addl	%r13d, %r12d	# _461, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	addl	%esi, %r8d	# _442, x1
	xorl	%r8d, %eax	# x1, x12_472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	xorl	%r12d, %r10d	# x10, x5_463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r9d, %r9d	#, x7_457, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	addl	%r9d, %edi	# _458, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_472, _473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	addl	%eax, %edx	# _473, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r10d, %r10d	#, x5_463, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	addl	%r10d, %r14d	# _464, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	xorl	%edx, %esi	# x11, x6_475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	xorl	%r14d, %r13d	# x0, x15_466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	xorl	%edi, %ecx	# x2, x13_484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x6_475, _476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	addl	%esi, %r8d	# _476, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %r13d, %r13d	#, x15_466, _467
	rorx	$16, %ecx, %ecx	#, x13_484, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	xorl	%r8d, %eax	# x1, x12_478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	movl	%r13d, 160(%rsp)	# _467, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	addl	%r12d, %r13d	# x10, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	movl	208(%rsp), %r12d	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:168:         QR(x0, x5, x10, x15);
	xorl	%r13d, %r10d	# x10, x5_469
	movl	%r13d, 156(%rsp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_478, _479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	leal	(%rdx,%rax), %r13d	#, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	movl	192(%rsp), %edx	# %sfp, _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:169:         QR(x1, x6, x11, x12);
	xorl	%r13d, %esi	# x11, x6_481
	movl	%r13d, 152(%rsp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	leal	(%r15,%rcx), %r13d	#, x8
	xorl	%r13d, %r9d	# x8, x7_487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r10d, %r10d	#, x5_469, _470
	rorx	$25, %esi, %esi	#, x6_481, _482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	addl	%edx, %r11d	# _410, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r9d, %r9d	#, x7_487, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	addl	%r9d, %edi	# _488, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	xorl	%r11d, %ebx	# x3, x14_496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	xorl	%edi, %ecx	# x2, x13_490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x14_496, _497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	addl	%ebx, %r12d	# _497, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_490, _491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	addl	%ecx, %r13d	# _491, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	xorl	%r12d, %edx	# x9, _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:170:         QR(x2, x7, x8,  x13);
	xorl	%r13d, %r9d	# x8, x7_493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edx, %edx	#, x4_499, _500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	addl	%edx, %r11d	# _500, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r9d, %r9d	#, x7_493, _494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	xorl	%r11d, %ebx	# x3, x14_502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x14_502, _503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:171:         QR(x3, x4, x9,  x14);
	addl	%ebx, %r12d	# _503, x9
	xorl	%r12d, %edx	# x9, x4_505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:162:     for (int i = 0; i < 10; ++i) {
	subl	$1, 176(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edx, %edx	#, x4_505, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:162:     for (int i = 0; i < 10; ++i) {
	jne	.L7	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:174:     store32_le(out +  0, x0  + c0);
	leal	1634760805(%r14), %eax	#, tmp778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:328:     const unsigned __int128 pr0 = r & mask65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:332:     unsigned __int128 acc1 = 0;
	xorl	%ecx, %ecx	# acc1
	xorl	%ebx, %ebx	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:174:     store32_le(out +  0, x0  + c0);
	movl	%eax, 320(%rsp)	# tmp778, MEM <unsigned int> [(char * {ref-all})_542]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:176:     store32_le(out +  8, x2  + c2);
	addl	$2036477234, %edi	#, tmp780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:177:     store32_le(out + 12, x3  + c3);
	leal	1797285236(%r11), %eax	#, tmp781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:175:     store32_le(out +  4, x1  + c1);
	addl	$857760878, %r8d	#, tmp779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:177:     store32_le(out + 12, x3  + c3);
	movl	%eax, 332(%rsp)	# tmp781, MEM <unsigned int> [(char * {ref-all})_542 + 12B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:331:     unsigned __int128 acc0 = 0;
	xorl	%r11d, %r11d	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:179:     store32_le(out + 16, x4  + c4);
	movl	144(%rsp), %eax	# %sfp, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:328:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %r14	#, tmp786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:175:     store32_le(out +  4, x1  + c1);
	movl	%r8d, 324(%rsp)	# tmp779, MEM <unsigned int> [(char * {ref-all})_542 + 4B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:320:     memcpy(&r, poly1305_key, 16);
	movq	320(%rsp), %r12	# MEM <uint128_t> [(char * {ref-all})_542], _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:179:     store32_le(out + 16, x4  + c4);
	addl	%edx, %eax	# _506, _22
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:176:     store32_le(out +  8, x2  + c2);
	movl	%edi, 328(%rsp)	# tmp780, MEM <unsigned int> [(char * {ref-all})_542 + 8B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:320:     memcpy(&r, poly1305_key, 16);
	movq	328(%rsp), %r13	# MEM <uint128_t> [(char * {ref-all})_542], _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:179:     store32_le(out + 16, x4  + c4);
	movl	%eax, 336(%rsp)	# tmp782, MEM <unsigned int> [(char * {ref-all})_542 + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:180:     store32_le(out + 20, x5  + c5);
	movl	140(%rsp), %eax	# %sfp, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:328:     const unsigned __int128 pr0 = r & mask65;
	andq	%r12, %r14	# _46, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	movq	%r13, %r12	# _5, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:328:     const unsigned __int128 pr0 = r & mask65;
	andq	%r13, %r15	# _46, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	xorl	%r13d, %r13d	# _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:180:     store32_le(out + 20, x5  + c5);
	addl	%r10d, %eax	# _470, _23
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	shrq	%r12	# _5
	andq	%rdx, %r13	#, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:331:     unsigned __int128 acc0 = 0;
	xorl	%r10d, %r10d	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:180:     store32_le(out + 20, x5  + c5);
	movl	%eax, 340(%rsp)	# tmp783, MEM <unsigned int> [(char * {ref-all})_542 + 20B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:181:     store32_le(out + 24, x6  + c6);
	movl	136(%rsp), %eax	# %sfp, _24
	addl	%esi, %eax	# _482, _24
	movl	%eax, 344(%rsp)	# tmp784, MEM <unsigned int> [(char * {ref-all})_542 + 24B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:182:     store32_le(out + 28, x7  + c7);
	movl	132(%rsp), %eax	# %sfp, _25
	addl	%r9d, %eax	# _494, _25
	movl	%eax, 348(%rsp)	# tmp785, MEM <unsigned int> [(char * {ref-all})_542 + 28B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	movabsq	$576460743847706622, %rax	#, tmp788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:323:     memcpy(&s, poly1305_key + 16, 16);
	vmovdqa	336(%rsp), %xmm2	# MEM <uint128_t> [(char * {ref-all})_542 + 16B], _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:329:     const unsigned __int128 pr1 = r >> 65;
	andq	%rax, %r12	# tmp788, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:337:     if (aad_len > 0) {
	cmpq	$0, 72(%rsp)	#, %sfp
	jne	.L33	#,
.L8:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:342:     if (ptxt_size > 0) {
	cmpq	$0, 80(%rsp)	#, %sfp
	jne	.L34	#,
.L11:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:238:     memcpy(p, &x, sizeof(x));
	movq	80(%rsp), %rdx	# %sfp, len_block
	movq	72(%rsp), %rax	# %sfp, len_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rsi	#, tmp944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	%rax, %r8	# len_block, _660
	movq	%rdx, %r9	# len_block, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	%rdx, %rax	# _663, _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	andl	$1, %r9d	#, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	addq	%r10, %r8	# acc0, _660
	adcq	%r11, %r9	# acc0, _660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	vmovq	%r8, %xmm4	# _660, _661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	# _663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rsi, %rax	# tmp944, _664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	vpinsrq	$1, %r9, %xmm4, %xmm4	#, _660, _661, _661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r9	# pr1, tmp947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	adcq	%rdi, %rdx	#, _664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rcx, %rax	# acc1, _665
	adcq	%rbx, %rdx	# acc1, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vpextrq	$1, %xmm4, %rbx	# _661, _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%rax, %r10	# _665, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%rbx, %rcx	# _667, _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%rdx, %r11	# _665, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	xorl	%ebx, %ebx	# _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r12, %rdx	# pr1, tmp1306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	shrq	%rcx	# _667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	addq	%rcx, %r10	# _667, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	vmovq	%xmm4, %rcx	# _661, _670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	adcq	%rbx, %r11	# _667, _665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, 208(%rsp)	# _668, %sfp
	imulq	%r10, %r9	# _668, tmp947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	vpextrq	$1, %xmm4, %rbx	# _661, _670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %rdi	# _668, tmp948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	andl	$1, %ebx	#, _670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, 216(%rsp)	# _668, %sfp
	imulq	%r12, %rdi	# pr1, tmp948
	addq	%rdi, %r9	# tmp948, tmp949
	mulx	208(%rsp), %rsi, %rdi	# %sfp, _1908, _1908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rcx, %rdx	# _670, tmp1310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %r9	# _1908, tmp951
	movq	%rsi, %r10	# _1908, tmp953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rbx, %rdi	# _670, tmp956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r9, %r11	# _1908,
	salq	$2, %r10	#, tmp953
	shldq	$2, %rsi, %r11	#, tmp953,
	addq	%rsi, %r10	# _1908, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%xmm4, %rsi	# _661, tmp955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r9, %r11	# _1908, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %rsi	# pr0, tmp955
	imulq	%r14, %rdi	# pr0, tmp956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %r9	# _674, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	208(%rsp), %r11	# %sfp, _668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	leaq	(%rsi,%rdi), %r8	#, tmp957
	mulx	%r14, %rsi, %rdi	# pr0, _671, _671
	addq	%rdi, %r8	# _671, tmp959
	movq	%r8, %rdi	# tmp959, _671
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %r8	# _674, _674
	addq	%rsi, %r8	# _671, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rsi	# pr1, tmp960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdi, %r9	# _671, _674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rcx, %rsi	# _670, tmp960
	movq	%rbx, %rdi	# _670, tmp961
	mulx	%r12, %rcx, %rbx	# pr1, _676, _676
	imulq	%r12, %rdi	# pr1, tmp961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	216(%rsp), %r12	# %sfp, _668
	movq	%r12, %rdx	# _668, tmp966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp961, tmp962
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r14, %rdx	# pr0, tmp966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rbx, %rsi	# _676, tmp964
	movq	%rsi, %rbx	# tmp964, _676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rsi	# pr0, tmp965
	imulq	%r11, %rsi	# _668, tmp965
	addq	%rdx, %rsi	# tmp966, tmp967
	movq	%r11, %rdx	# _668, tmp1366
	mulx	%r14, %rax, %rdx	# pr0, _677, _677
	addq	%rdx, %rsi	# _677, tmp969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rax, %rcx	# _677, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%r9, %rax	# _679, _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rbx	# _677, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	shrq	%rax	# _679
	xorl	%edx, %edx	# _679
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	addq	%rax, %rcx	# _679, p1
	adcq	%rdx, %rbx	# _679, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:207:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rbx, %rsi	# p1, _682
	shrq	%rsi	# _682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rsi, %rdi	# _682, _683, _683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rsi	# p0, p0
	adcq	%r9, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	xorl	%edx, %edx	# _686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	andl	$1, %ebx	#, p1_685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	movq	%rdi, %rax	# _686, _686
	shrq	%rax	# _686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# _686, _687
	adcq	%rdx, %rbx	# _686, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:358:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	movq	%rcx, %rdx	# _7, _7
	xorl	%eax, %eax	# _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	andl	$1, %edi	#, _688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:358:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	addq	%rcx, %rdx	# _7, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:361:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrdq	$63, %rbx, %rcx	#, _10, _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:358:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rsi, %rax	# _688, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:361:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrq	$63, %rbx	#, _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:361:     if ((acc1 >> 63) == 3 && t < h_lo) {
	xorq	$3, %rcx	#, tmp1009
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:358:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rdi, %rdx	# _688, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:361:     if ((acc1 >> 63) == 3 && t < h_lo) {
	orq	%rbx, %rcx	# _10, tmp1009
	jne	.L14	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:359:     unsigned __int128 t = h_lo + 5;
	movq	%rax, %rcx	# h_lo, t_58
	movq	%rdx, %rbx	# h_lo, t_58
	addq	$5, %rcx	#, t_58
	adcq	$0, %rbx	#, t_58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:361:     if ((acc1 >> 63) == 3 && t < h_lo) {
	cmpq	%rax, %rcx	# h_lo, t_58
	movq	%rbx, %rdi	# t_58, tmp1010
	sbbq	%rdx, %rdi	# h_lo, tmp1010
	cmovc	%rcx, %rax	# h_lo,, t_58, h_lo
	cmovc	%rbx, %rdx	# h_lo,, t_58, h_lo
.L14:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:365:     h_lo += s;
	vmovq	%xmm2, %rcx	# _47, _47
	addq	%rcx, %rax	# _47, tmp980
	vpextrq	$1, %xmm2, %rbx	# _47, _47
	movq	16(%rbp), %rcx	# out, tmp1325
	adcq	%rbx, %rdx	# _47,
	movq	80(%rsp), %rbx	# %sfp, ptxt_size
	movq	%rax, (%rcx,%rbx)	# tmp980, MEM <uint128_t> [(char * {ref-all})_12]
	movq	%rdx, 8(%rcx,%rbx)	#, MEM <uint128_t> [(char * {ref-all})_12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:369: }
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
.L34:
	.cfi_restore_state
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	cmpq	$15, 80(%rsp)	#, %sfp
	jbe	.L18	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vmovdqa	.LC0(%rip), %xmm4	#, tmp868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	movl	$16, %r8d	#, ivtmp.66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movl	$5, %r9d	#, tmp897
	.p2align 4
	.p2align 3
.L13:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:221:         memcpy(&n, data + i, 16);
	movq	16(%rbp), %rax	# out, tmp1250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vmovq	%xmm4, %rsi	# tmp868, tmp868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:221:         memcpy(&n, data + i, 16);
	movq	-8(%rax,%r8), %rdx	# MEM <uint128_t> [(char * {ref-all})out_41(D) + -16B + ivtmp.66_1480 * 1], _594
	movq	-16(%rax,%r8), %rax	# MEM <uint128_t> [(char * {ref-all})out_41(D) + -16B + ivtmp.66_1480 * 1], _594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	%rdx, %rdi	# _594, _600
	andl	$1, %edi	#, _600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	addq	%rax, %r10	# _600, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	%rdx, %rax	# _603, _603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	adcq	%rdi, %r11	# _600, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _603
	xorl	%edx, %edx	# _603
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vpextrq	$1, %xmm4, %rdi	# tmp868,
	addq	%rsi, %rax	# tmp868, _1917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r10, 208(%rsp)	# _610, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %rdx	#, _1917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%r11, %rdi	# acc0, _607
	movq	%rdi, %rsi	# _607, _607
	xorl	%edi, %edi	# _607
	shrq	%rsi	# _607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	addq	%rsi, %rax	# _607, _1918
	adcq	%rdi, %rdx	# _607, _1918
	addq	%rax, %rcx	# _1918, _608
	adcq	%rdx, %rbx	# _1918, _608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r11, %rdx	# acc0, _610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r11	# pr1, tmp871
	movq	%rbx, %rsi	# _608, tmp872
	imulq	%rcx, %r11	# _608, tmp871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	andl	$1, %edx	#, _610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r12, %rsi	# pr1, tmp872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%rdx, 216(%rsp)	# _610, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r12, %rdx	# pr1, tmp1258
	addq	%rsi, %r11	# tmp872, tmp873
	mulx	%rcx, %rsi, %rdi	# _608, _1906, _1906
	addq	%rdi, %r11	# _1906, tmp875
	movq	%rsi, %rax	# _1906, tmp877
	movq	%r11, %rdx	# _1906,
	salq	$2, %rax	#, tmp877
	shldq	$2, %rsi, %rdx	#, tmp877,
	addq	%rsi, %rax	# _1906, tmp877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	216(%rsp), %rsi	# %sfp, tmp880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r11, %rdx	# _1906,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %r10	# pr0, tmp879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%rax, %xmm0	# tmp877, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	208(%rsp), %rax	# %sfp, _610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r14, %rsi	# pr0, tmp880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#,, _614, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	208(%rsp), %rdx	# %sfp, tmp1262
	leaq	(%r10,%rsi), %r11	#, tmp881
	mulx	%r14, %rsi, %rdi	# pr0, _611, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%xmm0, %r10	# _614, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	216(%rsp), %rdx	# %sfp, tmp885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %r11	# _611, tmp883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r10	# _611, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rsi	# pr1, tmp884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %rdi	# tmp883, _611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpextrq	$1, %xmm0, %r11	# _614, _614
	adcq	%rdi, %r11	# _611, _614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rax, %rsi	# _610, tmp884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rbx, %rdi	# _608, tmp890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r12, %rdx	# pr1, tmp885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r14, %rdi	# pr0, tmp890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdx, %rsi	# tmp885, tmp886
	movq	208(%rsp), %rdx	# %sfp, tmp1384
	mulx	%r12, %rax, %rdx	# pr1, _616, _616
	addq	%rdx, %rsi	# _616, tmp888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r14, %rdx	# pr0, tmp1267
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rax, 208(%rsp)	# _616, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	208(%rsp), %rax	# %sfp, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rsi, 216(%rsp)	# tmp888, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rsi	# pr0, tmp889
	imulq	%rcx, %rsi	# _608, tmp889
	mulx	%rcx, %rcx, %rbx	# _608, _617, _617
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	216(%rsp), %rdx	# %sfp, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp890, tmp891
	addq	%rbx, %rsi	# _617, tmp893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rcx, %rax	# _617, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%r11, %rcx	# _619, _619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _617, _616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	shrq	%rcx	# _619
	xorl	%ebx, %ebx	# _619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	addq	%rcx, %rax	# _619, p1
	adcq	%rbx, %rdx	# _619, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:207:     p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rdx, %rcx	# p1, _622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _622
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rcx, %rdx	# _622, _622
	mulx	%r9, %rcx, %rbx	# tmp897, _623, _623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	%rdi, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	addq	%rcx, %r10	# _623, p0
	adcq	%rbx, %r11	# _623, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _626
	movq	%r11, %rcx	# _626, _626
	shrq	%rcx	# _626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_625, acc1
	adcq	%rdx, %rbx	# p1_625, acc1
	movq	%r8, %rdx	# ivtmp.66, ivtmp.66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	andl	$1, %r11d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	addq	$16, %r8	#, ivtmp.66
	cmpq	%r8, 80(%rsp)	# ivtmp.66, %sfp
	jnb	.L13	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:226:     if (i < len) {
	movq	80(%rsp), %rax	# %sfp, ptxt_size
	cmpq	%rax, %rdx	# ptxt_size, ivtmp.66
	jnb	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	movq	%rax, %rdi	# ptxt_size, _1928
	subq	%rdx, %rdi	# ivtmp.66, _1928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	addq	16(%rbp), %rdx	# out, ivtmp.66
	movq	%rdx, %rsi	# ivtmp.66, _1930
.L12:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	vpxor	%xmm0, %xmm0, %xmm0	# tmp1002
	movq	%rdi, %rdx	# _1928,
	leaq	240(%rsp), %rdi	#,
	movq	%rcx, 176(%rsp)	# acc1, %sfp
	movq	%rbx, 184(%rsp)	# acc1, %sfp
	movq	%r10, 208(%rsp)	# acc0, %sfp
	movq	%r11, 216(%rsp)	# acc0, %sfp
	vmovdqa	%xmm2, 192(%rsp)	# _47, %sfp
	vmovdqa	%xmm0, 240(%rsp)	# tmp1002, MEM[(uint8_t[16] *)&block]
	call	memcpy@PLT	#
	movq	248(%rsp), %rdi	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r8	# pr1, tmp912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	movq	240(%rsp), %rsi	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	208(%rsp), %r10	# %sfp, acc0
	movq	216(%rsp), %r11	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rax	#, tmp909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	%rdi, %rdx	# block, _630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	176(%rsp), %rcx	# %sfp, acc1
	movq	184(%rsp), %rbx	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	vmovdqa	192(%rsp), %xmm2	# %sfp, _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	andl	$1, %edx	#, _630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	addq	%rsi, %r10	# _630, _631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	%rdi, %rsi	# _633, _633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	adcq	%rdx, %r11	# _630, _631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	shrq	%rsi	# _633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	# _633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rax, %rsi	# tmp909, _634
	adcq	%rdx, %rdi	#, _634
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rcx, %rsi	# acc1, _635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%r11, %rcx	# _637, _637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	adcq	%rbx, %rdi	# acc1, _635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	shrq	%rcx	# _637
	xorl	%ebx, %ebx	# _637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	addq	%rsi, %rcx	# _635, _638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rsi	# pr0, tmp930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %rbx	# _635, _638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%rcx, %r8	# _638, tmp912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r11, %rdi	# _631, _640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rbx, %rdx	# _638, tmp913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	andl	$1, %edi	#, _640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r12, %rdx	# pr1, tmp913
	addq	%rdx, %r8	# tmp913, tmp914
	movq	%r12, %rdx	# pr1, tmp1282
	mulx	%rcx, %rax, %rdx	# _638, _1907, _1907
	addq	%rdx, %r8	# _1907, tmp916
	movq	%r8, %rdx	# tmp916, _1907
	movq	%rax, %r8	# _1907, tmp918
	movq	%rdx, %r9	# _1907,
	salq	$2, %r8	#, tmp918
	shldq	$2, %rax, %r9	#, tmp918,
	addq	%rax, %r8	# _1907, tmp918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %rax	# _631, tmp920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdx, %r9	# _1907,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %rax	# pr0, tmp920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%r8, %xmm0	# tmp918, _644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rdi, %rdx	# _640, tmp921
	imulq	%r14, %rdx	# pr0, tmp921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#,, _644, _644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpextrq	$1, %xmm0, %r9	# _644, _644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	leaq	(%rax,%rdx), %r8	#, tmp922
	movq	%r10, %rdx	# _640, tmp1287
	mulx	%r14, %rax, %rdx	# pr0, _641, _641
	addq	%rdx, %r8	# _641, tmp924
	movq	%r8, %rdx	# tmp924, _641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%xmm0, %r8	# _644, _644
	addq	%rax, %r8	# _641, _644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rax	# pr1, tmp925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdx, %r9	# _641, _644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rax	# _640, tmp925
	movq	%rdi, %rdx	# _640, tmp926
	imulq	%r12, %rdx	# pr1, tmp926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rcx, %rsi	# _638, tmp930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	leaq	(%rax,%rdx), %rdi	#, tmp927
	movq	%r10, %rdx	# _640, tmp1291
	mulx	%r12, %r10, %r11	# pr1, _646, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r14, %rdx	# pr0, tmp1294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%r11, %rdi	# _646, tmp929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r10, %rax	# _646, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rdi, %r11	# tmp929, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rbx, %rdi	# _638, tmp931
	mulx	%rcx, %rcx, %rbx	# _638, _647, _647
	imulq	%r14, %rdi	# pr0, tmp931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r11, %rdx	# _646, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp931, tmp932
	addq	%rbx, %rsi	# _647, tmp934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rcx, %rax	# _647, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%r9, %rcx	# _649, _649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _647, _646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	shrq	%rcx	# _649
	xorl	%ebx, %ebx	# _649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	addq	%rcx, %rax	# _649, p1
	adcq	%rbx, %rdx	# _649, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:207:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rax, 208(%rsp)	# p1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	208(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rdx, 216(%rsp)	# p1, %sfp
	movq	216(%rsp), %rcx	# %sfp, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _652, _653, _653
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	216(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rcx	# p0, _653
	adcq	%r9, %rbx	# p0, _653
	movq	%rcx, %r10	# _653, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rcx	# _656, _656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rbx, %r11	# _653, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _656
	shrq	%rcx	# _656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_655, acc1
	adcq	%rdx, %rbx	# p1_655, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	andl	$1, %r11d	#, acc0
	jmp	.L11	#
.L33:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	cmpq	$15, 72(%rsp)	#, %sfp
	jbe	.L17	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vmovdqa	.LC0(%rip), %xmm4	#, tmp792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	movl	$16, %r8d	#, ivtmp.73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movl	$5, %r9d	#, tmp821
	.p2align 4
	.p2align 3
.L10:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:221:         memcpy(&n, data + i, 16);
	movq	64(%rsp), %rax	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vmovq	%xmm4, %rsi	# tmp792, tmp792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:221:         memcpy(&n, data + i, 16);
	movq	-8(%rax,%r8), %rdx	# MEM <uint128_t> [(char * {ref-all})aad_53(D) + -16B + ivtmp.73_1478 * 1], _527
	movq	-16(%rax,%r8), %rax	# MEM <uint128_t> [(char * {ref-all})aad_53(D) + -16B + ivtmp.73_1478 * 1], _527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	%rdx, %rdi	# _527, _533
	andl	$1, %edi	#, _533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	addq	%rax, %r10	# _533, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	%rdx, %rax	# _536, _536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	adcq	%rdi, %r11	# _533, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	shrq	%rax	# _536
	xorl	%edx, %edx	# _536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	vpextrq	$1, %xmm4, %rdi	# tmp792,
	addq	%rsi, %rax	# tmp792, _1913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r10, 208(%rsp)	# _543, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %rdx	#, _1913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%r11, %rdi	# acc0, _540
	movq	%rdi, %rsi	# _540, _540
	xorl	%edi, %edi	# _540
	shrq	%rsi	# _540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	addq	%rsi, %rax	# _540, _1914
	adcq	%rdi, %rdx	# _540, _1914
	addq	%rax, %rcx	# _1914, _541
	adcq	%rdx, %rbx	# _1914, _541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r11, %rdx	# acc0, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r11	# pr1, tmp795
	movq	%rbx, %rsi	# _541, tmp796
	imulq	%rcx, %r11	# _541, tmp795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	andl	$1, %edx	#, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r12, %rsi	# pr1, tmp796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%rdx, 216(%rsp)	# _543, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r12, %rdx	# pr1, tmp1206
	addq	%rsi, %r11	# tmp796, tmp797
	mulx	%rcx, %rsi, %rdi	# _541, _1904, _1904
	addq	%rdi, %r11	# _1904, tmp799
	movq	%rsi, %rax	# _1904, tmp801
	movq	%r11, %rdx	# _1904,
	salq	$2, %rax	#, tmp801
	shldq	$2, %rsi, %rdx	#, tmp801,
	addq	%rsi, %rax	# _1904, tmp801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	216(%rsp), %rsi	# %sfp, tmp804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%r11, %rdx	# _1904,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %r10	# pr0, tmp803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%rax, %xmm0	# tmp801, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	208(%rsp), %rax	# %sfp, _543
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r14, %rsi	# pr0, tmp804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#,, _547, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	208(%rsp), %rdx	# %sfp, tmp1210
	leaq	(%r10,%rsi), %r11	#, tmp805
	mulx	%r14, %rsi, %rdi	# pr0, _544, _544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%xmm0, %r10	# _547, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	216(%rsp), %rdx	# %sfp, tmp809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rdi, %r11	# _544, tmp807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	addq	%rsi, %r10	# _544, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rsi	# pr1, tmp808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r11, %rdi	# tmp807, _544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpextrq	$1, %xmm0, %r11	# _547, _547
	adcq	%rdi, %r11	# _544, _547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rax, %rsi	# _543, tmp808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rbx, %rdi	# _541, tmp814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r12, %rdx	# pr1, tmp809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r14, %rdi	# pr0, tmp814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdx, %rsi	# tmp809, tmp810
	movq	208(%rsp), %rdx	# %sfp, tmp1404
	mulx	%r12, %rax, %rdx	# pr1, _549, _549
	addq	%rdx, %rsi	# _549, tmp812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r14, %rdx	# pr0, tmp1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rax, 208(%rsp)	# _549, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	208(%rsp), %rax	# %sfp, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rsi, 216(%rsp)	# tmp812, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rsi	# pr0, tmp813
	imulq	%rcx, %rsi	# _541, tmp813
	mulx	%rcx, %rcx, %rbx	# _541, _550, _550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	216(%rsp), %rdx	# %sfp, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp814, tmp815
	addq	%rbx, %rsi	# _550, tmp817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rcx, %rax	# _550, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%r11, %rcx	# _552, _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _550, _549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	shrq	%rcx	# _552
	xorl	%ebx, %ebx	# _552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	addq	%rcx, %rax	# _552, p1
	adcq	%rbx, %rdx	# _552, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:207:     p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rdx, %rcx	# p1, _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _555
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rcx, %rdx	# _555, _555
	mulx	%r9, %rcx, %rbx	# tmp821, _556, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	%rdi, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	addq	%rcx, %r10	# _556, p0
	adcq	%rbx, %r11	# _556, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _559
	movq	%r11, %rcx	# _559, _559
	shrq	%rcx	# _559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_558, acc1
	adcq	%rdx, %rbx	# p1_558, acc1
	movq	%r8, %rdx	# ivtmp.73, ivtmp.73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	andl	$1, %r11d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	addq	$16, %r8	#, ivtmp.73
	cmpq	%r8, 72(%rsp)	# ivtmp.73, %sfp
	jnb	.L10	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:226:     if (i < len) {
	movq	72(%rsp), %rax	# %sfp, aad_len
	cmpq	%rax, %rdx	# aad_len, ivtmp.73
	jnb	.L8	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	addq	%rdx, 64(%rsp)	# ivtmp.73, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	movq	%rax, %rsi	# aad_len, _1877
	subq	%rdx, %rsi	# ivtmp.73, _1877
.L9:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	movq	%rsi, %rdx	# _1877,
	movq	64(%rsp), %rsi	# %sfp,
	vpxor	%xmm0, %xmm0, %xmm0	# tmp1001
	leaq	224(%rsp), %rdi	#, tmp824
	movq	%rcx, 176(%rsp)	# acc1, %sfp
	movq	%rbx, 184(%rsp)	# acc1, %sfp
	movq	%r10, 208(%rsp)	# acc0, %sfp
	movq	%r11, 216(%rsp)	# acc0, %sfp
	vmovdqa	%xmm2, 192(%rsp)	# _47, %sfp
	vmovdqa	%xmm0, 224(%rsp)	# tmp1001, MEM[(uint8_t[16] *)&block]
	call	memcpy@PLT	#
	movq	232(%rsp), %rdi	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r13, %r8	# pr1, tmp836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:230:         memcpy(block, data + i, len - i);
	movq	224(%rsp), %rsi	# MEM[(uint8_t[16] *)&block], block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	208(%rsp), %r10	# %sfp, acc0
	movq	216(%rsp), %r11	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rax	#, tmp833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	movq	%rdi, %rdx	# block, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	176(%rsp), %rcx	# %sfp, acc1
	movq	184(%rsp), %rbx	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	vmovdqa	192(%rsp), %xmm2	# %sfp, _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	andl	$1, %edx	#, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	addq	%rsi, %r10	# _563, _564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	movq	%rdi, %rsi	# _566, _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:197:     *acc0 += n & mask65;
	adcq	%rdx, %r11	# _563, _564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	shrq	%rsi	# _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	xorl	%edi, %edi	# _566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rax, %rsi	# tmp833, _567
	adcq	%rdx, %rdi	#, _567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	addq	%rcx, %rsi	# acc1, _568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	movq	%r11, %rcx	# _570, _570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:198:     *acc1 += (n >> 65) + pow63;
	adcq	%rbx, %rdi	# acc1, _568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	shrq	%rcx	# _570
	xorl	%ebx, %ebx	# _570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	addq	%rsi, %rcx	# _568, _571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r15, %rsi	# pr0, tmp854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:200:     *acc1 += *acc0 >> 65;
	adcq	%rdi, %rbx	# _568, _571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%rcx, %r8	# _571, tmp836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	movq	%r11, %rdi	# _564, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rbx, %rdx	# _571, tmp837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:201:     *acc0 &= mask65;
	andl	$1, %edi	#, _573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r12, %rdx	# pr1, tmp837
	addq	%rdx, %r8	# tmp837, tmp838
	movq	%r12, %rdx	# pr1, tmp1230
	mulx	%rcx, %rax, %rdx	# _571, _1905, _1905
	addq	%rdx, %r8	# _1905, tmp840
	movq	%r8, %rdx	# tmp840, _1905
	movq	%rax, %r8	# _1905, tmp842
	movq	%rdx, %r9	# _1905,
	salq	$2, %r8	#, tmp842
	shldq	$2, %rax, %r9	#, tmp842,
	addq	%rax, %r8	# _1905, tmp842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%r10, %rax	# _564, tmp844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdx, %r9	# _1905,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	imulq	%r15, %rax	# pr0, tmp844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%r8, %xmm0	# tmp842, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	movq	%rdi, %rdx	# _573, tmp845
	imulq	%r14, %rdx	# pr0, tmp845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#,, _577, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vpextrq	$1, %xmm0, %r9	# _577, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	leaq	(%rax,%rdx), %r8	#, tmp846
	movq	%r10, %rdx	# _573, tmp1235
	mulx	%r14, %rax, %rdx	# pr0, _574, _574
	addq	%rdx, %r8	# _574, tmp848
	movq	%r8, %rdx	# tmp848, _574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	vmovq	%xmm0, %r8	# _577, _577
	addq	%rax, %r8	# _574, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r13, %rax	# pr1, tmp849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:203:     unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
	adcq	%rdx, %r9	# _574, _577
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%r10, %rax	# _573, tmp849
	movq	%rdi, %rdx	# _573, tmp850
	imulq	%r12, %rdx	# pr1, tmp850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	imulq	%rcx, %rsi	# _571, tmp854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	leaq	(%rax,%rdx), %rdi	#, tmp851
	movq	%r10, %rdx	# _573, tmp1239
	mulx	%r12, %r10, %r11	# pr1, _579, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r14, %rdx	# pr0, tmp1242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%r11, %rdi	# _579, tmp853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r10, %rax	# _579, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rdi, %r11	# tmp853, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%rbx, %rdi	# _571, tmp855
	mulx	%rcx, %rcx, %rbx	# _571, _580, _580
	imulq	%r14, %rdi	# pr0, tmp855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	movq	%r11, %rdx	# _579, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rdi, %rsi	# tmp855, tmp856
	addq	%rbx, %rsi	# _580, tmp858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	addq	%rcx, %rax	# _580, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	movq	%r9, %rcx	# _582, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:204:     unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;
	adcq	%rsi, %rdx	# _580, _579
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	shrq	%rcx	# _582
	xorl	%ebx, %ebx	# _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:206:     p1 += p0 >> 65;
	addq	%rcx, %rax	# _582, p1
	adcq	%rbx, %rdx	# _582, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:207:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rax, 208(%rsp)	# p1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	208(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rdx, 216(%rsp)	# p1, %sfp
	movq	216(%rsp), %rcx	# %sfp, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _585, _586, _586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	movq	216(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	addq	%r8, %rcx	# p0, _586
	adcq	%r9, %rbx	# p0, _586
	movq	%rcx, %r10	# _586, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:210:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rcx	# _589, _589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:209:     p0 += (p1 >> 65) * 5;
	movq	%rbx, %r11	# _586, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _589
	shrq	%rcx	# _589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:212:     *acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_588, acc1
	adcq	%rdx, %rbx	# p1_588, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:213:     *acc0 = p0 & mask65;
	andl	$1, %r11d	#, acc0
	jmp	.L8	#
.L32:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:284:         const uint64_t rem = ptxt_size - offset;
	movq	%rcx, %rdx	# ptxt_size, rem
	movq	120(%rsp), %rcx	# %sfp, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	vpxor	%xmm0, %xmm0, %xmm0	# tmp667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:75:     uint32_t x0  = c0;
	movl	$1634760805, %r14d	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	vmovdqa32	%zmm0, 256(%rsp)	# tmp667, MEM[(uint8_t[64] *)&block]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:284:         const uint64_t rem = ptxt_size - offset;
	subq	%rcx, %rdx	# offset, rem
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	leaq	(%rdi,%rcx), %rsi	#, _3
	leaq	256(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:284:         const uint64_t rem = ptxt_size - offset;
	movq	%rdx, 96(%rsp)	# rem, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	vzeroupper
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:89:     uint32_t x14 = c14;
	movl	112(%rsp), %edx	# %sfp, _341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:84:     uint32_t x9  = c9;
	movl	108(%rsp), %esi	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:86:     uint32_t x11 = c11;
	movl	152(%rsp), %eax	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:90:     uint32_t x15 = c15;
	movl	160(%rsp), %r15d	# %sfp, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	movl	$10, 164(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:78:     uint32_t x3  = c3;
	movl	$1797285236, %r10d	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:286:         memcpy(block, plaintext + offset, rem);
	vmovdqa32	256(%rsp), %zmm5	# MEM[(uint8_t[64] *)&block], vect_block_255.58
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:85:     uint32_t x10 = c10;
	movl	156(%rsp), %r13d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:77:     uint32_t x2  = c2;
	movl	$2036477234, %r8d	#, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:76:     uint32_t x1  = c1;
	movl	$857760878, %r9d	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:86:     uint32_t x11 = c11;
	movl	%eax, 176(%rsp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:82:     uint32_t x7  = c7;
	movl	132(%rsp), %eax	# %sfp, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:81:     uint32_t x6  = c6;
	movl	136(%rsp), %r12d	# %sfp, _320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:88:     uint32_t x13 = c13;
	movl	128(%rsp), %ecx	# %sfp, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:82:     uint32_t x7  = c7;
	movl	%eax, 172(%rsp)	# _25, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:80:     uint32_t x5  = c5;
	movl	140(%rsp), %r11d	# %sfp, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:83:     uint32_t x8  = c8;
	movl	116(%rsp), %edi	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:87:     uint32_t x12 = c12;
	movl	148(%rsp), %eax	# %sfp, _317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:79:     uint32_t x4  = c4;
	movl	144(%rsp), %ebx	# %sfp, _344
	.p2align 4
	.p2align 3
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%r11d, %r9d	# x5, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%ebx, %r14d	# _344, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%r12d, %r8d	# _320, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%r9d, %ecx	# x1, x13_253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %eax	# x0, x12_237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r8d, %edx	# x2, x14_269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x13_253, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%ecx, %esi	# _254, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_237, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%eax, %edi	# _238, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%esi, %r11d	# x9, x5_257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%edi, %ebx	# x8, x4_241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_269, _270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%edx, %r13d	# _270, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r11d, %r11d	#, x5_257, _258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%r11d, %r9d	# _258, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ebx, %ebx	#, x4_241, _242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%ebx, %r14d	# _242, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%r9d, %ecx	# x1, x13_260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%r14d, %eax	# x0, x12_244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r13d, %r12d	# x10, x6_273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_260, _261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	addl	%ecx, %esi	# _261, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_244, _245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	addl	%eax, %edi	# _245, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:94:         QR(x1, x5, x9,  x13);
	xorl	%esi, %r11d	# x9, x5_263
	movl	%esi, 192(%rsp)	# x9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	xorl	%edi, %ebx	# x8, x4_247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	movl	172(%rsp), %esi	# %sfp, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:93:         QR(x0, x4, x8,  x12);
	movl	%edi, 208(%rsp)	# x8, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %r12d, %edi	#, x6_273, _274
	rorx	$25, %ebx, %ebx	#, x4_247, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	movl	176(%rsp), %r12d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%esi, %r10d	# _332, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	movl	%ebx, 168(%rsp)	# _248, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%edi, %r8d	# _274, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r11d, %r11d	#, x5_263, _264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	xorl	%r10d, %r15d	# x3, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r8d, %edx	# x2, x14_276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %r15d, %ebx	#, _305, _286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%ebx, %r12d	# _286, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_276, _277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	addl	%edx, %r13d	# _277, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	xorl	%r12d, %esi	# x11, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:95:         QR(x2, x6, x10, x14);
	xorl	%r13d, %edi	# x10, x6_279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x7_289, _290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%esi, %r10d	# _290, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %edi, %edi	#, x6_279, _280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	xorl	%r10d, %ebx	# x3, x15_292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %ebx	#, x15_292, _293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:96:         QR(x3, x7, x11, x15);
	addl	%ebx, %r12d	# _293, x11
	xorl	%r12d, %esi	# x11, x7_295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r11d, %r14d	# _264, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%edi, %r9d	# _280, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r14d, %ebx	# x0, x15_298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%r9d, %eax	# x1, x12_310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %esi	#, x7_295, _296
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%esi, %r8d	# _296, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ebx, %ebx	#, x15_298, _299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%ebx, %r13d	# _299, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %eax, %eax	#, x12_310, _311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	xorl	%r8d, %ecx	# x2, x13_322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r13d, %r11d	# x10, x5_301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %ecx, %ecx	#, x13_322, _323
	rorx	$20, %r11d, %r11d	#, x5_301, _302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r11d, %r14d	# _302, x0
	xorl	%r14d, %ebx	# x0, x15_304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ebx, %r15d	#, x15_304, _305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	leal	(%r12,%rax), %ebx	#, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	addl	%r15d, %r13d	# _305, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%ebx, %edi	# x11, x6_313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:98:         QR(x0, x5, x10, x15);
	xorl	%r13d, %r11d	# x10, x5_307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %edi, %r12d	#, x6_313, _314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	movl	208(%rsp), %edi	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%r12d, %r9d	# _314, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r11d, %r11d	#, x5_307, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%r9d, %eax	# x1, x12_316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%ecx, %edi	# _323, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %eax, %eax	#, x12_316, _317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	addl	%eax, %ebx	# _317, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	xorl	%edi, %esi	# x8, x7_325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:99:         QR(x1, x6, x11, x12);
	xorl	%ebx, %r12d	# x11, x6_319
	movl	%ebx, 176(%rsp)	# x11, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %esi, %esi	#, x7_325, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%esi, %r8d	# _326, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %r12d, %r12d	#, x6_319, _320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	xorl	%r8d, %ecx	# x2, x13_328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %ecx, %ecx	#, x13_328, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:100:         QR(x2, x7, x8,  x13);
	addl	%ecx, %edi	# x13, x8
	xorl	%edi, %esi	# x8, x7_331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %esi, %ebx	#, x7_331, _332
	movl	%ebx, 172(%rsp)	# _332, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	movl	168(%rsp), %ebx	# %sfp, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	movl	192(%rsp), %esi	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%ebx, %r10d	# _248, x3
	xorl	%r10d, %edx	# x3, x14_334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$16, %edx, %edx	#, x14_334, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%edx, %esi	# _335, x9
	xorl	%esi, %ebx	# x9, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$20, %ebx, %ebx	#, x4_337, _338
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%ebx, %r10d	# _338, x3
	xorl	%r10d, %edx	# x3, x14_340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$24, %edx, %edx	#, x14_340, _341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:101:         QR(x3, x4, x9,  x14);
	addl	%edx, %esi	# _341, x9
	xorl	%esi, %ebx	# x9, x4_343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:92:     for (int i = 0; i < 10; ++i) {
	subl	$1, 164(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:34:     return (x << n) | (x >> (32 - n));
	rorx	$25, %ebx, %ebx	#, x4_343, _344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:92:     for (int i = 0; i < 10; ++i) {
	jne	.L6	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	addl	$1634760805, %r14d	#, _347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:119:     store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
	addl	148(%rsp), %eax	# %sfp, _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:121:     store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
	addl	112(%rsp), %edx	# %sfp, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:106:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	addl	$2036477234, %r8d	#, _353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%r14d, %xmm0	# _347, _347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:114:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	movl	116(%rsp), %r14d	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:120:     store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
	addl	128(%rsp), %ecx	# %sfp, _386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%edx, %xmm6	# _389, _389
	vmovd	%eax, %xmm7	# _383, _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:122:     store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
	addl	160(%rsp), %r15d	# %sfp, _392
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:116:     store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
	addl	156(%rsp), %r13d	# %sfp, _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:105:     store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
	addl	$857760878, %r9d	#, _350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:114:     store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
	addl	%edi, %r14d	# x8, _371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:115:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	movl	108(%rsp), %edi	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %ecx, %xmm7, %xmm1	# _386, _383, tmp727
	vpinsrd	$1, %r15d, %xmm6, %xmm2	# _392, _389, tmp726
	vpunpcklqdq	%xmm2, %xmm1, %xmm2	# tmp726, tmp727, tmp725
	vmovd	%r13d, %xmm6	# _377, _377
	vmovd	%r14d, %xmm7	# _371, _371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:109:     store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
	addl	144(%rsp), %ebx	# %sfp, _359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:115:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	addl	%esi, %edi	# x9, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:117:     store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));
	movl	176(%rsp), %esi	# %sfp, x11
	addl	152(%rsp), %esi	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:106:     store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
	vmovd	%r8d, %xmm3	# _353, _353
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:115:     store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
	movl	%edi, 208(%rsp)	# _374, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %esi, %xmm6, %xmm4	# _380, _377, tmp729
	vpinsrd	$1, 208(%rsp), %xmm7, %xmm1	# %sfp, _371, tmp730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:107:     store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));
	leal	1797285236(%r10), %r8d	#, _356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:111:     store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
	addl	136(%rsp), %r12d	# %sfp, _365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:110:     store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
	addl	140(%rsp), %r11d	# %sfp, _362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vmovd	%ebx, %xmm7	# _359, _359
	vmovd	%r12d, %xmm6	# _365, _365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:112:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	movl	172(%rsp), %r10d	# %sfp, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm4, %xmm1, %xmm1	# tmp729, tmp730, tmp728
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:112:     store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));
	addl	132(%rsp), %r10d	# %sfp, _332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r10d, %xmm6, %xmm4	# _368, _365, tmp733
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:297:         memcpy(out + offset, stream, rem);
	movq	96(%rsp), %rdx	# %sfp,
	movq	120(%rsp), %rdi	# %sfp, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vinserti32x4	$0x1, %xmm2, %ymm1, %ymm1	# tmp725, tmp728, tmp724
	vpinsrd	$1, %r8d, %xmm3, %xmm3	# _356, _353, tmp736
	vpinsrd	$1, %r11d, %xmm7, %xmm2	# _362, _359, tmp734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:297:         memcpy(out + offset, stream, rem);
	addq	16(%rbp), %rdi	# out, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpinsrd	$1, %r9d, %xmm0, %xmm0	# _350, _347, tmp737
	vpunpcklqdq	%xmm4, %xmm2, %xmm2	# tmp733, tmp734, tmp732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:297:         memcpy(out + offset, stream, rem);
	leaq	320(%rsp), %rsi	#, tmp740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:104:     store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
	vpunpcklqdq	%xmm3, %xmm0, %xmm0	# tmp736, tmp737, tmp735
	vinserti32x4	$0x1, %xmm2, %ymm0, %ymm0	# tmp732, tmp735, tmp731
	vinserti32x8	$0x1, %ymm1, %zmm0, %zmm0	# tmp724, tmp731, _1489
	vpxord	%zmm5, %zmm0, %zmm0	# vect_block_255.58, _1489, vect__349.59_1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:44:     memcpy(p, &x, sizeof(x));
	vmovdqa32	%zmm0, 320(%rsp)	# vect__349.59_1490, MEM <vector(16) unsigned int> [(char * {ref-all})_542]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:297:         memcpy(out + offset, stream, rem);
	vzeroupper
	call	memcpy@PLT	#
	jmp	.L5	#
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:263:     uint64_t offset = 0;
	movq	$0, 120(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:257:     uint32_t c12 = 1;
	movl	$1, 148(%rsp)	#, %sfp
	jmp	.L2	#
.L17:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/3_Aliasing.c:219:     for (; i + 16 <= len; i += 16) {
	movq	72(%rsp), %rsi	# %sfp, _1877
	jmp	.L9	#
.L18:
	movq	16(%rbp), %rsi	# out, _1930
	movq	80(%rsp), %rdi	# %sfp, _1928
	jmp	.L12	#
	.cfi_endproc
.LFE30:
	.size	chacha20_poly1305_aead_aliasing, .-chacha20_poly1305_aead_aliasing
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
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
