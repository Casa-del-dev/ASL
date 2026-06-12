	.file	"OpenSSL.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_openssl
	.type	chacha20_poly1305_aead_openssl, @function
chacha20_poly1305_aead_openssl:
.LFB326:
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
	movq	%r8, %r13	# aad_len, aad_len
	pushq	%r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%r9, %r12	# ptxt_size, ptxt_size
	pushq	%rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp	#,
	.cfi_def_cfa_offset 96
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:12: ) {
	movq	96(%rsp), %rbp	# out, out
	movq	%rdi, (%rsp)	# plaintext, %sfp
	movq	%rcx, 8(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:13:     EVP_CIPHER_CTX *ctx = EVP_CIPHER_CTX_new();
	call	EVP_CIPHER_CTX_new@PLT	#
	movq	%rax, %rbx	#, ctx
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:18:     EVP_EncryptInit_ex(ctx, EVP_chacha20_poly1305(), NULL, key, nonce);
	call	EVP_chacha20_poly1305@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:18:     EVP_EncryptInit_ex(ctx, EVP_chacha20_poly1305(), NULL, key, nonce);
	movq	%r15, %r8	# nonce,
	movq	%r14, %rcx	# key,
	movq	%rbx, %rdi	# ctx,
	xorl	%edx, %edx	#
	movq	%rax, %rsi	# _1,
	call	EVP_EncryptInit_ex@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:21:     EVP_EncryptUpdate(ctx, NULL, &len, aad, aad_len);
	movq	8(%rsp), %rcx	# %sfp,
	movl	%r13d, %r8d	# aad_len,
	movq	%rbx, %rdi	# ctx,
	leaq	28(%rsp), %rdx	#,
	xorl	%esi, %esi	#
	call	EVP_EncryptUpdate@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:24:     EVP_EncryptUpdate(ctx, out, &len, plaintext, ptxt_size);
	movq	(%rsp), %rcx	# %sfp,
	movl	%r12d, %r8d	# ptxt_size,
	movq	%rbp, %rsi	# out,
	leaq	28(%rsp), %rdx	#,
	movq	%rbx, %rdi	# ctx,
	call	EVP_EncryptUpdate@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:28:     EVP_EncryptFinal_ex(ctx, out + ciphertext_len, &len);
	movslq	28(%rsp), %rsi	# len, _4
	leaq	28(%rsp), %rdx	#,
	movq	%rbx, %rdi	# ctx,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:28:     EVP_EncryptFinal_ex(ctx, out + ciphertext_len, &len);
	addq	%rbp, %rsi	# out, _5
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:28:     EVP_EncryptFinal_ex(ctx, out + ciphertext_len, &len);
	call	EVP_EncryptFinal_ex@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:32:     EVP_CIPHER_CTX_ctrl(ctx, EVP_CTRL_AEAD_GET_TAG, 16, out + ptxt_size);
	leaq	0(%rbp,%r12), %rcx	#, _6
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:32:     EVP_CIPHER_CTX_ctrl(ctx, EVP_CTRL_AEAD_GET_TAG, 16, out + ptxt_size);
	movq	%rbx, %rdi	# ctx,
	movl	$16, %edx	#,
	movl	$16, %esi	#,
	call	EVP_CIPHER_CTX_ctrl@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:35:     EVP_CIPHER_CTX_free(ctx);
	movq	%rbx, %rdi	# ctx,
	call	EVP_CIPHER_CTX_free@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/OpenSSL.c:36: }
	addq	$40, %rsp	#,
	.cfi_def_cfa_offset 56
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
.LFE326:
	.size	chacha20_poly1305_aead_openssl, .-chacha20_poly1305_aead_openssl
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
