	.file	"0_Baseline.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_baseline
	.type	chacha20_poly1305_aead_baseline, @function
chacha20_poly1305_aead_baseline:
.LFB23:
	.cfi_startproc
	endbr64	
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdx, %r15	# nonce, nonce
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14	# key, key
	pushq	%r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r9, %rbp	# ptxt_size, ptxt_size
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%r8, %rbx	# aad_len, aad_len
	subq	$184, %rsp	#,
	.cfi_def_cfa_offset 240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:22: ) {
	movq	%rdi, 8(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:26:     chacha20_baseline_init(&ctx_key, key, nonce, 0);
	leaq	112(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:22: ) {
	movq	240(%rsp), %r13	# out, out
	movq	%rcx, 16(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:26:     chacha20_baseline_init(&ctx_key, key, nonce, 0);
	xorl	%ecx, %ecx	#
	call	chacha20_baseline_init@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:27:     chacha20_block(&ctx_key, encrypted_nonce);
	leaq	48(%rsp), %rax	#, tmp259
	leaq	112(%rsp), %rdi	#,
	movq	%rax, %rsi	# tmp259,
	movq	%rax, (%rsp)	# tmp259, %sfp
	call	chacha20_block@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:30:     chacha20_baseline(plaintext, key, nonce, ptxt_size, out);
	movq	8(%rsp), %rdi	# %sfp,
	movq	%r13, %r8	# out,
	movq	%r15, %rdx	# nonce,
	movq	%rbp, %rcx	# ptxt_size,
	movq	%r14, %rsi	# key,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:34:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	leaq	15(%rbp), %r14	#, _2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:30:     chacha20_baseline(plaintext, key, nonce, ptxt_size, out);
	call	chacha20_baseline@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:33:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	leaq	15(%rbx), %rcx	#, _1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:34:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	andq	$-16, %r14	#, ptxt_padded_len_20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:36:     uint8_t *mac_data = calloc(1, mac_data_len);
	movl	$1, %edi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:33:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	andq	$-16, %rcx	#, _1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:35:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	addq	%rcx, %r14	# aad_padded_len, _3
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:33:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	movq	%rcx, %r15	# _1, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:35:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	leaq	16(%r14), %rax	#, mac_data_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:36:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %rsi	# mac_data_len,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:35:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	movq	%rax, 8(%rsp)	# mac_data_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:36:     uint8_t *mac_data = calloc(1, mac_data_len);
	call	calloc@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:38:     memcpy(mac_data, aad, aad_len);
	movq	16(%rsp), %rsi	# %sfp,
	movq	%rbx, %rdx	# aad_len,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:36:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %r12	#, tmp240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:38:     memcpy(mac_data, aad, aad_len);
	movq	%rax, %rdi	# tmp240,
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:39:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	leaq	(%r12,%r15), %rdi	#, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:39:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	%rbp, %rdx	# ptxt_size,
	movq	%r13, %rsi	# out,
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:9:     p[5] = (x >> 40) & 0xFF;
	movq	%rbx, %rax	# aad_len, _55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:6:     p[2] = (x >> 16) & 0xFF;
	movq	%rbx, %rsi	# aad_len, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:8:     p[4] = (x >> 32) & 0xFF;
	movq	%rbx, %rdx	# aad_len, _53
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:9:     p[5] = (x >> 40) & 0xFF;
	shrq	$40, %rax	#, _55
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:6:     p[2] = (x >> 16) & 0xFF;
	movq	%rbp, %r9	# ptxt_size, _34
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:10:     p[6] = (x >> 48) & 0xFF;
	movq	%rbp, %rcx	# ptxt_size, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:5:     p[1] = (x >> 8) & 0xFF;
	movq	%rbx, %r15	# aad_len, _47
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:9:     p[5] = (x >> 40) & 0xFF;
	movq	%rax, 16(%rsp)	# _55, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:10:     p[6] = (x >> 48) & 0xFF;
	movq	%rbx, %rax	# aad_len, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:6:     p[2] = (x >> 16) & 0xFF;
	shrq	$16, %rsi	#, _49
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:7:     p[3] = (x >> 24) & 0xFF;
	movq	%rbx, %r11	# aad_len, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:10:     p[6] = (x >> 48) & 0xFF;
	shrq	$48, %rax	#, _57
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:8:     p[4] = (x >> 32) & 0xFF;
	shrq	$32, %rdx	#, _53
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:7:     p[3] = (x >> 24) & 0xFF;
	movq	%rbp, %r8	# ptxt_size, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:9:     p[5] = (x >> 40) & 0xFF;
	movq	%rbp, %r10	# ptxt_size, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:10:     p[6] = (x >> 48) & 0xFF;
	movq	%rax, 24(%rsp)	# _57, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:11:     p[7] = (x >> 56) & 0xFF;
	movq	%rbx, %rax	# aad_len, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:6:     p[2] = (x >> 16) & 0xFF;
	shrq	$16, %r9	#, _34
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:11:     p[7] = (x >> 56) & 0xFF;
	movq	%rbp, %rdi	# ptxt_size, _44
	shrq	$56, %rax	#, _59
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:10:     p[6] = (x >> 48) & 0xFF;
	shrq	$48, %rcx	#, _42
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vmovd	24(%rsp), %xmm6	# %sfp, tmp195
	vmovd	%ebx, %xmm0	# aad_len, tmp180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:11:     p[7] = (x >> 56) & 0xFF;
	movq	%rax, 32(%rsp)	# _59, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:5:     p[1] = (x >> 8) & 0xFF;
	shrq	$8, %r15	#, _47
	movq	%rbp, %rax	# ptxt_size, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:7:     p[3] = (x >> 24) & 0xFF;
	shrq	$24, %r11	#, _51
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:5:     p[1] = (x >> 8) & 0xFF;
	shrq	$8, %rax	#, _32
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vpinsrb	$1, 32(%rsp), %xmm6, %xmm6	#, %sfp, tmp195, tmp196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:7:     p[3] = (x >> 24) & 0xFF;
	shrq	$24, %r8	#, _36
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vmovd	%esi, %xmm7	# _49, tmp185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:5:     p[1] = (x >> 8) & 0xFF;
	movq	%rax, 40(%rsp)	# _32, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:8:     p[4] = (x >> 32) & 0xFF;
	movq	%rbp, %rax	# ptxt_size, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:9:     p[5] = (x >> 40) & 0xFF;
	shrq	$40, %r10	#, _40
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vmovd	%edx, %xmm3	# _53, tmp190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:8:     p[4] = (x >> 32) & 0xFF;
	shrq	$32, %rax	#, _38
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:11:     p[7] = (x >> 56) & 0xFF;
	shrq	$56, %rdi	#, _44
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:44:     poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	movq	(%rsp), %rsi	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vpinsrb	$1, 16(%rsp), %xmm3, %xmm3	#, %sfp, tmp190, tmp191
	vmovd	%ebp, %xmm1	# ptxt_size, tmp200
	vmovd	%r9d, %xmm5	# _34, tmp205
	vpinsrb	$1, 40(%rsp), %xmm1, %xmm1	#, %sfp, tmp200, tmp201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:44:     poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	movq	8(%rsp), %rdx	# %sfp,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vmovd	%eax, %xmm2	# _38, tmp210
	vmovd	%ecx, %xmm4	# _42, tmp215
	vpinsrb	$1, %r15d, %xmm0, %xmm0	#, _47, tmp180, tmp181
	vpinsrb	$1, %edi, %xmm4, %xmm4	#, _44, tmp215, tmp216
	vpinsrb	$1, %r11d, %xmm7, %xmm7	#, _51, tmp185, tmp186
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:44:     poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	movq	%r12, %rdi	# tmp240,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vpinsrb	$1, %r8d, %xmm5, %xmm5	#, _36, tmp205, tmp206
	vpinsrb	$1, %r10d, %xmm2, %xmm2	#, _40, tmp210, tmp211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:44:     poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	leaq	0(%r13,%rbp), %rcx	#, _8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:4:     p[0] = x & 0xFF;
	vpunpcklwd	%xmm7, %xmm0, %xmm0	# tmp186, tmp181, tmp219
	vpunpcklwd	%xmm6, %xmm3, %xmm3	# tmp196, tmp191, tmp221
	vpunpcklwd	%xmm5, %xmm1, %xmm1	# tmp206, tmp201, tmp223
	vpunpcklwd	%xmm4, %xmm2, %xmm2	# tmp216, tmp211, tmp225
	vpunpckldq	%xmm3, %xmm0, %xmm0	# tmp221, tmp219, tmp227
	vpunpckldq	%xmm2, %xmm1, %xmm1	# tmp225, tmp223, tmp229
	vpunpcklqdq	%xmm1, %xmm0, %xmm0	# tmp229, tmp227, tmp231
	vmovdqu8	%xmm0, (%r12,%r14)	# tmp231, MEM <vector(16) unsigned char> [(uint8_t *)_5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:44:     poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	call	poly1305_baseline@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:46: }
	addq	$184, %rsp	#,
	.cfi_def_cfa_offset 56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:45:     free(mac_data);
	movq	%r12, %rdi	# tmp240,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:46: }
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/0_Baseline.c:45:     free(mac_data);
	jmp	free@PLT	#
	.cfi_endproc
.LFE23:
	.size	chacha20_poly1305_aead_baseline, .-chacha20_poly1305_aead_baseline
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
