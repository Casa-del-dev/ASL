	.file	"7_ILP.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly350_aead_ilp
	.type	chacha20_poly350_aead_ilp, @function
chacha20_poly350_aead_ilp:
.LFB7307:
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
	subq	$1216, %rsp	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	8(%rsi), %ebx	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 8B], _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	24(%rsi), %r14d	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 24B], _205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	(%rsi), %eax	# MEM <unsigned int> [(char * {ref-all})key_192(D)], _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	4(%rsi), %r15d	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 4B], _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:265: ) {
	movq	%rdi, 600(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	16(%rsi), %r12d	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 16B], _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	20(%rsi), %edi	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 20B], _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:265: ) {
	movq	%rcx, 544(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	12(%rsi), %ecx	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 12B], _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:265: ) {
	movq	%r8, 488(%rsp)	# aad_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:276:     uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
	movl	$857760878, %r8d	#, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:265: ) {
	movq	%r9, 496(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:279:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	xorl	%r9d, %r9d	# x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	%ebx, 588(%rsp)	# _197, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	%ecx, 584(%rsp)	# _199, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	%edi, 576(%rsp)	# _203, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	%eax, 596(%rsp)	# _193, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:269:     memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
	movl	%r15d, 592(%rsp)	# _195, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	%r12d, 580(%rsp)	# _201, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	%r14d, 524(%rsp)	# _205, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	(%rdx), %r11d	# MEM <unsigned int> [(char * {ref-all})nonce_208(D)], _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	4(%rdx), %r10d	# MEM <unsigned int> [(char * {ref-all})nonce_208(D) + 4B], _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	28(%rsi), %esi	# MEM <unsigned int> [(char * {ref-all})key_192(D) + 28B], _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	$10, 1008(%rsp)	#, %sfp
	movl	8(%rdx), %edx	# MEM <unsigned int> [(char * {ref-all})nonce_208(D) + 8B], _211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	%r11d, 516(%rsp)	# _209, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	%r10d, 512(%rsp)	# _210, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:270:     memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
	movl	%esi, 520(%rsp)	# _207, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:278:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	movl	%esi, 1040(%rsp)	# _207, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:276:     uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
	movl	%ebx, %esi	# x6, x6
	movl	$1634760805, %ebx	#, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:274:     memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);
	movl	%edx, 508(%rsp)	# _211, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:279:     uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
	movl	%edx, 1072(%rsp)	# _211, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:278:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	movl	%edi, %edx	# _203, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:276:     uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
	movl	$1797285236, %edi	#, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:278:     uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
	movl	%r14d, 1056(%rsp)	# _205, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:276:     uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
	movl	%esi, %r14d	# x6, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:277:     uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
	movl	%ecx, 1104(%rsp)	# _199, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:276:     uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
	movl	$2036477234, %ecx	#, x2
.L2:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%eax, %ebx	# x4, _401
	addl	%r15d, %r8d	# x5, _417
	addl	%r14d, %ecx	# x6, _433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %r9d	# _401, _403
	xorl	%r8d, %r11d	# _417, _419
	xorl	%ecx, %r10d	# _433, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r9d, %r9d	#, _403, _404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%r9d, %r12d	# _404, _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %eax	# _406, _407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _407, _408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %ebx	# _408, _409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %r9d	# _409, _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r9d, %r9d	#, _410, _411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r9d, %r12d	# _411, _412
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# _412, _413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _413, _414
	movl	%eax, 1024(%rsp)	# _414, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r11d, %eax	#, _419, _420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	leal	(%rax,%rdx), %esi	#, _422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%esi, %r15d	# _422, _423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r15d, %edx	#, _423, _424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	leal	(%r8,%rdx), %r13d	#, _425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1056(%rsp), %r15d	# %sfp, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %eax	# _425, _426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %eax	#, _426, _427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%eax, %esi	# _427, _428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%esi, %edx	# _428, _429
	movl	%esi, 1088(%rsp)	# _428, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r10d, %esi	#, x14, _436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r15d	# _436, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %r14d	# _438, _439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _429, _430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %ebx	# _430, _463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r14d, %r8d	#, _439, _440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	leal	(%rcx,%r8), %r11d	#, _441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1104(%rsp), %r14d	# %sfp, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r11d, %esi	# _441, _442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _442, _443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r15d	# _443, _444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	(%rdi,%r14), %r10d	#, _449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1040(%rsp), %r14d	# %sfp, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %r8d	# _444, _445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1104(%rsp), %edi	# %sfp, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r8d, %ecx	#, _445, _446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1072(%rsp), %r8d	# %sfp, x15
	xorl	%r10d, %r8d	# _449, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r8d, %r8d	#, _451, _452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%r8d, %r14d	# _452, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r14d, %edi	# _454, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edi, %edi	#, _455, _456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edi, %r10d	# _456, _457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r10d, %r8d	# _457, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r8d, %r8d	#, _458, _459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r8d, %r14d	# _459, _460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %r8d	# _463, _464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r8d, %r8d	#, _464, _465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%r8d, %r15d	# _465, _466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r14d, %edi	# _460, _461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r15d, %edx	# _466, _467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edi, %edi	#, _461, _462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _467, _468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %ebx	# _468, x0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %r8d	# x0, _470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r8d, %r8d	#, _470, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r8d, %r15d	# x15, x10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%r8d, 1072(%rsp)	# x15, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	0(%r13,%rcx), %r8d	#, _475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r8d, %r9d	# _475, _476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r15d, %edx	# x10, _473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%r15d, 1056(%rsp)	# x10, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %r15d	#, _473, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r9d, %edx	#, _476, _477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edx, %r14d	# _477, _478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r14d, %ecx	# _478, _479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %ecx, %ecx	#, _479, _480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%ecx, %r8d	# _480, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r8d, %edx	# x1, _482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edx, %r9d	#, _482, x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	leal	(%r14,%r9), %edx	#, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%edx, %ecx	# _484, _485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%edx, 1040(%rsp)	# _484, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %ecx, %r14d	#, _485, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	(%r11,%rdi), %ecx	#, _487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ecx, %eax	# _487, _488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _488, _489
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r12d	# _489, _490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %edi	# _490, _491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edi, %edx	#, _491, _492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %ecx	# _492, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ecx, %eax	# x2, _494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %r11d	#, _494, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1024(%rsp), %eax	# %sfp, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r11d, %r12d	# x13, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %edx	# x8, _497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edi	#, _497, x7
	movl	%edi, 1104(%rsp)	# x7, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	leal	(%rax,%r10), %edi	#, _499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%edi, %esi	# _499, _500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %esi, %edx	#, _500, _501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1088(%rsp), %esi	# %sfp, _428
	addl	%edx, %esi	# _501, _502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%esi, %eax	# _502, _414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _503, _504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %edi	# _504, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%edi, %edx	# x3, _506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edx, %r10d	#, _506, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	leal	(%rsi,%r10), %edx	#, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%edx, %eax	# x9, _509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	subl	$1, 1008(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _509, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	jne	.L2	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	leal	1797285236(%rdi), %edx	#, _10
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	addl	$2036477234, %ecx	#, _14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	movl	%r14d, %esi	# x6, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:286:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413244, %r11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	salq	$32, %rdx	#, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	movl	%ebx, %r14d	# x0, x0
	movl	%esi, %ebx	# x6, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	movl	1104(%rsp), %edi	# %sfp, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:284:     uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
	orq	%rdx, %rcx	# _11, hi_229
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:283:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	leal	857760878(%r8), %edx	#, _3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:283:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	leal	1634760805(%r14), %esi	#, _7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:286:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	movabsq	$1152921487695413247, %r10	#, tmp3688
	andq	%rcx, %r11	# r, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:283:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	salq	$32, %rdx	#, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:285:     unsigned __int128 r = ((unsigned __int128)hi << 64) | lo;
	movq	%rcx, %r13	# hi_229, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	movl	584(%rsp), %ecx	# %sfp, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movabsq	$1125899906842623, %r14	#, tmp3706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:283:     uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
	orq	%rsi, %rdx	# _7, lo_228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:286:     r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
	andq	%rdx, %r10	# r, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:285:     unsigned __int128 r = ((unsigned __int128)hi << 64) | lo;
	movq	%rdx, %r12	# lo_228, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	leal	(%rcx,%rdi), %edx	#, _27
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	movl	588(%rsp), %ecx	# %sfp, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	salq	$32, %rdx	#, _28
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	leal	(%rcx,%rbx), %esi	#, _31
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	movl	592(%rsp), %ebx	# %sfp, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:289:     hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
	orq	%rdx, %rsi	# _28, hi_233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	leal	(%rbx,%r15), %edx	#, _20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	movl	596(%rsp), %ebx	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:290:     const unsigned __int128 s = ((unsigned __int128)hi << 64) | lo;
	movq	%rsi, 24(%rsp)	# hi_233, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	salq	$32, %rdx	#, _21
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	addl	%ebx, %eax	# _193, _24
	movl	%eax, %eax	# _24, _24
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:288:     lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
	orq	%rax, %rdx	# _24, lo_232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:292:     const unsigned __int128 r0 = r & MASK50;
	movabsq	$1125882995408895, %rax	#, tmp3704
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:290:     const unsigned __int128 s = ((unsigned __int128)hi << 64) | lo;
	movq	%rdx, 16(%rsp)	# lo_232, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:292:     const unsigned __int128 r0 = r & MASK50;
	xorl	%edx, %edx	#
	andq	%rax, %r12	# tmp3704, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%r10, %rax	# r, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:292:     const unsigned __int128 r0 = r & MASK50;
	andq	%rdx, %r13	#, r
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%r11, %rdx	# r, _35
	shrdq	$50, %r11, %rax	#, _35, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:292:     const unsigned __int128 r0 = r & MASK50;
	movq	%r12, 832(%rsp)	# r0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	shrq	$50, %rdx	#, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rax, %rsi	# _35, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:292:     const unsigned __int128 r0 = r & MASK50;
	movq	%r13, 840(%rsp)	# r0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	movq	%rdx, %rdi	# _35, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:294:     const unsigned __int128 r2 = (r >> 100);
	movq	%r11, %rdx	# r, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	andq	%r14, %rsi	# tmp3706, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:294:     const unsigned __int128 r2 = (r >> 100);
	shrq	$36, %rdx	#, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:293:     const unsigned __int128 r1 = (r >> 50) & MASK50;
	andq	%r15, %rdi	#, _35
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:294:     const unsigned __int128 r2 = (r >> 100);
	movq	%rdx, %r9	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%r12, %rdx	# r0, tmp5833
	mulx	%r12, %r10, %r11	# r0, _5452, _5452
	movq	%r9, 856(%rsp)	# r2, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%r11, %rdx	# _5452, _5715
	movq	%r10, %rax	# _5452, _5715
	andq	%r15, %rdx	#, _5715
	andq	%r14, %rax	# tmp3706, _5715
	movq	%rdx, 648(%rsp)	# _5715, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rsi, %rdx	# r1, tmp5835
	mulx	%r12, %rcx, %rbx	# r0, _7654, _7654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rax, 640(%rsp)	# _5715, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r10, %rax	# _5452, c_5722
	movq	%r11, %rdx	# _5452, c_5722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rcx, %rcx	# _5406, _5406
	adcq	%rbx, %rbx	# _5406, _5406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r11, %rax	#, c_5722, c_5722
	shrq	$50, %rdx	#, c_5722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rcx	# c_5722, _5698
	adcq	%rdx, %rbx	# c_5722, _5698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%r9, %rdx	# r2, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rcx, %r10	# _5698, _5691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r12, %rax, %rdx	# r0, _5433, _5433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rbx, %r11	# _5698, _5691
	andq	%r14, %r10	# tmp3706, _5691
	andq	%r15, %r11	#, _5691
	movq	%r10, 736(%rsp)	# _5691, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rsi, %r10	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%r11, 744(%rsp)	# _5691, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rdi, %r11	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rax	# _8270, _8270
	adcq	%rdx, %rdx	# _8270, _8270
	movq	%rdx, %r9	# _8270, _8270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rsi, %rdx	# r1, tmp5841
	mulx	%rsi, %rsi, %rdi	# r1, _5399, _5399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%r9, %rdx	# _8270, _8270
	addq	%rsi, %rax	# _5399, _8270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%r10, %rsi	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	adcq	%rdi, %rdx	# _5399, _8270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rbx, %rcx	#, c_5696, c_5696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%r11, %rdi	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rsi, 816(%rsp)	# r1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrq	$50, %rbx	#, c_5696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rcx, %rax	# c_5696, _8271
	adcq	%rbx, %rdx	# c_5696, _8271
	movq	%rax, %r8	# _8271, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rax	# tmp3706, _5663
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%rdx, %r9	# _8271, _5675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdx	#, _5663
	movq	%rax, 752(%rsp)	# _5663, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r8, %rax	# _5675, c_5670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rdx, 760(%rsp)	# _5663, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r10, %rcx, %rbx	# r1, _7648, _7648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r9, %rdx	# _5675, c_5670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rcx, %rcx	# _5355, _5355
	adcq	%rbx, %rbx	# _5355, _5355
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r9, %rax	#, c_5670, c_5670
	shrq	$50, %rdx	#, c_5670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rcx, %rax	# _5355, c_5670
	adcq	%rbx, %rdx	# _5355, c_5670
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rax, %rcx	# _5649, _5639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%rdx, %r10	# c_5670, _5649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rdx, %rbx	# _5649, _5639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rcx	# tmp3706, _5639
	andq	%r15, %rbx	#, _5639
	movq	%rcx, 768(%rsp)	# _5639, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r10, %rax	#, c_5647, c_5647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rbx, 776(%rsp)	# _5639, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%rdx, %rcx, %rbx	#, _5348, _5348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r10, %rdx	# _5649, c_5647
	shrq	$50, %rdx	#, c_5647
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rcx	# c_5647, _5348
	movq	%rcx, 784(%rsp)	# _5348, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	640(%rsp), %rcx	# %sfp, _5715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	adcq	%rdx, %rbx	# c_5647, _5348
	movq	%rbx, 792(%rsp)	# _5348, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rcx, %rdx	# _5715, tmp5852
	movq	%rcx, %r8	# _5715, _5715
	mulx	%r12, %r9, %r10	# r0, _6181, _6181
	movq	856(%rsp), %rdx	# %sfp, r2
	vmovq	%r9, %xmm8	# _6181, _6181
	movl	$113, %r9d	#, tmp8783
	mulx	%r9, %rax, %rdx	# tmp8783, _8269, _8269
	vpinsrq	$1, %r10, %xmm8, %xmm8	#, _6181, _6181, _6181
	movq	%rdx, 536(%rsp)	# _8269, %sfp
	movq	736(%rsp), %rdx	# %sfp, tmp5855
	movq	%rax, 528(%rsp)	# _8269, %sfp
	mulx	%r12, %rax, %rdx	# r0, _6127, _6127
	vmovq	%rax, %xmm3	# _6127, _6127
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _6127, _6127, _6127
	movq	%rcx, %rdx	# _5715, tmp5856
	mulx	%rsi, %rcx, %rbx	# r1, _6176, _6176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	vmovq	%xmm3, %rax	# _6127, _6127
	vpextrq	$1, %xmm3, %rdx	# _6127, _6127
	addq	%rax, %rcx	# _6127, _6126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm8, %rax	# _6181, c_6344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %rbx	# _6127, _6126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _6181, c_6344
	shrdq	$50, %rdx, %rax	#, c_6344, c_6344
	shrq	$50, %rdx	#, c_6344
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rcx	# c_6344, _6126
	adcq	%rdx, %rbx	# c_6344, _6126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	736(%rsp), %rdx	# %sfp, tmp5859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vmovq	%rcx, %xmm4	# _6126, _6331
	vpinsrq	$1, %rbx, %xmm4, %xmm4	#, _6126, _6331, _6331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%rsi, %r10, %r11	# r1, _6122, _6122
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r8, %rcx, %rbx	# _5715, _6170, _6170
	movq	752(%rsp), %rdx	# %sfp, tmp5861
	mulx	%r12, %rax, %rdx	# r0, _6073, _6073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%r10, %rcx	# _6122, _6121
	adcq	%r11, %rbx	# _6122, _6121
	addq	%rax, %rcx	# _6073, _6072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm4, %rax	# _6331, c_6329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %rbx	# _6073, _6072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm4, %rdx	# _6331, c_6329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%rcx, %r10	# _6072, _6072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rdx, %rax	#, c_6329, c_6329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%rbx, %r11	# _6072, _6072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrq	$50, %rdx	#, c_6329
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %r10	# c_6329, _6072
	adcq	%rdx, %r11	# c_6329, _6072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	752(%rsp), %rdx	# %sfp, tmp5864
	movq	%rdi, 824(%rsp)	# r1, %sfp
	mulx	816(%rsp), %rsi, %rdi	# %sfp, _6068, _6068
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	736(%rsp), %rcx, %rbx	# %sfp, _6116, _6116
	movq	768(%rsp), %rdx	# %sfp, tmp5866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rcx, %rsi	# _6116, _6067
	adcq	%rbx, %rdi	# _6116, _6067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r12, %rcx, %rbx	# r0, _6019, _6019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r10, %rdx	# _6316, c_6314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rcx, %rsi	# _6019, _6018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r11, %rcx	# _6316, c_6314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rbx, %rdi	# _6019, _6018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r11, %rdx	#, c_6314, c_6314
	shrq	$50, %rcx	#, c_6314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rdx, %rsi	# c_6314, _6301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	768(%rsp), %rdx	# %sfp, tmp5868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	adcq	%rcx, %rdi	# c_6314, _6301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	816(%rsp), %rcx, %rbx	# %sfp, _6014, _6014
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	752(%rsp), %rax, %rdx	# %sfp, _6062, _6062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %rcx	# _6062, _6013
	adcq	%rdx, %rbx	# _6062, _6013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	784(%rsp), %rdx	# %sfp, tmp5870
	mulx	%r12, %rax, %rdx	# r0, _5965, _5965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %rcx	# _5965, _5964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%rsi, %rax	# _6301, c_6299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %rbx	# _5965, _5964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rdi, %rax	#, c_6299, c_6299
	movq	%rdi, %rdx	# _6301, c_6299
	shrq	$50, %rdx	#, c_6299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rcx	# c_6299, _6286
	adcq	%rdx, %rbx	# c_6299, _6286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	784(%rsp), %rdx	# %sfp, tmp5873
	mulx	816(%rsp), %r8, %r9	# %sfp, _5960, _5960
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	768(%rsp), %rax, %rdx	# %sfp, _6008, _6008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %r8	# _6008, _5960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%rcx, %rax	# _6286, c_6284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %r9	# _6008, _5960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rbx, %rax	#, c_6284, c_6284
	movq	%rbx, %rdx	# _6286, c_6284
	shrq	$50, %rdx	#, c_6284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %r8	# c_6284, _5959
	adcq	%rdx, %r9	# c_6284, _5959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vmovq	%r8, %xmm0	# _5959, _6271
	vpinsrq	$1, %r9, %xmm0, %xmm0	#, _5959, _6271, _6271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	784(%rsp), %r8, %r9	# %sfp, _5954, _5954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm0, %rax	# _6271, c_6269
	vpextrq	$1, %xmm0, %rdx	# _6271, c_6269
	shrdq	$50, %rdx, %rax	#, c_6269, c_6269
	shrq	$50, %rdx	#, c_6269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%r8, %rax	# _5954, c_6269
	adcq	%r9, %rdx	# _5954, c_6269
	vmovq	%rax, %xmm5	# c_6269, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	movl	$113, %r9d	#, tmp8779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rdx, %rax	#, c_588, c_588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, c_6269, _587, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	movq	%rax, %rdx	# c_588, tmp5884
	mulx	%r9, %r8, %r9	# tmp8779, _595, _595
	vmovq	%r8, %xmm6	# _595, _595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm8, %r8	# _6181, _6181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	vpinsrq	$1, %r9, %xmm6, %xmm6	#, _595, _595, _595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %r8	# tmp3706, _6181
	vpextrq	$1, %xmm8, %r9	# _6181, _6181
	andq	%r15, %r9	#, _6181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	movq	%r8, %rax	# _6181, _6340
	vmovq	%xmm6, %r8	# _595, _595
	addq	%rax, %r8	# _6340, _595
	movq	%r9, %rdx	# _6181, _6340
	vpextrq	$1, %xmm6, %r9	# _595, _595
	adcq	%rdx, %r9	# _6340, _595
	vmovq	%r8, %xmm6	# _595, _596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm4, %r8	# _6331, _6331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	vpinsrq	$1, %r9, %xmm6, %xmm6	#, _595, _596, _596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %r8	# tmp3706, _6331
	vpextrq	$1, %xmm4, %r9	# _6331, _6331
	andq	%r15, %r9	#, _6331
	vmovq	%r8, %xmm4	# _6331, _6325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	vmovq	%xmm6, %r8	# _596, _6415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpinsrq	$1, %r9, %xmm4, %xmm4	#, _6331, _6325, _6325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	vpextrq	$1, %xmm6, %r9	# _596, _6415
	shrdq	$50, %r9, %r8	#, _6415, _6415
	shrq	$50, %r9	#, _6415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%r8, %rax	# _6415, _6415
	vmovq	%xmm4, %r8	# _6325, _6325
	movq	%r9, %rdx	# _6415, _6415
	addq	%rax, %r8	# _6415, _6325
	vpextrq	$1, %xmm4, %r9	# _6325, _6325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	vmovq	%xmm6, %rax	# _596, _596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%rdx, %r9	# _6415, _6325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _596
	vpextrq	$1, %xmm6, %rdx	# _596, _596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %r10	# tmp3706, _6310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r15, %rdx	#, _596
	movq	%rax, 704(%rsp)	# _596, %sfp
	movq	%r8, %rax	# _6325, _6414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %r9, %r8	#, _6398, _6398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, 712(%rsp)	# _596, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %r11	#, _6310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%r9, %rdx	# _6325, _6414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r9	#, _6398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r8, %r10	# _6398, _6397
	adcq	%r9, %r11	# _6398, _6397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%r10, %r8	# _6397, _6377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _6295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _6414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %r11, %r8	#, _6377, _6377
	movq	%r11, %r9	# _6397, _6377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r15, %rdx	#, _6414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdi	#, _6295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r9	#, _6377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r8, %rsi	# _6377, _6376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rax, 672(%rsp)	# _6414, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm5, %rax	# _587, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%r9, %rdi	# _6377, _6376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %r10	# tmp3706, _6397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rsi, %r9	# _6376, _6360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rcx	# tmp3706, _6280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rdi, %r9	#, _6360, _6360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%r10, 688(%rsp)	# _6397, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdi, %r10	# _6376, _6360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r15, %r11	#, _6397
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r10	#, _6360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rbx	#, _6280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r9, %rcx	# _6360, _6359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, 680(%rsp)	# _6414, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%r10, %rbx	# _6360, _6359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rcx, %r9	# _6359, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rsi	# tmp3706, _6376
	andq	%r15, %rdi	#, _6376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rbx, %r9	#, _606, _606
	movq	%rbx, %r10	# _6359, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rsi, 720(%rsp)	# _6376, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm5, %rdx	# _587, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r10	#, _606
	movq	%r9, %rsi	# _606, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm0, %r9	# _6271, _6271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdi, 728(%rsp)	# _6376, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %r9	# tmp3706, _6271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%r10, %rdi	# _606, _606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm0, %r10	# _6271, _6271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%r11, 696(%rsp)	# _6397, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %r10	#, _6271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r9, %rsi	# _6265, _607
	adcq	%r10, %rdi	# _6265, _607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _6359
	andq	%r15, %rbx	#, _6359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rax	# tmp3706, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rcx, 800(%rsp)	# _6359, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rsi, %rcx	# _607, _7758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdx	#, _587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rdi, %rcx	#, _7758, _7758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rbx, 808(%rsp)	# _6359, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdi, %rbx	# _607, _7758
	shrq	$50, %rbx	#, _7758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%rcx, %rax	# _7758, _592
	adcq	%rbx, %rdx	# _7758, _592
	movq	%rax, %rcx	# _592, _7759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rsi, %rax	# _607, _607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdx, %rbx	# _592, _7759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdi, %rdx	# _607, _607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rcx, 656(%rsp)	# _7759, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _607
	andq	%r15, %rdx	#, _607
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	816(%rsp), %r10	# %sfp, r1
	movq	%rax, 624(%rsp)	# _7763, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, %r9	# _607, _7763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	656(%rsp), %rdx	# %sfp, tmp5907
	movq	%rbx, 664(%rsp)	# _7759, %sfp
	movq	%r9, 632(%rsp)	# _7763, %sfp
	mulx	%r10, %rsi, %rdi	# r1, _4622, _4622
	movq	624(%rsp), %rdx	# %sfp, tmp5908
	mulx	856(%rsp), %rcx, %rbx	# %sfp, _6456, _6456
	movq	704(%rsp), %rdx	# %sfp, tmp5912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rcx, %rsi	# _6456, _4623
	adcq	%rbx, %rdi	# _6456, _4623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:188:         p[i-7] += p[i] * 113;
	movq	%rsi, %r8	# _4623, tmp3786
	salq	$3, %r8	#, tmp3786
	movq	%rdi, %r9	# _4623,
	shldq	$3, %rsi, %r9	#, tmp3786,
	movq	%r8, %rcx	# tmp3786, tmp3786
	subq	%rsi, %rcx	# _4623, tmp3787
	movq	%r9, %rbx	#,
	sbbq	%rdi, %rbx	# _4623,
	shldq	$4, %rcx, %rbx	#, tmp3788,
	salq	$4, %rcx	#, tmp3788
	addq	%rsi, %rcx	# _4623, _6811
	adcq	%rdi, %rbx	# _4623, _6811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r12, %rsi, %rdi	# r0, _6737, _6737
	movq	672(%rsp), %rdx	# %sfp, tmp5913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:188:         p[i-7] += p[i] * 113;
	addq	%rsi, %rcx	# _6737, _6810
	adcq	%rdi, %rbx	# _6737, _6810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r12, %rsi, %rdi	# r0, _6683, _6683
	movq	704(%rsp), %rdx	# %sfp, tmp5914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	%rsi, %r8	# _6683, _6683
	movq	%rdi, %r9	# _6683, _6683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r10, %rsi, %rdi	# r1, _6732, _6732
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:188:         p[i-7] += p[i] * 113;
	movq	656(%rsp), %rdx	# %sfp, tmp5915
	mulx	528(%rsp), %rax, %rdx	# %sfp, _6800, _6800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%r8, %rsi	# _6683, _6682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%rcx, %r8	# _6810, c_6900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%r9, %rdi	# _6683, _6682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%rbx, %r9	# _6810, c_6900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:188:         p[i-7] += p[i] * 113;
	addq	%rax, %rsi	# _6800, _6799
	adcq	%rdx, %rdi	# _6800, _6799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	672(%rsp), %rdx	# %sfp, tmp5918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rbx, %r8	#, c_6900, c_6900
	shrq	$50, %r9	#, c_6900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%r8, %rsi	# c_6900, _6799
	adcq	%r9, %rdi	# c_6900, _6799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	%r10, %r8, %r9	# r1, _6678, _6678
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vmovq	%rsi, %xmm6	# _6799, _6887
	vpinsrq	$1, %rdi, %xmm6, %xmm6	#, _6799, _6887, _6887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	704(%rsp), %rsi, %rdi	# %sfp, _6726, _6726
	movq	688(%rsp), %rdx	# %sfp, tmp5920
	mulx	%r12, %rax, %rdx	# r0, _6629, _6629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%r8, %rsi	# _6678, _6677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm6, %r8	# _6887, c_6885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%r9, %rdi	# _6678, _6677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm6, %r9	# _6887, c_6885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %rsi	# _6629, _6628
	adcq	%rdx, %rdi	# _6629, _6628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	688(%rsp), %rdx	# %sfp, tmp5923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r9, %r8	#, c_6885, c_6885
	shrq	$50, %r9	#, c_6885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%r8, %rsi	# c_6885, _6628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	816(%rsp), %r10, %r11	# %sfp, _6624, _6624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	adcq	%r9, %rdi	# c_6885, _6628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vmovq	%rsi, %xmm4	# _6628, _6872
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _6628, _6872, _6872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	672(%rsp), %rsi, %rdi	# %sfp, _6672, _6672
	movq	720(%rsp), %rdx	# %sfp, tmp5925
	mulx	%r12, %rax, %rdx	# r0, _6575, _6575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%r10, %rsi	# _6624, _6623
	adcq	%r11, %rdi	# _6624, _6623
	addq	%rax, %rsi	# _6575, _6574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm4, %rax	# _6872, c_6870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %rdi	# _6575, _6574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm4, %rdx	# _6872, c_6870
	shrdq	$50, %rdx, %rax	#, c_6870, c_6870
	shrq	$50, %rdx	#, c_6870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rsi	# c_6870, _6574
	adcq	%rdx, %rdi	# c_6870, _6574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	720(%rsp), %rdx	# %sfp, tmp5928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	movq	%rsi, %r10	# _6574, _6857
	movq	%rdi, %r11	# _6574, _6857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	816(%rsp), %rsi, %rdi	# %sfp, _6570, _6570
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	688(%rsp), %rax, %rdx	# %sfp, _6618, _6618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %rsi	# _6618, _6569
	adcq	%rdx, %rdi	# _6618, _6569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	800(%rsp), %rdx	# %sfp, tmp5930
	mulx	%r12, %rax, %rdx	# r0, _6521, _6521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %rsi	# _6521, _6520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%r10, %rax	# _6857, c_6855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %rdi	# _6521, _6520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %r11, %rax	#, c_6855, c_6855
	movq	%r11, %rdx	# _6857, c_6855
	shrq	$50, %rdx	#, c_6855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %rsi	# c_6855, _6842
	adcq	%rdx, %rdi	# c_6855, _6842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	800(%rsp), %rdx	# %sfp, tmp5933
	mulx	816(%rsp), %r8, %r9	# %sfp, _6516, _6516
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	720(%rsp), %rax, %rdx	# %sfp, _6564, _6564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %r8	# _6564, _6516
	adcq	%rdx, %r9	# _6564, _6516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	624(%rsp), %rdx	# %sfp, tmp5936
	mulx	%r12, %rax, %rdx	# r0, _6467, _6467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %r8	# _6467, _6515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	movq	%rsi, %rax	# _6842, c_6840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %r9	# _6467, _6515
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	shrdq	$50, %rdi, %rax	#, c_6840, c_6840
	movq	%rdi, %rdx	# _6842, c_6840
	shrq	$50, %rdx	#, c_6840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %r8	# c_6840, _6466
	adcq	%rdx, %r9	# c_6840, _6466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	624(%rsp), %rdx	# %sfp, tmp5941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vmovq	%r8, %xmm2	# _6466, _6827
	vpinsrq	$1, %r9, %xmm2, %xmm2	#, _6466, _6827, _6827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	mulx	816(%rsp), %r8, %r9	# %sfp, _6462, _6462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	800(%rsp), %rax, %rdx	# %sfp, _6510, _6510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %r8	# _6510, _6462
	adcq	%rdx, %r9	# _6510, _6462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	movq	656(%rsp), %rdx	# %sfp, tmp5944
	mulx	%r12, %rax, %rdx	# r0, _4606, _4606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	addq	%rax, %r8	# _4606, _6461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vmovq	%xmm2, %rax	# _6827, c_6825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:183:             p[i+j] += a[i] * b[j];
	adcq	%rdx, %r9	# _4606, _6461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm2, %rdx	# _6827, c_6825
	shrdq	$50, %rdx, %rax	#, c_6825, c_6825
	shrq	$50, %rdx	#, c_6825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	addq	%rax, %r8	# c_6825, _4607
	adcq	%rdx, %r9	# c_6825, _4607
	vmovq	%r8, %xmm0	# _4607, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rcx	# tmp3706, _6896
	andq	%r15, %rbx	#, _6896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:193:         p[i] += c;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#, _4607, _537, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	movl	$113, %r9d	#, tmp8774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:194:         c = p[i] >> 50;
	vpextrq	$1, %xmm0, %rdx	# _537, c_538
	vmovq	%xmm0, %rax	# _537, c_538
	shrdq	$50, %rdx, %rax	#, c_538, c_538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	mulq	%r9	# tmp8774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	addq	%rcx, %rax	# _6896, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm6, %rcx	# _6887, _6887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:198:     out[0] += c * 113;
	adcq	%rbx, %rdx	# _6896, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rax, %r8	# _546, _6971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm6, %rbx	# _6887, _6887
	andq	%r14, %rcx	# tmp3706, _6887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rdx, %r8	#, _6971, _6971
	movq	%rdx, %r9	# _546, _6971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rbx	#, _6887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r9	#, _6971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r8, %rcx	# _6971, _6970
	adcq	%r9, %rbx	# _6971, _6970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _546
	andq	%r15, %rdx	#, _546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rcx, %r8	# _6970, _6954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rax, 1040(%rsp)	# _546, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rbx, %r9	# _6970, _6954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm4, %rax	# _6872, _6872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rbx, %r8	#, _6954, _6954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, 1048(%rsp)	# _546, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rax	# tmp3706, _6872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r9	#, _6954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _6872, _6872
	andq	%r15, %rdx	#, _6872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r8, %rax	# _6954, _6953
	adcq	%r9, %rdx	# _6954, _6953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _6970
	andq	%r15, %rbx	#, _6970
	movq	%rcx, 1056(%rsp)	# _6970, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%r10, %rcx	# _6857, _6857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rax, %r10	# _6953, _6933
	shrdq	$50, %rdx, %r10	#, _6933, _6933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rbx, 1064(%rsp)	# _6970, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rcx	# tmp3706, _6857
	movq	%r11, %rbx	# _6857, _6857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdx, %r11	# _6953, _6933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rbx	#, _6857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %r11	#, _6933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%r10, %rcx	# _6933, _6932
	adcq	%r11, %rbx	# _6933, _6932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _6953
	andq	%r15, %rdx	#, _6953
	movq	%rax, 1072(%rsp)	# _6953, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	movq	%rsi, %rax	# _6842, _6842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rcx, %rsi	# _6932, _6916
	shrdq	$50, %rbx, %rsi	#, _6916, _6916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, 1080(%rsp)	# _6953, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rax	# tmp3706, _6842
	movq	%rdi, %rdx	# _6842, _6842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rbx, %rdi	# _6932, _6916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdx	#, _6842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %rdi	#, _6916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%rsi, %rax	# _6916, _6915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm2, %rsi	# _6827, _6827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%rdi, %rdx	# _6916, _6915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _6932
	andq	%r15, %rbx	#, _6932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _6827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rcx, 1088(%rsp)	# _6932, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rax, %rcx	# _6915, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm2, %rdi	# _6827, _6827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _556, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rbx, 1096(%rsp)	# _6932, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdx, %rbx	# _6915, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdi	#, _6827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %rbx	#, _556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%rsi, %rcx	# _6821, _557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vmovq	%xmm0, %rsi	# _537, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%rdi, %rbx	# _6821, _557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _6915
	andq	%r15, %rdx	#, _6915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rax, 1104(%rsp)	# _6915, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rcx, %rax	# _557, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	vpextrq	$1, %xmm0, %rdi	# _537, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrdq	$50, %rbx, %rax	#, _295, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rdx, 1112(%rsp)	# _6915, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rbx, %rdx	# _557, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:195:         out[i] = p[i] & MASK50;
	andq	%r15, %rdi	#, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	shrq	$50, %rdx	#, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	addq	%rsi, %rax	# _542, _295
	movq	%rax, 1008(%rsp)	# _295, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:306:     while (remaining_aad >= 64) {
	movq	488(%rsp), %rax	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	adcq	%rdi, %rdx	# _542, _295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _557
	andq	%r15, %rbx	#, _557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:201:         out[i+1] += out[i] >> 50;
	movq	%rdx, 1016(%rsp)	# _295, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:202:         out[i] &= MASK50;
	movq	%rcx, 1024(%rsp)	# _557, %sfp
	movq	%rbx, 1032(%rsp)	# _557, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:306:     while (remaining_aad >= 64) {
	cmpq	$63, %rax	#, aad_len
	jbe	.L35	#,
	shrq	$6, %rax	#, _7642
	movq	544(%rsp), %rbx	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:295:     unsigned __int128 acc[7] = {0};
	movq	$0, 864(%rsp)	#, %sfp
	vpxord	%xmm27, %xmm27, %xmm27	# acc$96
	leaq	-1(%rax), %rcx	#, _7393
	salq	$6, %rax	#, _7405
	movq	$0, 872(%rsp)	#, %sfp
	vpxord	%xmm31, %xmm31, %xmm31	# acc$64
	addq	%rbx, %rax	# aad, _7411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:306:     while (remaining_aad >= 64) {
	movq	%rbx, 848(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:295:     unsigned __int128 acc[7] = {0};
	vpxord	%xmm29, %xmm29, %xmm29	# acc$48
	vpxord	%xmm30, %xmm30, %xmm30	# acc$32
	movq	%rax, 448(%rsp)	# _7411, %sfp
	vpxor	%xmm12, %xmm12, %xmm12	# acc$16
	vpxor	%xmm0, %xmm0, %xmm0	# acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movq	%rcx, 416(%rsp)	# _7393, %sfp
.L4:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	848(%rsp), %rdi	# %sfp, aad
	movq	24(%rdi), %rdx	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 24B], _n
	movq	16(%rdi), %rax	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 16B], _n
	movq	8(%rdi), %rbx	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 8B], _n
	movq	(%rdi), %rcx	# MEM <unsigned long> [(char * {ref-all})aad_2744], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rdx, %r11	# _n, _4549
	movq	%rax, %r10	# _n, _4549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rax, %r12	# _n, _4551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdx, %rax	# _4554, _4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r15, %r11	#, _4549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	32(%rdi), %rsi	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 32B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rdx, %r12	#, _4551, _4551
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %r10	# tmp3706, _4549
	movq	%r11, 888(%rsp)	# _4549, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rax	#, _4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	%rdi, %r11	# aad, aad
	movq	40(%rdi), %rdi	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 40B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %r12	# tmp3706, _4552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%edx, %edx	# _4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rax	#, _4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rsi, %r8	# _n, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rdx	#, _4554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rdi, %r9	# _n, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rax, 608(%rsp)	# _4554, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rsi, %rax	# _n, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rdi, %r8	#, _4569, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdi, %rsi	# _4572, _4572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %r9	#, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %rax	# tmp3706, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rsi	#, _4572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %r8	# tmp3706, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%rax, %xmm8	# _4567, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r15, %r9	#, _4569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdx, 616(%rsp)	# _4554, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rdi, %rdx	# _n, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%edi, %edi	# _4572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%r8, %xmm6	# _4569, _4570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r15, %rdx	#, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rsi	#, _4572
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %r9, %xmm6, %xmm6	#, _4569, _4570, _4570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%r10, 880(%rsp)	# _4549, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rdi	#, _4572
	vmovq	%rsi, %xmm2	# _4572, _4573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	48(%r11), %rsi	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 48B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _4567, _4567, _4567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _4572, _4573, _4573
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	56(%r11), %rdi	# MEM <unsigned long> [(char * {ref-all})aad_2744 + 56B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rsi, %rax	# _n, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rsi, %r8	# _n, _4587
	movq	%rdi, %r9	# _n, _4587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdi, %rsi	# _4590, _4590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rdi, %r8	#, _4587, _4587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rdi, %rdx	# _n, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %r9	#, _4587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rsi	#, _4590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %rax	# tmp3706, _4585
	andq	%r15, %rdx	#, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %r8	# tmp3706, _4587
	andq	%r15, %r9	#, _4587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%rax, %xmm14	# _4585, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%edi, %edi	# _4590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rsi	#, _4590
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vmovq	%xmm0, %rax	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _4585, _4585, _4585
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rdi	#, _4590
	vmovq	%rsi, %xmm4	# _4590, _4591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rcx, %rsi	# _n, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, _4590, _4591, _4591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %rsi	# tmp3706, _4531
	movq	%rbx, %rdi	# _n, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vpextrq	$1, %xmm0, %rdx	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%r8, %xmm10	# _4587, _4588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r15, %rdi	#, _4531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rcx, %r8	# _n, _4533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	addq	%rax, %rsi	# acc, _677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %r9, %xmm10, %xmm10	#, _4587, _4588, _4588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rbx, %r9	# _n, _4533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rbx, %rcx	# _4536, _4536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	adcq	%rdx, %rdi	# acc, _677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rsi, %rax	# _677, _4461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rbx, %r8	#, _4533, _4533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rdi, %rax	#, _4461, _4461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %r9	#, _4533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdi, %rdx	# _677, _4461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %r8	# tmp3706, _4534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rdx	#, _4461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r15, %r9	#, _4534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rax, %r8	# _4461, _4304
	vmovq	%xmm12, %rax	# acc$16, acc$16
	adcq	%rdx, %r9	# _4461, _4304
	vpextrq	$1, %xmm12, %rdx	# acc$16, acc$16
	addq	%r8, %rax	# _4304, acc$16
	adcq	%r9, %rdx	# _4304, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rcx	#, _4536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rsi	# tmp3706, _4465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%ebx, %ebx	# _4536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rax, %r8	# acc$16, _4472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	$268435456, %rcx	#, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdx, %r9	# acc$16, _4472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	$0, %rbx	#, _4184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rdx, %r8	#, _4472, _4472
	shrq	$50, %r9	#, _4472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rcx	# _4472, _4314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rax, %r8	# acc$16, _4462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm30, %rax	# acc$32, acc$32
	adcq	%r9, %rbx	# _4472, _4314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, %r9	# acc$16, _4462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rax, %rcx	# acc$32, _4473
	vpextrq	$1, %xmm30, %rdx	# acc$32, acc$32
	adcq	%rdx, %rbx	# acc$32, _4473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rcx, %rax	# _4473, _4483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %r8	# tmp3706, _4462
	andq	%r15, %r9	#, _4462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rbx, %rax	#, _4483, _4483
	movq	%rbx, %rdx	# _4473, _4483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%r8, 960(%rsp)	# _4462, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rdx	#, _4483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rax, %r10	# _4483, _4483
	vmovq	%xmm29, %rax	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%r9, 968(%rsp)	# _4462, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r10, %rax	# _4483, acc$48
	movq	%rdx, %r11	# _4483, _4483
	vpextrq	$1, %xmm29, %rdx	# acc$48, acc$48
	adcq	%r11, %rdx	# _4483, acc$48
	vmovq	%rax, %xmm12	# acc$48, _4484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _4473
	andq	%r15, %rbx	#, _4473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, acc$48, _4484, _4484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rcx, 928(%rsp)	# _4473, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm31, %rax	# acc$64, acc$64
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rbx, 936(%rsp)	# _4473, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm12, %rcx	# _4484, _4494
	vpextrq	$1, %xmm12, %rbx	# _4484, _4494
	shrdq	$50, %rbx, %rcx	#, _4494, _4494
	shrq	$50, %rbx	#, _4494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rcx, %rax	# _4494, acc$64
	adcq	%rbx, %rdx	# _4494, acc$64
	vmovq	%rax, %xmm0	# acc$64, _4495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm12, %rax	# _4484, _4484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, acc$64, _4495, _4495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _4484
	vpextrq	$1, %xmm12, %rdx	# _4484, _4484
	andq	%r15, %rdx	#, _4484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm0, %rbx	# _4495, _4505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rax, 992(%rsp)	# _4484, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm0, %rcx	# _4495, _4505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm0, %rax	# _4495, _4495
	movq	%rdx, 1000(%rsp)	# _4484, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rbx, %rcx	#, _4505, _4505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# _4495, _4495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rbx	#, _4505
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	864(%rsp), %rcx	# %sfp, _4506
	adcq	872(%rsp), %rbx	# %sfp, _4506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp3706, _4495
	andq	%r15, %rdx	#, _4495
	movq	%rax, 912(%rsp)	# _4495, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rcx, %rax	# _4506, _4516
	shrdq	$50, %rbx, %rax	#, _4516, _4516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, 920(%rsp)	# _4495, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rbx, %rdx	# _4506, _4516
	shrq	$50, %rdx	#, _4516
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rax, %r10	# _4516, _4516
	vmovq	%xmm27, %rax	# acc$96, acc$96
	addq	%r10, %rax	# _4516, acc$96
	movq	%rdx, %r11	# _4516, _4516
	vpextrq	$1, %xmm27, %rdx	# acc$96, acc$96
	adcq	%r11, %rdx	# _4516, acc$96
	movq	%rax, 896(%rsp)	# acc$96, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _4520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdx, 904(%rsp)	# acc$96, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8772
	mulx	624(%rsp), %rax, %rdx	# %sfp, _4372, _4372
	vmovq	%rax, %xmm0	# _4372, _4372
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _4372, _4372, _4372
	movq	656(%rsp), %rdx	# %sfp, tmp6016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _4372, _4372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %r10, %r11	# _4552, _7059, _7059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _4372, _4372
	addq	%r10, %rax	# _7059, _4372
	adcq	%r11, %rdx	# _7059, _4372
	vmovq	%rax, %xmm0	# _4372, _3897
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _4372, _3897, _3897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp6020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3897, _3897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5690, _5690
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _3897, _3897
	addq	%r9, %rax	# _5690, _3897
	adcq	%r10, %rdx	# _5690, _3897
	vmovq	%rax, %xmm0	# _3897, _3882
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3897, _3882, _3882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3882, _3882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1024(%rsp), %r9, %r10	# %sfp, _5730, _5730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _3882, _3882
	addq	%r9, %rax	# _5730, _3882
	adcq	%r10, %rdx	# _5730, _3882
	vmovq	%rax, %xmm0	# _3882, _3879
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3882, _3879, _3879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6027
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3879, _3879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r9, %r10	# %sfp, _5770, _5770
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _3879, _3879
	addq	%r9, %rax	# _5770, _3879
	adcq	%r10, %rdx	# _5770, _3879
	vmovq	%rax, %xmm0	# _3879, _3876
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3879, _3876, _3876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3876, _3876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %r9, %r10	# %sfp, _5810, _5810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _3876, _3876
	addq	%r9, %rax	# _5810, _3876
	adcq	%r10, %rdx	# _5810, _3876
	vmovq	%rax, %xmm0	# _3876, _4204
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3876, _4204, _4204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp6035
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _4204, _4204
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r9, %r10	# _4520, _5850, _5850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _4204, _4204
	addq	%r9, %rax	# _5850, _4204
	adcq	%r10, %rdx	# _5850, _4204
	vmovq	%rax, %xmm0	# _4204, _4194
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _4204, _4194, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _4194, _4194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r9, %r10	# %sfp, _5890, _5890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _4194, _4194
	addq	%r9, %rax	# _5890, _4194
	adcq	%r10, %rdx	# _5890, _4194
	vmovq	%rax, %xmm0	# _4194, _4303
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _4194, _4303, _4303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp3918,
	vmovq	%xmm0, %r9	# _4303, _4303
	salq	$3, %rax	#, tmp3918
	vpextrq	$1, %xmm0, %r10	# _4303, _4303
	subq	%r9, %rax	# _4303, tmp3918
	sbbq	%r10, %rdx	# _4303,
	shldq	$4, %rax, %rdx	#, tmp3920,
	salq	$4, %rax	#, tmp3920
	movq	%rax, %r9	# tmp3920, tmp3920
	vmovq	%xmm0, %rax	# _4303, _4303
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp3920, _4303
	vpextrq	$1, %xmm0, %rdx	# _4303, _4303
	adcq	%r10, %rdx	#, _4303
	vmovq	%rax, %xmm18	# _4303, _4118
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _4303, _4118, _4118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _4567, tmp6049
	mulx	640(%rsp), %r9, %r10	# %sfp, _7210, _7210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp6051
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r9, %xmm0	# _7210, _7210
	vpinsrq	$1, %r10, %xmm0, %xmm0	#, _7210, _7210, _7210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r9, %r10	# %sfp, _7252, _7252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _7210, _7210
	vpextrq	$1, %xmm0, %rdx	# _7210, _7210
	addq	%r9, %rax	# _7252, _7210
	adcq	%r10, %rdx	# _7252, _7210
	vmovq	%rax, %xmm0	# _7210, _5426
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7210, _5426, _5426
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm14, %rdx	# _4585, tmp6055
	mulx	832(%rsp), %r9, %r10	# %sfp, _7154, _7154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _5426, _5426
	vpextrq	$1, %xmm0, %rdx	# _5426, _5426
	addq	%r9, %rax	# _7154, _5426
	adcq	%r10, %rdx	# _7154, _5426
	vmovq	%rax, %xmm0	# _5426, _5380
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5426, _5380, _5380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp6059
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _5380, _5380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5608, _5608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _5380, _5380
	addq	%r9, %rax	# _5608, _5380
	adcq	%r10, %rdx	# _5608, _5380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r9	# _5380, _7153
	vmovq	%xmm18, %rax	# _4118, _4118
	addq	%r9, %rax	# _7153, _4118
	movq	%rdx, %r10	# _5380, _7153
	vpextrq	$1, %xmm18, %rdx	# _4118, _4118
	adcq	%r10, %rdx	# _7153, _4118
	vmovq	%rax, %xmm18	# _4118, _4119
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _4118, _4119, _4119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _4567, tmp6065
	mulx	736(%rsp), %r9, %r10	# %sfp, _7205, _7205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp6067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r9, %xmm16	# _7205, _7205
	vpinsrq	$1, %r10, %xmm16, %xmm16	#, _7205, _7205, _7205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r9, %r10	# %sfp, _7246, _7246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _7205, _7205
	vpextrq	$1, %xmm16, %rdx	# _7205, _7205
	addq	%r9, %rax	# _7246, _7205
	adcq	%r10, %rdx	# _7246, _7205
	vmovq	%rax, %xmm16	# _7205, _7542
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _7205, _7542, _7542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm14, %rdx	# _4585, tmp6071
	mulx	816(%rsp), %r9, %r10	# %sfp, _7150, _7150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _7542, _7542
	vpextrq	$1, %xmm16, %rdx	# _7542, _7542
	addq	%r9, %rax	# _7150, _7542
	adcq	%r10, %rdx	# _7150, _7542
	vmovq	%rax, %xmm16	# _7542, _7548
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _7542, _7548, _7548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp6075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _7548, _7548
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %r9, %r10	# _4552, _7095, _7095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm16, %rdx	# _7548, _7548
	addq	%r9, %rax	# _7095, _7548
	adcq	%r10, %rdx	# _7095, _7548
	vmovq	%rax, %xmm16	# _7548, _5576
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _7548, _5576, _5576
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _4570, tmp6079
	mulx	640(%rsp), %r9, %r10	# %sfp, _7053, _7053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _5576, _5576
	vpextrq	$1, %xmm16, %rdx	# _5576, _5576
	addq	%r9, %rax	# _7053, _5576
	adcq	%r10, %rdx	# _7053, _5576
	vmovq	%rax, %xmm16	# _5576, _5570
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _5576, _5570, _5570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _4588, tmp6083
	mulx	832(%rsp), %r9, %r10	# %sfp, _7017, _7017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _5570, _5570
	vpextrq	$1, %xmm16, %rdx	# _5570, _5570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	movq	856(%rsp), %r8	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	addq	%r9, %rax	# _7017, _5570
	adcq	%r10, %rdx	# _7017, _5570
	vmovq	%rax, %xmm16	# _5570, _5564
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _5570, _5564, _5564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp6087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _5564, _5564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5614, _5614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm16, %rdx	# _5564, _5564
	addq	%r9, %rax	# _5614, _5564
	adcq	%r10, %rdx	# _5614, _5564
	vmovq	%rax, %xmm16	# _5564, _5518
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _5564, _5518, _5518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp6091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm16, %rax	# _5518, _5518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5654, _5654
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm16, %rdx	# _5518, _5518
	addq	%r9, %rax	# _5654, _5518
	adcq	%r10, %rdx	# _5654, _5518
	vmovq	%rax, %xmm16	# _5518, _7016
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _5518, _7016, _7016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8770
	mulx	656(%rsp), %rax, %rdx	# %sfp, _4382, _4382
	vmovq	%rax, %xmm12	# _4382, _4382
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _4382, _4382, _4382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8769
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _4382, _4382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1008(%rsp), %r9, %r10	# %sfp, _5736, _5736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm12, %rdx	# _4382, _4382
	addq	%r9, %rax	# _5736, _4382
	adcq	%r10, %rdx	# _5736, _4382
	vmovq	%rax, %xmm0	# _4382, _5288
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _4382, _5288, _5288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _5288, _5288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1024(%rsp), %r9, %r10	# %sfp, _5776, _5776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _5288, _5288
	addq	%r9, %rax	# _5776, _5288
	adcq	%r10, %rdx	# _5776, _5288
	vmovq	%rax, %xmm12	# _5288, _3918
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5288, _3918, _3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6103
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _3918, _3918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r9, %r10	# %sfp, _5816, _5816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm12, %rdx	# _3918, _3918
	addq	%r9, %rax	# _5816, _3918
	adcq	%r10, %rdx	# _5816, _3918
	vmovq	%rax, %xmm0	# _3918, _3915
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3918, _3915, _3915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp6107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3915, _3915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r9, %r10	# _4520, _5856, _5856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _3915, _3915
	addq	%r9, %rax	# _5856, _3915
	adcq	%r10, %rdx	# _5856, _3915
	vmovq	%rax, %xmm12	# _3915, _3912
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _3915, _3912, _3912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _3912, _3912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %r9, %r10	# %sfp, _5896, _5896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm12, %rdx	# _3912, _3912
	addq	%r9, %rax	# _5896, _3912
	adcq	%r10, %rdx	# _5896, _3912
	vmovq	%rax, %xmm12	# _3912, _4313
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _3912, _4313, _4313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp3956,
	vmovq	%xmm12, %r9	# _4313, _4313
	salq	$3, %rax	#, tmp3956
	vpextrq	$1, %xmm12, %r10	# _4313, _4313
	subq	%r9, %rax	# _4313, tmp3956
	sbbq	%r10, %rdx	# _4313,
	shldq	$4, %rax, %rdx	#, tmp3958,
	salq	$4, %rax	#, tmp3958
	movq	%rax, %r9	# tmp3958, tmp3958
	vmovq	%xmm12, %rax	# _4313, _4313
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp3958, _4313
	vpextrq	$1, %xmm12, %rdx	# _4313, _4313
	adcq	%r10, %rdx	#, _4313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r9	# _4313, _4127
	vmovq	%xmm16, %rax	# _7016, _7016
	addq	%r9, %rax	# _4127, _7016
	movq	%rdx, %r10	# _4313, _4127
	vpextrq	$1, %xmm16, %rdx	# _7016, _7016
	adcq	%r10, %rdx	# _4127, _7016
	vmovq	%rax, %xmm16	# _7016, _4128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm18, %rax	# _4119, c_4028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _7016, _4128, _4128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm18, %rdx	# _4119, c_4028
	shrdq	$50, %rdx, %rax	#, c_4028, c_4028
	shrq	$50, %rdx	#, c_4028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# c_4028, c_4028
	vmovq	%xmm16, %rax	# _4128, _4128
	movq	%rdx, %r10	# c_4028, c_4028
	addq	%r9, %rax	# c_4028, _4128
	vpextrq	$1, %xmm16, %rdx	# _4128, _4128
	adcq	%r10, %rdx	# c_4028, _4128
	vmovq	%rax, %xmm16	# _4128, _4039
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _4128, _4039, _4039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _4567, tmp6126
	mulx	752(%rsp), %r9, %r10	# %sfp, _7200, _7200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp6128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r9, %xmm12	# _7200, _7200
	vpinsrq	$1, %r10, %xmm12, %xmm12	#, _7200, _7200, _7200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r9, %r10	# %sfp, _7240, _7240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm12, %rax	# _7200, _7200
	vpextrq	$1, %xmm12, %rdx	# _7200, _7200
	addq	%r9, %rax	# _7240, _7200
	adcq	%r10, %rdx	# _7240, _7200
	vmovq	%rax, %xmm0	# _7200, _7476
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7200, _7476, _7476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm14, %rdx	# _4585, tmp6132
	mulx	%r8, %r9, %r10	# r2, _7143, _7143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _7476, _7476
	vpextrq	$1, %xmm0, %rdx	# _7476, _7476
	addq	%r9, %rax	# _7143, _7476
	adcq	%r10, %rdx	# _7143, _7476
	vmovq	%rax, %xmm14	# _7476, _7481
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7476, _7481, _7481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp6137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7481, _7481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %r9, %r10	# _4552, _7089, _7089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm14, %rdx	# _7481, _7481
	addq	%r9, %rax	# _7089, _7481
	adcq	%r10, %rdx	# _7089, _7481
	vmovq	%rax, %xmm14	# _7481, _7486
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7481, _7486, _7486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _4570, tmp6141
	mulx	736(%rsp), %r9, %r10	# %sfp, _7048, _7048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7486, _7486
	vpextrq	$1, %xmm14, %rdx	# _7486, _7486
	addq	%r9, %rax	# _7048, _7486
	adcq	%r10, %rdx	# _7048, _7486
	vmovq	%rax, %xmm14	# _7486, _7491
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7486, _7491, _7491
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _4588, tmp6145
	mulx	816(%rsp), %r9, %r10	# %sfp, _7013, _7013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7491, _7491
	vpextrq	$1, %xmm14, %rdx	# _7491, _7491
	addq	%r9, %rax	# _7013, _7491
	adcq	%r10, %rdx	# _7013, _7491
	vmovq	%rax, %xmm14	# _7491, _7496
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7491, _7496, _7496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8768
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7496, _7496
	mulx	704(%rsp), %r9, %r10	# %sfp, _4322, _4322
	vpextrq	$1, %xmm14, %rdx	# _7496, _7496
	addq	%r9, %rax	# _4322, _7496
	adcq	%r10, %rdx	# _4322, _7496
	vmovq	%rax, %xmm14	# _7496, _7501
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7496, _7501, _7501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _4573, tmp6152
	mulx	640(%rsp), %r9, %r10	# %sfp, _4252, _4252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7501, _7501
	vpextrq	$1, %xmm14, %rdx	# _7501, _7501
	addq	%r9, %rax	# _4252, _7501
	adcq	%r10, %rdx	# _4252, _7501
	vmovq	%rax, %xmm14	# _7501, _7506
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7501, _7506, _7506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm4, %rdx	# _4591, tmp6156
	mulx	832(%rsp), %r9, %r10	# %sfp, _4182, _4182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7506, _7506
	vpextrq	$1, %xmm14, %rdx	# _7506, _7506
	addq	%r9, %rax	# _4182, _7506
	adcq	%r10, %rdx	# _4182, _7506
	vmovq	%rax, %xmm14	# _7506, _7512
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7506, _7512, _7512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp6160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7512, _7512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5620, _5620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm14, %rdx	# _7512, _7512
	addq	%r9, %rax	# _5620, _7512
	adcq	%r10, %rdx	# _5620, _7512
	vmovq	%rax, %xmm14	# _7512, _7518
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7512, _7518, _7518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp6164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7518, _7518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5660, _5660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm14, %rdx	# _7518, _7518
	addq	%r9, %rax	# _5660, _7518
	adcq	%r10, %rdx	# _5660, _7518
	vmovq	%rax, %xmm14	# _7518, _7524
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7518, _7524, _7524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm14, %rax	# _7524, _7524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %r9, %r10	# %sfp, _5700, _5700
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm14, %rdx	# _7524, _7524
	addq	%r9, %rax	# _5700, _7524
	adcq	%r10, %rdx	# _5700, _7524
	vmovq	%rax, %xmm14	# _7524, _7530
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7524, _7530, _7530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6171
	mulx	1008(%rsp), %r9, %r10	# %sfp, _5782, _5782
	movq	912(%rsp), %rdx	# %sfp, tmp6173
	vmovq	%r9, %xmm12	# _5782, _5782
	vpinsrq	$1, %r10, %xmm12, %xmm12	#, _5782, _5782, _5782
	mulx	1024(%rsp), %r9, %r10	# %sfp, _5822, _5822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5782, _5782
	vpextrq	$1, %xmm12, %rdx	# _5782, _5782
	addq	%r9, %rax	# _5822, _5782
	adcq	%r10, %rdx	# _5822, _5782
	vmovq	%rax, %xmm0	# _5782, _5823
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5782, _5823, _5823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp6177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5823, _5823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r9, %r10	# _4520, _5862, _5862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm0, %rdx	# _5823, _5823
	addq	%r9, %rax	# _5862, _5823
	adcq	%r10, %rdx	# _5862, _5823
	vmovq	%rax, %xmm12	# _5823, _5863
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5823, _5863, _5863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5863, _5863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %r9, %r10	# %sfp, _5902, _5902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm12, %rdx	# _5863, _5863
	addq	%r9, %rax	# _5902, _5863
	adcq	%r10, %rdx	# _5902, _5863
	vmovq	%rax, %xmm12	# _5863, _5903
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5863, _5903, _5903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp3993,
	vmovq	%xmm12, %r9	# _5903, _5903
	salq	$3, %rax	#, tmp3993
	vpextrq	$1, %xmm12, %r10	# _5903, _5903
	subq	%r9, %rax	# _5903, tmp3993
	sbbq	%r10, %rdx	# _5903,
	shldq	$4, %rax, %rdx	#, tmp3995,
	salq	$4, %rax	#, tmp3995
	movq	%rax, %r9	# tmp3995, tmp3995
	vmovq	%xmm12, %rax	# _5903, _5903
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp3995, _5903
	vpextrq	$1, %xmm12, %rdx	# _5903, _5903
	adcq	%r10, %rdx	#, _5903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# _5903, _4136
	vmovq	%xmm14, %rax	# _7530, _7530
	addq	%r9, %rax	# _4136, _7530
	movq	%rdx, %r10	# _5903, _4136
	vpextrq	$1, %xmm14, %rdx	# _7530, _7530
	adcq	%r10, %rdx	# _4136, _7530
	vmovq	%rax, %xmm14	# _7530, _7536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm16, %rax	# _4039, c_4041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7530, _7536, _7536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm16, %rdx	# _4039, c_4041
	shrdq	$50, %rdx, %rax	#, c_4041, c_4041
	shrq	$50, %rdx	#, c_4041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# c_4041, c_4041
	vmovq	%xmm14, %rax	# _7536, _7536
	movq	%rdx, %r10	# c_4041, c_4041
	addq	%r9, %rax	# c_4041, _7536
	vpextrq	$1, %xmm14, %rdx	# _7536, _7536
	adcq	%r10, %rdx	# c_4041, _7536
	vmovq	%rax, %xmm14	# _7536, _4052
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7536, _4052, _4052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _4567, tmp6196
	mulx	768(%rsp), %r9, %r10	# %sfp, _7195, _7195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp6198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r9, %xmm12	# _7195, _7195
	vpinsrq	$1, %r10, %xmm12, %xmm12	#, _7195, _7195, _7195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r9, %r10	# %sfp, _7234, _7234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _7195, _7195
	vpextrq	$1, %xmm12, %rdx	# _7195, _7195
	addq	%r9, %rax	# _7234, _7195
	adcq	%r10, %rdx	# _7234, _7195
	vmovq	%rax, %xmm0	# _7195, _378
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7195, _378, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp6202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _378, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %r9, %r10	# _4552, _7083, _7083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _378, _378
	addq	%r9, %rax	# _7083, _378
	adcq	%r10, %rdx	# _7083, _378
	vmovq	%rax, %xmm12	# _378, _380
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _378, _380, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _4570, tmp6206
	mulx	752(%rsp), %r9, %r10	# %sfp, _7043, _7043
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _380, _380
	vpextrq	$1, %xmm12, %rdx	# _380, _380
	addq	%r9, %rax	# _7043, _380
	adcq	%r10, %rdx	# _7043, _380
	vmovq	%rax, %xmm0	# _380, _383
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _380, _383, _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _4588, tmp6210
	mulx	%r8, %r9, %r10	# r2, _7008, _7008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _383, _383
	vpextrq	$1, %xmm0, %rdx	# _383, _383
	addq	%r9, %rax	# _7008, _383
	adcq	%r10, %rdx	# _7008, _383
	vmovq	%rax, %xmm10	# _383, _386
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _383, _386, _386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8766
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _386, _386
	mulx	672(%rsp), %r9, %r10	# %sfp, _4332, _4332
	vpextrq	$1, %xmm10, %rdx	# _386, _386
	addq	%r9, %rax	# _4332, _386
	adcq	%r10, %rdx	# _4332, _386
	vmovq	%rax, %xmm10	# _386, _3223
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _386, _3223, _3223
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _4573, tmp6218
	mulx	736(%rsp), %r9, %r10	# %sfp, _4262, _4262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _3223, _3223
	vpextrq	$1, %xmm10, %rdx	# _3223, _3223
	addq	%r9, %rax	# _4262, _3223
	adcq	%r10, %rdx	# _4262, _3223
	vmovq	%rax, %xmm10	# _3223, _8174
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _3223, _8174, _8174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm4, %rdx	# _4591, tmp6222
	mulx	816(%rsp), %r9, %r10	# %sfp, _4192, _4192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _8174, _8174
	vpextrq	$1, %xmm10, %rdx	# _8174, _8174
	addq	%r9, %rax	# _4192, _8174
	adcq	%r10, %rdx	# _4192, _8174
	vmovq	%rax, %xmm10	# _8174, _7417
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8174, _7417, _7417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp6226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _7417, _7417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5626, _5626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm10, %rdx	# _7417, _7417
	addq	%r9, %rax	# _5626, _7417
	adcq	%r10, %rdx	# _5626, _7417
	vmovq	%rax, %xmm10	# _7417, _7453
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _7417, _7453, _7453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp6230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _7453, _7453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5666, _5666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm10, %rdx	# _7453, _7453
	addq	%r9, %rax	# _5666, _7453
	adcq	%r10, %rdx	# _5666, _7453
	vmovq	%rax, %xmm10	# _7453, _7466
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _7453, _7466, _7466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8765
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _7466, _7466
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r9, %r10	# %sfp, _5706, _5706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm10, %rdx	# _7466, _7466
	addq	%r9, %rax	# _5706, _7466
	adcq	%r10, %rdx	# _5706, _7466
	vmovq	%rax, %xmm10	# _7466, _7470
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _7466, _7470, _7470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rax	# _7470, _7470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %r9, %r10	# %sfp, _5746, _5746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm10, %rdx	# _7470, _7470
	addq	%r9, %rax	# _5746, _7470
	adcq	%r10, %rdx	# _5746, _7470
	vmovq	%rax, %xmm10	# _7470, _4193
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _7470, _4193, _4193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6241
	mulx	1008(%rsp), %r9, %r10	# %sfp, _5828, _5828
	movq	1024(%rsp), %rdx	# %sfp, tmp6243
	vmovq	%r9, %xmm0	# _5828, _5828
	vpinsrq	$1, %r10, %xmm0, %xmm0	#, _5828, _5828, _5828
	mulx	%rcx, %r9, %r10	# _4520, _5868, _5868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5828, _5828
	vpextrq	$1, %xmm0, %rdx	# _5828, _5828
	addq	%r9, %rax	# _5868, _5828
	adcq	%r10, %rdx	# _5868, _5828
	vmovq	%rax, %xmm12	# _5828, _5869
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5828, _5869, _5869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5869, _5869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r9, %r10	# %sfp, _5908, _5908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm12, %rdx	# _5869, _5869
	addq	%r9, %rax	# _5908, _5869
	adcq	%r10, %rdx	# _5908, _5869
	vmovq	%rax, %xmm12	# _5869, _5909
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5869, _5909, _5909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4028,
	vmovq	%xmm12, %r9	# _5909, _5909
	salq	$3, %rax	#, tmp4028
	vpextrq	$1, %xmm12, %r10	# _5909, _5909
	subq	%r9, %rax	# _5909, tmp4028
	sbbq	%r10, %rdx	# _5909,
	shldq	$4, %rax, %rdx	#, tmp4030,
	salq	$4, %rax	#, tmp4030
	movq	%rax, %r9	# tmp4030, tmp4030
	vmovq	%xmm12, %rax	# _5909, _5909
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp4030, _5909
	vpextrq	$1, %xmm12, %rdx	# _5909, _5909
	adcq	%r10, %rdx	#, _5909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r9	# _5909, _4145
	vmovq	%xmm10, %rax	# _4193, _4193
	addq	%r9, %rax	# _4145, _4193
	movq	%rdx, %r10	# _5909, _4145
	vpextrq	$1, %xmm10, %rdx	# _4193, _4193
	adcq	%r10, %rdx	# _4145, _4193
	vmovq	%rax, %xmm10	# _4193, _4146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm14, %rax	# _4052, c_4054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _4193, _4146, _4146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm14, %rdx	# _4052, c_4054
	shrdq	$50, %rdx, %rax	#, c_4054, c_4054
	shrq	$50, %rdx	#, c_4054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# c_4054, c_4054
	vmovq	%xmm10, %rax	# _4146, _4146
	movq	%rdx, %r10	# c_4054, c_4054
	addq	%r9, %rax	# c_4054, _4146
	vpextrq	$1, %xmm10, %rdx	# _4146, _4146
	adcq	%r10, %rdx	# c_4054, _4146
	vmovq	%rax, %xmm10	# _4146, _4065
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _4146, _4065, _4065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _4567, tmp6262
	mulx	784(%rsp), %r9, %r10	# %sfp, _7182, _7182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp6264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r9, %xmm8	# _7182, _7182
	vpinsrq	$1, %r10, %xmm8, %xmm8	#, _7182, _7182, _7182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r9, %r10	# %sfp, _7228, _7228
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7182, _7182
	vpextrq	$1, %xmm8, %rdx	# _7182, _7182
	addq	%r9, %rax	# _7228, _7182
	adcq	%r10, %rdx	# _7228, _7182
	vmovq	%rax, %xmm0	# _7182, _40
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7182, _40, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp6268
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _40, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %r9, %r10	# _4552, _7077, _7077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _40, _40
	addq	%r9, %rax	# _7077, _40
	adcq	%r10, %rdx	# _7077, _40
	vmovq	%rax, %xmm8	# _40, _41
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _40, _41, _41
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _4570, tmp6272
	mulx	768(%rsp), %r9, %r10	# %sfp, _7038, _7038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _41, _41
	vpextrq	$1, %xmm8, %rdx	# _41, _41
	addq	%r9, %rax	# _7038, _41
	adcq	%r10, %rdx	# _7038, _41
	vmovq	%rax, %xmm0	# _41, _42
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _41, _42, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _42, _42
	mulx	688(%rsp), %r9, %r10	# %sfp, _4342, _4342
	vpextrq	$1, %xmm0, %rdx	# _42, _42
	addq	%r9, %rax	# _4342, _42
	adcq	%r10, %rdx	# _4342, _42
	vmovq	%rax, %xmm8	# _42, _43
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _42, _43, _43
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _4573, tmp6279
	mulx	752(%rsp), %r9, %r10	# %sfp, _4272, _4272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _43, _43
	vpextrq	$1, %xmm8, %rdx	# _43, _43
	addq	%r9, %rax	# _4272, _43
	adcq	%r10, %rdx	# _4272, _43
	vmovq	%rax, %xmm8	# _43, _44
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _43, _44, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm4, %rdx	# _4591, tmp6283
	mulx	%r8, %r9, %r10	# r2, _4202, _4202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _44, _44
	vpextrq	$1, %xmm8, %rdx	# _44, _44
	addq	%r9, %rax	# _4202, _44
	adcq	%r10, %rdx	# _4202, _44
	vmovq	%rax, %xmm8	# _44, _45
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _44, _45, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp6288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _45, _45
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5632, _5632
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _45, _45
	addq	%r9, %rax	# _5632, _45
	adcq	%r10, %rdx	# _5632, _45
	vmovq	%rax, %xmm8	# _45, _46
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _45, _46, _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp6292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _46, _46
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5672, _5672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _46, _46
	addq	%r9, %rax	# _5672, _46
	adcq	%r10, %rdx	# _5672, _46
	vmovq	%rax, %xmm8	# _46, _138
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _46, _138, _138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _138, _138
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %r9, %r10	# %sfp, _5712, _5712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _138, _138
	addq	%r9, %rax	# _5712, _138
	adcq	%r10, %rdx	# _5712, _138
	vmovq	%rax, %xmm8	# _138, _372
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _138, _372, _372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _372, _372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r9, %r10	# %sfp, _5752, _5752
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _372, _372
	addq	%r9, %rax	# _5752, _372
	adcq	%r10, %rdx	# _5752, _372
	vmovq	%rax, %xmm8	# _372, _375
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _372, _375, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _375, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %r9, %r10	# %sfp, _5792, _5792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _375, _375
	addq	%r9, %rax	# _5792, _375
	adcq	%r10, %rdx	# _5792, _375
	vmovq	%rax, %xmm8	# _375, _4203
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _375, _4203, _4203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp6307
	mulx	%rcx, %r9, %r10	# _4520, _5874, _5874
	movq	896(%rsp), %rdx	# %sfp, tmp6309
	vmovq	%r9, %xmm4	# _5874, _5874
	vpinsrq	$1, %r10, %xmm4, %xmm4	#, _5874, _5874, _5874
	mulx	1024(%rsp), %r9, %r10	# %sfp, _5914, _5914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm4, %rax	# _5874, _5874
	vpextrq	$1, %xmm4, %rdx	# _5874, _5874
	addq	%r9, %rax	# _5914, _5874
	adcq	%r10, %rdx	# _5914, _5874
	vmovq	%rax, %xmm4	# _5874, _5915
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5874, _5915, _5915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4061,
	vmovq	%xmm4, %r9	# _5915, _5915
	salq	$3, %rax	#, tmp4061
	vpextrq	$1, %xmm4, %r10	# _5915, _5915
	subq	%r9, %rax	# _5915, tmp4061
	sbbq	%r10, %rdx	# _5915,
	shldq	$4, %rax, %rdx	#, tmp4063,
	salq	$4, %rax	#, tmp4063
	movq	%rax, %r9	# tmp4063, tmp4063
	vmovq	%xmm4, %rax	# _5915, _5915
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp4063, _5915
	vpextrq	$1, %xmm4, %rdx	# _5915, _5915
	adcq	%r10, %rdx	#, _5915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r9	# _5915, _4154
	vmovq	%xmm8, %rax	# _4203, _4203
	addq	%r9, %rax	# _4154, _4203
	movq	%rdx, %r10	# _5915, _4154
	vpextrq	$1, %xmm8, %rdx	# _4203, _4203
	adcq	%r10, %rdx	# _4154, _4203
	vmovq	%rax, %xmm8	# _4203, _4155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm10, %rax	# _4065, c_4067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _4203, _4155, _4155
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm10, %rdx	# _4065, c_4067
	shrdq	$50, %rdx, %rax	#, c_4067, c_4067
	shrq	$50, %rdx	#, c_4067
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# c_4067, c_4067
	vmovq	%xmm8, %rax	# _4155, _4155
	movq	%rdx, %r10	# c_4067, c_4067
	addq	%r9, %rax	# c_4067, _4155
	vpextrq	$1, %xmm8, %rdx	# _4155, _4155
	adcq	%r10, %rdx	# c_4067, _4155
	vmovq	%rax, %xmm8	# _4155, _4078
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _4155, _4078, _4078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp6324
	mulx	%r12, %r9, %r10	# _4552, _7071, _7071
	movq	624(%rsp), %rdx	# %sfp, tmp6326
	vmovq	%r9, %xmm4	# _7071, _7071
	vpinsrq	$1, %r10, %xmm4, %xmm4	#, _7071, _7071, _7071
	mulx	880(%rsp), %r9, %r10	# %sfp, _7222, _7222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _7071, _7071
	vpextrq	$1, %xmm4, %rdx	# _7071, _7071
	addq	%r9, %rax	# _7222, _7071
	adcq	%r10, %rdx	# _7222, _7071
	vmovq	%rax, %xmm4	# _7071, _3151
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _7071, _3151, _3151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _4570, tmp6330
	mulx	784(%rsp), %r9, %r10	# %sfp, _7033, _7033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _3151, _3151
	vpextrq	$1, %xmm4, %rdx	# _3151, _3151
	addq	%r9, %rax	# _7033, _3151
	adcq	%r10, %rdx	# _7033, _3151
	vmovq	%rax, %xmm4	# _3151, _3162
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3151, _3162, _3162
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	608(%rsp), %rdx	# %sfp, tmp8762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _3162, _3162
	mulx	720(%rsp), %r9, %r10	# %sfp, _4352, _4352
	vpextrq	$1, %xmm4, %rdx	# _3162, _3162
	addq	%r9, %rax	# _4352, _3162
	adcq	%r10, %rdx	# _4352, _3162
	vmovq	%rax, %xmm4	# _3162, _3173
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3162, _3173, _3173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _4573, tmp6337
	mulx	768(%rsp), %r9, %r10	# %sfp, _4282, _4282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _3173, _3173
	vpextrq	$1, %xmm4, %rdx	# _3173, _3173
	addq	%r9, %rax	# _4282, _3173
	adcq	%r10, %rdx	# _4282, _3173
	vmovq	%rax, %xmm4	# _3173, _3226
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3173, _3226, _3226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1024(%rsp), %rdx	# %sfp, tmp6341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _3226, _3226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r9, %r10	# _4465, _5638, _5638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _3226, _3226
	addq	%r9, %rax	# _5638, _3226
	adcq	%r10, %rdx	# _5638, _3226
	vmovq	%rax, %xmm4	# _3226, _4984
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3226, _4984, _4984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp6345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _4984, _4984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %r9, %r10	# %sfp, _5678, _5678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _4984, _4984
	addq	%r9, %rax	# _5678, _4984
	adcq	%r10, %rdx	# _5678, _4984
	vmovq	%rax, %xmm4	# _4984, _4990
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4984, _4990, _4990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8761
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _4990, _4990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %r9, %r10	# %sfp, _5718, _5718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _4990, _4990
	addq	%r9, %rax	# _5718, _4990
	adcq	%r10, %rdx	# _5718, _4990
	vmovq	%rax, %xmm4	# _4990, _5002
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4990, _5002, _5002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _5002, _5002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %r9, %r10	# %sfp, _5758, _5758
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _5002, _5002
	addq	%r9, %rax	# _5758, _5002
	adcq	%r10, %rdx	# _5758, _5002
	vmovq	%rax, %xmm4	# _5002, _8175
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _5002, _8175, _8175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _8175, _8175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r9, %r10	# %sfp, _5798, _5798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _8175, _8175
	addq	%r9, %rax	# _5798, _8175
	adcq	%r10, %rdx	# _5798, _8175
	vmovq	%rax, %xmm4	# _8175, _39
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _8175, _39, _39
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp6360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _39, _39
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r9, %r10	# _4520, _5838, _5838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _39, _39
	addq	%r9, %rax	# _5838, _39
	adcq	%r10, %rdx	# _5838, _39
	vmovq	%rax, %xmm4	# _39, _4283
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _39, _4283, _4283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	896(%rsp), %rdx	# %sfp, tmp6364
	mulx	1008(%rsp), %rax, %rdx	# %sfp, _7636, _7636
	vmovq	%rax, %xmm6	# _7636, _7636
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7636, _7636, _7636
	shldq	$3, %rax, %rdx	#, tmp4090,
	vmovq	%xmm6, %r9	# _7636, _7636
	salq	$3, %rax	#, tmp4090
	vpextrq	$1, %xmm6, %r10	# _7636, _7636
	subq	%r9, %rax	# _7636, tmp4090
	sbbq	%r10, %rdx	# _7636,
	shldq	$4, %rax, %rdx	#, tmp4092,
	salq	$4, %rax	#, tmp4092
	movq	%rax, %r9	# tmp4092, tmp4092
	vmovq	%xmm6, %rax	# _7636, _7636
	movq	%rdx, %r10	#,
	addq	%r9, %rax	# tmp4092, _7636
	vpextrq	$1, %xmm6, %rdx	# _7636, _7636
	adcq	%r10, %rdx	#, _7636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r9	# _7636, _4163
	vmovq	%xmm4, %rax	# _4283, _4283
	addq	%r9, %rax	# _4163, _4283
	movq	%rdx, %r10	# _7636, _4163
	vpextrq	$1, %xmm4, %rdx	# _4283, _4283
	adcq	%r10, %rdx	# _4163, _4283
	vmovq	%rax, %xmm4	# _4283, _4164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm8, %rax	# _4078, c_4080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4283, _4164, _4164
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _4078, c_4080
	shrdq	$50, %rdx, %rax	#, c_4080, c_4080
	shrq	$50, %rdx	#, c_4080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r9	# c_4080, c_4080
	vmovq	%xmm4, %rax	# _4164, _4164
	movq	%rdx, %r10	# c_4080, c_4080
	addq	%r9, %rax	# c_4080, _4164
	vpextrq	$1, %xmm4, %rdx	# _4164, _4164
	adcq	%r10, %rdx	# c_4080, _4164
	vmovq	%rax, %xmm4	# _4164, _4091
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _4164, _4091, _4091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	624(%rsp), %rdx	# %sfp, tmp6376
	mulx	%r12, %r12, %r13	# _4552, _7065, _7065
	movq	656(%rsp), %rdx	# %sfp, tmp6377
	mulx	880(%rsp), %r10, %r11	# %sfp, _7216, _7216
	movq	800(%rsp), %rdx	# %sfp, tmp6378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r12, %r10	# _7065, _8276
	adcq	%r13, %r11	# _7065, _8276
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	608(%rsp), %r12, %r13	# %sfp, _4362, _4362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _4573, tmp6379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r12, %r10	# _4362, _8278
	adcq	%r13, %r11	# _4362, _8278
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	784(%rsp), %r12, %r13	# %sfp, _4292, _4292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp6380
	mulx	%rsi, %rsi, %rdi	# _4465, _5644, _5644
	movq	1024(%rsp), %rdx	# %sfp, tmp6381
	mulx	960(%rsp), %r8, %r9	# %sfp, _5684, _5684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r10, %r12	# _8278, _8279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r11, %r13	# _8278, _8279
	addq	%r12, %rsi	# _8279, _8321
	adcq	%r13, %rdi	# _8279, _8321
	addq	%r8, %rsi	# _5684, _8322
	adcq	%r9, %rdi	# _5684, _8322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r8, %r9	# %sfp, _5724, _5724
	movq	992(%rsp), %rdx	# %sfp, tmp6382
	mulx	1088(%rsp), %rax, %rdx	# %sfp, _5764, _5764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r8, %rsi	# _5724, _8323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm16, %r8	# _4039, _4039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r9, %rdi	# _5724, _8323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm16, %r9	# _4039, _4039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rsi	# _5764, _8324
	adcq	%rdx, %rdi	# _5764, _8324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6383
	mulx	1072(%rsp), %rax, %rdx	# %sfp, _5804, _5804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rsi	# _5804, _8325
	adcq	%rdx, %rdi	# _5804, _8325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp6384
	mulx	%rcx, %rcx, %rbx	# _4520, _5844, _5844
	movq	896(%rsp), %rdx	# %sfp, tmp6385
	mulx	1040(%rsp), %rax, %rdx	# %sfp, _5884, _5884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rsi, %rcx	# _8325, _8326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm18, %rsi	# _4119, _4119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rdi, %rbx	# _8325, _8326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm18, %rdi	# _4119, _4119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rcx, %rax	# _8326, _4293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm4, %rcx	# _4091, c_4093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rbx, %rdx	# _8326, _4293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm4, %rbx	# _4091, c_4093
	shrdq	$50, %rbx, %rcx	#, c_4093, c_4093
	shrq	$50, %rbx	#, c_4093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	addq	%rcx, %rax	# c_4093, _4293
	adcq	%rbx, %rdx	# c_4093, _4293
	movq	%rax, %r10	# _4293, _4104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _4119
	andq	%r15, %rdi	#, _4119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	shrdq	$50, %rdx, %rax	#, c_4106, c_4106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rdx, %r11	# _4293, _4104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movl	$113, %edx	#, tmp6388
	mulx	%rax, %rcx, %rbx	# c_4106, _750, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	movq	%r10, %rax	# _4104, _4104
	movq	%r11, %rdx	# _4104, _4104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	addq	%rcx, %rsi	# _750, _751
	adcq	%rbx, %rdi	# _750, _751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rsi, %rcx	# _751, _3930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %r8	# tmp3706, _4039
	andq	%r15, %r9	#, _4039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdi, %rbx	# _751, _3930
	shrdq	$50, %rdi, %rcx	#, _3930, _3930
	shrq	$50, %rbx	#, _3930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rcx	# _4045, _3931
	adcq	%r9, %rbx	# _4045, _3931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rsi	# tmp3706, _751
	andq	%r15, %rdi	#, _751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %r8	# _3931, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rsi, %xmm0	# _751, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm14, %rsi	# _4052, _4052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rbx, %r8	#, _3947, _3947
	movq	%rbx, %r9	# _3931, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _751, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _4052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %r9	#, _3947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm14, %rdi	# _4052, _4052
	andq	%r15, %rdi	#, _4052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rsi	# _3947, _3948
	adcq	%r9, %rdi	# _3947, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _3931
	andq	%r15, %rbx	#, _3931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rsi, %r8	# _3948, _3964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rcx, %xmm12	# _3931, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm10, %rcx	# _4065, _4065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdi, %r8	#, _3964, _3964
	movq	%rdi, %r9	# _3948, _3964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm12, %xmm12	#, _3931, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rcx	# tmp3706, _4065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %r9	#, _3964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm10, %rbx	# _4065, _4065
	andq	%r15, %rbx	#, _4065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rcx	# _3964, _3965
	adcq	%r9, %rbx	# _3964, _3965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rsi	# tmp3706, _3948
	andq	%r15, %rdi	#, _3948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %r8	# _3965, _3981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rsi, %xmm30	# _3948, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm8, %rsi	# _4078, _4078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rbx, %r8	#, _3981, _3981
	movq	%rbx, %r9	# _3965, _3981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm30, %xmm30	#, _3948, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp3706, _4078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %r9	#, _3981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm8, %rdi	# _4078, _4078
	andq	%r15, %rdi	#, _4078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rsi	# _3981, _3982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm4, %r8	# _4091, _4091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%r9, %rdi	# _3981, _3982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _3965
	andq	%r15, %rbx	#, _3965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %r8	# tmp3706, _4091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rcx, %xmm29	# _3965, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rsi, %rcx	# _3982, _3998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm4, %r9	# _4091, _4091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdi, %rcx	#, _3998, _3998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm29, %xmm29	#, _3965, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdi, %rbx	# _3982, _3998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r15, %r9	#, _4091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rbx	#, _3998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rcx	# _4097, _3999
	adcq	%r9, %rbx	# _4097, _3999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rsi	# tmp3706, _3982
	andq	%r15, %rdi	#, _3982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rax	# tmp3706, _4104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rsi, %xmm31	# _3982, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %rsi	# _3999, _4015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r15, %rdx	#, _4104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rbx, %rsi	#, _4015, _4015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm31, %xmm31	#, _3982, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rbx, %rdi	# _3999, _4015
	shrq	$50, %rdi	#, _4015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rax, %rsi	# _4110, _4015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:306:     while (remaining_aad >= 64) {
	movq	448(%rsp), %rax	# %sfp, _7411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%rdx, %rdi	# _4110, _4015
	vmovq	%rsi, %xmm27	# _4015, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp3706, _3999
	andq	%r15, %rbx	#, _3999
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:308:         aad += 64;
	addq	$64, 848(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	vpinsrq	$1, %rdi, %xmm27, %xmm27	#, _4015, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	movq	%rcx, 864(%rsp)	# _3999, %sfp
	movq	%rbx, 872(%rsp)	# _3999, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:306:     while (remaining_aad >= 64) {
	cmpq	%rax, 848(%rsp)	# _7411, %sfp
	jne	.L4	#,
	movq	416(%rsp), %rcx	# %sfp, _7393
	movq	544(%rsp), %rax	# %sfp, aad
	movq	488(%rsp), %rdi	# %sfp, remaining_aad
	salq	$6, %rcx	#, _7393
	leaq	64(%rax,%rcx), %rax	#, aad
	andl	$63, %edi	#, remaining_aad
	movq	%rax, 544(%rsp)	# aad, %sfp
.L3:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:311:     while (remaining_aad >= 16) {
	movq	%rdi, %rax	# remaining_aad, remaining_aad
	cmpq	$15, %rdi	#, remaining_aad
	jbe	.L5	#,
	movq	544(%rsp), %rax	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	856(%rsp), %r8	# %sfp, r2
	movq	%rdi, %r11	# remaining_aad, remaining_aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovdqa	.LC10(%rip), %xmm6	#, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:311:     while (remaining_aad >= 16) {
	movq	%rax, %r10	# aad, aad
	addq	%rdi, %rax	# remaining_aad, _7375
	movq	%rax, 960(%rsp)	# _7375, %sfp
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	(%r10), %rax	# MEM <unsigned long> [(char * {ref-all})aad_2746], _n
	movq	8(%r10), %rdx	# MEM <unsigned long> [(char * {ref-all})aad_2746 + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm6, %rcx	# tmp4153, _773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm0, %rsi	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpextrq	$1, %xmm6, %rbx	# tmp4153, _773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpextrq	$1, %xmm0, %rdi	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm29, %r9	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	%r10, 928(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%rax, %rcx	# _n, _773
	andq	%rdx, %rbx	# _n, _773
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rax, %r14	# _n, _776
	movq	%rdx, %r15	# _n, _776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rsi, %rcx	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm6, %rsi	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdx, %rax	# _780, _780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rdi, %rbx	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdx, %r14	#, _776, _776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm6, %rdi	# tmp4153,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm29, %r10	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %r15	#, _776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rsi, %r14	# tmp4153, _777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rcx, %rsi	# a0, _787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rdi, %r15	#, _777
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rbx, %rsi	#, _787, _787
	movq	%rbx, %rdi	# a0, _787
	shrq	$50, %rdi	#, _787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rsi, %r14	# _787, _4254
	vmovq	%xmm12, %rsi	# acc$16, acc$16
	adcq	%rdi, %r15	# _787, _4254
	addq	%rsi, %r14	# acc$16, a1
	vpextrq	$1, %xmm12, %rdi	# acc$16, acc$16
	adcq	%rdi, %r15	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm6, %rsi	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rax	#, _780
	xorl	%edx, %edx	# _780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rsi, %rcx	# tmp4153, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	$268435456, %rax	#, _4274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r14, %rsi	# a1, _790
	movq	%r15, %rdi	# a1, _790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	$0, %rdx	#, _4274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %r15, %rsi	#, _790, _790
	shrq	$50, %rdi	#, _790
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rsi, %rax	# _790, _4264
	vmovq	%xmm30, %rsi	# acc$32, acc$32
	adcq	%rdi, %rdx	# _790, _4264
	addq	%rsi, %rax	# acc$32, a2
	vpextrq	$1, %xmm30, %rdi	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm6, %rsi	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rdi, %rdx	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rsi, %r14	# tmp4153, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %rsi	# a2, _793
	movq	%rdx, %rdi	# a2, _793
	shrdq	$50, %rdx, %rsi	#, _793, _793
	shrq	$50, %rdi	#, _793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%r9, %rsi	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm6, %r9	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%r10, %rdi	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rsi, %r12	# a3, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rax, %r9	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdi, %r13	# a3, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm31, %rax	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdi, %r12	#, _796, _796
	shrq	$50, %r13	#, _796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %r12	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %r13	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rax, %rsi	# tmp4153, a3
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rdx, %rdi	#, a3
	vmovq	%rsi, %xmm16	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r12, %rsi	# a4, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdi, %xmm16, %xmm16	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r13, %rdi	# a4, _799
	shrdq	$50, %r13, %rsi	#, _799, _799
	shrq	$50, %rdi	#, _799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	addq	864(%rsp), %rsi	# %sfp, a5
	adcq	872(%rsp), %rdi	# %sfp, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rax, %r12	# tmp4153, a4
	andq	%rdx, %r13	#, a4
	vmovq	%r12, %xmm14	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rsi, %r12	# a5, _802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r13, %xmm14, %xmm14	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdi, %r12	#, _802, _802
	movq	%rdi, %r13	# a5, _802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm27, %rax	# acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %r13	#, _802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm27, %rdx	# acc$96, acc$96
	addq	%r12, %rax	# _802, acc$96
	adcq	%r13, %rdx	# _802, acc$96
	vmovq	%rax, %xmm12	# acc$96, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, acc$96, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rax, %rsi	# tmp4153, a5
	andq	%rdx, %rdi	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp6444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%rsi, %xmm2	# a5, a5
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	mulx	%rcx, %rax, %rdx	# a0, _p0, _p0
	vmovq	%rax, %xmm10	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp6445
	mulx	%rcx, %r12, %r13	# a0, _806, _806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp6446
	mulx	%r14, %rsi, %rdi	# a1, _807, _807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	%r12, %rax	# _806, _806
	movq	%r13, %rdx	# _806, _806
	addq	%rsi, %rax	# _807, _806
	adcq	%rdi, %rdx	# _807, _806
	vmovq	%rax, %xmm8	# _806, _p1
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _806, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r8, %rdx	# r2, r2
	mulx	%rcx, %rcx, %rbx	# a0, _809, _809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp6449
	mulx	%r14, %r12, %r13	# a1, _810, _810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp6450
	mulx	%r9, %rsi, %rdi	# a2, _812, _812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r8, %rdx	# r2, r2
	mulx	%r14, %r14, %r15	# a1, _814, _814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp6452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rcx, %r12	# _809, _811
	adcq	%rbx, %r13	# _809, _811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	mulx	%r9, %rcx, %rbx	# a2, _815, _815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm16, %rdx	# a3, tmp6453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%r12, %rsi	# _811, _p2
	adcq	%r13, %rdi	# _811, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%r14, %rcx	# _814, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	832(%rsp), %r14	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	adcq	%r15, %rbx	# _814, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	mulx	%r14, %r12, %r13	# r0, _817, _817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r9, %rdx	# a2, tmp8756
	mulx	%r8, %r9, %r10	# r2, _819, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm16, %rdx	# a3, tmp6455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%r12, %rcx	# _817, _816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	816(%rsp), %r12	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	adcq	%r13, %rbx	# _817, _816
	vmovq	%rcx, %xmm0	# _816, _p3
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _816, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	mulx	%r12, %rcx, %rbx	# r1, _820, _820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm14, %rdx	# a4, tmp6456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rcx, %r9	# _820, _819
	adcq	%rbx, %r10	# _820, _819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	mulx	%r14, %rcx, %rbx	# r0, _822, _822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%r9, %xmm3	# _819, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %r9	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vpinsrq	$1, %r10, %xmm3, %xmm3	#, _819, _821, _821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm6, %r10	# tmp4153,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm3, %rax	# _821, _821
	vpextrq	$1, %xmm3, %rdx	# _821, _821
	addq	%rax, %rcx	# _821, _p4
	adcq	%rdx, %rbx	# _821, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm16, %rdx	# a3, tmp6457
	mulx	%r8, %rax, %rdx	# r2, _824, _824
	vmovq	%rax, %xmm5	# _824, _824
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _824, _824, _824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm14, %rdx	# a4, tmp6458
	mulx	%r12, %r14, %r15	# r1, _825, _825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %rax	# _824, _824
	vpextrq	$1, %xmm5, %rdx	# _824, _824
	addq	%r14, %rax	# _825, _824
	adcq	%r15, %rdx	# _825, _824
	vmovq	%rax, %xmm3	# _824, _826
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _824, _826, _826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp6459
	mulx	832(%rsp), %r14, %r15	# %sfp, _827, _827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm3, %rax	# _826, _826
	vpextrq	$1, %xmm3, %rdx	# _826, _826
	addq	%r14, %rax	# _827, _826
	adcq	%r15, %rdx	# _827, _826
	vmovq	%rax, %xmm3	# _826, _p5
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _826, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm14, %rdx	# a4, tmp6460
	mulx	%r8, %r14, %r15	# r2, _829, _829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp6461
	mulx	%r12, %r12, %r13	# r1, _830, _830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm12, %rdx	# a6, tmp6462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r14, %r12	# _829, _831
	adcq	%r15, %r13	# _829, _831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rax	# _831, _831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	mulx	832(%rsp), %r14, %r15	# %sfp, _832, _832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r13, %rdx	# _831, _831
	addq	%r14, %rax	# _832, _831
	adcq	%r15, %rdx	# _832, _831
	vmovq	%rax, %xmm14	# _831, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vmovq	%xmm10, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _831, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %rdx	# a5, tmp6464
	mulx	%r8, %r14, %r15	# r2, _834, _834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm12, %rdx	# a6, tmp6465
	mulx	%r9, %r12, %r13	# r1, _835, _835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vpextrq	$1, %xmm10, %rdx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm6, %r9	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%r14, %r12	# _834, _p7_836
	adcq	%r15, %r13	# _834, _p7_836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	movq	%r12, %r14	# _p7_836, tmp4199
	movq	%r13, %r15	# _p7_836,
	salq	$3, %r14	#, tmp4199
	shldq	$3, %r12, %r15	#, tmp4199,
	subq	%r12, %r14	# _p7_836, tmp4200
	sbbq	%r13, %r15	# _p7_836,
	shldq	$4, %r14, %r15	#, tmp4201,
	salq	$4, %r14	#, tmp4201
	addq	%r12, %r14	# _p7_836, _838
	adcq	%r13, %r15	# _p7_836, _838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	addq	%rax, %r14	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm8, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	adcq	%rdx, %r15	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm12, %rdx	# a6, tmp6469
	mulx	528(%rsp), %r12, %r13	# %sfp, _840, _840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm8, %rdx	# _p1, _p1
	addq	%rax, %r12	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r14, %rax	# _p0, _842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	adcq	%rdx, %r13	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrdq	$50, %r15, %rax	#, _842, _842
	movq	%r15, %rdx	# _p0, _842
	shrq	$50, %rdx	#, _842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%rax, %r12	# _842, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	adcq	%rdx, %r13	# _842, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rax, %r14	# tmp4153, a0
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r12, %rax	# _p1, _845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rdx, %r15	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %r13, %rax	#, _845, _845
	movq	%r13, %rdx	# _p1, _845
	shrq	$50, %rdx	#, _845
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %rsi	# _845, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %rdi	# _845, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rax, %r12	# tmp4153, _p1
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rdx, %r13	#, _p1
	vmovq	%r12, %xmm8	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rsi, %r12	# _p2, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r13, %xmm8, %xmm8	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %rdi, %r12	#, _848, _848
	movq	%rdi, %r13	# _p2, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm0, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrq	$50, %r13	#, _848
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm0, %rdx	# _p3, _p3
	addq	%r12, %rax	# _848, _p3
	adcq	%r13, %rdx	# _848, _p3
	vmovq	%rax, %xmm4	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rax, %rsi	# tmp4153, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm4, %r13	# _p3, _851
	vmovq	%xmm4, %r12	# _p3, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rdx, %rdi	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r13, %r12	#, _851, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm4, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrq	$50, %r13	#, _851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%r12, %rcx	# _851, _p4
	adcq	%r13, %rbx	# _851, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rcx, %r12	# _p4, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r9, %rax	# tmp4153, _p3
	andq	%r10, %rdx	#, _p3
	vmovq	%rax, %xmm4	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rbx, %r13	# _p4, _854
	shrdq	$50, %rbx, %r12	#, _854, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm3, %rax	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrq	$50, %r13	#, _854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm3, %rdx	# _p5, _p5
	addq	%rax, %r12	# _p5, _p5
	adcq	%rdx, %r13	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r12, %rax	# _p5, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%r9, %rcx	# tmp4153, a4
	andq	%rdx, %rbx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %r13, %rax	#, _857, _857
	movq	%r13, %rdx	# _p5, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm14, %r9	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %rdx	#, _857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpextrq	$1, %xmm14, %r10	# _p6, _p6
	addq	%rax, %r9	# _857, _p6
	adcq	%rdx, %r10	# _857, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rax, %r12	# tmp4153, a5
	andq	%rdx, %r13	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	%r9, %rax	# _p6, _860
	movq	%r10, %rdx	# _p6, _860
	shrdq	$50, %rdx, %rax	#, _860, _860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	%rax, %rdx	# _860, tmp6491
	movl	$113, %eax	#, tmp6492
	mulx	%rax, %rax, %rdx	# tmp6492, _861, _861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	addq	%r14, %rax	# a0, _861
	adcq	%r15, %rdx	# a0, _861
	vmovq	%rax, %xmm0	# _861, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _861, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%rax, %r9	# tmp4153, _p6
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm0, %r15	# a0, _864
	vmovq	%xmm0, %r14	# a0, _864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%rdx, %r10	#, _p6
	vmovq	%r9, %xmm5	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r15, %r14	#, _864, _864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm8, %r9	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vpinsrq	$1, %r10, %xmm5, %xmm5	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r15	#, _864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r9, %r14	# a1, a1
	vpextrq	$1, %xmm8, %r10	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm0, %r9	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	adcq	%r10, %r15	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm0, %r10	# a0, a0
	andq	%rax, %r9	# tmp4153, a0
	andq	%rdx, %r10	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%r9, %xmm0	# a0, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r14, %r9	# a1, _867
	shrdq	$50, %r15, %r9	#, _867, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %r10, %xmm0, %xmm0	#, a0, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r15, %r10	# a1, _867
	shrq	$50, %r10	#, _867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r9, %rsi	# _867, a2
	adcq	%r10, %rdi	# _867, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rax, %r14	# tmp4153, a1
	andq	%rdx, %r15	#, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:313:         aad += 16;
	movq	928(%rsp), %r10	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%r14, %xmm12	# a1, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rsi, %r14	# a2, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %rdi, %r14	#, _870, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %r15, %xmm12, %xmm12	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rdi, %r15	# a2, _870
	shrq	$50, %r15	#, _870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm4, %rdx	# a3, a3
	addq	%rax, %r14	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm6, %rax	# tmp4153, tmp4153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdx, %r15	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153,
	andq	%rax, %rsi	# tmp4153, a2
	andq	%rdx, %rdi	#, a2
	vmovq	%rsi, %xmm30	# a2, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r14, %rsi	# a3, _873
	shrdq	$50, %r15, %rsi	#, _873, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm30, %xmm30	#, a2, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r15, %rdi	# a3, _873
	shrq	$50, %rdi	#, _873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rsi, %rcx	# _873, a4
	adcq	%rdi, %rbx	# _873, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rax, %r14	# tmp4153, a3
	andq	%rdx, %r15	#, a3
	vmovq	%r14, %xmm29	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rcx, %r14	# a4, _876
	shrdq	$50, %rbx, %r14	#, _876, _876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %r15, %xmm29, %xmm29	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rbx, %r15	# a4, _876
	shrq	$50, %r15	#, _876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%r14, %r12	# _876, a5
	adcq	%r15, %r13	# _876, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r12, %r14	# a5, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rax, %rcx	# tmp4153, a4
	andq	%rdx, %rbx	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm5, %rax	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%r13, %r15	# a5, _879
	shrdq	$50, %r13, %r14	#, _879, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm5, %rdx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %r15	#, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %r14	# a6, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm6, %rax	# tmp4153, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%rdx, %r15	# a6, _879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r12, %rax	# a5, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%rcx, %xmm31	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:313:         aad += 16;
	addq	$16, %r10	#, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, 864(%rsp)	# acc$80, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:311:     while (remaining_aad >= 16) {
	movq	960(%rsp), %rax	# %sfp, remaining_aad_7365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm6, %rdx	# tmp4153, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%r14, %xmm27	# _879, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r13, %rdx	# a5, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rbx, %xmm31, %xmm31	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %r15, %xmm27, %xmm27	#, _879, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:311:     while (remaining_aad >= 16) {
	subq	%r10, %rax	# aad, remaining_aad_7365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, 872(%rsp)	# acc$80, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:311:     while (remaining_aad >= 16) {
	cmpq	$15, %rax	#, remaining_aad_7365
	ja	.L6	#,
	movq	544(%rsp), %rbx	# %sfp, aad
	movq	%r11, %rdi	# remaining_aad, remaining_aad
	movq	%r11, %rax	# remaining_aad, remaining_aad
	andq	$-16, %rdi	#, remaining_aad
	andl	$15, %eax	#, remaining_aad
	addq	%rdi, %rbx	# remaining_aad, aad
	movq	%rbx, 544(%rsp)	# aad, %sfp
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:316:     if (remaining_aad > 0) {
	testq	%rax, %rax	# remaining_aad
	jne	.L79	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:326:     while (remaining_ptxt >= 512) {
	cmpq	$511, 496(%rsp)	#, %sfp
	jbe	.L80	#,
.L18:
	movq	496(%rsp), %rdx	# %sfp, _7625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	movl	$1797285236, %r9d	#, tmp3631
	movq	16(%rbp), %rdi	# out, tmp8721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	xorl	%r15d, %r15d	#
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	592(%rsp), %ymm7	# %sfp, tmp4338
	movq	16(%rbp), %rax	# out, tmp8722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$1, %r10d	#, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movabsq	$1125899906842623, %r14	#, tmp4546
	vpbroadcastd	596(%rsp), %ymm26	# %sfp, tmp4337
	shrq	$9, %rdx	#, _7625
	vmovdqa64	864(%rsp), %xmm28	# %sfp, acc$80
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm7, 352(%rsp)	# tmp4338, %sfp
	leaq	-1(%rdx), %rcx	#, _3510
	vpbroadcastd	588(%rsp), %ymm7	# %sfp, tmp4339
	leaq	512(%rax), %r8	#, ivtmp.438
	salq	$9, %rcx	#, _3510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movq	%r8, 848(%rsp)	# ivtmp.438, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%r8, %r11	# ivtmp.438, ivtmp.438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm7, 320(%rsp)	# tmp4339, %sfp
	leaq	1024(%rdi,%rcx), %rsi	#, _3620
	vpbroadcastd	584(%rsp), %ymm7	# %sfp, tmp4340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movq	600(%rsp), %rdi	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rsi, 32(%rsp)	# _3620, %sfp
	leaq	-1(%rdx), %rsi	#, _3520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm7, 288(%rsp)	# tmp4340, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rdi, %r8	# plaintext, plaintext
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	580(%rsp), %ymm7	# %sfp, tmp4341
	vmovdqa	%ymm7, 256(%rsp)	# tmp4341, %sfp
	vpbroadcastd	576(%rsp), %ymm7	# %sfp, tmp4342
	vmovdqa	%ymm7, 224(%rsp)	# tmp4342, %sfp
	vpbroadcastd	524(%rsp), %ymm7	# %sfp, tmp4343
	vmovdqa	%ymm7, 192(%rsp)	# tmp4343, %sfp
	vpbroadcastd	520(%rsp), %ymm7	# %sfp, tmp4344
	vmovdqa	%ymm7, 160(%rsp)	# tmp4344, %sfp
	vpbroadcastd	516(%rsp), %ymm7	# %sfp, tmp4345
	vmovdqa	%ymm7, 128(%rsp)	# tmp4345, %sfp
	vpbroadcastd	512(%rsp), %ymm7	# %sfp, tmp4346
	vmovdqa	%ymm7, 96(%rsp)	# tmp4346, %sfp
	vpbroadcastd	508(%rsp), %ymm7	# %sfp, tmp4347
	vmovdqa	%ymm7, 64(%rsp)	# tmp4347, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vpbroadcastd	%r9d, %ymm7	# tmp3631, tmp3630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	movl	$2036477234, %r9d	#, tmp3634
	vpbroadcastd	%r9d, %ymm5	# tmp3634, tmp3633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	movl	$857760878, %r9d	#, tmp3637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	%ymm7, 544(%rsp)	# tmp3630, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vpbroadcastd	%r9d, %ymm7	# tmp3637, tmp3636
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	movl	$1634760805, %r9d	#, tmp3640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	%ymm5, 448(%rsp)	# tmp3633, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vpbroadcastd	%r9d, %ymm5	# tmp3640, tmp3639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	%ymm7, 416(%rsp)	# tmp3636, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	%ymm5, 384(%rsp)	# tmp3639, %sfp
.L16:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	%r10d, %ymm1	# c12, _1044
	movq	848(%rsp), %rax	# %sfp, ivtmp.438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	.LC4(%rip), %ymm1, %ymm5	#, _1044, _1046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:86:     __m256i x4 = c4v; __m256i x5 = c5v; __m256i x6 = c6v; __m256i x7 = c7v; 
	vmovdqa64	%ymm26, %ymm3	# tmp4337, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:88:     __m256i x12 = ctr; __m256i x13 = c13v; __m256i x14 = c14v; __m256i x15 = c15v; 
	vmovdqa	64(%rsp), %ymm4	# %sfp, x15
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:88:     __m256i x12 = ctr; __m256i x13 = c13v; __m256i x14 = c14v; __m256i x15 = c15v; 
	vmovdqa	96(%rsp), %ymm1	# %sfp, x14
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa32	%ymm26, 928(%rsp)	# tmp4337, %sfp
	subq	$512, %rax	#, ivtmp.430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm5, 960(%rsp)	# _1046, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm5, %ymm8	# _1046, x12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:87:     __m256i x8 = c8v; __m256i x9 = c9v; __m256i x10 = c10v; __m256i x11 = c11v; 
	vmovdqa64	160(%rsp), %ymm25	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:88:     __m256i x12 = ctr; __m256i x13 = c13v; __m256i x14 = c14v; __m256i x15 = c15v; 
	vmovdqa	128(%rsp), %ymm5	# %sfp, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:87:     __m256i x8 = c8v; __m256i x9 = c9v; __m256i x10 = c10v; __m256i x11 = c11v; 
	vmovdqa	192(%rsp), %ymm13	# %sfp, x10
	movq	%rax, 864(%rsp)	# ivtmp.430, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$10, %eax	#, ivtmp_8172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:87:     __m256i x8 = c8v; __m256i x9 = c9v; __m256i x10 = c10v; __m256i x11 = c11v; 
	vmovdqa64	224(%rsp), %ymm23	# %sfp, x9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:87:     __m256i x8 = c8v; __m256i x9 = c9v; __m256i x10 = c10v; __m256i x11 = c11v; 
	vmovdqa64	256(%rsp), %ymm17	# %sfp, x8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:86:     __m256i x4 = c4v; __m256i x5 = c5v; __m256i x6 = c6v; __m256i x7 = c7v; 
	vmovdqa	288(%rsp), %ymm6	# %sfp, x7
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:86:     __m256i x4 = c4v; __m256i x5 = c5v; __m256i x6 = c6v; __m256i x7 = c7v; 
	vmovdqa	320(%rsp), %ymm2	# %sfp, x6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:86:     __m256i x4 = c4v; __m256i x5 = c5v; __m256i x6 = c6v; __m256i x7 = c7v; 
	vmovdqa	352(%rsp), %ymm7	# %sfp, x5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa64	544(%rsp), %ymm21	# %sfp, x3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	448(%rsp), %ymm10	# %sfp, x2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa64	416(%rsp), %ymm19	# %sfp, x1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:85:     __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
	vmovdqa	384(%rsp), %ymm15	# %sfp, x0
	.p2align 4
	.p2align 3
.L14:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm14	# x4, x0, _1641
	vpaddd	%ymm7, %ymm19, %ymm18	# x5, x1, _1589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm8, %ymm8	# _1641, x12, _1645
	vpxorq	%ymm18, %ymm5, %ymm5	# _1589, x13, _1593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm21, %ymm20	# x7, x3, _1485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm8, %ymm9	#, _1645, tmp4353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm8, %ymm8	#, _1645, tmp4354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm20, %ymm4, %ymm4	# _1485, x15, _1489
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm8, %ymm8	# tmp4353, tmp4354, _1651
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm17, %ymm16	# _1651, x8, _1655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1655, x4, _1658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm9	#, _1658, tmp4356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1658, tmp4357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm3, %ymm3	# tmp4356, tmp4357, _1664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _1664, _1641, _1666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm8, %ymm8	# _1666, _1651, _1669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm8, %ymm9	#, _1669, tmp4359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm8, %ymm8	#, _1669, tmp4360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm8, %ymm8	# tmp4359, tmp4360, _1675
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm16, %ymm16	# _1675, _1655, _1678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm3, %ymm3	# _1678, _1664, _1681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm9	#, _1681, tmp4362
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1681, tmp4363
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm3, %ymm3	# tmp4362, tmp4363, _1687
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm5, %ymm9	#, _1593, tmp4365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm5, %ymm5	#, _1593, tmp4366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm5, %ymm5	# tmp4365, tmp4366, _1599
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm23, %ymm22	# _1599, x9, _1603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm22, %ymm7, %ymm7	# _1603, x5, _1606
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm9	#, _1606, tmp4368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1606, tmp4369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm7, %ymm7	# tmp4368, tmp4369, _1612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm18, %ymm18	# _1612, _1589, _1614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm5, %ymm5	# _1614, _1599, _1617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm5, %ymm9	#, _1617, tmp4371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm5, %ymm5	#, _1617, tmp4372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm5, %ymm5	# tmp4371, tmp4372, _1623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm22, %ymm22	# _1623, _1603, _1626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm22, %ymm7, %ymm7	# _1626, _1612, _1629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm9	#, _1629, tmp4374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1629, tmp4375
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm9, %ymm7, %ymm7	# tmp4374, tmp4375, _1635
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm10, %ymm9	# x6, x2, _1537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _1537, x14, _1541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1635, _1666, _1433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm1, %ymm10	#, _1541, tmp4377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm1, %ymm23	#, _1541, tmp4378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm10, %ymm23, %ymm23	# tmp4377, tmp4378, _1547
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm23, %ymm13, %ymm11	# _1547, x10, _1551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm2, %ymm2	# _1551, x6, _1554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm1	#, _1554, tmp4380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1554, tmp4381
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm2, %ymm2	# tmp4380, tmp4381, _1560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# _1560, _1537, _1562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm23, %ymm23	# _1562, _1547, _1565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm23, %ymm1	#, _1565, tmp4383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm23, %ymm23	#, _1565, tmp4384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm23, %ymm23	# tmp4383, tmp4384, _1571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm23, %ymm11, %ymm11	# _1571, _1551, _1574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm2, %ymm2	# _1574, _1560, _1577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm1	#, _1577, tmp4386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _1577, tmp4387
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm2, %ymm2	# tmp4386, tmp4387, _1583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm1	#, _1489, tmp4389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1489, tmp4390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm18, %ymm18	# _1583, _1614, _1381
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm4, %ymm4	# tmp4389, tmp4390, _1495
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm8, %ymm8	# _1381, _1675, _1385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm25, %ymm24	# _1495, x11, _1499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm24, %ymm6, %ymm6	# _1499, x7, _1502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm6, %ymm10	#, _1502, tmp4392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm6, %ymm1	#, _1502, tmp4393
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm10, %ymm1, %ymm1	# tmp4392, tmp4393, _1508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm20, %ymm20	# _1508, _1485, _1510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm20, %ymm4, %ymm4	# _1510, _1495, _1513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm20, %ymm20	# _1687, _1510, _1277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm6	#, _1513, tmp4395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1513, tmp4396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm20, %ymm23, %ymm23	# _1277, _1571, _1281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp4395, tmp4396, _1519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm24, %ymm24	# _1519, _1499, _1522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1433, _1519, _1437
	vpxorq	%ymm24, %ymm1, %ymm1	# _1522, _1508, _1525
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm6	#, _1525, tmp4398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1525, tmp4399
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm1, %ymm1	# tmp4398, tmp4399, _1531
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm4, %ymm6	#, _1437, tmp4401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm4, %ymm4	#, _1437, tmp4402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm9, %ymm9	# _1531, _1562, _1329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp4401, tmp4402, _1443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm5, %ymm5	# _1329, _1623, _1333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm11, %ymm11	# _1443, _1574, _1447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _1447, _1635, _1450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm6	#, _1450, tmp4404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _1450, tmp4405
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm7, %ymm7	# tmp4404, tmp4405, _1456
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# _1456, _1433, _1458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm4, %ymm4	# _1458, _1443, _1461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm14, %ymm15	# _1458, x0
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm4, %ymm6	#, _1461, tmp4407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm4, %ymm4	#, _1461, tmp4408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp4407, tmp4408, x15
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm11, %ymm11	# x15, _1447, _1470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _1470, _1456, _1473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm11, %ymm13	# _1470, x10
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm6	#, _1473, tmp4410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _1473, tmp4411
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm7, %ymm7	# tmp4410, tmp4411, x5
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm8, %ymm6	#, _1385, tmp4413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm8, %ymm8	#, _1385, tmp4414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm8, %ymm8	# tmp4413, tmp4414, _1391
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm24, %ymm24	# _1391, _1522, _1395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm24, %ymm2, %ymm2	# _1395, _1583, _1398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm6	#, _1398, tmp4416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1398, tmp4417
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm2, %ymm2	# tmp4416, tmp4417, _1404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm18, %ymm18	# _1404, _1381, _1406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm8, %ymm8	# _1406, _1391, _1409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm18, %ymm19	# _1406, x1
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm8, %ymm6	#, _1409, tmp4419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm8, %ymm8	#, _1409, tmp4420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm8, %ymm8	# tmp4419, tmp4420, x12
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm24, %ymm24	# x12, _1395, _1418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm24, %ymm2, %ymm2	# _1418, _1404, _1421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm24, %ymm25	# _1418, x11
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm6	#, _1421, tmp4422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _1421, tmp4423
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm2, %ymm2	# tmp4422, tmp4423, x6
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm5, %ymm6	#, _1333, tmp4425
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm5, %ymm5	#, _1333, tmp4426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm5, %ymm5	# tmp4425, tmp4426, _1339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm16, %ymm16	# _1339, _1678, _1343
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm1, %ymm1	# _1343, _1531, _1346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm10	#, _1346, tmp4428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm6	#, _1346, tmp4429
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm10, %ymm6, %ymm6	# tmp4428, tmp4429, _1352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# _1352, _1329, _1354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm5, %ymm5	# _1354, _1339, _1357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm9, %ymm10	# _1354, x2
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm5, %ymm1	#, _1357, tmp4431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm5, %ymm5	#, _1357, tmp4432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm5, %ymm5	# tmp4431, tmp4432, x13
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm16, %ymm16	# x13, _1343, _1366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm6, %ymm6	# _1366, _1352, _1369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm16, %ymm17	# _1366, x8
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm6, %ymm1	#, _1369, tmp4434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm6, %ymm6	#, _1369, tmp4435
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm6, %ymm6	# tmp4434, tmp4435, x7
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$16, %ymm23, %ymm1	#, _1281, tmp4437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$16, %ymm23, %ymm23	#, _1281, tmp4438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm23, %ymm1	# tmp4437, tmp4438, _1287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm22, %ymm22	# _1287, _1626, _1291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm22, %ymm3, %ymm3	# _1291, _1687, _1294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm21	#, _1294, tmp4440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1294, tmp4441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm21, %ymm3, %ymm3	# tmp4440, tmp4441, _1300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm20, %ymm20	# _1300, _1277, _1302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm20, %ymm1, %ymm1	# _1302, _1287, _1305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm20, %ymm21	# _1302, x3
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$24, %ymm1, %ymm23	#, _1305, tmp4443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$8, %ymm1, %ymm1	#, _1305, tmp4444
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm1, %ymm1	# tmp4443, tmp4444, x14
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm22, %ymm22	# x14, _1291, _1314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm22, %ymm3, %ymm3	# _1314, _1300, _1317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm22, %ymm23	# _1314, x9
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm26	#, _1317, tmp4446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1317, tmp4447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm26, %ymm3, %ymm3	# tmp4446, tmp4447, x4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:52:     for (int i = 0; i < 10; i++) {
	subl	$1, %eax	#, ivtmp_8172
	jne	.L14	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa32	928(%rsp), %ymm26	# %sfp, tmp4337
	vpaddd	416(%rsp), %ymm18, %ymm18	# %sfp, _1406, _1057
	vpaddd	384(%rsp), %ymm14, %ymm10	# %sfp, _1458, _1053
	vpaddd	352(%rsp), %ymm7, %ymm7	# %sfp, x5, _1073
	vpaddd	288(%rsp), %ymm6, %ymm6	# %sfp, x7, _1081
	vpaddd	544(%rsp), %ymm20, %ymm20	# %sfp, _1302, _1065
	vpaddd	%ymm3, %ymm26, %ymm3	# x4, tmp4337, _1069
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm18, %ymm10, %ymm13	# _1057, _1053, tmp4456
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	448(%rsp), %ymm9, %ymm9	# %sfp, _1354, _1061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	movq	848(%rsp), %rax	# %sfp, ivtmp.438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm3, %ymm15	# _1073, _1069, tmp4470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm18, %ymm10, %ymm10	# _1057, _1053, tmp4457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	320(%rsp), %ymm2, %ymm2	# %sfp, x6, _1077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm7, %ymm3, %ymm3	# _1073, _1069, tmp4471
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm20, %ymm9, %ymm14	# _1065, _1061, tmp4466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm20, %ymm9, %ymm9	# _1065, _1061, tmp4467
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm6, %ymm2, %ymm7	# _1081, _1077, tmp4474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm6, %ymm2, %ymm2	# _1081, _1077, tmp4475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm14, %ymm13, %ymm6	# tmp4466, tmp4456, tmp4476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm14, %ymm13, %ymm14	# tmp4466, tmp4456, tmp4477
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm9, %ymm10, %ymm13	# tmp4467, tmp4457, tmp4478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm9, %ymm10, %ymm9	# tmp4467, tmp4457, tmp4479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm7, %ymm15, %ymm10	# tmp4474, tmp4470, tmp4480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm7, %ymm15, %ymm7	# tmp4474, tmp4470, tmp4481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm2, %ymm3, %ymm15	# tmp4475, tmp4471, tmp4482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm2, %ymm3, %ymm2	# tmp4475, tmp4471, tmp4483
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm10, %ymm6, %ymm3	#, tmp4480, tmp4476, tmp4484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	960(%rsp), %ymm8, %ymm18	# %sfp, x12, _1100
	vpaddd	64(%rsp), %ymm4, %ymm4	# %sfp, x15, _1112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm10, %ymm6, %ymm10	#, tmp4480, tmp4476, tmp4485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	224(%rsp), %ymm22, %ymm22	# %sfp, _1314, _1089
	vpaddd	160(%rsp), %ymm24, %ymm24	# %sfp, _1418, _1097
	vpaddd	96(%rsp), %ymm1, %ymm1	# %sfp, x14, _1108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm7, %ymm14, %ymm6	#, tmp4481, tmp4477, tmp4486
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	192(%rsp), %ymm11, %ymm11	# %sfp, _1470, _1093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm3, %ymm25	# tmp4484, tmp4484
	vperm2i128	$49, %ymm7, %ymm14, %ymm7	#, tmp4481, tmp4477, tmp4487
	vperm2i128	$49, %ymm2, %ymm9, %ymm3	#, tmp4483, tmp4479, tmp4491
	vperm2i128	$32, %ymm15, %ymm13, %ymm14	#, tmp4482, tmp4478, tmp4488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	128(%rsp), %ymm5, %ymm5	# %sfp, x13, _1104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm15, %ymm13, %ymm15	#, tmp4482, tmp4478, tmp4489
	vperm2i128	$32, %ymm2, %ymm9, %ymm13	#, tmp4483, tmp4479, tmp4490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	256(%rsp), %ymm16, %ymm9	# %sfp, _1366, _1085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm5, %ymm18, %ymm8	# _1104, _1100, tmp4502
	vpunpckldq	%ymm24, %ymm11, %ymm16	# _1097, _1093, tmp4498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm5, %ymm18, %ymm5	# _1104, _1100, tmp4503
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm22, %ymm9, %ymm17	# _1089, _1085, tmp4494
	vpunpckldq	%ymm4, %ymm1, %ymm18	# _1112, _1108, tmp4506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm22, %ymm9, %ymm9	# _1089, _1085, tmp4495
	vpunpckhdq	%ymm24, %ymm11, %ymm11	# _1097, _1093, tmp4499
	vpunpckhdq	%ymm4, %ymm1, %ymm1	# _1112, _1108, tmp4507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm16, %ymm17, %ymm4	# tmp4498, tmp4494, tmp4508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm16, %ymm17, %ymm16	# tmp4498, tmp4494, tmp4509
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm11, %ymm9, %ymm17	# tmp4499, tmp4495, tmp4510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm11, %ymm9, %ymm11	# tmp4499, tmp4495, tmp4511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm18, %ymm8, %ymm9	# tmp4506, tmp4502, tmp4512
	vpunpcklqdq	%ymm1, %ymm5, %ymm19	# tmp4507, tmp4503, tmp4514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm18, %ymm8, %ymm8	# tmp4506, tmp4502, tmp4513
	vpunpckhqdq	%ymm1, %ymm5, %ymm1	# tmp4507, tmp4503, tmp4515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm16, %ymm2	# tmp4509, tmp4509
	vperm2i128	$32, %ymm9, %ymm4, %ymm5	#, tmp4512, tmp4508, tmp4516
	vperm2i128	$49, %ymm9, %ymm4, %ymm9	#, tmp4512, tmp4508, tmp4517
	vmovdqa64	%ymm16, %ymm4	# tmp4509, tmp4509
	vmovdqa64	%ymm3, %ymm21	# tmp4491, tmp4491
	vperm2i128	$32, %ymm8, %ymm4, %ymm4	#, tmp4513, tmp4509, tmp4518
	vmovdqa64	%ymm19, %ymm3	# tmp4514, tmp4514
	vperm2i128	$49, %ymm8, %ymm2, %ymm8	#, tmp4513, tmp4509, tmp4519
	vmovdqa64	%ymm17, %ymm2	# tmp4510, tmp4510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	32(%r8), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})plaintext_3187 + 32B], tmp4516, _1201
	vpxorq	64(%r8), %ymm6, %ymm6	# MEM[(const __m256i * {ref-all})plaintext_3187 + 64B], tmp4486, _1206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm3, %ymm2, %ymm2	#, tmp4514, tmp4510, tmp4520
	vmovdqa64	%ymm17, %ymm3	# tmp4510, tmp4510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	96(%r8), %ymm4, %ymm4	# MEM[(const __m256i * {ref-all})plaintext_3187 + 96B], tmp4518, _1211
	vpxorq	128(%r8), %ymm14, %ymm14	# MEM[(const __m256i * {ref-all})plaintext_3187 + 128B], tmp4488, _1216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm2, %ymm16	# tmp4520, tmp4520
	vmovdqa64	%ymm19, %ymm2	# tmp4514, tmp4514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, -480(%rax)	# _1201, MEM[(__m256i * {ref-all})_3590 + -480B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	160(%r8), %ymm16, %ymm16	# MEM[(const __m256i * {ref-all})plaintext_3187 + 160B], tmp4520, _1221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm2, %ymm3, %ymm3	#, tmp4514, tmp4510, tmp4521
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	192(%r8), %ymm13, %ymm13	# MEM[(const __m256i * {ref-all})plaintext_3187 + 192B], tmp4490, _1226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm6, -448(%rax)	# _1206, MEM[(__m256i * {ref-all})_3590 + -448B]
	vmovdqa	%ymm4, -416(%rax)	# _1211, MEM[(__m256i * {ref-all})_3590 + -416B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm3, %ymm17	# tmp4521, tmp4521
	vperm2i128	$32, %ymm1, %ymm11, %ymm3	#, tmp4515, tmp4511, tmp4522
	vperm2i128	$49, %ymm1, %ymm11, %ymm1	#, tmp4515, tmp4511, tmp4523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm14, -384(%rax)	# _1216, MEM[(__m256i * {ref-all})_3590 + -384B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm3, %ymm18	# tmp4522, tmp4522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	(%r8), %ymm25, %ymm3	# MEM[(const __m256i * {ref-all})plaintext_3187], tmp4484, _1196
	vpxorq	224(%r8), %ymm18, %ymm18	# MEM[(const __m256i * {ref-all})plaintext_3187 + 224B], tmp4522, _1231
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm16, -352(%rax)	# _1221, MEM[(__m256i * {ref-all})_3590 + -352B]
	vmovdqa	%ymm3, -512(%rax)	# _1196, MEM[(__m256i * {ref-all})_3590 + -512B]
	vmovdqa	%ymm13, -320(%rax)	# _1226, MEM[(__m256i * {ref-all})_3590 + -320B]
	vmovdqa64	%ymm18, -288(%rax)	# _1231, MEM[(__m256i * {ref-all})_3590 + -288B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	256(%r8), %ymm10, %ymm10	# MEM[(const __m256i * {ref-all})plaintext_3187 + 256B], tmp4485, _1236
	vpxorq	288(%r8), %ymm9, %ymm9	# MEM[(const __m256i * {ref-all})plaintext_3187 + 288B], tmp4517, _1241
	vpxorq	320(%r8), %ymm7, %ymm7	# MEM[(const __m256i * {ref-all})plaintext_3187 + 320B], tmp4487, _1246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movq	%r11, 56(%rsp)	# ivtmp.438, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	352(%r8), %ymm8, %ymm8	# MEM[(const __m256i * {ref-all})plaintext_3187 + 352B], tmp4519, _1251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movq	%rcx, 48(%rsp)	# _3510, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	384(%r8), %ymm15, %ymm15	# MEM[(const __m256i * {ref-all})plaintext_3187 + 384B], tmp4489, _1256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movq	%rsi, 40(%rsp)	# _3520, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	416(%r8), %ymm17, %ymm17	# MEM[(const __m256i * {ref-all})plaintext_3187 + 416B], tmp4521, _1261
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movq	%r8, 480(%rsp)	# plaintext, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	448(%r8), %ymm21, %ymm2	# MEM[(const __m256i * {ref-all})plaintext_3187 + 448B], tmp4491, _1266
	vpxorq	480(%r8), %ymm1, %ymm1	# MEM[(const __m256i * {ref-all})plaintext_3187 + 480B], tmp4523, _1271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movl	%r10d, 504(%rsp)	# c12, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm10, -256(%rax)	# _1236, MEM[(__m256i * {ref-all})_3590 + -256B]
	vmovdqa	%ymm9, -224(%rax)	# _1241, MEM[(__m256i * {ref-all})_3590 + -224B]
	vmovdqa	%ymm7, -192(%rax)	# _1246, MEM[(__m256i * {ref-all})_3590 + -192B]
	vmovdqa	%ymm8, -160(%rax)	# _1251, MEM[(__m256i * {ref-all})_3590 + -160B]
	vmovdqa	%ymm15, -128(%rax)	# _1256, MEM[(__m256i * {ref-all})_3590 + -128B]
	vmovdqa64	%ymm17, -96(%rax)	# _1261, MEM[(__m256i * {ref-all})_3590 + -96B]
	vmovdqa	%ymm2, -64(%rax)	# _1266, MEM[(__m256i * {ref-all})_3590 + -64B]
	vmovdqa	%ymm1, -32(%rax)	# _1271, MEM[(__m256i * {ref-all})_3590 + -32B]
	.p2align 4
	.p2align 3
.L15:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	864(%rsp), %rax	# %sfp, ivtmp.430
	movq	16(%rax), %rcx	# MEM <unsigned long> [(char * {ref-all})_5150 + 16B], _n
	movq	24(%rax), %rbx	# MEM <unsigned long> [(char * {ref-all})_5150 + 24B], _n
	movq	40(%rax), %rsi	# MEM <unsigned long> [(char * {ref-all})_5150 + 40B], _n
	movq	8(%rax), %r9	# MEM <unsigned long> [(char * {ref-all})_5150 + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rcx, %r10	# _n, _3875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rcx, %r12	# _n, _3877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rbx, %rcx	# _3880, _3880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	(%rax), %r8	# MEM <unsigned long> [(char * {ref-all})_5150], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rbx, %r12	#, _3877, _3877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rcx	#, _3880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %r10	# tmp4546, _3875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%ebx, %ebx	# _3880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %r12	# tmp4546, _3878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rcx	#, _3880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rsi, %rdx	# _n, _3893
	movq	%r9, %rdi	# _n, _3857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rbx	#, _3880
	movq	%rcx, 880(%rsp)	# _3880, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	%rax, %rcx	# ivtmp.430, ivtmp.430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r15, %rdx	#, _3893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rbx, 888(%rsp)	# _3880, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	32(%rax), %rbx	# MEM <unsigned long> [(char * {ref-all})_5150 + 32B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rbx, %rax	# _n, _3893
	andq	%r14, %rax	# tmp4546, _3893
	vmovq	%rax, %xmm8	# _3893, _3893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rbx, %rax	# _n, _3895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rsi, %rbx	# _3898, _3898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rsi, %rax	#, _3895, _3895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _3893, _3893, _3893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rsi, %rdx	# _n, _3895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rbx	#, _3898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %rax	# tmp4546, _3895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rdx	#, _3895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%esi, %esi	# _3898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r15, %rdx	#, _3895
	vmovq	%rax, %xmm4	# _3895, _3896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	48(%rcx), %rax	# MEM <unsigned long> [(char * {ref-all})_5150 + 48B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rbx	#, _3898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _3895, _3896, _3896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	56(%rcx), %rdx	# MEM <unsigned long> [(char * {ref-all})_5150 + 56B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rsi	#, _3898
	vmovq	%rbx, %xmm7	# _3898, _3899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%rax, %rbx	# _n, _3911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rsi, %xmm7, %xmm7	#, _3898, _3899, _3899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %rbx	# tmp4546, _3911
	movq	%rdx, %rsi	# _n, _3911
	andq	%r15, %rsi	#, _3911
	vmovq	%rbx, %xmm10	# _3911, _3911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rax, %rbx	# _n, _3913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdx, %rax	# _3916, _3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rdx, %rbx	#, _3913, _3913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpinsrq	$1, %rsi, %xmm10, %xmm10	#, _3911, _3911, _3911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rdx, %rsi	# _n, _3913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rax	#, _3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %rbx	# tmp4546, _3913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rsi	#, _3913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%edx, %edx	# _3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r15, %rsi	#, _3913
	vmovq	%rbx, %xmm6	# _3913, _3914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rax	#, _3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %rsi, %xmm6, %xmm6	#, _3913, _3914, _3914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%r8, %rsi	# _n, _3857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rdx	#, _3916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r15, %rdi	#, _3857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vmovq	%rax, %xmm2	# _3916, _3917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r14, %rsi	# tmp4546, _3857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vmovq	%xmm0, %rax	# acc, acc
	addq	%rax, %rsi	# acc, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _3916, _3917, _3917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%r8, %rax	# _n, _3859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%r9, %r8	# _3862, _3862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vpextrq	$1, %xmm0, %rdx	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rsi, %rcx	# _1705, _3787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	adcq	%rdx, %rdi	# acc, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %r9, %rax	#, _3859, _3859
	movq	%r9, %rdx	# _n, _3859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rdi, %rcx	#, _3787, _3787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rdx	#, _3859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdi, %rbx	# _1705, _3787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r14, %rax	# tmp4546, _3860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rbx	#, _3787
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r15, %rdx	#, _3860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rcx, %rax	# _3787, _8266
	vmovq	%xmm12, %rcx	# acc$16, acc$16
	adcq	%rbx, %rdx	# _3787, _8266
	vpextrq	$1, %xmm12, %rbx	# acc$16, acc$16
	addq	%rcx, %rax	# acc$16, _3788
	adcq	%rbx, %rdx	# acc$16, _3788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %r8	#, _3862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rsi	# tmp4546, _1705
	andq	%r15, %rdi	#, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%r9d, %r9d	# _3862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rax, %rcx	# _3788, _3798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	$268435456, %r8	#, _8264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdx, %rbx	# _3788, _3798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	$0, %r9	#, _8264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rdx, %rcx	#, _3798, _3798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rsi, 960(%rsp)	# _1705, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rbx	#, _3798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rcx, %r8	# _3798, _8265
	vmovq	%xmm30, %rcx	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdi, 968(%rsp)	# _1705, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	%rbx, %r9	# _3798, _8265
	addq	%r8, %rcx	# _8265, acc$32
	vpextrq	$1, %xmm30, %rbx	# acc$32, acc$32
	adcq	%r9, %rbx	# _8265, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rcx, %r8	# acc$32, _3809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3788
	andq	%r15, %rdx	#, _3788
	movq	%rax, 928(%rsp)	# _3788, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rbx, %r8	#, _3809, _3809
	movq	%rbx, %r9	# acc$32, _3809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm29, %rax	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %r9	#, _3809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, 936(%rsp)	# _3788, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rax	# _3809, acc$48
	vpextrq	$1, %xmm29, %rdx	# acc$48, acc$48
	adcq	%r9, %rdx	# _3809, acc$48
	vmovq	%rax, %xmm12	# acc$48, _3810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rcx	# tmp4546, _3799
	andq	%r15, %rbx	#, _3799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, acc$48, _3810, _3810
	vmovq	%xmm31, %rax	# acc$64, acc$64
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm12, %r9	# _3810, _3820
	vmovq	%xmm12, %r8	# _3810, _3820
	shrdq	$50, %r9, %r8	#, _3820, _3820
	shrq	$50, %r9	#, _3820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rax	# _3820, acc$64
	adcq	%r9, %rdx	# _3820, acc$64
	vmovq	%rax, %xmm0	# acc$64, _3821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm12, %rax	# _3810, _3810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, acc$64, _3821, _3821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3810
	vpextrq	$1, %xmm12, %rdx	# _3810, _3810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm0, %r9	# _3821, _3831
	vmovq	%xmm0, %r8	# _3821, _3831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rax, 992(%rsp)	# _3810, %sfp
	andq	%r15, %rdx	#, _3810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %r9, %r8	#, _3831, _3831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm28, %rax	# acc$80, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %r9	#, _3831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, 1000(%rsp)	# _3810, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rax	# _3831, acc$80
	vpextrq	$1, %xmm28, %rdx	# acc$80, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm0, %r8	# _3821, _3821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	%r9, %rdx	# _3831, acc$80
	vmovq	%rax, %xmm28	# acc$80, _3832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vpextrq	$1, %xmm0, %r9	# _3821, _3821
	andq	%r14, %r8	# tmp4546, _3821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, acc$80, _3832, _3832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r15, %r9	#, _3821
	movq	%r8, 912(%rsp)	# _3821, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm27, %rax	# acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%r9, 920(%rsp)	# _3821, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm28, %r8	# _3832, _3842
	vpextrq	$1, %xmm28, %r9	# _3832, _3842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vpextrq	$1, %xmm28, %rdx	# _3832, _3832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %r9, %r8	#, _3842, _3842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rax, %r8	# acc$96, _3843
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r15, %rdx	#, _3832
	vmovq	%xmm28, %rax	# _3832, _3832
	movq	%rdx, 904(%rsp)	# _3832, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	624(%rsp), %rdx	# %sfp, tmp6718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3832
	movq	%rax, 896(%rsp)	# _3832, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %rax, %rdx	# %sfp, _3698, _3698
	vmovq	%rax, %xmm0	# _3698, _3698
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3698, _3698, _3698
	movq	656(%rsp), %rdx	# %sfp, tmp6720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _3698, _3698
	mulx	%r12, %rsi, %rdi	# _3878, _7383, _7383
	vpextrq	$1, %xmm0, %rdx	# _3698, _3698
	addq	%rsi, %rax	# _7383, _3698
	adcq	%rdi, %rdx	# _7383, _3698
	vmovq	%rax, %xmm12	# _3698, _8330
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _3698, _8330, _8330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _8330, _8330
	mulx	1008(%rsp), %rsi, %rdi	# %sfp, _5368, _5368
	vpextrq	$1, %xmm12, %rdx	# _8330, _8330
	addq	%rsi, %rax	# _5368, _8330
	adcq	%rdi, %rdx	# _5368, _8330
	vmovq	%rax, %xmm0	# _8330, _8332
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8330, _8332, _8332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rcx, %rdx	# _3813, tmp6727
	mulx	1024(%rsp), %rsi, %rdi	# %sfp, _5408, _5408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8332, _8332
	vpextrq	$1, %xmm0, %rdx	# _8332, _8332
	addq	%rsi, %rax	# _5408, _8332
	adcq	%rdi, %rdx	# _5408, _8332
	vmovq	%rax, %xmm12	# _8332, _8333
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8332, _8333, _8333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _8333, _8333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %rsi, %rdi	# %sfp, _5448, _5448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm12, %rdx	# _8333, _8333
	addq	%rsi, %rax	# _5448, _8333
	adcq	%rdi, %rdx	# _5448, _8333
	vmovq	%rax, %xmm0	# _8333, _8334
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8333, _8334, _8334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6735
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8334, _8334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %rsi, %rdi	# %sfp, _5488, _5488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _8334, _8334
	addq	%rsi, %rax	# _5488, _8334
	adcq	%rdi, %rdx	# _5488, _8334
	vmovq	%rax, %xmm12	# _8334, _8335
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8334, _8335, _8335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm12, %rax	# _8335, _8335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %rsi, %rdi	# %sfp, _5528, _5528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm12, %rdx	# _8335, _8335
	addq	%rsi, %rax	# _5528, _8335
	adcq	%rdi, %rdx	# _5528, _8335
	vmovq	%rax, %xmm0	# _8335, _8336
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8335, _8336, _8336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp6743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8336, _8336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %rsi, %rdi	# _3843, _5568, _5568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _8336, _8336
	addq	%rsi, %rax	# _5568, _8336
	adcq	%rdi, %rdx	# _5568, _8336
	vmovq	%rax, %xmm0	# _8336, _3629
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8336, _3629, _3629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4601,
	vmovq	%xmm0, %rsi	# _3629, _3629
	salq	$3, %rax	#, tmp4601
	vpextrq	$1, %xmm0, %rdi	# _3629, _3629
	subq	%rsi, %rax	# _3629, tmp4601
	sbbq	%rdi, %rdx	# _3629,
	shldq	$4, %rax, %rdx	#, tmp4603,
	salq	$4, %rax	#, tmp4603
	movq	%rax, %rsi	# tmp4603, tmp4603
	vmovq	%xmm0, %rax	# _3629, _3629
	movq	%rdx, %rdi	#,
	addq	%rsi, %rax	# tmp4603, _3629
	vpextrq	$1, %xmm0, %rdx	# _3629, _3629
	adcq	%rdi, %rdx	#, _3629
	vmovq	%rax, %xmm16	# _3629, _3444
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _3629, _3444, _3444
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _3893, tmp6753
	mulx	640(%rsp), %rsi, %rdi	# %sfp, _7508, _7508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp6755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%rsi, %xmm0	# _7508, _7508
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _7508, _7508, _7508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r10, %rsi, %rdi	# _3875, _7550, _7550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _7508, _7508
	vpextrq	$1, %xmm0, %rdx	# _7508, _7508
	addq	%rsi, %rax	# _7550, _7508
	adcq	%rdi, %rdx	# _7550, _7508
	vmovq	%rax, %xmm12	# _7508, _8289
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _7508, _8289, _8289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _3911, tmp6759
	mulx	832(%rsp), %rsi, %rdi	# %sfp, _7472, _7472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8289, _8289
	vpextrq	$1, %xmm12, %rdx	# _8289, _8289
	addq	%rsi, %rax	# _7472, _8289
	adcq	%rdi, %rdx	# _7472, _8289
	vmovq	%rax, %xmm0	# _8289, _8290
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8289, _8290, _8290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp6763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8290, _8290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5286, _5286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8290, _8290
	addq	%rsi, %rax	# _5286, _8290
	adcq	%rdi, %rdx	# _5286, _8290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %rsi	# _8290, _7471
	vmovq	%xmm16, %rax	# _3444, _3444
	addq	%rsi, %rax	# _7471, _3444
	movq	%rdx, %rdi	# _8290, _7471
	vpextrq	$1, %xmm16, %rdx	# _3444, _3444
	adcq	%rdi, %rdx	# _7471, _3444
	vmovq	%rax, %xmm16	# _3444, _3445
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _3444, _3445, _3445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _3893, tmp6769
	mulx	736(%rsp), %rsi, %rdi	# %sfp, _7503, _7503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp6771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%rsi, %xmm12	# _7503, _7503
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _7503, _7503, _7503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r10, %rsi, %rdi	# _3875, _7544, _7544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _7503, _7503
	vpextrq	$1, %xmm12, %rdx	# _7503, _7503
	addq	%rsi, %rax	# _7544, _7503
	adcq	%rdi, %rdx	# _7544, _7503
	vmovq	%rax, %xmm0	# _7503, _8282
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7503, _8282, _8282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _3911, tmp6775
	mulx	816(%rsp), %rsi, %rdi	# %sfp, _7468, _7468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8282, _8282
	vpextrq	$1, %xmm0, %rdx	# _8282, _8282
	addq	%rsi, %rax	# _7468, _8282
	adcq	%rdi, %rdx	# _7468, _8282
	vmovq	%rax, %xmm12	# _8282, _8283
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8282, _8283, _8283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp6779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8283, _8283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %rsi, %rdi	# _3878, _7419, _7419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm12, %rdx	# _8283, _8283
	addq	%rsi, %rax	# _7419, _8283
	adcq	%rdi, %rdx	# _7419, _8283
	vmovq	%rax, %xmm0	# _8283, _8284
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8283, _8284, _8284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3896, tmp6783
	mulx	640(%rsp), %rsi, %rdi	# %sfp, _7377, _7377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8284, _8284
	vpextrq	$1, %xmm0, %rdx	# _8284, _8284
	addq	%rsi, %rax	# _7377, _8284
	adcq	%rdi, %rdx	# _7377, _8284
	vmovq	%rax, %xmm12	# _8284, _8285
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8284, _8285, _8285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rdx	# _3914, tmp6787
	mulx	832(%rsp), %rsi, %rdi	# %sfp, _7341, _7341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8285, _8285
	vpextrq	$1, %xmm12, %rdx	# _8285, _8285
	addq	%rsi, %rax	# _7341, _8285
	adcq	%rdi, %rdx	# _7341, _8285
	vmovq	%rax, %xmm0	# _8285, _8286
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8285, _8286, _8286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp6791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8286, _8286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5292, _5292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8286, _8286
	addq	%rsi, %rax	# _5292, _8286
	adcq	%rdi, %rdx	# _5292, _8286
	vmovq	%rax, %xmm12	# _8286, _8287
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8286, _8287, _8287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8698
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8287, _8287
	mulx	1040(%rsp), %rsi, %rdi	# %sfp, _5332, _5332
	vpextrq	$1, %xmm12, %rdx	# _8287, _8287
	addq	%rsi, %rax	# _5332, _8287
	adcq	%rdi, %rdx	# _5332, _8287
	vmovq	%rax, %xmm12	# _8287, _7340
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8287, _7340, _7340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	656(%rsp), %rdx	# %sfp, tmp6798
	mulx	880(%rsp), %rsi, %rdi	# %sfp, _3708, _3708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rcx, %rdx	# _3813, tmp6800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	vmovq	%rsi, %xmm14	# _3708, _3708
	vpinsrq	$1, %rdi, %xmm14, %xmm14	#, _3708, _3708, _3708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1008(%rsp), %rsi, %rdi	# %sfp, _5414, _5414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm14, %rax	# _3708, _3708
	vpextrq	$1, %xmm14, %rdx	# _3708, _3708
	addq	%rsi, %rax	# _5414, _3708
	adcq	%rdi, %rdx	# _5414, _3708
	vmovq	%rax, %xmm0	# _3708, _8292
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _3708, _8292, _8292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8292, _8292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1024(%rsp), %rsi, %rdi	# %sfp, _5454, _5454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _8292, _8292
	addq	%rsi, %rax	# _5454, _8292
	adcq	%rdi, %rdx	# _5454, _8292
	vmovq	%rax, %xmm14	# _8292, _8293
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _8292, _8293, _8293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm14, %rax	# _8293, _8293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %rsi, %rdi	# %sfp, _5494, _5494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm14, %rdx	# _8293, _8293
	addq	%rsi, %rax	# _5494, _8293
	adcq	%rdi, %rdx	# _5494, _8293
	vmovq	%rax, %xmm0	# _8293, _8294
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8293, _8294, _8294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8294, _8294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %rsi, %rdi	# %sfp, _5534, _5534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _8294, _8294
	addq	%rsi, %rax	# _5534, _8294
	adcq	%rdi, %rdx	# _5534, _8294
	vmovq	%rax, %xmm18	# _8294, _8295
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8294, _8295, _8295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp6816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm18, %rax	# _8295, _8295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %rsi, %rdi	# _3843, _5574, _5574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm18, %rdx	# _8295, _8295
	addq	%rsi, %rax	# _5574, _8295
	adcq	%rdi, %rdx	# _5574, _8295
	vmovq	%rax, %xmm18	# _8295, _3639
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8295, _3639, _3639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4639,
	vmovq	%xmm18, %rsi	# _3639, _3639
	salq	$3, %rax	#, tmp4639
	vpextrq	$1, %xmm18, %rdi	# _3639, _3639
	subq	%rsi, %rax	# _3639, tmp4639
	sbbq	%rdi, %rdx	# _3639,
	shldq	$4, %rax, %rdx	#, tmp4641,
	salq	$4, %rax	#, tmp4641
	movq	%rax, %rsi	# tmp4641, tmp4641
	vmovq	%xmm18, %rax	# _3639, _3639
	movq	%rdx, %rdi	#,
	addq	%rsi, %rax	# tmp4641, _3639
	vpextrq	$1, %xmm18, %rdx	# _3639, _3639
	adcq	%rdi, %rdx	#, _3639
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %rsi	# _3639, _3453
	vmovq	%xmm12, %rax	# _7340, _7340
	addq	%rsi, %rax	# _3453, _7340
	movq	%rdx, %rdi	# _3639, _3453
	vpextrq	$1, %xmm12, %rdx	# _7340, _7340
	adcq	%rdi, %rdx	# _3453, _7340
	vmovq	%rax, %xmm14	# _7340, _3454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm16, %rax	# _3445, c_3354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _7340, _3454, _3454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm16, %rdx	# _3445, c_3354
	shrdq	$50, %rdx, %rax	#, c_3354, c_3354
	shrq	$50, %rdx	#, c_3354
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rsi	# c_3354, c_3354
	vmovq	%xmm14, %rax	# _3454, _3454
	movq	%rdx, %rdi	# c_3354, c_3354
	addq	%rsi, %rax	# c_3354, _3454
	vpextrq	$1, %xmm14, %rdx	# _3454, _3454
	adcq	%rdi, %rdx	# c_3354, _3454
	vmovq	%rax, %xmm14	# _3454, _3365
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _3454, _3365, _3365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _3893, tmp6831
	mulx	752(%rsp), %rsi, %rdi	# %sfp, _7498, _7498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp6833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%rsi, %xmm12	# _7498, _7498
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _7498, _7498, _7498
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r10, %rsi, %rdi	# _3875, _7538, _7538
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm12, %rax	# _7498, _7498
	vpextrq	$1, %xmm12, %rdx	# _7498, _7498
	addq	%rsi, %rax	# _7538, _7498
	adcq	%rdi, %rdx	# _7538, _7498
	vmovq	%rax, %xmm0	# _7498, _8317
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7498, _8317, _8317
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _3911, tmp6837
	mulx	856(%rsp), %rsi, %rdi	# %sfp, _7463, _7463
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _8317, _8317
	vpextrq	$1, %xmm0, %rdx	# _8317, _8317
	addq	%rsi, %rax	# _7463, _8317
	adcq	%rdi, %rdx	# _7463, _8317
	vmovq	%rax, %xmm10	# _8317, _8319
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8317, _8319, _8319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp6842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm10, %rax	# _8319, _8319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %rsi, %rdi	# _3878, _7413, _7413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm10, %rdx	# _8319, _8319
	addq	%rsi, %rax	# _7413, _8319
	adcq	%rdi, %rdx	# _7413, _8319
	vmovq	%rax, %xmm0	# _8319, _8304
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8319, _8304, _8304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3896, tmp6846
	mulx	736(%rsp), %rsi, %rdi	# %sfp, _7372, _7372
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _8304, _8304
	vpextrq	$1, %xmm0, %rdx	# _8304, _8304
	addq	%rsi, %rax	# _7372, _8304
	adcq	%rdi, %rdx	# _7372, _8304
	vmovq	%rax, %xmm10	# _8304, _8306
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8304, _8306, _8306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rdx	# _3914, tmp6850
	mulx	816(%rsp), %rsi, %rdi	# %sfp, _7337, _7337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm10, %rax	# _8306, _8306
	vpextrq	$1, %xmm10, %rdx	# _8306, _8306
	addq	%rsi, %rax	# _7337, _8306
	adcq	%rdi, %rdx	# _7337, _8306
	vmovq	%rax, %xmm0	# _8306, _8308
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8306, _8308, _8308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp6854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _8308, _8308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %rsi, %rdi	# %sfp, _3648, _3648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm0, %rdx	# _8308, _8308
	addq	%rsi, %rax	# _3648, _8308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm7, %rsi	# _3899, tmp8696
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	adcq	%rdi, %rdx	# _3648, _8308
	vmovq	%rax, %xmm10	# _8308, _8310
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8308, _8310, _8310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	640(%rsp), %rdx	# %sfp, tmp6858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm10, %rax	# _8310, _8310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	%rsi, %rsi, %rdi	# tmp8696, _3578, _3578
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm10, %rdx	# _8310, _8310
	addq	%rsi, %rax	# _3578, _8310
	adcq	%rdi, %rdx	# _3578, _8310
	vmovq	%rax, %xmm0	# _8310, _8312
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8310, _8312, _8312
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rdx	# _3917, tmp6862
	mulx	832(%rsp), %rsi, %rdi	# %sfp, _3508, _3508
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _8312, _8312
	vpextrq	$1, %xmm0, %rdx	# _8312, _8312
	addq	%rsi, %rax	# _3508, _8312
	adcq	%rdi, %rdx	# _3508, _8312
	vmovq	%rax, %xmm10	# _8312, _8314
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8312, _8314, _8314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp6866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm10, %rax	# _8314, _8314
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5298, _5298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm10, %rdx	# _8314, _8314
	addq	%rsi, %rax	# _5298, _8314
	adcq	%rdi, %rdx	# _5298, _8314
	vmovq	%rax, %xmm0	# _8314, _8316
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8314, _8316, _8316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8695
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm0, %rax	# _8316, _8316
	mulx	1056(%rsp), %rsi, %rdi	# %sfp, _5338, _5338
	vpextrq	$1, %xmm0, %rdx	# _8316, _8316
	addq	%rsi, %rax	# _5338, _8316
	adcq	%rdi, %rdx	# _5338, _8316
	vmovq	%rax, %xmm18	# _8316, _8318
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8316, _8318, _8318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rcx, %rdx	# _3813, tmp6873
	mulx	1040(%rsp), %rsi, %rdi	# %sfp, _5378, _5378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm18, %rax	# _8318, _8318
	vpextrq	$1, %xmm18, %rdx	# _8318, _8318
	addq	%rsi, %rax	# _5378, _8318
	adcq	%rdi, %rdx	# _5378, _8318
	vmovq	%rax, %xmm18	# _8318, _8280
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8318, _8280, _8280
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6877
	mulx	1008(%rsp), %rsi, %rdi	# %sfp, _5460, _5460
	movq	912(%rsp), %rdx	# %sfp, tmp6879
	vmovq	%rsi, %xmm10	# _5460, _5460
	vpinsrq	$1, %rdi, %xmm10, %xmm10	#, _5460, _5460, _5460
	mulx	1024(%rsp), %rsi, %rdi	# %sfp, _5500, _5500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm10, %rax	# _5460, _5460
	vpextrq	$1, %xmm10, %rdx	# _5460, _5460
	addq	%rsi, %rax	# _5500, _5460
	adcq	%rdi, %rdx	# _5500, _5460
	vmovq	%rax, %xmm0	# _5460, _5501
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5460, _5501, _5501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp6883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5501, _5501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %rsi, %rdi	# %sfp, _5540, _5540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm0, %rdx	# _5501, _5501
	addq	%rsi, %rax	# _5540, _5501
	adcq	%rdi, %rdx	# _5540, _5501
	vmovq	%rax, %xmm12	# _5501, _5541
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5501, _5541, _5541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp6887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5541, _5541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %rsi, %rdi	# _3843, _5580, _5580
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm12, %rdx	# _5541, _5541
	addq	%rsi, %rax	# _5580, _5541
	adcq	%rdi, %rdx	# _5580, _5541
	vmovq	%rax, %xmm12	# _5541, _5581
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5541, _5581, _5581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4676,
	vmovq	%xmm12, %rsi	# _5581, _5581
	salq	$3, %rax	#, tmp4676
	vpextrq	$1, %xmm12, %rdi	# _5581, _5581
	subq	%rsi, %rax	# _5581, tmp4676
	sbbq	%rdi, %rdx	# _5581,
	shldq	$4, %rax, %rdx	#, tmp4678,
	salq	$4, %rax	#, tmp4678
	movq	%rax, %rsi	# tmp4678, tmp4678
	vmovq	%xmm12, %rax	# _5581, _5581
	movq	%rdx, %rdi	#,
	addq	%rsi, %rax	# tmp4678, _5581
	vpextrq	$1, %xmm12, %rdx	# _5581, _5581
	adcq	%rdi, %rdx	#, _5581
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rsi	# _5581, _3462
	vmovq	%xmm18, %rax	# _8280, _8280
	addq	%rsi, %rax	# _3462, _8280
	movq	%rdx, %rdi	# _5581, _3462
	vpextrq	$1, %xmm18, %rdx	# _8280, _8280
	adcq	%rdi, %rdx	# _3462, _8280
	vmovq	%rax, %xmm10	# _8280, _8281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm14, %rax	# _3365, c_3367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8280, _8281, _8281
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm14, %rdx	# _3365, c_3367
	shrdq	$50, %rdx, %rax	#, c_3367, c_3367
	shrq	$50, %rdx	#, c_3367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rsi	# c_3367, c_3367
	vmovq	%xmm10, %rax	# _8281, _8281
	movq	%rdx, %rdi	# c_3367, c_3367
	addq	%rsi, %rax	# c_3367, _8281
	vpextrq	$1, %xmm10, %rdx	# _8281, _8281
	adcq	%rdi, %rdx	# c_3367, _8281
	vmovq	%rax, %xmm10	# _8281, _3378
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _8281, _3378, _3378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _3893, tmp6902
	mulx	768(%rsp), %rsi, %rdi	# %sfp, _7493, _7493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp6904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%rsi, %xmm12	# _7493, _7493
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _7493, _7493, _7493
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r10, %rsi, %rdi	# _3875, _7532, _7532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _7493, _7493
	vpextrq	$1, %xmm12, %rdx	# _7493, _7493
	addq	%rsi, %rax	# _7532, _7493
	adcq	%rdi, %rdx	# _7532, _7493
	vmovq	%rax, %xmm0	# _7493, _8244
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7493, _8244, _8244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp6908
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8244, _8244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %rsi, %rdi	# _3878, _7407, _7407
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8244, _8244
	addq	%rsi, %rax	# _7407, _8244
	adcq	%rdi, %rdx	# _7407, _8244
	vmovq	%rax, %xmm12	# _8244, _8245
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8244, _8245, _8245
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3896, tmp6912
	mulx	752(%rsp), %rsi, %rdi	# %sfp, _7367, _7367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8245, _8245
	vpextrq	$1, %xmm12, %rdx	# _8245, _8245
	addq	%rsi, %rax	# _7367, _8245
	adcq	%rdi, %rdx	# _7367, _8245
	vmovq	%rax, %xmm0	# _8245, _8246
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8245, _8246, _8246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rdx	# _3914, tmp6916
	mulx	856(%rsp), %rsi, %rdi	# %sfp, _7332, _7332
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8246, _8246
	vpextrq	$1, %xmm0, %rdx	# _8246, _8246
	addq	%rsi, %rax	# _7332, _8246
	adcq	%rdi, %rdx	# _7332, _8246
	vmovq	%rax, %xmm6	# _8246, _8247
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _8246, _8247, _8247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp6921
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rax	# _8247, _8247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %rsi, %rdi	# %sfp, _3658, _3658
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm6, %rdx	# _8247, _8247
	addq	%rsi, %rax	# _3658, _8247
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm7, %rsi	# _3899, tmp8693
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	adcq	%rdi, %rdx	# _3658, _8247
	vmovq	%rax, %xmm0	# _8247, _8305
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8247, _8305, _8305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	736(%rsp), %rdx	# %sfp, tmp6925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8305, _8305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	%rsi, %rsi, %rdi	# tmp8693, _3588, _3588
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8305, _8305
	addq	%rsi, %rax	# _3588, _8305
	adcq	%rdi, %rdx	# _3588, _8305
	vmovq	%rax, %xmm6	# _8305, _8307
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _8305, _8307, _8307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rdx	# _3917, tmp6929
	mulx	816(%rsp), %rsi, %rdi	# %sfp, _3518, _3518
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rax	# _8307, _8307
	vpextrq	$1, %xmm6, %rdx	# _8307, _8307
	addq	%rsi, %rax	# _3518, _8307
	adcq	%rdi, %rdx	# _3518, _8307
	vmovq	%rax, %xmm0	# _8307, _8309
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8307, _8309, _8309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp6933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8309, _8309
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5304, _5304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8309, _8309
	addq	%rsi, %rax	# _5304, _8309
	adcq	%rdi, %rdx	# _5304, _8309
	vmovq	%rax, %xmm6	# _8309, _8311
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _8309, _8311, _8311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm6, %rax	# _8311, _8311
	mulx	1072(%rsp), %rsi, %rdi	# %sfp, _5344, _5344
	vpextrq	$1, %xmm6, %rdx	# _8311, _8311
	addq	%rsi, %rax	# _5344, _8311
	adcq	%rdi, %rdx	# _5344, _8311
	vmovq	%rax, %xmm0	# _8311, _8313
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8311, _8313, _8313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rcx, %rdx	# _3813, tmp6940
	mulx	1056(%rsp), %rsi, %rdi	# %sfp, _5384, _5384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8313, _8313
	vpextrq	$1, %xmm0, %rdx	# _8313, _8313
	addq	%rsi, %rax	# _5384, _8313
	adcq	%rdi, %rdx	# _5384, _8313
	vmovq	%rax, %xmm18	# _8313, _8315
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8313, _8315, _8315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp6944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm18, %rax	# _8315, _8315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %rsi, %rdi	# %sfp, _5424, _5424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm18, %rdx	# _8315, _8315
	addq	%rsi, %rax	# _5424, _8315
	adcq	%rdi, %rdx	# _5424, _8315
	vmovq	%rax, %xmm18	# _8315, _3519
	vpinsrq	$1, %rdx, %xmm18, %xmm18	#, _8315, _3519, _3519
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp6948
	mulx	1008(%rsp), %rsi, %rdi	# %sfp, _5506, _5506
	movq	896(%rsp), %rdx	# %sfp, tmp6950
	vmovq	%rsi, %xmm0	# _5506, _5506
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, _5506, _5506, _5506
	mulx	1024(%rsp), %rsi, %rdi	# %sfp, _5546, _5546
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5506, _5506
	vpextrq	$1, %xmm0, %rdx	# _5506, _5506
	addq	%rsi, %rax	# _5546, _5506
	adcq	%rdi, %rdx	# _5546, _5506
	vmovq	%rax, %xmm12	# _5506, _5547
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5506, _5547, _5547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp6954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5547, _5547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %rsi, %rdi	# _3843, _5586, _5586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm12, %rdx	# _5547, _5547
	addq	%rsi, %rax	# _5586, _5547
	adcq	%rdi, %rdx	# _5586, _5547
	vmovq	%rax, %xmm12	# _5547, _5587
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5547, _5587, _5587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4711,
	vmovq	%xmm12, %rsi	# _5587, _5587
	salq	$3, %rax	#, tmp4711
	vpextrq	$1, %xmm12, %rdi	# _5587, _5587
	subq	%rsi, %rax	# _5587, tmp4711
	sbbq	%rdi, %rdx	# _5587,
	shldq	$4, %rax, %rdx	#, tmp4713,
	salq	$4, %rax	#, tmp4713
	movq	%rax, %rsi	# tmp4713, tmp4713
	vmovq	%xmm12, %rax	# _5587, _5587
	movq	%rdx, %rdi	#,
	addq	%rsi, %rax	# tmp4713, _5587
	vpextrq	$1, %xmm12, %rdx	# _5587, _5587
	adcq	%rdi, %rdx	#, _5587
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %rsi	# _5587, _3471
	vmovq	%xmm18, %rax	# _3519, _3519
	addq	%rsi, %rax	# _3471, _3519
	movq	%rdx, %rdi	# _5587, _3471
	vpextrq	$1, %xmm18, %rdx	# _3519, _3519
	adcq	%rdi, %rdx	# _3471, _3519
	vmovq	%rax, %xmm6	# _3519, _3472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm10, %rax	# _3378, c_3380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _3519, _3472, _3472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm10, %rdx	# _3378, c_3380
	shrdq	$50, %rdx, %rax	#, c_3380, c_3380
	shrq	$50, %rdx	#, c_3380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rsi	# c_3380, c_3380
	vmovq	%xmm6, %rax	# _3472, _3472
	movq	%rdx, %rdi	# c_3380, c_3380
	addq	%rsi, %rax	# c_3380, _3472
	vpextrq	$1, %xmm6, %rdx	# _3472, _3472
	adcq	%rdi, %rdx	# c_3380, _3472
	vmovq	%rax, %xmm6	# _3472, _3391
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _3472, _3391, _3391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm8, %rdx	# _3893, tmp6969
	mulx	784(%rsp), %rsi, %rdi	# %sfp, _7488, _7488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp6971
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%rsi, %xmm8	# _7488, _7488
	vpinsrq	$1, %rdi, %xmm8, %xmm8	#, _7488, _7488, _7488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r10, %rsi, %rdi	# _3875, _7526, _7526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7488, _7488
	vpextrq	$1, %xmm8, %rdx	# _7488, _7488
	addq	%rsi, %rax	# _7526, _7488
	adcq	%rdi, %rdx	# _7526, _7488
	vmovq	%rax, %xmm0	# _7488, _8234
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7488, _8234, _8234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp6975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8234, _8234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	%r12, %rsi, %rdi	# _3878, _7401, _7401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8234, _8234
	addq	%rsi, %rax	# _7401, _8234
	adcq	%rdi, %rdx	# _7401, _8234
	vmovq	%rax, %xmm8	# _8234, _8235
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _8234, _8235, _8235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3896, tmp6979
	mulx	768(%rsp), %rsi, %rdi	# %sfp, _7362, _7362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _8235, _8235
	vpextrq	$1, %xmm8, %rdx	# _8235, _8235
	addq	%rsi, %rax	# _7362, _8235
	adcq	%rdi, %rdx	# _7362, _8235
	vmovq	%rax, %xmm0	# _8235, _8236
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8235, _8236, _8236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp6983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8236, _8236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %rsi, %rdi	# %sfp, _3668, _3668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8236, _8236
	addq	%rsi, %rax	# _3668, _8236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm7, %rsi	# _3899, tmp8691
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	adcq	%rdi, %rdx	# _3668, _8236
	vmovq	%rax, %xmm8	# _8236, _8237
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _8236, _8237, _8237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	752(%rsp), %rdx	# %sfp, tmp6987
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _8237, _8237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	%rsi, %rsi, %rdi	# tmp8691, _3598, _3598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _8237, _8237
	addq	%rsi, %rax	# _3598, _8237
	adcq	%rdi, %rdx	# _3598, _8237
	vmovq	%rax, %xmm0	# _8237, _8238
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8237, _8238, _8238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rdx	# _3917, tmp6991
	mulx	856(%rsp), %rsi, %rdi	# %sfp, _3528, _3528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8238, _8238
	vpextrq	$1, %xmm0, %rdx	# _8238, _8238
	addq	%rsi, %rax	# _3528, _8238
	adcq	%rdi, %rdx	# _3528, _8238
	vmovq	%rax, %xmm2	# _8238, _8239
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8238, _8239, _8239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp6996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _8239, _8239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5310, _5310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _8239, _8239
	addq	%rsi, %rax	# _5310, _8239
	adcq	%rdi, %rdx	# _5310, _8239
	vmovq	%rax, %xmm0	# _8239, _8240
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8239, _8240, _8240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8689
	movq	%rcx, 608(%rsp)	# _3813, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8240, _8240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rbx, 616(%rsp)	# _3813, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	mulx	1088(%rsp), %rsi, %rdi	# %sfp, _5350, _5350
	vpextrq	$1, %xmm0, %rdx	# _8240, _8240
	addq	%rsi, %rax	# _5350, _8240
	adcq	%rdi, %rdx	# _5350, _8240
	vmovq	%rax, %xmm2	# _8240, _8241
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8240, _8241, _8241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%rcx, %rdx	# _3813, tmp7003
	mulx	1072(%rsp), %rsi, %rdi	# %sfp, _5390, _5390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _8241, _8241
	vpextrq	$1, %xmm2, %rdx	# _8241, _8241
	addq	%rsi, %rax	# _5390, _8241
	adcq	%rdi, %rdx	# _5390, _8241
	vmovq	%rax, %xmm0	# _8241, _8242
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8241, _8242, _8242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _8242, _8242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %rsi, %rdi	# %sfp, _5430, _5430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _8242, _8242
	addq	%rsi, %rax	# _5430, _8242
	adcq	%rdi, %rdx	# _5430, _8242
	vmovq	%rax, %xmm2	# _8242, _8243
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8242, _8243, _8243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp7011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _8243, _8243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %rsi, %rdi	# %sfp, _5470, _5470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _8243, _8243
	addq	%rsi, %rax	# _5470, _8243
	adcq	%rdi, %rdx	# _5470, _8243
	vmovq	%rax, %xmm2	# _8243, _3529
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8243, _3529, _3529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp7015
	mulx	1008(%rsp), %rsi, %rdi	# %sfp, _5552, _5552
	movq	1024(%rsp), %rdx	# %sfp, tmp7017
	vmovq	%rsi, %xmm12	# _5552, _5552
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _5552, _5552, _5552
	mulx	%r8, %rsi, %rdi	# _3843, _5592, _5592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm12, %rax	# _5552, _5552
	vpextrq	$1, %xmm12, %rdx	# _5552, _5552
	addq	%rsi, %rax	# _5592, _5552
	adcq	%rdi, %rdx	# _5592, _5552
	vmovq	%rax, %xmm12	# _5552, _5593
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _5552, _5593, _5593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4744,
	vmovq	%xmm12, %rsi	# _5593, _5593
	salq	$3, %rax	#, tmp4744
	vpextrq	$1, %xmm12, %rdi	# _5593, _5593
	subq	%rsi, %rax	# _5593, tmp4744
	sbbq	%rdi, %rdx	# _5593,
	shldq	$4, %rax, %rdx	#, tmp4746,
	salq	$4, %rax	#, tmp4746
	movq	%rax, %rsi	# tmp4746, tmp4746
	vmovq	%xmm12, %rax	# _5593, _5593
	movq	%rdx, %rdi	#,
	addq	%rsi, %rax	# tmp4746, _5593
	vpextrq	$1, %xmm12, %rdx	# _5593, _5593
	adcq	%rdi, %rdx	#, _5593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %rsi	# _5593, _3480
	vmovq	%xmm2, %rax	# _3529, _3529
	addq	%rsi, %rax	# _3480, _3529
	movq	%rdx, %rdi	# _5593, _3480
	vpextrq	$1, %xmm2, %rdx	# _3529, _3529
	adcq	%rdi, %rdx	# _3480, _3529
	vmovq	%rax, %xmm8	# _3529, _3481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm6, %rax	# _3391, c_3393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _3529, _3481, _3481
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm6, %rdx	# _3391, c_3393
	shrdq	$50, %rdx, %rax	#, c_3393, c_3393
	shrq	$50, %rdx	#, c_3393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rsi	# c_3393, c_3393
	vmovq	%xmm8, %rax	# _3481, _3481
	movq	%rdx, %rdi	# c_3393, c_3393
	addq	%rsi, %rax	# c_3393, _3481
	vpextrq	$1, %xmm8, %rdx	# _3481, _3481
	adcq	%rdi, %rdx	# c_3393, _3481
	vmovq	%rax, %xmm8	# _3481, _3404
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _3481, _3404, _3404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp7032
	mulx	%r12, %rsi, %rdi	# _3878, _7395, _7395
	movq	624(%rsp), %rdx	# %sfp, tmp7034
	vmovq	%rsi, %xmm2	# _7395, _7395
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _7395, _7395, _7395
	mulx	%r10, %rsi, %rdi	# _3875, _7520, _7520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rax	# _7395, _7395
	vpextrq	$1, %xmm2, %rdx	# _7395, _7395
	addq	%rsi, %rax	# _7520, _7395
	adcq	%rdi, %rdx	# _7520, _7395
	vmovq	%rax, %xmm0	# _7395, _8345
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7395, _8345, _8345
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3896, tmp7038
	mulx	784(%rsp), %rsi, %rdi	# %sfp, _7357, _7357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8345, _8345
	vpextrq	$1, %xmm0, %rdx	# _8345, _8345
	addq	%rsi, %rax	# _7357, _8345
	adcq	%rdi, %rdx	# _7357, _8345
	vmovq	%rax, %xmm4	# _8345, _8346
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _8345, _8346, _8346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp7042
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rax	# _8346, _8346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %rsi, %rdi	# %sfp, _3678, _3678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm4, %rdx	# _8346, _8346
	addq	%rsi, %rax	# _3678, _8346
	adcq	%rdi, %rdx	# _3678, _8346
	vmovq	%rax, %xmm2	# _8346, _8347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm7, %rdi	# _3899, tmp8688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8346, _8347, _8347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	768(%rsp), %rdx	# %sfp, tmp7046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rax	# _8347, _8347
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	%rdi, %rsi, %rdi	# tmp8688, _3608, _3608
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm2, %rdx	# _8347, _8347
	addq	%rsi, %rax	# _3608, _8347
	adcq	%rdi, %rdx	# _3608, _8347
	vmovq	%rax, %xmm0	# _8347, _8348
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8347, _8348, _8348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1024(%rsp), %rdx	# %sfp, tmp7050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _8348, _8348
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5316, _5316
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _8348, _8348
	addq	%rsi, %rax	# _5316, _8348
	adcq	%rdi, %rdx	# _5316, _8348
	vmovq	%rax, %xmm2	# _8348, _8349
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _8348, _8349, _8349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rax	# _8349, _8349
	mulx	1104(%rsp), %rsi, %rdi	# %sfp, _5356, _5356
	vpextrq	$1, %xmm2, %rdx	# _8349, _8349
	addq	%rsi, %rax	# _5356, _8349
	adcq	%rdi, %rdx	# _5356, _8349
	vmovq	%rax, %xmm0	# _8349, _8350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm7, %rdi	# _3899, tmp8686
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _8349, _8350, _8350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	608(%rsp), %rdx	# %sfp, tmp7057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rcx	# _8350, _8350
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %rbx, %rsi	# %sfp, _5396, _5396
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rdx	# _8350, _8350
	addq	%rbx, %rdx	# _5396, _8350
	vmovq	%rdx, %xmm2	# _8350, _8351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rsi, %rcx	# _5396, _8350
	vpinsrq	$1, %rcx, %xmm2, %xmm2	#, _8350, _8351, _8351
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %rbx, %rsi	# %sfp, _5436, _5436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _8351, _8351
	vpextrq	$1, %xmm2, %rcx	# _8351, _8351
	addq	%rbx, %rdx	# _5436, _8351
	vmovq	%rdx, %xmm0	# _8351, _8232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp7065
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rsi, %rcx	# _5436, _8351
	vpinsrq	$1, %rcx, %xmm0, %xmm0	#, _8351, _8232, _8232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %rbx, %rsi	# %sfp, _5476, _5476
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rdx	# _8232, _8232
	vpextrq	$1, %xmm0, %rcx	# _8232, _8232
	addq	%rbx, %rdx	# _5476, _8232
	vmovq	%rdx, %xmm4	# _8232, _8233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	896(%rsp), %rdx	# %sfp, tmp7069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rsi, %rcx	# _5476, _8232
	vpinsrq	$1, %rcx, %xmm4, %xmm4	#, _8232, _8233, _8233
	mulx	1040(%rsp), %rbx, %rsi	# %sfp, _5516, _5516
	vmovq	%xmm4, %rax	# _8233, _8233
	vpextrq	$1, %xmm4, %rdx	# _8233, _8233
	addq	%rbx, %rax	# _5516, _8233
	adcq	%rsi, %rdx	# _5516, _8233
	vmovq	%rax, %xmm4	# _8233, _3609
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _8233, _3609, _3609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	1008(%rsp), %rdx	# %sfp, tmp7073
	mulx	%r8, %rax, %rdx	# _3843, _7620, _7620
	vmovq	%rax, %xmm2	# _7620, _7620
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7620, _7620, _7620
	shldq	$3, %rax, %rdx	#, tmp4773,
	vmovq	%xmm2, %rbx	# _7620, _7620
	salq	$3, %rax	#, tmp4773
	vpextrq	$1, %xmm2, %rsi	# _7620, _7620
	subq	%rbx, %rax	# _7620, tmp4773
	sbbq	%rsi, %rdx	# _7620,
	shldq	$4, %rax, %rdx	#, tmp4775,
	salq	$4, %rax	#, tmp4775
	movq	%rax, %rbx	# tmp4775, tmp4775
	vmovq	%xmm2, %rax	# _7620, _7620
	movq	%rdx, %rsi	#,
	addq	%rbx, %rax	# tmp4775, _7620
	vpextrq	$1, %xmm2, %rdx	# _7620, _7620
	adcq	%rsi, %rdx	#, _7620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %rbx	# _7620, _3489
	vmovq	%xmm4, %rax	# _3609, _3609
	addq	%rbx, %rax	# _3489, _3609
	movq	%rdx, %rsi	# _7620, _3489
	vpextrq	$1, %xmm4, %rdx	# _3609, _3609
	adcq	%rsi, %rdx	# _3489, _3609
	vmovq	%rax, %xmm2	# _3609, _3490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm8, %rax	# _3404, c_3406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _3609, _3490, _3490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _3404, c_3406
	shrdq	$50, %rdx, %rax	#, c_3406, c_3406
	shrq	$50, %rdx	#, c_3406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %rbx	# c_3406, c_3406
	vmovq	%xmm2, %rax	# _3490, _3490
	movq	%rdx, %rsi	# c_3406, c_3406
	addq	%rbx, %rax	# c_3406, _3490
	vpextrq	$1, %xmm2, %rdx	# _3490, _3490
	adcq	%rsi, %rdx	# c_3406, _3490
	vmovq	%rax, %xmm2	# _3490, _3417
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _3490, _3417, _3417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	624(%rsp), %rdx	# %sfp, tmp7085
	mulx	%r12, %r12, %r13	# _3878, _7389, _7389
	movq	656(%rsp), %rdx	# %sfp, tmp7086
	mulx	%r10, %r10, %r11	# _3875, _7514, _7514
	movq	800(%rsp), %rdx	# %sfp, tmp7087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r12, %r10	# _7389, _8301
	adcq	%r13, %r11	# _7389, _8301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	880(%rsp), %r12, %r13	# %sfp, _3688, _3688
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	784(%rsp), %rdx	# %sfp, tmp7088
	mulx	%rdi, %rcx, %rbx	# tmp8686, _3618, _3618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp7089
	mulx	960(%rsp), %rsi, %rdi	# %sfp, _5322, _5322
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r10, %r12	# _8301, _8303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp8685
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r11, %r13	# _8301, _8303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1024(%rsp), %rax, %rdx	# %sfp, _5362, _5362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r12, %rcx	# _8303, _8354
	adcq	%r13, %rbx	# _8303, _8354
	addq	%rcx, %rsi	# _8354, _8355
	adcq	%rbx, %rdi	# _8354, _8355
	addq	%rsi, %rax	# _8355, _5362
	adcq	%rdi, %rdx	# _8355, _5362
	movq	%rdx, %r12	# _5362, _8356
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	608(%rsp), %rdx	# %sfp, tmp7090
	mulx	1104(%rsp), %rsi, %rdi	# %sfp, _5402, _5402
	movq	992(%rsp), %rdx	# %sfp, tmp7091
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rsi	# _8356, _8357
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %rax, %rdx	# %sfp, _5442, _5442
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r12, %rdi	# _8356, _8357
	addq	%rax, %rsi	# _5442, _8358
	adcq	%rdx, %rdi	# _5442, _8358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	912(%rsp), %rdx	# %sfp, tmp7092
	mulx	1072(%rsp), %rcx, %rbx	# %sfp, _5482, _5482
	movq	896(%rsp), %rdx	# %sfp, tmp7093
	mulx	1056(%rsp), %rax, %rdx	# %sfp, _5522, _5522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rsi, %rcx	# _8358, _8359
	adcq	%rdi, %rbx	# _8358, _8359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm14, %rdi	# _3365, _3365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rcx, %rax	# _8359, _5522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm2, %rcx	# _3417, c_3419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rbx, %rdx	# _8359, _5522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm2, %rbx	# _3417, c_3419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	%rdx, %rsi	# _5522, _8360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp7094
	mulx	%r8, %r8, %r9	# _3843, _5562, _5562
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	%rsi, %rdx	# _8360, _8360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm14, %rsi	# _3365, _3365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r8, %rax	# _5562, _8360
	adcq	%r9, %rdx	# _5562, _8360
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	shrdq	$50, %rbx, %rcx	#, c_3419, c_3419
	shrq	$50, %rbx	#, c_3419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	addq	%rcx, %rax	# c_3419, _3619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm16, %rcx	# _3445, _3445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	adcq	%rbx, %rdx	# c_3419, _3619
	movq	%rax, %r8	# _3619, _3430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movl	$113, %ebx	#, tmp7098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rcx	# tmp4546, _3445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	shrdq	$50, %rdx, %rax	#, c_3432, c_3432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rdx, %r9	# _3619, _3430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	mulq	%rbx	# tmp7098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm16, %rbx	# _3445, _3445
	andq	%r15, %rbx	#, _3445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	addq	%rax, %rcx	# _1778, _1779
	adcq	%rdx, %rbx	# _1778, _1779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %rax	# _1779, _3256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp4546, _3365
	andq	%r15, %rdi	#, _3365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rbx, %rdx	# _1779, _3256
	shrdq	$50, %rbx, %rax	#, _3256, _3256
	shrq	$50, %rdx	#, _3256
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rax	# _3371, _3257
	adcq	%rdi, %rdx	# _3371, _3257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp4546, _1779
	andq	%r15, %rbx	#, _1779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rax, %rsi	# _3257, _3273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rcx, %xmm0	# _1779, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm10, %rcx	# _3378, _3378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdx, %rsi	#, _3273, _3273
	movq	%rdx, %rdi	# _3257, _3273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, _1779, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rcx	# tmp4546, _3378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdi	#, _3273
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm10, %rbx	# _3378, _3378
	andq	%r15, %rbx	#, _3378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rcx	# _3273, _3274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm6, %rsi	# _3391, _3391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%rdi, %rbx	# _3273, _3274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3257
	andq	%r15, %rdx	#, _3257
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp4546, _3391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rax, %xmm12	# _3257, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %rax	# _3274, _3290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm6, %rdi	# _3391, _3391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rbx, %rax	#, _3290, _3290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _3257, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rbx, %rdx	# _3274, _3290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r15, %rdi	#, _3391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdx	#, _3290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rax	# _3397, _3291
	adcq	%rdi, %rdx	# _3397, _3291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp4546, _3274
	andq	%r15, %rbx	#, _3274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rax, %rsi	# _3291, _3307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rcx, %xmm30	# _3274, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm8, %rcx	# _3404, _3404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdx, %rsi	#, _3307, _3307
	movq	%rdx, %rdi	# _3291, _3307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm30, %xmm30	#, _3274, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rcx	# tmp4546, _3404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdi	#, _3307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm8, %rbx	# _3404, _3404
	andq	%r15, %rbx	#, _3404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rcx	# _3307, _3308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm2, %rsi	# _3417, _3417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%rdi, %rbx	# _3307, _3308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3291
	andq	%r15, %rdx	#, _3291
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %rsi	# tmp4546, _3417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rax, %xmm29	# _3291, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rcx, %rax	# _3308, _3324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm2, %rdi	# _3417, _3417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rbx, %rax	#, _3324, _3324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm29, %xmm29	#, _3291, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rbx, %rdx	# _3308, _3324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r15, %rdi	#, _3417
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdx	#, _3324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rax	# _3423, _3325
	adcq	%rdi, %rdx	# _3423, _3325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rcx	# tmp4546, _3308
	andq	%r15, %rbx	#, _3308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r14, %r8	# tmp4546, _3436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rcx, %xmm31	# _3308, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rax, %rcx	# _3325, _3341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r15, %r9	#, _3436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdx, %rcx	#, _3341, _3341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rbx, %xmm31, %xmm31	#, _3308, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdx, %rbx	# _3325, _3341
	shrq	$50, %rbx	#, _3341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rcx	# _3436, _3341
	adcq	%r9, %rbx	# _3436, _3341
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r14, %rax	# tmp4546, _3325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	vmovq	%rcx, %xmm27	# _3341, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r15, %rdx	#, _3325
	vmovq	%rax, %xmm28	# _3325, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	vpinsrq	$1, %rbx, %xmm27, %xmm27	#, _3341, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:331:         for (int i = 0; i < 512; i += 64) {
	addq	$64, 864(%rsp)	#, %sfp
	movq	864(%rsp), %rcx	# %sfp, ivtmp.430
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm28, %xmm28	#, _3325, acc$80, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:331:         for (int i = 0; i < 512; i += 64) {
	cmpq	%rcx, 848(%rsp)	# ivtmp.430, %sfp
	jne	.L15	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:336:         plaintext += 512;
	movq	480(%rsp), %r8	# %sfp, plaintext
	movl	504(%rsp), %r10d	# %sfp, c12
	movq	56(%rsp), %r11	# %sfp, ivtmp.438
	movq	48(%rsp), %rcx	# %sfp, _3510
	movq	40(%rsp), %rsi	# %sfp, _3520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:326:     while (remaining_ptxt >= 512) {
	movq	32(%rsp), %rbx	# %sfp, _3620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:337:         c12 += 8;
	addl	$8, %r10d	#, c12
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:336:         plaintext += 512;
	addq	$512, %r8	#, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:326:     while (remaining_ptxt >= 512) {
	addq	$512, 848(%rsp)	#, %sfp
	cmpq	%rbx, 848(%rsp)	# _3620, %sfp
	jne	.L16	#,
	movq	600(%rsp), %rax	# %sfp, plaintext
	movq	%r11, %r8	# ivtmp.438, ivtmp.438
	movq	496(%rsp), %r11	# %sfp, remaining_ptxt
	vmovdqa64	%xmm28, 864(%rsp)	# acc$80, %sfp
	leal	9(,%rsi,8), %edi	#, c12
	leaq	512(%rax,%rcx), %rax	#, plaintext
	andl	$511, %r11d	#, remaining_ptxt
	movq	%rax, 600(%rsp)	# plaintext, %sfp
	leaq	(%r8,%rcx), %rax	#, tmp8678
	movq	%rax, 16(%rbp)	# tmp8678, out
.L17:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:342:     while (remaining_ptxt >= 64) {
	cmpq	$63, %r11	#, remaining_ptxt
	jbe	.L19	#,
	movq	%r11, %rdx	# remaining_ptxt, _7615
	movq	600(%rsp), %rax	# %sfp, plaintext
	movl	%edi, 848(%rsp)	# c12, %sfp
	shrq	$6, %rdx	#, _7615
	movl	%edi, 416(%rsp)	# c12, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovdqa64	.LC10(%rip), %xmm16	#, tmp4915
	leaq	-1(%rdx), %r13	#, _7992
	salq	$6, %rdx	#, _7980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:342:     while (remaining_ptxt >= 64) {
	movq	%rax, 608(%rsp)	# plaintext, %sfp
	leaq	(%rax,%rdx), %rbx	#, _5254
	movq	%r11, 384(%rsp)	# remaining_ptxt, %sfp
	movq	%rbx, 448(%rsp)	# _5254, %sfp
	movq	16(%rbp), %rbx	# out, out
	movq	%r13, 352(%rsp)	# _7992, %sfp
	movq	%rbx, 544(%rsp)	# out, %sfp
.L20:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:346:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	520(%rsp), %ebx	# %sfp, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:347:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	508(%rsp), %r15d	# %sfp, _1866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	$10, 880(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:344:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$1797285236, %r12d	#, _1900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:347:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	512(%rsp), %edx	# %sfp, _1902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:347:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	516(%rsp), %ecx	# %sfp, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:344:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$2036477234, %r8d	#, _1888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:344:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$857760878, %r9d	#, _1876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:346:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	%ebx, 896(%rsp)	# _207, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	592(%rsp), %ebx	# %sfp, _195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:344:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$1634760805, %r14d	#, _1864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:347:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	848(%rsp), %eax	# %sfp, _1878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:346:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	524(%rsp), %r13d	# %sfp, _1867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	%ebx, 912(%rsp)	# _195, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:346:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	576(%rsp), %r11d	# %sfp, _1903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:346:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	580(%rsp), %edi	# %sfp, _1891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	584(%rsp), %r10d	# %sfp, _1893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	588(%rsp), %esi	# %sfp, _1881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:345:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	596(%rsp), %ebx	# %sfp, _1905
	.p2align 4
	.p2align 3
.L21:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%ebx, %r14d	# _1905, _1796
	addl	%esi, %r8d	# _1881, _1828
	addl	%r10d, %r12d	# _1893, _1844
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %eax	# _1796, _1798
	xorl	%r8d, %edx	# _1828, _1830
	xorl	%r12d, %r15d	# _1844, _1846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _1798, _1799
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %edi	# _1799, _1801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edx, %edx	#, _1830, _1831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edx, %r13d	# _1831, _1833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%edi, %ebx	# _1801, _1802
	xorl	%r13d, %esi	# _1833, _1834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r15d, %r15d	#, _1846, _1847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %ebx, %ebx	#, _1802, _1803
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%ebx, %r14d	# _1803, _1804
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %esi, %esi	#, _1834, _1835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%esi, %r8d	# _1835, _1836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %eax	# _1804, _1805
	xorl	%r8d, %edx	# _1836, _1837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %eax	#, _1805, _1806
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%eax, %edi	# _1806, _1807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%edi, %ebx	# _1807, _1808
	movl	%edi, 960(%rsp)	# _1807, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	912(%rsp), %edi	# %sfp, _1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %ebx, %ebx	#, _1808, _1809
	movl	%ebx, 928(%rsp)	# _1809, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edx, %ebx	#, _1837, _1838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ebx, %r13d	# _1838, _1839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edi, %r9d	# _1869, _1812
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	896(%rsp), %edx	# %sfp, _1879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r13d, %esi	# _1839, _1840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r9d, %ecx	# _1812, _1814
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %esi, %esi	#, _1840, _1841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1814, _1815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r11d	# _1815, _1817
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %edi	# _1817, _1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edi, %edi	#, _1818, _1819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edi, %r9d	# _1819, _1820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r9d, %ecx	# _1820, _1821
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1821, _1822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r11d	# _1822, _1823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %edi	# _1823, _1824
	movl	%r11d, 992(%rsp)	# _1823, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	leal	(%rdx,%r15), %r11d	#, _1849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %r10d	# _1849, _1850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edi, %edi	#, _1824, _1825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edi, %r14d	# _1825, _1858
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %r10d, %edx	#, _1850, _1851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r12d	# _1851, _1852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r12d, %r15d	# _1852, _1853
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r15d, %r15d	#, _1853, _1854
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r15d, %r11d	# _1854, _1855
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %edx	# _1855, _1856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r14d, %r15d	# _1858, _1859
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%esi, %r9d	# _1841, _1870
	addl	928(%rsp), %r12d	# %sfp, _1894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r15d, %r15d	#, _1859, _1860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%r15d, %r13d	# _1860, _1861
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r9d, %eax	# _1870, _1871
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _1856, _1857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r13d, %edi	# _1861, _1862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _1871, _1872
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r11d	# _1872, _1873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %r8d	# _1857, _1882
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edi, %edi	#, _1862, _1863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edi, %r14d	# _1863, _1864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %esi	# _1873, _1874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r8d, %ecx	# _1882, _1883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r14d, %r15d	# _1864, _1865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %esi, %esi	#, _1874, _1875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%esi, %r9d	# _1875, _1876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _1883, _1884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r15d, %r15d	#, _1865, _1866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r15d, %r13d	# _1866, _1867
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r9d, %eax	# _1876, _1877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r12d, %ebx	# _1894, _1895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r13d, %edi	# _1867, _1868
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %eax	#, _1877, _1878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edi, %r10d	#, _1868, _1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	960(%rsp), %edi	# %sfp, _1807
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%r10d, 912(%rsp)	# _1869, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	leal	(%r11,%rax), %r10d	#, _1879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	992(%rsp), %r11d	# %sfp, _1823
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r10d, %esi	# _1879, _1880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%r10d, 896(%rsp)	# _1879, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %edi	# _1884, _1885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %esi, %esi	#, _1880, _1881
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%edi, %edx	# _1885, _1886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %r10d	#, _1886, _1887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ebx, %edx	#, _1895, _1896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%edx, %r11d	# _1896, _1897
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%r10d, %r8d	# _1887, _1888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	928(%rsp), %ebx	# %sfp, _1809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r8d, %ecx	# _1888, _1889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _1889, x13
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %edi	# x13, _1891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r11d, %ebx	# _1897, _1809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%edi, %r10d	# _1891, _1892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %ebx, %ebx	#, _1898, _1899
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%ebx, %r12d	# _1899, _1900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %r10d, %r10d	#, _1892, _1893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r12d, %edx	# _1900, _1901
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %edx, %edx	#, _1901, _1902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edx, %r11d	# _1902, _1903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r11d, %ebx	# _1903, _1904
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	subl	$1, 880(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %ebx, %ebx	#, _1904, _1905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	jne	.L21	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	addl	$1634760805, %r14d	#, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	848(%rsp), %eax	# %sfp, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	512(%rsp), %edx	# %sfp, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	addl	$2036477234, %r8d	#, _54
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vmovd	%r14d, %xmm1	# _48, _48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	leal	857760878(%r9), %r14d	#, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	movl	596(%rsp), %r9d	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	vmovd	%eax, %xmm4	# _84, _84
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	movl	508(%rsp), %eax	# %sfp, _211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:354:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	addl	580(%rsp), %edi	# %sfp, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vmovd	%edx, %xmm7	# _90, _90
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	addl	$1797285236, %r12d	#, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	addl	%r9d, %ebx	# _193, _60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	addl	516(%rsp), %ecx	# %sfp, _87
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:354:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	addl	576(%rsp), %r11d	# %sfp, _75
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	vmovd	%ebx, %xmm3	# _60, _60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	movl	588(%rsp), %ebx	# %sfp, _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %ecx, %xmm4, %xmm4	# _87, _84, tmp4885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	movl	912(%rsp), %r9d	# %sfp, _1869
	addl	592(%rsp), %r9d	# %sfp, _1869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r14d, %xmm1, %xmm1	# _51, _48, tmp4895
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%xmm16, %r14	# tmp4915, _3201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	addl	%esi, %ebx	# _1881, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	movl	584(%rsp), %esi	# %sfp, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r9d, %xmm3, %xmm3	# _63, _60, tmp4892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:353:         block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
	addl	%r10d, %esi	# _1893, _69
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:354:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	movl	524(%rsp), %r10d	# %sfp, _205
	addl	%r13d, %r10d	# _1867, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:355:         block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
	leal	(%rax,%r15), %r13d	#, _93
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	movq	608(%rsp), %rax	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpextrq	$1, %xmm16, %r15	# tmp4915, _3201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpinsrd	$1, %r13d, %xmm7, %xmm2	# _93, _90, tmp4884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:354:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	vmovd	%r10d, %xmm5	# _78, _78
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vmovd	%edi, %xmm7	# _72, _72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:354:         block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
	movl	896(%rsp), %r10d	# %sfp, _1879
	addl	520(%rsp), %r10d	# %sfp, _1879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpunpcklqdq	%xmm2, %xmm4, %xmm4	# tmp4884, tmp4885, tmp4883
	vpinsrd	$1, %r11d, %xmm7, %xmm2	# _75, _72, tmp4888
	vpinsrd	$1, %r10d, %xmm5, %xmm5	# _81, _78, tmp4887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpextrq	$1, %xmm16, %r11	# tmp4915,
	vmovq	%xmm16, %r10	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpunpcklqdq	%xmm5, %xmm2, %xmm2	# tmp4887, tmp4888, tmp4886
	vmovd	%ebx, %xmm5	# _66, _66
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:356:         memcpy(out, block, 64);
	movq	544(%rsp), %rbx	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vinserti32x4	$0x1, %xmm4, %ymm2, %ymm2	# tmp4883, tmp4886, tmp4882
	vpinsrd	$1, %esi, %xmm5, %xmm4	# _69, _66, tmp4891
	vmovd	%r8d, %xmm5	# _54, _54
	vpunpcklqdq	%xmm4, %xmm3, %xmm3	# tmp4891, tmp4892, tmp4890
	vpinsrd	$1, %r12d, %xmm5, %xmm4	# _57, _54, tmp4894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpextrq	$1, %xmm5, %rdx	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vpunpcklqdq	%xmm4, %xmm1, %xmm1	# tmp4894, tmp4895, tmp4893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpextrq	$1, %xmm16, %rsi	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:352:         block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
	vinserti32x4	$0x1, %xmm3, %ymm1, %ymm1	# tmp4890, tmp4893, tmp4889
	vinserti32x8	$0x1, %ymm2, %zmm1, %zmm1	# tmp4882, tmp4889, _8010
	vpxord	(%rax), %zmm1, %zmm1	# MEM <vector(64) unsigned char> [(char * {ref-all})plaintext_2743], _8010, vect__49.387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vextracti64x2	$1, %ymm1, %xmm2	#, tmp4898, _4940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpextrq	$1, %xmm1, %rax	# tmp4899, _4937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:356:         memcpy(out, block, 64);
	vmovdqu8	%zmm1, (%rbx)	# vect__49.387, MEM <vector(64) unsigned char> [(char * {ref-all})out_3126]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%xmm16, %rbx	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	valignq	$3, %ymm1, %ymm1, %ymm3	#, tmp4898, _4942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	%rax, %r9	# _4937, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovq	%xmm1, %r8	# tmp4899, _4935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vextracti64x4	$0x1, %zmm1, %ymm1	# vect__49.387, tmp4920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovq	%xmm1, %rcx	# tmp4921, _4945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vmovdqa	%xmm2, %xmm5	# _n, _n
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _n, _n, _n
	vpunpcklqdq	%xmm3, %xmm5, %xmm5	# _4942, _n,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	valignq	$3, %ymm1, %ymm1, %ymm3	#, tmp4920, _4952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpextrq	$1, %xmm5, %rdx	# _n, _n
	vmovq	%xmm5, %rax	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%rax, %r14	# _n, _3201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rax, %r12	# _n, _3203
	movq	%rdx, %r13	# _n, _3203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdx, %rax	# _3206, _3206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rdx, %r12	#, _3203, _3203
	shrq	$50, %r13	#, _3203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%rdx, %r15	# _n, _3201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%edx, %edx	# _3206
	shrq	$36, %rax	#, _3206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%rbx, %r12	# tmp4915, _3203
	andq	%rsi, %r13	#, _3203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%r14, 912(%rsp)	# _3201, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rax	#, _3206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %r14	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	movq	%r15, 920(%rsp)	# _3201, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vpextrq	$1, %xmm16, %r15	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rdx	#, _3206
	movq	%rax, 880(%rsp)	# _3206, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vmovq	%xmm0, %rax	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rdx, 888(%rsp)	# _3206, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpextrq	$1, %xmm1, %rdx	# tmp4921, _4947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vextracti64x2	$1, %ymm1, %xmm1	#, tmp4920, _4950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	xchgq	%rcx, %rdx	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%r13, 904(%rsp)	# _3203, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%rdx, %rbx	# _n, _3219
	andq	%rcx, %rsi	# _n, _3219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rcx, %rdi	# _n, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%r12, 896(%rsp)	# _3203, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%rbx, %xmm2	# _3219, _3219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rdi	#, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%xmm16, %rbx	# tmp4915, _3237
	vpinsrq	$1, %rsi, %xmm2, %xmm2	#, _3219, _3219, _3219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rdx, %rsi	# _n, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rcx, %rdx	# _3224, _3224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r11, %rdi	#, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rcx, %rsi	#, _3221, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rdx	#, _3224
	xorl	%ecx, %ecx	# _3224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r10, %rsi	# tmp4915, _3221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rdx	#, _3224
	vmovq	%rdx, %xmm4	# _3224, _3225
	adcq	$0, %rcx	#, _3224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpextrq	$1, %xmm7, %rdx	# _n, _n
	vmovdqa	%xmm1, %xmm7	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rcx, %xmm4, %xmm4	#, _3224, _3225, _3225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%rsi, %xmm6	# _3221, _3222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpinsrq	$1, %rdx, %xmm7, %xmm7	#, _n, _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpextrq	$1, %xmm16, %rsi	# tmp4915, _3237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %rdi, %xmm6, %xmm6	#, _3221, _3222, _3222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:213:         unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	vpunpcklqdq	%xmm3, %xmm7, %xmm7	# _4952, _n,
	vmovq	%xmm7, %rdx	# _n, _n
	vpextrq	$1, %xmm7, %rcx	# _n, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%rdx, %rbx	# _n, _3237
	andq	%rcx, %rsi	# _n, _3237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rcx, %rdi	# _n, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vmovq	%rbx, %xmm10	# _3237, _3237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rdi	#, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	vpinsrq	$1, %rsi, %xmm10, %xmm10	#, _3237, _3237, _3237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%rdx, %rsi	# _n, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%rcx, %rdx	# _3242, _3242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r11, %rdi	#, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %rcx, %rsi	#, _3239, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rdx	#, _3242
	xorl	%ecx, %ecx	# _3242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%r10, %rsi	# tmp4915, _3239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rdx	#, _3242
	adcq	$0, %rcx	#, _3242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r8, %r10	# _n, _3183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%rsi, %xmm8	# _3239, _3240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:214:         m[i][0] = _n & MASK50;
	andq	%r9, %r11	# _n, _3183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vmovq	%rdx, %xmm3	# _3242, _3243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	addq	%rax, %r10	# acc, _1922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%r8, %rsi	# _n, _3185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vpextrq	$1, %xmm0, %rdx	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpinsrq	$1, %rdi, %xmm8, %xmm8	#, _3239, _3240, _3240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	movq	%r9, %rdi	# _n, _3185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	adcq	%rdx, %r11	# acc, _1922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vmovq	%xmm16, %rax	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrdq	$50, %r9, %rsi	#, _3185, _3185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	vpextrq	$1, %xmm16, %rdx	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	shrq	$50, %rdi	#, _3185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%rax, %rsi	# tmp4915, _3186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vmovq	%xmm12, %rax	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%r11, %rbx	# _1922, _3113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	vpinsrq	$1, %rcx, %xmm3, %xmm3	#, _3242, _3243, _3243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:215:         m[i][1] = (_n >> 50) & MASK50;
	andq	%rdx, %rdi	#, _3186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%r10, %rcx	# _1922, _3113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	addq	%rax, %rsi	# acc$16, _1925
	vpextrq	$1, %xmm12, %rdx	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %rax	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	adcq	%rdx, %rdi	# acc$16, _1925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %r11, %rcx	#, _3113, _3113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vpextrq	$1, %xmm30, %rdx	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %rbx	#, _3113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%rcx, %rsi	# _3113, _3114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	movq	%r9, %rcx	# _3188, _3188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	%rbx, %rdi	# _3113, _3114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	shrq	$36, %rcx	#, _3188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%rax, %r10	# tmp4915, _3117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	xorl	%ebx, %ebx	# _3188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	vmovq	%xmm30, %rax	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	addq	$268435456, %rcx	#, _3189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rsi, %r8	# _3114, _3124
	movq	%rdi, %r9	# _3114, _3124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:216:         m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
	adcq	$0, %rbx	#, _3189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	addq	%rax, %rcx	# acc$32, _1928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %rax	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:220:     T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
	adcq	%rdx, %rbx	# acc$32, _1928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rdi, %r8	#, _3124, _3124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm29, %rdx	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %r9	#, _3124
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rcx	# _3124, _3125
	adcq	%r9, %rbx	# _3124, _3125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rcx, %r8	# _3125, _3135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%rax, %rsi	# tmp4915, _3128
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %rbx, %r8	#, _3135, _3135
	movq	%rbx, %r9	# _3125, _3135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm29, %rax	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %r9	#, _3135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rax	# _3135, acc$48
	adcq	%r9, %rdx	# _3135, acc$48
	vmovq	%rax, %xmm12	# acc$48, _3136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %rax	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, acc$48, _3136, _3136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%rax, %rcx	# tmp4915, _3139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm31, %rax	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm12, %r9	# _3136, _3146
	vmovq	%xmm12, %r8	# _3136, _3146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %r9, %r8	#, _3146, _3146
	shrq	$50, %r9	#, _3146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	%r8, %rax	# _3146, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %r8	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	adcq	%r9, %rdx	# _3146, acc$64
	vmovq	%rax, %xmm0	# acc$64, _3147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm12, %rax	# _3136, _3136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, acc$64, _3147, _3147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r8, %rax	# tmp4915, _3136
	vpextrq	$1, %xmm12, %rdx	# _3136, _3136
	vpextrq	$1, %xmm16, %r9	# tmp4915,
	movq	%rax, 960(%rsp)	# _3136, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vmovq	%xmm0, %r8	# _3147, _3157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm0, %rax	# _3147, _3147
	andq	%r9, %rdx	#, _3136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	vpextrq	$1, %xmm0, %r9	# _3147, _3157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, 968(%rsp)	# _3136, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrdq	$50, %r9, %r8	#, _3157, _3157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vpextrq	$1, %xmm0, %rdx	# _3147, _3147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	shrq	$50, %r9	#, _3157
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	addq	864(%rsp), %r8	# %sfp, _3158
	adcq	872(%rsp), %r9	# %sfp, _3158
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %rax	# tmp4915, _3147
	andq	%r15, %rdx	#, _3147
	movq	%rax, 928(%rsp)	# _3147, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%r8, %rax	# _3158, _3168
	shrdq	$50, %r9, %rax	#, _3168, _3168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	movq	%rdx, 936(%rsp)	# _3147, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%r9, %rdx	# _3158, _3168
	shrq	$50, %rdx	#, _3168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rax, %r14	# _3168, _3168
	vmovq	%xmm27, %rax	# acc$96, acc$96
	addq	%r14, %rax	# _3168, acc$96
	movq	%rdx, %r15	# _3168, _3168
	vpextrq	$1, %xmm27, %rdx	# acc$96, acc$96
	adcq	%r15, %rdx	# _3168, acc$96
	movq	%rax, %r12	# acc$96, _3169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	vmovq	%xmm16, %r14	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:224:         T[i+1] += T[i] >> 50;
	movq	%rdx, %r13	# acc$96, _3169
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8672
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:225:         T[i] &= MASK50;
	andq	%r14, %r8	# tmp4915, _3172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	624(%rsp), %rax, %rdx	# %sfp, _215, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%r12, 992(%rsp)	# _3169, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	movq	640(%rsp), %r12	# %sfp, _5715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	%r13, 1000(%rsp)	# _3169, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	vmovq	%rax, %xmm0	# _215, _215
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _215, _215, _215
	movq	656(%rsp), %rdx	# %sfp, tmp7222
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _215, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7637, _7637
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _215, _215
	addq	%r14, %rax	# _7637, _215
	adcq	%r15, %rdx	# _7637, _215
	vmovq	%rax, %xmm0	# _215, _2557
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _215, _2557, _2557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp7226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _2557, _2557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5046, _5046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _2557, _2557
	addq	%r14, %rax	# _5046, _2557
	adcq	%r15, %rdx	# _5046, _2557
	vmovq	%rax, %xmm0	# _2557, _6820
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _2557, _6820, _6820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1024(%rsp), %rdx	# %sfp, tmp7230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6820, _6820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5086, _5086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6820, _6820
	addq	%r14, %rax	# _5086, _6820
	adcq	%r15, %rdx	# _5086, _6820
	vmovq	%rax, %xmm0	# _6820, _6826
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6820, _6826, _6826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7234
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6826, _6826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r14, %r15	# %sfp, _5126, _5126
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6826, _6826
	addq	%r14, %rax	# _5126, _6826
	adcq	%r15, %rdx	# _5126, _6826
	vmovq	%rax, %xmm0	# _6826, _6835
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6826, _6835, _6835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6835, _6835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %r14, %r15	# %sfp, _5166, _5166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6835, _6835
	addq	%r14, %rax	# _5166, _6835
	adcq	%r15, %rdx	# _5166, _6835
	vmovq	%rax, %xmm0	# _6835, _6841
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6835, _6841, _6841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp7242
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6841, _6841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %r14, %r15	# _3172, _5206, _5206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6841, _6841
	addq	%r14, %rax	# _5206, _6841
	adcq	%r15, %rdx	# _5206, _6841
	vmovq	%rax, %xmm0	# _6841, _6850
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6841, _6850, _6850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6850, _6850
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r14, %r15	# %sfp, _5246, _5246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6850, _6850
	addq	%r14, %rax	# _5246, _6850
	adcq	%r15, %rdx	# _5246, _6850
	vmovq	%rax, %xmm0	# _6850, _2648
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6850, _2648, _2648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp4982,
	vmovq	%xmm0, %r14	# _2648, _2648
	salq	$3, %rax	#, tmp4982
	vpextrq	$1, %xmm0, %r15	# _2648, _2648
	subq	%r14, %rax	# _2648, tmp4982
	sbbq	%r15, %rdx	# _2648,
	shldq	$4, %rax, %rdx	#, tmp4984,
	salq	$4, %rax	#, tmp4984
	movq	%rax, %r14	# tmp4984, tmp4984
	vmovq	%xmm0, %rax	# _2648, _2648
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp4984, _2648
	vpextrq	$1, %xmm0, %rdx	# _2648, _2648
	adcq	%r15, %rdx	#, _2648
	vmovq	%rax, %xmm14	# _2648, _1379
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _2648, _1379, _1379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _3237, tmp7256
	mulx	832(%rsp), %r14, %r15	# %sfp, _7718, _7718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _3219, tmp7258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%r14, %xmm0	# _7718, _7718
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, _7718, _7718, _7718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	%r12, %r14, %r15	# _5715, _8020, _8020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	movq	832(%rsp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _7718, _7718
	vpextrq	$1, %xmm0, %rdx	# _7718, _7718
	addq	%r14, %rax	# _8020, _7718
	adcq	%r15, %rdx	# _8020, _7718
	vmovq	%rax, %xmm0	# _7718, _6914
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7718, _6914, _6914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp7262
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _6914, _6914
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _7978, _7978
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _6914, _6914
	addq	%r14, %rax	# _7978, _6914
	adcq	%r15, %rdx	# _7978, _6914
	vmovq	%rax, %xmm0	# _6914, _6927
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6914, _6927, _6927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp7266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _6927, _6927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4964, _4964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm0, %rdx	# _6927, _6927
	addq	%r14, %rax	# _4964, _6927
	adcq	%r15, %rdx	# _4964, _6927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r14	# _6927, _7717
	vmovq	%xmm14, %rax	# _1379, _1379
	addq	%r14, %rax	# _7717, _1379
	movq	%rdx, %r15	# _6927, _7717
	vpextrq	$1, %xmm14, %rdx	# _1379, _1379
	adcq	%r15, %rdx	# _7717, _1379
	vmovq	%rax, %xmm14	# _1379, _1325
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _1379, _1325, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _3222, tmp7272
	mulx	640(%rsp), %r14, %r15	# %sfp, _7631, _7631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm10, %rdx	# _3237, tmp7274
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%r14, %xmm12	# _7631, _7631
	vpinsrq	$1, %r15, %xmm12, %xmm12	#, _7631, _7631, _7631
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	mulx	816(%rsp), %r14, %r15	# %sfp, _7714, _7714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _7631, _7631
	vpextrq	$1, %xmm12, %rdx	# _7631, _7631
	addq	%r14, %rax	# _7714, _7631
	adcq	%r15, %rdx	# _7714, _7631
	vmovq	%rax, %xmm12	# _7631, _4553
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _7631, _4553, _4553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rdx	# _3240, tmp7278
	mulx	%r12, %r14, %r15	# r0, _7595, _7595
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _4553, _4553
	vpextrq	$1, %xmm12, %rdx	# _4553, _4553
	addq	%r14, %rax	# _7595, _4553
	adcq	%r15, %rdx	# _7595, _4553
	vmovq	%rax, %xmm12	# _4553, _4550
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _4553, _4550, _4550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _3219, tmp7282
	mulx	736(%rsp), %r14, %r15	# %sfp, _8025, _8025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _4550, _4550
	vpextrq	$1, %xmm12, %rdx	# _4550, _4550
	addq	%r14, %rax	# _8025, _4550
	adcq	%r15, %rdx	# _8025, _4550
	vmovq	%rax, %xmm12	# _4550, _8137
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _4550, _8137, _8137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	704(%rsp), %rdx	# %sfp, tmp7286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8137, _8137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7673, _7673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm12, %rdx	# _8137, _8137
	addq	%r14, %rax	# _7673, _8137
	adcq	%r15, %rdx	# _7673, _8137
	vmovq	%rax, %xmm12	# _8137, _8141
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8137, _8141, _8141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp7290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _8141, _8141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _7984, _7984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm12, %rdx	# _8141, _8141
	addq	%r14, %rax	# _7984, _8141
	adcq	%r15, %rdx	# _7984, _8141
	vmovq	%rax, %xmm12	# _8141, _2561
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _8141, _2561, _2561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp7294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _2561, _2561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4970, _4970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm12, %rdx	# _2561, _2561
	addq	%r14, %rax	# _4970, _2561
	adcq	%r15, %rdx	# _4970, _2561
	vmovq	%rax, %xmm12	# _2561, _2560
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _2561, _2560, _2560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp7298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm12, %rax	# _2560, _2560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5010, _5010
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm12, %rdx	# _2560, _2560
	addq	%r14, %rax	# _5010, _2560
	adcq	%r15, %rdx	# _5010, _2560
	vmovq	%rax, %xmm12	# _2560, _7594
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _2560, _7594, _7594
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8671
	mulx	656(%rsp), %rax, %rdx	# %sfp, _379, _379
	vmovq	%rax, %xmm0	# _379, _379
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _379, _379, _379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp7303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _379, _379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5092, _5092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _379, _379
	addq	%r14, %rax	# _5092, _379
	adcq	%r15, %rdx	# _5092, _379
	vmovq	%rax, %xmm0	# _379, _6948
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _379, _6948, _6948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6948, _6948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1024(%rsp), %r14, %r15	# %sfp, _5132, _5132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6948, _6948
	addq	%r14, %rax	# _5132, _6948
	adcq	%r15, %rdx	# _5132, _6948
	vmovq	%rax, %xmm0	# _6948, _6952
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6948, _6952, _6952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6952, _6952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r14, %r15	# %sfp, _5172, _5172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6952, _6952
	addq	%r14, %rax	# _5172, _6952
	adcq	%r15, %rdx	# _5172, _6952
	vmovq	%rax, %xmm0	# _6952, _6965
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6952, _6965, _6965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp7315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6965, _6965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %r14, %r15	# _3172, _5212, _5212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6965, _6965
	addq	%r14, %rax	# _5212, _6965
	adcq	%r15, %rdx	# _5212, _6965
	vmovq	%rax, %xmm0	# _6965, _6969
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6965, _6969, _6969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7319
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _6969, _6969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %r14, %r15	# %sfp, _5252, _5252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm0, %rdx	# _6969, _6969
	addq	%r14, %rax	# _5252, _6969
	adcq	%r15, %rdx	# _5252, _6969
	vmovq	%rax, %xmm0	# _6969, _2638
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _6969, _2638, _2638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp5020,
	vmovq	%xmm0, %r14	# _2638, _2638
	salq	$3, %rax	#, tmp5020
	vpextrq	$1, %xmm0, %r15	# _2638, _2638
	subq	%r14, %rax	# _2638, tmp5020
	sbbq	%r15, %rdx	# _2638,
	shldq	$4, %rax, %rdx	#, tmp5022,
	salq	$4, %rax	#, tmp5022
	movq	%rax, %r14	# tmp5022, tmp5022
	vmovq	%xmm0, %rax	# _2638, _2638
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp5022, _2638
	vpextrq	$1, %xmm0, %rdx	# _2638, _2638
	adcq	%r15, %rdx	#, _2638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r14	# _2638, _1273
	vmovq	%xmm12, %rax	# _7594, _7594
	addq	%r14, %rax	# _1273, _7594
	movq	%rdx, %r15	# _2638, _1273
	vpextrq	$1, %xmm12, %rdx	# _7594, _7594
	adcq	%r15, %rdx	# _1273, _7594
	vmovq	%rax, %xmm12	# _7594, _1292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm14, %rax	# _1325, c_2926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _7594, _1292, _1292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm14, %rdx	# _1325, c_2926
	shrdq	$50, %rdx, %rax	#, c_2926, c_2926
	shrq	$50, %rdx	#, c_2926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# c_2926, c_2926
	vmovq	%xmm12, %rax	# _1292, _1292
	movq	%rdx, %r15	# c_2926, c_2926
	addq	%r14, %rax	# c_2926, _1292
	vpextrq	$1, %xmm12, %rdx	# _1292, _1292
	adcq	%r15, %rdx	# c_2926, _1292
	vmovq	%rax, %xmm12	# _1292, _2915
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _1292, _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm3, %rdx	# _3243, tmp8670
	mulx	%r12, %r14, %r15	# r0, _74, _74
	movq	856(%rsp), %r12	# %sfp, r2
	vmovq	%xmm10, %rdx	# _3237, tmp7335
	vmovq	%r14, %xmm30	# _74, _74
	vpinsrq	$1, %r15, %xmm30, %xmm30	#, _74, _74, _74
	mulx	%r12, %r14, %r15	# r2, _7709, _7709
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _74, _74
	vpextrq	$1, %xmm30, %rdx	# _74, _74
	addq	%r14, %rax	# _7709, _74
	adcq	%r15, %rdx	# _7709, _74
	vmovq	%rax, %xmm30	# _74, _5794
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _74, _5794, _5794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rdx	# _3240, tmp7340
	mulx	816(%rsp), %r14, %r15	# %sfp, _7591, _7591
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _5794, _5794
	vpextrq	$1, %xmm30, %rdx	# _5794, _5794
	addq	%r14, %rax	# _7591, _5794
	adcq	%r15, %rdx	# _7591, _5794
	vmovq	%rax, %xmm30	# _5794, _5748
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _5794, _5748, _5748
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3225, tmp7344
	mulx	640(%rsp), %r14, %r15	# %sfp, _2730, _2730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _5748, _5748
	vpextrq	$1, %xmm30, %rdx	# _5748, _5748
	addq	%r14, %rax	# _2730, _5748
	adcq	%r15, %rdx	# _2730, _5748
	vmovq	%rax, %xmm30	# _5748, _5702
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _5748, _5702, _5702
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _3222, tmp7348
	mulx	736(%rsp), %r14, %r15	# %sfp, _7626, _7626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _5702, _5702
	vpextrq	$1, %xmm30, %rdx	# _5702, _5702
	addq	%r14, %rax	# _7626, _5702
	adcq	%r15, %rdx	# _7626, _5702
	vmovq	%rax, %xmm30	# _5702, _5656
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _5702, _5656, _5656
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _3219, tmp7352
	mulx	752(%rsp), %r14, %r15	# %sfp, _8030, _8030
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _5656, _5656
	vpextrq	$1, %xmm30, %rdx	# _5656, _5656
	addq	%r14, %rax	# _8030, _5656
	adcq	%r15, %rdx	# _8030, _5656
	vmovq	%rax, %xmm30	# _5656, _5610
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _5656, _5610, _5610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _5610, _5610
	mulx	704(%rsp), %r14, %r15	# %sfp, _2629, _2629
	vpextrq	$1, %xmm30, %rdx	# _5610, _5610
	addq	%r14, %rax	# _2629, _5610
	adcq	%r15, %rdx	# _2629, _5610
	vmovq	%rax, %xmm30	# _5610, _4592
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _5610, _4592, _4592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	672(%rsp), %rdx	# %sfp, tmp7359
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _4592, _4592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7667, _7667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm30, %rdx	# _4592, _4592
	addq	%r14, %rax	# _7667, _4592
	adcq	%r15, %rdx	# _7667, _4592
	vmovq	%rax, %xmm30	# _4592, _4589
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4592, _4589, _4589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp7363
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _4589, _4589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _7990, _7990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm30, %rdx	# _4589, _4589
	addq	%r14, %rax	# _7990, _4589
	adcq	%r15, %rdx	# _7990, _4589
	vmovq	%rax, %xmm30	# _4589, _4586
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4589, _4586, _4586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp7367
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _4586, _4586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4976, _4976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm30, %rdx	# _4586, _4586
	addq	%r14, %rax	# _4976, _4586
	adcq	%r15, %rdx	# _4976, _4586
	vmovq	%rax, %xmm30	# _4586, _4574
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4586, _4574, _4574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp7371
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _4574, _4574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5016, _5016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm30, %rdx	# _4574, _4574
	addq	%r14, %rax	# _5016, _4574
	adcq	%r15, %rdx	# _5016, _4574
	vmovq	%rax, %xmm30	# _4574, _4571
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4574, _4571, _4571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp7375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vmovq	%xmm30, %rax	# _4571, _4571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5056, _5056
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpextrq	$1, %xmm30, %rdx	# _4571, _4571
	addq	%r14, %rax	# _5056, _4571
	adcq	%r15, %rdx	# _5056, _4571
	vmovq	%rax, %xmm30	# _4571, _4568
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4571, _4568, _4568
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7379
	mulx	1008(%rsp), %r14, %r15	# %sfp, _5138, _5138
	movq	928(%rsp), %rdx	# %sfp, tmp7381
	vmovq	%r14, %xmm0	# _5138, _5138
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, _5138, _5138, _5138
	mulx	1024(%rsp), %r14, %r15	# %sfp, _5178, _5178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5138, _5138
	vpextrq	$1, %xmm0, %rdx	# _5138, _5138
	addq	%r14, %rax	# _5178, _5138
	adcq	%r15, %rdx	# _5178, _5138
	vmovq	%rax, %xmm0	# _5138, _5179
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5138, _5179, _5179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp7385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5179, _5179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %r14, %r15	# _3172, _5218, _5218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm0, %rdx	# _5179, _5179
	addq	%r14, %rax	# _5218, _5179
	adcq	%r15, %rdx	# _5218, _5179
	vmovq	%rax, %xmm0	# _5179, _5219
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5179, _5219, _5219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm0, %rax	# _5219, _5219
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %r14, %r15	# %sfp, _5258, _5258
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm0, %rdx	# _5219, _5219
	addq	%r14, %rax	# _5258, _5219
	adcq	%r15, %rdx	# _5258, _5219
	vmovq	%rax, %xmm0	# _5219, _5259
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _5219, _5259, _5259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp5057,
	vmovq	%xmm0, %r14	# _5259, _5259
	salq	$3, %rax	#, tmp5057
	vpextrq	$1, %xmm0, %r15	# _5259, _5259
	subq	%r14, %rax	# _5259, tmp5057
	sbbq	%r15, %rdx	# _5259,
	shldq	$4, %rax, %rdx	#, tmp5059,
	salq	$4, %rax	#, tmp5059
	movq	%rax, %r14	# tmp5059, tmp5059
	vmovq	%xmm0, %rax	# _5259, _5259
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp5059, _5259
	vpextrq	$1, %xmm0, %rdx	# _5259, _5259
	adcq	%r15, %rdx	#, _5259
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# _5259, _1105
	vmovq	%xmm30, %rax	# _4568, _4568
	addq	%r14, %rax	# _1105, _4568
	movq	%rdx, %r15	# _5259, _1105
	vpextrq	$1, %xmm30, %rdx	# _4568, _4568
	adcq	%r15, %rdx	# _1105, _4568
	vmovq	%rax, %xmm30	# _4568, _4556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm12, %rax	# _2915, c_2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4568, _4556, _4556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm12, %rdx	# _2915, c_2913
	shrdq	$50, %rdx, %rax	#, c_2913, c_2913
	shrq	$50, %rdx	#, c_2913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# c_2913, c_2913
	vmovq	%xmm30, %rax	# _4556, _4556
	movq	%rdx, %r15	# c_2913, c_2913
	addq	%r14, %rax	# c_2913, _4556
	vpextrq	$1, %xmm30, %rdx	# _4556, _4556
	adcq	%r15, %rdx	# c_2913, _4556
	vmovq	%rax, %xmm30	# _4556, _2902
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _4556, _2902, _2902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm3, %rdx	# _3243, tmp8668
	mulx	816(%rsp), %r14, %r15	# %sfp, _29, _29
	vmovq	%xmm8, %rdx	# _3240, tmp7405
	vmovq	%r14, %xmm0	# _29, _29
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, _29, _29, _29
	mulx	%r12, %r14, %r15	# r2, _7586, _7586
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _29, _29
	vpextrq	$1, %xmm0, %rdx	# _29, _29
	addq	%r14, %rax	# _7586, _29
	adcq	%r15, %rdx	# _7586, _29
	vmovq	%rax, %xmm8	# _29, _7220
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _29, _7220, _7220
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3225, tmp7410
	mulx	736(%rsp), %r14, %r15	# %sfp, _2720, _2720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7220, _7220
	vpextrq	$1, %xmm8, %rdx	# _7220, _7220
	addq	%r14, %rax	# _2720, _7220
	adcq	%r15, %rdx	# _2720, _7220
	vmovq	%rax, %xmm8	# _7220, _7226
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7220, _7226, _7226
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _3222, tmp7414
	mulx	752(%rsp), %r14, %r15	# %sfp, _7621, _7621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7226, _7226
	vpextrq	$1, %xmm8, %rdx	# _7226, _7226
	addq	%r14, %rax	# _7621, _7226
	adcq	%r15, %rdx	# _7621, _7226
	vmovq	%rax, %xmm8	# _7226, _7232
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7226, _7232, _7232
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _3219, tmp7418
	mulx	768(%rsp), %r14, %r15	# %sfp, _8135, _8135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7232, _7232
	vpextrq	$1, %xmm8, %rdx	# _7232, _7232
	addq	%r14, %rax	# _8135, _7232
	adcq	%r15, %rdx	# _8135, _7232
	vmovq	%rax, %xmm8	# _7232, _7238
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7232, _7238, _7238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8667
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7238, _7238
	mulx	672(%rsp), %r14, %r15	# %sfp, _2619, _2619
	vpextrq	$1, %xmm8, %rdx	# _7238, _7238
	addq	%r14, %rax	# _2619, _7238
	adcq	%r15, %rdx	# _2619, _7238
	vmovq	%rax, %xmm8	# _7238, _7244
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7238, _7244, _7244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	688(%rsp), %rdx	# %sfp, tmp7425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7244, _7244
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7661, _7661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _7244, _7244
	addq	%r14, %rax	# _7661, _7244
	adcq	%r15, %rdx	# _7661, _7244
	vmovq	%rax, %xmm8	# _7244, _7250
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7244, _7250, _7250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp7429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _7250, _7250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _7996, _7996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _7250, _7250
	addq	%r14, %rax	# _7996, _7250
	adcq	%r15, %rdx	# _7996, _7250
	vmovq	%rax, %xmm8	# _7250, _5898
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _7250, _5898, _5898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp7433
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _5898, _5898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4982, _4982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _5898, _5898
	addq	%r14, %rax	# _4982, _5898
	adcq	%r15, %rdx	# _4982, _5898
	vmovq	%rax, %xmm8	# _5898, _5892
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5898, _5892, _5892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp7437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _5892, _5892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5022, _5022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _5892, _5892
	addq	%r14, %rax	# _5022, _5892
	adcq	%r15, %rdx	# _5022, _5892
	vmovq	%rax, %xmm8	# _5892, _5886
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5892, _5886, _5886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp7441
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _5886, _5886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5062, _5062
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _5886, _5886
	addq	%r14, %rax	# _5062, _5886
	adcq	%r15, %rdx	# _5062, _5886
	vmovq	%rax, %xmm8	# _5886, _5840
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5886, _5840, _5840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm8, %rax	# _5840, _5840
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %r14, %r15	# %sfp, _5102, _5102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm8, %rdx	# _5840, _5840
	addq	%r14, %rax	# _5102, _5840
	adcq	%r15, %rdx	# _5102, _5840
	vmovq	%rax, %xmm8	# _5840, _25
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _5840, _25, _25
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7449
	mulx	1008(%rsp), %r14, %r15	# %sfp, _5184, _5184
	movq	1024(%rsp), %rdx	# %sfp, tmp7451
	vmovq	%r14, %xmm10	# _5184, _5184
	vpinsrq	$1, %r15, %xmm10, %xmm10	#, _5184, _5184, _5184
	mulx	%r8, %r14, %r15	# _3172, _5224, _5224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm10, %rax	# _5184, _5184
	vpextrq	$1, %xmm10, %rdx	# _5184, _5184
	addq	%r14, %rax	# _5224, _5184
	adcq	%r15, %rdx	# _5224, _5184
	vmovq	%rax, %xmm10	# _5184, _5225
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5184, _5225, _5225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	992(%rsp), %rdx	# %sfp, tmp7455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm10, %rax	# _5225, _5225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1104(%rsp), %r14, %r15	# %sfp, _5264, _5264
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vpextrq	$1, %xmm10, %rdx	# _5225, _5225
	addq	%r14, %rax	# _5264, _5225
	adcq	%r15, %rdx	# _5264, _5225
	vmovq	%rax, %xmm10	# _5225, _5265
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5225, _5265, _5265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp5092,
	vmovq	%xmm10, %r14	# _5265, _5265
	salq	$3, %rax	#, tmp5092
	vpextrq	$1, %xmm10, %r15	# _5265, _5265
	subq	%r14, %rax	# _5265, tmp5092
	sbbq	%r15, %rdx	# _5265,
	shldq	$4, %rax, %rdx	#, tmp5094,
	salq	$4, %rax	#, tmp5094
	movq	%rax, %r14	# tmp5094, tmp5094
	vmovq	%xmm10, %rax	# _5265, _5265
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp5094, _5265
	vpextrq	$1, %xmm10, %rdx	# _5265, _5265
	adcq	%r15, %rdx	#, _5265
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r14	# _5265, _1070
	vmovq	%xmm8, %rax	# _25, _25
	addq	%r14, %rax	# _1070, _25
	movq	%rdx, %r15	# _5265, _1070
	vpextrq	$1, %xmm8, %rdx	# _25, _25
	adcq	%r15, %rdx	# _1070, _25
	vmovq	%rax, %xmm8	# _25, _1066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm30, %rax	# _2902, c_2900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _25, _1066, _1066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm30, %rdx	# _2902, c_2900
	shrdq	$50, %rdx, %rax	#, c_2900, c_2900
	shrq	$50, %rdx	#, c_2900
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# c_2900, c_2900
	vmovq	%xmm8, %rax	# _1066, _1066
	movq	%rdx, %r15	# c_2900, c_2900
	addq	%r14, %rax	# c_2900, _1066
	vpextrq	$1, %xmm8, %rdx	# _1066, _1066
	adcq	%r15, %rdx	# c_2900, _1066
	vmovq	%rax, %xmm8	# _1066, _2889
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _1066, _2889, _2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm3, %rdx	# _3243, tmp8666
	mulx	%r12, %r14, %r15	# r2, _326, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3225, tmp7472
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%r14, %xmm0	# _326, _326
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, _326, _326, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	mulx	752(%rsp), %r14, %r15	# %sfp, _340, _340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _326, _326
	vpextrq	$1, %xmm0, %rdx	# _326, _326
	addq	%r14, %rax	# _340, _326
	adcq	%r15, %rdx	# _340, _326
	vmovq	%rax, %xmm0	# _326, _7146
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _326, _7146, _7146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rdx	# _3222, tmp7476
	mulx	768(%rsp), %r14, %r15	# %sfp, _7616, _7616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _7146, _7146
	vpextrq	$1, %xmm0, %rdx	# _7146, _7146
	addq	%r14, %rax	# _7616, _7146
	adcq	%r15, %rdx	# _7616, _7146
	vmovq	%rax, %xmm0	# _7146, _7152
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _7146, _7152, _7152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm2, %rdx	# _3219, tmp7480
	mulx	784(%rsp), %r14, %r15	# %sfp, _7734, _7734
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm0, %rax	# _7152, _7152
	vpextrq	$1, %xmm0, %rdx	# _7152, _7152
	addq	%r14, %rax	# _7734, _7152
	adcq	%r15, %rdx	# _7734, _7152
	vmovq	%rax, %xmm2	# _7152, _7163
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7152, _7163, _7163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8665
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7163, _7163
	mulx	688(%rsp), %r14, %r15	# %sfp, _2609, _2609
	vpextrq	$1, %xmm2, %rdx	# _7163, _7163
	addq	%r14, %rax	# _2609, _7163
	adcq	%r15, %rdx	# _2609, _7163
	vmovq	%rax, %xmm2	# _7163, _7170
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7163, _7170, _7170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	720(%rsp), %rdx	# %sfp, tmp7487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7170, _7170
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7655, _7655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7170, _7170
	addq	%r14, %rax	# _7655, _7170
	adcq	%r15, %rdx	# _7655, _7170
	vmovq	%rax, %xmm2	# _7170, _7180
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7170, _7180, _7180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp7491
	movq	624(%rsp), %r12	# %sfp, _7763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7180, _7180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _8002, _8002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7180, _7180
	addq	%r14, %rax	# _8002, _7180
	adcq	%r15, %rdx	# _8002, _7180
	vmovq	%rax, %xmm2	# _7180, _7193
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7180, _7193, _7193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp7495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7193, _7193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4988, _4988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7193, _7193
	addq	%r14, %rax	# _4988, _7193
	adcq	%r15, %rdx	# _4988, _7193
	vmovq	%rax, %xmm2	# _7193, _7198
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7193, _7198, _7198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp7499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7198, _7198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5028, _5028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7198, _7198
	addq	%r14, %rax	# _5028, _7198
	adcq	%r15, %rdx	# _5028, _7198
	vmovq	%rax, %xmm2	# _7198, _7203
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7198, _7203, _7203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1072(%rsp), %rdx	# %sfp, tmp7503
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7203, _7203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5068, _5068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7203, _7203
	addq	%r14, %rax	# _5068, _7203
	adcq	%r15, %rdx	# _5068, _7203
	vmovq	%rax, %xmm2	# _7203, _7208
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7203, _7208, _7208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7208, _7208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r14, %r15	# %sfp, _5108, _5108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7208, _7208
	addq	%r14, %rax	# _5108, _7208
	adcq	%r15, %rdx	# _5108, _7208
	vmovq	%rax, %xmm2	# _7208, _7214
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7208, _7214, _7214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7511
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vmovq	%xmm2, %rax	# _7214, _7214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1040(%rsp), %r14, %r15	# %sfp, _5148, _5148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:236:         for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
	vpextrq	$1, %xmm2, %rdx	# _7214, _7214
	addq	%r14, %rax	# _5148, _7214
	adcq	%r15, %rdx	# _5148, _7214
	vmovq	%rax, %xmm2	# _7214, _325
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _7214, _325, _325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp7515
	mulx	%r8, %r14, %r15	# _3172, _5230, _5230
	movq	992(%rsp), %rdx	# %sfp, tmp7517
	vmovq	%r14, %xmm10	# _5230, _5230
	vpinsrq	$1, %r15, %xmm10, %xmm10	#, _5230, _5230, _5230
	mulx	1024(%rsp), %r14, %r15	# %sfp, _5270, _5270
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	vmovq	%xmm10, %rax	# _5230, _5230
	vpextrq	$1, %xmm10, %rdx	# _5230, _5230
	addq	%r14, %rax	# _5270, _5230
	adcq	%r15, %rdx	# _5270, _5230
	vmovq	%rax, %xmm10	# _5230, _5271
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _5230, _5271, _5271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	shldq	$3, %rax, %rdx	#, tmp5125,
	vmovq	%xmm10, %r14	# _5271, _5271
	salq	$3, %rax	#, tmp5125
	vpextrq	$1, %xmm10, %r15	# _5271, _5271
	subq	%r14, %rax	# _5271, tmp5125
	sbbq	%r15, %rdx	# _5271,
	shldq	$4, %rax, %rdx	#, tmp5127,
	salq	$4, %rax	#, tmp5127
	movq	%rax, %r14	# tmp5127, tmp5127
	vmovq	%xmm10, %rax	# _5271, _5271
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp5127, _5271
	vpextrq	$1, %xmm10, %rdx	# _5271, _5271
	adcq	%r15, %rdx	#, _5271
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r14	# _5271, _1050
	vmovq	%xmm2, %rax	# _325, _325
	addq	%r14, %rax	# _1050, _325
	movq	%rdx, %r15	# _5271, _1050
	vpextrq	$1, %xmm2, %rdx	# _325, _325
	adcq	%r15, %rdx	# _1050, _325
	vmovq	%rax, %xmm2	# _325, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm8, %rax	# _2889, c_2887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _325, _447, _447
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm8, %rdx	# _2889, c_2887
	shrdq	$50, %rdx, %rax	#, c_2887, c_2887
	shrq	$50, %rdx	#, c_2887
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# c_2887, c_2887
	vmovq	%xmm2, %rax	# _447, _447
	movq	%rdx, %r15	# c_2887, c_2887
	addq	%r14, %rax	# c_2887, _447
	vpextrq	$1, %xmm2, %rdx	# _447, _447
	adcq	%r15, %rdx	# c_2887, _447
	vmovq	%rax, %xmm2	# _447, _2876
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _447, _2876, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3225, tmp7532
	mulx	768(%rsp), %r14, %r15	# %sfp, _2685, _2685
	vmovq	%xmm6, %rdx	# _3222, tmp7534
	vmovq	%r14, %xmm0	# _2685, _2685
	vpinsrq	$1, %r15, %xmm0, %xmm0	#, _2685, _2685, _2685
	mulx	784(%rsp), %r14, %r15	# %sfp, _7611, _7611
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm0, %rax	# _2685, _2685
	vpextrq	$1, %xmm0, %rdx	# _2685, _2685
	addq	%r14, %rax	# _7611, _2685
	adcq	%r15, %rdx	# _7611, _2685
	vmovq	%rax, %xmm6	# _2685, _7046
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2685, _7046, _7046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8664
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7046, _7046
	mulx	720(%rsp), %r14, %r15	# %sfp, _2527, _2527
	vpextrq	$1, %xmm6, %rdx	# _7046, _7046
	addq	%r14, %rax	# _2527, _7046
	adcq	%r15, %rdx	# _2527, _7046
	vmovq	%rax, %xmm6	# _7046, _7057
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7046, _7057, _7057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	800(%rsp), %rdx	# %sfp, tmp7541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7057, _7057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	896(%rsp), %r14, %r15	# %sfp, _7649, _7649
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7057, _7057
	addq	%r14, %rax	# _7649, _7057
	adcq	%r15, %rdx	# _7649, _7057
	vmovq	%rax, %xmm6	# _7057, _7063
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7057, _7063, _7063
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	%r12, %rdx	# _7763, tmp7545
	mulx	912(%rsp), %r14, %r15	# %sfp, _8008, _8008
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7063, _7063
	vpextrq	$1, %xmm6, %rdx	# _7063, _7063
	addq	%r14, %rax	# _8008, _7063
	adcq	%r15, %rdx	# _8008, _7063
	vmovq	%rax, %xmm6	# _7063, _7069
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7063, _7069, _7069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1024(%rsp), %rdx	# %sfp, tmp7549
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7069, _7069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r10, %r14, %r15	# _3117, _4994, _4994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7069, _7069
	addq	%r14, %rax	# _4994, _7069
	adcq	%r15, %rdx	# _4994, _7069
	vmovq	%rax, %xmm6	# _7069, _7075
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7069, _7075, _7075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1104(%rsp), %rdx	# %sfp, tmp7553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7075, _7075
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rsi, %r14, %r15	# _3128, _5034, _5034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7075, _7075
	addq	%r14, %rax	# _5034, _7075
	adcq	%r15, %rdx	# _5034, _7075
	vmovq	%rax, %xmm6	# _7075, _7081
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7075, _7081, _7081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1088(%rsp), %rdx	# %sfp, tmp7557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7081, _7081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %r14, %r15	# _3139, _5074, _5074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7081, _7081
	addq	%r14, %rax	# _5074, _7081
	adcq	%r15, %rdx	# _5074, _7081
	vmovq	%rax, %xmm6	# _7081, _7087
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7081, _7087, _7087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	960(%rsp), %rdx	# %sfp, tmp7561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7087, _7087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1072(%rsp), %r14, %r15	# %sfp, _5114, _5114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7087, _7087
	addq	%r14, %rax	# _5114, _7087
	adcq	%r15, %rdx	# _5114, _7087
	vmovq	%rax, %xmm6	# _7087, _7093
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7087, _7093, _7093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7093, _7093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1056(%rsp), %r14, %r15	# %sfp, _5154, _5154
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7093, _7093
	addq	%r14, %rax	# _5154, _7093
	adcq	%r15, %rdx	# _5154, _7093
	vmovq	%rax, %xmm6	# _7093, _7136
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7093, _7136, _7136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1040(%rsp), %rdx	# %sfp, tmp7569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm6, %rax	# _7136, _7136
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%r8, %r14, %r15	# _3172, _5194, _5194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vpextrq	$1, %xmm6, %rdx	# _7136, _7136
	addq	%r14, %rax	# _5194, _7136
	adcq	%r15, %rdx	# _5194, _7136
	vmovq	%rax, %xmm6	# _7136, _2684
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _7136, _2684, _2684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	992(%rsp), %rdx	# %sfp, tmp7573
	mulx	1008(%rsp), %rax, %rdx	# %sfp, _7610, _7610
	vmovq	%rax, %xmm10	# _7610, _7610
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _7610, _7610, _7610
	shldq	$3, %rax, %rdx	#, tmp5154,
	vmovq	%xmm10, %r14	# _7610, _7610
	salq	$3, %rax	#, tmp5154
	vpextrq	$1, %xmm10, %r15	# _7610, _7610
	subq	%r14, %rax	# _7610, tmp5154
	sbbq	%r15, %rdx	# _7610,
	shldq	$4, %rax, %rdx	#, tmp5156,
	salq	$4, %rax	#, tmp5156
	movq	%rax, %r14	# tmp5156, tmp5156
	vmovq	%xmm10, %rax	# _7610, _7610
	movq	%rdx, %r15	#,
	addq	%r14, %rax	# tmp5156, _7610
	vpextrq	$1, %xmm10, %rdx	# _7610, _7610
	adcq	%r15, %rdx	#, _7610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	movq	%rax, %r14	# _7610, _122
	vmovq	%xmm6, %rax	# _2684, _2684
	addq	%r14, %rax	# _122, _2684
	movq	%rdx, %r15	# _7610, _122
	vpextrq	$1, %xmm6, %rdx	# _2684, _2684
	adcq	%r15, %rdx	# _122, _2684
	vmovq	%rax, %xmm6	# _2684, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm2, %rax	# _2876, c_2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:240:         P[i-7] += P[i] * 113;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2684, _120, _120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm2, %rdx	# _2876, c_2874
	shrdq	$50, %rdx, %rax	#, c_2874, c_2874
	shrq	$50, %rdx	#, c_2874
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	movq	%rax, %r14	# c_2874, c_2874
	vmovq	%xmm6, %rax	# _120, _120
	movq	%rdx, %r15	# c_2874, c_2874
	addq	%r14, %rax	# c_2874, _120
	vpextrq	$1, %xmm6, %rdx	# _120, _120
	adcq	%r15, %rdx	# c_2874, _120
	vmovq	%rax, %xmm6	# _120, _2014
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _120, _2014, _2014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	880(%rsp), %rdx	# %sfp, tmp8663
	mulx	800(%rsp), %r14, %r15	# %sfp, _225, _225
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	vmovq	%xmm4, %rdx	# _3225, tmp7586
	mulx	784(%rsp), %rax, %rdx	# %sfp, _2675, _2675
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %r14	# _2675, _4324
	adcq	%rdx, %r15	# _2675, _4324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	movq	%r12, %rdx	# _7763, tmp7588
	mulx	896(%rsp), %r12, %r13	# %sfp, _7643, _7643
	movq	656(%rsp), %rdx	# %sfp, tmp7589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r14, %r12	# _4324, _7006
	adcq	%r15, %r13	# _4324, _7006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:234:         for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
	mulx	912(%rsp), %r14, %r15	# %sfp, _8014, _8014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1008(%rsp), %rdx	# %sfp, tmp7590
	mulx	%r10, %r10, %r11	# _3117, _5000, _5000
	movq	1024(%rsp), %rdx	# %sfp, tmp7591
	mulx	%rsi, %rsi, %rdi	# _3128, _5040, _5040
	movq	1104(%rsp), %rdx	# %sfp, tmp7592
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r12, %r14	# _7006, _7011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpextrq	$1, %xmm16, %r12	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r13, %r15	# _7006, _7011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	%rcx, %rcx, %rbx	# _3139, _5080, _5080
	movq	960(%rsp), %rdx	# %sfp, tmp7593
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r14, %r10	# _7011, _7015
	adcq	%r15, %r11	# _7011, _7015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	mulx	1088(%rsp), %rax, %rdx	# %sfp, _5120, _5120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r10, %rsi	# _7015, _7021
	adcq	%r11, %rdi	# _7015, _7021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%xmm16, %r11	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rsi, %rcx	# _7021, _7026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm16, %rsi	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rdi, %rbx	# _7021, _7026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm16, %rdi	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rcx	# _5120, _7031
	adcq	%rdx, %rbx	# _5120, _7031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	928(%rsp), %rdx	# %sfp, tmp7594
	mulx	1072(%rsp), %rax, %rdx	# %sfp, _5160, _5160
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rcx	# _5160, _7036
	adcq	%rdx, %rbx	# _5160, _7036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:231:         for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
	movq	1056(%rsp), %rdx	# %sfp, tmp7595
	mulx	%r8, %r8, %r9	# _3172, _5200, _5200
	movq	992(%rsp), %rdx	# %sfp, tmp7596
	mulx	1040(%rsp), %rax, %rdx	# %sfp, _5240, _5240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%r8, %rcx	# _5200, _7041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm14, %r8	# _1325, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%r9, %rbx	# _5200, _7041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm14, %r9	# _1325, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	addq	%rax, %rcx	# _5240, _2674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vmovq	%xmm6, %rax	# _2014, c_1842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:235:         for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
	adcq	%rdx, %rbx	# _5240, _2674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	vpextrq	$1, %xmm6, %rdx	# _2014, c_1842
	shrdq	$50, %rdx, %rax	#, c_1842, c_1842
	shrq	$50, %rdx	#, c_1842
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:245:         P[i] += c;
	addq	%rax, %rcx	# c_1842, _1448
	adcq	%rdx, %rbx	# c_1842, _1448
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	movq	%rcx, %rax	# _1448, c_1445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	movl	$113, %edx	#, tmp5184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rsi, %r8	# tmp4915, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:246:         c = P[i] >> 50;
	shrdq	$50, %rbx, %rax	#, c_1445, c_1445
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rdi, %r9	#, _1325
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	mulx	%rax, %rax, %rdx	# c_1445, _1995, _1995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	addq	%rax, %r8	# _1995, _1996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm12, %rax	# _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:250:     acc[0] += c * 113;
	adcq	%rdx, %r9	# _1995, _1996
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rsi, %rax	# tmp4915, _2915
	vpextrq	$1, %xmm12, %rdx	# _2915, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%r8, %rsi	# _1996, _3032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rdi, %rdx	#, _2915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %r9, %rsi	#, _3032, _3032
	movq	%r9, %rdi	# _1996, _3032
	shrq	$50, %rdi	#, _3032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rax, %rsi	# _2909, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%xmm16, %rax	# tmp4915, tmp4915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%rdx, %rdi	# _2909, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%rax, %r8	# tmp4915, _1996
	vpextrq	$1, %xmm16, %rdx	# tmp4915,
	andq	%rdx, %r9	#, _1996
	vmovq	%r8, %xmm0	# _1996, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm30, %r8	# _2902, _2902
	andq	%rax, %r8	# tmp4915, _2902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %r9, %xmm0, %xmm0	#, _1996, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rsi, %rax	# _3031, _3015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm30, %r9	# _2902, _2902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdi, %rax	#, _3015, _3015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rdx, %r9	#, _2902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdi, %rdx	# _3031, _3015
	shrq	$50, %rdx	#, _3015
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rax	# _2896, _3014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm8, %r8	# _2889, _2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%r9, %rdx	# _2896, _3014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r11, %rsi	# tmp4915, _3031
	andq	%r12, %rdi	#, _3031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r11, %r8	# tmp4915, _2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rsi, %xmm12	# _3031, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rax, %rsi	# _3014, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm8, %r9	# _2889, _2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdx, %rsi	#, _1563, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, _3031, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdx, %rdi	# _3014, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r12, %r9	#, _2889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdi	#, _1563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %r8	# _1563, _3003
	adcq	%rdi, %r9	# _1563, _3003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpextrq	$1, %xmm16, %rdi	# tmp4915,
	andq	%r11, %rax	# tmp4915, _3014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%r8, %rsi	# _3003, _2977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%rdi, %rdx	#, _3014
	vmovq	%rax, %xmm30	# _3014, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm2, %rax	# _2876, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %r9, %rsi	#, _2977, _2977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _3014, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm2, %rdx	# _2876, _2876
	andq	%r11, %rax	# tmp4915, _2876
	andq	%rdi, %rdx	#, _2876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%r9, %rdi	# _3003, _2977
	shrq	$50, %rdi	#, _2977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rax, %rsi	# _2870, _2976
	adcq	%rdx, %rdi	# _2870, _2976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r11, %r8	# tmp4915, _3003
	vpextrq	$1, %xmm16, %rdx	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rsi, %rax	# _2976, _1006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%rdx, %r9	#, _3003
	vmovq	%r8, %xmm29	# _3003, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vmovq	%xmm6, %r8	# _2014, _2014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdi, %rdx	# _2976, _1006
	shrdq	$50, %rdi, %rax	#, _1006, _1006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %r9, %xmm29, %xmm29	#, _3003, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r11, %r8	# tmp4915, _2014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrq	$50, %rdx	#, _1006
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm6, %r9	# _2014, _2014
	andq	%r12, %r9	#, _2014
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%r8, %rax	# _1794, _2965
	adcq	%r9, %rdx	# _1794, _2965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%r11, %rsi	# tmp4915, _2976
	andq	%r12, %rdi	#, _2976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%r11, %rcx	# tmp4915, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%rsi, %xmm31	# _2976, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rax, %rsi	# _2965, _2939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpinsrq	$1, %rdi, %xmm31, %xmm31	#, _2976, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	vpextrq	$1, %xmm16, %rdi	# tmp4915,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	shrdq	$50, %rdx, %rsi	#, _2939, _2939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:247:         acc[i] = P[i] & MASK50;
	andq	%rdi, %rbx	#, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	movq	%rdx, %rdi	# _2965, _2939
	shrq	$50, %rdi	#, _2939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	addq	%rsi, %rcx	# _2939, _1431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vpextrq	$1, %xmm16, %rsi	# tmp4915, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	adcq	%rdi, %rbx	# _2939, _1431
	vmovq	%rcx, %xmm27	# _1431, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%rdx, %rsi	# _2965, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:362:         plaintext += 64;
	addq	$64, 608(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:252:         acc[i+1] += acc[i] >> 50; 
	vpinsrq	$1, %rbx, %xmm27, %xmm27	#, _1431, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	vmovq	%xmm16, %rbx	# tmp4915, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:361:         out += 64;
	addq	$64, 544(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	andq	%rax, %rbx	# _2965, acc$80
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:363:         c12++;
	addl	$1, 848(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:362:         plaintext += 64;
	movq	608(%rsp), %rax	# %sfp, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:253:         acc[i] &= MASK50;
	movq	%rbx, 864(%rsp)	# acc$80, %sfp
	movq	%rsi, 872(%rsp)	# acc$80, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:342:     while (remaining_ptxt >= 64) {
	cmpq	448(%rsp), %rax	# %sfp, plaintext
	jne	.L20	#,
	movq	352(%rsp), %r13	# %sfp, _7992
	movq	600(%rsp), %rbx	# %sfp, plaintext
	movl	416(%rsp), %edi	# %sfp, c12
	movq	384(%rsp), %r11	# %sfp, remaining_ptxt
	movq	%r13, %rax	# _7992, _7992
	salq	$6, %rax	#, _7992
	andl	$63, %r11d	#, remaining_ptxt
	leal	1(%rdi,%r13), %edi	#, c12
	leaq	64(%rbx,%rax), %rbx	#, plaintext
	movq	%rbx, 600(%rsp)	# plaintext, %sfp
	movq	16(%rbp), %rbx	# out, tmp8658
	leaq	64(%rbx,%rax), %rax	#, tmp8659
	movq	%rax, 16(%rbp)	# tmp8659, out
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:368:     if (remaining_ptxt > 0) {
	testq	%r11, %r11	# remaining_ptxt
	je	.L75	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	508(%rsp), %eax	# %sfp, _211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:372:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	576(%rsp), %r10d	# %sfp, _2120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%edi, 1072(%rsp)	# c12, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$1797285236, %r8d	#, _2117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:372:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	580(%rsp), %edx	# %sfp, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:371:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	596(%rsp), %ecx	# %sfp, _2122
	movl	$10, 992(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$2036477234, %ebx	#, _2105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%eax, 1104(%rsp)	# _211, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	512(%rsp), %eax	# %sfp, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$857760878, %r13d	#, _2093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	$1634760805, %r15d	#, _2081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:372:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	520(%rsp), %r12d	# %sfp, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:372:         x8 = c8; x9 = c9; x10 = c10; x11 = c11;
	movl	524(%rsp), %r14d	# %sfp, _2084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%eax, 1024(%rsp)	# _210, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	516(%rsp), %eax	# %sfp, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:371:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	588(%rsp), %esi	# %sfp, _2098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movq	16(%rbp), %r9	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:373:         x12 = c12; x13 = c13; x14 = c14; x15 = c15;
	movl	%eax, 1056(%rsp)	# _209, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:371:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	584(%rsp), %eax	# %sfp, _199
	movl	%eax, 1040(%rsp)	# _199, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:371:         x4 = c4; x5 = c5; x6 = c6; x7 = c7;
	movl	592(%rsp), %eax	# %sfp, _195
	movl	%eax, 1088(%rsp)	# _195, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:370:         x0 = c0; x1 = c1; x2 = c2; x3 = c3;
	movl	%r10d, %eax	# _2120, _2120
	movl	%edx, %r10d	# _2108, _2108
	movl	%ecx, %edx	# _2122, _2122
.L23:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1072(%rsp), %ecx	# %sfp, _2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %r15d	# _2122, _2013
	addl	%esi, %ebx	# _2098, _2045
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r15d, %ecx	# _2013, _2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _2015, _2016
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r10d	# _2016, _2018
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r10d, %edx	# _2018, _2019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _2019, _2020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r15d	# _2020, _2021
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r15d, %ecx	# _2021, _2022
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _2022, _2023
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r10d	# _2023, _2024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r10d, %edx	# _2024, _2025
	movl	%r10d, 1008(%rsp)	# _2024, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1056(%rsp), %r10d	# %sfp, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _2025, _2026
	movl	%edx, 928(%rsp)	# _2026, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1088(%rsp), %edx	# %sfp, _2086
	addl	%edx, %r13d	# _2086, _2029
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %r10d	# _2029, _2107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %r10d, %r10d	#, _2031, _2032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%r10d, %eax	# _2032, _2034
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%eax, %edx	# _2034, _2086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _2035, _2036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r13d	# _2036, _2037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %r10d	# _2037, _2038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %r10d, %r10d	#, _2038, _2039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%r10d, %eax	# _2039, _2040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%eax, %edx	# _2040, _2041
	movl	%eax, 960(%rsp)	# _2040, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %eax	#, _2041, _2042
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1024(%rsp), %edx	# %sfp, _2119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	movl	%eax, 1088(%rsp)	# _2042, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %edx	# _2045, _2119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edx, %eax	#, _2119, _2048
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r14d	# _2048, _2050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r14d, %esi	# _2050, _2098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %esi, %edx	#, _2098, _2052
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %ebx	# _2052, _2053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %eax	# _2053, _2054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %esi	#, _2054, _2055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r14d	# _2055, _2056
	movl	%esi, 1024(%rsp)	# _2055, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1040(%rsp), %esi	# %sfp, _2110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1104(%rsp), %eax	# %sfp, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r14d, %edx	# _2056, _2057
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%esi, %r8d	# _2110, _2061
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _2057, _2058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r8d, %eax	# _2061, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %eax	#, _2063, _2064
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%eax, %r12d	# _2064, _2066
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r12d, %esi	# _2066, _2110
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %esi, %esi	#, _2067, _2068
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%esi, %r8d	# _2068, _2069
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r8d, %eax	# _2069, _2070
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %eax	#, _2070, _2071
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%eax, %r12d	# _2071, _2072
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %esi	# _2072, _2073
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	1088(%rsp), %r15d	# %sfp, _2075
	addl	%edx, %r13d	# _2058, _2087
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r15d, %eax	# _2075, _2076
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %esi, %esi	#, _2073, _2074
	movl	%esi, 1056(%rsp)	# _2074, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%r13d, %ecx	# _2087, _2088
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %eax, %esi	#, _2076, _2077
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1088(%rsp), %eax	# %sfp, _2042
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%esi, %r14d	# _2077, _2078
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _2088, _2089
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %r12d	# _2089, _2090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%r14d, %eax	# _2078, _2042
	xorl	%r12d, %edx	# _2090, _2058
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %eax, %eax	#, _2079, _2080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r15d	# _2080, _2081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r15d, %esi	# _2081, _2082
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %esi, %esi	#, _2082, _2083
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%esi, %r14d	# _2083, _2084
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%esi, 1104(%rsp)	# _2083, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r14d, %eax	# _2084, _2085
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %eax	#, _2085, _2086
	movl	%eax, 1088(%rsp)	# _2086, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %eax	#, _2058, _2092
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%eax, %r13d	# _2092, _2093
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r13d, %ecx	# _2093, _2094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	%r10d, %edx	# _2039, _2039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	1008(%rsp), %r10d	# %sfp, _2024
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _2094, _2095
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %r12d	# _2095, x11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%ecx, 1072(%rsp)	# _2095, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1056(%rsp), %ecx	# %sfp, _2074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r12d, %eax	# x11, _2097
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%ecx, %ebx	# _2074, _2099
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %eax, %esi	#, _2097, _2098
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	xorl	%ebx, %edx	# _2099, _2039
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %edx, %eax	#, _2039, _2101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	leal	(%r10,%rax), %edx	#, _2102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%edx, %ecx	# _2102, _2074
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %ecx, %ecx	#, _2103, _2104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%ecx, %ebx	# _2104, _2105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%ebx, %eax	# _2105, _2106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %eax, %r10d	#, _2106, _2107
	movl	%r10d, 1056(%rsp)	# _2107, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%edx, %r10d	# _2102, _2108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	928(%rsp), %edx	# %sfp, _2026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%r10d, %ecx	# _2108, _2109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	movl	960(%rsp), %eax	# %sfp, _2040
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %ecx, %ecx	#, _2109, _2110
	movl	%ecx, 1040(%rsp)	# _2110, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	addl	%edx, %r8d	# _2026, _2111
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	movl	1024(%rsp), %ecx	# %sfp, _2055
	xorl	%r8d, %ecx	# _2111, _2055
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:14:     *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
	rorx	$16, %ecx, %ecx	#, _2112, _2113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	addl	%ecx, %eax	# _2113, _2114
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	xorl	%eax, %edx	# _2114, _2026
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:15:     *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
	rorx	$20, %edx, %edx	#, _2115, _2116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	addl	%edx, %r8d	# _2116, _2117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	xorl	%r8d, %ecx	# _2117, _2118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	rorx	$24, %ecx, %ecx	#, _2118, _2119
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	addl	%ecx, %eax	# _2119, _2120
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:16:     *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
	movl	%ecx, 1024(%rsp)	# _2119, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	xorl	%eax, %edx	# _2120, _2121
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	subl	$1, 992(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:17:     *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
	rorx	$25, %edx, %edx	#, _2121, _2122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:28:     for (int i = 0; i < 10; i++) {
	jne	.L23	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:377:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movl	%r10d, 1008(%rsp)	# _2108, %sfp
	movl	%eax, %r10d	# _2120, _2120
	leal	1634760805(%r15), %eax	#, _2081
	movl	%eax, 1152(%rsp)	# tmp5245, stream[0]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:377:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	leal	857760878(%r13), %eax	#, tmp5246
	movl	%eax, 1156(%rsp)	# tmp5246, stream[1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:377:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	leal	2036477234(%rbx), %eax	#, tmp5247
	movl	%eax, 1160(%rsp)	# tmp5247, stream[2]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:377:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	leal	1797285236(%r8), %eax	#, tmp5248
	movl	%eax, 1164(%rsp)	# tmp5248, stream[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:378:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	596(%rsp), %eax	# %sfp, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:377:         stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
	movq	%r9, 16(%rbp)	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:378:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	addl	%edx, %eax	# _2122, _193
	movl	%eax, 1168(%rsp)	# tmp5249, stream[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:378:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	592(%rsp), %eax	# %sfp, _195
	addl	1088(%rsp), %eax	# %sfp, _195
	movl	%eax, 1172(%rsp)	# tmp5250, stream[5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:378:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	588(%rsp), %eax	# %sfp, _197
	addl	%esi, %eax	# _2098, _197
	movl	%eax, 1176(%rsp)	# tmp5251, stream[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:378:         stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
	movl	584(%rsp), %eax	# %sfp, _199
	addl	1040(%rsp), %eax	# %sfp, _199
	movl	%eax, 1180(%rsp)	# tmp5252, stream[7]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:379:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	580(%rsp), %eax	# %sfp, _201
	addl	1008(%rsp), %eax	# %sfp, _201
	movl	%eax, 1184(%rsp)	# tmp5253, stream[8]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:379:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	576(%rsp), %eax	# %sfp, _203
	addl	%r10d, %eax	# _2120, _203
	movl	%eax, 1188(%rsp)	# tmp5254, stream[9]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:379:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	524(%rsp), %eax	# %sfp, _205
	addl	%r14d, %eax	# _2084, _205
	movl	%eax, 1192(%rsp)	# tmp5255, stream[10]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:379:         stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
	movl	520(%rsp), %eax	# %sfp, _207
	addl	%r12d, %eax	# x11, _207
	movl	%eax, 1196(%rsp)	# tmp5256, stream[11]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:380:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	1072(%rsp), %eax	# %sfp, _2095
	addl	%edi, %eax	# c12, _2095
	movl	%eax, 1200(%rsp)	# tmp5257, stream[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:380:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	516(%rsp), %eax	# %sfp, _209
	addl	1056(%rsp), %eax	# %sfp, _209
	movl	%eax, 1204(%rsp)	# tmp5258, stream[13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:380:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	512(%rsp), %eax	# %sfp, _210
	addl	1024(%rsp), %eax	# %sfp, _210
	movl	%eax, 1208(%rsp)	# tmp5259, stream[14]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:380:         stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;
	movl	508(%rsp), %eax	# %sfp, _211
	addl	1104(%rsp), %eax	# %sfp, _211
	movl	%eax, 1212(%rsp)	# tmp5260, stream[15]
	leaq	-1(%r11), %rax	#, _8131
	cmpq	$30, %rax	#, _8131
	jbe	.L37	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	600(%rsp), %rax	# %sfp, plaintext
	vmovdqu8	(%rax), %ymm1	# MEM <const vector(32) unsigned char> [(const uint8_t *)plaintext_2742], vect__133.265_8122
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	vpxorq	1152(%rsp), %ymm1, %ymm1	# MEM <vector(32) unsigned char> [(uint8_t *)&stream], vect__133.265_8122, vect__137.269_8118
	vmovdqu8	%ymm1, (%r9)	# vect__137.269_8118, MEM <vector(32) unsigned char> [(uint8_t *)out_3118]
	cmpq	$32, %r11	#, remaining_ptxt
	je	.L25	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	movl	$32, %ecx	#, i
.L24:
	movq	%r11, %rsi	# remaining_ptxt, niters.272
	subq	%rcx, %rsi	# i, niters.272
	leaq	-1(%rsi), %rax	#, _8097
	cmpq	$14, %rax	#, _8097
	jbe	.L38	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	600(%rsp), %rax	# %sfp, plaintext
	vmovdqu8	(%rax,%rcx), %xmm1	# MEM <const vector(16) unsigned char> [(const uint8_t *)vectp_plaintext.277_8089], vect__8140.278_8086
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	16(%rbp), %rax	# out, tmp8655
	vpxorq	1152(%rsp,%rcx), %xmm1, %xmm1	# MEM <vector(16) unsigned char> [(uint8_t *)vectp_stream.280_8085], vect__8140.278_8086, vect__8136.282_8081
	vmovdqu8	%xmm1, (%rax,%rcx)	# vect__8136.282_8081, MEM <vector(16) unsigned char> [(uint8_t *)vectp_out.284_8080]
	testb	$15, %sil	#, niters.272
	je	.L25	#,
	movq	%rsi, %rdx	# niters.272, niters_vector_mult_vf.274
	andq	$-16, %rdx	#, niters_vector_mult_vf.274
	leaq	(%rdx,%rcx), %rax	#, tmp.275
.L26:
	movq	%rsi, %rdi	# niters.272, niters.272
	subq	%rdx, %rdi	# niters_vector_mult_vf.274, niters.272
	leaq	-1(%rdi), %rsi	#, _8057
	cmpq	$6, %rsi	#, _8057
	jbe	.L27	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	600(%rsp), %rbx	# %sfp, plaintext
	addq	%rcx, %rdx	# i, _8050
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovq	1152(%rsp,%rdx), %xmm2	# MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.293_8046], MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.293_8046]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	vmovq	(%rbx,%rdx), %xmm1	# MEM <const vector(8) unsigned char> [(const uint8_t *)vectp_plaintext.290_8051], vect__8107.291_8047
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movq	16(%rbp), %rbx	# out, tmp8654
	vpxor	%xmm2, %xmm1, %xmm1	# MEM <vector(8) unsigned char> [(uint8_t *)vectp_stream.293_8046], vect__8107.291_8047, vect__8103.295_8041
	vmovq	%xmm1, (%rbx,%rdx)	# vect__8103.295_8041, MEM <vector(8) unsigned char> [(uint8_t *)vectp_out.297_8040]
	testb	$7, %dil	#, niters.285
	je	.L28	#,
	andq	$-8, %rdi	#, niters.285
	addq	%rdi, %rax	# niters.285, tmp.275
.L27:
	movq	600(%rsp), %rbx	# %sfp, plaintext
	movq	16(%rbp), %rdi	# out, tmp8653
	movzbl	(%rbx,%rax), %edx	# *_5134, *_5134
	xorb	1152(%rsp,%rax), %dl	# *_7749, _7746
	movb	%dl, (%rdi,%rax)	# _7746, *_7747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	1(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	1(%rbx,%rax), %ecx	# *_7919, *_7919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	2(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	xorb	1153(%rsp,%rax), %cl	# *_7921, _7924
	movb	%cl, 1(%rdi,%rax)	# _7924, *_7923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	2(%rbx,%rax), %ecx	# *_7929, *_7929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	3(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	xorb	1154(%rsp,%rax), %cl	# *_7931, _7934
	movb	%cl, 2(%rdi,%rax)	# _7934, *_7933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	3(%rbx,%rax), %ecx	# *_7939, *_7939
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	4(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	xorb	1155(%rsp,%rax), %cl	# *_7941, _7944
	movb	%cl, 3(%rdi,%rax)	# _7944, *_7943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	4(%rbx,%rax), %ecx	# *_7949, *_7949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	5(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	xorb	1156(%rsp,%rax), %cl	# *_7951, _7954
	movb	%cl, 4(%rdi,%rax)	# _7954, *_7953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	5(%rbx,%rax), %ecx	# *_7959, *_7959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	leaq	6(%rax), %rdx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	xorb	1157(%rsp,%rax), %cl	# *_7961, _7964
	movb	%cl, 5(%rdi,%rax)	# _7964, *_7963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	cmpq	%r11, %rdx	# remaining_ptxt, i
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:384:             out[i] = plaintext[i] ^ stream_bytes[i];
	movzbl	1158(%rsp,%rax), %edx	# *_8067, *_8067
	xorb	6(%rbx,%rax), %dl	# *_8069, _8064
	movb	%dl, 6(%rdi,%rax)	# _8064, *_8065
.L28:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:389:         while (poly_offset + 16 <= remaining_ptxt) {
	cmpq	$15, %r11	#, remaining_ptxt
	jbe	.L39	#,
.L25:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	%r11, 1104(%rsp)	# remaining_ptxt, %sfp
	movq	856(%rsp), %r8	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	xorl	%r13d, %r13d	#
	movabsq	$1125899906842623, %r12	#, tmp5306
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movl	$16, %r9d	#, _139
.L30:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	16(%rbp), %rdi	# out, tmp8646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm0, %rcx	# acc, acc
	vpextrq	$1, %xmm0, %rbx	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	movq	832(%rsp), %r10	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	-16(%rdi,%r9), %rax	# MEM <unsigned long> [(char * {ref-all})out_3118 + -16B + _3184 * 1], _n
	movq	-8(%rdi,%r9), %rdx	# MEM <unsigned long> [(char * {ref-all})out_3118 + -8B + _3184 * 1], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rax, %rsi	# _n, _2130
	movq	%rdx, %rdi	# _n, _2130
	andq	%r12, %rsi	# tmp5306, _2130
	andq	%r13, %rdi	#, _2130
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rcx, %rsi	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rax, %rcx	# _n, _2133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdx, %rax	# _2137, _2137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rbx, %rdi	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %r14	# a0, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdx, %rcx	#, _2133, _2133
	movq	%rdx, %rbx	# _n, _2133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %r14	#, _2144, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %rbx	#, _2133
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rdi, %r15	# a0, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r12, %rcx	# tmp5306, _2134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r15	#, _2144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r13, %rbx	#, _2134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r14, %rcx	# _2144, _6880
	vmovq	%xmm12, %r14	# acc$16, acc$16
	adcq	%r15, %rbx	# _2144, _6880
	vpextrq	$1, %xmm12, %r15	# acc$16, acc$16
	addq	%r14, %rcx	# acc$16, a1
	adcq	%r15, %rbx	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r12, %rsi	# tmp5306, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rax	#, _2137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r13, %rdi	#, a0
	vmovq	%rsi, %xmm0	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	xorl	%edx, %edx	# _2137
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rcx, %rsi	# a1, _2147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	$268435456, %rax	#, _6865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, a0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	$0, %rdx	#, _6865
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rbx, %rdi	# a1, _2147
	shrdq	$50, %rbx, %rsi	#, _2147, _2147
	shrq	$50, %rdi	#, _2147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rsi, %rax	# _2147, _6871
	vmovq	%xmm30, %rsi	# acc$32, acc$32
	adcq	%rdi, %rdx	# _2147, _6871
	addq	%rsi, %rax	# acc$32, a2
	vpextrq	$1, %xmm30, %rdi	# acc$32, acc$32
	adcq	%rdi, %rdx	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %rsi	# a2, _2150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm29, %rbx	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r12, %rcx	# tmp5306, a1
	movq	%rcx, %r14	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rdx, %rdi	# a2, _2150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm29, %rcx	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %rdx, %rsi	#, _2150, _2150
	shrq	$50, %rdi	#, _2150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rcx, %rsi	# acc$48, a3
	adcq	%rbx, %rdi	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rsi, %rcx	# a3, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r12, %rax	# tmp5306, a2
	andq	%r13, %rdx	#, a2
	vmovq	%rax, %xmm5	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdi, %rbx	# a3, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm31, %rax	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdi, %rcx	#, _2153, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	shrq	$50, %rbx	#, _2153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %rcx	# acc$64, a4
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
	adcq	%rdx, %rbx	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r12, %rsi	# tmp5306, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm27, %rax	# acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r13, %rdi	#, a3
	vmovq	%rsi, %xmm12	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rcx, %rsi	# a4, _2156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %r15	# a2, tmp8643
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdi, %xmm12, %xmm12	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rbx, %rdi	# a4, _2156
	shrdq	$50, %rbx, %rsi	#, _2156, _2156
	shrq	$50, %rdi	#, _2156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	addq	864(%rsp), %rsi	# %sfp, _2156
	adcq	872(%rsp), %rdi	# %sfp, _2156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r12, %rcx	# tmp5306, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%rsi, %xmm2	# _2156, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdi, %rsi	#, _2159, _2159
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdi, %xmm2, %xmm2	#, _2156, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rax, %rsi	# acc$96, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm2, %rax	# a5, a5
	vpextrq	$1, %xmm2, %rdx	# a5, a5
	andq	%r12, %rax	# tmp5306, a5
	andq	%r13, %rdx	#, a5
	vmovq	%rax, %xmm2	# a5, a5
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	vmovq	%xmm0, %rdx	# a0, tmp7740
	mulx	%r10, %rax, %rdx	# r0, _p0, _p0
	vmovq	%rax, %xmm10	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm0, %rdx	# a0, tmp7742
	mulx	816(%rsp), %rax, %rdx	# %sfp, _2163, _2163
	vmovq	%rax, %xmm8	# _2163, _2163
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2163, _2163, _2163
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm8, %rax	# _2163, _2163
	mulx	%r14, %r10, %r11	# a1, _2164, _2164
	vpextrq	$1, %xmm8, %rdx	# _2163, _2163
	addq	%r10, %rax	# _2164, _2163
	adcq	%r11, %rdx	# _2164, _2163
	vmovq	%rax, %xmm8	# _2163, _p1
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2163, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm0, %rdx	# a0, tmp7748
	mulx	%r8, %rax, %rdx	# r2, _2166, _2166
	vmovq	%rax, %xmm6	# _2166, _2166
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2166, _2166, _2166
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp7750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm6, %rax	# _2166, _2166
	mulx	%r14, %r10, %r11	# a1, _2167, _2167
	vpextrq	$1, %xmm6, %rdx	# _2166, _2166
	addq	%r10, %rax	# _2167, _2166
	adcq	%r11, %rdx	# _2167, _2166
	vmovq	%rax, %xmm6	# _2166, _2168
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2166, _2168, _2168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm5, %rdx	# a2, tmp8644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	832(%rsp), %r10, %r11	# %sfp, _2169, _2169
	vmovq	%xmm6, %rax	# _2168, _2168
	vpextrq	$1, %xmm6, %rdx	# _2168, _2168
	addq	%r10, %rax	# _2169, _2168
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	816(%rsp), %r10	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	adcq	%r11, %rdx	# _2169, _2168
	vmovq	%rax, %xmm6	# _2168, _p2
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2168, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r14, %rdx	# a1, tmp7757
	mulx	%r8, %rax, %rdx	# r2, _2171, _2171
	vmovq	%rax, %xmm4	# _2171, _2171
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2171, _2171, _2171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r10, %rdx	# r1, tmp7758
	mulx	%r15, %r14, %r15	# tmp8643, _2172, _2172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm4, %rax	# _2171, _2171
	vpextrq	$1, %xmm4, %rdx	# _2171, _2171
	addq	%r14, %rax	# _2172, _2171
	adcq	%r15, %rdx	# _2172, _2171
	vmovq	%rax, %xmm4	# _2171, _2173
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2171, _2173, _2173
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp7760
	mulx	832(%rsp), %r14, %r15	# %sfp, _2174, _2174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm4, %rax	# _2173, _2173
	vpextrq	$1, %xmm4, %rdx	# _2173, _2173
	addq	%r14, %rax	# _2174, _2173
	adcq	%r15, %rdx	# _2174, _2173
	vmovq	%rax, %xmm4	# _2173, _p3
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2173, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm5, %rdx	# a2, tmp8642
	mulx	%r8, %r14, %r15	# r2, _2176, _2176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp7762
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%r14, %xmm3	# _2176, _2176
	vpinsrq	$1, %r15, %xmm3, %xmm3	#, _2176, _2176, _2176
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	mulx	%r10, %r14, %r15	# r1, _2177, _2177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm3, %rax	# _2176, _2176
	vpextrq	$1, %xmm3, %rdx	# _2176, _2176
	addq	%r14, %rax	# _2177, _2176
	adcq	%r15, %rdx	# _2177, _2176
	vmovq	%rax, %xmm14	# _2176, _2178
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _2176, _2178, _2178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm14, %rax	# _2178, _2178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	mulx	%rcx, %r14, %r15	# a4, _2179, _2179
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vpextrq	$1, %xmm14, %rdx	# _2178, _2178
	addq	%rax, %r14	# _2178, _p4
	adcq	%rdx, %r15	# _2178, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm12, %rdx	# a3, tmp7767
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	mulx	%r8, %r10, %r11	# r2, _2181, _2181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp7768
	mulx	%rcx, %rax, %rdx	# a4, _2182, _2182
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %r10	# _2182, _2183
	adcq	%rdx, %r11	# _2182, _2183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7771
	mulx	832(%rsp), %rax, %rdx	# %sfp, _2184, _2184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%r10, %rax	# _2183, _2184
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	816(%rsp), %r10	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	adcq	%r11, %rdx	# _2183, _2184
	vmovq	%rax, %xmm16	# _2184, _p5
	vpinsrq	$1, %rdx, %xmm16, %xmm16	#, _2184, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r8, %rdx	# r2, r2
	mulx	%rcx, %rcx, %rbx	# a4, _2186, _2186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7774
	mulx	%r10, %rax, %rdx	# r1, _2187, _2187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %rcx	# _2187, _2188
	adcq	%rdx, %rbx	# _2187, _2188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7775
	mulx	%rsi, %rax, %rdx	# a6, _2189, _2189
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %rcx	# _2189, _p6
	adcq	%rdx, %rbx	# _2189, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %rdx	# a5, tmp7777
	mulx	%r8, %rax, %rdx	# r2, _2191, _2191
	vmovq	%rax, %xmm2	# _2191, _2191
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2191, _2191, _2191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	movq	%r10, %rdx	# r1, tmp7778
	mulx	%rsi, %rax, %rdx	# a6, _2192, _2192
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %r10	# _2191, _2191
	vpextrq	$1, %xmm2, %r11	# _2191, _2191
	addq	%rax, %r10	# _2192, _2191
	adcq	%rdx, %r11	# _2192, _2191
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	movq	%r10, %rax	# _2191, tmp5352
	movq	%r11, %rdx	# _2191,
	salq	$3, %rax	#, tmp5352
	shldq	$3, %r10, %rdx	#, tmp5352,
	subq	%r10, %rax	# _p7_2193, tmp5353
	sbbq	%r11, %rdx	# _p7_2193,
	shldq	$4, %rax, %rdx	#, tmp5354,
	salq	$4, %rax	#, tmp5354
	addq	%r10, %rax	# _p7_2193, _2195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vmovq	%xmm10, %r10	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	adcq	%r11, %rdx	# _p7_2193, _2195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	addq	%rax, %r10	# _2195, _p0
	vpextrq	$1, %xmm10, %r11	# _p0, _p0
	adcq	%rdx, %r11	# _2195, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	movq	528(%rsp), %rdx	# %sfp, tmp7786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm8, %rax	# _p1, _p1
	mulx	%rsi, %rsi, %rdi	# a6, _2197, _2197
	vpextrq	$1, %xmm8, %rdx	# _p1, _p1
	addq	%rsi, %rax	# _2197, _p1
	adcq	%rdi, %rdx	# _2197, _p1
	vmovq	%rax, %xmm8	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%r10, %rax	# _p0, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p1, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrdq	$50, %r11, %rax	#, _2199, _2199
	movq	%r11, %rdx	# _p0, _2199
	shrq	$50, %rdx	#, _2199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rax, %rsi	# _2199, _2199
	vmovq	%xmm8, %rax	# _p1, _p1
	addq	%rsi, %rax	# _2199, _p1
	movq	%rdx, %rdi	# _2199, _2199
	vpextrq	$1, %xmm8, %rdx	# _p1, _p1
	adcq	%rdi, %rdx	# _2199, _p1
	vmovq	%rax, %xmm12	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r12, %r10	# tmp5306, a0
	andq	%r13, %r11	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2202, _2202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p1, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrq	$50, %rdx	#, _2202
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rax, %rsi	# _2202, _2202
	vmovq	%xmm6, %rax	# _p2, _p2
	movq	%rdx, %rdi	# _2202, _2202
	addq	%rsi, %rax	# _2202, _p2
	vpextrq	$1, %xmm6, %rdx	# _p2, _p2
	adcq	%rdi, %rdx	# _2202, _p2
	vmovq	%rax, %xmm30	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm12, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, _p2, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r12, %rax	# tmp5306, _p1
	vpextrq	$1, %xmm12, %rdx	# _p1, _p1
	andq	%r13, %rdx	#, _p1
	vmovq	%rax, %xmm6	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm30, %rax	# _p2, _2205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm30, %rdx	# _p2, _2205
	shrdq	$50, %rdx, %rax	#, _2205, _2205
	shrq	$50, %rdx	#, _2205
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%rax, %rsi	# _2205, _2205
	vmovq	%xmm4, %rax	# _p3, _p3
	movq	%rdx, %rdi	# _2205, _2205
	addq	%rsi, %rax	# _2205, _p3
	vpextrq	$1, %xmm4, %rdx	# _p3, _p3
	adcq	%rdi, %rdx	# _2205, _p3
	vmovq	%rax, %xmm8	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm30, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p3, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r12, %rax	# tmp5306, _p2
	vpextrq	$1, %xmm30, %rdx	# _p2, _p2
	andq	%r13, %rdx	#, _p2
	vmovq	%rax, %xmm4	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm8, %rax	# _p3, _2208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# _p3, _2208
	shrdq	$50, %rdx, %rax	#, _2208, _2208
	shrq	$50, %rdx	#, _2208
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %r14	# _2208, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vmovq	%xmm8, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %r15	# _2208, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r12, %rax	# tmp5306, _p3
	vpextrq	$1, %xmm8, %rdx	# _p3, _p3
	andq	%r13, %rdx	#, _p3
	vmovq	%rax, %xmm8	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r14, %rax	# _p4, _2211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %r15, %rax	#, _2211, _2211
	movq	%r15, %rdx	# _p4, _2211
	shrq	$50, %rdx	#, _2211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rax, %rsi	# _2211, _2211
	vmovq	%xmm16, %rax	# _p5, _p5
	addq	%rsi, %rax	# _2211, _p5
	movq	%rdx, %rdi	# _2211, _2211
	vpextrq	$1, %xmm16, %rdx	# _p5, _p5
	adcq	%rdi, %rdx	# _2211, _p5
	vmovq	%rax, %xmm0	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r12, %r14	# tmp5306, a4
	andq	%r13, %r15	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2214, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _p5, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %rdx	#, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%rcx, %rax	# _p6, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm0, %rcx	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	adcq	%rbx, %rdx	# _p6, _2214
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	movq	%rax, %rsi	# _2214, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpextrq	$1, %xmm0, %rbx	# _p5, _p5
	andq	%r12, %rcx	# tmp5306, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %rdx, %rax	#, _2217, _2217
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	movq	%rdx, %rdi	# _2214, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r13, %rbx	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	%rax, %rdx	# _2217, tmp7811
	movl	$113, %eax	#, tmp8640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%rcx, %xmm3	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	mulx	%rax, %rax, %rdx	# tmp8640, _2218, _2218
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %rbx, %xmm3, %xmm3	#, _p5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	addq	%r10, %rax	# a0, a0
	adcq	%r11, %rdx	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rax, %r10	# a0, _2221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%r12, %rsi	# tmp5306, _p6
	andq	%r13, %rdi	#, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdx, %r10	#, _2221, _2221
	movq	%rdx, %r11	# a0, _2221
	shrq	$50, %r11	#, _2221
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r10, %rcx	# _2221, _2221
	vmovq	%xmm6, %r10	# a1, a1
	addq	%rcx, %r10	# _2221, a1
	movq	%r11, %rbx	# _2221, _2221
	vpextrq	$1, %xmm6, %r11	# a1, a1
	adcq	%rbx, %r11	# _2221, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r12, %rax	# tmp5306, a0
	andq	%r13, %rdx	#, a0
	vmovq	%rax, %xmm0	# a0, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, _2224
	shrdq	$50, %r11, %rax	#, _2224, _2224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a0, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r11, %rdx	# a1, _2224
	shrq	$50, %rdx	#, _2224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rax, %rcx	# _2224, _2224
	vmovq	%xmm4, %rax	# a2, a2
	addq	%rcx, %rax	# _2224, a2
	movq	%rdx, %rbx	# _2224, _2224
	vpextrq	$1, %xmm4, %rdx	# a2, a2
	adcq	%rbx, %rdx	# _2224, a2
	vmovq	%rax, %xmm30	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r12, %rax	# tmp5306, a1
	movq	%r11, %rdx	# a1, a1
	andq	%r13, %rdx	#, a1
	vmovq	%rax, %xmm12	# a1, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm30, %rax	# a2, _2227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm30, %rdx	# a2, _2227
	shrdq	$50, %rdx, %rax	#, _2227, _2227
	shrq	$50, %rdx	#, _2227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %rcx	# _2227, _2227
	vmovq	%xmm8, %rax	# a3, a3
	movq	%rdx, %rbx	# _2227, _2227
	addq	%rcx, %rax	# _2227, a3
	vpextrq	$1, %xmm8, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%xmm3, %rcx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rbx, %rdx	# _2227, a3
	vmovq	%rax, %xmm8	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm30, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r12, %rax	# tmp5306, a2
	vpextrq	$1, %xmm30, %rdx	# a2, a2
	andq	%r13, %rdx	#, a2
	vmovq	%rax, %xmm30	# a2, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm8, %rax	# a3, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm30, %xmm30	#, a2, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm8, %rdx	# a3, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm3, %rbx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _2230, _2230
	shrq	$50, %rdx	#, _2230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %r14	# _2230, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm8, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %r15	# _2230, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r12, %rax	# tmp5306, a3
	vpextrq	$1, %xmm8, %rdx	# a3, a3
	andq	%r13, %rdx	#, a3
	vmovq	%rax, %xmm29	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r14, %rax	# a4, _2233
	shrdq	$50, %r15, %rax	#, _2233, _2233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm29, %xmm29	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r15, %rdx	# a4, _2233
	shrq	$50, %rdx	#, _2233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rax, %rcx	# _2233, a5
	adcq	%rdx, %rbx	# _2233, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r12, %r14	# tmp5306, a4
	andq	%r13, %r15	#, a4
	vmovq	%r14, %xmm31	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rcx, %r14	# a5, _2236
	shrdq	$50, %rbx, %r14	#, _2236, _2236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r15, %xmm31, %xmm31	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rbx, %r15	# a5, _2236
	shrq	$50, %r15	#, _2236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rsi, %r14	# a6, _2236
	adcq	%rdi, %r15	# a6, _2236
	vmovq	%r14, %xmm27	# _2236, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r12, %rcx	# tmp5306, a5
	andq	%r13, %rbx	#, a5
	movq	%rcx, 864(%rsp)	# a5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %r15, %xmm27, %xmm27	#, _2236, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:389:         while (poly_offset + 16 <= remaining_ptxt) {
	addq	$16, %r9	#, _139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rbx, 872(%rsp)	# a5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:389:         while (poly_offset + 16 <= remaining_ptxt) {
	cmpq	%r9, 1104(%rsp)	# _139, %sfp
	jnb	.L30	#,
	movq	1104(%rsp), %r11	# %sfp, remaining_ptxt
	leaq	-16(%r11), %rax	#, _8229
	andq	$-16, %rax	#, _8228
	addq	$16, %rax	#, _8320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:393:         if (poly_offset < remaining_ptxt) {
	cmpq	%r11, %rax	# remaining_ptxt, _8320
	jb	.L81	#,
	vzeroupper
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:399:         out += remaining_ptxt;
	addq	%r11, 16(%rbp)	# remaining_ptxt, out
	jmp	.L22	#
.L75:
	vzeroupper
.L22:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	488(%rsp), %rax	# %sfp, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	xorl	%ebx, %ebx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm0, %rsi	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm31, %r8	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	496(%rsp), %rdx	# %sfp, _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpextrq	$1, %xmm0, %rdi	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movabsq	$1125899906842623, %rcx	#, tmp5479
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm31, %r9	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rax, %r10	# _n, _2362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rax, %r12	# _n, _2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rdx, %r11	# _n, _2362
	andq	%rcx, %r10	# tmp5479, _2362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rdx, %r13	# _n, _2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdx, %rax	# _2369, _2369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%rbx, %r11	#, _2362
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rsi, %r10	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm12, %rsi	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rdi, %r11	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdx, %r12	#, _2365, _2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm12, %rdi	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %r13	#, _2365
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rcx, %r12	# tmp5479, _2366
	andq	%rbx, %r13	#, _2366
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	addq	%rsi, %r12	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vmovq	%xmm30, %rsi	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	adcq	%rdi, %r13	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rax	#, _2369
	xorl	%edx, %edx	# _2369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vpextrq	$1, %xmm30, %rdi	# acc$32, acc$32
	addq	$268435456, %rax	#, _5732
	adcq	$0, %rdx	#, _5732
	addq	%rsi, %rax	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r10, %rsi	# a0, _2376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%rdi, %rdx	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%r11, %rdi	# a0, _2376
	shrdq	$50, %r11, %rsi	#, _2376, _2376
	shrq	$50, %rdi	#, _2376
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r12, %rsi	# a1, a1
	adcq	%r13, %rdi	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rsi, %r14	# a1, _2379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rcx, %r10	# tmp5479, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdi, %r14	#, _2379, _2379
	movq	%rdi, %r15	# a1, _2379
	shrq	$50, %r15	#, _2379
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r14, %rax	# _2379, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm29, %r14	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%r15, %rdx	# _2379, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rax, %r12	# a2, _2382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm29, %r15	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rcx, %rsi	# tmp5479, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rdx, %r13	# a2, _2382
	shrdq	$50, %rdx, %r12	#, _2382, _2382
	shrq	$50, %r13	#, _2382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%r14, %r12	# acc$48, a3
	adcq	%r15, %r13	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rcx, %rax	# tmp5479, a2
	movq	%rax, %r14	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%r12, %rax	# a3, _2385
	movq	%r13, %rdx	# a3, _2385
	shrdq	$50, %r13, %rax	#, _2385, _2385
	shrq	$50, %rdx	#, _2385
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%r8, %rax	# acc$64, a4
	adcq	%r9, %rdx	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rax, %r8	# a4, _2388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rcx, %r12	# tmp5479, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%rdx, %r9	# a4, _2388
	shrdq	$50, %rdx, %r8	#, _2388, _2388
	shrq	$50, %r9	#, _2388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	addq	864(%rsp), %r8	# %sfp, _2388
	adcq	872(%rsp), %r9	# %sfp, _2388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rcx, %rax	# tmp5479, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%r8, %xmm2	# _2388, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rbx, %rdx	#, a4
	vmovq	%rax, %xmm5	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r9, %xmm2, %xmm2	#, _2388, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm2, %rax	# a5, _2391
	vpextrq	$1, %xmm2, %rdx	# a5, _2391
	shrdq	$50, %rdx, %rax	#, _2391, _2391
	shrq	$50, %rdx	#, _2391
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %r8	# _2391, _2391
	vmovq	%xmm27, %rax	# acc$96, acc$96
	movq	%rdx, %r9	# _2391, _2391
	addq	%r8, %rax	# _2391, acc$96
	vpextrq	$1, %xmm27, %rdx	# acc$96, acc$96
	adcq	%r9, %rdx	# _2391, acc$96
	vmovq	%rax, %xmm0	# acc$96, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm2, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, acc$96, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rcx, %rax	# tmp5479, a5
	vpextrq	$1, %xmm2, %rdx	# a5, a5
	andq	%rbx, %rdx	#, a5
	vmovq	%rax, %xmm2	# a5, a5
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7949
	mulx	%r10, %rax, %rdx	# a0, _p0, _p0
	vmovq	%rax, %xmm6	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp7951
	mulx	%r10, %rax, %rdx	# a0, _2395, _2395
	vmovq	%rax, %xmm4	# _2395, _2395
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2395, _2395, _2395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm4, %rax	# _2395, _2395
	mulx	%rsi, %r8, %r9	# a1, _2396, _2396
	vpextrq	$1, %xmm4, %rdx	# _2395, _2395
	addq	%r8, %rax	# _2396, _2395
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	832(%rsp), %r8	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	adcq	%r9, %rdx	# _2396, _2395
	vmovq	%rax, %xmm4	# _2395, _p1
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _2395, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r10, %r10, %r11	# a0, _2398, _2398
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp7958
	mulx	%rsi, %rax, %rdx	# a1, _2399, _2399
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rax, %r10	# _2399, _2400
	adcq	%rdx, %r11	# _2399, _2400
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r8, %rdx	# r0, tmp7961
	mulx	%r14, %rax, %rdx	# a2, _2401, _2401
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rax, %r10	# _2401, _2400
	adcq	%rdx, %r11	# _2401, _2400
	vmovq	%r10, %xmm7	# _2400, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	816(%rsp), %r10	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %r11, %xmm7, %xmm7	#, _2400, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	mulx	%rsi, %rsi, %rdi	# a1, _2403, _2403
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r10, %rdx	# r1, tmp7965
	mulx	%r14, %rax, %rdx	# a2, _2404, _2404
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %rsi	# _2404, _2405
	adcq	%rdx, %rdi	# _2404, _2405
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r8, %rdx	# r0, tmp7968
	mulx	%r12, %rax, %rdx	# a3, _2406, _2406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rax, %rsi	# _2406, _p3
	adcq	%rdx, %rdi	# _2406, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r14, %r14, %r15	# a2, _2408, _2408
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r10, %rdx	# r1, tmp7972
	mulx	%r12, %rax, %rdx	# a3, _2409, _2409
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %r14	# _2409, _2410
	adcq	%rdx, %r15	# _2409, _2410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm5, %rdx	# a4, tmp8622
	mulx	%r8, %rax, %rdx	# r0, _2411, _2411
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %r14	# _2411, _p4
	adcq	%rdx, %r15	# _2411, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r12, %r12, %r13	# a3, _2413, _2413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %rdx	# a4, tmp8621
	mulx	%r10, %rax, %rdx	# r1, _2414, _2414
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %r12	# _2414, _2415
	adcq	%rdx, %r13	# _2414, _2415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7980
	mulx	%r8, %rax, %rdx	# r0, _2416, _2416
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rax, %r12	# _2416, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm5, %rax	# a4, tmp8620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	adcq	%rdx, %r13	# _2416, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	mulx	%rax, %r10, %r11	# tmp8620, _2418, _2418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7984
	mulx	816(%rsp), %rax, %rdx	# %sfp, _2419, _2419
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %r10	# _2419, _2418
	adcq	%rdx, %r11	# _2419, _2418
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm0, %rdx	# a6, tmp7987
	mulx	%r8, %rax, %rdx	# r0, _2421, _2421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%r10, %rax	# _2420, _2421
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm7, %r10	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	adcq	%r11, %rdx	# _2420, _2421
	vmovq	%rax, %xmm8	# _2421, _p6
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2421, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %rdx	# a5, tmp7990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	mulx	856(%rsp), %r8, %r9	# %sfp, _2423, _2423
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm0, %rdx	# a6, tmp7992
	mulx	816(%rsp), %rax, %rdx	# %sfp, _2424, _2424
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%r8, %rax	# _2423, _p7_2425
	adcq	%r9, %rdx	# _2423, _p7_2425
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	movq	%rax, %r8	# _p7_2425, tmp5523
	movq	%rdx, %r9	# _p7_2425,
	salq	$3, %r8	#, tmp5523
	shldq	$3, %rax, %r9	#, tmp5523,
	subq	%rax, %r8	# _p7_2425, tmp5523
	sbbq	%rdx, %r9	# _p7_2425,
	shldq	$4, %r8, %r9	#, tmp5525,
	salq	$4, %r8	#, tmp5525
	addq	%r8, %rax	# tmp5525, _2427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vmovq	%xmm6, %r8	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	adcq	%r9, %rdx	#, _2427
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	addq	%r8, %rax	# _p0, _2427
	vpextrq	$1, %xmm6, %r9	# _p0, _p0
	adcq	%r9, %rdx	# _p0, _2427
	vmovq	%rax, %xmm5	# _2427, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm4, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2427, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm0, %rdx	# a6, tmp8000
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	mulx	528(%rsp), %r8, %r9	# %sfp, _2429, _2429
	vpextrq	$1, %xmm4, %rdx	# _p1, _p1
	addq	%r8, %rax	# _2429, _p1
	adcq	%r9, %rdx	# _2429, _p1
	vmovq	%rax, %xmm0	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%xmm5, %rax	# _p0, _2431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _p1, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpextrq	$1, %xmm5, %rdx	# _p0, _2431
	shrdq	$50, %rdx, %rax	#, _2431, _2431
	shrq	$50, %rdx	#, _2431
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rax, %r8	# _2431, _2431
	vmovq	%xmm0, %rax	# _p1, _p1
	movq	%rdx, %r9	# _2431, _2431
	addq	%r8, %rax	# _2431, _p1
	vpextrq	$1, %xmm0, %rdx	# _p1, _p1
	adcq	%r9, %rdx	# _2431, _p1
	vmovq	%rax, %xmm4	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vmovq	%xmm5, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p1, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rcx, %rax	# tmp5479, _p0
	vpextrq	$1, %xmm5, %rdx	# _p0, _p0
	andq	%rbx, %rdx	#, _p0
	vmovq	%rax, %xmm5	# _p0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm4, %rax	# _p1, _2434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _p0, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p1, _2434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm7, %r9	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %rdx, %rax	#, _2434, _2434
	shrq	$50, %rdx	#, _2434
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%r9, %rax	# _p2, _2434
	adcq	%r10, %rdx	# _p2, _2434
	vmovq	%rax, %xmm10	# _2434, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm4, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _2434, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p1, _p1
	andq	%rcx, %rax	# tmp5479, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm10, %r11	# _p2, _2437
	vmovq	%xmm10, %r10	# _p2, _2437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rbx, %rdx	#, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %r11, %r10	#, _2437, _2437
	shrq	$50, %r11	#, _2437
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%rax, %xmm4	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm10, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%rsi, %r10	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm10, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	adcq	%rdi, %r11	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r10, %rsi	# _p3, _2440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rcx, %rax	# tmp5479, _p2
	andq	%rbx, %rdx	#, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r11, %rdi	# _p3, _2440
	shrdq	$50, %r11, %rsi	#, _2440, _2440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%rax, %xmm10	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vmovq	%xmm8, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrq	$50, %rdi	#, _2440
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%r14, %rsi	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _p2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%r15, %rdi	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%rcx, %r10	# tmp5479, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpextrq	$1, %xmm8, %rdx	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%rbx, %r11	#, _p3
	vmovq	%r10, %xmm2	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%rsi, %r10	# _p4, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %rdi, %r10	#, _2443, _2443
	movq	%rdi, %r11	# _p4, _2443
	shrq	$50, %r11	#, _2443
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%r10, %r12	# _2443, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm2, %r8	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	adcq	%r11, %r13	# _2443, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r12, %r14	# _p5, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%rcx, %rsi	# tmp5479, a4
	andq	%rbx, %rdi	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%r13, %r15	# _p5, _2446
	shrdq	$50, %r13, %r14	#, _2446, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm2, %r9	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	shrq	$50, %r15	#, _2446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%rax, %r14	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm5, %rax	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	adcq	%rdx, %r15	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movq	%r14, %r10	# _p6, _2449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movl	$113, %edx	#, tmp8017
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%rcx, %r12	# tmp5479, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %r15, %r10	#, _2449, _2449
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%rbx, %r13	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	mulx	%r10, %r10, %r11	# _2449, _2450, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vpextrq	$1, %xmm5, %rdx	# a0, a0
	addq	%rax, %r10	# a0, _2450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm4, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %r11	# a0, _2450
	vmovq	%r10, %xmm6	# _2450, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%rcx, %r14	# tmp5479, a6
	andq	%rbx, %r15	#, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %r11, %r10	#, _2453, _2453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _2450, a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm4, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrq	$50, %r11	#, _2453
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r10, %rax	# _2453, a1
	adcq	%r11, %rdx	# _2453, a1
	vmovq	%rax, %xmm0	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm10, %rax	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm10, %rdx	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm0, %r11	# a1, _2456
	vmovq	%xmm0, %r10	# a1, _2456
	shrdq	$50, %r11, %r10	#, _2456, _2456
	shrq	$50, %r11	#, _2456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rax, %r10	# a2, a2
	adcq	%rdx, %r11	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r10, %rax	# a2, _2459
	movq	%r11, %rdx	# a2, _2459
	shrdq	$50, %r11, %rax	#, _2459, _2459
	shrq	$50, %rdx	#, _2459
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%r8, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$-1125899906842624, %r8	#, tmp5553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%r9, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rcx, %r10	# tmp5479, a2
	andq	%rbx, %r11	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movabsq	$68719476735, %r9	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%r10, %xmm4	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %r10	# a3, _2462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdx, %r10	#, _2462, _2462
	movq	%rdx, %r11	# a3, _2462
	shrq	$50, %r11	#, _2462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rsi, %r10	# a4, _2462
	adcq	%rdi, %r11	# a4, _2462
	vmovq	%r10, %xmm2	# _2462, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vmovq	%xmm0, %r10	# a1, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _2462, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vpextrq	$1, %xmm0, %r11	# a1, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpextrq	$1, %xmm2, %rdi	# a4, _2465
	vmovq	%xmm2, %rsi	# a4, _2465
	shrdq	$50, %rdi, %rsi	#, _2465, _2465
	shrq	$50, %rdi	#, _2465
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%r12, %rsi	# a5, a5
	adcq	%r13, %rdi	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	shldq	$50, %r10, %r11	#, _781, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rsi, %r12	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$50, %r10	#, _781
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rcx, %r12	# tmp5479, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%r9, %r11	#, _142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdi, %r13	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	andq	%r8, %r10	# tmp5553, _142
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm6, %r8	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rbx, %r13	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	shldq	$22, %rax, %rdx	#, _837, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r8, %rcx	# a0, a0_2455
	vpextrq	$1, %xmm6, %r9	# a0, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	salq	$22, %rax	#, _837
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r8d, %r8d	# tmp5564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r9, %rbx	# a0, a0_2455
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r10, %rcx	# _142, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	vmovq	%xmm4, %r10	# a2, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andq	$-4194304, %rax	#, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r11, %rbx	# _142, _143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%r10, %r11	# _144, _144
	xorl	%r10d, %r10d	# _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	andl	$255, %edx	#, _147
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	salq	$36, %r11	#, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r10, %rcx	# _144, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm4, %r10	# a2, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movabsq	$288230376151711488, %r9	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	orq	%r11, %rbx	# _144, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vpextrq	$1, %xmm4, %r11	# a2, _146
	shrdq	$28, %r11, %r10	#, _146, _146
	shrq	$28, %r11	#, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r10, %rax	# _146, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	vmovq	%xmm2, %r10	# a4, _4537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r11, %rdx	# _146, _148
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r10, %r11	# _4537, _4537
	xorl	%r10d, %r10d	# _4537
	salq	$8, %r11	#, _4537
	andq	%r8, %r10	# tmp5564, _149
	andq	%r9, %r11	#, _149
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r10, %rax	# _149, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	xorl	%r10d, %r10d	# _151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r11, %rdx	# _149, _150
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	movq	%r12, %r11	# _151, _151
	salq	$58, %r11	#, _151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r10, %rax	# _151, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdi, %rsi	#, _2468, _2468
	movq	%rcx, %r10	# _145, tmp5571
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:418:     unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
	orq	%r11, %rdx	# _151, v1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rdi	#, _2468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%r14, %rsi	# a6, a6_2469
	movq	%rbx, %r11	# _145,
	adcq	%r15, %rdi	# a6, a6_2469
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:419:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrdq	$6, %r13, %r12	#, _152, _152
	xorl	%r8d, %r8d	# _5487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:419:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shldq	$44, %rsi, %rdi	#, _153, _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:419:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	shrq	$6, %r13	#, _152
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:419:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	salq	$44, %rsi	#, _153
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:419:     unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);
	orq	%r13, %rdi	# _152, v2
	orq	%r12, %rsi	# _152, v2
	xorl	%r12d, %r12d	# _5487
	addq	$113, %r10	#, tmp5571
	adcq	$0, %r11	#,
	jc	.L82	#,
.L32:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:422:     unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
	orq	%r12, %r8	# _5487, tmp5610
	setne	%r12b	#, _5558
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:423:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	andq	%rdx, %rax	# v1, tmp5611
	xorl	%r8d, %r8d	# _5557
	cmpq	$-1, %rax	#, tmp5611
	sete	%r8b	#, _5557
	andq	%r12, %r8	# _5558, _5557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:423:     unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);
	addq	%r8, %rsi	# _5557, t2_310
	adcq	$0, %rdi	#, t2_310
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:425:     if (t2 >> 94) {
	xorl	%edx, %edx	# _156
	movq	%rdi, %rax	# t2_310, _156
	shrq	$30, %rax	#, _156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:425:     if (t2 >> 94) {
	orq	%rdx, %rax	# _156, tmp5612
	jne	.L34	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:417:     unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
	movq	%rcx, %r10	# _145, t0
	movq	%rbx, %r11	# _145, t0
.L34:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:429:     v0 += s;
	movq	16(%rbp), %rax	# out, tmp8613
	addq	16(%rsp), %r10	# %sfp, tmp5581
	adcq	24(%rsp), %r11	# %sfp,
	movq	%r10, (%rax)	# tmp5581, MEM <uint128_t> [(char * {ref-all})out_165]
	movq	%r11, 8(%rax)	#, MEM <uint128_t> [(char * {ref-all})out_165]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:431: }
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
.L79:
	.cfi_restore_state
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:318:         memcpy(pad_block, aad, remaining_aad);
	movq	544(%rsp), %r8	# %sfp, aad
	vpxor	%xmm1, %xmm1, %xmm1	# tmp4237
	movl	%eax, %esi	# remaining_aad, remaining_aad
	leaq	1120(%rsp), %rdi	#, tmp4240
	vmovdqa	%xmm1, 1120(%rsp)	# tmp4237, MEM[(uint8_t[16] *)&pad_block]
	movq	%r8, %rdx	# aad, aad
	cmpl	$8, %eax	#, remaining_aad
	jnb	.L83	#,
.L8:
	xorl	%ecx, %ecx	# tmp4247
	testb	$4, %sil	#, remaining_aad
	jne	.L84	#,
	testb	$2, %sil	#, remaining_aad
	jne	.L85	#,
.L12:
	andl	$1, %esi	#, remaining_aad
	jne	.L86	#,
.L13:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	xorl	%r11d, %r11d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vmovq	%xmm0, %rax	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	1120(%rsp), %rsi	# MEM <unsigned long> [(uint8_t[16] *)&pad_block], _n
	movq	1128(%rsp), %rdi	# MEM <unsigned long> [(uint8_t[16] *)&pad_block + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movabsq	$1125899906842623, %r10	#, tmp4260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	vpextrq	$1, %xmm0, %rdx	# acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rsi, %rcx	# _n, _889
	movq	%rdi, %rbx	# _n, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rsi, %r12	# _n, _892
	movq	%rdi, %r13	# _n, _892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%r10, %rcx	# tmp4260, _889
	andq	%r11, %rbx	#, _889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdi, %rsi	# _896, _896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%rax, %rcx	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vmovq	%xmm12, %rax	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	adcq	%rdx, %rbx	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdi, %r12	#, _892, _892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	vpextrq	$1, %xmm12, %rdx	# acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrq	$50, %r13	#, _892
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%r10, %r12	# tmp4260, _893
	andq	%r11, %r13	#, _893
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	addq	%rax, %r12	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vmovq	%xmm30, %rax	# acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	adcq	%rdx, %r13	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rsi	#, _896
	xorl	%edi, %edi	# _896
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	vpextrq	$1, %xmm30, %rdx	# acc$32, acc$32
	addq	$268435456, %rsi	#, _5582
	adcq	$0, %rdi	#, _5582
	addq	%rax, %rsi	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rcx, %rax	# a0, _903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%rdx, %rdi	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rbx, %rdx	# a0, _903
	shrdq	$50, %rbx, %rax	#, _903, _903
	shrq	$50, %rdx	#, _903
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r12, %rax	# a1, a1
	adcq	%r13, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rax, %r12	# a1, _906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r10, %rcx	# tmp4260, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %rdx, %r12	#, _906, _906
	movq	%rdx, %r13	# a1, _906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm29, %rdx	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	shrq	$50, %r13	#, _906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%r12, %rsi	# _906, a2
	adcq	%r13, %rdi	# _906, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%rsi, %r12	# a2, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r10, %rax	# tmp4260, a1
	movq	%rax, %r8	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %rdi, %r12	#, _909, _909
	movq	%rdi, %r13	# a2, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm29, %rax	# acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	shrq	$50, %r13	#, _909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%r12, %rax	# _909, acc$48
	adcq	%r13, %rdx	# _909, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %r14	# acc$48, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %r12	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r10, %rsi	# tmp4260, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm31, %rax	# acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdx, %r15	# acc$48, _912
	shrdq	$50, %rdx, %r14	#, _912, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdx, %r13	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	shrq	$50, %r15	#, _912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm31, %rdx	# acc$64, acc$64
	addq	%rax, %r14	# acc$64, a4
	adcq	%rdx, %r15	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r14, %rax	# a4, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r10, %r12	# tmp4260, a3
	andq	%r11, %r13	#, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r15, %rdx	# a4, _915
	shrdq	$50, %r15, %rax	#, _915, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%r12, %xmm5	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	shrq	$50, %rdx	#, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	addq	864(%rsp), %rax	# %sfp, _915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %r13, %xmm5, %xmm5	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	adcq	872(%rsp), %rdx	# %sfp, _915
	vmovq	%rax, %xmm0	# _915, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r10, %r14	# tmp4260, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _918, _918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r11, %r15	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, _915, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%r14, %xmm3	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rdx	#, _918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %r14	# _918, _918
	vmovq	%xmm27, %rax	# acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r15, %xmm3, %xmm3	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, %r15	# _918, _918
	addq	%r14, %rax	# _918, acc$96
	vpextrq	$1, %xmm27, %rdx	# acc$96, acc$96
	adcq	%r15, %rdx	# _918, acc$96
	vmovq	%rax, %xmm2	# acc$96, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm0, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, acc$96, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r10, %rax	# tmp4260, a5
	vpextrq	$1, %xmm0, %rdx	# a5, a5
	andq	%r11, %rdx	#, a5
	vmovq	%rax, %xmm0	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm5, %r15	# a3, tmp8741
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp6542
	mulx	%rcx, %rax, %rdx	# a0, _p0, _p0
	vmovq	%rax, %xmm10	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	816(%rsp), %rdx	# %sfp, tmp6544
	mulx	%rcx, %rax, %rdx	# a0, _922, _922
	vmovq	%rax, %xmm8	# _922, _922
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _922, _922, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp8745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm8, %rax	# _922, _922
	mulx	%r8, %r13, %r14	# a1, _923, _923
	vpextrq	$1, %xmm8, %rdx	# _922, _922
	addq	%r13, %rax	# _923, _922
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	816(%rsp), %r13	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	adcq	%r14, %rdx	# _923, _922
	vmovq	%rax, %xmm8	# _922, _p1
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _922, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%rcx, %rcx, %rbx	# a0, _925, _925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r8, %rdx	# a1, tmp8744
	mulx	%r13, %rax, %rdx	# r1, _926, _926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rax, %rcx	# _926, _927
	adcq	%rdx, %rbx	# _926, _927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp6552
	mulx	%rsi, %rax, %rdx	# a2, _928, _928
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rcx, %rax	# _927, _928
	adcq	%rbx, %rdx	# _927, _928
	vmovq	%rax, %xmm6	# _928, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %rax	# a3, tmp8742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _928, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r8, %r8, %r9	# a1, _930, _930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r13, %rdx	# r1, tmp6555
	mulx	%rsi, %rcx, %rbx	# a2, _931, _931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	addq	%rcx, %r8	# _931, _930
	vmovq	%r8, %xmm7	# _930, _932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	832(%rsp), %r8	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	adcq	%rbx, %r9	# _931, _930
	vpinsrq	$1, %r9, %xmm7, %xmm7	#, _930, _932, _932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r8, %rdx	# r0, tmp6556
	mulx	%rax, %rcx, %rbx	# tmp8742, _933, _933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm7, %rax	# _932, _932
	vpextrq	$1, %xmm7, %rdx	# _932, _932
	addq	%rcx, %rax	# _933, _932
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r13, %rcx	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	adcq	%rbx, %rdx	# _933, _932
	vmovq	%rax, %xmm4	# _932, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm3, %rbx	# a4, tmp8738
	movq	%rcx, %r14	# r1, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _932, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%rsi, %rsi, %rdi	# a2, _935, _935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r13, %rdx	# r1, tmp6559
	mulx	%r15, %rax, %rdx	# tmp8741, _936, _936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm3, %r15	# a4, tmp8740
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rsi	# _936, _937
	adcq	%rdx, %rdi	# _936, _937
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r8, %rdx	# r0, tmp6560
	mulx	%r15, %rax, %rdx	# tmp8740, _938, _938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %r15	# a3, tmp8739
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %rsi	# _938, _p4
	adcq	%rdx, %rdi	# _938, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
	mulx	%r15, %r12, %r13	# tmp8739, _940, _940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%rcx, %rdx	# r1, tmp6562
	mulx	%rbx, %rax, %rdx	# tmp8738, _941, _941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%r12, %rax	# _940, _941
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r8, %r12	# r0, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	adcq	%r13, %rdx	# _940, _941
	vmovq	%rax, %xmm5	# _941, _942
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _941, _942, _942
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rdx	# a5, tmp6563
	mulx	%r8, %rcx, %rbx	# r0, _943, _943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %rax	# _942, _942
	vpextrq	$1, %xmm5, %rdx	# _942, _942
	addq	%rcx, %rax	# _943, _942
	adcq	%rbx, %rdx	# _943, _942
	vmovq	%rax, %xmm12	# _942, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm3, %rbx	# a4, tmp8736
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _942, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vmovq	%xmm10, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	mulx	%rbx, %r8, %r9	# tmp8736, _945, _945
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm0, %rdx	# a5, tmp6566
	mulx	%r14, %rcx, %rbx	# r1, _946, _946
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm2, %rdx	# a6, tmp6567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rcx, %r8	# _946, _947
	adcq	%rbx, %r9	# _946, _947
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	mulx	%r12, %rcx, %rbx	# r0, _948, _948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm0, %rdx	# a5, tmp6568
	mulx	856(%rsp), %r12, %r13	# %sfp, _950, _950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %rdx	# a6, tmp6570
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rcx, %r8	# _948, _p6
	adcq	%rbx, %r9	# _948, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	mulx	%r14, %rcx, %rbx	# r1, _951, _951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vpextrq	$1, %xmm10, %rdx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%rcx, %r12	# _951, _p7_952
	adcq	%rbx, %r13	# _951, _p7_952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	movq	%r12, %rcx	# _p7_952, tmp4304
	movq	%r13, %rbx	# _p7_952,
	salq	$3, %rcx	#, tmp4304
	shldq	$3, %r12, %rbx	#, tmp4304,
	subq	%r12, %rcx	# _p7_952, tmp4305
	sbbq	%r13, %rbx	# _p7_952,
	shldq	$4, %rcx, %rbx	#, tmp4306,
	salq	$4, %rcx	#, tmp4306
	addq	%r12, %rcx	# _p7_952, _954
	adcq	%r13, %rbx	# _p7_952, _954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	addq	%rax, %rcx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm8, %rax	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	adcq	%rdx, %rbx	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm2, %rdx	# a6, tmp6574
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rcx, %r14	# _p0, _958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	mulx	528(%rsp), %r12, %r13	# %sfp, _956, _956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rbx, %r15	# _p0, _958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm8, %rdx	# _p1, _p1
	addq	%rax, %r12	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%xmm6, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	adcq	%rdx, %r13	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrdq	$50, %rbx, %r14	#, _958, _958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpextrq	$1, %xmm6, %rdx	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	shrq	$50, %r15	#, _958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%r12, %r14	# _p1, _p1
	adcq	%r13, %r15	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r14, %r12	# _p1, _961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%r10, %rcx	# tmp4260, a0
	andq	%r11, %rbx	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r15, %r13	# _p1, _961
	shrdq	$50, %r15, %r12	#, _961, _961
	shrq	$50, %r13	#, _961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	addq	%rax, %r12	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm4, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	adcq	%rdx, %r13	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r10, %r14	# tmp4260, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm4, %rdx	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%r11, %r15	#, _p1
	vmovq	%r14, %xmm6	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%r12, %r14	# _p2, _964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r15, %xmm6, %xmm6	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	shrdq	$50, %r13, %r14	#, _964, _964
	movq	%r13, %r15	# _p2, _964
	shrq	$50, %r15	#, _964
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%r14, %rax	# _964, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%r12, %r14	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	adcq	%r15, %rdx	# _964, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%rax, %r12	# _p3, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	movq	%r13, %r15	# _p2, _p2
	andq	%r10, %r14	# tmp4260, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%rdx, %r13	# _p3, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%r11, %r15	#, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r13, %r12	#, _967, _967
	shrq	$50, %r13	#, _967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rsi, %r12	# _p4, _p4
	adcq	%rdi, %r13	# _p4, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r12, %rsi	# _p4, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%r10, %rax	# tmp4260, _p3
	andq	%r11, %rdx	#, _p3
	vmovq	%rax, %xmm2	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r13, %rdi	# _p4, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm12, %rax	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %r13, %rsi	#, _970, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrq	$50, %rdi	#, _970
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%rax, %rsi	# _p5, _p5
	vpextrq	$1, %xmm12, %rdx	# _p5, _p5
	adcq	%rdx, %rdi	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rsi, %rax	# _p5, _973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%r10, %r12	# tmp4260, a4
	andq	%r11, %r13	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rdi, %rdx	# _p5, _973
	shrdq	$50, %rdx, %rax	#, _973, _973
	shrq	$50, %rdx	#, _973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%rax, %r8	# _973, _p6
	adcq	%rdx, %r9	# _973, _p6
	vmovq	%r8, %xmm3	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%r10, %rsi	# tmp4260, a5
	andq	%r11, %rdi	#, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %r9, %xmm3, %xmm3	#, _p6, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movl	$113, %r8d	#, tmp4323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm6, %r9	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vpextrq	$1, %xmm3, %rdx	# _p6, _976
	vmovq	%xmm3, %rax	# _p6, _976
	shrdq	$50, %rdx, %rax	#, _976, _976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	mulq	%r8	# tmp4323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm6, %r8	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	addq	%rax, %rcx	# _977, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vmovq	%xmm3, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %rbx	# _977, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%r10, %rax	# tmp4260, _p6
	vpextrq	$1, %xmm3, %rdx	# _p6, _p6
	andq	%r11, %rdx	#, _p6
	vmovq	%rax, %xmm8	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rcx, %rax	# a0, _980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rbx, %rax	#, _980, _980
	movq	%rbx, %rdx	# a0, _980
	shrq	$50, %rdx	#, _980
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r8, %rax	# a1, a1
	adcq	%r9, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%r10, %rcx	# tmp4260, a0
	andq	%r11, %rbx	#, a0
	vmovq	%rcx, %xmm0	# a0, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rax, %rcx	# a1, _983
	shrdq	$50, %rdx, %rcx	#, _983, _983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rbx, %xmm0, %xmm0	#, a0, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%rdx, %rbx	# a1, _983
	shrq	$50, %rbx	#, _983
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rcx, %r14	# _983, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm2, %rcx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rbx, %r15	# _983, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r10, %rax	# tmp4260, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm2, %rbx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%r11, %rdx	#, a1
	vmovq	%rax, %xmm12	# a1, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r14, %rax	# a2, _986
	shrdq	$50, %r15, %rax	#, _986, _986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r15, %rdx	# a2, _986
	shrq	$50, %rdx	#, _986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	addq	%rcx, %rax	# a3, a3
	adcq	%rbx, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %rcx	# a3, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%r10, %r14	# tmp4260, a2
	andq	%r11, %r15	#, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	shrdq	$50, %rdx, %rcx	#, _989, _989
	movq	%rdx, %rbx	# a3, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%r14, %xmm30	# a2, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	shrq	$50, %rbx	#, _989
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rcx, %r12	# _989, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm8, %rcx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rbx, %r13	# _989, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r10, %rax	# tmp4260, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm8, %rbx	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%r11, %rdx	#, a3
	vmovq	%rax, %xmm29	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r12, %rax	# a4, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %r15, %xmm30, %xmm30	#, a2, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	shrdq	$50, %r13, %rax	#, _992, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm29, %xmm29	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r13, %rdx	# a4, _992
	shrq	$50, %rdx	#, _992
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%rsi, %rax	# a5, a5
	adcq	%rdi, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %rsi	# a5, _995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%r10, %r12	# tmp4260, a4
	andq	%r11, %r13	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, %rdi	# a5, _995
	shrdq	$50, %rdx, %rsi	#, _995, _995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%r12, %xmm31	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rdi	#, _995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%rsi, %rcx	# _995, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r13, %xmm31, %xmm31	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%rdi, %rbx	# _995, a6
	vmovq	%rcx, %xmm27	# a6, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%r10, %rax	# tmp4260, a5
	andq	%r11, %rdx	#, a5
	movq	%rax, 864(%rsp)	# a5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rbx, %xmm27, %xmm27	#, a6, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, 872(%rsp)	# a5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:326:     while (remaining_ptxt >= 512) {
	cmpq	$511, 496(%rsp)	#, %sfp
	ja	.L18	#,
.L80:
	movq	496(%rsp), %r11	# %sfp, remaining_ptxt
	movl	$1, %edi	#, c12
	jmp	.L17	#
.L37:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	xorl	%ecx, %ecx	# i
	jmp	.L24	#
.L35:
	movq	%rax, %rdi	# aad_len, remaining_aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:295:     unsigned __int128 acc[7] = {0};
	vpxord	%xmm27, %xmm27, %xmm27	# acc$96
	movq	$0, 864(%rsp)	#, %sfp
	vpxord	%xmm31, %xmm31, %xmm31	# acc$64
	vpxord	%xmm29, %xmm29, %xmm29	# acc$48
	vpxord	%xmm30, %xmm30, %xmm30	# acc$32
	movq	$0, 872(%rsp)	#, %sfp
	vpxor	%xmm12, %xmm12, %xmm12	# acc$16
	vpxor	%xmm0, %xmm0, %xmm0	# acc
	jmp	.L3	#
.L86:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:318:         memcpy(pad_block, aad, remaining_aad);
	movzbl	(%rdx,%rcx), %eax	#, tmp4255
	movb	%al, (%rdi,%rcx)	# tmp4255,
	jmp	.L13	#
.L85:
	movzwl	(%rdx,%rcx), %eax	#, tmp4252
	movw	%ax, (%rdi,%rcx)	# tmp4252,
	addq	$2, %rcx	#, tmp4247
	andl	$1, %esi	#, remaining_aad
	je	.L13	#,
	jmp	.L86	#
.L84:
	movl	(%rdx), %eax	#* aad, tmp4249
	movl	$4, %ecx	#, tmp4247
	movl	%eax, (%rdi)	# tmp4249,
	testb	$2, %sil	#, remaining_aad
	je	.L12	#,
	jmp	.L85	#
.L83:
	movq	16(%rbp), %r9	# out, out
	andl	$-8, %eax	#, tmp4243
	xorl	%edx, %edx	# tmp4242
.L9:
	movl	%edx, %ecx	# tmp4242, tmp4244
	addl	$8, %edx	#,
	movq	(%r8,%rcx), %rdi	# MEM <char[1:(sizetype) remaining_aad_3170]> [(void *)aad_2747], tmp4245
	movq	%rdi, 1120(%rsp,%rcx)	# tmp4245, MEM <char[1:(sizetype) remaining_aad_3170]> [(void *)&pad_block]
	cmpl	%eax, %edx	# tmp4243, tmp4242
	jb	.L9	#,
	movq	544(%rsp), %rax	# %sfp, aad
	leaq	1120(%rsp,%rdx), %rdi	#, tmp4240
	movq	%r9, 16(%rbp)	# out, out
	addq	%rax, %rdx	# aad, aad
	jmp	.L8	#
.L39:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:389:         while (poly_offset + 16 <= remaining_ptxt) {
	movq	16(%rbp), %rsi	# out, prephitmp_8366
	movq	%r11, %rdx	# remaining_ptxt, prephitmp_8364
.L29:
	movq	%r11, 1008(%rsp)	# remaining_ptxt, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:395:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	vpxor	%xmm1, %xmm1, %xmm1	# tmp5387
	leaq	1136(%rsp), %rdi	#, tmp5388
	vmovdqa64	%xmm27, 1024(%rsp)	# acc$96, %sfp
	vmovdqa64	%xmm29, 1040(%rsp)	# acc$48, %sfp
	vmovdqa64	%xmm30, 1056(%rsp)	# acc$32, %sfp
	vmovdqa	%xmm12, 1072(%rsp)	# acc$16, %sfp
	vmovdqa	%xmm0, 1088(%rsp)	# acc, %sfp
	vmovdqa64	%xmm31, 1104(%rsp)	# acc$64, %sfp
	vmovdqa	%xmm1, 1136(%rsp)	# tmp5387, MEM[(uint8_t[16] *)&pad_block]
	vzeroupper
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	1136(%rsp), %rax	# MEM <unsigned long> [(uint8_t[16] *)&pad_block], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	xorl	%ebx, %ebx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:127:     unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
	movq	1144(%rsp), %rdx	# MEM <unsigned long> [(uint8_t[16] *)&pad_block + 8B], _n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	1088(%rsp), %r11	# %sfp, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movabsq	$1125899906842623, %rcx	#, tmp5398
	movq	%rax, %rsi	# _n, _2246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	1096(%rsp), %r12	# %sfp, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	1072(%rsp), %r14	# %sfp, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	movq	%rdx, %rdi	# _n, _2246
	andq	%rcx, %rsi	# tmp5398, _2246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rdx, %r13	# _n, _2249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	1080(%rsp), %r15	# %sfp, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	andq	%rbx, %rdi	#, _2246
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:129:     unsigned __int128 a0 = acc[0] + (_n & MASK50);
	addq	%r11, %rsi	# acc, a0
	adcq	%r12, %rdi	# acc, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	movq	%rax, %r12	# _n, _2249
	shrq	$50, %r13	#, _2249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	%rdx, %rax	# _2253, _2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	shrdq	$50, %rdx, %r12	#, _2249, _2249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	andq	%rbx, %r13	#, _2250
	andq	%rcx, %r12	# tmp5398, _2250
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	addq	%r14, %r12	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	1056(%rsp), %r14	# %sfp, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:130:     unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
	adcq	%r15, %r13	# acc$16, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	shrq	$36, %rax	#, _2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	movq	1064(%rsp), %r15	# %sfp, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	xorl	%edx, %edx	# _2253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	addq	$268435456, %rax	#, _5502
	adcq	$0, %rdx	#, _5502
	addq	%r14, %rax	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %r14	# a0, _2260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:131:     unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
	adcq	%r15, %rdx	# acc$32, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %r14	#, _2260, _2260
	movq	%rdi, %r15	# a0, _2260
	shrq	$50, %r15	#, _2260
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%r14, %r12	# _2260, a1
	adcq	%r15, %r13	# _2260, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r12, %r14	# a1, _2263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:137:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rcx, %rsi	# tmp5398, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r13, %r15	# a1, _2263
	shrdq	$50, %r13, %r14	#, _2263, _2263
	shrq	$50, %r15	#, _2263
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	addq	%rax, %r14	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r12, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rdx, %r15	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a1
	movq	%r13, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	%r14, %r12	# a2, _2266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rbx, %rdx	#, a1
	vmovq	%rax, %xmm5	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	shrdq	$50, %r15, %r12	#, _2266, _2266
	movq	%r15, %r13	# a2, _2266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	1040(%rsp), %rax	# %sfp, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:138:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, a1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	shrq	$50, %r13	#, _2266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	movq	1048(%rsp), %rdx	# %sfp, acc$48
	addq	%r12, %rax	# _2266, acc$48
	adcq	%r13, %rdx	# _2266, acc$48
	vmovq	%rax, %xmm0	# acc$48, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rcx, %r14	# tmp5398, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	1104(%rsp), %rax	# %sfp, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:139:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, acc$48, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	movq	1112(%rsp), %rdx	# %sfp, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpextrq	$1, %xmm0, %r13	# a3, _2269
	vmovq	%xmm0, %r12	# a3, _2269
	shrdq	$50, %r13, %r12	#, _2269, _2269
	shrq	$50, %r13	#, _2269
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rax, %r12	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vmovq	%xmm0, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdx, %r13	# acc$64, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a3
	vpextrq	$1, %xmm0, %rdx	# a3, a3
	andq	%rbx, %rdx	#, a3
	vmovq	%rax, %xmm0	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r12, %rax	# a4, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:140:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#, a3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r13, %rdx	# a4, _2272
	shrdq	$50, %r13, %rax	#, _2272, _2272
	shrq	$50, %rdx	#, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	addq	864(%rsp), %rax	# %sfp, _2272
	adcq	872(%rsp), %rdx	# %sfp, _2272
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rcx, %r12	# tmp5398, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%rax, %xmm2	# _2272, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrdq	$50, %rdx, %rax	#, _2275, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rbx, %r13	#, a4
	vmovq	%r12, %xmm3	# a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _2272, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %r9	# _2275, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %rdx	#, _2275
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	movq	1024(%rsp), %rax	# %sfp, acc$96
	movq	%rdx, %r10	# _2275, _2275
	movq	1032(%rsp), %rdx	# %sfp, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:141:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r13, %xmm3, %xmm3	#, a4, a4, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%r9, %rax	# _2275, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	816(%rsp), %r9	# %sfp, r1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%r10, %rdx	# _2275, acc$96
	vmovq	%rax, %xmm4	# acc$96, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm2, %rax	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, acc$96, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:142:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a5
	vpextrq	$1, %xmm2, %rdx	# a5, a5
	andq	%rbx, %rdx	#, a5
	vmovq	%rax, %xmm2	# a5, a5
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, a5, a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:144:     unsigned __int128 _p0 = a0 * r0;
	movq	832(%rsp), %rdx	# %sfp, tmp7858
	mulx	%rsi, %rax, %rdx	# a0, _p0, _p0
	vmovq	%rax, %xmm12	# _p0, _p0
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, _p0, _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	movq	%r9, %rdx	# r1, tmp7860
	mulx	%rsi, %rax, %rdx	# a0, _2279, _2279
	vmovq	%rax, %xmm10	# _2279, _2279
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _2279, _2279, _2279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vmovq	%xmm5, %rdx	# a1, tmp8635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	mulx	832(%rsp), %r11, %r12	# %sfp, _2280, _2280
	vmovq	%xmm10, %rax	# _2279, _2279
	vpextrq	$1, %xmm10, %rdx	# _2279, _2279
	addq	%r11, %rax	# _2280, _2279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	856(%rsp), %r11	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	adcq	%r12, %rdx	# _2280, _2279
	vmovq	%rax, %xmm10	# _2279, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	832(%rsp), %r12	# %sfp, r0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:145:     unsigned __int128 _p1 = a0 * r1 + a1 * r0;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _2279, _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	856(%rsp), %rdx	# %sfp, r2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vpextrq	$1, %xmm10, %r10	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	mulx	%rsi, %rsi, %rdi	# a0, _2282, _2282
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vmovq	%xmm5, %rdx	# a1, tmp8634
	mulx	%r9, %rax, %rdx	# r1, _2283, _2283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rax, %rsi	# _2283, _2284
	adcq	%rdx, %rdi	# _2283, _2284
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	movq	%r12, %rdx	# r0, tmp7868
	mulx	%r14, %rax, %rdx	# a2, _2285, _2285
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	addq	%rsi, %rax	# _2284, _2285
	adcq	%rdi, %rdx	# _2284, _2285
	vmovq	%rax, %xmm8	# _2285, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %rax	# a1, tmp8633
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:146:     unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _2285, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r11, %rdx	# r2, r2
	mulx	%rax, %rax, %rdx	# tmp8633, _2287, _2287
	vmovq	%rax, %xmm5	# _2287, _2287
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2287, _2287, _2287
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	movq	%r9, %rdx	# r1, tmp7871
	mulx	%r14, %rsi, %rdi	# a2, _2288, _2288
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %rax	# _2287, _2287
	vpextrq	$1, %xmm5, %rdx	# _2287, _2287
	addq	%rsi, %rax	# _2288, _2287
	adcq	%rdi, %rdx	# _2288, _2287
	vmovq	%rax, %xmm5	# _2287, _2289
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2287, _2289, _2289
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7872
	mulx	%r12, %rsi, %rdi	# r0, _2290, _2290
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:147:     unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
	vmovq	%xmm5, %rax	# _2289, _2289
	vpextrq	$1, %xmm5, %rdx	# _2289, _2289
	addq	%rsi, %rax	# _2290, _2289
	adcq	%rdi, %rdx	# _2290, _2289
	vmovq	%rax, %xmm6	# _2289, _p3
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _2289, _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r11, %rdx	# r2, r2
	mulx	%r14, %r14, %r15	# a2, _2292, _2292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7875
	mulx	%r9, %rax, %rdx	# r1, _2293, _2293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	addq	%rax, %r14	# _2293, _2294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	vmovq	%xmm3, %rax	# a4, tmp8630
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	adcq	%rdx, %r15	# _2293, _2294
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r12, %rdx	# r0, tmp7876
	mulx	%rax, %rsi, %rdi	# tmp8630, _2295, _2295
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%r14, %rax	# _2294, _2294
	movq	%r15, %rdx	# _2294, _2294
	addq	%rsi, %rax	# _2295, _2294
	adcq	%rdi, %rdx	# _2295, _2294
	movq	%rax, %r14	# _2294, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm3, %rax	# a4, tmp8629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:148:     unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
	movq	%rdx, %r15	# _2294, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm0, %rdx	# a3, tmp7878
	mulx	%r11, %rsi, %rdi	# r2, _2297, _2297
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	movq	%r9, %rdx	# r1, tmp7880
	mulx	%rax, %rax, %rdx	# tmp8629, _2298, _2298
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	addq	%rsi, %rax	# _2297, _2298
	adcq	%rdi, %rdx	# _2297, _2298
	vmovq	%rax, %xmm5	# _2298, _2299
	vpinsrq	$1, %rdx, %xmm5, %xmm5	#, _2298, _2299, _2299
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7881
	mulx	832(%rsp), %rsi, %rdi	# %sfp, _2300, _2300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vmovq	%xmm5, %rax	# _2299, _2299
	vpextrq	$1, %xmm5, %rdx	# _2299, _2299
	addq	%rsi, %rax	# _2300, _2299
	adcq	%rdi, %rdx	# _2300, _2299
	vmovq	%rax, %xmm14	# _2299, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm3, %rdi	# a4, tmp8627
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:149:     unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
	vpinsrq	$1, %rdx, %xmm14, %xmm14	#, _2299, _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r11, %rdx	# r2, r2
	mulx	%rdi, %r12, %r13	# tmp8627, _2302, _2302
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm2, %rdx	# a5, tmp7884
	mulx	%r9, %rax, %rdx	# r1, _2303, _2303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	addq	%rax, %r12	# _2303, _2304
	adcq	%rdx, %r13	# _2303, _2304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	vmovq	%xmm4, %rdx	# a6, tmp7885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r12, %rax	# _2304, _2304
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	mulx	832(%rsp), %rsi, %rdi	# %sfp, _2305, _2305
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:150:     unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
	movq	%r13, %rdx	# _2304, _2304
	addq	%rsi, %rax	# _2305, _2304
	adcq	%rdi, %rdx	# _2305, _2304
	movq	%rax, %r12	# _2304, _p6
	movq	%rdx, %r13	# _2304, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm2, %rdx	# a5, tmp7887
	mulx	%r11, %rax, %rdx	#, _2307, _2307
	vmovq	%rax, %xmm3	# _2307, _2307
	vpinsrq	$1, %rdx, %xmm3, %xmm3	#, _2307, _2307, _2307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm4, %rdx	# a6, tmp7889
	mulx	%r9, %rsi, %rdi	# r1, _2308, _2308
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	vmovq	%xmm3, %rax	# _2307, _2307
	vpextrq	$1, %xmm3, %rdx	# _2307, _2307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm10, %r9	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:151:     unsigned __int128 _p7 = a5 * r2 + a6 * r1;
	addq	%rsi, %rax	# _2308, _2307
	adcq	%rdi, %rdx	# _2308, _2307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	movq	%rax, %rsi	# _p7_2309, tmp5442
	movq	%rdx, %rdi	# _p7_2309,
	salq	$3, %rsi	#, tmp5442
	shldq	$3, %rax, %rdi	#, tmp5442,
	subq	%rax, %rsi	# _p7_2309, tmp5443
	sbbq	%rdx, %rdi	# _p7_2309,
	shldq	$4, %rsi, %rdi	#, tmp5444,
	salq	$4, %rsi	#, tmp5444
	addq	%rax, %rsi	# _p7_2309, _2311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	vmovq	%xmm12, %rax	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	adcq	%rdx, %rdi	# _p7_2309, _2311
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:154:     _p0 += _p7 * 113;
	addq	%rax, %rsi	# _p0, _p0
	vpextrq	$1, %xmm12, %rdx	# _p0, _p0
	adcq	%rdx, %rdi	# _p0, _p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	vmovq	%xmm4, %rdx	# a6, tmp7893
	mulx	528(%rsp), %rax, %rdx	# %sfp, _2313, _2313
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rdi, %r11	# _p0, _2315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:155:     _p1 += _p8 * 113;
	addq	%r9, %rax	# _p1, _p1
	adcq	%r10, %rdx	# _p1, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	movq	%rsi, %r10	# _p0, _2315
	shrq	$50, %r11	#, _2315
	shrdq	$50, %rdi, %r10	#, _2315, _2315
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	addq	%r10, %rax	# _2315, _p1
	adcq	%r11, %rdx	# _2315, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%rax, %r10	# _p1, _2318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:157:     _p1 += _p0 >> 50; a0 = _p0 & MASK50;
	andq	%rcx, %rsi	# tmp5398, a0
	andq	%rbx, %rdi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	shrdq	$50, %rdx, %r10	#, _2318, _2318
	movq	%rdx, %r11	# _p1, _2318
	shrq	$50, %r11	#, _2318
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	movq	%r10, %r8	# _2318, _2318
	vmovq	%xmm8, %r10	# _p2, _p2
	addq	%r8, %r10	# _2318, _p2
	movq	%r11, %r9	# _2318, _2318
	vpextrq	$1, %xmm8, %r11	# _p2, _p2
	adcq	%r9, %r11	# _2318, _p2
	vmovq	%r10, %xmm4	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	andq	%rcx, %rax	# tmp5398, _p1
	andq	%rbx, %rdx	#, _p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %r11, %xmm4, %xmm4	#, _p2, _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vmovq	%rax, %xmm8	# _p1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm6, %r10	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:158:     _p2 += _p1 >> 50; a1 = _p1 & MASK50;
	vpinsrq	$1, %rdx, %xmm8, %xmm8	#, _p1, a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm4, %rax	# _p2, _2321
	vpextrq	$1, %xmm4, %rdx	# _p2, _2321
	shrdq	$50, %rdx, %rax	#, _2321, _2321
	shrq	$50, %rdx	#, _2321
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpextrq	$1, %xmm6, %r11	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vmovq	%xmm14, %r9	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	addq	%rax, %r10	# _2321, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vmovq	%xmm4, %rax	# _p2, _p2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	adcq	%rdx, %r11	# _2321, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	andq	%rcx, %rax	# tmp5398, _p2
	vpextrq	$1, %xmm4, %rdx	# _p2, _p2
	andq	%rbx, %rdx	#, _p2
	vmovq	%rax, %xmm4	# _p2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r10, %rax	# _p3, _2324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:159:     _p3 += _p2 >> 50; a2 = _p2 & MASK50;
	vpinsrq	$1, %rdx, %xmm4, %xmm4	#, _p2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	shrdq	$50, %r11, %rax	#, _2324, _2324
	movq	%r11, %rdx	# _p3, _2324
	shrq	$50, %rdx	#, _2324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	addq	%rax, %r14	# _2324, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r10, %rax	# _p3, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	adcq	%rdx, %r15	# _2324, _p4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	andq	%rcx, %rax	# tmp5398, _p3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	vpextrq	$1, %xmm14, %r10	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	movq	%r11, %rdx	# _p3, _p3
	andq	%rbx, %rdx	#, _p3
	vmovq	%rax, %xmm2	# _p3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	movq	%r14, %rax	# _p4, _2327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:160:     _p4 += _p3 >> 50; a3 = _p3 & MASK50;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _p3, a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	shrdq	$50, %r15, %rax	#, _2327, _2327
	movq	%r15, %rdx	# _p4, _2327
	shrq	$50, %rdx	#, _2327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	addq	%r9, %rax	# _p5, _p5
	adcq	%r10, %rdx	# _p5, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rax, %r10	# _p5, _2330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:161:     _p5 += _p4 >> 50; a4 = _p4 & MASK50;
	andq	%rcx, %r14	# tmp5398, a4
	andq	%rbx, %r15	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rdx, %r11	# _p5, _2330
	shrdq	$50, %rdx, %r10	#, _2330, _2330
	shrq	$50, %r11	#, _2330
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	addq	%r12, %r10	# _p6, _2330
	adcq	%r13, %r11	# _p6, _2330
	vmovq	%r10, %xmm6	# _2330, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	andq	%rcx, %rax	# tmp5398, _p5
	andq	%rbx, %rdx	#, _p5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, _2330, _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:162:     _p6 += _p5 >> 50; a5 = _p5 & MASK50;
	movq	%rax, %r12	# _p5, a5
	movq	%rdx, %r13	# _p5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	vmovq	%xmm6, %rax	# _p6, _2333
	vpextrq	$1, %xmm6, %rdx	# _p6, _2333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%xmm8, %r10	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	shrdq	$50, %rdx, %rax	#, _2333, _2333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	movl	$113, %edx	#, tmp5461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpextrq	$1, %xmm8, %r11	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	mulx	%rax, %rax, %rdx	# _2333, _2334, _2334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	addq	%rax, %rsi	# _2334, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vmovq	%xmm6, %rax	# _p6, _p6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:164:     a0 += (_p6 >> 50) * 113;
	adcq	%rdx, %rdi	# _2334, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	andq	%rcx, %rax	# tmp5398, _p6
	vpextrq	$1, %xmm6, %rdx	# _p6, _p6
	andq	%rbx, %rdx	#, _p6
	vmovq	%rax, %xmm10	# _p6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	movq	%rsi, %rax	# a0, _2337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:165:     a6 = _p6 & MASK50;
	vpinsrq	$1, %rdx, %xmm10, %xmm10	#, _p6, a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	shrdq	$50, %rdi, %rax	#, _2337, _2337
	movq	%rdi, %rdx	# a0, _2337
	shrq	$50, %rdx	#, _2337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	addq	%rax, %r10	# _2337, a1
	adcq	%rdx, %r11	# _2337, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	andq	%rcx, %rsi	# tmp5398, a0
	andq	%rbx, %rdi	#, a0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	shrdq	$50, %r11, %rax	#, _2340, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vmovq	%rsi, %xmm0	# a0, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r11, %rdx	# a1, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vmovq	%xmm4, %rsi	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	shrq	$50, %rdx	#, _2340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:167:     a1 += a0 >> 50; a0 &= MASK50;
	vpinsrq	$1, %rdi, %xmm0, %xmm0	#, a0, acc, acc
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpextrq	$1, %xmm4, %rdi	# a2, a2
	addq	%rax, %rsi	# _2340, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	movq	%r10, %rax	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	adcq	%rdx, %rdi	# _2340, a2
	vmovq	%rsi, %xmm4	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a1
	movq	%r11, %rdx	# a1, a1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	vpinsrq	$1, %rdi, %xmm4, %xmm4	#, a2, a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:168:     a2 += a1 >> 50; a1 &= MASK50;
	andq	%rbx, %rdx	#, a1
	vmovq	%rax, %xmm12	# a1, acc$16
	vpinsrq	$1, %rdx, %xmm12, %xmm12	#, a1, acc$16, acc$16
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %rax	# a2, _2343
	vpextrq	$1, %xmm4, %rdx	# a2, _2343
	shrdq	$50, %rdx, %rax	#, _2343, _2343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm2, %rsi	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	shrq	$50, %rdx	#, _2343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpextrq	$1, %xmm2, %rdi	# a3, a3
	addq	%rsi, %rax	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vmovq	%xmm4, %rsi	# a2, a2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	adcq	%rdi, %rdx	# a3, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	andq	%rcx, %rsi	# tmp5398, a2
	vpextrq	$1, %xmm4, %rdi	# a2, a2
	andq	%rbx, %rdi	#, a2
	vmovq	%rsi, %xmm30	# a2, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rax, %rsi	# a3, _2346
	shrdq	$50, %rdx, %rsi	#, _2346, _2346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:169:     a3 += a2 >> 50; a2 &= MASK50;
	vpinsrq	$1, %rdi, %xmm30, %xmm30	#, a2, acc$32, acc$32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	movq	%rdx, %rdi	# a3, _2346
	shrq	$50, %rdi	#, _2346
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	addq	%rsi, %r14	# _2346, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vmovq	%xmm10, %rsi	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	adcq	%rdi, %r15	# _2346, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpextrq	$1, %xmm10, %rdi	# a6, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	andq	%rbx, %rdx	#, a3
	vmovq	%rax, %xmm29	# a3, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r14, %rax	# a4, _2349
	shrdq	$50, %r15, %rax	#, _2349, _2349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:170:     a4 += a3 >> 50; a3 &= MASK50;
	vpinsrq	$1, %rdx, %xmm29, %xmm29	#, a3, acc$48, acc$48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	movq	%r15, %rdx	# a4, _2349
	shrq	$50, %rdx	#, _2349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	addq	%r12, %rax	# a5, a5
	adcq	%r13, %rdx	# a5, a5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rax, %r12	# a5, _2352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	andq	%rcx, %r14	# tmp5398, a4
	andq	%rbx, %r15	#, a4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, %r13	# a5, _2352
	shrdq	$50, %rdx, %r12	#, _2352, _2352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vmovq	%r14, %xmm31	# a4, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	shrq	$50, %r13	#, _2352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	addq	%r12, %rsi	# _2352, a6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:171:     a5 += a4 >> 50; a4 &= MASK50;
	vpinsrq	$1, %r15, %xmm31, %xmm31	#, a4, acc$64, acc$64
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	adcq	%r13, %rdi	# _2352, a6
	vmovq	%rsi, %xmm27	# a6, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	andq	%rcx, %rax	# tmp5398, a5
	andq	%rbx, %rdx	#, a5
	movq	%rax, 864(%rsp)	# a5, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	vpinsrq	$1, %rdi, %xmm27, %xmm27	#, a6, acc$96, acc$96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:172:     a6 += a5 >> 50; a5 &= MASK50;
	movq	%rdx, 872(%rsp)	# a5, %sfp
	movq	1008(%rsp), %r11	# %sfp, remaining_ptxt
	jmp	.L31	#
.L38:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:383:         for (size_t i = 0; i < remaining_ptxt; ++i) {
	movq	%rcx, %rax	# i, tmp.275
	xorl	%edx, %edx	# niters_vector_mult_vf.274
	jmp	.L26	#
.L81:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/7_ILP.c:395:             memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
	movq	%r11, %rdx	# remaining_ptxt, prephitmp_8364
	subq	%rax, %rdx	# _8320, prephitmp_8364
	addq	16(%rbp), %rax	# out, _8320
	movq	%rax, %rsi	# _8320, prephitmp_8366
	jmp	.L29	#
.L82:
	movl	$1, %r8d	#, _5487
	jmp	.L32	#
	.cfi_endproc
.LFE7307:
	.size	chacha20_poly350_aead_ilp, .-chacha20_poly350_aead_ilp
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC4:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC10:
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
