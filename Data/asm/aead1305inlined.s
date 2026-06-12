	.file	"1_Inlined.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_inlined
	.type	chacha20_poly1305_aead_inlined, @function
chacha20_poly1305_aead_inlined:
.LFB22:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm1	# plaintext, plaintext
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	andq	$-64, %rsp	#,
	subq	$448, %rsp	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:52: void chacha20_poly1305_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out) {
	movq	16(%rbp), %rax	# out, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:58:     ctx_key[0] = 0x61707865;
	vmovdqa	.LC0(%rip), %xmm0	#, tmp517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:66:         ctx_key[4 + i] =
	vmovdqu8	(%rsi), %ymm8	# MEM <vector(32) unsigned char> [(char * {ref-all})key_741(D)], _349
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:78:         ctx_key[13 + i] =
	vmovq	(%rdx), %xmm9	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)nonce_737(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:52: void chacha20_poly1305_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out) {
	movq	%rcx, 24(%rsp)	# aad, %sfp
	movq	%rax, 40(%rsp)	# out, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:78:         ctx_key[13 + i] =
	movl	8(%rdx), %eax	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)nonce_737(D)]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:73:     ctx_key[12] = 0;
	movl	$0, 240(%rsp)	#, ctx_key[12]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:78:         ctx_key[13 + i] =
	movl	%eax, 252(%rsp)	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:58:     ctx_key[0] = 0x61707865;
	vmovdqa	%xmm0, 192(%rsp)	# tmp517, MEM <vector(4) unsigned int> [(unsigned int *)&ctx_key]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:66:         ctx_key[4 + i] =
	vmovdqu8	%ymm8, 208(%rsp)	# _349, MEM <vector(32) unsigned char> [(char * {ref-all})&ctx_key + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:78:         ctx_key[13 + i] =
	vmovq	%xmm9, 244(%rsp)	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)&ctx_key + 52B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:90:         working_state[i] = ctx_key[i];
	vmovdqa64	192(%rsp), %zmm0	# MEM <vector(64) unsigned char> [(char * {ref-all})&ctx_key], _352
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:52: void chacha20_poly1305_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out) {
	movq	%r8, 32(%rsp)	# aad_len, %sfp
	vextracti32x4	$1, %ymm0, %xmm7	#, tmp523, working_state_I_lsm.36
	vextracti32x8	$0x1, %zmm0, %ymm2	# _352, tmp527
	movq	%r9, 88(%rsp)	# ptxt_size, %sfp
	vmovd	%xmm0, %r13d	# tmp524, working_state_I_lsm.35
	valignd	$6, %ymm0, %ymm0, %ymm6	#, tmp523, working_state_I_lsm.44
	vmovdqa	%xmm2, %xmm4	# tmp527, tmp530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:78:         ctx_key[13 + i] =
	movl	%eax, 96(%rsp)	# MEM <char[1:12]> [(void *)nonce_737(D)], %sfp
	vmovd	%xmm2, %r8d	# tmp530, working_state_I_lsm.38
	vpextrd	$1, %xmm2, %r11d	#, tmp530, working_state_I_lsm.42
	vpextrd	$2, %xmm2, %r12d	#, tmp530, working_state_I_lsm.46
	vpextrd	$1, %xmm0, %r9d	#, tmp524, working_state_I_lsm.39
	vpextrd	$2, %xmm0, %esi	#, tmp524, working_state_I_lsm.43
	vpextrd	$3, %xmm0, %edi	#, tmp524, working_state_I_lsm.47
	vmovd	%xmm7, %ebx	# working_state_I_lsm.36, working_state_I_lsm.36
	vextracti32x4	$1, %ymm2, %xmm7	#, tmp527, working_state_I_lsm.37
	vmovd	%xmm6, 144(%rsp)	# working_state_I_lsm.44, %sfp
	vpextrd	$3, %xmm4, 176(%rsp)	#, tmp530, %sfp
	valignd	$7, %ymm0, %ymm0, %ymm6	#, tmp523, working_state_I_lsm.48
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:90:         working_state[i] = ctx_key[i];
	movl	$10, 112(%rsp)	#, %sfp
	vmovd	%xmm7, %ecx	# working_state_I_lsm.37, working_state_I_lsm.37
	valignd	$5, %ymm0, %ymm0, %ymm7	#, tmp523, working_state_I_lsm.40
	vmovd	%xmm6, %r15d	# working_state_I_lsm.48, working_state_I_lsm.48
	vmovd	%xmm7, %r10d	# working_state_I_lsm.40, working_state_I_lsm.40
	valignd	$5, %ymm2, %ymm2, %ymm7	#, tmp527, working_state_I_lsm.41
	vmovd	%xmm7, %edx	# working_state_I_lsm.41, working_state_I_lsm.41
	valignd	$6, %ymm2, %ymm2, %ymm7	#, tmp527, working_state_I_lsm.45
	valignd	$7, %ymm2, %ymm2, %ymm2	#, tmp527, working_state_I_lsm.49
	vmovd	%xmm7, %eax	# working_state_I_lsm.45, working_state_I_lsm.45
	vmovd	%xmm2, %r14d	# working_state_I_lsm.49, working_state_I_lsm.49
	.p2align 4
	.p2align 3
.L2:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:94:     CHACHA20_ROUNDS(working_state);
	addl	%r10d, %r9d	# working_state_I_lsm.40, _54
	addl	%ebx, %r13d	# working_state_I_lsm.36, _38
	addl	%r15d, %edi	# working_state_I_lsm.48, _86
	xorl	%r9d, %edx	# _54, _56
	xorl	%r13d, %ecx	# _38, _40
	xorl	%edi, %r14d	# _86, _88
	rorx	$16, %edx, %edx	#, _56, _57
	addl	%edx, %r11d	# _57, _59
	rorx	$16, %ecx, %ecx	#, _40, _41
	addl	%ecx, %r8d	# _41, _43
	xorl	%r11d, %r10d	# _59, _60
	xorl	%r8d, %ebx	# _43, _44
	rorx	$16, %r14d, %r14d	#, _88, _89
	rorx	$20, %r10d, %r10d	#, _60, _61
	addl	%r10d, %r9d	# _61, _62
	rorx	$20, %ebx, %ebx	#, _44, _45
	addl	%ebx, %r13d	# _45, _46
	xorl	%r9d, %edx	# _62, _63
	xorl	%r13d, %ecx	# _46, _47
	rorx	$24, %edx, %edx	#, _63, _64
	addl	%edx, %r11d	# _64, _65
	rorx	$24, %ecx, %ecx	#, _47, _48
	addl	%ecx, %r8d	# _48, _49
	xorl	%r11d, %r10d	# _65, _66
	movl	%r11d, 184(%rsp)	# _65, %sfp
	xorl	%r8d, %ebx	# _49, _50
	movl	144(%rsp), %r11d	# %sfp, working_state_I_lsm.44
	rorx	$25, %ebx, %ebx	#, _50, _51
	movl	%ebx, 128(%rsp)	# _51, %sfp
	rorx	$25, %r10d, %r10d	#, _66, _67
	movl	176(%rsp), %ebx	# %sfp, working_state_I_lsm.50
	addl	%r11d, %esi	# working_state_I_lsm.44, _70
	xorl	%esi, %eax	# _70, _72
	addl	%r14d, %ebx	# _89, working_state_I_lsm.50
	rorx	$16, %eax, %eax	#, _72, _73
	addl	%eax, %r12d	# _73, _75
	xorl	%ebx, %r15d	# _91, _92
	xorl	%r12d, %r11d	# _75, working_state_I_lsm.44
	rorx	$20, %r11d, %r11d	#, _76, _77
	addl	%r11d, %esi	# _77, _78
	xorl	%esi, %eax	# _78, _79
	movl	%esi, 160(%rsp)	# _78, %sfp
	rorx	$20, %r15d, %esi	#, _92, _93
	addl	%esi, %edi	# _93, _94
	xorl	%edi, %r14d	# _94, _95
	rorx	$24, %eax, %eax	#, _79, _80
	addl	%eax, %r12d	# _80, _81
	xorl	%r12d, %r11d	# _81, _82
	rorx	$24, %r14d, %r14d	#, _95, _96
	addl	%r14d, %ebx	# _96, _97
	xorl	%ebx, %esi	# _97, _98
	rorx	$25, %r11d, %r11d	#, _82, _83
	addl	%r10d, %r13d	# _67, _100
	addl	%r11d, %r9d	# _83, _112
	xorl	%r9d, %ecx	# _112, _113
	rorx	$25, %esi, %esi	#, _98, _99
	xorl	%r13d, %r14d	# _100, _101
	rorx	$16, %ecx, %ecx	#, _113, _114
	addl	%ecx, %ebx	# _114, _115
	rorx	$16, %r14d, %r14d	#, _101, _102
	addl	%r14d, %r12d	# _102, _103
	xorl	%ebx, %r11d	# _115, _116
	xorl	%r12d, %r10d	# _103, _104
	rorx	$20, %r11d, %r11d	#, _116, _117
	addl	%r11d, %r9d	# _117, working_state_I_lsm.39
	rorx	$20, %r10d, %r10d	#, _104, _105
	addl	%r10d, %r13d	# _105, working_state_I_lsm.35
	xorl	%r9d, %ecx	# working_state_I_lsm.39, _119
	xorl	%r13d, %r14d	# working_state_I_lsm.35, _107
	rorx	$24, %ecx, %ecx	#, _119, working_state_I_lsm.37
	leal	(%rbx,%rcx), %r15d	#, working_state_I_lsm.50
	movl	128(%rsp), %ebx	# %sfp, _51
	rorx	$24, %r14d, %r14d	#, _107, working_state_I_lsm.49
	xorl	%r15d, %r11d	# working_state_I_lsm.50, _122
	movl	%r15d, 176(%rsp)	# working_state_I_lsm.50, %sfp
	addl	%r14d, %r12d	# working_state_I_lsm.49, working_state_I_lsm.46
	rorx	$25, %r11d, %r15d	#, _122, working_state_I_lsm.44
	movl	%r15d, 144(%rsp)	# working_state_I_lsm.44, %sfp
	addl	%ebx, %edi	# _51, _136
	xorl	%r12d, %r10d	# working_state_I_lsm.46, _110
	movl	160(%rsp), %r15d	# %sfp, _78
	xorl	%edi, %eax	# _136, _137
	rorx	$25, %r10d, %r10d	#, _110, working_state_I_lsm.40
	rorx	$16, %eax, %eax	#, _137, _138
	leal	(%r15,%rsi), %r11d	#, _124
	xorl	%r11d, %edx	# _124, _125
	rorx	$16, %edx, %edx	#, _125, _126
	addl	%edx, %r8d	# _126, _127
	xorl	%r8d, %esi	# _127, _128
	rorx	$20, %esi, %r15d	#, _128, _129
	leal	(%r11,%r15), %esi	#, working_state_I_lsm.43
	movl	184(%rsp), %r11d	# %sfp, _65
	xorl	%esi, %edx	# working_state_I_lsm.43, _131
	addl	%eax, %r11d	# _138, _139
	rorx	$24, %edx, %edx	#, _131, working_state_I_lsm.41
	addl	%edx, %r8d	# working_state_I_lsm.41, working_state_I_lsm.38
	xorl	%r11d, %ebx	# _139, _51
	xorl	%r8d, %r15d	# working_state_I_lsm.38, _134
	rorx	$20, %ebx, %ebx	#, _140, _141
	addl	%ebx, %edi	# _141, working_state_I_lsm.47
	rorx	$25, %r15d, %r15d	#, _134, working_state_I_lsm.48
	xorl	%edi, %eax	# working_state_I_lsm.47, _143
	rorx	$24, %eax, %eax	#, _143, working_state_I_lsm.45
	addl	%eax, %r11d	# working_state_I_lsm.45, working_state_I_lsm.42
	xorl	%r11d, %ebx	# working_state_I_lsm.42, _146
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:94:     CHACHA20_ROUNDS(working_state);
	subl	$1, 112(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:94:     CHACHA20_ROUNDS(working_state);
	rorx	$25, %ebx, %ebx	#, _146, working_state_I_lsm.36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:94:     CHACHA20_ROUNDS(working_state);
	jne	.L2	#,
	movl	%ecx, 304(%rsp)	# working_state_I_lsm.37, working_state[12]
	movl	176(%rsp), %ecx	# %sfp, working_state_I_lsm.50
	movl	%eax, 312(%rsp)	# working_state_I_lsm.45, working_state[14]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:131:         cipher[13 + i] =
	movl	96(%rsp), %eax	# %sfp, MEM <char[1:12]> [(void *)nonce_737(D)]
	movl	%ecx, 300(%rsp)	# working_state_I_lsm.50, working_state[11]
	movl	144(%rsp), %ecx	# %sfp, working_state_I_lsm.44
	movl	%r13d, 256(%rsp)	# working_state_I_lsm.35, working_state[0]
	vmovdqa	.LC1(%rip), %xmm7	#, tmp595
	movl	%r14d, 316(%rsp)	# working_state_I_lsm.49, working_state[15]
	movl	%r12d, 296(%rsp)	# working_state_I_lsm.46, working_state[10]
	movl	%r10d, 276(%rsp)	# working_state_I_lsm.40, working_state[5]
	movl	%r9d, 260(%rsp)	# working_state_I_lsm.39, working_state[1]
	movl	%ecx, 280(%rsp)	# working_state_I_lsm.44, working_state[6]
	movl	%esi, 264(%rsp)	# working_state_I_lsm.43, working_state[2]
	movl	%edx, 308(%rsp)	# working_state_I_lsm.41, working_state[13]
	movl	%r8d, 288(%rsp)	# working_state_I_lsm.38, working_state[8]
	movl	%r15d, 284(%rsp)	# working_state_I_lsm.48, working_state[7]
	movl	%edi, 268(%rsp)	# working_state_I_lsm.47, working_state[3]
	movl	%r11d, 292(%rsp)	# working_state_I_lsm.42, working_state[9]
	movl	%ebx, 272(%rsp)	# working_state_I_lsm.36, working_state[4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:98:         working_state[i] += ctx_key[i];
	vpaddd	256(%rsp), %zmm0, %zmm0	# MEM <vector(16) unsigned int> [(unsigned int *)&working_state], _352, vect__150.99
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:131:         cipher[13 + i] =
	movl	%eax, 444(%rsp)	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
	vextracti32x4	$1, %zmm0, %xmm3	#, vect__150.99, tmp591
	vmovdqa	%xmm0, %xmm4	# vect__150.99, tmp587
	vmovdqa	%xmm0, %xmm5	# tmp588, vect_patt_461.71
	vmovq	%xmm9, 436(%rsp)	# MEM <char[1:12]> [(void *)nonce_737(D)], MEM <char[1:12]> [(void *)&cipher + 52B]
	vextracti32x4	$2, %zmm0, %xmm6	#, vect__150.99, tmp596
	vextracti32x4	$3, %zmm0, %xmm0	#, vect__150.99, tmp597
	vpermt2w	%xmm3, %xmm7, %xmm5	# tmp592, tmp595, vect_patt_461.71
	vpermt2w	%xmm0, %xmm7, %xmm6	# tmp597, tmp595, vect_patt_461.71
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:104:         block0[4 * i + 0] = (uint8_t)(x & 0xff);
	vpcmpeqd	%xmm0, %xmm0, %xmm0	# tmp605
	vpsrlw	$8, %xmm0, %xmm0	#, tmp605, tmp606
	vpandq	%xmm6, %xmm0, %xmm10	# vect_patt_461.71, tmp606, tmp601
	vpandq	%xmm5, %xmm0, %xmm2	# vect_patt_461.71, tmp606, tmp600
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:105:         block0[4 * i + 1] = (uint8_t)((x >> 8) & 0xff);
	vpsrlw	$8, %xmm6, %xmm6	#, vect_patt_461.71, vect_patt_462.72_482
	vpsrlw	$8, %xmm5, %xmm5	#, vect_patt_461.71, vect_patt_462.72_480
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:104:         block0[4 * i + 0] = (uint8_t)(x & 0xff);
	vpackuswb	%xmm10, %xmm2, %xmm2	# tmp601, tmp600, vect__152.69_477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:105:         block0[4 * i + 1] = (uint8_t)((x >> 8) & 0xff);
	vpandq	%xmm6, %xmm0, %xmm6	# vect_patt_462.72_482, tmp606, tmp611
	vpandq	%xmm5, %xmm0, %xmm5	# vect_patt_462.72_480, tmp606, tmp610
	vpackuswb	%xmm6, %xmm5, %xmm5	# tmp611, tmp610, vect_patt_464.73_483
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:106:         block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
	vmovdqa	.LC3(%rip), %xmm6	#, tmp619
	vpunpcklbw	%xmm5, %xmm2, %xmm2	# vect_patt_464.73_483, vect__152.69_477, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:103:         uint32_t x = working_state[i];
	vpshufd	$80, %xmm4, %xmm5	#, tmp588, vect_x_745.80_495
	vpshufd	$250, %xmm4, %xmm4	#, tmp588, vect_x_745.81_496
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:106:         block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
	vpsrlvd	%xmm6, %xmm4, %xmm4	# tmp619, vect_x_745.81_496, vect__156.88_503
	vpsrlvd	%xmm6, %xmm5, %xmm5	# tmp619, vect_x_745.80_495, vect__156.88_501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:106:         block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
	vpermt2w	%xmm4, %xmm7, %xmm5	# vect__156.88_503, tmp595, vect__158.90_509
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:103:         uint32_t x = working_state[i];
	vpshufd	$80, %xmm3, %xmm4	#, tmp592, vect_x_745.82_687
	vpshufd	$250, %xmm3, %xmm3	#, tmp592, vect_x_745.83_510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:106:         block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
	vpsrlvd	%xmm6, %xmm3, %xmm3	# tmp619, vect_x_745.83_510, vect__156.88_505
	vpsrlvd	%xmm6, %xmm4, %xmm4	# tmp619, vect_x_745.82_687, vect__156.88_504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:106:         block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
	vpermi2w	%xmm3, %xmm4, %xmm7	# vect__156.88_505, vect__156.88_504, vect__158.90_511
	vpandq	%xmm5, %xmm0, %xmm3	# vect__158.90_509, tmp606, tmp633
	vpandq	%xmm7, %xmm0, %xmm0	# vect__158.90_511, tmp606, tmp634
	vpackuswb	%xmm0, %xmm3, %xmm3	# tmp634, tmp633, vect__158.89
	vpunpckhwd	%xmm3, %xmm2, %xmm10	# vect__158.89, _484, tmp640
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:141:     while (offset < ptxt_size) {
	cmpq	$0, 88(%rsp)	#, %sfp
	je	.L3	#,
	vextracti32x4	$1, %ymm8, %xmm7	#, _349, _486
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:147:             working_state[i] = cipher[i];
	movl	436(%rsp), %eax	# cipher[13], _1261
	movl	$1, 100(%rsp)	#, %sfp
	vpextrd	$1, %xmm8, 56(%rsp)	#, tmp645, %sfp
	valignd	$5, %ymm8, %ymm8, %ymm6	#, _349, _912
	vmovd	%xmm8, 52(%rsp)	# tmp645, %sfp
	vpextrd	$2, %xmm8, 60(%rsp)	#, tmp645, %sfp
	vpextrd	$3, %xmm8, 48(%rsp)	#, tmp645, %sfp
	movl	%eax, 72(%rsp)	# _1261, %sfp
	movl	440(%rsp), %eax	# cipher[14], _1266
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:138:     size_t offset = 0;
	movq	$0, 104(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:147:             working_state[i] = cipher[i];
	movl	%eax, 68(%rsp)	# _1266, %sfp
	vmovd	%xmm7, 84(%rsp)	# _486, %sfp
	valignd	$6, %ymm8, %ymm8, %ymm7	#, _349, _711
	vmovd	%xmm6, 76(%rsp)	# _912, %sfp
	valignd	$7, %ymm8, %ymm8, %ymm6	#, _349, _2750
	vmovd	%xmm7, 80(%rsp)	# _711, %sfp
	vmovd	%xmm6, 64(%rsp)	# _2750, %sfp
	.p2align 4
	.p2align 3
.L4:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:147:             working_state[i] = cipher[i];
	movl	64(%rsp), %edi	# %sfp, _2750
	movl	96(%rsp), %r14d	# %sfp, working_state$15
	movl	$10, 112(%rsp)	#, %sfp
	movl	$2036477234, %r9d	#, working_state$2
	movl	68(%rsp), %edx	# %sfp, working_state$14
	movl	72(%rsp), %eax	# %sfp, working_state$13
	movl	$857760878, %r10d	#, working_state$1
	movl	$1634760805, %r13d	#, working_state$0
	movl	100(%rsp), %esi	# %sfp, working_state$12
	movl	80(%rsp), %r12d	# %sfp, working_state$10
	movl	%edi, 176(%rsp)	# _2750, %sfp
	movl	60(%rsp), %edi	# %sfp, _2762
	movl	76(%rsp), %ecx	# %sfp, working_state$9
	movl	84(%rsp), %r8d	# %sfp, working_state$8
	movl	48(%rsp), %r15d	# %sfp, working_state$7
	movl	56(%rsp), %r11d	# %sfp, working_state$5
	movl	52(%rsp), %ebx	# %sfp, working_state$4
	movl	%edi, 144(%rsp)	# _2762, %sfp
	movl	$1797285236, %edi	#, working_state$3
	.p2align 4
	.p2align 3
.L5:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:151:         CHACHA20_ROUNDS(working_state);
	addl	%r11d, %r10d	# working_state$5, _215
	addl	%ebx, %r13d	# working_state$4, _199
	addl	%r15d, %edi	# working_state$7, _247
	xorl	%r10d, %eax	# _215, _217
	xorl	%r13d, %esi	# _199, _201
	xorl	%edi, %r14d	# _247, _249
	rorx	$16, %eax, %eax	#, _217, _218
	addl	%eax, %ecx	# _218, _220
	rorx	$16, %esi, %esi	#, _201, _202
	addl	%esi, %r8d	# _202, _204
	xorl	%ecx, %r11d	# _220, _221
	xorl	%r8d, %ebx	# _204, _205
	rorx	$16, %r14d, %r14d	#, _249, _250
	rorx	$20, %r11d, %r11d	#, _221, _222
	addl	%r11d, %r10d	# _222, _223
	rorx	$20, %ebx, %ebx	#, _205, _206
	addl	%ebx, %r13d	# _206, _207
	xorl	%r10d, %eax	# _223, _224
	xorl	%r13d, %esi	# _207, _208
	rorx	$24, %eax, %eax	#, _224, _225
	addl	%eax, %ecx	# _225, _226
	rorx	$24, %esi, %esi	#, _208, _209
	addl	%esi, %r8d	# _209, _210
	xorl	%ecx, %r11d	# _226, _227
	movl	%ecx, 160(%rsp)	# _226, %sfp
	movl	144(%rsp), %ecx	# %sfp, working_state$6
	xorl	%r8d, %ebx	# _210, _211
	rorx	$25, %ebx, %ebx	#, _211, _212
	movl	%ebx, 128(%rsp)	# _212, %sfp
	movl	176(%rsp), %ebx	# %sfp, working_state$11
	rorx	$25, %r11d, %r11d	#, _227, _228
	addl	%ecx, %r9d	# working_state$6, _231
	movl	%r8d, 184(%rsp)	# _210, %sfp
	xorl	%r9d, %edx	# _231, _233
	addl	%r14d, %ebx	# _250, working_state$11
	rorx	$16, %edx, %edx	#, _233, _234
	addl	%edx, %r12d	# _234, _236
	xorl	%ebx, %r15d	# _252, _253
	xorl	%r12d, %ecx	# _236, working_state$6
	rorx	$20, %ecx, %r8d	#, working_state$6, _238
	addl	%r8d, %r9d	# _238, _239
	rorx	$20, %r15d, %ecx	#, _253, _254
	addl	%ecx, %edi	# _254, _255
	xorl	%r9d, %edx	# _239, _240
	xorl	%edi, %r14d	# _255, _256
	rorx	$24, %edx, %edx	#, _240, _241
	addl	%edx, %r12d	# _241, _242
	rorx	$24, %r14d, %r14d	#, _256, _257
	addl	%r14d, %ebx	# _257, _258
	xorl	%r12d, %r8d	# _242, _243
	xorl	%ebx, %ecx	# _258, _259
	addl	%r11d, %r13d	# _228, _261
	rorx	$25, %r8d, %r8d	#, _243, _244
	addl	%r8d, %r10d	# _244, _273
	rorx	$25, %ecx, %ecx	#, _259, _260
	addl	%ecx, %r9d	# _260, _285
	xorl	%r10d, %esi	# _273, _274
	xorl	%r9d, %eax	# _285, _286
	xorl	%r13d, %r14d	# _261, _262
	rorx	$16, %esi, %esi	#, _274, _275
	addl	%esi, %ebx	# _275, _276
	rorx	$16, %eax, %eax	#, _286, _287
	rorx	$16, %r14d, %r14d	#, _262, _263
	xorl	%ebx, %r8d	# _276, _277
	addl	%r14d, %r12d	# _263, _264
	rorx	$20, %r8d, %r8d	#, _277, _278
	addl	%r8d, %r10d	# _278, working_state$1
	xorl	%r12d, %r11d	# _264, _265
	xorl	%r10d, %esi	# working_state$1, _280
	rorx	$20, %r11d, %r11d	#, _265, _266
	addl	%r11d, %r13d	# _266, working_state$0
	rorx	$24, %esi, %esi	#, _280, working_state$12
	leal	(%rbx,%rsi), %r15d	#, working_state$11
	movl	128(%rsp), %ebx	# %sfp, _212
	xorl	%r13d, %r14d	# working_state$0, _268
	xorl	%r15d, %r8d	# working_state$11, _283
	movl	%r15d, 176(%rsp)	# working_state$11, %sfp
	rorx	$24, %r14d, %r14d	#, _268, working_state$15
	addl	%r14d, %r12d	# working_state$15, working_state$10
	rorx	$25, %r8d, %r15d	#, _283, working_state$6
	movl	184(%rsp), %r8d	# %sfp, _210
	addl	%ebx, %edi	# _212, _297
	xorl	%r12d, %r11d	# working_state$10, _271
	movl	%r15d, 144(%rsp)	# working_state$6, %sfp
	xorl	%edi, %edx	# _297, _298
	rorx	$25, %r11d, %r11d	#, _271, working_state$5
	addl	%eax, %r8d	# _287, _288
	rorx	$16, %edx, %edx	#, _298, _299
	xorl	%r8d, %ecx	# _288, _289
	rorx	$20, %ecx, %r15d	#, _289, _290
	movl	160(%rsp), %ecx	# %sfp, _226
	addl	%r15d, %r9d	# _290, working_state$2
	xorl	%r9d, %eax	# working_state$2, _292
	addl	%edx, %ecx	# _299, _300
	rorx	$24, %eax, %eax	#, _292, working_state$13
	addl	%eax, %r8d	# working_state$13, working_state$8
	xorl	%ecx, %ebx	# _300, _212
	xorl	%r8d, %r15d	# working_state$8, _295
	rorx	$20, %ebx, %ebx	#, _301, _302
	addl	%ebx, %edi	# _302, working_state$3
	rorx	$25, %r15d, %r15d	#, _295, working_state$7
	xorl	%edi, %edx	# working_state$3, _304
	rorx	$24, %edx, %edx	#, _304, working_state$14
	addl	%edx, %ecx	# working_state$14, working_state$9
	xorl	%ecx, %ebx	# working_state$9, _307
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:151:         CHACHA20_ROUNDS(working_state);
	subl	$1, 112(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:151:         CHACHA20_ROUNDS(working_state);
	rorx	$25, %ebx, %ebx	#, _307, working_state$4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:151:         CHACHA20_ROUNDS(working_state);
	jne	.L5	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:155:             working_state[i] += cipher[i];
	addl	$1797285236, %edi	#, tmp688
	addl	72(%rsp), %eax	# %sfp, tmp698
	addl	76(%rsp), %ecx	# %sfp, tmp694
	addl	$1634760805, %r13d	#, tmp685
	movl	%edi, 332(%rsp)	# tmp688, MEM <unsigned int> [(unsigned char *)&keystream + 12B]
	movl	56(%rsp), %edi	# %sfp, _2764
	addl	$857760878, %r10d	#, tmp686
	addl	$2036477234, %r9d	#, tmp687
	addl	52(%rsp), %ebx	# %sfp, tmp689
	movl	%eax, 372(%rsp)	# tmp698, MEM <unsigned int> [(unsigned char *)&keystream + 52B]
	addl	%r11d, %edi	# working_state$5, tmp690
	movl	68(%rsp), %eax	# %sfp, _1266
	movl	%ecx, 356(%rsp)	# tmp694, MEM <unsigned int> [(unsigned char *)&keystream + 36B]
	movl	%edi, 340(%rsp)	# tmp690, MEM <unsigned int> [(unsigned char *)&keystream + 20B]
	movl	144(%rsp), %edi	# %sfp, working_state$6
	addl	60(%rsp), %edi	# %sfp, working_state$6
	addl	%edx, %eax	# working_state$14, tmp699
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:169:         size_t block_size = remaining < 64 ? remaining : 64;
	movl	$64, %edx	#, tmp967
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:155:             working_state[i] += cipher[i];
	addl	84(%rsp), %r8d	# %sfp, tmp693
	movl	%edi, 344(%rsp)	# tmp691, MEM <unsigned int> [(unsigned char *)&keystream + 24B]
	movl	48(%rsp), %edi	# %sfp, _2817
	movl	%eax, 376(%rsp)	# tmp699, MEM <unsigned int> [(unsigned char *)&keystream + 56B]
	movl	96(%rsp), %eax	# %sfp, MEM <char[1:12]> [(void *)nonce_737(D)]
	addl	%r15d, %edi	# working_state$7, tmp692
	movl	%r13d, 320(%rsp)	# tmp685, MEM <unsigned int> [(unsigned char *)&keystream]
	movl	%edi, 348(%rsp)	# tmp692, MEM <unsigned int> [(unsigned char *)&keystream + 28B]
	movl	80(%rsp), %edi	# %sfp, _711
	addl	%r14d, %eax	# working_state$15, tmp700
	movl	%eax, 380(%rsp)	# tmp700, MEM <unsigned int> [(unsigned char *)&keystream + 60B]
	leal	(%r12,%rdi), %ecx	#, tmp695
	movl	100(%rsp), %edi	# %sfp, ivtmp.135
	movl	%r10d, 324(%rsp)	# tmp686, MEM <unsigned int> [(unsigned char *)&keystream + 4B]
	movl	%ecx, 360(%rsp)	# tmp695, MEM <unsigned int> [(unsigned char *)&keystream + 40B]
	movl	176(%rsp), %ecx	# %sfp, working_state$11
	addl	64(%rsp), %ecx	# %sfp, working_state$11
	movl	%r9d, 328(%rsp)	# tmp687, MEM <unsigned int> [(unsigned char *)&keystream + 8B]
	movl	%ecx, 364(%rsp)	# tmp696, MEM <unsigned int> [(unsigned char *)&keystream + 44B]
	leal	(%rdi,%rsi), %ecx	#, tmp697
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:168:         size_t remaining = ptxt_size - offset;
	movq	88(%rsp), %rdi	# %sfp, ptxt_size
	movq	104(%rsp), %rsi	# %sfp, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:155:             working_state[i] += cipher[i];
	movl	%ebx, 336(%rsp)	# tmp689, MEM <unsigned int> [(unsigned char *)&keystream + 16B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:168:         size_t remaining = ptxt_size - offset;
	movq	%rdi, %rax	# ptxt_size, remaining
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:155:             working_state[i] += cipher[i];
	movl	%r8d, 352(%rsp)	# tmp693, MEM <unsigned int> [(unsigned char *)&keystream + 32B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:168:         size_t remaining = ptxt_size - offset;
	subq	%rsi, %rax	# offset, remaining
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:155:             working_state[i] += cipher[i];
	movl	%ecx, 368(%rsp)	# tmp697, MEM <unsigned int> [(unsigned char *)&keystream + 48B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:169:         size_t block_size = remaining < 64 ? remaining : 64;
	cmpq	%rdx, %rax	# tmp967, remaining
	cmovbe	%rax, %rdx	# remaining,, block_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:172:         for (size_t i = 0; i < block_size; ++i) {
	cmpq	%rsi, %rdi	# offset, ptxt_size
	je	.L6	#,
	cmpq	$63, %rax	#, remaining
	jbe	.L26	#,
	movq	40(%rsp), %rax	# %sfp, out
	movq	%rsi, %rdi	# offset, offset
	leaq	(%rax,%rsi), %rsi	#, _14
	vmovq	%xmm1, %rax	# plaintext, plaintext
	leaq	1(%rax,%rdi), %rcx	#, _742
	movq	%rsi, %rax	# _14, _177
	subq	%rcx, %rax	# _742, _177
	cmpq	$62, %rax	#, _177
	jbe	.L7	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:173:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vmovq	%xmm1, %rax	# plaintext, plaintext
	vmovdqu8	(%rax,%rdi), %zmm0	# MEM <const vector(64) unsigned char> [(const uint8_t *)vectp.55_19], vect__325.56_33
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:173:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	vpxorq	320(%rsp), %zmm0, %zmm0	# MEM <vector(64) unsigned char> [(unsigned char *)&keystream], vect__325.56_33, vect__328.60_346
	vmovdqu8	%zmm0, (%rsi)	# vect__328.60_346, MEM <vector(64) unsigned char> [(uint8_t *)_1188]
.L6:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:178:         offset += block_size;
	addq	%rdx, 104(%rsp)	# block_size, %sfp
	movq	104(%rsp), %rax	# %sfp, offset
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:141:     while (offset < ptxt_size) {
	addl	$1, 100(%rsp)	#, %sfp
	cmpq	88(%rsp), %rax	# %sfp, offset
	jb	.L4	#,
.L3:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:183:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	movq	88(%rsp), %r13	# %sfp, ptxt_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:182:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	movq	32(%rsp), %r15	# %sfp, aad_len
	vmovdqa	%xmm10, 160(%rsp)	# tmp640, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:186:     uint8_t *mac_data = calloc(1, mac_data_len);
	movl	$1, %edi	#,
	vmovdqa	%xmm3, 112(%rsp)	# vect__158.89, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:182:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	leaq	15(%r15), %r12	#, _331
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:183:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	leaq	15(%r13), %rbx	#, _332
	vmovdqa	%xmm2, 128(%rsp)	# _484, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:182:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	andq	$-16, %r12	#, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:183:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	andq	$-16, %rbx	#, ptxt_padded_len_625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:184:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	addq	%r12, %rbx	# aad_padded_len, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:184:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	leaq	16(%rbx), %rsi	#, mac_data_len_626
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:186:     uint8_t *mac_data = calloc(1, mac_data_len);
	vzeroupper
	call	calloc@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:189:     memcpy(mac_data, aad, aad_len);
	movq	24(%rsp), %rsi	# %sfp,
	movq	%r15, %rdx	# aad_len,
	movq	%rax, %rdi	# mac_data,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:186:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %r14	#, mac_data
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:189:     memcpy(mac_data, aad, aad_len);
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:190:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	40(%rsp), %rsi	# %sfp,
	movq	%r13, %rdx	# ptxt_size,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:190:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	leaq	(%r14,%r12), %rdi	#, _334
	movq	%r14, 176(%rsp)	# mac_data, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:190:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	movq	%r15, %rax	# aad_len, aad_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	movq	%r13, %r9	# ptxt_size, ptxt_size
	movq	%r13, %rsi	# ptxt_size, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	movq	%rax, %rdi	# aad_len, _2800
	movq	%rax, %r8	# aad_len, _2778
	movq	%rax, %r14	# aad_len, _2789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	movq	%r9, %rcx	# ptxt_size, _2742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	shrq	$32, %rdi	#, _2800
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	movq	%r13, %r11	# ptxt_size, _156
	movq	%r13, %r10	# ptxt_size, _2706
	shrq	$48, %rcx	#, _2742
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vmovd	%edi, %xmm5	# _2800, tmp754
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	movq	%rax, %rdi	# aad_len, _458
	shrq	$16, %r8	#, _2778
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vmovd	%ecx, %xmm6	# _2742, tmp779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	shrq	$40, %rdi	#, _458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	shrq	$16, %rsi	#, _324
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vmovd	%r8d, %xmm9	# _2778, tmp749
	vmovd	32(%rsp), %xmm0	# %sfp, tmp744
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	movq	%rdi, 184(%rsp)	# _458, %sfp
	shrq	$8, %r15	#, _2767
	movq	%rax, %rdi	# aad_len, _446
	shrq	$56, %rax	#, _337
	movq	%rax, %r12	# _337, _337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	movq	%r13, %rax	# ptxt_size, _2718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	shrq	$48, %rdi	#, _446
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpinsrb	$1, 184(%rsp), %xmm5, %xmm5	#, %sfp, tmp754, tmp755
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	shrq	$32, %rax	#, _2718
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	shrq	$24, %r14	#, _2789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vmovd	%edi, %xmm8	# _446, tmp759
	vmovd	%esi, %xmm7	# _324, tmp769
	vmovd	%eax, %xmm4	# _2718, tmp774
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	shrq	$8, %r11	#, _156
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpinsrb	$1, %r15d, %xmm0, %xmm0	#, _2767, tmp744, tmp745
	vpinsrb	$1, %r14d, %xmm9, %xmm9	#, _2789, tmp749, tmp750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	shrq	$24, %r10	#, _2706
	shrq	$40, %r13	#, _2730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpinsrb	$1, %r12d, %xmm8, %xmm8	#, _337, tmp759, tmp760
	vmovd	88(%rsp), %xmm1	# %sfp, tmp764
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:202:         len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
	shrq	$56, %r9	#, _342
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpinsrb	$1, %r11d, %xmm1, %xmm1	#, _156, tmp764, tmp765
	vpinsrb	$1, %r10d, %xmm7, %xmm7	#, _2706, tmp769, tmp770
	movq	176(%rsp), %rcx	# %sfp, mac_data
	vpinsrb	$1, %r13d, %xmm4, %xmm4	#, _2730, tmp774, tmp775
	vpinsrb	$1, %r9d, %xmm6, %xmm6	#, _342, tmp779, tmp780
	vpunpcklwd	%xmm9, %xmm0, %xmm0	# tmp750, tmp745, tmp783
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:254:     unsigned __int128 poly_s = ((unsigned __int128)s_hi << 64) | s_lo;
	movq	168(%rsp), %rdx	# %sfp, _9
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpunpcklwd	%xmm8, %xmm5, %xmm5	# tmp760, tmp755, tmp785
	vpunpcklwd	%xmm7, %xmm1, %xmm1	# tmp770, tmp765, tmp787
	vpunpcklwd	%xmm6, %xmm4, %xmm4	# tmp780, tmp775, tmp789
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:254:     unsigned __int128 poly_s = ((unsigned __int128)s_hi << 64) | s_lo;
	movq	160(%rsp), %rax	# %sfp, _680
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpunpckldq	%xmm5, %xmm0, %xmm0	# tmp785, tmp783, tmp791
	vpunpckldq	%xmm4, %xmm1, %xmm1	# tmp789, tmp787, tmp793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:254:     unsigned __int128 poly_s = ((unsigned __int128)s_hi << 64) | s_lo;
	movq	%rdx, 152(%rsp)	# _9, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vpunpcklqdq	%xmm1, %xmm0, %xmm0	# tmp793, tmp791, tmp795
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:254:     unsigned __int128 poly_s = ((unsigned __int128)s_hi << 64) | s_lo;
	movq	%rax, 144(%rsp)	# _680, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:197:         len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
	vmovdqu8	%xmm0, (%rcx,%rbx)	# tmp795, MEM <vector(16) unsigned char> [(uint8_t *)len_ptr_633]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:263:     while (poly_len >= 16) {
	cmpq	$-17, %rbx	#, _333
	ja	.L10	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	xorl	%r9d, %r9d	#
	xorl	%edi, %edi	# _602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:300:         unsigned __int128 pr0 = poly_r & mask65;
	xorl	%r15d, %r15d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:314:         p0 += (p1 >> 65) * 5;
	movq	%rcx, 184(%rsp)	# mac_data, %sfp
	vmovdqa	128(%rsp), %xmm2	# %sfp, _484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	andq	%r9, %rdi	#, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:256:     unsigned __int128 acc0 = 0;
	xorl	%r9d, %r9d	# acc0
	vpunpcklwd	112(%rsp), %xmm2, %xmm2	# %sfp, _484, tmp801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:300:         unsigned __int128 pr0 = poly_r & mask65;
	movabsq	$1152921487695413247, %r14	#, tmp809
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	movabsq	$576460743847706622, %r8	#, tmp808
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	vmovdqa	.LC4(%rip), %xmm0	#, tmp819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:229:     unsigned __int128 poly_r = ((unsigned __int128)r_hi << 64) | r_lo;
	vpextrq	$1, %xmm2, %rdx	# tmp801, _3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:229:     unsigned __int128 poly_r = ((unsigned __int128)r_hi << 64) | r_lo;
	vmovq	%xmm2, %rax	# tmp801, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	movq	%rdx, %rsi	# _602, _602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:300:         unsigned __int128 pr0 = poly_r & mask65;
	andq	%rax, %r14	# poly_r, _2819
	leaq	16(%rcx,%rbx), %rax	#, _2703
	andq	%rdx, %r15	# poly_r, _2819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	shrq	%rsi	# _602
	vmovq	%rax, %xmm1	# _2703, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:257:     unsigned __int128 acc1 = 0;
	xorl	%ecx, %ecx	# acc1
	xorl	%ebx, %ebx	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:301:         unsigned __int128 pr1 = poly_r >> 65;
	andq	%r8, %rsi	# tmp808, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:256:     unsigned __int128 acc0 = 0;
	xorl	%r8d, %r8d	# acc0
	.p2align 4
	.p2align 3
.L11:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:287:         unsigned __int128 n = ((unsigned __int128)hi << 64) | lo;
	movq	184(%rsp), %rax	# %sfp, poly_data
	movq	8(%rax), %r11	# MEM <long unsigned int> [(const uint8_t *)poly_data_1111 + 8B], n
	movq	(%rax), %r10	# MEM <long unsigned int> [(const uint8_t *)poly_data_1111], n
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:289:         unsigned __int128 m0 = n & mask65;
	movq	%r11, %rdx	# n, m0_676
	movq	%r10, %rax	# n, m0_676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:290:         unsigned __int128 m1 = n >> 65;
	movq	%r11, %r10	# m1_677, m1_677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:289:         unsigned __int128 m0 = n & mask65;
	andl	$1, %edx	#, m0_676
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:294:         acc0 += m0;
	addq	%r8, %rax	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	vmovq	%xmm0, %r8	# tmp819, tmp819
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:294:         acc0 += m0;
	adcq	%r9, %rdx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:290:         unsigned __int128 m1 = n >> 65;
	shrq	%r10	# m1_677
	xorl	%r11d, %r11d	# m1_677
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	vpextrq	$1, %xmm0, %r9	# tmp819,
	addq	%r8, %r10	# tmp819, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	movq	%rdx, %r8	# _529, _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:298:         acc0 &= mask65;
	movq	%rax, %r12	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	adcq	%r9, %r11	#, _11
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	shrq	%r8	# _529
	xorl	%r9d, %r9d	# _529
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:297:         acc1 += acc0 >> 65;
	addq	%r8, %r10	# _529, _10
	adcq	%r9, %r11	# _529, _10
	addq	%r10, %rcx	# _10, acc1
	adcq	%r11, %rbx	# _10, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:298:         acc0 &= mask65;
	andl	$1, %edx	#, acc0
	movq	%rdx, %r13	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:304:         unsigned __int128 p0 = acc0 * pr0;
	imulq	%r14, %rdx	# _2819, tmp822
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %r9	# acc0, tmp826
	imulq	%rsi, %r9	# pr1, tmp826
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:304:         unsigned __int128 p0 = acc0 * pr0;
	movq	%rdx, %rax	# tmp822, tmp822
	movq	%r15, %rdx	# _2819, tmp823
	imulq	%r12, %rdx	# acc0, tmp823
	addq	%rdx, %rax	# tmp823, tmp824
	movq	%r12, %rdx	# acc0, tmp1139
	mulx	%r14, %r10, %r11	# _2819, p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %rdx	# pr1, tmp827
	imulq	%r12, %rdx	# acc0, tmp827
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:304:         unsigned __int128 p0 = acc0 * pr0;
	addq	%r11, %rax	# p0, tmp825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdx, %r9	# tmp827, tmp828
	movq	%r12, %rdx	# acc0, tmp1141
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %r12	# acc1, tmp831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:304:         unsigned __int128 p0 = acc0 * pr0;
	movq	%rax, %r11	# tmp825, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%r14, %r12	# _2819, tmp831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	mulx	%rsi, %rax, %rdx	# pr1, _530, _530
	leaq	(%r9,%rdx), %r8	#, tmp830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rcx, %rdx	# acc1, tmp1144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, 160(%rsp)	# _530, %sfp
	movq	%r8, 168(%rsp)	# tmp830, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r15, %r8	# _2819, tmp832
	imulq	%rcx, %r8	# acc1, tmp832
	addq	%r8, %r12	# tmp832, tmp833
	mulx	%r14, %r8, %r9	# _2819, _531, _531
	addq	%r9, %r12	# _531, tmp835
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	160(%rsp), %r8	# %sfp, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %r9	# tmp835, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	vmovq	%r8, %xmm2	# _531, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:309:         p0 += p2 * 5;
	movq	%rbx, %r8	# acc1, tmp836
	mulx	%rsi, %r12, %r13	# pr1, _26, _26
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	168(%rsp), %r9	# %sfp, _531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:314:         p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp1151
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:305:         unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	vpinsrq	$1, %r9, %xmm2, %xmm2	#, _531, p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:309:         p0 += p2 * 5;
	imulq	%rsi, %r8	# pr1, tmp836
	movq	%rdi, %r9	# pr1, tmp837
	imulq	%rcx, %r9	# acc1, tmp837
	addq	%r9, %r8	# tmp837, tmp838
	leaq	(%r8,%r13), %rcx	#, tmp840
	movq	%r12, %r8	# _26, tmp842
	movq	%rcx, %r9	# _26,
	salq	$2, %r8	#, tmp842
	shldq	$2, %r12, %r9	#, tmp842,
	addq	%r12, %r8	# _26, _532
	adcq	%rcx, %r9	# _26, _532
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:309:         p0 += p2 * 5;
	addq	%r10, %r8	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:311:         p1 += p0 >> 65;
	vmovq	%xmm2, %r10	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:309:         p0 += p2 * 5;
	adcq	%r11, %r9	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:311:         p1 += p0 >> 65;
	xorl	%ebx, %ebx	# _533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:311:         p1 += p0 >> 65;
	vpextrq	$1, %xmm2, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:311:         p1 += p0 >> 65;
	movq	%r9, %rcx	# _533, _533
	shrq	%rcx	# _533
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:311:         p1 += p0 >> 65;
	addq	%rcx, %r10	# _533, p1
	adcq	%rbx, %r11	# _533, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:312:         p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:314:         p0 += (p1 >> 65) * 5;
	movq	%r11, %rcx	# p1, _534
	shrq	%rcx	# _534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:314:         p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _534, _535, _535
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:315:         p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:314:         p0 += (p1 >> 65) * 5;
	addq	%rcx, %r8	# _535, p0
	adcq	%rbx, %r9	# _535, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:315:         p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:317:         acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _536
	movq	%r9, %rcx	# _536, _536
	shrq	%rcx	# _536
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:317:         acc1 = p1 + (p0 >> 65);
	addq	%r10, %rcx	# p1_692, acc1
	adcq	%rdx, %rbx	# p1_692, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:318:         acc0 = p0 & mask65;
	andl	$1, %r9d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:263:     while (poly_len >= 16) {
	vmovq	%xmm1, %rdx	# _2703, _2703
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:320:         poly_data += 16;
	addq	$16, 184(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:263:     while (poly_len >= 16) {
	cmpq	%rdx, 184(%rsp)	# _2703, %sfp
	jne	.L11	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:388:     unsigned __int128 h_lo = h0 | (h1 << 65);
	xorl	%eax, %eax	# _537
	movq	%rcx, %rdx	# _537, _537
	xorl	%esi, %esi	# _1090
	xorl	%edi, %edi	# _1090
	addq	%rcx, %rdx	# _537, _537
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:388:     unsigned __int128 h_lo = h0 | (h1 << 65);
	orq	%r8, %rax	# acc0, h_lo
	orq	%r9, %rdx	# acc0, h_lo
	movq	%rax, %r8	# h_lo, tmp851
	movq	%rdx, %r9	# h_lo,
	addq	$5, %r8	#, tmp851
	adcq	$0, %r9	#,
	jc	.L27	#,
.L12:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:389:     unsigned __int128 h_hi = h1 >> 63;
	shrdq	$63, %rbx, %rcx	#, h_hi_642, h_hi_642
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:393:     uint32_t tc = (uint32_t)h_hi + (t < h_lo ? 1u : 0u);
	orq	%rdi, %rsi	# _1090, tmp966
	setne	%sil	#, _1215
	movzbl	%sil, %esi	# _1215, _1215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:393:     uint32_t tc = (uint32_t)h_hi + (t < h_lo ? 1u : 0u);
	addl	%esi, %ecx	# _1215, tc_644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:397:     if (tc >> 2) {
	shrl	$2, %ecx	#, tmp970
	je	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:404:     h_lo += poly_s;
	addq	%r8, 144(%rsp)	# tmp851, %sfp
	adcq	%r9, 152(%rsp)	#, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:398:         final_reduction_taken = 1;  // used for benching!!
	movl	$1, final_reduction_taken(%rip)	#, final_reduction_taken
.L10:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:406:     uint64_t tag_lo = (uint64_t)h_lo;
	movq	144(%rsp), %rsi	# %sfp, poly_s
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:410:     computed_tag[0]  = (uint8_t)(tag_lo & 0xff);
	xorl	%eax, %eax	# computed_tag
	xorl	%edx, %edx	# computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:406:     uint64_t tag_lo = (uint64_t)h_lo;
	movq	152(%rsp), %rdi	# %sfp, poly_s
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:413:     computed_tag[3]  = (uint8_t)((tag_lo >> 24) & 0xff);
	movabsq	$-4278190081, %r11	#, tmp869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:414:     computed_tag[4]  = (uint8_t)((tag_lo >> 32) & 0xff);
	movabsq	$-1095216660481, %r10	#, tmp876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:415:     computed_tag[5]  = (uint8_t)((tag_lo >> 40) & 0xff);
	movabsq	$-280375465082881, %r9	#, tmp883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:416:     computed_tag[6]  = (uint8_t)((tag_lo >> 48) & 0xff);
	movabsq	$-71776119061217281, %r8	#, tmp890
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:406:     uint64_t tag_lo = (uint64_t)h_lo;
	movq	%rsi, %rbx	# poly_s, tag_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:410:     computed_tag[0]  = (uint8_t)(tag_lo & 0xff);
	movb	%sil, %al	# poly_s, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:407:     uint64_t tag_hi = (uint64_t)(h_lo >> 64);
	movq	%rdi, %rcx	# poly_s, _540
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:412:     computed_tag[2]  = (uint8_t)((tag_lo >> 16) & 0xff);
	movq	%rsi, %rdi	# tag_lo, tmp860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:411:     computed_tag[1]  = (uint8_t)((tag_lo >> 8) & 0xff);
	movb	%bh, %ah	# tag_lo, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:412:     computed_tag[2]  = (uint8_t)((tag_lo >> 16) & 0xff);
	andl	$16711680, %edi	#, tmp860
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:419:     computed_tag[8]  = (uint8_t)(tag_hi & 0xff);
	movb	%cl, %dl	# _540, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:412:     computed_tag[2]  = (uint8_t)((tag_lo >> 16) & 0xff);
	movq	%rax, %rsi	# computed_tag, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:420:     computed_tag[9]  = (uint8_t)((tag_hi >> 8) & 0xff);
	movb	%ch, %dh	# _540, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:412:     computed_tag[2]  = (uint8_t)((tag_lo >> 16) & 0xff);
	andq	$-16711681, %rsi	#, tmp862
	orq	%rdi, %rsi	# tmp860, tmp863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:413:     computed_tag[3]  = (uint8_t)((tag_lo >> 24) & 0xff);
	movq	%rbx, %rdi	# tag_lo, tmp866
	andl	$4278190080, %edi	#, tmp866
	andq	%r11, %rsi	# tmp869, tmp868
	orq	%rdi, %rsi	# tmp866, tmp870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:414:     computed_tag[4]  = (uint8_t)((tag_lo >> 32) & 0xff);
	movabsq	$1095216660480, %rdi	#, _548
	andq	%rbx, %rdi	# tag_lo, tmp873
	andq	%r10, %rsi	# tmp876, tmp875
	orq	%rdi, %rsi	# tmp873, tmp877
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:415:     computed_tag[5]  = (uint8_t)((tag_lo >> 40) & 0xff);
	movabsq	$280375465082880, %rdi	#, _550
	andq	%rbx, %rdi	# tag_lo, tmp880
	andq	%r9, %rsi	# tmp883, tmp882
	orq	%rdi, %rsi	# tmp880, tmp884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:416:     computed_tag[6]  = (uint8_t)((tag_lo >> 48) & 0xff);
	movabsq	$71776119061217280, %rdi	#, _552
	andq	%rbx, %rdi	# tag_lo, tmp887
	andq	%r8, %rsi	# tmp890, tmp889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:417:     computed_tag[7]  = (uint8_t)((tag_lo >> 56) & 0xff);
	shrq	$56, %rbx	#, _554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:416:     computed_tag[6]  = (uint8_t)((tag_lo >> 48) & 0xff);
	orq	%rdi, %rsi	# tmp887, tmp891
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:417:     computed_tag[7]  = (uint8_t)((tag_lo >> 56) & 0xff);
	salq	$56, %rbx	#, tmp894
	movabsq	$72057594037927935, %rdi	#, tmp897
	andq	%rdi, %rsi	# tmp897, tmp896
	orq	%rbx, %rsi	# tmp894, tmp898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:421:     computed_tag[10] = (uint8_t)((tag_hi >> 16) & 0xff);
	movq	%rcx, %rbx	# _540, tmp902
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:417:     computed_tag[7]  = (uint8_t)((tag_lo >> 56) & 0xff);
	movq	%rsi, %rax	# tmp898, computed_tag
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:421:     computed_tag[10] = (uint8_t)((tag_hi >> 16) & 0xff);
	movq	%rdx, %rsi	# computed_tag, tmp903
	andl	$16711680, %ebx	#, tmp902
	andq	$-16711681, %rsi	#, tmp904
	orq	%rbx, %rsi	# tmp902, tmp905
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:422:     computed_tag[11] = (uint8_t)((tag_hi >> 24) & 0xff);
	movq	%rcx, %rbx	# _540, tmp908
	andl	$4278190080, %ebx	#, tmp908
	andq	%r11, %rsi	# tmp869, tmp910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:423:     computed_tag[12] = (uint8_t)((tag_hi >> 32) & 0xff);
	movabsq	$1095216660480, %r11	#, _563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:422:     computed_tag[11] = (uint8_t)((tag_hi >> 24) & 0xff);
	orq	%rbx, %rsi	# tmp908, tmp912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:423:     computed_tag[12] = (uint8_t)((tag_hi >> 32) & 0xff);
	andq	%rcx, %r11	# _540, tmp915
	andq	%r10, %rsi	# tmp876, tmp917
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:424:     computed_tag[13] = (uint8_t)((tag_hi >> 40) & 0xff);
	movabsq	$280375465082880, %r10	#, _565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:423:     computed_tag[12] = (uint8_t)((tag_hi >> 32) & 0xff);
	orq	%r11, %rsi	# tmp915, tmp919
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:424:     computed_tag[13] = (uint8_t)((tag_hi >> 40) & 0xff);
	andq	%rcx, %r10	# _540, tmp922
	andq	%r9, %rsi	# tmp883, tmp924
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:425:     computed_tag[14] = (uint8_t)((tag_hi >> 48) & 0xff);
	movabsq	$71776119061217280, %r9	#, _567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:424:     computed_tag[13] = (uint8_t)((tag_hi >> 40) & 0xff);
	orq	%r10, %rsi	# tmp922, tmp926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:425:     computed_tag[14] = (uint8_t)((tag_hi >> 48) & 0xff);
	andq	%rcx, %r9	# _540, tmp929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:426:     computed_tag[15] = (uint8_t)((tag_hi >> 56) & 0xff);
	shrq	$56, %rcx	#, _569
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:425:     computed_tag[14] = (uint8_t)((tag_hi >> 48) & 0xff);
	andq	%r8, %rsi	# tmp890, tmp931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:426:     computed_tag[15] = (uint8_t)((tag_hi >> 56) & 0xff);
	salq	$56, %rcx	#, tmp936
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:425:     computed_tag[14] = (uint8_t)((tag_hi >> 48) & 0xff);
	orq	%r9, %rsi	# tmp929, tmp933
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:426:     computed_tag[15] = (uint8_t)((tag_hi >> 56) & 0xff);
	andq	%rdi, %rsi	# tmp897, tmp938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:428:     memcpy(out + ptxt_size, computed_tag, 16);
	movq	40(%rsp), %rdi	# %sfp, out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:426:     computed_tag[15] = (uint8_t)((tag_hi >> 56) & 0xff);
	orq	%rsi, %rcx	# tmp938, tmp940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:428:     memcpy(out + ptxt_size, computed_tag, 16);
	movq	88(%rsp), %rsi	# %sfp, ptxt_size
	movq	%rax, (%rdi,%rsi)	# computed_tag, MEM <uint128_t> [(char * {ref-all})_571]
	movq	%rcx, 8(%rdi,%rsi)	# tmp940, MEM <uint128_t> [(char * {ref-all})_571]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:430:     free(mac_data);
	movq	176(%rsp), %rdi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:431: }
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:430:     free(mac_data);
	jmp	free@PLT	#
.L26:
	.cfi_restore_state
	movq	40(%rsp), %rax	# %sfp, out
	addq	%rax, %rsi	# out, _14
.L7:
	movq	104(%rsp), %rbx	# %sfp, offset
	vmovq	%xmm1, %rdi	# plaintext, plaintext
	leaq	320(%rsp), %rcx	#, ivtmp.125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:172:         for (size_t i = 0; i < block_size; ++i) {
	xorl	%eax, %eax	# i
	leaq	(%rdi,%rbx), %r8	#, _229
	.p2align 5
	.p2align 4
	.p2align 3
.L9:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:173:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movzbl	(%r8,%rax), %edi	# MEM[(const uint8_t *)_229 + i_185 * 1], MEM[(const uint8_t *)_229 + i_185 * 1]
	xorb	(%rcx), %dil	# MEM[(unsigned char *)_230], _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:172:         for (size_t i = 0; i < block_size; ++i) {
	addq	$1, %rcx	#, ivtmp.125
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:173:             out[offset + i] = plaintext[offset + i] ^ keystream[i];
	movb	%dil, (%rsi,%rax)	# _193, MEM[(uint8_t *)_14 + i_185 * 1]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:172:         for (size_t i = 0; i < block_size; ++i) {
	addq	$1, %rax	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:172:         for (size_t i = 0; i < block_size; ++i) {
	cmpq	%rax, %rdx	# i, block_size
	jne	.L9	#,
	jmp	.L6	#
.L28:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/1_Inlined.c:404:     h_lo += poly_s;
	addq	%rax, 144(%rsp)	# h_lo, %sfp
	adcq	%rdx, 152(%rsp)	# h_lo, %sfp
	jmp	.L10	#
.L27:
	movl	$1, %esi	#, _1090
	jmp	.L12	#
	.cfi_endproc
.LFE22:
	.size	chacha20_poly1305_aead_inlined, .-chacha20_poly1305_aead_inlined
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1634760805
	.long	857760878
	.long	2036477234
	.long	1797285236
	.align 16
.LC1:
	.value	0
	.value	2
	.value	4
	.value	6
	.value	8
	.value	10
	.value	12
	.value	14
	.align 16
.LC3:
	.long	16
	.long	24
	.long	16
	.long	24
	.align 16
.LC4:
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
