	.file	"0_Baseline.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly350_aead_baseline
	.type	chacha20_poly350_aead_baseline, @function
chacha20_poly350_aead_baseline:
.LFB22:
	.cfi_startproc
	endbr64	
	pushq	%r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15	# key, key
	pushq	%r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:23:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	leaq	15(%r12), %rbx	#, _2
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:23:     size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
	andq	$-16, %rbx	#, ptxt_padded_len_20
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:11: ) {
	subq	$168, %rsp	#,
	.cfi_def_cfa_offset 224
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:11: ) {
	movq	%rdi, 8(%rsp)	# plaintext, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:15:     chacha20_baseline_init(&ctx_key, key, nonce, 0);
	leaq	96(%rsp), %rdi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:11: ) {
	movq	224(%rsp), %rbp	# out, out
	movq	%rcx, 16(%rsp)	# aad, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:15:     chacha20_baseline_init(&ctx_key, key, nonce, 0);
	xorl	%ecx, %ecx	#
	movq	%rdx, 24(%rsp)	# nonce, %sfp
	call	chacha20_baseline_init@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:16:     chacha20_block(&ctx_key, encrypted_nonce);
	leaq	32(%rsp), %rsi	#,
	leaq	96(%rsp), %rdi	#,
	call	chacha20_block@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:19:     chacha20_baseline(plaintext, key, nonce, ptxt_size, out);
	movq	24(%rsp), %rdx	# %sfp, nonce
	movq	%rbp, %r8	# out,
	movq	%r12, %rcx	# ptxt_size,
	movq	8(%rsp), %rdi	# %sfp,
	movq	%r15, %rsi	# key,
	call	chacha20_baseline@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:22:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	leaq	15(%r13), %rcx	#, _1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:25:     uint8_t *mac_data = calloc(1, mac_data_len);
	movl	$1, %edi	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:22:     size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
	andq	$-16, %rcx	#, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:24:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	addq	%rcx, %rbx	# aad_padded_len, _3
	movq	%rcx, 24(%rsp)	# aad_padded_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:24:     size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
	leaq	16(%rbx), %r8	#, mac_data_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:25:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%r8, %rsi	# mac_data_len,
	movq	%r8, 8(%rsp)	# mac_data_len, %sfp
	call	calloc@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:27:     memcpy(mac_data, aad, aad_len);
	movq	16(%rsp), %rsi	# %sfp,
	movq	%r13, %rdx	# aad_len,
	movq	%rax, %rdi	# tmp143,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:25:     uint8_t *mac_data = calloc(1, mac_data_len);
	movq	%rax, %r15	#, tmp143
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:27:     memcpy(mac_data, aad, aad_len);
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:28:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	24(%rsp), %rcx	# %sfp, aad_padded_len
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:28:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	movq	%r12, %rdx	# ptxt_size,
	movq	%rbp, %rsi	# out,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:28:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	leaq	(%r15,%rcx), %rdi	#, _4
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:28:     memcpy(mac_data + aad_padded_len, out, ptxt_size);
	call	memcpy@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:29:     memcpy(&mac_data[aad_padded_len + ptxt_padded_len], &aad_len, 8);
	movq	%r13, (%r15,%rbx)	# aad_len, MEM <unsigned long> [(char * {ref-all})_5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:33:     poly350_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	movq	8(%rsp), %rdx	# %sfp,
	leaq	0(%rbp,%r12), %rcx	#, _8
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:30:     memcpy(&mac_data[aad_padded_len + ptxt_padded_len + 8], &ptxt_size, 8);
	movq	%r12, 8(%r15,%rbx)	# ptxt_size, MEM <unsigned long> [(char * {ref-all})_7]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:33:     poly350_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
	movq	%r15, %rdi	# tmp143,
	leaq	32(%rsp), %rsi	#,
	call	poly350_baseline@PLT	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:35: }
	addq	$168, %rsp	#,
	.cfi_def_cfa_offset 56
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:34:     free(mac_data);
	movq	%r15, %rdi	# tmp143,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:35: }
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
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly350/0_Baseline.c:34:     free(mac_data);
	jmp	free@PLT	#
	.cfi_endproc
.LFE22:
	.size	chacha20_poly350_aead_baseline, .-chacha20_poly350_aead_baseline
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
