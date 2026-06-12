	.file	"2_Basic_opt.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_basic_opt
	.type	chacha20_poly1305_aead_basic_opt, @function
chacha20_poly1305_aead_basic_opt:
.LFB22:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm6	# plaintext, plaintext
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:58: void chacha20_poly1305_aead_basic_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	16(%rbp), %rax	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:61:     cipher[0] = 0x61707865;
	vmovdqa	.LC0(%rip), %xmm1	#, tmp661
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:65:     memcpy(cipher + 4, key, 32);
	vmovdqu8	(%rsi), %ymm2	# MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:58: void chacha20_poly1305_aead_basic_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%r9, 48(%rsp)	# ptxt_size, %sfp
	movq	%rax, 136(%rsp)	# out, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:67:     memcpy(cipher + 13, nonce, 12);
	movq	(%rdx), %rax	# MEM <char[1:12]> [(void *)nonce_422(D)], MEM <char[1:12]> [(void *)nonce_422(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:58: void chacha20_poly1305_aead_basic_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%rcx, 40(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:67:     memcpy(cipher + 13, nonce, 12);
	movq	%rax, 308(%rsp)	# MEM <char[1:12]> [(void *)nonce_422(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
	movl	8(%rdx), %eax	# MEM <char[1:12]> [(void *)nonce_422(D)], MEM <char[1:12]> [(void *)nonce_422(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:58: void chacha20_poly1305_aead_basic_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%r8, 56(%rsp)	# aad_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:67:     memcpy(cipher + 13, nonce, 12);
	movl	%eax, 164(%rsp)	# MEM <char[1:12]> [(void *)nonce_422(D)], %sfp
	movl	%eax, 316(%rsp)	# MEM <char[1:12]> [(void *)nonce_422(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:70:     const int remainder = ptxt_size & 63u;
	movl	%r9d, %eax	# ptxt_size, remainder
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:66:     cipher[12] = 1;
	movl	$1, 304(%rsp)	#, cipher[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:70:     const int remainder = ptxt_size & 63u;
	andl	$63, %eax	#, remainder
	movl	%eax, 64(%rsp)	# remainder, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:71:     const uint64_t cycles = ptxt_size - remainder;
	movq	%r9, %rax	# ptxt_size, _2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:61:     cipher[0] = 0x61707865;
	vmovdqa	%xmm1, 256(%rsp)	# tmp661, MEM <vector(4) unsigned int> [(unsigned int *)&cipher]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:71:     const uint64_t cycles = ptxt_size - remainder;
	andl	$63, %eax	#, _2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:76:     for (; offset < cycles; offset += 64) {
	andq	$-64, %r9	#, cycles
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:71:     const uint64_t cycles = ptxt_size - remainder;
	movq	%rax, 32(%rsp)	# _2, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:65:     memcpy(cipher + 4, key, 32);
	vmovdqu8	%ymm2, 272(%rsp)	# MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], MEM <vector(32) unsigned char> [(char * {ref-all})&cipher + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:76:     for (; offset < cycles; offset += 64) {
	movq	%r9, 128(%rsp)	# cycles, %sfp
	je	.L21	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	308(%rsp), %eax	# cipher[13], _721
	vmovdqa	%xmm2, %xmm0	# tmp667, _1624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:72:     uint64_t offset = 0;
	xorl	%r14d, %r14d	# offset
	vpextrd	$1, %xmm2, 124(%rsp)	#, tmp667, %sfp
	vextracti32x4	$1, %ymm2, %xmm5	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], _1629
	vpextrd	$2, %xmm2, 120(%rsp)	#, tmp667, %sfp
	vpextrd	$3, %xmm2, 116(%rsp)	#, tmp667, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	$1, 160(%rsp)	#, %sfp
	valignd	$5, %ymm2, %ymm2, %ymm4	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], _1630
	movl	%eax, 156(%rsp)	# _721, %sfp
	movl	312(%rsp), %eax	# cipher[14], _735
	valignd	$6, %ymm2, %ymm2, %ymm3	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], _1631
	valignd	$7, %ymm2, %ymm2, %ymm2	#, MEM <vector(32) unsigned char> [(char * {ref-all})key_418(D)], _1632
	movl	%eax, 152(%rsp)	# _735, %sfp
	movl	300(%rsp), %eax	# cipher, working_state_I_lsm.74
	movl	%eax, 68(%rsp)	# working_state_I_lsm.74, %sfp
	movl	284(%rsp), %eax	# cipher, working_state_I_lsm.72
	movl	%eax, 84(%rsp)	# working_state_I_lsm.72, %sfp
	movl	268(%rsp), %eax	# cipher, working_state_I_lsm.71
	movl	%eax, 100(%rsp)	# working_state_I_lsm.71, %sfp
	movl	296(%rsp), %eax	# cipher, working_state_I_lsm.70
	movl	%eax, 72(%rsp)	# working_state_I_lsm.70, %sfp
	movl	280(%rsp), %eax	# cipher, working_state_I_lsm.68
	movl	%eax, 88(%rsp)	# working_state_I_lsm.68, %sfp
	movl	264(%rsp), %eax	# cipher, working_state_I_lsm.67
	movl	%eax, 104(%rsp)	# working_state_I_lsm.67, %sfp
	movl	292(%rsp), %eax	# cipher, working_state_I_lsm.66
	movl	%eax, 76(%rsp)	# working_state_I_lsm.66, %sfp
	movl	276(%rsp), %eax	# cipher, working_state_I_lsm.64
	movl	%eax, 92(%rsp)	# working_state_I_lsm.64, %sfp
	movl	260(%rsp), %eax	# cipher, working_state_I_lsm.63
	movl	%eax, 108(%rsp)	# working_state_I_lsm.63, %sfp
	movl	288(%rsp), %eax	# cipher, working_state_I_lsm.62
	movl	%eax, 80(%rsp)	# working_state_I_lsm.62, %sfp
	movl	272(%rsp), %eax	# cipher, working_state_I_lsm.60
	movl	%eax, 96(%rsp)	# working_state_I_lsm.60, %sfp
	movl	256(%rsp), %eax	# cipher, working_state_I_lsm.59
	movl	%eax, 112(%rsp)	# working_state_I_lsm.59, %sfp
	.p2align 4
	.p2align 3
.L4:
	movl	68(%rsp), %eax	# %sfp, working_state_I_lsm.74
	movl	100(%rsp), %edi	# %sfp, working_state_I_lsm.71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:72:     uint64_t offset = 0;
	movl	$10, 168(%rsp)	#, %sfp
	movq	%r14, 144(%rsp)	# offset, %sfp
	movl	72(%rsp), %r15d	# %sfp, working_state_I_lsm.70
	movl	88(%rsp), %ecx	# %sfp, working_state_I_lsm.68
	movl	76(%rsp), %edx	# %sfp, working_state_I_lsm.66
	movl	%eax, 184(%rsp)	# working_state_I_lsm.74, %sfp
	movl	164(%rsp), %eax	# %sfp, MEM <char[1:12]> [(void *)nonce_422(D)]
	movl	152(%rsp), %r12d	# %sfp, working_state_I_lsm.69
	movl	104(%rsp), %r9d	# %sfp, working_state_I_lsm.67
	movl	92(%rsp), %ebx	# %sfp, working_state_I_lsm.64
	movl	%eax, 188(%rsp)	# MEM <char[1:12]> [(void *)nonce_422(D)], %sfp
	movl	84(%rsp), %eax	# %sfp, working_state_I_lsm.72
	movl	108(%rsp), %r10d	# %sfp, working_state_I_lsm.63
	movl	80(%rsp), %r8d	# %sfp, working_state_I_lsm.62
	movl	%eax, 180(%rsp)	# working_state_I_lsm.72, %sfp
	movl	304(%rsp), %esi	# cipher, working_state_I_lsm.61
	movl	156(%rsp), %eax	# %sfp, _721
	movl	96(%rsp), %r11d	# %sfp, working_state_I_lsm.60
	movl	112(%rsp), %r13d	# %sfp, working_state_I_lsm.59
	.p2align 4
	.p2align 3
