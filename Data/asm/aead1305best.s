	.file	"Best.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx512f -mavx512vl -mavx512bw -mavx512dq -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_poly1305_aead_best
	.type	chacha20_poly1305_aead_best, @function
chacha20_poly1305_aead_best:
.LFB7295:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rax	# plaintext, plaintext
	movq	%rsi, %rdi	# key, key
	movq	%rdx, %r10	# nonce, nonce
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:18:     const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;
	leaq	31(%r9), %rsi	#, _1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:7: void chacha20_poly1305_aead_best(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	movq	%rcx, %r14	# aad, aad
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	andq	$-64, %rsp	#,
	subq	$960, %rsp	#,
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	8(%rdi), %ymm7	# MEM[(const uint32_t *)key_284 + 8B], _400
	vpbroadcastd	12(%rdi), %ymm11	# MEM[(const uint32_t *)key_284 + 12B], _402
	vpbroadcastd	(%rdx), %ymm4	# MEM[(const uint32_t *)nonce_286], _412
	vpbroadcastd	20(%rdi), %ymm5	# MEM[(const uint32_t *)key_284 + 20B], _406
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:7: void chacha20_poly1305_aead_best(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%r8, 800(%rsp)	# aad_len, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:18:     const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;
	movq	%rsi, %r8	# _1, padded_size
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	24(%rdi), %ymm9	# MEM[(const uint32_t *)key_284 + 24B], _408
	vpbroadcastd	28(%rdi), %ymm13	# MEM[(const uint32_t *)key_284 + 28B], _410
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:7: void chacha20_poly1305_aead_best(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
	movq	%r9, 808(%rsp)	# ptxt_size, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:18:     const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;
	andq	$-32, %r8	#, padded_size
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	(%rdi), %ymm24	# MEM[(const uint32_t *)key_284], _396
	vpbroadcastd	4(%rdi), %ymm31	# MEM[(const uint32_t *)key_284 + 4B], _398
	vmovdqa	%ymm7, 704(%rsp)	# _400, %sfp
	vpbroadcastd	16(%rdi), %ymm26	# MEM[(const uint32_t *)key_284 + 16B], _404
	vmovdqa	%ymm11, 672(%rsp)	# _402, %sfp
	vmovdqa	%ymm5, 640(%rsp)	# _406, %sfp
	vmovdqa	%ymm9, 608(%rsp)	# _408, %sfp
	vmovdqa	%ymm13, 576(%rsp)	# _410, %sfp
	vmovdqa	%ymm4, 544(%rsp)	# _412, %sfp
	vpbroadcastd	4(%rdx), %ymm12	# MEM[(const uint32_t *)nonce_286 + 4B], _414
	vpbroadcastd	8(%rdx), %ymm10	# MEM[(const uint32_t *)nonce_286 + 8B], _416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$1634760805, %edx	#, tmp6434
	vpbroadcastd	%edx, %ymm6	# tmp6434, tmp6433
	movl	$857760878, %edx	#, tmp6437
	vmovdqa	%ymm6, 288(%rsp)	# tmp6433, %sfp
	vpaddd	%ymm6, %ymm24, %ymm19	# tmp6433, _396, _418
	vpbroadcastd	%edx, %ymm6	# tmp6437, tmp6436
	movl	$2036477234, %edx	#, tmp6440
	vmovdqa	%ymm6, 256(%rsp)	# tmp6436, %sfp
	vpaddd	%ymm6, %ymm31, %ymm1	# tmp6436, _398, _421
	vpbroadcastd	%edx, %ymm6	# tmp6440, tmp6439
	movl	$1797285236, %edx	#, tmp6443
	vpbroadcastd	%edx, %ymm3	# tmp6443, tmp6442
	vmovdqa	%ymm6, 224(%rsp)	# tmp6439, %sfp
	vpaddd	%ymm7, %ymm6, %ymm6	# _400, tmp6439, _424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm12, 768(%rsp)	# _414, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm3, %ymm8	# _402, tmp6442, _427
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm10, 736(%rsp)	# _416, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm3, 192(%rsp)	# tmp6442, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	andq	$-512, %rsi	#, full_size
	je	.L33	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa64	.LC6(%rip), %ymm17	#, tmp9079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm1, %ymm3	# _412, _421, _3876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$8, %r9d	#, tmp7502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:53:     size_t i = 0;
	xorl	%ecx, %ecx	# i
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa64	.LC7(%rip), %ymm16	#, tmp9080
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:16:     __m256i * restrict curr_out = (__m256i *)out;
	movq	16(%rbp), %rdx	# out, curr_out
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm1, 64(%rsp)	# _421, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm3, %ymm3	# tmp9079, _3876, tmp6445
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm6, 32(%rsp)	# _424, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:32:     __m256i x12_base = _mm256_setr_epi32(1, 2, 3, 4, 5, 6, 7, 8);
	vmovdqa64	.LC0(%rip), %ymm18	#, x12_base
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm3, %ymm4	# _406, tmp6445, _3884
	vmovdqa	%ymm8, (%rsp)	# _427, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm31, %ymm0	# _3884, _398, _3890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm5	#, _3890, tmp6448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm2	#, _3890, tmp6449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm5, %ymm2, %ymm2	# tmp6448, tmp6449, _3896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm1, %ymm25	# _3896, _421, _3902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm25, %ymm3, %ymm0	# _3902, tmp6445, _3908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm0, %ymm0	# tmp9080, _3908, tmp6451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm5	# tmp6451, _3884, _3916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm6, %ymm4	# _414, _424, _3942
	vpxorq	%ymm5, %ymm2, %ymm2	# _3916, _3896, _3922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _3942, tmp6457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm5, 480(%rsp)	# _3916, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm3	#, _3922, tmp6454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3922, tmp6455
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm4, %ymm5	# _408, tmp6457, _3950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm2, %ymm22	# tmp6454, tmp6455, _3928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm5, %ymm2	# _400, _3950, _3956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm3	#, _3956, tmp6460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3956, tmp6461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm2, %ymm2	# tmp6460, tmp6461, _3962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm6, %ymm3	# _3962, _424, _3968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm4, %ymm4	# _3968, tmp6457, _3974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm7	# tmp9080, _3974, tmp6463
	vmovdqa	%ymm7, 160(%rsp)	# tmp6463, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm5, %ymm7	# tmp6463, _3950, _3982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm8, %ymm5	# _416, _427, _4008
	vpxorq	%ymm7, %ymm2, %ymm2	# _3982, _3962, _3988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _4008, tmp6469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, 448(%rsp)	# _3982, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm4	#, _3988, tmp6466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3988, tmp6467
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm2, %ymm9	# tmp6466, tmp6467, _3994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm4	# _410, tmp6469, _4016
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm4, %ymm2	# _402, _4016, _4022
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm25, %ymm25	# _3994, _3902, _3594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm9, 416(%rsp)	# _3994, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm7	#, _4022, tmp6472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4022, tmp6473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm2, %ymm2	# tmp6472, tmp6473, _4028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm7	# _4028, _427, _4034
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm5, %ymm5	# _4034, tmp6469, _4040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, 384(%rsp)	# _4034, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm7	# tmp9080, _4040, tmp6475
	vmovdqa	%ymm7, 128(%rsp)	# tmp6475, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm4, %ymm7	# tmp6475, _4016, _4048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm2, %ymm2	# _4048, _4028, _4054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, 352(%rsp)	# _4048, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm4	#, _4054, tmp6478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4054, tmp6479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm2, %ymm7	# tmp6478, tmp6479, _4060
	vmovdqa	%ymm7, 320(%rsp)	# _4060, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm3, %ymm7	# _4060, _3968, _3666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm0, %ymm0	# _3666, tmp6451, _3672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, 512(%rsp)	# _3666, %sfp
	vpbroadcastd	%r9d, %ymm7	# tmp7502, tmp7501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm0, %ymm21	# tmp9079, _3672, tmp6481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, 96(%rsp)	# tmp7501, %sfp
	.p2align 4
	.p2align 3
.L3:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm19, %ymm18, %ymm1	# _418, x12_base, _3810
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %rcx	#, i
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %rdx	#, curr_out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %rax	#, plaintext
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm1, %ymm1	# tmp9079, _3810, tmp6484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm26, %ymm8	# tmp6484, _404, _3818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm24, %ymm0	# _3818, _396, _3824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm2	#, _3824, tmp6487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3824, tmp6488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm0, %ymm0	# tmp6487, tmp6488, _3830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm19, %ymm10	# _3830, _418, _3836
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm1, %ymm1	# _3836, tmp6484, _3842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm22, %ymm10, %ymm10	# _3928, _3836, _3522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	128(%rsp), %ymm10, %ymm3	# %sfp, _3522, _3528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm1, %ymm2	# tmp9080, _3842, tmp6490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp6490, _3818, _3850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm3, %ymm3	# tmp9079, _3528, tmp6496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	448(%rsp), %ymm3, %ymm9	# %sfp, tmp6496, _3536
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _3850, _3830, _3856
	vpxorq	%ymm2, %ymm25, %ymm2	# tmp6490, _3594, _3600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm21, %ymm8, %ymm8	# tmp6481, _3850, _3680
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _3856, tmp6493
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3856, tmp6494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm0, %ymm0	# tmp6493, tmp6494, _3862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm22, %ymm1	# _3536, _3928, _3542
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	384(%rsp), %ymm0, %ymm14	# %sfp, _3862, _3738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm4	#, _3542, tmp6499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _3542, tmp6500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm1, %ymm1	# tmp6499, tmp6500, _3548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _3548, _3522, _3554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm3, %ymm3	# _3554, tmp6496, _3560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm6	# tmp9080, _3560, tmp6502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6502, _3536, _3568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _3568, _3548, _3574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm3	#, _3574, tmp6505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _3574, tmp6506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm1, %ymm1	# tmp6505, tmp6506, _3580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm2, %ymm3	# tmp9079, _3600, tmp6508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	352(%rsp), %ymm3, %ymm12	# %sfp, tmp6508, _3608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	416(%rsp), %ymm12, %ymm2	# %sfp, _3608, _3614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm4	#, _3614, tmp6511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3614, tmp6512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm2, %ymm2	# tmp6511, tmp6512, _3620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm25, %ymm15	# _3620, _3594, _3626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm3, %ymm3	# _3626, tmp6508, _3632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _3580, _3626, _8754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm4	# tmp9080, _3632, tmp6514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6514, _3608, _3640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _3640, _3620, _3646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm3	#, _3646, tmp6517
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3646, tmp6518
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm2, %ymm2	# tmp6517, tmp6518, _3652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	320(%rsp), %ymm8, %ymm3	# %sfp, _3680, _3686
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm5	#, _3686, tmp6520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3686, tmp6521
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm5, %ymm3, %ymm3	# tmp6520, tmp6521, _3692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	512(%rsp), %ymm3, %ymm11	# %sfp, _3692, _3698
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm21, %ymm7	# _3698, tmp6481, _3704
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _3652, _3698, _8826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _3704, tmp6523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6523, _3680, _3712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _8754, tmp6523, _8760
	vpxorq	%ymm8, %ymm3, %ymm3	# _3712, _3692, _3718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _8760, tmp6553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm5	#, _3718, tmp6526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3718, tmp6527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm5, %ymm3, %ymm3	# tmp6526, tmp6527, _3724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	160(%rsp), %ymm14, %ymm5	# %sfp, _3738, _3744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _3744, tmp6529
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	480(%rsp), %ymm5, %ymm13	# %sfp, tmp6529, _3752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _3752, _3862, _3758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _3758, tmp6532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3758, tmp6533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6532, tmp6533, _3764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _3764, _3738, _3770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _3770, tmp6529, _3776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _3724, _3770, _8898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _3776, tmp6535
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _8898, tmp6502, _8904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6535, _3752, _3784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _8826, tmp6535, _8832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _8904, tmp6577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _3784, _3764, _3790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6553, _3784, _8768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _8832, tmp6565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _3790, tmp6538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3790, tmp6539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _8768, _3580, _8774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6538, tmp6539, _3796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6565, _3568, _8840
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6577, _3640, _8912
	vpaddd	%ymm0, %ymm10, %ymm10	# _3796, _3554, _8682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _8840, _3652, _8846
	vpxorq	%ymm12, %ymm3, %ymm3	# _8912, _3724, _8918
	vpxorq	%ymm10, %ymm4, %ymm4	# _8682, tmp6514, _8688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _8688, tmp6541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6541, _3712, _8696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _8696, _3796, _8702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _8702, tmp6544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _8702, tmp6545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6544, tmp6545, _8708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _8708, _8682, _8714
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _8714, tmp6541, _8720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _8720, tmp6547
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6547, _8696, _8728
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _8728, _8708, _8734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _8734, tmp6550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _8734, tmp6551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6550, tmp6551, _8740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _8774, tmp6556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _8774, tmp6557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6556, tmp6557, _8780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _8780, _8754, _8786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _8786, tmp6553, _8792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _8792, tmp6559
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6559, _8768, _8800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _8800, _8780, _8806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _8806, tmp6562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _8806, tmp6563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6562, tmp6563, _8812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _8846, tmp6568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _8846, tmp6569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _8812, _8714, _8970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6568, tmp6569, _8852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _8852, _8826, _8858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _8858, tmp6565, _8864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _8864, tmp6571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6571, _8840, _8872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _8872, _8852, _8878
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _8878, tmp6574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _8878, tmp6575
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6574, tmp6575, _8884
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _8918, tmp6580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _8918, tmp6581
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _8884, _8786, _9042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6580, tmp6581, _8924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _9042, tmp6547, _9048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _8924, _8898, _8930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _9048, tmp6601
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _8930, tmp6577, _8936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _8740, _8930, _9186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _8936, tmp6583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _9186, tmp6571, _9192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6583, _8912, _8944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _8970, tmp6583, _8976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _9192, tmp6625
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _8976, tmp6589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _8944, _8924, _8950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6601, _8944, _9056
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6589, _8872, _8984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _8950, tmp6586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _9056, _8884, _9062
	vpxorq	%ymm9, %ymm1, %ymm1	# _8984, _8812, _8990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _8950, tmp6587
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6625, _8800, _9200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6586, tmp6587, _8956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _8990, tmp6592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _9200, _8740, _9206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _8990, tmp6593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _8956, _8858, _9114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6592, tmp6593, _8996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _9114, tmp6559, _9120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _8996, _8970, _9002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _9120, tmp6613
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _9002, tmp6589, _9008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6613, _8728, _9128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _9008, tmp6595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _9128, _8956, _9134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6595, _8984, _9016
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _9016, _8996, _9022
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _9022, tmp6598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _9022, tmp6599
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6598, tmp6599, _9028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _9062, tmp6604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _9062, tmp6605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6604, tmp6605, _9068
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _9068, _9042, _9074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _9074, tmp6601, _9080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _9028, _9074, _8178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _9080, tmp6607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6607, _9056, _9088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _9088, _9068, _9094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _9094, tmp6610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _9094, tmp6611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6610, tmp6611, _9100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _9134, tmp6616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _9134, tmp6617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6616, tmp6617, _9140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _9140, _9114, _9146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _9146, tmp6613, _9152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _9100, _9146, _8250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _9152, tmp6619
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6619, _9128, _9160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _8178, tmp6619, _8184
	vpxorq	%ymm8, %ymm3, %ymm3	# _9160, _9140, _9166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _8184, tmp6649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _9166, tmp6622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _9166, tmp6623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6622, tmp6623, _9172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _9206, tmp6628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _9206, tmp6629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6628, tmp6629, _9212
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _9212, _9186, _9218
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _9218, tmp6625, _9224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _9172, _9218, _8322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _9224, tmp6631
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _8322, tmp6595, _8328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6631, _9200, _9232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _8250, tmp6631, _8256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _8328, tmp6673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _9232, _9212, _9238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6649, _9232, _8192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _8256, tmp6661
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _9238, tmp6634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _9238, tmp6635
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _8192, _9028, _8198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6634, tmp6635, _9244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6661, _9016, _8264
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6673, _9088, _8336
	vpaddd	%ymm0, %ymm10, %ymm10	# _9244, _9002, _8106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _8264, _9100, _8270
	vpxorq	%ymm12, %ymm3, %ymm3	# _8336, _9172, _8342
	vpxorq	%ymm10, %ymm4, %ymm4	# _8106, tmp6607, _8112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _8112, tmp6637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6637, _9160, _8120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _8120, _9244, _8126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _8126, tmp6640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _8126, tmp6641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6640, tmp6641, _8132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _8132, _8106, _8138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _8138, tmp6637, _8144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _8144, tmp6643
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6643, _8120, _8152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _8152, _8132, _8158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _8158, tmp6646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _8158, tmp6647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6646, tmp6647, _8164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _8198, tmp6652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _8198, tmp6653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6652, tmp6653, _8204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _8204, _8178, _8210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _8210, tmp6649, _8216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _8216, tmp6655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6655, _8192, _8224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _8224, _8204, _8230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _8230, tmp6658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _8230, tmp6659
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6658, tmp6659, _8236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _8270, tmp6664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _8270, tmp6665
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _8236, _8138, _8394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6664, tmp6665, _8276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _8276, _8250, _8282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _8282, tmp6661, _8288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _8288, tmp6667
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6667, _8264, _8296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _8296, _8276, _8302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _8302, tmp6670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _8302, tmp6671
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6670, tmp6671, _8308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _8342, tmp6676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _8342, tmp6677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _8308, _8210, _8466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6676, tmp6677, _8348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _8466, tmp6643, _8472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _8348, _8322, _8354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _8472, tmp6697
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _8354, tmp6673, _8360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _8164, _8354, _8610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _8360, tmp6679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _8610, tmp6667, _8616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6679, _8336, _8368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _8394, tmp6679, _8400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _8616, tmp6721
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _8400, tmp6685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _8368, _8348, _8374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6697, _8368, _8480
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6685, _8296, _8408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _8374, tmp6682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _8480, _8308, _8486
	vpxorq	%ymm9, %ymm1, %ymm1	# _8408, _8236, _8414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _8374, tmp6683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6721, _8224, _8624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6682, tmp6683, _8380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _8414, tmp6688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _8624, _8164, _8630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _8414, tmp6689
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _8380, _8282, _8538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6688, tmp6689, _8420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _8538, tmp6655, _8544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _8420, _8394, _8426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _8544, tmp6709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _8426, tmp6685, _8432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6709, _8152, _8552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _8432, tmp6691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _8552, _8380, _8558
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6691, _8408, _8440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _8440, _8420, _8446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _8446, tmp6694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _8446, tmp6695
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6694, tmp6695, _8452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _8486, tmp6700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _8486, tmp6701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6700, tmp6701, _8492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _8492, _8466, _8498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _8498, tmp6697, _8504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _8452, _8498, _7602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _8504, tmp6703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6703, _8480, _8512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _8512, _8492, _8518
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _8518, tmp6706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _8518, tmp6707
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6706, tmp6707, _8524
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _8558, tmp6712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _8558, tmp6713
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6712, tmp6713, _8564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _8564, _8538, _8570
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _8570, tmp6709, _8576
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _8524, _8570, _7674
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _8576, tmp6715
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6715, _8552, _8584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _7602, tmp6715, _7608
	vpxorq	%ymm8, %ymm3, %ymm3	# _8584, _8564, _8590
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _7608, tmp6745
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _8590, tmp6718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _8590, tmp6719
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6718, tmp6719, _8596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _8630, tmp6724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _8630, tmp6725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6724, tmp6725, _8636
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _8636, _8610, _8642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _8642, tmp6721, _8648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _8596, _8642, _7746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _8648, tmp6727
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _7746, tmp6691, _7752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6727, _8624, _8656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _7674, tmp6727, _7680
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _7752, tmp6769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _8656, _8636, _8662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6745, _8656, _7616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _7680, tmp6757
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _8662, tmp6730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _8662, tmp6731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _7616, _8452, _7622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6730, tmp6731, _8668
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6757, _8440, _7688
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6769, _8512, _7760
	vpaddd	%ymm0, %ymm10, %ymm10	# _8668, _8426, _7530
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _7688, _8524, _7694
	vpxorq	%ymm12, %ymm3, %ymm3	# _7760, _8596, _7766
	vpxorq	%ymm10, %ymm4, %ymm4	# _7530, tmp6703, _7536
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _7536, tmp6733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6733, _8584, _7544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _7544, _8668, _7550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _7550, tmp6736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _7550, tmp6737
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6736, tmp6737, _7556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _7556, _7530, _7562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _7562, tmp6733, _7568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _7568, tmp6739
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6739, _7544, _7576
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _7576, _7556, _7582
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _7582, tmp6742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7582, tmp6743
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6742, tmp6743, _7588
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _7622, tmp6748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7622, tmp6749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6748, tmp6749, _7628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _7628, _7602, _7634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _7634, tmp6745, _7640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _7640, tmp6751
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6751, _7616, _7648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _7648, _7628, _7654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _7654, tmp6754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7654, tmp6755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6754, tmp6755, _7660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _7694, tmp6760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _7694, tmp6761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _7660, _7562, _7818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6760, tmp6761, _7700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _7700, _7674, _7706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _7706, tmp6757, _7712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _7712, tmp6763
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6763, _7688, _7720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _7720, _7700, _7726
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _7726, tmp6766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _7726, tmp6767
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6766, tmp6767, _7732
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _7766, tmp6772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _7766, tmp6773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _7732, _7634, _7890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6772, tmp6773, _7772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _7890, tmp6739, _7896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _7772, _7746, _7778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _7896, tmp6793
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _7778, tmp6769, _7784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _7588, _7778, _8034
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _7784, tmp6775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _8034, tmp6763, _8040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6775, _7760, _7792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _7818, tmp6775, _7824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _8040, tmp6817
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _7824, tmp6781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _7792, _7772, _7798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6793, _7792, _7904
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6781, _7720, _7832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _7798, tmp6778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _7904, _7732, _7910
	vpxorq	%ymm9, %ymm1, %ymm1	# _7832, _7660, _7838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _7798, tmp6779
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6817, _7648, _8048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6778, tmp6779, _7804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _7838, tmp6784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _8048, _7588, _8054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7838, tmp6785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _7804, _7706, _7962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6784, tmp6785, _7844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _7962, tmp6751, _7968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _7844, _7818, _7850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _7968, tmp6805
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _7850, tmp6781, _7856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6805, _7576, _7976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _7856, tmp6787
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _7976, _7804, _7982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6787, _7832, _7864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _7864, _7844, _7870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _7870, tmp6790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7870, tmp6791
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6790, tmp6791, _7876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _7910, tmp6796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _7910, tmp6797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6796, tmp6797, _7916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _7916, _7890, _7922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _7922, tmp6793, _7928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _7876, _7922, _7026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _7928, tmp6799
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6799, _7904, _7936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _7936, _7916, _7942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _7942, tmp6802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _7942, tmp6803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6802, tmp6803, _7948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _7982, tmp6808
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _7982, tmp6809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6808, tmp6809, _7988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _7988, _7962, _7994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _7994, tmp6805, _8000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _7948, _7994, _7098
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _8000, tmp6811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6811, _7976, _8008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _7026, tmp6811, _7032
	vpxorq	%ymm8, %ymm3, %ymm3	# _8008, _7988, _8014
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _7032, tmp6841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _8014, tmp6814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _8014, tmp6815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6814, tmp6815, _8020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _8054, tmp6820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _8054, tmp6821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6820, tmp6821, _8060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _8060, _8034, _8066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _8066, tmp6817, _8072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _8020, _8066, _7170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _8072, tmp6823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _7170, tmp6787, _7176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6823, _8048, _8080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _7098, tmp6823, _7104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _7176, tmp6865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _8080, _8060, _8086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6841, _8080, _7040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _7104, tmp6853
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _8086, tmp6826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _8086, tmp6827
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _7040, _7876, _7046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6826, tmp6827, _8092
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6853, _7864, _7112
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6865, _7936, _7184
	vpaddd	%ymm0, %ymm10, %ymm10	# _8092, _7850, _6954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _7112, _7948, _7118
	vpxorq	%ymm12, %ymm3, %ymm3	# _7184, _8020, _7190
	vpxorq	%ymm10, %ymm4, %ymm4	# _6954, tmp6799, _6960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _6960, tmp6829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6829, _8008, _6968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _6968, _8092, _6974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _6974, tmp6832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6974, tmp6833
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6832, tmp6833, _6980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _6980, _6954, _6986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _6986, tmp6829, _6992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _6992, tmp6835
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6835, _6968, _7000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _7000, _6980, _7006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _7006, tmp6838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7006, tmp6839
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6838, tmp6839, _7012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _7046, tmp6844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7046, tmp6845
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6844, tmp6845, _7052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _7052, _7026, _7058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _7058, tmp6841, _7064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _7064, tmp6847
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6847, _7040, _7072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _7072, _7052, _7078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _7078, tmp6850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7078, tmp6851
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6850, tmp6851, _7084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _7118, tmp6856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _7118, tmp6857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _7084, _6986, _7242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6856, tmp6857, _7124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _7124, _7098, _7130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _7130, tmp6853, _7136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _7136, tmp6859
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6859, _7112, _7144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _7144, _7124, _7150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _7150, tmp6862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _7150, tmp6863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6862, tmp6863, _7156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _7190, tmp6868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _7190, tmp6869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _7156, _7058, _7314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6868, tmp6869, _7196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _7314, tmp6835, _7320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _7196, _7170, _7202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _7320, tmp6889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _7202, tmp6865, _7208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _7012, _7202, _7458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _7208, tmp6871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _7458, tmp6859, _7464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6871, _7184, _7216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _7242, tmp6871, _7248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _7464, tmp6913
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _7248, tmp6877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _7216, _7196, _7222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6889, _7216, _7328
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6877, _7144, _7256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _7222, tmp6874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _7328, _7156, _7334
	vpxorq	%ymm9, %ymm1, %ymm1	# _7256, _7084, _7262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _7222, tmp6875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6913, _7072, _7472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6874, tmp6875, _7228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _7262, tmp6880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _7472, _7012, _7478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7262, tmp6881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _7228, _7130, _7386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6880, tmp6881, _7268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _7386, tmp6847, _7392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _7268, _7242, _7274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _7392, tmp6901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _7274, tmp6877, _7280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6901, _7000, _7400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _7280, tmp6883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _7400, _7228, _7406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6883, _7256, _7288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _7288, _7268, _7294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _7294, tmp6886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7294, tmp6887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6886, tmp6887, _7300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _7334, tmp6892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _7334, tmp6893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6892, tmp6893, _7340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _7340, _7314, _7346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _7346, tmp6889, _7352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _7300, _7346, _6450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _7352, tmp6895
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6895, _7328, _7360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _7360, _7340, _7366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _7366, tmp6898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _7366, tmp6899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6898, tmp6899, _7372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _7406, tmp6904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _7406, tmp6905
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6904, tmp6905, _7412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _7412, _7386, _7418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _7418, tmp6901, _7424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _7372, _7418, _6522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _7424, tmp6907
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6907, _7400, _7432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _6450, tmp6907, _6456
	vpxorq	%ymm8, %ymm3, %ymm3	# _7432, _7412, _7438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _6456, tmp6937
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _7438, tmp6910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _7438, tmp6911
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6910, tmp6911, _7444
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _7478, tmp6916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _7478, tmp6917
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6916, tmp6917, _7484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _7484, _7458, _7490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _7490, tmp6913, _7496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _7444, _7490, _6594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _7496, tmp6919
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _6594, tmp6883, _6600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp6919, _7472, _7504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _6522, tmp6919, _6528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _6600, tmp6961
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _7504, _7484, _7510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6937, _7504, _6464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _6528, tmp6949
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _7510, tmp6922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7510, tmp6923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _6464, _7300, _6470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6922, tmp6923, _7516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6949, _7288, _6536
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6961, _7360, _6608
	vpaddd	%ymm0, %ymm10, %ymm10	# _7516, _7274, _6378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _6536, _7372, _6542
	vpxorq	%ymm12, %ymm3, %ymm3	# _6608, _7444, _6614
	vpxorq	%ymm10, %ymm4, %ymm4	# _6378, tmp6895, _6384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _6384, tmp6925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6925, _7432, _6392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _6392, _7516, _6398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _6398, tmp6928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6398, tmp6929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6928, tmp6929, _6404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _6404, _6378, _6410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _6410, tmp6925, _6416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _6416, tmp6931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp6931, _6392, _6424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _6424, _6404, _6430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _6430, tmp6934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6430, tmp6935
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp6934, tmp6935, _6436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _6470, tmp6940
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6470, tmp6941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6940, tmp6941, _6476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _6476, _6450, _6482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _6482, tmp6937, _6488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _6488, tmp6943
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp6943, _6464, _6496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _6496, _6476, _6502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _6502, tmp6946
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6502, tmp6947
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6946, tmp6947, _6508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _6542, tmp6952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _6542, tmp6953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _6508, _6410, _6666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6952, tmp6953, _6548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _6548, _6522, _6554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _6554, tmp6949, _6560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _6560, tmp6955
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp6955, _6536, _6568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _6568, _6548, _6574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _6574, tmp6958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _6574, tmp6959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6958, tmp6959, _6580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _6614, tmp6964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _6614, tmp6965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _6580, _6482, _6738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6964, tmp6965, _6620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _6738, tmp6931, _6744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _6620, _6594, _6626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _6744, tmp6985
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _6626, tmp6961, _6632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _6436, _6626, _6882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _6632, tmp6967
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _6882, tmp6955, _6888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp6967, _6608, _6640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _6666, tmp6967, _6672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _6888, tmp7009
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _6672, tmp6973
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _6640, _6620, _6646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6985, _6640, _6752
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6973, _6568, _6680
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _6646, tmp6970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _6752, _6580, _6758
	vpxorq	%ymm9, %ymm1, %ymm1	# _6680, _6508, _6686
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _6646, tmp6971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7009, _6496, _6896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp6970, tmp6971, _6652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _6686, tmp6976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _6896, _6436, _6902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6686, tmp6977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _6652, _6554, _6810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6976, tmp6977, _6692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _6810, tmp6943, _6816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _6692, _6666, _6698
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _6816, tmp6997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _6698, tmp6973, _6704
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp6997, _6424, _6824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _6704, tmp6979
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _6824, _6652, _6830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp6979, _6680, _6712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _6712, _6692, _6718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _6718, tmp6982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6718, tmp6983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp6982, tmp6983, _6724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _6758, tmp6988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _6758, tmp6989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6988, tmp6989, _6764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _6764, _6738, _6770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _6770, tmp6985, _6776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _6724, _6770, _5874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _6776, tmp6991
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp6991, _6752, _6784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _6784, _6764, _6790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _6790, tmp6994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _6790, tmp6995
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp6994, tmp6995, _6796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _6830, tmp7000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _6830, tmp7001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7000, tmp7001, _6836
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _6836, _6810, _6842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _6842, tmp6997, _6848
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _6796, _6842, _5946
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _6848, tmp7003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7003, _6824, _6856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _5874, tmp7003, _5880
	vpxorq	%ymm8, %ymm3, %ymm3	# _6856, _6836, _6862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _5880, tmp7033
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _6862, tmp7006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _6862, tmp7007
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7006, tmp7007, _6868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _6902, tmp7012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6902, tmp7013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7012, tmp7013, _6908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _6908, _6882, _6914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _6914, tmp7009, _6920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _6868, _6914, _6018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _6920, tmp7015
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _6018, tmp6979, _6024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7015, _6896, _6928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _5946, tmp7015, _5952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _6024, tmp7057
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _6928, _6908, _6934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7033, _6928, _5888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _5952, tmp7045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _6934, tmp7018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6934, tmp7019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _5888, _6724, _5894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7018, tmp7019, _6940
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7045, _6712, _5960
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp7057, _6784, _6032
	vpaddd	%ymm0, %ymm10, %ymm10	# _6940, _6698, _5802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _5960, _6796, _5966
	vpxorq	%ymm12, %ymm3, %ymm3	# _6032, _6868, _6038
	vpxorq	%ymm10, %ymm4, %ymm4	# _5802, tmp6991, _5808
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _5808, tmp7021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7021, _6856, _5816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _5816, _6940, _5822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _5822, tmp7024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5822, tmp7025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7024, tmp7025, _5828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _5828, _5802, _5834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _5834, tmp7021, _5840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _5840, tmp7027
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7027, _5816, _5848
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _5848, _5828, _5854
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _5854, tmp7030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5854, tmp7031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7030, tmp7031, _5860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _5894, tmp7036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5894, tmp7037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7036, tmp7037, _5900
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _5900, _5874, _5906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _5906, tmp7033, _5912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _5912, tmp7039
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7039, _5888, _5920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _5920, _5900, _5926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _5926, tmp7042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5926, tmp7043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7042, tmp7043, _5932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _5966, tmp7048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _5966, tmp7049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _5932, _5834, _6090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7048, tmp7049, _5972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _5972, _5946, _5978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _5978, tmp7045, _5984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _5984, tmp7051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7051, _5960, _5992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _5992, _5972, _5998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _5998, tmp7054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _5998, tmp7055
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7054, tmp7055, _6004
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _6038, tmp7060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _6038, tmp7061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _6004, _5906, _6162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7060, tmp7061, _6044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _6162, tmp7027, _6168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _6044, _6018, _6050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _6168, tmp7081
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _6050, tmp7057, _6056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _5860, _6050, _6306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _6056, tmp7063
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _6306, tmp7051, _6312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp7063, _6032, _6064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _6090, tmp7063, _6096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _6312, tmp7105
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _6096, tmp7069
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _6064, _6044, _6070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7081, _6064, _6176
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp7069, _5992, _6104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _6070, tmp7066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _6176, _6004, _6182
	vpxorq	%ymm9, %ymm1, %ymm1	# _6104, _5932, _6110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _6070, tmp7067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7105, _5920, _6320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7066, tmp7067, _6076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _6110, tmp7072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _6320, _5860, _6326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6110, tmp7073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _6076, _5978, _6234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7072, tmp7073, _6116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _6234, tmp7039, _6240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _6116, _6090, _6122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _6240, tmp7093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _6122, tmp7069, _6128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7093, _5848, _6248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _6128, tmp7075
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm3, %ymm3	# _6248, _6076, _6254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp7075, _6104, _6136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _6136, _6116, _6142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _6142, tmp7078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6142, tmp7079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7078, tmp7079, _6148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _6182, tmp7084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _6182, tmp7085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7084, tmp7085, _6188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _6188, _6162, _6194
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _6194, tmp7081, _6200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _6148, _6194, _5298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _6200, tmp7087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7087, _6176, _6208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _6208, _6188, _6214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _6214, tmp7090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _6214, tmp7091
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7090, tmp7091, _6220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _6254, tmp7096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _6254, tmp7097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7096, tmp7097, _6260
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm11, %ymm11	# _6260, _6234, _6266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _6266, tmp7093, _6272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _6220, _6266, _5370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _6272, tmp7099
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7099, _6248, _6280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _5298, tmp7099, _5304
	vpxorq	%ymm8, %ymm3, %ymm3	# _6280, _6260, _6286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _5304, tmp7129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _6286, tmp7102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _6286, tmp7103
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7102, tmp7103, _6292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _6326, tmp7108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6326, tmp7109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7108, tmp7109, _6332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _6332, _6306, _6338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _6338, tmp7105, _6344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# _6292, _6338, _5442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _6344, tmp7111
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _5442, tmp7075, _5448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7111, _6320, _6352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _5370, tmp7111, _5376
	vpxorq	%ymm13, %ymm0, %ymm0	# _6352, _6332, _6358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7129, _6352, _5312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _5376, tmp7141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _6358, tmp7114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6358, tmp7115
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _5312, _6148, _5318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7114, tmp7115, _6364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7141, _6136, _5384
	vpaddd	%ymm0, %ymm10, %ymm10	# _6364, _6122, _5226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _5384, _6220, _5390
	vpxorq	%ymm10, %ymm4, %ymm4	# _5226, tmp7087, _5232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _5232, tmp7117
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7117, _6280, _5240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _5240, _6364, _5246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _5246, tmp7120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5246, tmp7121
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7120, tmp7121, _5252
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _5252, _5226, _5258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _5258, tmp7117, _5264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _5264, tmp7123
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7123, _5240, _5272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _5272, _5252, _5278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _5278, tmp7126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5278, tmp7127
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7126, tmp7127, _5284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _5318, tmp7132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5318, tmp7133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7132, tmp7133, _5324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _5324, _5298, _5330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _5330, tmp7129, _5336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm20	# tmp9080, _5336, tmp7135
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm20, %ymm13, %ymm13	# tmp7135, _5312, _5344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _5344, _5324, _5350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm7	#, _5350, tmp7138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5350, tmp7139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm1, %ymm1	# tmp7138, tmp7139, _5356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm7	#, _5390, tmp7144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _5390, tmp7145
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _5356, _5258, _5514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm2, %ymm2	# tmp7144, tmp7145, _5396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _5396, _5370, _5402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _5402, tmp7141, _5408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _5408, tmp7147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7147, _5384, _5416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm2, %ymm2	# _5416, _5396, _5422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm7	#, _5422, tmp7150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _5422, tmp7151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm2, %ymm2	# tmp7150, tmp7151, _5428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm7	# tmp9079, _5448, tmp7153
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm12, %ymm12	# tmp7153, _6208, _5456
	vpaddd	%ymm2, %ymm15, %ymm15	# _5428, _5330, _5586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm3, %ymm3	# _5456, _6292, _5462
	vpxorq	%ymm15, %ymm4, %ymm4	# _5586, tmp7123, _5592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm23	#, _5462, tmp7156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _5462, tmp7157
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _5592, tmp7177
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm3, %ymm6	# tmp7156, tmp7157, _5468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# _5468, _5442, _5474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm7, %ymm3	# _5474, tmp7153, _5480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _5284, _5474, _5730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm3	# tmp9080, _5480, tmp7159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _5730, tmp7147, _5736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm12, %ymm12	# tmp7159, _5456, _5488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm3, %ymm3	# _5514, tmp7159, _5520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _5736, tmp7201
	vpshufb	%ymm17, %ymm3, %ymm3	# tmp9079, _5520, tmp7165
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm6, %ymm6	# _5488, _5468, _5494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7177, _5488, _5600
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7165, _5416, _5528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm6, %ymm7	#, _5494, tmp7162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _5600, _5428, _5606
	vpxorq	%ymm9, %ymm1, %ymm1	# _5528, _5356, _5534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm6, %ymm6	#, _5494, tmp7163
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7201, _5344, _5744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm6, %ymm6	# tmp7162, tmp7163, _5500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _5534, tmp7168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _5744, _5284, _5750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5534, tmp7169
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm11, %ymm11	# _5500, _5402, _5658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm1, %ymm1	# tmp7168, tmp7169, _5540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm20, %ymm20	# _5658, tmp7135, _5664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _5540, _5514, _5546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm20, %ymm20	# tmp9079, _5664, tmp7189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm3, %ymm3	# _5546, tmp7165, _5552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm20, %ymm8, %ymm8	# tmp7189, _5272, _5672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm3	# tmp9080, _5552, tmp7171
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm6, %ymm6	# _5672, _5500, _5678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7171, _5528, _5560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _5560, _5540, _5566
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm7	#, _5566, tmp7174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5566, tmp7175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm1, %ymm1	# tmp7174, tmp7175, _5572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm7	#, _5606, tmp7180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _5606, tmp7181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm2, %ymm2	# tmp7180, tmp7181, _5612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# _5612, _5586, _5618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _5618, tmp7177, _5624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _5572, _5618, _4722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm7	# tmp9080, _5624, tmp7183
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm12, %ymm12	# tmp7183, _5600, _5632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _5632, _5612, _5638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm23	#, _5638, tmp7186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _5638, tmp7187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm2, %ymm4	# tmp7186, tmp7187, _5644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm6, %ymm23	#, _5678, tmp7192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm6, %ymm6	#, _5678, tmp7193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm6, %ymm2	# tmp7192, tmp7193, _5684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _5684, _5658, _5690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm20, %ymm6	# _5690, tmp7189, _5696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm11, %ymm11	# _5644, _5690, _4794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _5696, tmp7195
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm8, %ymm8	# tmp7195, _5672, _5704
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm6, %ymm6	# _4722, tmp7195, _4728
	vpxorq	%ymm8, %ymm2, %ymm2	# _5704, _5684, _5710
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _4728, tmp7225
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _5710, tmp7198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _5710, tmp7199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7198, tmp7199, _5716
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _5750, tmp7204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5750, tmp7205
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7204, tmp7205, _5756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _5756, _5730, _5762
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _5762, tmp7201, _5768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# _5716, _5762, _4866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _5768, tmp7207
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm3, %ymm3	# _4866, tmp7171, _4872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7207, _5744, _5776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4794, tmp7207, _4800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm3, %ymm3	# tmp9079, _4872, tmp7249
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _5776, _5756, _5782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm13, %ymm13	# tmp7225, _5776, _4736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _4800, tmp7237
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _5782, tmp7210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5782, tmp7211
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _4736, _5572, _4742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7210, tmp7211, _5788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7237, _5560, _4808
	vpaddd	%ymm3, %ymm12, %ymm12	# tmp7249, _5632, _4880
	vpaddd	%ymm0, %ymm10, %ymm10	# _5788, _5546, _4650
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm4, %ymm4	# _4808, _5644, _4814
	vpxorq	%ymm12, %ymm2, %ymm2	# _4880, _5716, _4886
	vpxorq	%ymm10, %ymm7, %ymm7	# _4650, tmp7183, _4656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _4656, tmp7213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7213, _5704, _4664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _4664, _5788, _4670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4670, tmp7216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4670, tmp7217
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7216, tmp7217, _4676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _4676, _4650, _4682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm7, %ymm7	# _4682, tmp7213, _4688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm20	# tmp9080, _4688, tmp7219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm20, %ymm8, %ymm8	# tmp7219, _4664, _4696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _4696, _4676, _4702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm7	#, _4702, tmp7222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4702, tmp7223
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm0, %ymm0	# tmp7222, tmp7223, _4708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _4742, tmp7228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4742, tmp7229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm1, %ymm1	# tmp7228, tmp7229, _4748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _4748, _4722, _4754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm6, %ymm6	# _4754, tmp7225, _4760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm7	# tmp9080, _4760, tmp7231
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7231, _4736, _4768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm1, %ymm1	# _4768, _4748, _4774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm6	#, _4774, tmp7234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4774, tmp7235
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm1, %ymm1	# tmp7234, tmp7235, _4780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm6	#, _4814, tmp7240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _4814, tmp7241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _4780, _4682, _4938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp7240, tmp7241, _4820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm11, %ymm11	# _4820, _4794, _4826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4826, tmp7237, _4832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _4832, tmp7243
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7243, _4808, _4840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm4, %ymm4	# _4840, _4820, _4846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm4, %ymm6	#, _4846, tmp7246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm4, %ymm4	#, _4846, tmp7247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp7246, tmp7247, _4852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm6	#, _4886, tmp7252
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4886, tmp7253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm15, %ymm15	# _4852, _4754, _5010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm2, %ymm2	# tmp7252, tmp7253, _4892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm20, %ymm20	# _5010, tmp7219, _5016
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# _4892, _4866, _4898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm20, %ymm20	# tmp9079, _5016, tmp7273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm3, %ymm3	# _4898, tmp7249, _4904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4708, _4898, _5154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm3	# tmp9080, _4904, tmp7255
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _5154, tmp7243, _5160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm12, %ymm12	# tmp7255, _4880, _4912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm3, %ymm3	# _4938, tmp7255, _4944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _5160, tmp7297
	vpshufb	%ymm17, %ymm3, %ymm3	# tmp9079, _4944, tmp7261
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _4912, _4892, _4918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm20, %ymm12, %ymm12	# tmp7273, _4912, _5024
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7261, _4840, _4952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm6	#, _4918, tmp7258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm4, %ymm4	# _5024, _4852, _5030
	vpxorq	%ymm9, %ymm1, %ymm1	# _4952, _4780, _4958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4918, tmp7259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7297, _4768, _5168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm2, %ymm2	# tmp7258, tmp7259, _4924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm6	#, _4958, tmp7264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _5168, _4708, _5174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4958, tmp7265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _4924, _4826, _5082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm1, %ymm1	# tmp7264, tmp7265, _4964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _5082, tmp7231, _5088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _4964, _4938, _4970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _5088, tmp7285
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm3, %ymm3	# _4970, tmp7261, _4976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7285, _4696, _5096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm3, %ymm6	# tmp9080, _4976, tmp7267
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm2, %ymm2	# _5096, _4924, _5102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp7267, _4952, _4984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _4984, _4964, _4990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm23	#, _4990, tmp7270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4990, tmp7271
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm1, %ymm3	# tmp7270, tmp7271, _4996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm23	#, _5030, tmp7276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _5030, tmp7277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm23, %ymm4, %ymm1	# tmp7276, tmp7277, _5036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _5036, _5010, _5042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm20, %ymm4	# _5042, tmp7273, _5048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _4996, _5042, _4146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _5048, tmp7279
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7279, _5024, _5056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm1, %ymm1	# _5056, _5036, _5062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _5062, tmp7282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5062, tmp7283
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7282, tmp7283, _5068
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _5102, tmp7288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _5102, tmp7289
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7288, tmp7289, _5108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _5108, _5082, _5114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _5114, tmp7285, _5120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _5068, _5114, _4218
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _5120, tmp7291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7291, _5096, _5128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _4146, tmp7291, _4152
	vpxorq	%ymm8, %ymm2, %ymm2	# _5128, _5108, _5134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _4152, tmp7321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _5134, tmp7294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _5134, tmp7295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7294, tmp7295, _5140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _5174, tmp7300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5174, tmp7301
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7300, tmp7301, _5180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _5180, _5154, _5186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _5186, tmp7297, _5192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# _5140, _5186, _4290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _5192, tmp7303
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _4290, tmp7267, _4296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7303, _5168, _5200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4218, tmp7303, _4224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _4296, tmp7345
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _5200, _5180, _5206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7321, _5200, _4160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _4224, tmp7333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _5206, tmp7306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5206, tmp7307
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4160, _4996, _4166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7306, tmp7307, _5212
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7333, _4984, _4232
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp7345, _5056, _4304
	vpaddd	%ymm0, %ymm10, %ymm10	# _5212, _4970, _4074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _4232, _5068, _4238
	vpxorq	%ymm12, %ymm2, %ymm2	# _4304, _5140, _4310
	vpxorq	%ymm10, %ymm4, %ymm4	# _4074, tmp7279, _4080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _4080, tmp7309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7309, _5128, _4088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _4088, _5212, _4094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4094, tmp7312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4094, tmp7313
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7312, tmp7313, _4100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _4100, _4074, _4106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm4, %ymm4	# _4106, tmp7309, _4112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _4112, tmp7315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7315, _4088, _4120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm0, %ymm0	# _4120, _4100, _4126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm20	#, _4126, tmp7318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4126, tmp7319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7318, tmp7319, _4132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4166, tmp7324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4166, tmp7325
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7324, tmp7325, _4172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# _4172, _4146, _4178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm7, %ymm7	# _4178, tmp7321, _4184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _4184, tmp7327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7327, _4160, _4192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm3, %ymm3	# _4192, _4172, _4198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm20	#, _4198, tmp7330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4198, tmp7331
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7330, tmp7331, _4204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _4238, tmp7336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4238, tmp7337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm10, %ymm10	# _4204, _4106, _4362
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7336, tmp7337, _4244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm11, %ymm11	# _4244, _4218, _4250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm5, %ymm5	# _4250, tmp7333, _4256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _4256, tmp7339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm9, %ymm9	# tmp7339, _4232, _4264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _4264, _4244, _4270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm20	#, _4270, tmp7342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4270, tmp7343
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7342, tmp7343, _4276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _4310, tmp7348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4310, tmp7349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _4276, _4178, _4434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7348, tmp7349, _4316
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _4434, tmp7315, _4440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# _4316, _4290, _4322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm4, %ymm4	# tmp9079, _4440, tmp7369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm6, %ymm6	# _4322, tmp7345, _4328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# _4132, _4322, _4578
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _4328, tmp7351
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm14, %ymm5, %ymm5	# _4578, tmp7339, _4584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm12, %ymm12	# tmp7351, _4304, _4336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _4362, tmp7351, _4368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm5, %ymm5	# tmp9079, _4584, tmp7393
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm2, %ymm2	# _4336, _4316, _4342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm6, %ymm6	# tmp9079, _4368, tmp7357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7369, _4336, _4448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm20	#, _4342, tmp7354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4342, tmp7355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp7357, _4264, _4376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7354, tmp7355, _4348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm3, %ymm3	# _4376, _4204, _4382
	vpxorq	%ymm12, %ymm1, %ymm1	# _4448, _4276, _4454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _4348, _4250, _4506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm20	#, _4382, tmp7360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7393, _4192, _4592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _4506, tmp7327, _4512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _4382, tmp7361
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _4592, _4132, _4598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm17, %ymm7, %ymm7	# tmp9079, _4512, tmp7381
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm3, %ymm3	# tmp7360, tmp7361, _4388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7381, _4120, _4520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm20	#, _4454, tmp7372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm10, %ymm10	# _4388, _4362, _4394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm2, %ymm2	# _4520, _4348, _4526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4454, tmp7373
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm6, %ymm6	# _4394, tmp7357, _4400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm1, %ymm1	# tmp7372, tmp7373, _4460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm20	#, _4526, tmp7384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm6, %ymm6	# tmp9080, _4400, tmp7363
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4526, tmp7385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# _4460, _4434, _4466
	vpaddd	%ymm6, %ymm9, %ymm9	# tmp7363, _4376, _4408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm2, %ymm2	# tmp7384, tmp7385, _4532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm20	#, _4598, tmp7396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm15, %ymm4, %ymm4	# _4466, tmp7369, _4472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4598, tmp7397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm11, %ymm11	# _4532, _4506, _4538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm4, %ymm4	# tmp9080, _4472, tmp7375
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm20, %ymm0, %ymm0	# tmp7396, tmp7397, _4604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm11, %ymm7, %ymm7	# _4538, tmp7381, _4544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7375, _4448, _4480
	vpaddd	%ymm0, %ymm14, %ymm14	# _4604, _4578, _4610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm7, %ymm7	# tmp9080, _4544, tmp7387
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm3, %ymm3	# _4408, _4388, _4414
	vpxorq	%ymm14, %ymm5, %ymm5	# _4610, tmp7393, _4616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm30	#, _4414, tmp7366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm8, %ymm8	# tmp7387, _4520, _4552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm16, %ymm5, %ymm5	# tmp9080, _4616, tmp7399
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4414, tmp7367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm12, %ymm1, %ymm1	# _4480, _4460, _4486
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7399, _4592, _4624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm27	#, _4486, tmp7378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm2, %ymm2	# _4552, _4532, _4558
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm28	#, _4558, tmp7390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4486, tmp7379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm13, %ymm0, %ymm0	# _4624, _4604, _4630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm29	#, _4630, tmp7402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4558, tmp7391
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	256(%rsp), %ymm15, %ymm15	# %sfp, _4466, _1079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4630, tmp7403
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	192(%rsp), %ymm14, %ymm14	# %sfp, _4610, _1075
	vpaddd	288(%rsp), %ymm10, %ymm10	# %sfp, _4394, _1081
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm29, %ymm0, %ymm0	# tmp7402, tmp7403, _4636
	vporq	%ymm28, %ymm2, %ymm2	# tmp7390, tmp7391, _4564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	224(%rsp), %ymm11, %ymm11	# %sfp, _4538, _1077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm27, %ymm1, %ymm1	# tmp7378, tmp7379, _4492
	vporq	%ymm30, %ymm3, %ymm3	# tmp7366, tmp7367, _4420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	672(%rsp), %ymm2, %ymm2	# %sfp, _4564, _1067
	vpaddd	%ymm3, %ymm31, %ymm3	# _4420, _398, _1071
	vpaddd	%ymm0, %ymm24, %ymm0	# _4636, _396, _1073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm15, %ymm10, %ymm23	# _1079, _1081, tmp7412
	vpunpckldq	%ymm3, %ymm0, %ymm29	# _1071, _1073, tmp7426
	vpunpckldq	%ymm14, %ymm11, %ymm20	# _1075, _1077, tmp7421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	704(%rsp), %ymm1, %ymm27	# %sfp, _4492, _1069
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm15, %ymm10, %ymm10	# _1079, _1081, tmp7432
	vpunpckhdq	%ymm14, %ymm11, %ymm11	# _1075, _1077, tmp7433
	vpunpckhdq	%ymm3, %ymm0, %ymm14	# _1071, _1073, tmp7434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm2, %ymm27, %ymm1	# _1067, _1069, tmp7431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm20, %ymm23, %ymm3	# tmp7421, tmp7412, tmp7436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm20, %ymm23, %ymm20	# tmp7421, tmp7412, tmp7438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm1, %ymm29, %ymm15	# tmp7431, tmp7426, tmp7437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm1, %ymm29, %ymm1	# tmp7431, tmp7426, tmp7439
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm2, %ymm27, %ymm0	# _1067, _1069, tmp7435
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm11, %ymm10, %ymm2	# tmp7433, tmp7432, tmp7440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm11, %ymm10, %ymm11	# tmp7433, tmp7432, tmp7442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm15, %ymm3, %ymm10	#, tmp7437, tmp7436, tmp7444
	vperm2i128	$49, %ymm15, %ymm3, %ymm3	#, tmp7437, tmp7436, tmp7445
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm0, %ymm14, %ymm23	# tmp7435, tmp7434, tmp7441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm20, %ymm15	# tmp7438, tmp7438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	640(%rsp), %ymm13, %ymm13	# %sfp, _4624, _1062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm0, %ymm14, %ymm0	# tmp7435, tmp7434, tmp7443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	576(%rsp), %ymm12, %ymm12	# %sfp, _4480, _1056
	vpaddd	544(%rsp), %ymm7, %ymm7	# %sfp, tmp7387, _1050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm1, %ymm15, %ymm14	#, tmp7439, tmp7438, tmp7446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	736(%rsp), %ymm6, %ymm6	# %sfp, tmp7363, _1044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm1, %ymm15, %ymm1	#, tmp7439, tmp7438, tmp7447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm18, %ymm4, %ymm4	# x12_base, tmp7375, _1053
	vpaddd	608(%rsp), %ymm9, %ymm9	# %sfp, _4408, _1059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm1, %ymm29	# tmp7447, tmp7447
	vmovdqa64	%ymm23, %ymm15	# tmp7441, tmp7441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	768(%rsp), %ymm5, %ymm5	# %sfp, tmp7399, _1047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm23, %ymm1	# tmp7441, tmp7441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm26, %ymm8, %ymm8	# _404, _4552, _1065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm12, %ymm9, %ymm27	# _1056, _1059, tmp7457
	vpunpckldq	%ymm13, %ymm8, %ymm23	# _1062, _1065, tmp7454
	vpunpckldq	%ymm6, %ymm5, %ymm28	# _1044, _1047, tmp7463
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm15, %ymm2, %ymm15	#, tmp7441, tmp7440, tmp7448
	vperm2i128	$49, %ymm1, %ymm2, %ymm2	#, tmp7441, tmp7440, tmp7449
	vperm2i128	$32, %ymm0, %ymm11, %ymm1	#, tmp7443, tmp7442, tmp7450
	vperm2i128	$49, %ymm0, %ymm11, %ymm11	#, tmp7443, tmp7442, tmp7451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-512(%rax), %ymm10, %ymm10	# MEM[(const __m256i * {ref-all})curr_txt_712], tmp7444, _959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm4, %ymm0	# _1050, _1053, tmp7460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm6, %ymm5, %ymm5	# _1044, _1047, tmp7467
	vpunpckhdq	%ymm7, %ymm4, %ymm4	# _1050, _1053, tmp7466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm27, %ymm23, %ymm6	# tmp7457, tmp7454, tmp7468
	vpunpcklqdq	%ymm28, %ymm0, %ymm7	# tmp7463, tmp7460, tmp7469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm1, %ymm20	# tmp7450, tmp7450
	vpunpcklqdq	%ymm5, %ymm4, %ymm1	# tmp7467, tmp7466, tmp7473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm5, %ymm4, %ymm5	# tmp7467, tmp7466, tmp7475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm10, -512(%rdx)	# _959, MEM[(__m256i * {ref-all})curr_out_710]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm7, %ymm6, %ymm4	#, tmp7469, tmp7468, tmp7476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm12, %ymm9, %ymm9	# _1056, _1059, tmp7465
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm28, %ymm0, %ymm0	# tmp7463, tmp7460, tmp7471
	vpunpckhqdq	%ymm27, %ymm23, %ymm12	# tmp7457, tmp7454, tmp7470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm7, %ymm6, %ymm6	#, tmp7469, tmp7468, tmp7477
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm13, %ymm8, %ymm8	# _1062, _1065, tmp7464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-480(%rax), %ymm4, %ymm4	# MEM[(const __m256i * {ref-all})curr_txt_712 + 32B], tmp7476, _290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm0, %ymm12, %ymm7	#, tmp7471, tmp7470, tmp7478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm9, %ymm8, %ymm13	# tmp7465, tmp7464, tmp7472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm9, %ymm8, %ymm9	# tmp7465, tmp7464, tmp7474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm1, %ymm13, %ymm8	#, tmp7473, tmp7472, tmp7480
	vperm2i128	$49, %ymm0, %ymm12, %ymm0	#, tmp7471, tmp7470, tmp7479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm4, -480(%rdx)	# _290, MEM[(__m256i * {ref-all})curr_out_710 + 32B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm5, %ymm9, %ymm12	#, tmp7475, tmp7474, tmp7482
	vperm2i128	$49, %ymm1, %ymm13, %ymm13	#, tmp7473, tmp7472, tmp7481
	vperm2i128	$49, %ymm5, %ymm9, %ymm5	#, tmp7475, tmp7474, tmp7483
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-448(%rax), %ymm14, %ymm14	# MEM[(const __m256i * {ref-all})curr_txt_712 + 64B], tmp7446, _295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm14, -448(%rdx)	# _295, MEM[(__m256i * {ref-all})curr_out_710 + 64B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-416(%rax), %ymm7, %ymm7	# MEM[(const __m256i * {ref-all})curr_txt_712 + 96B], tmp7478, _300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm7, -416(%rdx)	# _300, MEM[(__m256i * {ref-all})curr_out_710 + 96B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-384(%rax), %ymm15, %ymm15	# MEM[(const __m256i * {ref-all})curr_txt_712 + 128B], tmp7448, _305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm15, -384(%rdx)	# _305, MEM[(__m256i * {ref-all})curr_out_710 + 128B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-352(%rax), %ymm8, %ymm8	# MEM[(const __m256i * {ref-all})curr_txt_712 + 160B], tmp7480, _310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm8, -352(%rdx)	# _310, MEM[(__m256i * {ref-all})curr_out_710 + 160B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-320(%rax), %ymm20, %ymm20	# MEM[(const __m256i * {ref-all})curr_txt_712 + 192B], tmp7450, _935
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm20, -320(%rdx)	# _935, MEM[(__m256i * {ref-all})curr_out_710 + 192B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-288(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_712 + 224B], tmp7482, _942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, -288(%rdx)	# _942, MEM[(__m256i * {ref-all})curr_out_710 + 224B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-256(%rax), %ymm3, %ymm3	# MEM[(const __m256i * {ref-all})curr_txt_712 + 256B], tmp7445, _950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm3, -256(%rdx)	# _950, MEM[(__m256i * {ref-all})curr_out_710 + 256B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-224(%rax), %ymm6, %ymm6	# MEM[(const __m256i * {ref-all})curr_txt_712 + 288B], tmp7477, _906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm6, -224(%rdx)	# _906, MEM[(__m256i * {ref-all})curr_out_710 + 288B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-192(%rax), %ymm29, %ymm1	# MEM[(const __m256i * {ref-all})curr_txt_712 + 320B], tmp7447, _913
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm1, -192(%rdx)	# _913, MEM[(__m256i * {ref-all})curr_out_710 + 320B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-160(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_712 + 352B], tmp7479, _922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -160(%rdx)	# _922, MEM[(__m256i * {ref-all})curr_out_710 + 352B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-128(%rax), %ymm2, %ymm2	# MEM[(const __m256i * {ref-all})curr_txt_712 + 384B], tmp7449, _876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm2, -128(%rdx)	# _876, MEM[(__m256i * {ref-all})curr_out_710 + 384B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-96(%rax), %ymm13, %ymm13	# MEM[(const __m256i * {ref-all})curr_txt_712 + 416B], tmp7481, _883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm13, -96(%rdx)	# _883, MEM[(__m256i * {ref-all})curr_out_710 + 416B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-64(%rax), %ymm11, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_712 + 448B], tmp7451, _891
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -64(%rdx)	# _891, MEM[(__m256i * {ref-all})curr_out_710 + 448B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	96(%rsp), %ymm18, %ymm0	# %sfp, x12_base, _760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	-32(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_712 + 480B], tmp7483, _756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa64	%ymm0, %ymm18	# _760, x12_base
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, -32(%rdx)	# _756, MEM[(__m256i * {ref-all})curr_out_710 + 480B]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	cmpq	%rsi, %rcx	# full_size, i
	jb	.L3	#,
	vmovdqa	64(%rsp), %ymm1	# %sfp, _421
	vmovdqa	32(%rsp), %ymm6	# %sfp, _424
	vmovdqa	(%rsp), %ymm8	# %sfp, _427
.L2:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:252:     if (full_size < padded_size) {
	cmpq	%r8, %rsi	# padded_size, full_size
	jnb	.L4	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa64	.LC6(%rip), %ymm20	#, tmp7505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$857760878, %ecx	#, tmp8466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm19, %ymm18, %ymm2	# _418, x12_base, _2705
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa	.LC7(%rip), %ymm13	#, tmp7511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa32	544(%rsp), %ymm23	# %sfp, _412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa32	640(%rsp), %ymm25	# %sfp, _406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2705, tmp7504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa32	608(%rsp), %ymm28	# %sfp, _408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa32	704(%rsp), %ymm27	# %sfp, _400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm26, %ymm5	# tmp7504, _404, _2697
	vmovdqa32	576(%rsp), %ymm29	# %sfp, _410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa32	672(%rsp), %ymm30	# %sfp, _402
	vpxorq	%ymm24, %ymm5, %ymm4	# _396, _2697, _2691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm3	#, _2691, tmp7507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _2691, tmp7508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm3, %ymm3	# tmp7508, tmp7507, _2685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm23, %ymm1, %ymm4	# _412, _421, _2629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm19, %ymm19	# _2685, _418, _2679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _2629, tmp7516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm19, %ymm2	# tmp7504, _2679, _2673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm25, %ymm4, %ymm18	# _406, tmp7516, _2621
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2673, tmp7510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm31, %ymm18, %ymm7	# _398, _2621, _2615
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm5	# tmp7510, _2697, _2665
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm3, %ymm3	# _2665, _2685, _2659
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm17	#, _2659, tmp7513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2659, tmp7514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm17, %ymm17	# tmp7514, tmp7513, _2653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm3	#, _2615, tmp7519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2615, tmp7520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm3, %ymm3	# tmp7520, tmp7519, _2609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm1, %ymm12	# _2609, _421, _2603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7516, _2603, _2597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm16	# tmp7511, _2597, tmp7522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	768(%rsp), %ymm6, %ymm4	# %sfp, _424, _2553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm18, %ymm18	# tmp7522, _2621, _2589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _2553, tmp7528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm18, %ymm3, %ymm1	# _2589, _2609, _2583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm28, %ymm4, %ymm9	# _408, tmp7528, _2545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm3	#, _2583, tmp7525
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm27, %ymm9, %ymm7	# _400, _2545, _2539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2583, tmp7526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm3, %ymm3	# tmp7526, tmp7525, _2577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm1	#, _2539, tmp7531
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _2539, tmp7532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm7, %ymm1, %ymm1	# tmp7532, tmp7531, _2359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm11	# _2359, _424, _2250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7528, _2250, _2109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm21	# tmp7511, _2109, tmp7534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm21, %ymm9, %ymm9	# tmp7534, _2545, _1926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm1, %ymm1	# _1926, _2359, _1785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm14	#, _1785, tmp7537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1785, tmp7538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm1, %ymm14, %ymm14	# tmp7538, tmp7537, _1676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	736(%rsp), %ymm8, %ymm1	# %sfp, _427, _1125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _1676, _2603, _2855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _1125, tmp7540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm12, %ymm2	# tmp7510, _2855, _2849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm29, %ymm1, %ymm7	# _410, tmp7540, _1118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm30, %ymm7, %ymm4	# _402, _1118, _1115
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm6	#, _1115, tmp7543
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _1115, tmp7544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp7543, tmp7544, _1108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm10	# _1108, _427, _1104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm1, %ymm1	# _1104, tmp7540, _1101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _2653, _1104, _1172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _1101, tmp7546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7546, _1118, _1094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm4, %ymm4	# _1094, _1108, _1091
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm4, %ymm6	#, _1091, tmp7549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm4, %ymm4	#, _1091, tmp7550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm6, %ymm4, %ymm4	# tmp7549, tmp7550, _1084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm19, %ymm6	# _2577, _2679, _2929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7546, _2929, _2923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm11, %ymm11	# _1084, _2250, _2781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _2923, tmp7552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm9, %ymm9	# tmp7552, _1926, _2915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm3, %ymm3	# _2915, _2577, _2909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm8	#, _2909, tmp7555
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2909, tmp7556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm3, %ymm8, %ymm8	# tmp7556, tmp7555, _2903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm6, %ymm6	# _2903, _2929, _2897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7552, _2897, _2891
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm3	# tmp7511, _2891, tmp7558
	vpshufb	%ymm20, %ymm2, %ymm1	# tmp7505, _2849, tmp7564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7564, _1094, _2841
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7558, _2915, _2883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _2841, _1676, _2835
	vpxorq	%ymm9, %ymm8, %ymm8	# _2883, _2903, _2877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm2	#, _2835, tmp7567
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _2835, tmp7568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm2, %ymm2	# tmp7568, tmp7567, _2829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm15	#, _2877, tmp7561
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm12, %ymm12	# _2829, _2855, _2823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _2877, tmp7562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7564, _2823, _2817
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm8, %ymm15, %ymm15	# tmp7562, tmp7561, _2871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _2817, tmp7570
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _2871, _2823, _3373
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7570, _2841, _2809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm2, %ymm2	# _2809, _2829, _2803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm14	#, _2803, tmp7573
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _2803, tmp7574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm2, %ymm14, %ymm14	# tmp7574, tmp7573, _2797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm16, %ymm11, %ymm2	# tmp7522, _2781, _2775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2775, tmp7576
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm5	# tmp7576, _2665, _2767
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm4, %ymm4	# _2767, _1084, _2761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm8	#, _2761, tmp7579
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _2761, tmp7580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm4, %ymm8, %ymm8	# tmp7580, tmp7579, _2755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm11, %ymm11	# _2755, _2781, _2749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7576, _2749, _2743
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _2797, _2749, _3299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm4	# tmp7511, _2743, tmp7582
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm21, %ymm2	# _1172, tmp7534, _1169
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7582, _2767, _2735
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _1169, tmp7588
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7582, _3373, _3367
	vpxorq	%ymm5, %ymm8, %ymm8	# _2735, _2755, _2729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _3367, tmp7612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm16	#, _2729, tmp7585
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _2729, tmp7586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm8, %ymm16, %ymm16	# tmp7586, tmp7585, _2723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm18, %ymm8	# tmp7588, _2589, _1162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1162, _2653, _1159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _1159, tmp7591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _1159, tmp7592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7591, tmp7592, _1152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _1152, _1172, _1148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1148, tmp7588, _1145
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _2723, _1148, _3225
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _1145, tmp7594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7558, _3225, _3219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7594, _1162, _1138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7594, _3299, _3293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _3219, tmp7636
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1138, _1152, _1135
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7612, _1138, _3359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _3293, tmp7624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _1135, tmp7597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _1135, tmp7598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _3359, _2871, _3353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7597, tmp7598, _1128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7624, _2883, _3285
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7636, _2809, _3211
	vpaddd	%ymm17, %ymm6, %ymm6	# _1128, _2897, _3447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _3285, _2797, _3279
	vpxorq	%ymm7, %ymm16, %ymm16	# _3211, _2723, _3205
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7570, _3447, _3441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _3441, tmp7600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7600, _2735, _3433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _3433, _1128, _3427
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _3427, tmp7603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _3427, tmp7604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7604, tmp7603, _3421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _3421, _3447, _3415
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7600, _3415, _3409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _3409, tmp7606
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7606, _3433, _3401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _3401, _3421, _3395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _3395, tmp7609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _3395, tmp7610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7610, tmp7609, _3389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _3353, tmp7615
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _3353, tmp7616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7616, tmp7615, _3347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _3347, _3373, _3341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7612, _3341, _3335
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _3335, tmp7618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7618, _3359, _3327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _3327, _3347, _3321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _3321, tmp7621
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _3321, tmp7622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7622, tmp7621, _3315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _3279, tmp7627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _3279, tmp7628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _3315, _3415, _3151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7628, tmp7627, _3273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _3273, _3299, _3267
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7624, _3267, _3261
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _3261, tmp7630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7630, _3285, _3253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _3253, _3273, _3247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _3247, tmp7633
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _3247, tmp7634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7634, tmp7633, _3241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _3205, tmp7639
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _3205, tmp7640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _3241, _3341, _3077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7640, tmp7639, _3199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7606, _3077, _3071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _3199, _3225, _3193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _3071, tmp7660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7636, _3193, _3187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _3389, _3193, _1612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _3187, tmp7642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1612, tmp7630, _1618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7642, _3211, _3179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7642, _3151, _3145
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _1618, tmp7684
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _3145, tmp7648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _3179, _3199, _3173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7660, _3179, _3063
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7648, _3253, _3137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _3173, tmp7645
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _3063, _3241, _3057
	vpxorq	%ymm9, %ymm15, %ymm15	# _3137, _3315, _3131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _3173, tmp7646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7684, _3327, _1626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7646, tmp7645, _3167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _3131, tmp7651
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1626, _3389, _1632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _3131, tmp7652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _3167, _3267, _3003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7652, tmp7651, _3125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7618, _3003, _2997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _3125, _3151, _3119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _2997, tmp7672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7648, _3119, _3113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7672, _3401, _2989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _3113, tmp7654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _2989, _3167, _2983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7654, _3137, _3105
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _3105, _3125, _3099
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _3099, tmp7657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _3099, tmp7658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7658, tmp7657, _3093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _3057, tmp7663
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _3057, tmp7664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7664, tmp7663, _3051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _3051, _3077, _3045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7660, _3045, _3039
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _3093, _3045, _4318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _3039, tmp7666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7666, _3063, _3031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _3031, _3051, _3025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _3025, tmp7669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _3025, tmp7670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7670, tmp7669, _3019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _2983, tmp7675
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _2983, tmp7676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7676, tmp7675, _2977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _2977, _3003, _2971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7672, _2971, _2965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _3019, _2971, _4176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _2965, tmp7678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7678, _2989, _2957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7678, _4318, _4302
	vpxorq	%ymm5, %ymm16, %ymm16	# _2957, _2977, _2951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _4302, tmp7708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _2951, tmp7681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _2951, tmp7682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7682, tmp7681, _2945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _1632, tmp7687
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _1632, tmp7688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7687, tmp7688, _1638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _1638, _1612, _1644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1644, tmp7684, _1650
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _2945, _1644, _4036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _1650, tmp7690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7654, _4036, _4019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7690, _1626, _1658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7690, _4176, _4162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _4019, tmp7732
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1658, _1638, _1664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7708, _1658, _4287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _4162, tmp7720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _1664, tmp7693
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _1664, tmp7694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _4287, _3093, _4281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7693, tmp7694, _1670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7720, _3105, _4147
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7732, _3031, _4001
	vpaddd	%ymm17, %ymm6, %ymm6	# _1670, _3119, _4452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _4147, _3019, _4139
	vpxorq	%ymm7, %ymm16, %ymm16	# _4001, _2945, _3985
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7666, _4452, _4444
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _4444, tmp7696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7696, _2957, _4429
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _4429, _1670, _4423
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _4423, tmp7699
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _4423, tmp7700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7700, tmp7699, _4409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _4409, _4452, _4396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7696, _4396, _4380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _4380, tmp7702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7702, _4429, _4365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _4365, _4409, _4357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _4357, tmp7705
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _4357, tmp7706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7706, tmp7705, _4351
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _4281, tmp7711
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _4281, tmp7712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7712, tmp7711, _4267
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _4267, _4318, _4259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7708, _4259, _4246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _4246, tmp7714
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7714, _4287, _4228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _4228, _4267, _4215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _4215, tmp7717
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _4215, tmp7718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7718, tmp7717, _4209
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _4139, tmp7723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _4139, tmp7724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _4209, _4396, _3805
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7724, tmp7723, _4133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _4133, _4176, _4117
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7720, _4117, _4104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _4104, tmp7726
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7726, _4147, _4086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _4086, _4133, _4075
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _4075, tmp7729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _4075, tmp7730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7730, tmp7729, _4067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _3985, tmp7735
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _3985, tmp7736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _4067, _4259, _3663
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7736, tmp7735, _3965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7702, _3663, _3657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _3965, _4036, _3937
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _3657, tmp7756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7732, _3937, _3931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _4351, _3937, _1720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _3931, tmp7738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1720, tmp7726, _1726
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7738, _4001, _3899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7738, _3805, _3799
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _1726, tmp7780
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _3799, tmp7744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _3899, _3965, _3871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7756, _3899, _3641
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7744, _4086, _3781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _3871, tmp7741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _3641, _4067, _3628
	vpxorq	%ymm9, %ymm15, %ymm15	# _3781, _4209, _3768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _3871, tmp7742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7780, _4228, _1734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7742, tmp7741, _3865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _3768, tmp7747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1734, _4351, _1740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _3768, tmp7748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _3865, _4117, _3523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7748, tmp7747, _3754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7714, _3523, _3515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _3754, _3805, _3741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _3515, tmp7768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7744, _3741, _3733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7768, _4365, _3507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _3733, tmp7750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _3507, _3865, _3501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7750, _3781, _3725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _3725, _3754, _3709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _3709, tmp7753
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _3709, tmp7754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7754, tmp7753, _3696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _3628, tmp7759
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _3628, tmp7760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7760, tmp7759, _3612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _3612, _3663, _3604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7756, _3604, _3591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _3696, _3604, _5295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _3591, tmp7762
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7762, _3641, _3583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _3583, _3612, _3569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _3569, tmp7765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _3569, tmp7766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7766, tmp7765, _3556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _3501, tmp7771
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _3501, tmp7772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7772, tmp7771, _3495
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _3495, _3523, _3489
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7768, _3489, _3483
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _3556, _3489, _5155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _3483, tmp7774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7774, _3507, _3475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7774, _5295, _5289
	vpxorq	%ymm5, %ymm16, %ymm16	# _3475, _3495, _3469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _5289, tmp7804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _3469, tmp7777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _3469, tmp7778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7778, tmp7777, _3463
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _1740, tmp7783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _1740, tmp7784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7783, tmp7784, _1746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _1746, _1720, _1752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1752, tmp7780, _1758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _3463, _1752, _5013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _1758, tmp7786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7750, _5013, _5005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7786, _1734, _1766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7786, _5155, _5147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _5005, tmp7828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1766, _1746, _1772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7804, _1766, _5273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _5147, tmp7816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _1772, tmp7789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _1772, tmp7790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _5273, _3696, _5260
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7789, tmp7790, _1778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7816, _3725, _5131
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7828, _3583, _4997
	vpaddd	%ymm17, %ymm6, %ymm6	# _1778, _3741, _5437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _5131, _3556, _5123
	vpxorq	%ymm7, %ymm16, %ymm16	# _4997, _3463, _4981
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7762, _5437, _5431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _5431, tmp7792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7792, _3475, _5413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _5413, _1778, _5400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _5400, tmp7795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _5400, tmp7796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7796, tmp7795, _5386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _5386, _5437, _5373
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7792, _5373, _5365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _5365, tmp7798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7798, _5413, _5357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _5357, _5386, _5341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _5341, tmp7801
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _5341, tmp7802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7802, tmp7801, _5328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _5260, tmp7807
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _5260, tmp7808
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7808, tmp7807, _5244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _5244, _5295, _5236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7804, _5236, _5223
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _5223, tmp7810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7810, _5273, _5215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _5215, _5244, _5201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _5201, tmp7813
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _5201, tmp7814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7814, tmp7813, _5188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _5123, tmp7819
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _5123, tmp7820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _5188, _5373, _4876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7820, tmp7819, _5110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _5110, _5155, _5094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7816, _5094, _5083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _5083, tmp7822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7822, _5131, _5073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _5073, _5110, _5059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _5059, tmp7825
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _5059, tmp7826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7826, tmp7825, _5051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _4981, tmp7831
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _4981, tmp7832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _5051, _5236, _4734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7832, tmp7831, _4968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7798, _4734, _4723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _4968, _5013, _4954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _4723, tmp7852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7828, _4954, _4941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _5328, _4954, _1828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _4941, tmp7834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1828, tmp7822, _1834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7834, _4997, _4931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7834, _4876, _4863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _1834, tmp7876
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _4863, tmp7840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _4931, _4968, _4925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7852, _4931, _4713
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7840, _5073, _4855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _4925, tmp7837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _4713, _5051, _4699
	vpxorq	%ymm9, %ymm15, %ymm15	# _4855, _5188, _4841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _4925, tmp7838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7876, _5215, _1842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7838, tmp7837, _4909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _4841, tmp7843
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1842, _5328, _1848
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _4841, tmp7844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _4909, _5094, _4594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7844, tmp7843, _4828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7810, _4594, _4581
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _4828, _4876, _4812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _4581, tmp7864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7840, _4812, _4804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7864, _5357, _4571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _4804, tmp7846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _4571, _4909, _4565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7846, _4855, _4789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _4789, _4828, _4783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _4783, tmp7849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _4783, tmp7850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7850, tmp7849, _4769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _4699, tmp7855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _4699, tmp7856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7856, tmp7855, _4691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _4691, _4734, _4678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7852, _4678, _4662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _4769, _4678, _6281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _4662, tmp7858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7858, _4713, _4647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _4647, _4691, _4641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _4641, tmp7861
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _4641, tmp7862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7862, tmp7861, _4627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _4565, tmp7867
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _4565, tmp7868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7868, tmp7867, _4549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _4549, _4594, _4536
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7864, _4536, _4522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _4627, _4536, _6139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _4522, tmp7870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7870, _4571, _4507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7870, _6281, _6268
	vpxorq	%ymm5, %ymm16, %ymm16	# _4507, _4549, _4499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _6268, tmp7900
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _4499, tmp7873
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _4499, tmp7874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7874, tmp7873, _4493
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _1848, tmp7879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _1848, tmp7880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7879, tmp7880, _1854
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _1854, _1828, _1860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1860, tmp7876, _1866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _4493, _1860, _6005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _1866, tmp7882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7846, _6005, _5989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7882, _1842, _1874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7882, _6139, _6131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _5989, tmp7924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1874, _1854, _1880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7900, _1874, _6250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _6131, tmp7912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _1880, tmp7885
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _1880, tmp7886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _6250, _4769, _6237
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7885, tmp7886, _1886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7912, _4789, _6108
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7924, _4647, _5974
	vpaddd	%ymm17, %ymm6, %ymm6	# _1886, _4812, _6421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _6108, _4627, _6100
	vpxorq	%ymm7, %ymm16, %ymm16	# _5974, _4493, _5958
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7858, _6421, _6408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _6408, tmp7888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7888, _4507, _6390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _6390, _1886, _6379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _6379, tmp7891
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _6379, tmp7892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7892, tmp7891, _6371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _6371, _6421, _6365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7888, _6365, _6349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _6349, tmp7894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7894, _6390, _6334
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _6334, _6371, _6318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _6318, tmp7897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _6318, tmp7898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7898, tmp7897, _6307
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _6237, tmp7903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _6237, tmp7904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7904, tmp7903, _6229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _6229, _6281, _6223
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7900, _6223, _6209
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _6209, tmp7906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7906, _6250, _6192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _6192, _6229, _6178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _6178, tmp7909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _6178, tmp7910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7910, tmp7909, _6165
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _6100, tmp7915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _6100, tmp7916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _6165, _6365, _5863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7916, tmp7915, _6087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _6087, _6139, _6081
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7912, _6081, _6067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _6067, tmp7918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp7918, _6108, _6052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _6052, _6087, _6036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _6036, tmp7921
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _6036, tmp7922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7922, tmp7921, _6028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _5958, tmp7927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _5958, tmp7928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _6028, _6223, _5721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7928, tmp7927, _5947
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7894, _5721, _5707
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _5947, _6005, _5939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _5707, tmp7948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7924, _5939, _5933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _6307, _5939, _1936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _5933, tmp7930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1936, tmp7918, _1942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp7930, _5974, _5915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7930, _5863, _5849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _1942, tmp7972
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _5849, tmp7936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _5915, _5947, _5902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7948, _5915, _5692
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7936, _6052, _5832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _5902, tmp7933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _5692, _6028, _5676
	vpxorq	%ymm9, %ymm15, %ymm15	# _5832, _6165, _5818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _5902, tmp7934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7972, _6192, _1950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7934, tmp7933, _5886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _5818, tmp7939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1950, _6307, _1956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _5818, tmp7940
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _5886, _6081, _5579
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7940, tmp7939, _5805
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7906, _5579, _5573
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _5805, _5863, _5797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _5573, tmp7960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp7936, _5797, _5791
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7960, _6334, _5555
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _5791, tmp7942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _5555, _5886, _5542
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp7942, _5832, _5773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _5773, _5805, _5760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _5760, tmp7945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _5760, tmp7946
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp7946, tmp7945, _5746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _5676, tmp7951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _5676, tmp7952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7952, tmp7951, _5668
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _5668, _5721, _5655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7948, _5655, _5649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _5746, _5655, _7258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _5649, tmp7954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp7954, _5692, _5633
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _5633, _5668, _5620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _5620, tmp7957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _5620, tmp7958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp7958, tmp7957, _5604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _5542, tmp7963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _5542, tmp7964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7964, tmp7963, _5526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _5526, _5579, _5515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp7960, _5515, _5507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _5604, _5515, _7116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _5507, tmp7966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp7966, _5555, _5491
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7966, _7258, _7245
	vpxorq	%ymm5, %ymm16, %ymm16	# _5491, _5526, _5483
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _7245, tmp7996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _5483, tmp7969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _5483, tmp7970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp7970, tmp7969, _5470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _1956, tmp7975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _1956, tmp7976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7975, tmp7976, _1962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _1962, _1936, _1968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _1968, tmp7972, _1974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _5470, _1968, _6982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _1974, tmp7978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp7942, _6982, _6966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp7978, _1950, _1982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp7978, _7116, _7108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _6966, tmp8020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _1982, _1962, _1988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp7996, _1982, _7235
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _7108, tmp8008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _1988, tmp7981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _1988, tmp7982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _7235, _5746, _7229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp7981, tmp7982, _1994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8008, _5773, _7093
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8020, _5633, _6951
	vpaddd	%ymm17, %ymm6, %ymm6	# _1994, _5797, _7398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _7093, _5604, _7087
	vpxorq	%ymm7, %ymm16, %ymm16	# _6951, _5470, _6945
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7954, _7398, _7387
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _7387, tmp7984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7984, _5491, _7377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _7377, _1994, _7363
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _7363, tmp7987
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _7363, tmp7988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7988, tmp7987, _7355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _7355, _7398, _7342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp7984, _7342, _7326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _7326, tmp7990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp7990, _7377, _7311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _7311, _7355, _7305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _7305, tmp7993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _7305, tmp7994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp7994, tmp7993, _7291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _7229, tmp7999
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _7229, tmp8000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8000, tmp7999, _7213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _7213, _7258, _7200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp7996, _7200, _7186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _7186, tmp8002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8002, _7235, _7171
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _7171, _7213, _7163
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _7163, tmp8005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _7163, tmp8006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8006, tmp8005, _7157
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _7087, tmp8011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _7087, tmp8012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _7157, _7342, _6840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8012, tmp8011, _7073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _7073, _7116, _7060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8008, _7060, _7044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _7044, tmp8014
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8014, _7093, _7029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _7029, _7073, _7021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _7021, tmp8017
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _7021, tmp8018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8018, tmp8017, _7015
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _6945, tmp8023
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _6945, tmp8024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _7015, _7200, _6700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8024, tmp8023, _6931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp7990, _6700, _6684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _6931, _6982, _6923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _6684, tmp8044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8020, _6923, _6910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _7291, _6923, _2044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _6910, tmp8026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2044, tmp8014, _2050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8026, _6951, _6892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8026, _6840, _6826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2050, tmp8068
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _6826, tmp8032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _6892, _6931, _6879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8044, _6892, _6669
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8032, _7029, _6811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _6879, tmp8029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _6669, _7015, _6661
	vpxorq	%ymm9, %ymm15, %ymm15	# _6811, _7157, _6803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _6879, tmp8030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8068, _7171, _2058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8030, tmp8029, _6873
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _6803, tmp8035
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2058, _7291, _2064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _6803, tmp8036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _6873, _7060, _6563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8036, tmp8035, _6797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8002, _6563, _6550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _6797, _6840, _6781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _6550, tmp8056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8032, _6781, _6768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8056, _7311, _6532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _6768, tmp8038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _6532, _6873, _6519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8038, _6811, _6750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _6750, _6797, _6739
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _6739, tmp8041
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _6739, tmp8042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8042, tmp8041, _6731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _6661, tmp8047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _6661, tmp8048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8048, tmp8047, _6655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _6655, _6700, _6641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8044, _6641, _6628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _6731, _6641, _8243
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _6628, tmp8050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8050, _6669, _6610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _6610, _6655, _6597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _6597, tmp8053
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _6597, tmp8054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8054, tmp8053, _6589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _6519, tmp8059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _6519, tmp8060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8060, tmp8059, _6513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _6513, _6563, _6499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8056, _6499, _6491
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _6589, _6499, _8101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _6491, tmp8062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8062, _6532, _6468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8062, _8243, _8237
	vpxorq	%ymm5, %ymm16, %ymm16	# _6468, _6513, _6460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _8237, tmp8092
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _6460, tmp8065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _6460, tmp8066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8066, tmp8065, _6447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _2064, tmp8071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _2064, tmp8072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8071, tmp8072, _2070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _2070, _2044, _2076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2076, tmp8068, _2082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _6447, _2076, _7959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2082, tmp8074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8038, _7959, _7953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8074, _2058, _2090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8074, _8101, _8095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _7953, tmp8116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2090, _2070, _2096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8092, _2090, _8219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _8095, tmp8104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _2096, tmp8077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _2096, tmp8078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _8219, _6731, _8206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8077, tmp8078, _2102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8104, _6750, _8077
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8116, _6610, _7937
	vpaddd	%ymm17, %ymm6, %ymm6	# _2102, _6781, _8385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _8077, _6589, _8064
	vpxorq	%ymm7, %ymm16, %ymm16	# _7937, _6447, _7924
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8050, _8385, _8371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _8371, tmp8080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8080, _6468, _8356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _8356, _2102, _8340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _8340, tmp8083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _8340, tmp8084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8084, tmp8083, _8332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _8332, _8385, _8319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8080, _8319, _8313
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _8313, tmp8086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8086, _8356, _8297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _8297, _8332, _8284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _8284, tmp8089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _8284, tmp8090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8090, tmp8089, _8268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _8206, tmp8095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _8206, tmp8096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8096, tmp8095, _8190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _8190, _8243, _8179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8092, _8179, _8171
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _8171, tmp8098
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8098, _8219, _8155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _8155, _8190, _8147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _8147, tmp8101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _8147, tmp8102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8102, tmp8101, _8134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _8064, tmp8107
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _8064, tmp8108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _8134, _8319, _7819
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8108, tmp8107, _8050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _8050, _8101, _8037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8104, _8037, _8029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _8029, tmp8110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8110, _8077, _8021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _8021, _8050, _8005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _8005, tmp8113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _8005, tmp8114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8114, tmp8113, _7992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _7924, tmp8119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _7924, tmp8120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _7992, _8179, _7677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8120, tmp8119, _7908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8086, _7677, _7669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _7908, _7959, _7900
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _7669, tmp8140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8116, _7900, _7887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _8268, _7900, _2152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _7887, tmp8122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2152, tmp8110, _2158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8122, _7937, _7879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8122, _7819, _7811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2158, tmp8164
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _7811, tmp8128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _7879, _7908, _7865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8140, _7879, _7661
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8128, _8021, _7795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _7865, tmp8125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _7661, _7992, _7645
	vpxorq	%ymm9, %ymm15, %ymm15	# _7795, _8134, _7787
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _7865, tmp8126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8164, _8155, _2166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8126, tmp8125, _7852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _7787, tmp8131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2166, _8268, _2172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _7787, tmp8132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _7852, _8037, _7540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8132, tmp8131, _7774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8098, _7540, _7527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _7774, _7819, _7758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _7527, tmp8152
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8128, _7758, _7747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8152, _8297, _7519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _7747, tmp8134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _7519, _7852, _7505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8134, _7795, _7737
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _7737, _7774, _7723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _7723, tmp8137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _7723, tmp8138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8138, tmp8137, _7715
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _7645, tmp8143
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _7645, tmp8144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8144, tmp8143, _7632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _7632, _7677, _7618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8140, _7618, _7605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _7715, _7618, _9227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _7605, tmp8146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8146, _7661, _7595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _7595, _7632, _7589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _7589, tmp8149
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _7589, tmp8150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8150, tmp8149, _7573
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _7505, tmp8155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _7505, tmp8156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8156, tmp8155, _7492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _7492, _7540, _7476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8152, _7476, _7468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _7573, _7476, _9085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _7468, tmp8158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8158, _7519, _7453
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8158, _9227, _9214
	vpxorq	%ymm5, %ymm16, %ymm16	# _7453, _7492, _7447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _9214, tmp8188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _7447, tmp8161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _7447, tmp8162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8162, tmp8161, _7433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _2172, tmp8167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _2172, tmp8168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8167, tmp8168, _2178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _2178, _2152, _2184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2184, tmp8164, _2190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _7433, _2184, _8945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2190, tmp8170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8134, _8945, _8932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8170, _2166, _2198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8170, _9085, _9072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _8932, tmp8212
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2198, _2178, _2204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8188, _2198, _9196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _9072, tmp8200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _2204, tmp8173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _2204, tmp8174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _9196, _7715, _9183
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8173, tmp8174, _2210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8200, _7737, _9054
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8212, _7595, _8914
	vpaddd	%ymm17, %ymm6, %ymm6	# _2210, _7758, _9311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _9054, _7573, _9043
	vpxorq	%ymm7, %ymm16, %ymm16	# _8914, _7433, _8901
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8146, _9311, _9305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _9305, tmp8176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8176, _7453, _9297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _9297, _2210, _9291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _9291, tmp8179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _9291, tmp8180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8180, tmp8179, _9285
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _9285, _9311, _9279
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8176, _9279, _9273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _9273, tmp8182
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8182, _9297, _9265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _9265, _9285, _9259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _9259, tmp8185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _9259, tmp8186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8186, tmp8185, _9253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _9183, tmp8191
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _9183, tmp8192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8192, tmp8191, _9177
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _9177, _9227, _9163
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8188, _9163, _9155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _9155, tmp8194
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8194, _9196, _9132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _9132, _9177, _9124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _9124, tmp8197
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _9124, tmp8198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8198, tmp8197, _9111
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _9043, tmp8203
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _9043, tmp8204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _9111, _9279, _8803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8204, tmp8203, _9035
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _9035, _9085, _9029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8200, _9029, _9013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _9013, tmp8206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8206, _9054, _8998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _8998, _9035, _8982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _8982, tmp8209
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _8982, tmp8210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8210, tmp8209, _8971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _8901, tmp8215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _8901, tmp8216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _8971, _9163, _8669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8216, tmp8215, _8893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8182, _8669, _8653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _8893, _8945, _8887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _8653, tmp8236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8212, _8887, _8873
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _9253, _8887, _2260
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _8873, tmp8218
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2260, tmp8206, _2266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8218, _8914, _8856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8218, _8803, _8795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2266, tmp8260
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _8795, tmp8224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _8856, _8893, _8842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8236, _8856, _8638
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8224, _8998, _8772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _8842, tmp8221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _8638, _8971, _8622
	vpxorq	%ymm9, %ymm15, %ymm15	# _8772, _9111, _8764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _8842, tmp8222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8260, _9132, _2274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8222, tmp8221, _8829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _8764, tmp8227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2274, _9253, _2280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _8764, tmp8228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _8829, _9029, _8527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8228, tmp8227, _8751
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8194, _8527, _8513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _8751, _8803, _8745
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _8513, tmp8248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8224, _8745, _8731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8248, _9265, _8496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _8731, tmp8230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _8496, _8829, _8482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8230, _8772, _8716
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _8716, _8751, _8700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _8700, tmp8233
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _8700, tmp8234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8234, tmp8233, _8692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _8622, tmp8239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _8622, tmp8240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8240, tmp8239, _8611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _8611, _8669, _8603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8236, _8603, _8597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _8692, _8603, _9755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _8597, tmp8242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8242, _8638, _8579
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _8579, _8611, _8566
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _8566, tmp8245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _8566, tmp8246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8246, tmp8245, _8550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _8482, tmp8251
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _8482, tmp8252
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8252, tmp8251, _8469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _8469, _8527, _8461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8248, _8461, _8455
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _8550, _8461, _9681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _8455, tmp8254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8254, _8496, _8437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8254, _9755, _9749
	vpxorq	%ymm5, %ymm16, %ymm16	# _8437, _8469, _8424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _9749, tmp8284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _8424, tmp8257
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _8424, tmp8258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8258, tmp8257, _8410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _2280, tmp8263
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _2280, tmp8264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8263, tmp8264, _2286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _2286, _2260, _2292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2292, tmp8260, _2298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _8410, _2292, _9607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2298, tmp8266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8230, _9607, _9601
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8266, _2274, _2306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8266, _9681, _9675
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _9601, tmp8308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2306, _2286, _2312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8284, _2306, _9741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _9675, tmp8296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _2312, tmp8269
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _2312, tmp8270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _9741, _8692, _9735
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8269, tmp8270, _2318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8296, _8716, _9667
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8308, _8579, _9593
	vpaddd	%ymm17, %ymm6, %ymm6	# _2318, _8745, _9829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _9667, _8550, _9661
	vpxorq	%ymm7, %ymm16, %ymm16	# _9593, _8410, _9587
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8242, _9829, _9823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _9823, tmp8272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8272, _8437, _9815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _9815, _2318, _9809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _9809, tmp8275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _9809, tmp8276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8276, tmp8275, _9803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _9803, _9829, _9797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8272, _9797, _9791
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _9791, tmp8278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8278, _9815, _9783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _9783, _9803, _9777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _9777, tmp8281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _9777, tmp8282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8282, tmp8281, _9771
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _9735, tmp8287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _9735, tmp8288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8288, tmp8287, _9729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _9729, _9755, _9723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8284, _9723, _9717
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _9717, tmp8290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8290, _9741, _9709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _9709, _9729, _9703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _9703, tmp8293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _9703, tmp8294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8294, tmp8293, _9697
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _9661, tmp8299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _9661, tmp8300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _9697, _9797, _9533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8300, tmp8299, _9655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _9655, _9681, _9649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8296, _9649, _9643
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _9643, tmp8302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8302, _9667, _9635
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _9635, _9655, _9629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _9629, tmp8305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _9629, tmp8306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8306, tmp8305, _9623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _9587, tmp8311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _9587, tmp8312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _9623, _9723, _9459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8312, tmp8311, _9581
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8278, _9459, _9453
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _9581, _9607, _9575
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _9453, tmp8332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8308, _9575, _9569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _9771, _9575, _2368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _9569, tmp8314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2368, tmp8302, _2374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8314, _9593, _9561
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8314, _9533, _9527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2374, tmp8356
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _9527, tmp8320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm16	# _9561, _9581, _9555
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8332, _9561, _9445
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8320, _9635, _9519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _9555, tmp8317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _9445, _9623, _9439
	vpxorq	%ymm9, %ymm15, %ymm15	# _9519, _9697, _9513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _9555, tmp8318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8356, _9709, _2382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8318, tmp8317, _9549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm18	#, _9513, tmp8323
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2382, _9771, _2388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _9513, tmp8324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _9549, _9649, _9385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8324, tmp8323, _9507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8290, _9385, _9379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _9507, _9533, _9501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _9379, tmp8344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8320, _9501, _9495
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8344, _9783, _9371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _9495, tmp8326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _9371, _9549, _9365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8326, _9519, _9487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _9487, _9507, _9481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm18	#, _9481, tmp8329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _9481, tmp8330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm18, %ymm15	# tmp8330, tmp8329, _9475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm18	#, _9439, tmp8335
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _9439, tmp8336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8336, tmp8335, _9433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _9433, _9459, _9427
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8332, _9427, _9421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _9475, _9427, _10273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _9421, tmp8338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8338, _9445, _9413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _9413, _9433, _9407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm18	#, _9407, tmp8341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _9407, tmp8342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm18, %ymm14	# tmp8342, tmp8341, _9401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm18	#, _9365, tmp8347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _9365, tmp8348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8348, tmp8347, _9359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _9359, _9385, _9353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8344, _9353, _9347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _9401, _9353, _10199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _9347, tmp8350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8350, _9371, _9339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8350, _10273, _10267
	vpxorq	%ymm5, %ymm16, %ymm16	# _9339, _9359, _9333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _10267, tmp8380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm16, %ymm18	#, _9333, tmp8353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm16, %ymm16	#, _9333, tmp8354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm18, %ymm16	# tmp8354, tmp8353, _9327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _2388, tmp8359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _2388, tmp8360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8359, tmp8360, _2394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm10, %ymm10	# _2394, _2368, _2400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2400, tmp8356, _2406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _9327, _2400, _10125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2406, tmp8362
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8326, _10125, _10119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8362, _2382, _2414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8362, _10199, _10193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _10119, tmp8404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm17, %ymm17	# _2414, _2394, _2420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8380, _2414, _10259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _10193, tmp8392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _2420, tmp8365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _2420, tmp8366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _10259, _9475, _10253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm18, %ymm17, %ymm17	# tmp8365, tmp8366, _2426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8392, _9487, _10185
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8404, _9413, _10111
	vpaddd	%ymm17, %ymm6, %ymm6	# _2426, _9501, _10347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _10185, _9401, _10179
	vpxorq	%ymm7, %ymm16, %ymm16	# _10111, _9327, _10105
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8338, _10347, _10341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _10341, tmp8368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8368, _9339, _10333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _10333, _2426, _10327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm17, %ymm18	#, _10327, tmp8371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm17, %ymm17	#, _10327, tmp8372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm17	# tmp8372, tmp8371, _10321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm17, %ymm6, %ymm6	# _10321, _10347, _10315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm6, %ymm1	# tmp8368, _10315, _10309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _10309, tmp8374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# tmp8374, _10333, _10301
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm17, %ymm17	# _10301, _10321, _10295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm18	#, _10295, tmp8377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _10295, tmp8378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm18, %ymm18	# tmp8378, tmp8377, _10289
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm17	#, _10253, tmp8383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _10253, tmp8384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm17, %ymm15	# tmp8384, tmp8383, _10247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm12	# _10247, _10273, _10241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm12, %ymm4	# tmp8380, _10241, _10235
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _10235, tmp8386
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm8	# tmp8386, _10259, _10227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm15, %ymm15	# _10227, _10247, _10221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm17	#, _10221, tmp8389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _10221, tmp8390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm17, %ymm15	# tmp8390, tmp8389, _10215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm17	#, _10179, tmp8395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _10179, tmp8396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _10215, _10315, _10051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm17, %ymm14	# tmp8396, tmp8395, _10173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm11, %ymm11	# _10173, _10199, _10167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm2, %ymm11, %ymm2	# tmp8392, _10167, _10161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _10161, tmp8398
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm9, %ymm9	# tmp8398, _10185, _10153
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm14, %ymm14	# _10153, _10173, _10147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm17	#, _10147, tmp8401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _10147, tmp8402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm17, %ymm14	# tmp8402, tmp8401, _10141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm17	#, _10105, tmp8407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _10105, tmp8408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm12	# _10141, _10241, _9977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm17, %ymm16	# tmp8408, tmp8407, _10099
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8374, _9977, _9971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm10, %ymm10	# _10099, _10125, _10093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm1, %ymm1	# tmp7505, _9971, tmp8428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm10, %ymm3	# tmp8404, _10093, _10087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm18, %ymm10, %ymm10	# _10289, _10093, _2476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _10087, tmp8410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2476, tmp8398, _2482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp8410, _10111, _10079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8410, _10051, _10045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm2, %ymm2	# tmp7505, _2482, tmp8452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm16, %ymm17	# _10079, _10099, _10073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8428, _10079, _9963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm3, %ymm3	# tmp7505, _10045, tmp8416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _9963, _10141, _9957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm17, %ymm16	#, _10073, tmp8413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8416, _10153, _10037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm19	#, _9957, tmp8431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm17, %ymm17	#, _10073, tmp8414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8452, _10227, _2490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _9957, tmp8432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm17, %ymm16, %ymm16	# tmp8414, tmp8413, _10067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _10037, _10215, _10031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm19, %ymm14	# tmp8432, tmp8431, _9951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm17	#, _10031, tmp8419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm16, %ymm11, %ymm11	# _10067, _10167, _9903
	vpaddd	%ymm14, %ymm12, %ymm12	# _9951, _9977, _9945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _10031, tmp8420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8386, _9903, _9897
	vpxorq	%ymm1, %ymm12, %ymm1	# tmp8428, _9945, _9939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm20, %ymm4, %ymm4	# tmp7505, _9897, tmp8440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm18, %ymm18	# _2490, _10289, _2496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm1, %ymm1	# tmp7511, _9939, tmp8434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8440, _10301, _9889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm17, %ymm15	# tmp8420, tmp8419, _10025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# tmp8434, _9963, _9931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm16, %ymm16	# _9889, _10067, _9883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _10025, _10051, _10019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm7, %ymm14, %ymm14	# _9931, _9951, _9925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm18, %ymm19	#, _2496, tmp8455
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm3, %ymm6, %ymm3	# tmp8416, _10019, _10013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm21	#, _9925, tmp8437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm22	#, _9925, tmp8438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm3, %ymm3	# tmp7511, _10013, tmp8422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm16, %ymm14	#, _9883, tmp8443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm18, %ymm18	#, _2496, tmp8456
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm9, %ymm9	# tmp8422, _10037, _10005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm16, %ymm16	#, _9883, tmp8444
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm19, %ymm18, %ymm18	# tmp8455, tmp8456, _2502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm9, %ymm15, %ymm15	# _10005, _10025, _9999
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm16, %ymm14, %ymm14	# tmp8444, tmp8443, _9877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm17	#, _9999, tmp8425
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm18, %ymm10, %ymm10	# _2502, _2476, _2508
	vpaddd	%ymm14, %ymm11, %ymm11	# _9877, _9903, _9871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _9999, tmp8426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm10, %ymm2, %ymm2	# _2508, tmp8452, _2514
	vpxorq	%ymm4, %ymm11, %ymm4	# tmp8440, _9871, _9865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm2, %ymm2	# tmp7511, _2514, tmp8458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm15, %ymm17, %ymm17	# tmp8426, tmp8425, _9993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm13, %ymm4, %ymm4	# tmp7511, _9865, tmp8446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# tmp8458, _2490, _2522
	vpaddd	%ymm17, %ymm31, %ymm17	# _9993, _398, _1331
	vpaddd	%ymm4, %ymm5, %ymm5	# tmp8446, _9889, _9857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm8, %ymm18, %ymm13	# _2522, _2502, _2528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%ecx, %ymm18	# tmp8466, tmp8465
	movl	$1634760805, %ecx	#, tmp8470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	%ymm5, %ymm14, %ymm14	# _9857, _9877, _9851
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm19	#, _2528, tmp8461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm18, %ymm12, %ymm12	# tmp8465, _9945, _1339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm14, %ymm16	#, _9851, tmp8449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _2528, tmp8462
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%ecx, %ymm18	# tmp8470, tmp8469
	movl	$1797285236, %ecx	#, tmp8475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm14, %ymm14	#, _9851, tmp8450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%ecx, %ymm20	# tmp8475, tmp8474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm19, %ymm13, %ymm13	# tmp8461, tmp8462, _2534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$2036477234, %ecx	#, tmp8479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vporq	%ymm14, %ymm16, %ymm16	# tmp8450, tmp8449, _9845
	vporq	%ymm22, %ymm21, %ymm19	# tmp8438, tmp8437, _9919
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm20, %ymm10, %ymm10	# tmp8474, _2508, _1335
	vpaddd	%ymm13, %ymm24, %ymm15	# _2534, _396, _1333
	vpaddd	%ymm30, %ymm16, %ymm16	# _402, _9845, _1327
	vpbroadcastd	%ecx, %ymm20	# tmp8479, tmp8478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:426:         switch ((padded_size - full_size) >> 5) {
	movq	%r8, %rcx	# padded_size, padded_size
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm27, %ymm19, %ymm19	# _400, _9919, _1329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm17, %ymm15, %ymm13	# _1331, _1333, tmp8485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:426:         switch ((padded_size - full_size) >> 5) {
	subq	%rsi, %rcx	# full_size, padded_size
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm16, %ymm19, %ymm14	# _1327, _1329, tmp8490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:426:         switch ((padded_size - full_size) >> 5) {
	movq	%rcx, %r8	# _108, _109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm18, %ymm6, %ymm6	# tmp8469, _10019, _1341
	vpaddd	%ymm20, %ymm11, %ymm20	# tmp8478, _9871, _1337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm12, %ymm6, %ymm18	# _1339, _1341, tmp8471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:426:         switch ((padded_size - full_size) >> 5) {
	shrq	$5, %r8	#, _109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm12, %ymm6, %ymm6	# _1339, _1341, tmp8491
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm10, %ymm20, %ymm11	# _1335, _1337, tmp8480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm10, %ymm20, %ymm20	# _1335, _1337, tmp8492
	vpunpckhdq	%ymm17, %ymm15, %ymm10	# _1331, _1333, tmp8493
	vpunpckhdq	%ymm16, %ymm19, %ymm17	# _1327, _1329, tmp8494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm14, %ymm13, %ymm16	# tmp8490, tmp8485, _1275
	vpunpcklqdq	%ymm11, %ymm18, %ymm15	# tmp8480, tmp8471, _1276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm20, %ymm6, %ymm12	# tmp8492, tmp8491, _1270
	vpunpckhqdq	%ymm14, %ymm13, %ymm14	# tmp8490, tmp8485, _1273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm20, %ymm6, %ymm13	# tmp8492, tmp8491, _1272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm16, %ymm6	# _1275, _1275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm0, %ymm0	# tmp8434, _760, _1313
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm11, %ymm18, %ymm11	# tmp8480, tmp8471, _1274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm6, %ymm15, %ymm6	#, _1275, _1276, _1268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm25, %ymm8, %ymm8	# _406, _2522, _1322
	vpaddd	%ymm29, %ymm7, %ymm7	# _410, _9931, _1316
	vpaddd	%ymm23, %ymm4, %ymm4	# _412, tmp8446, _1310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm17, %ymm10, %ymm18	# tmp8494, tmp8493, _1271
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm26, %ymm5	# _9857, _404, _1325
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm17, %ymm10, %ymm10	# tmp8494, tmp8493, _1269
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm6, %ymm17	# _1268, _1268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	736(%rsp), %ymm3, %ymm3	# %sfp, tmp8422, _1304
	vpaddd	%ymm28, %ymm9, %ymm6	# _408, _10005, _1319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm8, %ymm5, %ymm19	# _1322, _1325, tmp8506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	768(%rsp), %ymm2, %ymm1	# %sfp, tmp8458, _1307
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm6, %ymm9	# _1316, _1319, tmp8509
	vpunpckldq	%ymm4, %ymm0, %ymm20	# _1310, _1313, tmp8512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm8, %ymm5, %ymm2	# _1322, _1325, tmp8516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm3, %ymm1, %ymm21	# _1304, _1307, tmp8515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm7, %ymm6, %ymm6	# _1316, _1319, tmp8517
	vpunpckhdq	%ymm4, %ymm0, %ymm0	# _1310, _1313, tmp8518
	vpunpckhdq	%ymm3, %ymm1, %ymm1	# _1304, _1307, tmp8519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm21, %ymm20, %ymm7	# tmp8515, tmp8512, _1235
	vpunpcklqdq	%ymm9, %ymm19, %ymm3	# tmp8509, tmp8506, _1236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm21, %ymm20, %ymm8	# tmp8515, tmp8512, _1233
	vpunpckhqdq	%ymm9, %ymm19, %ymm9	# tmp8509, tmp8506, _1234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm6, %ymm2, %ymm4	# tmp8517, tmp8516, _1232
	vpunpcklqdq	%ymm1, %ymm0, %ymm19	# tmp8519, tmp8518, _1231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:426:         switch ((padded_size - full_size) >> 5) {
	cmpq	$480, %rcx	#, _108
	ja	.L5	#,
	leaq	.L7(%rip), %rsi	#, tmp8528
	movslq	(%rsi,%r8,4), %rcx	#, tmp8530
	addq	%rsi, %rcx	# tmp8528, tmp8531
	notrack jmp	*%rcx	# tmp8531
	.section	.rodata
	.align 4
	.align 4
.L7:
	.long	.L5-.L7
	.long	.L5-.L7
	.long	.L20-.L7
	.long	.L19-.L7
	.long	.L18-.L7
	.long	.L17-.L7
	.long	.L16-.L7
	.long	.L15-.L7
	.long	.L14-.L7
	.long	.L13-.L7
	.long	.L12-.L7
	.long	.L11-.L7
	.long	.L10-.L7
	.long	.L9-.L7
	.long	.L8-.L7
	.long	.L6-.L7
	.text
.L6:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm10, %ymm12, %ymm5	#, _1269, _1270, tmp8533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	448(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 448B], tmp8533, _1344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 448(%rdx)	# _1344, MEM[(__m256i * {ref-all})curr_out_711 + 448B]
.L8:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm19, %ymm5	# _1231, _1231
	vperm2i128	$49, %ymm5, %ymm4, %ymm5	#, _1231, _1232, tmp8535
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	416(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 416B], tmp8535, _1349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 416(%rdx)	# _1349, MEM[(__m256i * {ref-all})curr_out_711 + 416B]
.L9:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm18, %ymm5	# _1271, _1271
	vperm2i128	$49, %ymm5, %ymm13, %ymm5	#, _1271, _1272, tmp8537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	384(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 384B], tmp8537, _1354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 384(%rdx)	# _1354, MEM[(__m256i * {ref-all})curr_out_711 + 384B]
.L10:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm8, %ymm9, %ymm5	#, _1233, _1234, tmp8539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	352(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 352B], tmp8539, _1359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 352(%rdx)	# _1359, MEM[(__m256i * {ref-all})curr_out_711 + 352B]
.L11:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm14, %ymm11, %ymm5	#, _1273, _1274, tmp8541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	320(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 320B], tmp8541, _1364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 320(%rdx)	# _1364, MEM[(__m256i * {ref-all})curr_out_711 + 320B]
.L12:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm7, %ymm3, %ymm5	#, _1235, _1236, tmp8543
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	288(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 288B], tmp8543, _1369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 288(%rdx)	# _1369, MEM[(__m256i * {ref-all})curr_out_711 + 288B]
.L13:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm16, %ymm5	# _1275, _1275
	vperm2i128	$49, %ymm5, %ymm15, %ymm5	#, _1275, _1276, tmp8545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	256(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_713 + 256B], tmp8545, _1374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, 256(%rdx)	# _1374, MEM[(__m256i * {ref-all})curr_out_711 + 256B]
.L14:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm6, %ymm2, %ymm2	# tmp8517, tmp8516, tmp8547
	vpunpckhqdq	%ymm1, %ymm0, %ymm0	# tmp8519, tmp8518, tmp8548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm0, %ymm2, %ymm0	#, tmp8548, tmp8547, tmp8549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	224(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_713 + 224B], tmp8549, _1379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 224(%rdx)	# _1379, MEM[(__m256i * {ref-all})curr_out_711 + 224B]
.L15:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm10, %ymm12, %ymm0	#, _1269, _1270, tmp8551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	192(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_713 + 192B], tmp8551, _1384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 192(%rdx)	# _1384, MEM[(__m256i * {ref-all})curr_out_711 + 192B]
.L16:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm19, %ymm6	# _1231, _1231
	vperm2i128	$32, %ymm6, %ymm4, %ymm0	#, _1231, _1232, tmp8553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	160(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_713 + 160B], tmp8553, _1389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 160(%rdx)	# _1389, MEM[(__m256i * {ref-all})curr_out_711 + 160B]
.L17:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa64	%ymm18, %ymm6	# _1271, _1271
	vperm2i128	$32, %ymm6, %ymm13, %ymm0	#, _1271, _1272, tmp8555
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	128(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_713 + 128B], tmp8555, _1394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 128(%rdx)	# _1394, MEM[(__m256i * {ref-all})curr_out_711 + 128B]
.L18:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm8, %ymm9, %ymm1	#, _1233, _1234, tmp8557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	96(%rax), %ymm1, %ymm1	# MEM[(const __m256i * {ref-all})curr_txt_713 + 96B], tmp8557, _1399
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm1, 96(%rdx)	# _1399, MEM[(__m256i * {ref-all})curr_out_711 + 96B]
.L19:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm14, %ymm11, %ymm11	#, _1273, _1274, tmp8559
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	64(%rax), %ymm11, %ymm1	# MEM[(const __m256i * {ref-all})curr_txt_713 + 64B], tmp8559, _1404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm1, 64(%rdx)	# _1404, MEM[(__m256i * {ref-all})curr_out_711 + 64B]
.L20:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm7, %ymm3, %ymm0	#, _1235, _1236, tmp8561
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	32(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_713 + 32B], tmp8561, _1409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 32(%rdx)	# _1409, MEM[(__m256i * {ref-all})curr_out_711 + 32B]
.L5:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxorq	(%rax), %ymm17, %ymm17	# *curr_txt_713, _1268, _1414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa64	%ymm17, (%rdx)	# _1414, *curr_out_711
.L4:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:451:         0, n[0], n[1], n[2]
	vmovd	8(%r10), %xmm0	# MEM[(const uint32_t *)nonce_286 + 8B], tmp9100
	vmovdqa	%xmm0, %xmm4	# tmp9100, working_state__I_lsm.240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:453:     const uint32_t cipher[16] = {
	vmovdqa	.LC9(%rip), %xmm0	#, tmp8565
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:449:         k[0], k[1], k[2], k[3],
	vmovdqu	(%rdi), %xmm5	# MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], MEM <const vector(4) unsigned int> [(const uint32_t *)key_284]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:453:     const uint32_t cipher[16] = {
	vmovdqa	.LC11(%rip), %xmm10	#, tmp9089
	movl	$10, %eax	#, ivtmp_10819
	vmovdqa32	.LC12(%rip), %xmm16	#, tmp9090
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:450:         k[4], k[5], k[6], k[7],
	vmovd	16(%rdi), %xmm14	# MEM[(const uint32_t *)key_284 + 16B], tmp9094
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:453:     const uint32_t cipher[16] = {
	vmovdqa	.LC13(%rip), %xmm13	#, tmp9091
	vmovdqa	%xmm5, %xmm3	# MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], _145
	vmovdqa	%xmm0, 896(%rsp)	# tmp8565, MEM <vector(4) unsigned int> [(unsigned int *)&cipher]
	vpxor	%xmm0, %xmm0, %xmm0	# tmp9092
	vmovdqa	%xmm0, %xmm6	# working_state__I_lsm.227, working_state__I_lsm.227
	vpshufd	$85, %xmm5, %xmm8	#, MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], working_state__I_lsm.231
	vmovdqa	.LC14(%rip), %xmm9	#, tmp9093
	vmovdqa	%xmm5, 912(%rsp)	# MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], MEM <vector(4) unsigned int> [(unsigned int *)&cipher + 16B]
	vpshufd	$170, %xmm5, %xmm15	#, MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], working_state__I_lsm.235
	vmovdqa	%xmm4, %xmm0	# working_state__I_lsm.240, working_state__I_lsm.240
	vpshufd	$255, %xmm5, %xmm5	#, MEM <const vector(4) unsigned int> [(const uint32_t *)key_284], working_state__I_lsm.239
	vmovd	24(%rdi), %xmm11	# BIT_FIELD_REF <MEM <const vector(2) unsigned int> [(const uint32_t *)key_284 + 20B], 32, 32>, tmp9095
	vmovdqa	%xmm6, %xmm4	# working_state__I_lsm.227, working_state__I_lsm.227
	vmovd	20(%rdi), %xmm7	# BIT_FIELD_REF <MEM <const vector(2) unsigned int> [(const uint32_t *)key_284 + 20B], 32, 0>, tmp9096
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:450:         k[4], k[5], k[6], k[7],
	vmovd	28(%rdi), %xmm12	# MEM[(const uint32_t *)key_284 + 28B], tmp9097
	vmovd	4(%r10), %xmm2	# BIT_FIELD_REF <MEM <const vector(2) unsigned int> [(const uint32_t *)nonce_286], 32, 32>, tmp9098
	vmovd	(%r10), %xmm1	# BIT_FIELD_REF <MEM <const vector(2) unsigned int> [(const uint32_t *)nonce_286], 32, 0>, tmp9099
	.p2align 4
	.p2align 3
.L21:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm15, %xmm16, %xmm16	# working_state__I_lsm.235, working_state__I_lsm.234, _10577
	vpaddd	%xmm8, %xmm13, %xmm13	# working_state__I_lsm.231, working_state__I_lsm.230, _10623
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm16, %xmm2, %xmm2	# _10577, working_state__I_lsm.236, _10574
	vpxord	%xmm13, %xmm1, %xmm1	# _10623, working_state__I_lsm.232, _10620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm3, %xmm9, %xmm9	# _145, _10471, _10669
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm2, %xmm2	#, _10574, tmp9103
	vpshuflw	$225, %xmm1, %xmm1	#, _10620, tmp9102
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm4, %xmm9, %xmm4	# working_state__I_lsm.227, _10669, _10666
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm2, %xmm11, %xmm11	# _10573, working_state__I_lsm.237, _10570
	vpaddd	%xmm1, %xmm7, %xmm6	# _10619, working_state__I_lsm.233, _10616
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm4, %xmm4	#, _10666, tmp9101
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm11, %xmm15, %xmm7	# _10570, working_state__I_lsm.235, _10567
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm4, %xmm14, %xmm14	# _10665, working_state__I_lsm.228, _10662
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm8, %xmm6, %xmm8	# working_state__I_lsm.231, _10616, _10613
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm7, %xmm7	#, _10567, _10566
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm3, %xmm14, %xmm3	# _145, _10662, _10659
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm3, %xmm3	#, _10659, _10658
	vprold	$12, %xmm8, %xmm8	#, _10613, _10612
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm16, %xmm7, %xmm16	# _10577, _10566, _10563
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm2, %xmm16, %xmm2	# _10573, _10563, _10560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm9, %xmm3, %xmm9	# _10669, _10658, _10655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm2, %xmm2	#, _10560, _10559
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm13, %xmm8, %xmm13	# _10623, _10612, _10609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm4, %xmm9, %xmm4	# _10665, _10655, _10652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm4, %xmm4	#, _10652, _10651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm1, %xmm13, %xmm1	# _10619, _10609, _10606
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm1, %xmm1	#, _10606, _10605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm11, %xmm2, %xmm11	# _10570, _10559, _10556
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm7, %xmm11, %xmm7	# _10566, _10556, _10553
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm14, %xmm4, %xmm14	# _10662, _10651, _10648
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm7, %xmm15	#, _10553, _10552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm5, %xmm10, %xmm7	# working_state__I_lsm.239, working_state__I_lsm.238, _10531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm6, %xmm1, %xmm6	# _10616, _10605, _10602
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm3, %xmm14, %xmm3	# _10658, _10648, _10645
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm3, %xmm3	#, _10645, _10644
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm7, %xmm0, %xmm0	# _10531, working_state__I_lsm.240, _10528
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm8, %xmm6, %xmm8	# _10612, _10602, _10599
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm8, %xmm8	#, _10599, _10598
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm0, %xmm0	#, _10528, tmp9104
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm12, %xmm0, %xmm12	# working_state__I_lsm.241, _10527, _10524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm12, %xmm5, %xmm5	# _10524, working_state__I_lsm.239, _10521
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm5, %xmm5	#, _10521, _10520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm13, %xmm15, %xmm13	# _10609, _10552, _10439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm4, %xmm13, %xmm4	# _10651, _10439, _10436
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm4, %xmm4	#, _10436, tmp9106
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm9, %xmm8, %xmm9	# _10655, _10598, _10485
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm7, %xmm5, %xmm7	# _10531, _10520, _10517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm0, %xmm7, %xmm0	# _10527, _10517, _10514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm3, %xmm7, %xmm7	# _10644, _10517, _127
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm0, %xmm0	#, _10514, _10513
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm2, %xmm7, %xmm2	# _10559, _127, _129
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm2, %xmm2	#, _129, tmp9108
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm6, %xmm2, %xmm6	# _10602, _130, _132
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm3, %xmm6, %xmm3	# _10644, _132, _134
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm3, %xmm3	#, _134, _135
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm12, %xmm0, %xmm12	# _10524, _10513, _10510
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm0, %xmm9, %xmm0	# _10513, _10485, _10482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm5, %xmm12, %xmm5	# _10520, _10510, _10507
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm12, %xmm4, %xmm12	# _10510, _10435, _10432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm0, %xmm0	#, _10482, tmp9105
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm5, %xmm5	#, _10507, _10506
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm15, %xmm12, %xmm10	# _10552, _10432, _10429
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm11, %xmm0, %xmm11	# _10556, _10481, _10478
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm10, %xmm10	#, _10429, _10428
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm8, %xmm11, %xmm8	# _10598, _10478, _10475
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm8, %xmm8	#, _10475, _10474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:478:             *a += *b;
	vpaddd	%xmm16, %xmm5, %xmm16	# _10563, _10506, _10393
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm13, %xmm10, %xmm13	# _10439, _10428, working_state__I_lsm.230
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:479:             *d ^= *a;
	vpxord	%xmm1, %xmm16, %xmm1	# _10605, _10393, _10390
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:480:             *d = (*d << 16) | (*d >> 16);
	vpshuflw	$225, %xmm1, %xmm1	#, _10390, tmp9107
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm4, %xmm13, %xmm4	# _10435, working_state__I_lsm.230, _10422
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm9, %xmm8, %xmm9	# _10485, _10474, _10471
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm4, %xmm4	#, _10422, working_state__I_lsm.227
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:481:             *c += *d;
	vpaddd	%xmm14, %xmm1, %xmm14	# _10648, _10389, _10386
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm0, %xmm9, %xmm0	# _10481, _10471, _10468
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm0, %xmm0	#, _10468, working_state__I_lsm.240
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:482:             *b ^= *c;
	vpxord	%xmm5, %xmm14, %xmm5	# _10506, _10386, _10383
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:483:             *b = (*b << 12) | (*b >> 20);
	vprold	$12, %xmm5, %xmm5	#, _10383, _10382
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm12, %xmm4, %xmm12	# _10432, working_state__I_lsm.227, working_state__I_lsm.241
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm10, %xmm12, %xmm10	# _10428, working_state__I_lsm.241, _10415
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm11, %xmm0, %xmm11	# _10478, working_state__I_lsm.240, working_state__I_lsm.237
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm10, %xmm15	#, _10415, working_state__I_lsm.235
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:484:             *a += *b;
	vpaddd	%xmm16, %xmm5, %xmm16	# _10393, _10382, working_state__I_lsm.234
	vpaddd	%xmm3, %xmm7, %xmm10	# _135, _127, working_state__I_lsm.238
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm8, %xmm11, %xmm8	# _10474, working_state__I_lsm.237, _10461
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm8, %xmm8	#, _10461, working_state__I_lsm.231
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:485:             *d ^= *a;
	vpxord	%xmm1, %xmm16, %xmm1	# _10389, working_state__I_lsm.234, _10376
	vpxord	%xmm10, %xmm2, %xmm2	# working_state__I_lsm.238, _130, _139
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:486:             *d = (*d << 8) | (*d >> 24);
	vprold	$8, %xmm1, %xmm1	#, _10376, working_state__I_lsm.232
	vprold	$8, %xmm2, %xmm2	#, _139, working_state__I_lsm.236
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:487:             *c += *d;
	vpaddd	%xmm14, %xmm1, %xmm14	# _10386, working_state__I_lsm.232, working_state__I_lsm.228
	vpaddd	%xmm2, %xmm6, %xmm7	# working_state__I_lsm.236, _132, working_state__I_lsm.233
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm5, %xmm14, %xmm5	# _10382, working_state__I_lsm.228, _10369
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm5, %xmm5	#, _10369, working_state__I_lsm.239
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:488:             *b ^= *c;
	vpxord	%xmm7, %xmm3, %xmm3	# working_state__I_lsm.233, _135, _144
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:489:             *b = (*b << 7) | (*b >> 25);
	vprold	$7, %xmm3, %xmm3	#, _144, _145
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:460:     for (int double_round = 0; double_round < 10; ++double_round) {
	subl	$1, %eax	#, ivtmp_10819
	jne	.L21	#,
	vmovd	%xmm9, 832(%rsp)	# _10471, MEM <uint32_t[16]> [(uint32_t *)&working_state][0]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:505:     const unsigned __int128 pr0 = r & mask65;
	xorl	%r13d, %r13d	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:506:     const unsigned __int128 pr1 = r >> 65;
	xorl	%ebx, %ebx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:505:     const unsigned __int128 pr0 = r & mask65;
	movabsq	$1152921487695413247, %r12	#, tmp8599
	vmovd	%xmm8, 852(%rsp)	# working_state__I_lsm.231, MEM <uint32_t[16]> [(uint32_t *)&working_state][5]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:506:     const unsigned __int128 pr1 = r >> 65;
	movabsq	$576460743847706622, %rcx	#, tmp8601
	vmovd	%xmm13, 836(%rsp)	# working_state__I_lsm.230, MEM <uint32_t[16]> [(uint32_t *)&working_state][1]
	vmovd	%xmm15, 856(%rsp)	# working_state__I_lsm.235, MEM <uint32_t[16]> [(uint32_t *)&working_state][6]
	vmovd	%xmm16, 840(%rsp)	# working_state__I_lsm.234, MEM <uint32_t[16]> [(uint32_t *)&working_state][2]
	vmovd	%xmm5, 860(%rsp)	# working_state__I_lsm.239, MEM <uint32_t[16]> [(uint32_t *)&working_state][7]
	vmovd	%xmm10, 844(%rsp)	# working_state__I_lsm.238, MEM <uint32_t[16]> [(uint32_t *)&working_state][3]
	vmovd	%xmm3, 848(%rsp)	# _145, MEM <uint32_t[16]> [(uint32_t *)&working_state][4]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:494:         working_state[word_i] += cipher[word_i];
	vmovdqa	832(%rsp), %ymm0	# MEM <vector(8) unsigned int> [(unsigned int *)&working_state], MEM <vector(8) unsigned int> [(unsigned int *)&working_state]
	vpaddd	896(%rsp), %ymm0, %ymm0	# MEM <const vector(8) unsigned int> [(unsigned int *)&cipher], MEM <vector(8) unsigned int> [(unsigned int *)&working_state], vect__148.160
	vpextrq	$1, %xmm0, %rdx	# _11036, _11036
	vmovq	%xmm0, %rax	# _11036, _11036
	vextracti32x4	$1, %ymm0, 672(%rsp)	#, vect__148.160, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:505:     const unsigned __int128 pr0 = r & mask65;
	andq	%rax, %r12	# _11036, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:506:     const unsigned __int128 pr1 = r >> 65;
	movq	%rdx, %rax	# _1277, _1277
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:505:     const unsigned __int128 pr0 = r & mask65;
	andq	%rdx, %r13	# _11036, pr0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:506:     const unsigned __int128 pr1 = r >> 65;
	xorl	%edx, %edx	# _1277
	shrq	%rax	# _1277
	andq	%rbx, %rdx	#, _1277
	andq	%rcx, %rax	# tmp8601, _1277
	movq	%rdx, 776(%rsp)	# pr1, %sfp
	movq	%rax, 768(%rsp)	# pr1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	cmpq	$63, 800(%rsp)	#, %sfp
	jbe	.L35	#,
	movl	$5, %edx	#, tmp9264
	movl	$64, %r15d	#, ivtmp.212
	xorl	%r10d, %r10d	# acc0
	xorl	%r11d, %r11d	# acc0
	mulx	%rax, %rax, %rdx	# pr1, _11053, _11053
	vpxor	%xmm2, %xmm2, %xmm2	# acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vmovdqa	.LC15(%rip), %xmm0	#, tmp8605
	movq	%rax, 736(%rsp)	# _11053, %sfp
	movq	%rdx, 744(%rsp)	# _11053, %sfp
.L23:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:519:             memcpy(&poly_blocks[0], poly_data + poly_i +  0, 16);
	movq	-56(%r14,%r15), %rdx	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -64B + ivtmp.212_519 * 1], _638
	movq	-64(%r14,%r15), %rax	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -64B + ivtmp.212_519 * 1], _638
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vmovq	%xmm0, %rbx	# tmp8605, tmp8605
	vpextrq	$1, %xmm0, %rsi	# tmp8605,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	%rdx, %r9	# _638, _1452
	andl	$1, %r9d	#, _1452
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rax, %r10	# _1452, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _1454, _1454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%r9, %r11	# _1452, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _1454
	xorl	%edx, %edx	# _1454
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r11, %rcx	# _1457, _1457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rbx, %rax	# tmp8605, _11054
	adcq	%rsi, %rdx	#, _11054
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%rcx	# _1457
	xorl	%ebx, %ebx	# _1457
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vpextrq	$1, %xmm2, %rsi	# acc1, acc1
	addq	%rcx, %rax	# _1457, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r10, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	# _1457, _326
	vmovq	%xmm2, %rbx	# acc1, acc1
	addq	%rbx, %rax	# acc1, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r11, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rsi, %rdx	# acc1, _326
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rax, 704(%rsp)	# _326, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %rax	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %rsi	# acc0, tmp8610
	imulq	%r13, %r10	# pr0, tmp8609
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rdx, 712(%rsp)	# _326, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rcx, %rdx	# acc0, tmp9272
	imulq	%r12, %rsi	# pr0, tmp8610
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	704(%rsp), %r11	# %sfp, tmp9771
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	leaq	(%r10,%rsi), %r8	#, tmp8611
	mulx	%r12, %rsi, %rdi	# pr0, _1460, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %rdx	# %sfp, _11053
	movq	712(%rsp), %r10	# %sfp, tmp8614
	imulq	%rax, %r10	# _11053, tmp8614
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r8	# _1460, tmp8613
	movq	%r8, %rdi	# tmp8613, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, %r8	# _11053, tmp8615
	movq	736(%rsp), %rdx	# %sfp, tmp9275
	imulq	%r11, %r8	# tmp9771, tmp8615
	addq	%r8, %r10	# tmp8615, tmp8616
	mulx	%r11, %r8, %r9	#, _1462, _1462
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rdx	# %sfp, tmp9279
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r9, %r10	# _1462, tmp8618
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r8, %rsi	# _1462, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, %r8	# pr1, tmp8620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %r9	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rdi	# _1462, _1460
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rbx, %r8	# acc0, tmp8620
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, %r10	# _1460, p0
	movq	%rdi, %r11	# _1460, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %rdi	# %sfp, tmp8619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%r11, %rsi	# _1467, _1467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rcx, %rdi	# acc0, tmp8619
	mulx	%rcx, %rcx, %rbx	# acc0, _1464, _1464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r9, %rdx	# acc1, tmp8625
	imulq	%r12, %rdx	# pr0, tmp8625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r8, %rdi	# tmp8620, tmp8621
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r8	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rbx, %rdi	# _1464, tmp8623
	movq	%rdi, %rbx	# tmp8623, _1464
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %rdi	# pr0, tmp8624
	imulq	%r8, %rdi	# acc1, tmp8624
	addq	%rdx, %rdi	# tmp8625, tmp8626
	movq	%r8, %rdx	# acc1, tmp9768
	mulx	%r12, %rax, %rdx	# pr0, _1465, _1465
	addq	%rdx, %rdi	# _1465, tmp8628
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rax, %rcx	# _1465, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%rdi, %rbx	# _1465, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rsi	# _1467
	xorl	%edi, %edi	# _1467
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rsi, %rcx	# _1467, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-48(%r14,%r15), %rsi	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -48B + ivtmp.212_519 * 1], _1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	adcq	%rdi, %rbx	# _1467, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rbx, %rdi	# p1, _1470
	shrq	%rdi	# _1470
	movq	%rdi, %rax	# _1470, _1470
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-40(%r14,%r15), %rdi	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -48B + ivtmp.212_519 * 1], _1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulq	%rdx	# tmp9283
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%r10, %rax	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %r10	# tmp8605, tmp8605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	adcq	%r11, %rdx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %edi	#, _1482
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %r11	# tmp8605,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rdx, %r9	# p0, acc0
	andl	$1, %r9d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rax, %rsi	# acc0, acc0
	adcq	%r9, %rdi	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-40(%r14,%r15), %r9	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -48B + ivtmp.212_519 * 1], _1484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%rsi, %rax	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, 704(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %rax	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	%r9, %r8	# _1484, _1484
	xorl	%r9d, %r9d	# _1484
	shrq	%r8	# _1484
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r10, %r8	# tmp8605, _4012
	adcq	%r11, %r9	#, _4012
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %ebx	#, p1_1473
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r8, %rcx	# _4012, _3995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rdi, %r8	# _1487, _1487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r9, %rbx	# _4012, _3995
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rdx, %r9	# _1474, _1474
	xorl	%r10d, %r10d	# _1474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	704(%rsp), %rdx	# %sfp, tmp9292
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%r9	# _1474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r9, %rcx	# _1474, acc1
	adcq	%r10, %rbx	# _1474, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%r8	# _1487
	xorl	%r9d, %r9d	# _1487
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rcx, %r8	# acc1, acc1
	adcq	%rbx, %r9	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %rsi	# pr0, tmp8641
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%rdi, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, %rdi	# _11053, tmp8646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r9, %rdi	# acc1, tmp8646
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %rax	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %rcx	# acc0, tmp8642
	movq	%rbx, 712(%rsp)	# acc0, %sfp
	imulq	%r12, %rcx	# pr0, tmp8642
	addq	%rcx, %rsi	# tmp8642, tmp8643
	mulx	%r12, %rcx, %rbx	# pr0, _1490, _1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %rdx	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rbx, %rsi	# _1490, tmp8645
	movq	%rsi, %rbx	# tmp8645, _1490
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, %rsi	# _11053, tmp8647
	movq	736(%rsp), %rdx	# %sfp, tmp9295
	imulq	%r8, %rsi	# acc1, tmp8647
	leaq	(%rdi,%rsi), %r10	#, tmp8648
	mulx	%r8, %rsi, %rdi	# acc1, _1492, _1492
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %rdx	# %sfp, tmp8652
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r10	# _1492, tmp8650
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rsi, %rcx	# _1492, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %rsi	# %sfp, tmp8651
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r9, %rdi	# acc1, tmp8657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rbx	# _1492, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %r10	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%r12, %rdi	# pr0, tmp8657
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rax, %rsi	# acc0, tmp8651
	imulq	%r10, %rdx	# pr1, tmp8652
	addq	%rdx, %rsi	# tmp8652, tmp8653
	movq	704(%rsp), %rdx	# %sfp, tmp9765
	mulx	768(%rsp), %r10, %r11	# %sfp, _1494, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %rdx	# pr0, tmp9300
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %rsi	# _1494, tmp8655
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _1494, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rsi, %r11	# tmp8655, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %rsi	# pr0, tmp8656
	imulq	%r8, %rsi	# acc1, tmp8656
	mulx	%r8, %r8, %r9	# acc1, _1495, _1495
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _1494, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdi, %rsi	# tmp8657, tmp8658
	addq	%r9, %rsi	# _1495, tmp8660
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r8, %rax	# _1495, _1494
	adcq	%rsi, %rdx	# _1495, _1494
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rbx, %rsi	# _1497, _1497
	xorl	%edi, %edi	# _1497
	shrq	%rsi	# _1497
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rsi, %rax	# _1497, p1
	adcq	%rdi, %rdx	# _1497, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rax, %r10	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdx, %rsi	# p1, _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdx, %r11	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9303
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%rsi	# _1500
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %rax	# tmp8605, tmp8605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rsi, %rdi	# _1500, _1501, _1501
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %rdx	# tmp8605,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%rsi, %rcx	# _1501, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-32(%r14,%r15), %rsi	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -32B + ivtmp.212_519 * 1], _1512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	adcq	%rdi, %rbx	# _1501, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-24(%r14,%r15), %rdi	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -32B + ivtmp.212_519 * 1], _1512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rbx, %r9	# p0, acc0
	andl	$1, %r9d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %edi	#, _1512
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rcx, %rsi	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rcx	# _1504, _1504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%r9, %rdi	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-24(%r14,%r15), %r9	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -32B + ivtmp.212_519 * 1], _1514
	movq	%r9, %r8	# _1514, _1514
	xorl	%r9d, %r9d	# _1514
	shrq	%r8	# _1514
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rax, %r8	# tmp8605, _3863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	%r10, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%rdx, %r9	#, _3863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	%r11, %rdx	# p1, p1
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r8, %rax	# _3863, _3851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rdi, %r8	# _1517, _1517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r9, %rdx	# _3863, _3851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%rcx	# _1504
	xorl	%ebx, %ebx	# _1504
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rcx, %rax	# _1504, acc1
	adcq	%rbx, %rdx	# _1504, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%r8	# _1517
	xorl	%r9d, %r9d	# _1517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%rdi, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rax, %r8	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%rsi, %rax	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rdx, %r9	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, 704(%rsp)	# acc0, %sfp
	movq	704(%rsp), %rdx	# %sfp, tmp9312
	movq	%rbx, %rcx	# acc0, tmp8674
	imulq	%r13, %rsi	# pr0, tmp8673
	movq	%rbx, 712(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %rax	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r12, %rcx	# pr0, tmp8674
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, %rdi	# _11053, tmp8678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %rax	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r9, %rdi	# acc1, tmp8678
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rcx, %rsi	# tmp8674, tmp8675
	mulx	%r12, %rcx, %rbx	# pr0, _1520, _1520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %rdx	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rbx, %rsi	# _1520, tmp8677
	movq	%rsi, %rbx	# tmp8677, _1520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, %rsi	# _11053, tmp8679
	movq	736(%rsp), %rdx	# %sfp, tmp9315
	imulq	%r8, %rsi	# acc1, tmp8679
	leaq	(%rdi,%rsi), %r10	#, tmp8680
	mulx	%r8, %rsi, %rdi	# acc1, _1522, _1522
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %rdx	# %sfp, tmp8684
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r10	# _1522, tmp8682
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rsi, %rcx	# _1522, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %rsi	# %sfp, tmp8683
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r9, %rdi	# acc1, tmp8689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rbx	# _1522, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %r10	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%r12, %rdi	# pr0, tmp8689
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rax, %rsi	# acc0, tmp8683
	imulq	%r10, %rdx	# pr1, tmp8684
	addq	%rdx, %rsi	# tmp8684, tmp8685
	movq	704(%rsp), %rdx	# %sfp, tmp9759
	mulx	768(%rsp), %r10, %r11	# %sfp, _1524, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %rdx	# pr0, tmp9320
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %rsi	# _1524, tmp8687
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _1524, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %r10	# tmp8605, tmp8605
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rsi, %r11	# tmp8687, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %rsi	# pr0, tmp8688
	imulq	%r8, %rsi	# acc1, tmp8688
	mulx	%r8, %r8, %r9	# acc1, _1525, _1525
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _1524, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %r11	# tmp8605,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdi, %rsi	# tmp8689, tmp8690
	addq	%r9, %rsi	# _1525, tmp8692
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r8, %rax	# _1525, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-8(%r14,%r15), %r9	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -16B + ivtmp.212_519 * 1], _1542
	movq	-16(%r14,%r15), %r8	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -16B + ivtmp.212_519 * 1], _1542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%rsi, %rdx	# _1525, _1524
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rbx, %rsi	# _1527, _1527
	xorl	%edi, %edi	# _1527
	shrq	%rsi	# _1527
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rsi, %rax	# _1527, p1
	adcq	%rdi, %rdx	# _1527, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rax, 704(%rsp)	# p1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	704(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdx, 712(%rsp)	# p1, %sfp
	movq	712(%rsp), %rsi	# %sfp, _1530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9323
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%rsi	# _1530
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rsi, %rdi	# _1530, _1531, _1531
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	712(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%rsi, %rcx	# _1531, p0
	adcq	%rdi, %rbx	# _1531, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %r9d	#, _1542
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rbx, %rdi	# p0, acc0
	andl	$1, %edi	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rcx, %r8	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rcx	# _1534, _1534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%rdi, %r9	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-8(%r14,%r15), %rdi	# MEM <uint128_t> [(char * {ref-all})aad_606(D) + -16B + ivtmp.212_519 * 1], _1544
	movq	%rdi, %rsi	# _1544, _1544
	xorl	%edi, %edi	# _1544
	shrq	%rsi	# _1544
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r10, %rsi	# tmp8605, _3885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r8, %r10	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r11, %rdi	#, _3885
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rsi, %rax	# _3885, _3879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r9, %rsi	# _1547, _1547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%rdi, %rdx	# _3885, _3879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%rcx	# _1534
	xorl	%ebx, %ebx	# _1534
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, 704(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rcx, %rax	# _1534, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %r10	# %sfp, _11053
	movq	744(%rsp), %r11	# %sfp, _11053
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%rbx, %rdx	# _1534, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%rsi	# _1547
	xorl	%edi, %edi	# _1547
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r9, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rax, %rsi	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %r9	# _11053, tmp8711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rdx, %rdi	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	704(%rsp), %rdx	# %sfp, tmp9332
	movq	%rbx, %rcx	# acc0, tmp8706
	imulq	%r13, %r8	# pr0, tmp8705
	movq	%rbx, 712(%rsp)	# acc0, %sfp
	imulq	%r12, %rcx	# pr0, tmp8706
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rsi, %r9	# acc1, tmp8711
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rcx, %r8	# tmp8706, tmp8707
	mulx	%r12, %rcx, %rbx	# pr0, _1550, _1550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, %rdx	# _11053, tmp9335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rbx, %r8	# _1550, tmp8709
	movq	%r8, %rbx	# tmp8709, _1550
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, %r8	# _11053, tmp8710
	mulx	%rsi, %r10, %r11	# acc1, _1552, _1552
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %rdx	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rdi, %r8	# acc1, tmp8710
	addq	%r9, %r8	# tmp8711, tmp8712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdx, %r9	# pr1, tmp8715
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r11, %r8	# _1552, tmp8714
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r10, %rcx	# _1552, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r10	# %sfp, acc0
	movq	712(%rsp), %r11	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r8, %rbx	# _1552, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, 704(%rsp)	# pr1, %sfp
	movq	%rdx, 712(%rsp)	# pr1, %sfp
	movq	%r10, %rdx	# acc0, tmp9753
	imulq	%r10, %r9	# acc0, tmp8715
	movq	704(%rsp), %r8	# %sfp, tmp8716
	imulq	%r11, %r8	# acc0, tmp8716
	mulx	704(%rsp), %r10, %r11	# %sfp, _1554, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %rdx	# pr0, tmp9340
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8715, tmp8717
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %r9	# pr0, tmp8720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %r8	# _1554, tmp8719
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rsi, %r9	# acc1, tmp8720
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _1554, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r8, %r11	# tmp8719, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r8	# acc1, tmp8721
	mulx	%rsi, %rsi, %rdi	# acc1, _1555, _1555
	imulq	%r12, %r8	# pr0, tmp8721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _1554, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8720, tmp8722
	addq	%rdi, %r8	# _1555, tmp8724
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rsi, %rax	# _1555, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rbx, %rsi	# _1557, _1557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %rdx	# _1555, _1554
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rsi	# _1557
	xorl	%edi, %edi	# _1557
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rax, %rsi	# p1, p1
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9343
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	%rsi, %rax	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdi, %r10	# p1, _1560
	shrq	%r10	# _1560
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%r10, %r10, %r11	# _1560, _1561, _1561
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	%rdi, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%r10, %rcx	# _1561, p0
	adcq	%r11, %rbx	# _1561, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	xorl	%edi, %edi	# _1564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rcx, %r10	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rbx, %rsi	# _1564, _1564
	shrq	%rsi	# _1564
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	addq	%rsi, %rax	# _1564, p1_1563
	adcq	%rdi, %rdx	# _1564, p1_1563
	vmovq	%rax, %xmm2	# p1_1563, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	andl	$1, %ebx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, p1_1563, acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rbx, %r11	# p0, acc0
	movq	%r15, %rdx	# ivtmp.212, ivtmp.212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	leaq	64(%r15), %r15	#, ivtmp.212
	cmpq	%r15, 800(%rsp)	# ivtmp.212, %sfp
	jnb	.L23	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	leaq	16(%rdx), %r8	#, ivtmp.207
.L22:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	cmpq	%r8, 800(%rsp)	# ivtmp.207, %sfp
	jb	.L36	#,
	movq	%r14, 704(%rsp)	# aad, %sfp
	movq	768(%rsp), %rsi	# %sfp, pr1
	movq	%r8, %r14	# ivtmp.207, ivtmp.207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	movl	$5, %r15d	#, tmp8763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vmovdqa	.LC15(%rip), %xmm0	#, tmp8734
	movq	776(%rsp), %rdi	# %sfp, pr1
	jmp	.L25	#
.L37:
	movq	%rax, %r14	# ivtmp.207, ivtmp.207
.L25:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:550:             memcpy(&poly_n, poly_data + poly_i, 16);
	movq	704(%rsp), %rax	# %sfp, aad
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vmovq	%xmm0, %rcx	# tmp8734, tmp8734
	vpextrq	$1, %xmm0, %rbx	# tmp8734,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:550:             memcpy(&poly_n, poly_data + poly_i, 16);
	addq	%rax, %rdx	# aad, _625
	movq	(%rdx), %rax	# MEM <uint128_t> [(char * {ref-all})_170], _625
	movq	8(%rdx), %rdx	# MEM <uint128_t> [(char * {ref-all})_170], _625
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	movq	%rdx, %r9	# _625, _171
	andl	$1, %r9d	#, _171
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	addq	%rax, %r10	# _171, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:553:             acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _172, _172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	adcq	%r9, %r11	# _171, acc0
	vmovq	%r10, %xmm6	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:553:             acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _172
	xorl	%edx, %edx	# _172
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	vpinsrq	$1, %r11, %xmm6, %xmm6	#, acc0, acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	addq	%rcx, %rax	# tmp8734, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdi, %r11	# pr1, tmp8737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	#, _327
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vpextrq	$1, %xmm6, %rbx	# acc0, _174
	movq	%rbx, %rcx	# _174, _174
	xorl	%ebx, %ebx	# _174
	shrq	%rcx	# _174
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	addq	%rcx, %rax	# _174, _328
	vmovq	%xmm2, %rcx	# acc1, acc1
	adcq	%rbx, %rdx	# _174, _328
	movq	%rax, %r9	# _328, _328
	vpextrq	$1, %xmm2, %rbx	# acc1, acc1
	addq	%rcx, %r9	# acc1, _328
	movq	%rdx, %r10	# _328, _328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	vmovq	%xmm6, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, %rdx	# pr1, tmp9358
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	adcq	%rbx, %r10	# acc1, _328
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r9, 736(%rsp)	# acc1, %sfp
	imulq	%r9, %r11	# acc1, tmp8737
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	vpextrq	$1, %xmm6, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, %r8	# acc1, tmp8738
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, 744(%rsp)	# acc1, %sfp
	imulq	%rsi, %r8	# pr1, tmp8738
	addq	%r8, %r11	# tmp8738, tmp8739
	mulx	736(%rsp), %r8, %r9	# %sfp, _176, _176
	addq	%r9, %r11	# _176, tmp8741
	movq	%r8, %rax	# _176, tmp8743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %r9	# acc0, tmp8746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %rdx	# _176,
	salq	$2, %rax	#, tmp8743
	shldq	$2, %r8, %rdx	#, tmp8743,
	addq	%r8, %rax	# _176, tmp8743
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm6, %r8	# acc0, tmp8745
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r11, %rdx	# _176,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r12, %r9	# pr0, tmp8746
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%rax, %xmm2	# tmp8743, _177
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#,, _177, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %r8	# pr0, tmp8745
	movq	%rcx, %rdx	# acc0, tmp9363
	mulx	%r12, %r10, %r11	# pr0, _175, _175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm2, %rax	# _177, _177
	vpextrq	$1, %xmm2, %rdx	# _177, _177
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r9, %r8	# tmp8746, tmp8747
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %r9	# acc0, tmp8751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r11, %r8	# _175, tmp8749
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rax, %r10	# _177, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	736(%rsp), %rax	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r8, %r11	# tmp8749, _175
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r8	# pr1, tmp8750
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%rdx, %r11	# _177, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rcx, %r8	# acc0, tmp8750
	movq	%rcx, %rdx	# acc0, tmp9367
	mulx	%rsi, %rcx, %rbx	# pr1, _178, _178
	imulq	%rsi, %r9	# pr1, tmp8751
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	744(%rsp), %rdx	# %sfp, tmp8756
	imulq	%r12, %rdx	# pr0, tmp8756
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8751, tmp8752
	addq	%rbx, %r8	# _178, tmp8754
	movq	%r8, %rbx	# tmp8754, _178
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %r8	# pr0, tmp8755
	imulq	%rax, %r8	# acc1, tmp8755
	addq	%rdx, %r8	# tmp8756, tmp8757
	movq	736(%rsp), %rdx	# %sfp, tmp9743
	mulx	%r12, %rax, %rdx	# pr0, _179, _179
	addq	%rdx, %r8	# _179, tmp8759
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rax, %rcx	# _179, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	movq	%r11, %rax	# _180, _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %rbx	# _179, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	shrq	%rax	# _180
	xorl	%edx, %edx	# _180
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	addq	%rax, %rcx	# _180, p1
	adcq	%rdx, %rbx	# _180, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:562:             p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	movq	%rbx, %rax	# p1, _181
	shrq	%rax	# _181
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	mulq	%r15	# tmp8763
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	addq	%r10, %rax	# p0, p0
	adcq	%r11, %rdx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	xorl	%r9d, %r9d	# _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:565:             p1 &= mask65;
	andl	$1, %ebx	#, p1_635
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:568:             acc0 = p0 & mask65;
	movq	%rax, %r10	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	movq	%rdx, %r8	# _183, _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	leaq	16(%r14), %rax	#, ivtmp.207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	shrq	%r8	# _183
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	addq	%rcx, %r8	# p1_635, _183
	adcq	%rbx, %r9	# p1_635, _183
	vmovq	%r8, %xmm2	# _183, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:568:             acc0 = p0 & mask65;
	andl	$1, %edx	#, p0
	movq	%rdx, %r11	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %r9, %xmm2, %xmm2	#, _183, acc1, acc1
	movq	%r14, %rdx	# ivtmp.207, ivtmp.212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	cmpq	%rax, 800(%rsp)	# ivtmp.207, %sfp
	jnb	.L37	#,
	movq	%r14, %r8	# ivtmp.207, ivtmp.207
	movq	704(%rsp), %r14	# %sfp, aad
.L24:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:571:         if (poly_i < poly_len) {
	movq	800(%rsp), %rax	# %sfp, aad_len
	cmpq	%rax, %r8	# aad_len, ivtmp.207
	jb	.L47	#,
	vzeroupper
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	cmpq	$63, 808(%rsp)	#, %sfp
	jbe	.L38	#,
.L49:
	movl	$5, %edx	#, tmp9402
	movq	16(%rbp), %r14	# out, out
	movl	$64, %r15d	#, ivtmp.201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vmovdqa	.LC15(%rip), %xmm0	#, tmp8811
	mulx	768(%rsp), %rax, %rdx	# %sfp, _333, _333
	movq	%rax, 736(%rsp)	# _333, %sfp
	movq	%rdx, 744(%rsp)	# _333, %sfp
	.p2align 4
	.p2align 3
.L28:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:519:             memcpy(&poly_blocks[0], poly_data + poly_i +  0, 16);
	movq	-56(%r14,%r15), %rdx	# MEM <uint128_t> [(char * {ref-all})out_282 + -64B + ivtmp.201_525 * 1], _11013
	movq	-64(%r14,%r15), %rax	# MEM <uint128_t> [(char * {ref-all})out_282 + -64B + ivtmp.201_525 * 1], _11013
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vpextrq	$1, %xmm0, %rsi	# tmp8811,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %r8	# %sfp, tmp8815
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	%rdx, %rbx	# _11013, _11003
	andl	$1, %ebx	#, _11003
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rax, %r10	# _11003, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _11001, _11001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%rbx, %r11	# _11003, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vmovq	%xmm0, %rbx	# tmp8811, tmp8811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _11001
	xorl	%edx, %edx	# _11001
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r11, %rcx	# _10998, _10998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rbx, %rax	# tmp8811, _334
	adcq	%rsi, %rdx	#, _334
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%rcx	# _10998
	xorl	%ebx, %ebx	# _10998
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vpextrq	$1, %xmm2, %rsi	# acc1, acc1
	addq	%rcx, %rax	# _10998, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r10, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	# _10998, _335
	vmovq	%xmm2, %rbx	# acc1, acc1
	addq	%rbx, %rax	# acc1, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r11, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rsi, %rdx	# acc1, _335
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %r10	# pr0, tmp8820
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rax, %rsi	# _335, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, 704(%rsp)	# acc1, %sfp
	movq	736(%rsp), %rax	# %sfp, _333
	movq	%rdx, 712(%rsp)	# acc1, %sfp
	movq	712(%rsp), %rsi	# %sfp, tmp8816
	imulq	704(%rsp), %r8	# %sfp, tmp8815
	movq	736(%rsp), %rdx	# %sfp, tmp9411
	imulq	%rax, %rsi	# _333, tmp8816
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rsi, %r8	# tmp8816, tmp8817
	mulx	704(%rsp), %rsi, %rdi	# %sfp, _10993, _10993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rcx, %rdx	# acc0, tmp9413
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r8	# _10993, tmp8819
	movq	%r8, %rdi	# tmp8819, _10993
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %r8	# acc0, tmp8821
	imulq	%r12, %r8	# pr0, tmp8821
	addq	%r8, %r10	# tmp8821, tmp8822
	mulx	%r12, %r8, %r9	# pr0, _10995, _10995
	addq	%r9, %r10	# _10995, tmp8824
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r8, %rsi	# _10995, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r9	# %sfp, acc1
	movq	%r13, %r8	# pr0, tmp8825
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rdi	# _10995, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %r10	# %sfp, acc1
	imulq	%r9, %r8	# acc1, tmp8825
	movq	%r10, %rdx	# acc1, tmp8826
	imulq	%r12, %rdx	# pr0, tmp8826
	addq	%rdx, %r8	# tmp8826, tmp8827
	movq	%r9, %rdx	# acc1, tmp9730
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %r9	# %sfp, tmp8830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	mulx	%r12, %r10, %r11	# pr0, _10990, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rdx	# %sfp, tmp9417
	imulq	%rcx, %r9	# acc0, tmp8830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %r8	# _10990, tmp8829
	movq	%r8, %r11	# tmp8829, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, %r8	# pr1, tmp8831
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _10990, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-48(%r14,%r15), %r10	# MEM <uint128_t> [(char * {ref-all})out_282 + -48B + ivtmp.201_525 * 1], _10979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rbx, %r8	# acc0, tmp8831
	mulx	%rcx, %rcx, %rbx	# acc0, _10991, _10991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _10990, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-40(%r14,%r15), %r11	# MEM <uint128_t> [(char * {ref-all})out_282 + -48B + ivtmp.201_525 * 1], _10979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8830, tmp8832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %r9	# tmp8811,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rbx, %r8	# _10991, tmp8834
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _10991, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdi, %rcx	# _10988, _10988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %rdx	# _10991, _10990
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rcx	# _10988
	xorl	%ebx, %ebx	# _10988
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %r8	# tmp8811, tmp8811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rcx, %rax	# _10988, p1
	adcq	%rbx, %rdx	# _10988, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %edi	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rax, 704(%rsp)	# p1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	704(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdx, 712(%rsp)	# p1, %sfp
	movq	712(%rsp), %rcx	# %sfp, _10985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9420
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _10985
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _10985, _10984, _10984
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	712(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%rcx, %rsi	# _10984, p0
	adcq	%rbx, %rdi	# _10984, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %r11d	#, _10979
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rdi, %rbx	# p0, acc0
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rsi, %r10	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rdi, %rsi	# _10981, _10981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%rbx, %r11	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-40(%r14,%r15), %rbx	# MEM <uint128_t> [(char * {ref-all})out_282 + -48B + ivtmp.201_525 * 1], _10977
	movq	%rbx, %rcx	# _10977, _10977
	xorl	%ebx, %ebx	# _10977
	shrq	%rcx	# _10977
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r8, %rcx	# tmp8811, _10976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r11, %r8	# _10973, _10973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r9, %rbx	#, _10976
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rax, %rcx	# p1_10982, _10975
	adcq	%rdx, %rbx	# p1_10982, _10975
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%rsi	# _10981
	xorl	%edi, %edi	# _10981
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rsi, %rcx	# _10981, acc1
	adcq	%rdi, %rbx	# _10981, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%r8	# _10973
	xorl	%r9d, %r9d	# _10973
	movq	%r8, %rax	# _10973, _10973
	movq	%r9, %rdx	# _10973, _10973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %r8	# %sfp, tmp8847
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rcx, %rax	# acc1, _10973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r10, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	# acc1, _10973
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %r10	# pr0, tmp8852
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rax, %rsi	# _10973, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r11, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, 704(%rsp)	# acc1, %sfp
	movq	736(%rsp), %rax	# %sfp, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, 712(%rsp)	# acc1, %sfp
	movq	712(%rsp), %rsi	# %sfp, tmp8848
	imulq	704(%rsp), %r8	# %sfp, tmp8847
	movq	736(%rsp), %rdx	# %sfp, tmp9430
	imulq	%rax, %rsi	# _333, tmp8848
	addq	%rsi, %r8	# tmp8848, tmp8849
	mulx	704(%rsp), %rsi, %rdi	# %sfp, _10968, _10968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rcx, %rdx	# acc0, tmp9432
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r8	# _10968, tmp8851
	movq	%r8, %rdi	# tmp8851, _10968
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %r8	# acc0, tmp8853
	imulq	%r12, %r8	# pr0, tmp8853
	addq	%r8, %r10	# tmp8853, tmp8854
	mulx	%r12, %r8, %r9	# pr0, _10970, _10970
	addq	%r9, %r10	# _10970, tmp8856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r8, %rsi	# _10970, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r9	# %sfp, acc1
	movq	%r13, %r8	# pr0, tmp8857
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rdi	# _10970, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %r10	# %sfp, acc1
	imulq	%r9, %r8	# acc1, tmp8857
	movq	%r10, %rdx	# acc1, tmp8858
	imulq	%r12, %rdx	# pr0, tmp8858
	addq	%rdx, %r8	# tmp8858, tmp8859
	movq	%r9, %rdx	# acc1, tmp9721
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %r9	# %sfp, tmp8862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	mulx	%r12, %r10, %r11	# pr0, _10965, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rdx	# %sfp, tmp9436
	imulq	%rcx, %r9	# acc0, tmp8862
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %r8	# _10965, tmp8861
	movq	%r8, %r11	# tmp8861, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, %r8	# pr1, tmp8863
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _10965, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-32(%r14,%r15), %r10	# MEM <uint128_t> [(char * {ref-all})out_282 + -32B + ivtmp.201_525 * 1], _10954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rbx, %r8	# acc0, tmp8863
	mulx	%rcx, %rcx, %rbx	# acc0, _10966, _10966
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _10965, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-24(%r14,%r15), %r11	# MEM <uint128_t> [(char * {ref-all})out_282 + -32B + ivtmp.201_525 * 1], _10954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8862, tmp8864
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %r9	# tmp8811,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rbx, %r8	# _10966, tmp8866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _10966, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdi, %rcx	# _10963, _10963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %rdx	# _10966, _10965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rcx	# _10963
	xorl	%ebx, %ebx	# _10963
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %r8	# tmp8811, tmp8811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rcx, %rax	# _10963, p1
	adcq	%rbx, %rdx	# _10963, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %edi	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rax, 704(%rsp)	# p1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	704(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdx, 712(%rsp)	# p1, %sfp
	movq	712(%rsp), %rcx	# %sfp, _10960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9439
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _10960
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _10960, _10959, _10959
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	712(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%rcx, %rsi	# _10959, p0
	adcq	%rbx, %rdi	# _10959, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %r11d	#, _10954
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rdi, %rbx	# p0, acc0
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rsi, %r10	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rdi, %rsi	# _10956, _10956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%rbx, %r11	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-24(%r14,%r15), %rbx	# MEM <uint128_t> [(char * {ref-all})out_282 + -32B + ivtmp.201_525 * 1], _10952
	movq	%rbx, %rcx	# _10952, _10952
	xorl	%ebx, %ebx	# _10952
	shrq	%rcx	# _10952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r8, %rcx	# tmp8811, _10951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r11, %r8	# _10948, _10948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r9, %rbx	#, _10951
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rax, %rcx	# p1_10957, _10950
	adcq	%rdx, %rbx	# p1_10957, _10950
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%rsi	# _10956
	xorl	%edi, %edi	# _10956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rsi, %rcx	# _10956, acc1
	adcq	%rdi, %rbx	# _10956, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%r8	# _10948
	xorl	%r9d, %r9d	# _10948
	movq	%r8, %rax	# _10948, _10948
	movq	%r9, %rdx	# _10948, _10948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %r8	# %sfp, tmp8879
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rcx, %rax	# acc1, _10948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r10, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	# acc1, _10948
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %r10	# pr0, tmp8884
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%rax, %rsi	# _10948, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	movq	%r11, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, 704(%rsp)	# acc1, %sfp
	movq	736(%rsp), %rax	# %sfp, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, 712(%rsp)	# acc1, %sfp
	movq	712(%rsp), %rsi	# %sfp, tmp8880
	imulq	704(%rsp), %r8	# %sfp, tmp8879
	movq	736(%rsp), %rdx	# %sfp, tmp9449
	imulq	%rax, %rsi	# _333, tmp8880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rsi, %r8	# tmp8880, tmp8881
	mulx	704(%rsp), %rsi, %rdi	# %sfp, _10943, _10943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rcx, %rdx	# acc0, tmp9451
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r8	# _10943, tmp8883
	movq	%r8, %rdi	# tmp8883, _10943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %r8	# acc0, tmp8885
	imulq	%r12, %r8	# pr0, tmp8885
	addq	%r8, %r10	# tmp8885, tmp8886
	mulx	%r12, %r8, %r9	# pr0, _10945, _10945
	addq	%r9, %r10	# _10945, tmp8888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r8, %rsi	# _10945, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r9	# %sfp, acc1
	movq	%r13, %r8	# pr0, tmp8889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r10, %rdi	# _10945, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %r10	# %sfp, acc1
	imulq	%r9, %r8	# acc1, tmp8889
	movq	%r10, %rdx	# acc1, tmp8890
	imulq	%r12, %rdx	# pr0, tmp8890
	addq	%rdx, %r8	# tmp8890, tmp8891
	movq	%r9, %rdx	# acc1, tmp9712
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %r9	# %sfp, tmp8894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	mulx	%r12, %r10, %r11	# pr0, _10940, _10940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rdx	# %sfp, tmp9455
	imulq	%rcx, %r9	# acc0, tmp8894
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %r8	# _10940, tmp8893
	movq	%r8, %r11	# tmp8893, _10940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, %r8	# pr1, tmp8895
	imulq	%rbx, %r8	# acc0, tmp8895
	mulx	%rcx, %rcx, %rbx	# acc0, _10941, _10941
	addq	%r9, %r8	# tmp8894, tmp8896
	addq	%rbx, %r8	# _10941, tmp8898
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %r10	# _10941, _10940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdi, %rcx	# _10938, _10938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %r11	# _10941, _10940
	movq	%r10, %rax	# _10940, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rcx	# _10938
	xorl	%ebx, %ebx	# _10938
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _10940, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rcx, %rax	# _10938, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-16(%r14,%r15), %r8	# MEM <uint128_t> [(char * {ref-all})out_282 + -16B + ivtmp.201_525 * 1], _10929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vpextrq	$1, %xmm0, %r10	# tmp8811,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	adcq	%rbx, %rdx	# _10938, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %edi	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rax, 704(%rsp)	# p1, %sfp
	movq	%rdx, 712(%rsp)	# p1, %sfp
	movq	712(%rsp), %rcx	# %sfp, _10935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9458
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	movq	-8(%r14,%r15), %r9	# MEM <uint128_t> [(char * {ref-all})out_282 + -16B + ivtmp.201_525 * 1], _10929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	704(%rsp), %rax	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _10935
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _10935, _10934, _10934
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	712(%rsp), %rdx	# %sfp, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%rcx, %rsi	# _10934, p0
	adcq	%rbx, %rdi	# _10934, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	andl	$1, %r9d	#, _10929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rdi, %rbx	# p0, acc0
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	addq	%rsi, %r8	# acc0, _10929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rdi, %rsi	# _10931, _10931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	adcq	%rbx, %r9	# acc0, _10929
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	-8(%r14,%r15), %rbx	# MEM <uint128_t> [(char * {ref-all})out_282 + -16B + ivtmp.201_525 * 1], _10927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:527:                 acc0 += poly_n & mask65;
	vmovq	%r8, %xmm6	# _10929, acc0
	vpinsrq	$1, %r9, %xmm6, %xmm6	#, _10929, acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	vmovq	%xmm0, %r9	# tmp8811, tmp8811
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	movq	%rbx, %rcx	# _10927, _10927
	xorl	%ebx, %ebx	# _10927
	shrq	%rcx	# _10927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%r9, %rcx	# tmp8811, _10926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	vpextrq	$1, %xmm6, %r9	# acc0, _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%r10, %rbx	#, _10926
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rax, %rcx	# p1_10932, _10925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r9, %r8	# _10923, _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	adcq	%rdx, %rbx	# p1_10932, _10925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	shrq	%rsi	# _10931
	xorl	%edi, %edi	# _10931
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %r10	# %sfp, _333
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:528:                 acc1 += (poly_n >> 65) + pow63;
	addq	%rsi, %rcx	# _10931, acc1
	adcq	%rdi, %rbx	# _10931, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	shrq	%r8	# _10923
	xorl	%r9d, %r9d	# _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r10, %rsi	# _333, tmp8912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	movq	%r8, %rax	# _10923, _10923
	movq	%r9, %rdx	# _10923, _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %r9	# %sfp, tmp8911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm6, %r8	# acc0, tmp8916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	addq	%rcx, %rax	# acc1, _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	vmovq	%xmm6, %rcx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:530:                 acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	# acc1, _10923
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rax, 704(%rsp)	# acc1, %sfp
	imulq	%rax, %r9	# acc1, tmp8911
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	vpextrq	$1, %xmm6, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, 712(%rsp)	# acc1, %sfp
	movq	%r10, %rdx	# _333, tmp9468
	imulq	712(%rsp), %rsi	# %sfp, tmp8912
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:531:                 acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %r8	# pr0, tmp8916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	768(%rsp), %rax	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rsi, %r9	# tmp8912, tmp8913
	mulx	704(%rsp), %rsi, %rdi	# %sfp, _10918, _10918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rcx, %rdx	# acc0, tmp9470
	mulx	%r12, %r10, %r11	# pr0, _10920, _10920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rdi, %r9	# _10918, tmp8915
	movq	%r9, %rdi	# tmp8915, _10918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rbx, %r9	# acc0, tmp8917
	imulq	%r12, %r9	# pr0, tmp8917
	addq	%r9, %r8	# tmp8917, tmp8918
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %r9	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r11, %r8	# _10920, tmp8920
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r10, %rsi	# _10920, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %r10	# %sfp, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:533:                 unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r8, %rdi	# _10920, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %r8	# pr0, tmp8921
	movq	%r10, %rdx	# acc1, tmp8922
	imulq	%r9, %r8	# acc1, tmp8921
	imulq	%r12, %rdx	# pr0, tmp8922
	addq	%rdx, %r8	# tmp8922, tmp8923
	movq	%r9, %rdx	# acc1, tmp9701
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, %r9	# pr1, tmp8927
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	mulx	%r12, %r10, %r11	# pr0, _10915, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rbx, %r9	# acc0, tmp8927
	movq	%rax, %rdx	# pr1, tmp9474
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r11, %r8	# _10915, tmp8925
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r10, %rax	# _10915, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r8, %r11	# tmp8925, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	776(%rsp), %r8	# %sfp, tmp8926
	imulq	%rcx, %r8	# acc0, tmp8926
	mulx	%rcx, %rcx, %rbx	# acc0, _10916, _10916
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r11, %rdx	# _10915, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r9, %r8	# tmp8927, tmp8928
	addq	%rbx, %r8	# _10916, tmp8930
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _10916, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdi, %rcx	# _10913, _10913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:534:                 unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r8, %rdx	# _10916, _10915
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	shrq	%rcx	# _10913
	xorl	%ebx, %ebx	# _10913
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	addq	%rcx, %rax	# _10913, p1
	adcq	%rbx, %rdx	# _10913, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:537:                 p0 &= mask65;
	andl	$1, %edi	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movq	%rdx, %r10	# p1, _10910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:536:                 p1 += p0 >> 65;
	movq	%rdx, %r9	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9477
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	shrq	%r10	# _10910
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	mulx	%r10, %r10, %r11	# _10910, _10909, _10909
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	movq	%r9, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:539:                 p0 += (p1 >> 65) * 5;
	addq	%r10, %rsi	# _10909, p0
	adcq	%r11, %rdi	# _10909, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:540:                 p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _10906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rsi, %r10	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	movq	%rdi, %rcx	# _10906, _10906
	shrq	%rcx	# _10906
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_10907, _10906
	adcq	%rdx, %rbx	# p1_10907, _10906
	vmovq	%rcx, %xmm2	# _10906, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	andl	$1, %edi	#, p0
	movq	%r15, %rdx	# ivtmp.201, ivtmp.201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:542:                 acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _10906, acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:543:                 acc0 = p0 & mask65;
	movq	%rdi, %r11	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	leaq	64(%r15), %r15	#, ivtmp.201
	cmpq	%r15, 808(%rsp)	# ivtmp.201, %sfp
	jnb	.L28	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	leaq	16(%rdx), %r8	#, ivtmp.195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	cmpq	%r8, 808(%rsp)	# ivtmp.195, %sfp
	jb	.L39	#,
.L50:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vmovdqa	.LC15(%rip), %xmm0	#, tmp8940
	movq	768(%rsp), %rsi	# %sfp, pr1
	movq	776(%rsp), %rdi	# %sfp, pr1
	movq	16(%rbp), %r9	# out, out
	jmp	.L30	#
	.p2align 4,,10
	.p2align 3
.L40:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	movq	%rax, %r8	# ivtmp.195, ivtmp.195
.L30:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:550:             memcpy(&poly_n, poly_data + poly_i, 16);
	movq	(%r9,%rdx), %rax	# MEM <uint128_t> [(char * {ref-all})_10890], _10889
	movq	8(%r9,%rdx), %rdx	# MEM <uint128_t> [(char * {ref-all})_10890], _10889
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vmovq	%xmm0, %rcx	# tmp8940, tmp8940
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	movq	%rdx, %rbx	# _10889, _10888
	andl	$1, %ebx	#, _10888
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	addq	%rax, %r10	# _10888, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:553:             acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _10886, _10886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:552:             acc0 += poly_n & mask65;
	adcq	%rbx, %r11	# _10888, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:553:             acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _10886
	xorl	%edx, %edx	# _10886
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	vpextrq	$1, %xmm0, %rbx	# tmp8940,
	addq	%rcx, %rax	# tmp8940, _336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	movq	%r11, %rcx	# _10883, _10883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	movq	%r10, 736(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	adcq	%rbx, %rdx	#, _336
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	shrq	%rcx	# _10883
	xorl	%ebx, %ebx	# _10883
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:555:             acc1 += acc0 >> 65;
	addq	%rcx, %rax	# _10883, _337
	vmovq	%xmm2, %rcx	# acc1, acc1
	adcq	%rbx, %rdx	# _10883, _337
	addq	%rcx, %rax	# acc1, _337
	vpextrq	$1, %xmm2, %rbx	# acc1, acc1
	adcq	%rbx, %rdx	# acc1, _337
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	movq	%r11, %rbx	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdi, %r11	# pr1, tmp8943
	movq	%rax, %rcx	# acc1, acc1
	movq	%rdx, %r14	# acc1, tmp8944
	imulq	%rax, %r11	# acc1, tmp8943
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	andl	$1, %ebx	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rsi, %r14	# pr1, tmp8944
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:556:             acc0 &= mask65;
	movq	%rbx, 744(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdx, %rbx	# acc1, acc1
	movq	%rsi, %rdx	# pr1, tmp9491
	addq	%r14, %r11	# tmp8944, tmp8945
	mulx	%rax, %r14, %r15	# acc1, _10879, _10879
	addq	%r15, %r11	# _10879, tmp8947
	movq	%r14, %rax	# _10879, tmp8949
	movq	%r11, %rdx	# _10879,
	salq	$2, %rax	#, tmp8949
	shldq	$2, %r14, %rdx	#, tmp8949,
	addq	%r14, %rax	# _10879, tmp8949
	adcq	%r11, %rdx	# _10879,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	744(%rsp), %r11	# %sfp, tmp8952
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%rax, %xmm2	# tmp8949, _10878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	736(%rsp), %rax	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#,, _10878, _10878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	736(%rsp), %rdx	# %sfp, tmp9495
	imulq	%r13, %r10	# pr0, tmp8951
	imulq	%r12, %r11	# pr0, tmp8952
	mulx	%r12, %r14, %r15	# pr0, _10880, _10880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %rdx	# acc1, tmp8957
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r10, %r11	# tmp8951, tmp8953
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm2, %r10	# _10878, _10878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r15, %r11	# _10880, tmp8955
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%r14, %r10	# _10880, _10878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r13, %r14	# pr0, tmp8956
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %r15	# tmp8955, _10880
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:558:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vpextrq	$1, %xmm2, %r11	# _10878, _10878
	adcq	%r15, %r11	# _10880, _10878
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rcx, %r14	# acc1, tmp8956
	imulq	%r12, %rdx	# pr0, tmp8957
	addq	%rdx, %r14	# tmp8957, tmp8958
	movq	%rcx, %rdx	# acc1, tmp9689
	mulx	%r12, %rdx, %rcx	# pr0, _10875, _10875
	movq	%rdx, 704(%rsp)	# _10875, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	744(%rsp), %rdx	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %r14	# _10875, tmp8960
	movq	%r14, 712(%rsp)	# tmp8960, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r14	# pr1, tmp8961
	movq	%rdx, %rbx	# acc0, tmp8962
	imulq	%rax, %r14	# acc0, tmp8961
	movq	%rax, %rdx	# acc0, tmp9499
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	704(%rsp), %rax	# %sfp, _10875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rsi, %rbx	# pr1, tmp8962
	addq	%rbx, %r14	# tmp8962, tmp8963
	mulx	%rsi, %rcx, %rbx	# pr1, _10876, _10876
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	712(%rsp), %rdx	# %sfp, _10875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rbx, %r14	# _10876, tmp8965
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _10876, _10875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	movq	%r11, %rcx	# _10873, _10873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:559:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%r14, %rdx	# _10876, _10875
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	shrq	%rcx	# _10873
	xorl	%ebx, %ebx	# _10873
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	addq	%rcx, %rax	# _10873, p1
	adcq	%rbx, %rdx	# _10873, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:562:             p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	movq	%rdx, %rcx	# p1, _10870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:561:             p1 += p0 >> 65;
	movq	%rdx, %r15	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9502
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	shrq	%rcx	# _10870
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	mulx	%rcx, %rcx, %rbx	# _10870, _10869, _10869
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:565:             p1 &= mask65;
	movq	%r15, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:564:             p0 += (p1 >> 65) * 5;
	addq	%r10, %rcx	# p0, p0
	adcq	%r11, %rbx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:565:             p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	xorl	%r11d, %r11d	# _10866
	movq	%rbx, %r10	# _10866, _10866
	shrq	%r10	# _10866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	addq	%rax, %r10	# p1_10867, _10866
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	leaq	16(%r8), %rax	#, ivtmp.195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	adcq	%rdx, %r11	# p1_10867, _10866
	vmovq	%r10, %xmm2	# _10866, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:568:             acc0 = p0 & mask65;
	andl	$1, %ebx	#, p0
	movq	%rcx, %r10	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:567:             acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %r11, %xmm2, %xmm2	#, _10866, acc1, acc1
	movq	%r8, %rdx	# ivtmp.195, ivtmp.201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:568:             acc0 = p0 & mask65;
	movq	%rbx, %r11	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	cmpq	%rax, 808(%rsp)	# ivtmp.195, %sfp
	jnb	.L40	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:571:         if (poly_i < poly_len) {
	movq	808(%rsp), %rax	# %sfp, ptxt_size
	cmpq	%rax, %r8	# ptxt_size, ivtmp.195
	jb	.L48	#,
.L31:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:602:     memcpy(len_block + 8, &ptxt_size, 8);
	movq	808(%rsp), %rdx	# %sfp, len_block
	movq	800(%rsp), %rax	# %sfp, len_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rcx	#, tmp9017
	vpextrq	$1, %xmm2, %rsi	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	768(%rsp), %r14	# %sfp, pr1
	movq	776(%rsp), %r15	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:605:     acc0 += poly_n & mask65;
	movq	%rax, %r8	# len_block, _200
	movq	%rdx, %r9	# len_block, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _201, _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:605:     acc0 += poly_n & mask65;
	andl	$1, %r9d	#, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:605:     acc0 += poly_n & mask65;
	addq	%r10, %r8	# acc0, _200
	adcq	%r11, %r9	# acc0, _200
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	xorl	%ebx, %ebx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:605:     acc0 += poly_n & mask65;
	vmovq	%r8, %xmm6	# _200, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	xorl	%edx, %edx	# _201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	addq	%rcx, %rax	# tmp9017, _727
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:605:     acc0 += poly_n & mask65;
	vpinsrq	$1, %r9, %xmm6, %xmm6	#, _200, acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r15, %r9	# pr1, tmp9019
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	adcq	%rbx, %rdx	#, _727
	vmovq	%xmm2, %rbx	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:609:     acc0 &= mask65;
	vpextrq	$1, %xmm6, %rdi	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	addq	%rbx, %rax	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:608:     acc1 += acc0 >> 65;
	vpextrq	$1, %xmm6, %rbx	# acc0, _203
	movq	%rbx, %rcx	# _203, _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:606:     acc1 += (poly_n >> 65) + pow63;
	adcq	%rsi, %rdx	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:609:     acc0 &= mask65;
	vmovq	%xmm6, %rsi	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:608:     acc1 += acc0 >> 65;
	xorl	%ebx, %ebx	# _203
	shrq	%rcx	# _203
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:608:     acc1 += acc0 >> 65;
	addq	%rax, %rcx	# acc1, acc1
	adcq	%rdx, %rbx	# acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rcx, %r9	# acc1, tmp9019
	movq	%r14, %rdx	# pr1, tmp9020
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:609:     acc0 &= mask65;
	andl	$1, %edi	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rbx, %rdx	# acc1, tmp9020
	addq	%rdx, %r9	# tmp9020, tmp9021
	movq	%r14, %rdx	# pr1, tmp9539
	mulx	%rcx, %rax, %rdx	# acc1, _562, _562
	addq	%rdx, %r9	# _562, tmp9023
	movq	%rax, %r10	# _562, tmp9025
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdi, %rdx	# acc0, tmp9028
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r9, %r11	# _562,
	salq	$2, %r10	#, tmp9025
	shldq	$2, %rax, %r11	#, tmp9025,
	addq	%rax, %r10	# _562, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	vmovq	%xmm6, %rax	# acc0, tmp9027
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r9, %r11	# _562, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r13, %rax	# pr0, tmp9027
	imulq	%r12, %rdx	# pr0, tmp9028
	leaq	(%rax,%rdx), %r8	#, tmp9029
	movq	%rsi, %rdx	# acc0, tmp9543
	mulx	%r12, %rax, %rdx	# pr0, _204, _204
	addq	%rdx, %r8	# _204, tmp9031
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rax, %r10	# _204, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r14, %rdx	# pr1, tmp9033
	movq	%r15, %rax	# pr1, tmp9032
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r8, %r11	# _204, _206
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rsi, %rax	# acc0, tmp9032
	imulq	%rdi, %rdx	# acc0, tmp9033
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:611:     unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %r9	# _206, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	leaq	(%rax,%rdx), %rdi	#, tmp9034
	movq	%r14, %rdx	# pr1, tmp9547
	mulx	%rsi, %r14, %r15	# acc0, _207, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %rdx	# pr0, tmp9550
	movq	%r13, %rsi	# pr0, tmp9037
	imulq	%rcx, %rsi	# acc1, tmp9037
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r15, %rdi	# _207, tmp9036
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r14, %rax	# _207, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r15	# tmp9036, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %rdi	# acc1, tmp9038
	mulx	%rcx, %rcx, %rbx	# acc1, _208, _208
	imulq	%r12, %rdi	# pr0, tmp9038
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r15, %rdx	# _207, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdi, %rsi	# tmp9038, tmp9039
	addq	%rbx, %rsi	# _208, tmp9041
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _208, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:614:     p1 += p0 >> 65;
	movq	%r11, %rcx	# _209, _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:612:     unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	adcq	%rsi, %rdx	# _208, _207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:614:     p1 += p0 >> 65;
	shrq	%rcx	# _209
	xorl	%ebx, %ebx	# _209
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:614:     p1 += p0 >> 65;
	addq	%rcx, %rax	# _209, p1
	adcq	%rbx, %rdx	# _209, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:615:     p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:617:     p0 += (p1 >> 65) * 5;
	movq	%rdx, %rsi	# p1, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:614:     p1 += p0 >> 65;
	movq	%rdx, %r15	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:617:     p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:617:     p0 += (p1 >> 65) * 5;
	shrq	%rsi	# _210
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:617:     p0 += (p1 >> 65) * 5;
	mulx	%rsi, %rsi, %rdi	# _210, _211, _211
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:618:     p1 &= mask65;
	movq	%r15, %rdx	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:617:     p0 += (p1 >> 65) * 5;
	addq	%r10, %rsi	# p0, p0
	adcq	%r9, %rdi	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:618:     p1 &= mask65;
	andl	$1, %edx	#, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:620:     acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _212
	movq	%rdi, %rcx	# _212, _212
	shrq	%rcx	# _212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:620:     acc1 = p1 + (p0 >> 65);
	addq	%rax, %rcx	# p1_580, acc1
	adcq	%rdx, %rbx	# p1_580, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:623:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	movq	%rcx, %rdx	# _213, _213
	xorl	%eax, %eax	# _213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:621:     acc0 = p0 & mask65;
	andl	$1, %edi	#, acc0_582
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:623:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	addq	%rcx, %rdx	# _213, _213
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:626:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrdq	$63, %rbx, %rcx	#, _215, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:623:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rsi, %rax	# acc0_582, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:626:     if ((acc1 >> 63) == 3 && t < h_lo) {
	shrq	$63, %rbx	#, _215
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:626:     if ((acc1 >> 63) == 3 && t < h_lo) {
	xorq	$3, %rcx	#, tmp9109
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:623:     unsigned __int128 h_lo = acc0 | (acc1 << 65);
	orq	%rdi, %rdx	# acc0_582, h_lo
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:626:     if ((acc1 >> 63) == 3 && t < h_lo) {
	orq	%rbx, %rcx	# _215, tmp9109
	jne	.L32	#,
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:624:     unsigned __int128 t = h_lo + 5;
	movq	%rax, %rcx	# h_lo, t_583
	movq	%rdx, %rbx	# h_lo, t_583
	addq	$5, %rcx	#, t_583
	adcq	$0, %rbx	#, t_583
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:626:     if ((acc1 >> 63) == 3 && t < h_lo) {
	cmpq	%rax, %rcx	# h_lo, t_583
	movq	%rbx, %rdi	# t_583, tmp9110
	sbbq	%rdx, %rdi	# h_lo, tmp9110
	cmovc	%rcx, %rax	# h_lo,, t_583, h_lo
	cmovc	%rbx, %rdx	# h_lo,, t_583, h_lo
.L32:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:630:     h_lo += s;
	movq	16(%rbp), %rdi	# out, tmp9559
	movq	808(%rsp), %rbx	# %sfp, ptxt_size
	addq	672(%rsp), %rax	# %sfp, tmp9052
	adcq	680(%rsp), %rdx	# %sfp,
	movq	%rax, (%rdi,%rbx)	# tmp9052, MEM <uint128_t> [(char * {ref-all})_217]
	movq	%rdx, 8(%rdi,%rbx)	#, MEM <uint128_t> [(char * {ref-all})_217]
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:633: }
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
.L47:
	.cfi_restore_state
	movq	%r10, 704(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	vpxor	%xmm0, %xmm0, %xmm0	# tmp9081
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	movq	%rax, %rdx	# aad_len, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	leaq	(%r14,%r8), %rsi	#, _186
	movq	%r11, 712(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	subq	%r8, %rdx	# ivtmp.207, _185
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	leaq	816(%rsp), %rdi	#, tmp8766
	vmovdqa	%xmm2, 736(%rsp)	# acc1, %sfp
	vmovdqa	%xmm0, 816(%rsp)	# tmp9081, MEM[(uint8_t[16] *)&poly_block]
	vzeroupper
	call	memcpy@PLT	#
	movq	824(%rsp), %rdx	# MEM[(uint8_t[16] *)&poly_block], poly_block
	movq	816(%rsp), %rax	# MEM[(uint8_t[16] *)&poly_block], poly_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	movq	704(%rsp), %r10	# %sfp, acc0
	movq	712(%rsp), %r11	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	movq	%rax, %r8	# poly_block, _187
	movq	%rdx, %r9	# poly_block, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _188, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	768(%rsp), %r14	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	andl	$1, %r9d	#, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	addq	%r10, %r8	# acc0, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	776(%rsp), %r15	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	adcq	%r11, %r9	# acc0, _187
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _188
	xorl	%edx, %edx	# _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	movq	%r8, %rsi	# _187, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movq	%rax, %rcx	# _188, _188
	movq	%rdx, %rbx	# _188, _188
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	movq	%r9, %rdi	# _187, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rax	#, tmp8777
	addq	%rcx, %rax	# _188, _3911
	movq	736(%rsp), %rcx	# %sfp, acc1
	adcq	%rbx, %rdx	# _188, _3911
	movq	744(%rsp), %rbx	# %sfp, acc1
	addq	%rax, %rcx	# _3911, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	movq	%r9, %rax	# _190, _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r15, %r9	# pr1, tmp8779
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	adcq	%rdx, %rbx	# _3911, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	shrq	%rax	# _190
	xorl	%edx, %edx	# _190
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	addq	%rax, %rcx	# _190, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r14, %rax	# pr1, tmp8780
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	adcq	%rdx, %rbx	# _190, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rcx, %r9	# acc1, tmp8779
	movq	%r14, %rdx	# pr1, tmp9384
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	andl	$1, %edi	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%rbx, %rax	# acc1, tmp8780
	addq	%rax, %r9	# tmp8780, tmp8781
	mulx	%rcx, %rax, %rdx	# acc1, _3969, _3969
	addq	%rdx, %r9	# _3969, tmp8783
	movq	%rax, %r10	# _3969, tmp8785
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, %rdx	# acc0, tmp9387
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r9, %r11	# _3969,
	salq	$2, %r10	#, tmp8785
	shldq	$2, %rax, %r11	#, tmp8785,
	addq	%rax, %r10	# _3969, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rdi, %rax	# acc0, tmp8788
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r9, %r11	# _3969, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r12, %rax	# pr0, tmp8788
	imulq	%r13, %r8	# pr0, tmp8787
	addq	%rax, %r8	# tmp8788, tmp8789
	mulx	%r12, %rax, %rdx	# pr0, _191, _191
	addq	%rdx, %r8	# _191, tmp8791
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rax, %r10	# _191, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r14, %rdx	# pr1, tmp8793
	movq	%r15, %rax	# pr1, tmp8792
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r8, %r11	# _191, _193
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%rsi, %rax	# acc0, tmp8792
	imulq	%rdi, %rdx	# acc0, tmp8793
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r11, %r9	# _193, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	leaq	(%rax,%rdx), %rdi	#, tmp8794
	movq	%r14, %rdx	# pr1, tmp9391
	mulx	%rsi, %r14, %r15	# acc0, _194, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r12, %rdx	# pr0, tmp9394
	movq	%r13, %rsi	# pr0, tmp8797
	imulq	%rcx, %rsi	# acc1, tmp8797
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%r15, %rdi	# _194, tmp8796
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r14, %rax	# _194, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %r15	# tmp8796, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %rdi	# acc1, tmp8798
	mulx	%rcx, %rcx, %rbx	# acc1, _195, _195
	imulq	%r12, %rdi	# pr0, tmp8798
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r15, %rdx	# _194, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdi, %rsi	# tmp8798, tmp8799
	addq	%rbx, %rsi	# _195, tmp8801
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _195, _194
	adcq	%rsi, %rdx	# _195, _194
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:587:             p1 += p0 >> 65;
	movq	%r11, %rsi	# _196, _196
	xorl	%edi, %edi	# _196
	shrq	%rsi	# _196
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:587:             p1 += p0 >> 65;
	addq	%rax, %rsi	# p1, p1
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp8805
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:588:             p0 &= mask65;
	andl	$1, %r9d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	movq	%rdi, %rax	# p1, _197
	shrq	%rax	# _197
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	mulx	%rax, %rax, %rdx	# _197, _198, _198
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	addq	%r10, %rax	# p0, _198
	adcq	%r9, %rdx	# p0, _198
	movq	%rax, %r10	# _198, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:591:             p1 &= mask65;
	andl	$1, %edi	#, p1_619
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	movq	%rdx, %rax	# _199, _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	movq	%rdx, %r11	# _198, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	xorl	%edx, %edx	# _199
	shrq	%rax	# _199
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	addq	%rsi, %rax	# p1_619, _199
	adcq	%rdi, %rdx	# p1_619, _199
	vmovq	%rax, %xmm2	# _199, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:594:             acc0 = p0 & mask65;
	andl	$1, %r11d	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %rdx, %xmm2, %xmm2	#, _199, acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	cmpq	$63, 808(%rsp)	#, %sfp
	ja	.L49	#,
.L38:
	movl	$16, %r8d	#, ivtmp.195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:514:         uint64_t poly_i = 0;
	xorl	%edx, %edx	# ivtmp.201
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	cmpq	%r8, 808(%rsp)	# ivtmp.195, %sfp
	jnb	.L50	#,
.L39:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:571:         if (poly_i < poly_len) {
	movq	808(%rsp), %rax	# %sfp, ptxt_size
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	movq	%rdx, %r8	# ivtmp.201, ivtmp.195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:571:         if (poly_i < poly_len) {
	cmpq	%rax, %r8	# ptxt_size, ivtmp.195
	jnb	.L31	#,
.L48:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	movq	16(%rbp), %rsi	# out, ivtmp.195
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	movq	%rax, %rdx	# ptxt_size, _10856
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	vpxor	%xmm0, %xmm0, %xmm0	# tmp9082
	leaq	816(%rsp), %rdi	#, tmp8972
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	subq	%r8, %rdx	# ivtmp.195, _10856
	movq	%r10, 704(%rsp)	# acc0, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	addq	%r8, %rsi	# ivtmp.195, ivtmp.195
	movq	%r11, 712(%rsp)	# acc0, %sfp
	vmovdqa	%xmm2, 736(%rsp)	# acc1, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:575:             memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
	vmovdqa	%xmm0, 816(%rsp)	# tmp9082, MEM[(uint8_t[16] *)&poly_block]
	call	memcpy@PLT	#
	movq	824(%rsp), %rdx	# MEM[(uint8_t[16] *)&poly_block], poly_block
	movq	816(%rsp), %rax	# MEM[(uint8_t[16] *)&poly_block], poly_block
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	movq	704(%rsp), %r10	# %sfp, acc0
	movq	712(%rsp), %r11	# %sfp, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	movq	%rax, %r8	# poly_block, _10851
	movq	%rdx, %r9	# poly_block, _10851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movq	%rdx, %rax	# _10849, _10849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	768(%rsp), %rsi	# %sfp, pr1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	andl	$1, %r9d	#, _10851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:578:             acc0 += poly_n & mask65;
	addq	%r10, %r8	# acc0, _10851
	adcq	%r11, %r9	# acc0, _10851
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	shrq	%rax	# _10849
	xorl	%edx, %edx	# _10849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	movq	%r8, %r14	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movq	%rax, %rcx	# _10849, _10849
	movq	%rdx, %rbx	# _10849, _10849
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	xorl	%edx, %edx	#
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	movq	%r9, %rdi	# _10851, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	movabsq	$-9223372036854775808, %rax	#, tmp8983
	addq	%rcx, %rax	# _10849, _10848
	movq	736(%rsp), %rcx	# %sfp, acc1
	adcq	%rbx, %rdx	# _10849, _10848
	movq	744(%rsp), %rbx	# %sfp, acc1
	addq	%rax, %rcx	# _10848, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	movq	%r9, %rax	# _10846, _10846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:579:             acc1 += (poly_n >> 65) + pow63;
	adcq	%rdx, %rbx	# _10848, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	shrq	%rax	# _10846
	xorl	%edx, %edx	# _10846
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	addq	%rax, %rcx	# _10846, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, %rax	# pr1, tmp8986
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:581:             acc1 += acc0 >> 65;
	adcq	%rdx, %rbx	# _10846, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	andl	$1, %edi	#, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%rsi, %rdx	# pr1, tmp9517
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:582:             acc0 &= mask65;
	movq	%rdi, %r15	# acc0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	776(%rsp), %rdi	# %sfp, pr1
	imulq	%rbx, %rax	# acc1, tmp8986
	movq	%rdi, %r9	# pr1, tmp8985
	imulq	%rcx, %r9	# acc1, tmp8985
	addq	%rax, %r9	# tmp8986, tmp8987
	mulx	%rcx, %rax, %rdx	# acc1, _3945, _3945
	addq	%rdx, %r9	# _3945, tmp8989
	movq	%rax, %r10	# _3945, tmp8991
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r14, %rdx	# acc0, tmp9520
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r9, %r11	# _3945,
	salq	$2, %r10	#, tmp8991
	shldq	$2, %rax, %r11	#, tmp8991,
	addq	%rax, %r10	# _3945, _10841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	movq	%r15, %rax	# acc0, tmp8994
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r9, %r11	# _3945, _10841
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	imulq	%r12, %rax	# pr0, tmp8994
	imulq	%r13, %r8	# pr0, tmp8993
	addq	%rax, %r8	# tmp8994, tmp8995
	mulx	%r12, %rax, %rdx	# pr0, _10843, _10843
	addq	%rdx, %r8	# _10843, tmp8997
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	addq	%rax, %r10	# _10843, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rbx, %rax	# acc1, tmp8999
	movq	%r12, %rdx	# pr0, tmp9523
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:584:             unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
	adcq	%r8, %r11	# _10843, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	imulq	%r12, %rax	# pr0, tmp8999
	movq	%r13, %r8	# pr0, tmp8998
	imulq	%rcx, %r8	# acc1, tmp8998
	addq	%rax, %r8	# tmp8999, tmp9000
	mulx	%rcx, %rax, %rdx	# acc1, _10838, _10838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rdi, %rcx	# pr1, tmp9003
	movq	%rsi, %rdi	# pr1, tmp9525
	imulq	%r14, %rcx	# acc0, tmp9003
	imulq	%r15, %rdi	# acc0, tmp9004
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rdx, %r8	# _10838, tmp9002
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rsi, %rdx	# pr1, tmp9526
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%rax, 736(%rsp)	# _10838, %sfp
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:587:             p1 += p0 >> 65;
	movq	%r11, %rsi	# _10836, _10836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rdi	# tmp9003, tmp9005
	mulx	%r14, %rcx, %rbx	# acc0, _10839, _10839
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r8, 744(%rsp)	# tmp9002, %sfp
	movq	736(%rsp), %r8	# %sfp, _10838
	movq	744(%rsp), %r9	# %sfp, _10838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	movq	%r8, %rax	# _10838, _10838
	movq	%r9, %rdx	# _10838, _10838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rbx, %rdi	# _10839, tmp9007
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:585:             unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
	addq	%rcx, %rax	# _10839, _10838
	adcq	%rdi, %rdx	# _10839, _10838
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:587:             p1 += p0 >> 65;
	shrq	%rsi	# _10836
	xorl	%edi, %edi	# _10836
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:587:             p1 += p0 >> 65;
	addq	%rax, %rsi	# p1, p1
	adcq	%rdx, %rdi	# p1, p1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	movl	$5, %edx	#, tmp9011
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:588:             p0 &= mask65;
	andl	$1, %r11d	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	movq	%rdi, %rax	# p1, _10833
	shrq	%rax	# _10833
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	mulx	%rax, %rax, %rdx	# _10833, _10832, _10832
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:590:             p0 += (p1 >> 65) * 5;
	addq	%r10, %rax	# p0, p0
	adcq	%r11, %rdx	# p0, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	xorl	%ebx, %ebx	# _10829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:591:             p1 &= mask65;
	andl	$1, %edi	#, p1_10830
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:594:             acc0 = p0 & mask65;
	movq	%rax, %r10	# p0, acc0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	movq	%rdx, %rcx	# _10829, _10829
	shrq	%rcx	# _10829
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	addq	%rsi, %rcx	# p1_10830, _10829
	adcq	%rdi, %rbx	# p1_10830, _10829
	vmovq	%rcx, %xmm2	# _10829, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:594:             acc0 = p0 & mask65;
	andl	$1, %edx	#, p0
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:593:             acc1 = p1 + (p0 >> 65);
	vpinsrq	$1, %rbx, %xmm2, %xmm2	#, _10829, acc1, acc1
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:594:             acc0 = p0 & mask65;
	movq	%rdx, %r11	# p0, acc0
	jmp	.L31	#
.L35:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	movl	$16, %r8d	#, ivtmp.207
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:514:         uint64_t poly_i = 0;
	xorl	%edx, %edx	# ivtmp.212
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:516:         for (; poly_i + 64 <= poly_len; poly_i += 64) {
	xorl	%r10d, %r10d	# acc0
	xorl	%r11d, %r11d	# acc0
	vpxor	%xmm2, %xmm2, %xmm2	# acc1
	jmp	.L22	#
.L33:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:56:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	vmovdqa	.LC1(%rip), %ymm0	#, _760
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:16:     __m256i * restrict curr_out = (__m256i *)out;
	movq	16(%rbp), %rdx	# out, curr_out
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:32:     __m256i x12_base = _mm256_setr_epi32(1, 2, 3, 4, 5, 6, 7, 8);
	vmovdqa64	.LC0(%rip), %ymm18	#, x12_base
	jmp	.L2	#
.L36:
# /mnt/c/Users/erenh/Documents/ETH_Master/2_Semestre/ASL/Project/team46/Code/src/chacha_poly1305/Best.c:547:         for (; poly_i + 16 <= poly_len; poly_i += 16) {
	movq	%rdx, %r8	# ivtmp.212, ivtmp.207
	jmp	.L24	#
	.cfi_endproc
.LFE7295:
	.size	chacha20_poly1305_aead_best, .-chacha20_poly1305_aead_best
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.quad	8589934593
	.quad	17179869187
	.quad	25769803781
	.quad	34359738375
	.set	.LC1,.LC0
	.align 32
.LC6:
	.byte	2
	.byte	3
	.byte	0
	.byte	1
	.byte	6
	.byte	7
	.byte	4
	.byte	5
	.byte	10
	.byte	11
	.byte	8
	.byte	9
	.byte	14
	.byte	15
	.byte	12
	.byte	13
	.byte	2
	.byte	3
	.byte	0
	.byte	1
	.byte	6
	.byte	7
	.byte	4
	.byte	5
	.byte	10
	.byte	11
	.byte	8
	.byte	9
	.byte	14
	.byte	15
	.byte	12
	.byte	13
	.align 32
.LC7:
	.byte	3
	.byte	0
	.byte	1
	.byte	2
	.byte	7
	.byte	4
	.byte	5
	.byte	6
	.byte	11
	.byte	8
	.byte	9
	.byte	10
	.byte	15
	.byte	12
	.byte	13
	.byte	14
	.byte	3
	.byte	0
	.byte	1
	.byte	2
	.byte	7
	.byte	4
	.byte	5
	.byte	6
	.byte	11
	.byte	8
	.byte	9
	.byte	10
	.byte	15
	.byte	12
	.byte	13
	.byte	14
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC9:
	.long	1634760805
	.long	857760878
	.long	2036477234
	.long	1797285236
	.align 16
.LC11:
	.long	1797285236
	.long	0
	.long	0
	.long	0
	.align 16
.LC12:
	.long	2036477234
	.long	0
	.long	0
	.long	0
	.align 16
.LC13:
	.long	857760878
	.long	0
	.long	0
	.long	0
	.align 16
.LC14:
	.long	1634760805
	.long	0
	.long	0
	.long	0
	.align 16
.LC15:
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