.L3:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:79:         CHACHA20_ROUNDS(working_state);
	addl	%ebx, %r10d	# working_state_I_lsm.64, _21
	addl	%r11d, %r13d	# working_state_I_lsm.60, _5
	addl	%ecx, %r9d	# working_state_I_lsm.68, _37
	xorl	%r10d, %eax	# _21, _23
	xorl	%r13d, %esi	# _5, _7
	xorl	%r9d, %r12d	# _37, _39
	rorx	$16, %eax, %eax	#, _23, _24
	addl	%eax, %edx	# _24, _26
	rorx	$16, %esi, %esi	#, _7, _8
	addl	%esi, %r8d	# _8, _10
	xorl	%edx, %ebx	# _26, _27
	xorl	%r8d, %r11d	# _10, _11
	rorx	$16, %r12d, %r12d	#, _39, _40
	rorx	$20, %ebx, %ebx	#, _27, _28
	addl	%ebx, %r10d	# _28, _29
	rorx	$20, %r11d, %r11d	#, _11, _12
	addl	%r11d, %r13d	# _12, _13
	xorl	%r10d, %eax	# _29, _30
	xorl	%r13d, %esi	# _13, _14
	rorx	$24, %eax, %eax	#, _30, _31
	addl	%eax, %edx	# _31, _32
	rorx	$24, %esi, %esi	#, _14, _15
	leal	(%r8,%rsi), %r14d	#, _16
	xorl	%edx, %ebx	# _32, _33
	movl	%edx, 192(%rsp)	# _32, %sfp
	movl	180(%rsp), %edx	# %sfp, working_state_I_lsm.72
	xorl	%r14d, %r11d	# _16, _17
	movl	188(%rsp), %r8d	# %sfp, working_state_I_lsm.73
	movl	%r14d, 224(%rsp)	# _16, %sfp
	rorx	$25, %r11d, %r14d	#, _17, _18
	rorx	$25, %ebx, %ebx	#, _33, _34
	addl	%edx, %edi	# working_state_I_lsm.72, _53
	movl	%r14d, 176(%rsp)	# _18, %sfp
	leal	(%r12,%r15), %r14d	#, _42
	addl	%ebx, %r13d	# _34, _67
	movl	184(%rsp), %r15d	# %sfp, working_state_I_lsm.74
	xorl	%edi, %r8d	# _53, working_state_I_lsm.73
	xorl	%r14d, %ecx	# _42, _43
	rorx	$16, %r8d, %r8d	#, _55, _56
	rorx	$20, %ecx, %ecx	#, _43, _44
	addl	%ecx, %r9d	# _44, _45
	leal	(%r15,%r8), %r11d	#, _58
	xorl	%r9d, %r12d	# _45, _46
	xorl	%r11d, %edx	# _58, working_state_I_lsm.72
	rorx	$24, %r12d, %r12d	#, _46, _47
	addl	%r12d, %r14d	# _47, _48
	rorx	$20, %edx, %edx	#, _59, _60
	addl	%edx, %edi	# _60, _61
	xorl	%r14d, %ecx	# _48, _49
	xorl	%edi, %r8d	# _61, _62
	rorx	$25, %ecx, %ecx	#, _49, _50
	rorx	$24, %r8d, %r8d	#, _62, _63
	addl	%r8d, %r11d	# _63, _64
	xorl	%r13d, %r8d	# _67, _68
	rorx	$16, %r8d, %r8d	#, _68, _69
	addl	%r8d, %r14d	# _69, _70
	xorl	%r11d, %edx	# _64, _65
	xorl	%r14d, %ebx	# _70, _71
	addl	%ecx, %r10d	# _50, _79
	rorx	$25, %edx, %edx	#, _65, _66
	addl	%edx, %r9d	# _66, _91
	xorl	%r10d, %esi	# _79, _80
	rorx	$20, %ebx, %ebx	#, _71, _72
	addl	%ebx, %r13d	# _72, working_state_I_lsm.59
	xorl	%r9d, %eax	# _91, _92
	rorx	$16, %esi, %esi	#, _80, _81
	addl	%esi, %r11d	# _81, _82
	xorl	%r13d, %r8d	# working_state_I_lsm.59, _74
	rorx	$16, %eax, %eax	#, _92, _93
	xorl	%r11d, %ecx	# _82, _83
	rorx	$24, %r8d, %r15d	#, _74, working_state_I_lsm.73
	movl	%r15d, 188(%rsp)	# working_state_I_lsm.73, %sfp
	addl	%r14d, %r15d	# _70, working_state_I_lsm.70
	rorx	$20, %ecx, %ecx	#, _83, _84
	addl	%ecx, %r10d	# _84, working_state_I_lsm.63
	movl	176(%rsp), %r14d	# %sfp, _18
	xorl	%r15d, %ebx	# working_state_I_lsm.70, _77
	xorl	%r10d, %esi	# working_state_I_lsm.63, _86
	rorx	$25, %ebx, %ebx	#, _77, working_state_I_lsm.64
	rorx	$24, %esi, %esi	#, _86, working_state_I_lsm.61
	leal	(%r11,%rsi), %r8d	#, working_state_I_lsm.74
	movl	224(%rsp), %r11d	# %sfp, _16
	addl	%r14d, %edi	# _18, _103
	xorl	%r8d, %ecx	# working_state_I_lsm.74, _89
	movl	%r8d, 184(%rsp)	# working_state_I_lsm.74, %sfp
	xorl	%edi, %r12d	# _103, _104
	leal	(%r11,%rax), %r8d	#, _94
	rorx	$16, %r12d, %r12d	#, _104, _105
	rorx	$25, %ecx, %ecx	#, _89, working_state_I_lsm.68
	xorl	%r8d, %edx	# _94, _95
	rorx	$20, %edx, %edx	#, _95, _96
	addl	%edx, %r9d	# _96, working_state_I_lsm.67
	xorl	%r9d, %eax	# working_state_I_lsm.67, _98
	rorx	$24, %eax, %eax	#, _98, working_state_I_lsm.65
	addl	%eax, %r8d	# working_state_I_lsm.65, working_state_I_lsm.62
	xorl	%r8d, %edx	# working_state_I_lsm.62, _101
	rorx	$25, %edx, %r11d	#, _101, working_state_I_lsm.72
	movl	192(%rsp), %edx	# %sfp, _32
	movl	%r11d, 180(%rsp)	# working_state_I_lsm.72, %sfp
	addl	%r12d, %edx	# _105, _106
	xorl	%edx, %r14d	# _106, _18
	rorx	$20, %r14d, %r11d	#, _18, _108
	addl	%r11d, %edi	# _108, working_state_I_lsm.71
	xorl	%edi, %r12d	# working_state_I_lsm.71, _110
	rorx	$24, %r12d, %r12d	#, _110, working_state_I_lsm.69
	addl	%r12d, %edx	# working_state_I_lsm.69, working_state_I_lsm.66
	xorl	%edx, %r11d	# working_state_I_lsm.66, _113
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:79:         CHACHA20_ROUNDS(working_state);
	subl	$1, 168(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:79:         CHACHA20_ROUNDS(working_state);
	rorx	$25, %r11d, %r11d	#, _113, working_state_I_lsm.60
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:79:         CHACHA20_ROUNDS(working_state);
	jne	.L3	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movq	144(%rsp), %r14	# %sfp, offset
	movl	%eax, 224(%rsp)	# working_state_I_lsm.65, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	addl	$1634760805, %r13d	#, working_state_I_lsm.59
	addl	$857760878, %r10d	#, _554
	addl	$2036477234, %r9d	#, _568
	addl	120(%rsp), %ecx	# %sfp, _624
	addl	124(%rsp), %ebx	# %sfp, _610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	xorl	(%rax,%r14), %r13d	# MEM[(const uint32_t *)plaintext_427(D) + offset_394 * 1], _540
	xorl	8(%rax,%r14), %r9d	# *_573, _575
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	addl	$1797285236, %edi	#, _582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%r13d, 320(%rsp)	# _540, working_state[0]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movq	%r14, %r13	# offset, _541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	xorl	12(%rax,%r14), %edi	# *_587, _589
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	shrq	$2, %r13	#, _541
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%edi, 332(%rsp)	# _589, working_state[3]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	160(%rsp), %edi	# %sfp, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	xorl	4(%rax,%r13,4), %r10d	# *_559, _561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	vmovd	%xmm0, %eax	# _1624, _1624
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%r9d, 328(%rsp)	# _575, working_state[2]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	addl	%eax, %r11d	# _1624, _596
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	addl	%edi, %esi	# _127, _708
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%r10d, 324(%rsp)	# _561, working_state[1]
	xorl	24(%rax,%r14), %ecx	# *_629, _631
	xorl	16(%rax,%r14), %r11d	# *_601, _603
	xorl	20(%rax,%r14), %ebx	# *_615, _617
	movl	%ecx, 344(%rsp)	# _631, working_state[6]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	180(%rsp), %ecx	# %sfp, working_state_I_lsm.72
	addl	116(%rsp), %ecx	# %sfp, working_state_I_lsm.72
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%r11d, 336(%rsp)	# _603, working_state[4]
	xorl	28(%rax,%r14), %ecx	# *_643, _645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	vmovd	%xmm5, %eax	# _1629, _1629
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%ebx, 340(%rsp)	# _617, working_state[5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	addl	%eax, %r8d	# _1629, _652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
	movl	%ecx, 348(%rsp)	# _645, working_state[7]
	xorl	32(%rax,%r14), %r8d	# *_657, _659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	vmovd	%xmm4, %eax	# _1630, _1630
	addl	%eax, %edx	# _1630, _666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
	movl	%r8d, 352(%rsp)	# _659, working_state[8]
	xorl	36(%rax,%r14), %edx	# *_671, _673
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	vmovd	%xmm3, %eax	# _1631, _1631
	addl	%eax, %r15d	# _1631, _680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%edx, 356(%rsp)	# _673, working_state[9]
	vmovq	%xmm6, %rax	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	184(%rsp), %edx	# %sfp, working_state_I_lsm.74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	xorl	40(%rax,%r14), %r15d	# *_685, _687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	vmovd	%xmm2, %eax	# _1632, _1632
	addl	%eax, %edx	# _1632, working_state_I_lsm.74
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
	movl	%r15d, 360(%rsp)	# _687, working_state[10]
	xorl	44(%rax,%r14), %edx	# *_699, _701
	movl	%edx, 364(%rsp)	# _701, working_state[11]
	xorl	48(%rax,%r14), %esi	# *_713, _715
	movl	%esi, 368(%rsp)	# _715, working_state[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	224(%rsp), %esi	# %sfp, working_state_I_lsm.65
	addl	156(%rsp), %esi	# %sfp, working_state_I_lsm.65
	addl	152(%rsp), %r12d	# %sfp, _736
	movl	%esi, %eax	# working_state_I_lsm.65, _722
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rsi	# plaintext, plaintext
	xorl	52(%rsi,%r14), %eax	# *_727, _729
	xorl	56(%rsi,%r14), %r12d	# *_741, _743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	188(%rsp), %esi	# %sfp, working_state_I_lsm.73
	addl	164(%rsp), %esi	# %sfp, working_state_I_lsm.73
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%eax, 372(%rsp)	# _729, working_state[13]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:82:             working_state[i] += cipher[i];
	movl	%esi, %eax	# working_state_I_lsm.73, _750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	vmovq	%xmm6, %rsi	# plaintext, plaintext
	movl	%r12d, 376(%rsp)	# _743, working_state[14]
	xorl	60(%rsi,%r14), %eax	# *_755, _757
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:88:         cipher[12]++;
	addl	$1, %edi	#, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:83:             working_state[i] ^= plaintext_32[(offset >> 2) + i];
	movl	%eax, 380(%rsp)	# _757, working_state[15]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:86:         memcpy(out + offset, working_state, 64);
	movq	136(%rsp), %rax	# %sfp, out
	vmovdqa64	320(%rsp), %zmm1	# MEM <vector(64) unsigned char> [(char * {ref-all})&working_state], MEM <vector(64) unsigned char> [(char * {ref-all})&working_state]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:88:         cipher[12]++;
	movl	%edi, 160(%rsp)	# _127, %sfp
	movl	%edi, 304(%rsp)	# _127, cipher[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:86:         memcpy(out + offset, working_state, 64);
	vmovdqu8	%zmm1, (%rax,%r14)	# MEM <vector(64) unsigned char> [(char * {ref-all})&working_state], MEM <vector(64) unsigned char> [(char * {ref-all})out_430(D) + offset_394 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:76:     for (; offset < cycles; offset += 64) {
	addq	$64, %r14	#, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:76:     for (; offset < cycles; offset += 64) {
	cmpq	128(%rsp), %r14	# %sfp, offset
	jb	.L4	#,
	movq	%r14, 168(%rsp)	# offset, %sfp
.L2:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:93:         memcpy(working_state, cipher, 64);
	vmovdqa64	256(%rsp), %zmm2	# MEM <vector(64) unsigned char> [(char * {ref-all})&cipher], pretmp_1961
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:92:     if (remainder) {
	movl	64(%rsp), %r12d	# %sfp,
	vmovdqa	%ymm2, %ymm1	# pretmp_1961, tmp996
	testl	%r12d, %r12d	#
	jne	.L5	#,
	vextracti32x8	$0x1, %zmm2, %ymm0	# pretmp_1961, tmp1007
.L11:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:111:     const uint64_t ptxt_padded_len = (ptxt_size + 15) & ~15ULL;
	movq	48(%rsp), %r15	# %sfp, ptxt_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:110:     const uint64_t aad_padded_len  = (aad_len + 15) & ~15ULL; //round up to next multiple of 16
	movq	56(%rsp), %rax	# %sfp, aad_len
	vmovdqa	%ymm0, 192(%rsp)	# tmp1007, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:114:     uint8_t *mac_data = calloc(1, mac_data_len);
	movl	$1, %edi	#,
	vmovdqa	%ymm1, 224(%rsp)	# tmp996, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:110:     const uint64_t aad_padded_len  = (aad_len + 15) & ~15ULL; //round up to next multiple of 16
	leaq	15(%rax), %r14	#, _251
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:111:     const uint64_t ptxt_padded_len = (ptxt_size + 15) & ~15ULL;
	leaq	15(%r15), %rbx	#, _252
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:110:     const uint64_t aad_padded_len  = (aad_len + 15) & ~15ULL; //round up to next multiple of 16
	andq	$-16, %r14	#, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:111:     const uint64_t ptxt_padded_len = (ptxt_size + 15) & ~15ULL;
	andq	$-16, %rbx	#, ptxt_padded_len_454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:112:     uint64_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	addq	%r14, %rbx	# aad_padded_len, _253
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:112:     uint64_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	leaq	16(%rbx), %r13	#, mac_data_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:114:     uint8_t *mac_data = calloc(1, mac_data_len);
	vzeroupper
	movq	%r13, %rsi	# mac_data_len,
	call	calloc@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:115:     memcpy(mac_data, aad, aad_len); //aad
	movq	56(%rsp), %rdx	# %sfp,
	movq	40(%rsp), %rsi	# %sfp,
	movq	%rax, %rdi	# mac_data,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:114:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %r12	#, mac_data
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:115:     memcpy(mac_data, aad, aad_len); //aad
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:116:     memcpy(mac_data + aad_padded_len, out, ptxt_size); //ciphertext
	movq	136(%rsp), %rsi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:116:     memcpy(mac_data + aad_padded_len, out, ptxt_size); //ciphertext
	leaq	(%r12,%r14), %rdi	#, _254
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:116:     memcpy(mac_data + aad_padded_len, out, ptxt_size); //ciphertext
	movq	%r15, %rdx	# ptxt_size,
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:117:     memcpy(mac_data + aad_padded_len + ptxt_padded_len, &aad_len, 8); //aad_len
	movq	56(%rsp), %rax	# %sfp, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:118:     memcpy(mac_data + aad_padded_len + ptxt_padded_len + 8, &ptxt_size, 8); //ptxt_len
	movq	%r15, 8(%r12,%rbx)	# ptxt_size, MEM <unsigned long> [(char * {ref-all})_257]
	vmovdqa	224(%rsp), %ymm1	# %sfp, tmp996
	vmovdqa	192(%rsp), %ymm0	# %sfp, tmp1007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:117:     memcpy(mac_data + aad_padded_len + ptxt_padded_len, &aad_len, 8); //aad_len
	movq	%rax, (%r12,%rbx)	# aad_len, MEM <unsigned long> [(char * {ref-all})_255]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:118:     memcpy(mac_data + aad_padded_len + ptxt_padded_len + 8, &ptxt_size, 8); //ptxt_len
	movl	$10, %eax	#, ivtmp_1942
	vextracti32x4	$1, %ymm1, %xmm3	#, tmp996, working_state_I_lsm.28
	vmovdqa	%xmm0, %xmm9	# tmp1007, tmp778
	vmovdqa	%xmm1, %xmm11	# tmp774, working_state_I_lsm.27
	vmovdqa	%xmm0, %xmm5	# tmp778, working_state_I_lsm.30
	valignd	$5, %ymm1, %ymm1, %ymm8	#, tmp996, working_state_I_lsm.32
	vpshufd	$85, %xmm1, %xmm10	#, tmp774, working_state_I_lsm.31
	vpshufd	$85, %xmm0, %xmm4	#, tmp778, working_state_I_lsm.34
	vpshufd	$170, %xmm1, %xmm14	#, tmp774, working_state_I_lsm.35
	valignd	$5, %ymm0, %ymm0, %ymm6	#, tmp1007, working_state_I_lsm.33
	vpshufd	$170, %xmm0, %xmm12	#, tmp778, working_state_I_lsm.38
	vpshufd	$255, %xmm1, %xmm15	#, tmp774, working_state_I_lsm.39
	vpshufd	$255, %xmm9, %xmm9	#, tmp778, working_state_I_lsm.42
	valignd	$6, %ymm1, %ymm1, %ymm13	#, tmp996, working_state_I_lsm.36
	valignd	$6, %ymm0, %ymm0, %ymm2	#, tmp1007, working_state_I_lsm.37
	valignd	$7, %ymm1, %ymm1, %ymm1	#, tmp996, working_state_I_lsm.40
	valignd	$7, %ymm0, %ymm0, %ymm0	#, tmp1007, working_state_I_lsm.41
	vinsertps	$0xe, %xmm3, %xmm3, %xmm3	# working_state_I_lsm.28, tmp1036
	vinsertps	$0xe, %xmm8, %xmm8, %xmm8	# working_state_I_lsm.32, tmp1031
	vinsertps	$0xe, %xmm6, %xmm6, %xmm6	# working_state_I_lsm.33, tmp1033
	vinsertps	$0xe, %xmm13, %xmm13, %xmm13	# working_state_I_lsm.36, tmp1032
	vinsertps	$0xe, %xmm2, %xmm2, %xmm2	# working_state_I_lsm.37, tmp1035
	vinsertps	$0xe, %xmm1, %xmm1, %xmm7	# working_state_I_lsm.40, tmp1034
	vpxor	%xmm1, %xmm1, %xmm1	# tmp1037
	vinsertps	$0xe, %xmm0, %xmm0, %xmm0	# working_state_I_lsm.41, tmp1030
	.p2align 4
	.p2align 3
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:124:     CHACHA20_ROUNDS(working_state);
	vpaddd	%xmm11, %xmm3, %xmm11	# working_state_I_lsm.27, tmp1036, _260
	vpaddd	%xmm10, %xmm8, %xmm10	# working_state_I_lsm.31, tmp1031, _276
	vpaddd	%xmm14, %xmm13, %xmm14	# working_state_I_lsm.35, tmp1032, _292
	vpaddd	%xmm15, %xmm7, %xmm15	# working_state_I_lsm.39, tmp1034, _308
	vpxord	%xmm1, %xmm11, %xmm1	# working_state_I_lsm.29, _260, _262
	vpxord	%xmm6, %xmm10, %xmm6	# tmp1033, _276, _278
	vpxord	%xmm2, %xmm14, %xmm2	# tmp1035, _292, _294
	vpxord	%xmm0, %xmm15, %xmm0	# tmp1030, _308, _310
	vpshuflw	$225, %xmm1, %xmm1	#, _262, tmp1038
	vpshuflw	$225, %xmm6, %xmm6	#, _278, tmp1039
	vpshuflw	$225, %xmm2, %xmm2	#, _294, tmp1040
	vpshuflw	$225, %xmm0, %xmm0	#, _310, tmp1041
	vpaddd	%xmm5, %xmm1, %xmm5	# working_state_I_lsm.30, _263, _265
	vpaddd	%xmm4, %xmm6, %xmm4	# working_state_I_lsm.34, _279, _281
	vpaddd	%xmm12, %xmm2, %xmm12	# working_state_I_lsm.38, _295, _297
	vpaddd	%xmm9, %xmm0, %xmm9	# working_state_I_lsm.42, _311, _313
	vpxord	%xmm3, %xmm5, %xmm3	# tmp1036, _265, _266
	vprold	$12, %xmm3, %xmm3	#, _266, _267
	vpxord	%xmm8, %xmm4, %xmm8	# tmp1031, _281, _282
	vpxord	%xmm13, %xmm12, %xmm13	# tmp1032, _297, _298
	vpxord	%xmm7, %xmm9, %xmm7	# tmp1034, _313, _314
	vprold	$12, %xmm8, %xmm8	#, _282, _283
	vprold	$12, %xmm13, %xmm13	#, _298, _299
	vprold	$12, %xmm7, %xmm7	#, _314, _315
	vpaddd	%xmm3, %xmm11, %xmm11	# _267, _260, _268
	vpaddd	%xmm8, %xmm10, %xmm10	# _283, _276, _284
	vpxord	%xmm11, %xmm1, %xmm1	# _268, _263, _269
	vprold	$8, %xmm1, %xmm1	#, _269, _270
	vpaddd	%xmm13, %xmm14, %xmm14	# _299, _292, _300
	vpxord	%xmm10, %xmm6, %xmm6	# _284, _279, _285
	vprold	$8, %xmm6, %xmm6	#, _285, _286
	vpaddd	%xmm7, %xmm15, %xmm15	# _315, _308, _316
	vpxord	%xmm14, %xmm2, %xmm2	# _300, _295, _301
	vprold	$8, %xmm2, %xmm2	#, _301, _302
	vpxord	%xmm15, %xmm0, %xmm0	# _316, _311, _317
	vprold	$8, %xmm0, %xmm0	#, _317, _318
	vpaddd	%xmm1, %xmm5, %xmm5	# _270, _265, _271
	vpaddd	%xmm6, %xmm4, %xmm4	# _286, _281, _287
	vpxord	%xmm5, %xmm3, %xmm3	# _271, _267, _272
	vprold	$7, %xmm3, %xmm3	#, _272, _273
	vpaddd	%xmm2, %xmm12, %xmm12	# _302, _297, _303
	vpxord	%xmm4, %xmm8, %xmm8	# _287, _283, _288
	vprold	$7, %xmm8, %xmm8	#, _288, _289
	vpaddd	%xmm0, %xmm9, %xmm9	# _318, _313, _319
	vpxord	%xmm12, %xmm13, %xmm13	# _303, _299, _304
	vprold	$7, %xmm13, %xmm13	#, _304, _305
	vpxord	%xmm9, %xmm7, %xmm7	# _319, _315, _320
	vprold	$7, %xmm7, %xmm7	#, _320, _321
	vpaddd	%xmm15, %xmm3, %xmm15	# _316, _273, _358
	vpaddd	%xmm8, %xmm11, %xmm11	# _289, _268, _322
	vpxord	%xmm15, %xmm2, %xmm2	# _358, _302, _359
	vpaddd	%xmm13, %xmm10, %xmm10	# _305, _284, _334
	vpxord	%xmm11, %xmm0, %xmm0	# _322, _318, _323
	vpshuflw	$225, %xmm2, %xmm2	#, _359, tmp1045
	vpaddd	%xmm7, %xmm14, %xmm14	# _321, _300, _346
	vpxord	%xmm10, %xmm1, %xmm1	# _334, _270, _335
	vpshuflw	$225, %xmm0, %xmm0	#, _323, tmp1042
	vpxord	%xmm14, %xmm6, %xmm6	# _346, _286, _347
	vpshuflw	$225, %xmm1, %xmm1	#, _335, tmp1043
	vpaddd	%xmm0, %xmm12, %xmm12	# _324, _303, _325
	vpshuflw	$225, %xmm6, %xmm6	#, _347, tmp1044
	vpaddd	%xmm1, %xmm9, %xmm9	# _336, _319, _337
	vpaddd	%xmm2, %xmm4, %xmm4	# _360, _287, _361
	vpaddd	%xmm6, %xmm5, %xmm5	# _348, _271, _349
	vpxord	%xmm12, %xmm8, %xmm8	# _325, _289, _326
	vpxord	%xmm9, %xmm13, %xmm13	# _337, _305, _338
	vprold	$12, %xmm8, %xmm8	#, _326, _327
	vpxord	%xmm5, %xmm7, %xmm7	# _349, _321, _350
	vpxord	%xmm4, %xmm3, %xmm3	# _361, _273, _362
	vprold	$12, %xmm13, %xmm13	#, _338, _339
	vprold	$12, %xmm7, %xmm7	#, _350, _351
	vprold	$12, %xmm3, %xmm3	#, _362, _363
	vpaddd	%xmm8, %xmm11, %xmm11	# _327, _322, working_state_I_lsm.27
	vpaddd	%xmm13, %xmm10, %xmm10	# _339, _334, working_state_I_lsm.31
	vpxord	%xmm11, %xmm0, %xmm0	# working_state_I_lsm.27, _324, _329
	vprold	$8, %xmm0, %xmm0	#, _329, tmp1030
	vpaddd	%xmm7, %xmm14, %xmm14	# _351, _346, working_state_I_lsm.35
	vpxord	%xmm10, %xmm1, %xmm1	# working_state_I_lsm.31, _336, _341
	vprold	$8, %xmm1, %xmm1	#, _341, working_state_I_lsm.29
	vpaddd	%xmm3, %xmm15, %xmm15	# _363, _358, working_state_I_lsm.39
	vpxord	%xmm14, %xmm6, %xmm6	# working_state_I_lsm.35, _348, _353
	vprold	$8, %xmm6, %xmm6	#, _353, tmp1033
	vpxord	%xmm15, %xmm2, %xmm2	# working_state_I_lsm.39, _360, _365
	vprold	$8, %xmm2, %xmm2	#, _365, tmp1035
	vpaddd	%xmm0, %xmm12, %xmm12	# tmp1030, _325, working_state_I_lsm.38
	vpaddd	%xmm1, %xmm9, %xmm9	# working_state_I_lsm.29, _337, working_state_I_lsm.42
	vpxord	%xmm12, %xmm8, %xmm8	# working_state_I_lsm.38, _327, _332
	vprold	$7, %xmm8, %xmm8	#, _332, tmp1031
	vpaddd	%xmm6, %xmm5, %xmm5	# tmp1033, _349, working_state_I_lsm.30
	vpxord	%xmm9, %xmm13, %xmm13	# working_state_I_lsm.42, _339, _344
	vprold	$7, %xmm13, %xmm13	#, _344, tmp1032
	vpaddd	%xmm2, %xmm4, %xmm4	# tmp1035, _361, working_state_I_lsm.34
	vpxord	%xmm5, %xmm7, %xmm7	# working_state_I_lsm.30, _351, _356
	vprold	$7, %xmm7, %xmm7	#, _356, tmp1034
	vpxord	%xmm4, %xmm3, %xmm3	# working_state_I_lsm.34, _363, _368
	vprold	$7, %xmm3, %xmm3	#, _368, tmp1036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:124:     CHACHA20_ROUNDS(working_state);
	subl	$1, %eax	#, ivtmp_1942
	jne	.L6	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:127:         working_state[i] += cipher[i];
	vmovdqa	256(%rsp), %ymm0	# MEM <vector(8) unsigned int> [(unsigned int *)&cipher], MEM <vector(8) unsigned int> [(unsigned int *)&cipher]
	vmovd	%xmm11, 320(%rsp)	# working_state_I_lsm.27, working_state[0]
	vmovd	%xmm8, 340(%rsp)	# tmp1031, working_state[5]
	vmovd	%xmm10, 324(%rsp)	# working_state_I_lsm.31, working_state[1]
	vmovd	%xmm13, 344(%rsp)	# tmp1032, working_state[6]
	vmovd	%xmm14, 328(%rsp)	# working_state_I_lsm.35, working_state[2]
	vmovd	%xmm7, 348(%rsp)	# tmp1034, working_state[7]
	vmovd	%xmm15, 332(%rsp)	# working_state_I_lsm.39, working_state[3]
	vmovd	%xmm3, 336(%rsp)	# tmp1036, working_state[4]
	vpaddd	320(%rsp), %ymm0, %ymm0	# MEM <vector(8) unsigned int> [(unsigned int *)&working_state], MEM <vector(8) unsigned int> [(unsigned int *)&cipher], vect__372.82
	vextracti32x4	$1, %ymm0, %xmm6	#, vect__372.82, _1958
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:145:     for (uint64_t i = 0; i < mac_data_len; i += 16) {
	testq	%r13, %r13	# mac_data_len
	je	.L18	#,
	vpextrq	$1, %xmm0, %rdx	# _1680, _1680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:138:     const unsigned __int128 pr0 = r & mask65;
	xorl	%edi, %edi	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:139:     const unsigned __int128 pr1 = r >> 65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:141:     unsigned __int128 acc0 = 0;
	xorl	%ecx, %ecx	# acc0
	vmovq	%xmm0, %rax	# _1680, _1680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:138:     const unsigned __int128 pr0 = r & mask65;
	andq	%rdx, %rdi	# _1680, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:141:     unsigned __int128 acc0 = 0;
	xorl	%ebx, %ebx	# acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:138:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %rsi	#, tmp951
	andq	%rax, %rsi	# _1680, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:139:     const unsigned __int128 pr1 = r >> 65;
	movq	%rdx, %rax	# _468, _468
	xorl	%edx, %edx	# _468
	movabsq	$576460743847706622, %r14	#, tmp953
	shrq	%rax	# _468
	andq	%rdx, %r15	# _468, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	vmovq	%r13, %xmm7	# mac_data_len, mac_data_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:142:     unsigned __int128 acc1 = 0;
	xorl	%edx, %edx	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	vmovdqa	.LC1(%rip), %xmm4	#, tmp957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:139:     const unsigned __int128 pr1 = r >> 65;
	andq	%rax, %r14	# _468, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	xorl	%r13d, %r13d	# i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:142:     unsigned __int128 acc1 = 0;
	xorl	%eax, %eax	# acc1
	.p2align 4
	.p2align 3
.L19:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:146:         memcpy(&n, mac_data + i, 16);
	movq	8(%r12,%r13), %r9	# MEM <uint128_t> [(char * {ref-all})mac_data_457 + i_581 * 1], _478
	movq	(%r12,%r13), %r8	# MEM <uint128_t> [(char * {ref-all})mac_data_457 + i_581 * 1], _478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:148:         acc0 += n & mask65;
	movq	%r9, %r11	# _478, _374
	andl	$1, %r11d	#, _374
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:148:         acc0 += n & mask65;
	addq	%r8, %rcx	# _374, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:149:         acc1 += (n >> 65) + pow63;
	movq	%r9, %r8	# _375, _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:148:         acc0 += n & mask65;
	adcq	%r11, %rbx	# _374, acc0
	vmovq	%rcx, %xmm5	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:149:         acc1 += (n >> 65) + pow63;
	shrq	%r8	# _375
	xorl	%r9d, %r9d	# _375
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	vmovq	%xmm4, %rcx	# tmp957, tmp957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:148:         acc0 += n & mask65;
	vpinsrq	$1, %rbx, %xmm5, %xmm5	#, acc0, acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	vpextrq	$1, %xmm4, %rbx	# tmp957,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:151:         acc0 &= mask65;
	vmovq	%xmm5, 192(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	addq	%rcx, %r8	# tmp957, _1948
	adcq	%rbx, %r9	#, _1948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	vpextrq	$1, %xmm5, %rbx	# acc0, _377
	movq	%rbx, %rcx	# _377, _377
	xorl	%ebx, %ebx	# _377
	shrq	%rcx	# _377
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	addq	%rcx, %r8	# _377, _1949
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:151:         acc0 &= mask65;
	vmovq	%xmm5, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	adcq	%rbx, %r9	# _377, _1949
	addq	%r8, %rax	# _1949, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:151:         acc0 &= mask65;
	vpextrq	$1, %xmm5, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	192(%rsp), %r8	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	adcq	%r9, %rdx	# _1949, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:151:         acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, 224(%rsp)	# acc1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:151:         acc0 &= mask65;
	movq	%rbx, 200(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, %r10	# acc1, tmp961
	movq	%r15, %rbx	# pr1, tmp960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:150:         acc1 += acc0 >> 65;
	movq	%rdx, %r9	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rax, %rbx	# acc1, tmp960
	movq	%r14, %rdx	# pr1, tmp1282
	movq	%r9, 232(%rsp)	# acc1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	200(%rsp), %r9	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r14, %r10	# pr1, tmp961
	addq	%r10, %rbx	# tmp961, tmp962
	mulx	224(%rsp), %r10, %r11	# %sfp, _832, _832
	addq	%r11, %rbx	# _832, tmp964
	movq	%r10, %rax	# _832, tmp966
	movq	%rbx, %rdx	# _832,
	salq	$2, %rax	#, tmp966
	shldq	$2, %r10, %rdx	#, tmp966,
	addq	%r10, %rax	# _832, tmp966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r9, %r10	# acc0, tmp969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%rbx, %rdx	# _832,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rdi, %rcx	# pr0, tmp968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%rax, %xmm0	# tmp966, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rsi, %r10	# pr0, tmp969
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vpinsrq	$1, %rdx, %xmm0, %xmm0	#,, _380, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r8, %rdx	# acc0, tmp1286
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm0, %rax	# _380, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	leaq	(%rcx,%r10), %r11	#, tmp970
	mulx	%rsi, %rcx, %rbx	# pr0, _378, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r15, %r10	# pr1, tmp973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vpextrq	$1, %xmm0, %rdx	# _380, _380
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rbx, %r11	# _378, tmp972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rax, %rcx	# _380, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	224(%rsp), %rax	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %rbx	# tmp972, _378
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:153:         unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%rdx, %rbx	# _380, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%r8, %r10	# acc0, tmp973
	movq	%r8, %rdx	# acc0, tmp1289
	imulq	%r14, %r9	# pr1, tmp974
	addq	%r9, %r10	# tmp974, tmp975
	mulx	%r14, %r8, %r9	# pr1, _381, _381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	232(%rsp), %rdx	# %sfp, tmp979
	imulq	%rsi, %rdx	# pr0, tmp979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r10	# _381, tmp977
	movq	%r10, %r9	# tmp977, _381
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r10	# pr0, tmp978
	imulq	%rax, %r10	# acc1, tmp978
	addq	%rdx, %r10	# tmp979, tmp980
	movq	224(%rsp), %rdx	# %sfp, tmp1374
	mulx	%rsi, %rax, %rdx	# pr0, _382, _382
	addq	%rdx, %r10	# _382, tmp982
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r8, %rax	# _381, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:156:         p1 += p0 >> 65;
	movq	%rbx, %r8	# _383, _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rdx	# tmp982, _382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:154:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r9, %rdx	# _381, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:156:         p1 += p0 >> 65;
	shrq	%r8	# _383
	xorl	%r9d, %r9d	# _383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:156:         p1 += p0 >> 65;
	addq	%rax, %r8	# p1, p1
	adcq	%rdx, %r9	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp1293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:157:         p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	movq	%r9, %rax	# p1, _384
	shrq	%rax	# _384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	mulq	%rdx	# tmp1293
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:159:         p0 += (p1 >> 65) * 5;
	addq	%rax, %rcx	# _385, p0
	adcq	%rdx, %rbx	# _385, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:160:         p1 &= mask65;
	andl	$1, %r9d	#, p1_488
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:162:         acc1 = p1 + (p0 >> 65);
	xorl	%edx, %edx	# _386
	movq	%rbx, %rax	# _386, _386
	shrq	%rax	# _386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:162:         acc1 = p1 + (p0 >> 65);
	addq	%r8, %rax	# p1_488, acc1
	adcq	%r9, %rdx	# p1_488, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:145:     for (uint64_t i = 0; i < mac_data_len; i += 16) {
	addq	$16, %r13	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:145:     for (uint64_t i = 0; i < mac_data_len; i += 16) {
	vmovq	%xmm7, %r9	# mac_data_len, mac_data_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:163:         acc0 = p0 & mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:145:     for (uint64_t i = 0; i < mac_data_len; i += 16) {
	cmpq	%r9, %r13	# mac_data_len, i
	jb	.L19	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:166:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	movq	%rax, %rdi	# _387, _387
	xorl	%esi, %esi	# _387
	addq	%rax, %rdi	# _387, _387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrdq	$63, %rdx, %rax	#, _389, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:166:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rcx, %rsi	# acc0, _388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrq	$63, %rdx	#, _389
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	xorq	$3, %rax	#, tmp1046
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:166:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rbx, %rdi	# acc0, _388
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	orq	%rdx, %rax	# _389, tmp1046
	jne	.L42	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:167:     unsigned __int128 t = h_lo + 5;
	movq	%rsi, %rax	# _388, t_471
	movq	%rdi, %rdx	# _388, t_471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	movq	%rdi, %rbx	# _388, tmp1047
	movq	%rsi, %r9	# _388, tmp1301
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:167:     unsigned __int128 t = h_lo + 5;
	addq	$5, %rax	#, t_471
	adcq	$0, %rdx	#, t_471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:169:     if ((acc1 >> 63) == 3 && t < h_lo) {
	cmpq	%rax, %rsi	# t_471, _388
	sbbq	%rdx, %rbx	# t_471, tmp1047
	cmovnc	%rax, %r9	# t_471,, tmp1301
	cmovnc	%rdx, %rdi	# t_471,, tmp1304
	movq	%r9, 16(%rsp)	# tmp1301, %sfp
	movq	16(%rsp), %rcx	# %sfp, _476
	movq	%rdi, 24(%rsp)	# tmp1304, %sfp
	movq	24(%rsp), %rdi	# %sfp, _476
	movq	%rcx, 16(%rsp)	# _476, %sfp
	movq	16(%rsp), %rsi	# %sfp, _476
.L42:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:173:     h_lo += s;
	vmovq	%xmm6, %rax	# _1958, _1958
	vpextrq	$1, %xmm6, %rdx	# _1958, _1958
	addq	%rsi, %rax	# _476, _1958
	adcq	%rdi, %rdx	# _476, _1958
	vmovq	%rax, %xmm6	# _1958, _1958
	vpinsrq	$1, %rdx, %xmm6, %xmm6	#, _1958, _1958, _1958
.L18:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:175:     memcpy(out + ptxt_size, &h_lo, 16);
	movq	48(%rsp), %rdi	# %sfp, ptxt_size
	movq	136(%rsp), %rax	# %sfp, out
	vmovdqu	%xmm6, (%rax,%rdi)	# _1958, MEM <uint128_t> [(char * {ref-all})_391]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:177:     free(mac_data);
	movq	%r12, %rdi	# mac_data,
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:178: }
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:177:     free(mac_data);
	jmp	free@PLT	#
.L5:
	.cfi_restore_state
	vextracti32x4	$1, %ymm2, %xmm5	#, tmp996, working_state_I_lsm.44
	vextracti32x8	$0x1, %zmm2, %ymm0	# pretmp_1961, tmp1007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:92:     if (remainder) {
	movl	$10, 176(%rsp)	#, %sfp
	vmovd	%xmm2, %r14d	# tmp804, working_state_I_lsm.43
	vmovd	%xmm0, %edi	# tmp810, working_state_I_lsm.46
	vpextrd	$1, %xmm2, %r9d	#, tmp804, working_state_I_lsm.47
	vpextrd	$2, %xmm0, 224(%rsp)	#, tmp810, %sfp
	movl	224(%rsp), %r15d	# %sfp, working_state_I_lsm.54
	vpextrd	$1, %xmm0, %r10d	#, tmp810, working_state_I_lsm.50
	vpextrd	$2, %xmm2, %esi	#, tmp804, working_state_I_lsm.51
	vpextrd	$3, %xmm2, %r8d	#, tmp804, working_state_I_lsm.55
	vpextrd	$3, %xmm0, %r12d	#, tmp810, working_state_I_lsm.58
	vmovd	%xmm5, %r11d	# working_state_I_lsm.44, working_state_I_lsm.44
	vextracti32x4	$1, %ymm0, %xmm5	#, tmp1007, working_state_I_lsm.45
	vmovd	%xmm5, %ecx	# working_state_I_lsm.45, working_state_I_lsm.45
	valignd	$5, %ymm2, %ymm2, %ymm5	#, tmp996, working_state_I_lsm.48
	vmovd	%xmm5, %r13d	# working_state_I_lsm.48, working_state_I_lsm.48
	valignd	$5, %ymm0, %ymm0, %ymm5	#, tmp1007, working_state_I_lsm.49
	vmovd	%xmm5, %edx	# working_state_I_lsm.49, working_state_I_lsm.49
	valignd	$6, %ymm2, %ymm2, %ymm5	#, tmp996, working_state_I_lsm.52
	vmovd	%xmm5, %ebx	# working_state_I_lsm.52, working_state_I_lsm.52
	valignd	$6, %ymm0, %ymm0, %ymm5	#, tmp1007, working_state_I_lsm.53
	vmovd	%xmm5, %eax	# working_state_I_lsm.53, working_state_I_lsm.53
	valignd	$7, %ymm2, %ymm2, %ymm5	#, tmp996, working_state_I_lsm.56
	vmovd	%xmm5, 188(%rsp)	# working_state_I_lsm.56, %sfp
	valignd	$7, %ymm0, %ymm0, %ymm5	#, tmp1007, working_state_I_lsm.57
	vmovd	%xmm5, 184(%rsp)	# working_state_I_lsm.57, %sfp
	.p2align 4
	.p2align 3
.L7:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:95:         CHACHA20_ROUNDS(working_state);
	addl	%r11d, %r14d	# working_state_I_lsm.44, _130
	addl	%r13d, %r9d	# working_state_I_lsm.48, _146
	addl	%ebx, %esi	# working_state_I_lsm.52, _162
	xorl	%r14d, %ecx	# _130, _132
	xorl	%r9d, %edx	# _146, _148
	xorl	%esi, %eax	# _162, _164
	rorx	$16, %ecx, %ecx	#, _132, _133
	addl	%ecx, %edi	# _133, _135
	rorx	$16, %edx, %edx	#, _148, _149
	addl	%edx, %r10d	# _149, _151
	xorl	%edi, %r11d	# _135, _136
	xorl	%r10d, %r13d	# _151, _152
	rorx	$16, %eax, %eax	#, _164, _165
	rorx	$20, %r11d, %r11d	#, _136, _137
	addl	%r11d, %r14d	# _137, _138
	xorl	%r14d, %ecx	# _138, _139
	rorx	$24, %ecx, %ecx	#, _139, _140
	addl	%ecx, %edi	# _140, _141
	xorl	%edi, %r11d	# _141, _142
	movl	%edi, 224(%rsp)	# _141, %sfp
	rorx	$20, %r13d, %edi	#, _152, _153
	leal	(%rax,%r15), %r13d	#, _167
	xorl	%r13d, %ebx	# _167, _168
	movl	188(%rsp), %r15d	# %sfp, working_state_I_lsm.56
	rorx	$25, %r11d, %r11d	#, _142, _143
	addl	%edi, %r9d	# _153, _154
	movl	%r11d, 180(%rsp)	# _143, %sfp
	rorx	$20, %ebx, %r11d	#, _168, _169
	xorl	%r9d, %edx	# _154, _155
	movl	184(%rsp), %ebx	# %sfp, working_state_I_lsm.57
	addl	%r15d, %r8d	# working_state_I_lsm.56, _178
	rorx	$24, %edx, %edx	#, _155, _156
	addl	%edx, %r10d	# _156, _157
	addl	%r11d, %esi	# _169, _170
	xorl	%r8d, %ebx	# _178, working_state_I_lsm.57
	xorl	%r10d, %edi	# _157, _158
	movl	%r10d, 192(%rsp)	# _157, %sfp
	xorl	%esi, %eax	# _170, _171
	rorx	$16, %ebx, %ebx	#, _180, _181
	addl	%ebx, %r12d	# _181, _183
	rorx	$25, %edi, %edi	#, _158, _159
	rorx	$24, %eax, %eax	#, _171, _172
	xorl	%r12d, %r15d	# _183, working_state_I_lsm.56
	addl	%eax, %r13d	# _172, _173
	addl	%edi, %r14d	# _159, _192
	rorx	$20, %r15d, %r10d	#, working_state_I_lsm.56, _185
	addl	%r10d, %r8d	# _185, _186
	xorl	%r13d, %r11d	# _173, _174
	xorl	%r8d, %ebx	# _186, _187
	rorx	$25, %r11d, %r11d	#, _174, _175
	rorx	$24, %ebx, %ebx	#, _187, _188
	addl	%ebx, %r12d	# _188, _189
	xorl	%r12d, %r10d	# _189, _190
	xorl	%r14d, %ebx	# _192, _193
	addl	%r11d, %r9d	# _175, _204
	rorx	$16, %ebx, %ebx	#, _193, _194
	leal	0(%r13,%rbx), %r15d	#, _195
	rorx	$25, %r10d, %r10d	#, _190, _191
	addl	%r10d, %esi	# _191, _216
	xorl	%r15d, %edi	# _195, _196
	xorl	%esi, %edx	# _216, _217
	xorl	%r9d, %ecx	# _204, _205
	rorx	$20, %edi, %r13d	#, _196, _197
	rorx	$16, %edx, %edx	#, _217, _218
	addl	%r13d, %r14d	# _197, working_state_I_lsm.43
	rorx	$16, %ecx, %ecx	#, _205, _206
	movl	224(%rsp), %edi	# %sfp, _141
	addl	%ecx, %r12d	# _206, _207
	xorl	%r14d, %ebx	# working_state_I_lsm.43, _199
	xorl	%r12d, %r11d	# _207, _208
	rorx	$24, %ebx, %ebx	#, _199, working_state_I_lsm.57
	addl	%ebx, %r15d	# working_state_I_lsm.57, working_state_I_lsm.54
	movl	%ebx, 184(%rsp)	# working_state_I_lsm.57, %sfp
	addl	%edx, %edi	# _218, _219
	rorx	$20, %r11d, %ebx	#, _208, _209
	addl	%ebx, %r9d	# _209, working_state_I_lsm.47
	xorl	%r15d, %r13d	# working_state_I_lsm.54, _202
	xorl	%edi, %r10d	# _219, _220
	xorl	%r9d, %ecx	# working_state_I_lsm.47, _211
	rorx	$25, %r13d, %r13d	#, _202, working_state_I_lsm.48
	rorx	$20, %r10d, %r10d	#, _220, _221
	addl	%r10d, %esi	# _221, working_state_I_lsm.51
	rorx	$24, %ecx, %ecx	#, _211, working_state_I_lsm.45
	addl	%ecx, %r12d	# working_state_I_lsm.45, working_state_I_lsm.58
	xorl	%esi, %edx	# working_state_I_lsm.51, _223
	xorl	%r12d, %ebx	# working_state_I_lsm.58, _214
	rorx	$24, %edx, %edx	#, _223, working_state_I_lsm.49
	addl	%edx, %edi	# working_state_I_lsm.49, working_state_I_lsm.46
	rorx	$25, %ebx, %ebx	#, _214, working_state_I_lsm.52
	xorl	%edi, %r10d	# working_state_I_lsm.46, _226
	rorx	$25, %r10d, %r11d	#, _226, working_state_I_lsm.56
	movl	%r11d, 188(%rsp)	# working_state_I_lsm.56, %sfp
	movl	180(%rsp), %r11d	# %sfp, _143
	movl	192(%rsp), %r10d	# %sfp, _157
	addl	%r11d, %r8d	# _143, _228
	xorl	%r8d, %eax	# _228, _229
	rorx	$16, %eax, %eax	#, _229, _230
	addl	%eax, %r10d	# _230, _231
	xorl	%r10d, %r11d	# _231, _143
	rorx	$20, %r11d, %r11d	#, _232, _233
	addl	%r11d, %r8d	# _233, working_state_I_lsm.55
	xorl	%r8d, %eax	# working_state_I_lsm.55, _235
	rorx	$24, %eax, %eax	#, _235, working_state_I_lsm.53
	addl	%eax, %r10d	# working_state_I_lsm.53, working_state_I_lsm.50
	xorl	%r10d, %r11d	# working_state_I_lsm.50, _238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:95:         CHACHA20_ROUNDS(working_state);
	subl	$1, 176(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:95:         CHACHA20_ROUNDS(working_state);
	rorx	$25, %r11d, %r11d	#, _238, working_state_I_lsm.44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:95:         CHACHA20_ROUNDS(working_state);
	jne	.L7	#,
	movl	%edi, 352(%rsp)	# working_state_I_lsm.46, working_state[8]
	movl	188(%rsp), %edi	# %sfp, working_state_I_lsm.56
	movl	%r15d, 224(%rsp)	# working_state_I_lsm.54, %sfp
	movl	184(%rsp), %r15d	# %sfp, working_state_I_lsm.57
	movl	%edi, 348(%rsp)	# working_state_I_lsm.56, working_state[7]
	movq	168(%rsp), %rdi	# %sfp, offset
	movl	%eax, 376(%rsp)	# working_state_I_lsm.53, working_state[14]
	movq	136(%rsp), %rax	# %sfp, out
	movl	%r15d, 380(%rsp)	# working_state_I_lsm.57, working_state[15]
	movl	224(%rsp), %r15d	# %sfp, working_state_I_lsm.54
	movl	%ecx, 368(%rsp)	# working_state_I_lsm.45, working_state[12]
	leaq	(%rax,%rdi), %rcx	#, _1817
	vmovq	%xmm6, %rax	# plaintext, plaintext
	movl	%edx, 372(%rsp)	# working_state_I_lsm.49, working_state[13]
	leaq	1(%rax,%rdi), %rdx	#, _1814
	movq	%rcx, %rax	# _1817, _1812
	movl	%r14d, 320(%rsp)	# working_state_I_lsm.43, working_state[0]
	subq	%rdx, %rax	# _1814, _1812
	movl	%r15d, 360(%rsp)	# working_state_I_lsm.54, working_state[10]
	movl	%r13d, 340(%rsp)	# working_state_I_lsm.48, working_state[5]
	movl	%r9d, 324(%rsp)	# working_state_I_lsm.47, working_state[1]
	movl	%r12d, 364(%rsp)	# working_state_I_lsm.58, working_state[11]
	movl	%ebx, 344(%rsp)	# working_state_I_lsm.52, working_state[6]
	movl	%esi, 328(%rsp)	# working_state_I_lsm.51, working_state[2]
	movl	%r8d, 332(%rsp)	# working_state_I_lsm.55, working_state[3]
	movl	%r10d, 356(%rsp)	# working_state_I_lsm.50, working_state[9]
	movl	%r11d, 336(%rsp)	# working_state_I_lsm.44, working_state[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:98:             working_state[i] += cipher[i];
	vpaddd	320(%rsp), %zmm2, %zmm2	# MEM <vector(16) unsigned int> [(unsigned int *)&working_state], pretmp_1961, vect__242.130
	vmovdqa32	%zmm2, 320(%rsp)	# vect__242.130, MEM <vector(16) unsigned int> [(unsigned int *)&working_state]
	cmpq	$30, %rax	#, _1812
	jbe	.L8	#,
	movl	64(%rsp), %esi	# %sfp, remainder
	leal	-1(%rsi), %eax	#, _1782
	cmpl	$30, %eax	#, _1782
	jbe	.L22	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rax	# plaintext, plaintext
	vpxorq	(%rax,%rdi), %ymm2, %ymm2	# MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.90_1774], _779, vect__250.95_1767
	vmovdqu8	%ymm2, (%rcx)	# vect__250.95_1767, MEM <vector(32) unsigned char> [(uint8_t *)_1817]
	cmpl	$32, %esi	#, remainder
	je	.L11	#,
	movl	$32, %ecx	#, _1776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	movl	$32, %eax	#, tmp.114
	movl	%esi, %edx	# remainder, niters.98
.L9:
	subl	%ecx, %edx	# _1776, niters.98
	leal	-1(%rdx), %esi	#, _1741
	cmpl	$14, %esi	#, _1741
	jbe	.L12	#,
	movq	168(%rsp), %rsi	# %sfp, offset
	movl	%ecx, %edi	# _1776, _1731
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rbx	# plaintext, plaintext
	addq	%rdi, %rsi	# _1731, _1730
	vmovdqu8	(%rbx,%rsi), %xmm2	# MEM <const vector(16) unsigned char> [(const uint8_t *)vectp.103_1732], vect__1792.104_1727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vpxorq	320(%rsp,%rdi), %xmm2, %xmm2	# MEM <const vector(16) unsigned char> [(const uint8_t *)vectp_working_state.106_1726], vect__1792.104_1727, vect__1788.108_1721
	movq	136(%rsp), %rdi	# %sfp, out
	vmovdqu8	%xmm2, (%rdi,%rsi)	# vect__1788.108_1721, MEM <vector(16) unsigned char> [(uint8_t *)vectp.110_1720]
	testb	$15, %dl	#, niters.98
	je	.L11	#,
	movl	%edx, %edi	# niters.98, niters_vector_mult_vf.100
	andl	$-16, %edi	#, niters_vector_mult_vf.100
	movl	%edi, 176(%rsp)	# niters_vector_mult_vf.100, %sfp
	addl	%edi, %eax	# niters_vector_mult_vf.100, tmp.114
.L12:
	movl	176(%rsp), %edi	# %sfp, niters_vector_mult_vf.100
	subl	%edi, %edx	# niters_vector_mult_vf.100, niters.111
	leal	-1(%rdx), %esi	#, _1691
	cmpl	$6, %esi	#, _1691
	jbe	.L14	#,
	leal	(%rdi,%rcx), %esi	#, _1682
	movq	168(%rsp), %rdi	# %sfp, offset
	vmovq	320(%rsp,%rsi), %xmm3	# MEM <const vector(8) unsigned char> [(const uint8_t *)vectp_working_state.119_1677], MEM <const vector(8) unsigned char> [(const uint8_t *)vectp_working_state.119_1677]
	leaq	(%rdi,%rsi), %rcx	#, _1681
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rdi	# plaintext, plaintext
	vmovq	(%rdi,%rcx), %xmm2	# MEM <const vector(8) unsigned char> [(const uint8_t *)vectp.116_1684], vect__1752.117_1678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movq	136(%rsp), %rdi	# %sfp, out
	vpxor	%xmm3, %xmm2, %xmm2	# MEM <const vector(8) unsigned char> [(const uint8_t *)vectp_working_state.119_1677], vect__1752.117_1678, vect__1748.121_1671
	vmovq	%xmm2, (%rdi,%rcx)	# vect__1748.121_1671, MEM <vector(8) unsigned char> [(uint8_t *)vectp.123_1670]
	testb	$7, %dl	#, niters.111
	je	.L11	#,
	andl	$-8, %edx	#, niters_vector_mult_vf.113_1687
	addl	%edx, %eax	# niters_vector_mult_vf.113_1687, tmp.114
.L14:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movq	168(%rsp), %rdi	# %sfp, offset
	movslq	%eax, %rdx	# tmp.114, _117
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	movl	64(%rsp), %r9d	# %sfp, remainder
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rsi	# plaintext, plaintext
	movq	136(%rsp), %rbx	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	leaq	(%rdx,%rdi), %rcx	#, _510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	320(%rsp,%rdx), %edx	# *_1941, *_1941
	xorb	(%rsi,%rcx), %dl	# *_121, _241
	movb	%dl, (%rbx,%rcx)	# _241, *_240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	leal	1(%rax), %edx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%edx, %r9d	# i, remainder
	jle	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movslq	%edx, %rdx	# i, _116
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rcx	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	leaq	(%rdx,%rdi), %rsi	#, _370
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	(%rcx,%rsi), %ecx	# *_371, *_371
	xorb	320(%rsp,%rdx), %cl	# *_493, _243
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	leal	2(%rax), %edx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movb	%cl, (%rbx,%rsi)	# _243, *_118
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%r9d, %edx	# remainder, i
	jge	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movslq	%edx, %rdx	# i, _248
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rcx	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	leaq	(%rdi,%rdx), %rsi	#, _249
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	(%rcx,%rsi), %ecx	# *_250, *_250
	xorb	320(%rsp,%rdx), %cl	# *_1797, _1793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	leal	3(%rax), %edx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movb	%cl, (%rbx,%rsi)	# _1793, *_1794
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%edx, %r9d	# i, remainder
	jle	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movslq	%edx, %rdx	# i, _1788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rsi	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	leaq	(%rdi,%rdx), %rcx	#, _1786
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	320(%rsp,%rdx), %edx	# *_1755, *_1755
	xorb	(%rsi,%rcx), %dl	# *_1784, _1752
	movb	%dl, (%rbx,%rcx)	# _1752, *_1753
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	leal	4(%rax), %edx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%edx, %r9d	# i, remainder
	jle	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movslq	%edx, %rdx	# i, _1746
	leaq	(%rdi,%rdx), %rcx	#, _1744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	320(%rsp,%rdx), %edx	# *_1675, *_1675
	xorb	(%rsi,%rcx), %dl	# *_1695, _1667
	movb	%dl, (%rbx,%rcx)	# _1667, *_1668
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	leal	5(%rax), %edx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%edx, %r9d	# i, remainder
	jle	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movslq	%edx, %rdx	# i, _1450
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rcx	# plaintext, plaintext
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	addl	$6, %eax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	leaq	(%rdi,%rdx), %rsi	#, _1451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	(%rcx,%rsi), %ecx	# *_1452, *_1452
	xorb	320(%rsp,%rdx), %cl	# *_1454, _1457
	movb	%cl, (%rbx,%rsi)	# _1457, *_1456
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	cmpl	%eax, %r9d	# i, remainder
	jle	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	cltq
	leaq	(%rdi,%rax), %rdx	#, _1705
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm6, %rdi	# plaintext, plaintext
	movzbl	320(%rsp,%rax), %eax	# *_1702, *_1702
	xorb	(%rdi,%rdx), %al	# *_1704, _1699
	movb	%al, (%rbx,%rdx)	# _1699, *_1700
	jmp	.L11	#
.L8:
	movq	32(%rsp), %r8	# %sfp, _2
	vmovq	%xmm6, %rdi	# plaintext, plaintext
	leaq	320(%rsp), %rsi	#, ivtmp.156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:98:             working_state[i] += cipher[i];
	xorl	%eax, %eax	# ivtmp.153
	addq	168(%rsp), %rdi	# %sfp, _1849
.L16:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	(%rdi,%rax), %edx	# MEM[(const uint8_t *)_1849 + ivtmp.153_1854 * 1], MEM[(const uint8_t *)_1849 + ivtmp.153_1854 * 1]
	xorb	(%rsi), %dl	# MEM[(const uint8_t *)_1848], _1802
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	addq	$1, %rsi	#, ivtmp.156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:104:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movb	%dl, (%rcx,%rax)	# _1802, MEM[(uint8_t *)_1817 + ivtmp.153_1854 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	addq	$1, %rax	#, ivtmp.153
	cmpq	%rax, %r8	# ivtmp.153, _2
	jne	.L16	#,
	jmp	.L11	#
.L21:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:72:     uint64_t offset = 0;
	movq	$0, 168(%rsp)	#, %sfp
	jmp	.L2	#
.L22:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:98:             working_state[i] += cipher[i];
	xorl	%ecx, %ecx	# _1776
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/2_Basic_opt.c:103:         for (int i = 0; i < remainder; ++i) {
	xorl	%eax, %eax	# tmp.114
	movl	%esi, %edx	# remainder, niters.98
	jmp	.L9	#
	.cfi_endproc
.LFE22:
	.size	chacha20_poly1305_aead_basic_opt, .-chacha20_poly1305_aead_basic_opt
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1634760805
	.long	857760878
	.long	2036477234
	.long	1797285236
	.align 16
.LC1:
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
