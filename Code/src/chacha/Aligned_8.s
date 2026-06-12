	.file	"Aligned_8.c"
# GNU C23 (Ubuntu 15.2.0-15ubuntu1~22~ppa2) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=0 -march=x86-64-v3 -mtune=generic -mavx2 -O3 -fomit-frame-pointer -fno-math-errno -fno-ipa-icf -fno-stack-protector -frandom-seed=ASL_BENCHMARK -fasynchronous-unwind-tables -fstack-clash-protection -fcf-protection
	.text
	.p2align 4
	.globl	chacha20_aligned8
	.type	chacha20_aligned8, @function
chacha20_aligned8:
.LFB7284:
	.cfi_startproc
	endbr64	
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
# src/chacha/Aligned_8.c:17:     const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;
	addq	$31, %rcx	#, _1
# src/chacha/Aligned_8.c:7: void chacha20_aligned8(const uint8_t * restrict plaintext, const uint8_t key[restrict 32], const uint8_t nonce[restrict 12], size_t ptxt_size, uint8_t * restrict out) {
	movq	%rdi, %rax	# plaintext, plaintext
# src/chacha/Aligned_8.c:17:     const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;
	movq	%rcx, %rdi	# _1, padded_size
	andq	$-32, %rdi	#, padded_size
# src/chacha/Aligned_8.c:7: void chacha20_aligned8(const uint8_t * restrict plaintext, const uint8_t key[restrict 32], const uint8_t nonce[restrict 12], size_t ptxt_size, uint8_t * restrict out) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	andq	$-32, %rsp	#,
	subq	$1192, %rsp	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	16(%rsi), %ymm5	# MEM[(const uint32_t *)key_85 + 16B], _213
	vpbroadcastd	(%rdx), %ymm2	# MEM[(const uint32_t *)nonce_87], _217
	vpbroadcastd	4(%rdx), %ymm12	# MEM[(const uint32_t *)nonce_87 + 4B], _218
	vpbroadcastd	8(%rdx), %ymm11	# MEM[(const uint32_t *)nonce_87 + 8B], _219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$1634760805, %edx	#, tmp5966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	(%rsi), %ymm4	# MEM[(const uint32_t *)key_85], _209
	vpbroadcastd	4(%rsi), %ymm7	# MEM[(const uint32_t *)key_85 + 4B], _210
	vmovdqa	%ymm5, 968(%rsp)	# _213, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovd	%edx, %xmm5	# tmp5966, tmp5965
	vpbroadcastd	%xmm5, %ymm5	# tmp5965, tmp5965
	movl	$857760878, %edx	#, tmp5969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	8(%rsi), %ymm6	# MEM[(const uint32_t *)key_85 + 8B], _211
	vpbroadcastd	12(%rsi), %ymm9	# MEM[(const uint32_t *)key_85 + 12B], _212
	vmovdqa	%ymm4, 1000(%rsp)	# _209, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm5, %ymm4	# _209, tmp5965, _220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	20(%rsi), %ymm3	# MEM[(const uint32_t *)key_85 + 20B], _214
	vpbroadcastd	24(%rsi), %ymm14	# MEM[(const uint32_t *)key_85 + 24B], _215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm5, 488(%rsp)	# tmp5965, %sfp
	vmovd	%edx, %xmm5	# tmp5969, tmp5968
	movl	$2036477234, %edx	#, tmp5972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vpbroadcastd	28(%rsi), %ymm10	# MEM[(const uint32_t *)key_85 + 28B], _216
	vmovdqa	%ymm7, 808(%rsp)	# _210, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%xmm5, %ymm5	# tmp5968, tmp5968
	vmovdqa	%ymm4, 520(%rsp)	# _220, %sfp
	vmovdqa	%ymm7, %ymm4	# _210, _210
	vpaddd	%ymm7, %ymm5, %ymm7	# _210, tmp5968, _222
	vmovdqa	%ymm5, 456(%rsp)	# tmp5968, %sfp
	vmovd	%edx, %xmm5	# tmp5972, tmp5971
	movl	$1797285236, %edx	#, tmp5975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm6, 776(%rsp)	# _211, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%xmm5, %ymm5	# tmp5971, tmp5971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm9, 744(%rsp)	# _212, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm5, %ymm8	# _211, tmp5971, _224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:1281:   return __extension__ (__m256i)(__v8si){ __A, __A, __A, __A,
	vmovdqa	%ymm3, 712(%rsp)	# _214, %sfp
	vmovdqa	%ymm14, 680(%rsp)	# _215, %sfp
	vmovdqa	%ymm10, 648(%rsp)	# _216, %sfp
	vmovdqa	%ymm2, 616(%rsp)	# _217, %sfp
	vmovdqa	%ymm12, 584(%rsp)	# _218, %sfp
	vmovdqa	%ymm11, 552(%rsp)	# _219, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm5, 424(%rsp)	# tmp5971, %sfp
	vmovd	%edx, %xmm5	# tmp5975, tmp5974
	vpbroadcastd	%xmm5, %ymm5	# tmp5974, tmp5974
	vmovdqa	%ymm5, 392(%rsp)	# tmp5974, %sfp
	vpaddd	%ymm9, %ymm5, %ymm15	# _212, tmp5974, _226
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	andq	$-512, %rcx	#, full_size
	je	.L21	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm7, %ymm0	# _217, _222, _516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$8, %esi	#, tmp7034
# src/chacha/Aligned_8.c:51:     size_t i = 0;
	xorl	%edx, %edx	# i
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm7, -56(%rsp)	# _222, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _516, tmp5977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm8, -88(%rsp)	# _224, %sfp
	vpaddd	%ymm3, %ymm0, %ymm2	# _214, tmp5977, _521
	vmovdqa	%ymm15, -120(%rsp)	# _226, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm2, %ymm3	# _210, _521, _524
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm1	#, _524, tmp5980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _524, tmp5981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp5981, tmp5980, _389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm4	# _389, _222, _392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm0, %ymm4, %ymm0	# tmp5977, _392, _394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm0, %ymm0	#, _394, tmp5983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm2, %ymm5	# tmp5983, _521, _399
	vmovdqa	%ymm5, 200(%rsp)	# _399, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm1, %ymm1	# _399, _389, _401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _401, tmp5986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _401, tmp5987
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm5	# tmp5987, tmp5986, _406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm8, %ymm2	# _218, _224, _409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _409, tmp5989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm5, 168(%rsp)	# _406, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm2, %ymm5	# _215, tmp5989, _414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm5, %ymm3	# _211, _414, _417
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm1	#, _417, tmp5992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _417, tmp5993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp5993, tmp5992, _423
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm3	# _423, _224, _426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm3, %ymm2	# tmp5989, _426, _428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm6	#, _428, tmp5995
	vmovdqa	%ymm6, 72(%rsp)	# tmp5995, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm5, %ymm6	# tmp5995, _414, _433
	vmovdqa	%ymm6, 136(%rsp)	# _433, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm1, %ymm1	# _433, _423, _435
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _435, tmp5998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _435, tmp5999
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm14	# tmp5999, tmp5998, _440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm11, %ymm15, %ymm2	# _219, _226, _443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _443, tmp6001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm4, %ymm4	# _440, _392, _175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm14, 104(%rsp)	# _440, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm4, 264(%rsp)	# _175, %sfp
	vpaddd	%ymm10, %ymm2, %ymm5	# _216, tmp6001, _108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm5, %ymm1	# _212, _108, _111
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm6	#, _111, tmp6004
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _111, tmp6005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm6, %ymm1	# tmp6005, tmp6004, _117
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm6	# _117, _226, _120
	vmovdqa	%ymm6, 360(%rsp)	# _120, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _120, tmp6001, _122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm6	#, _122, tmp6007
	vmovdqa	%ymm6, 40(%rsp)	# tmp6007, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm5, %ymm6	# tmp6007, _108, _127
	vmovdqa	%ymm6, 328(%rsp)	# _127, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm1, %ymm1	# _127, _117, _129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _129, tmp6010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _129, tmp6011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm6	# tmp6011, tmp6010, _134
	vmovdqa	%ymm6, 296(%rsp)	# _134, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm3, %ymm4	# _134, _426, _259
	vmovdqa	%ymm4, 232(%rsp)	# _259, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm0, %ymm0	# _259, tmp5983, _261
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm4	#, _261, tmp6013
	vmovdqa	%ymm4, 8(%rsp)	# tmp6013, %sfp
# src/chacha/Aligned_8.c:31:     __m256i x12_base = _mm256_setr_epi32(1, 2, 3, 4, 5, 6, 7, 8);
	vmovdqa	.LC0(%rip), %ymm4	#, x12_base
	vmovdqa	%ymm4, 1160(%rsp)	# x12_base, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovd	%esi, %xmm4	# tmp7034, tmp7033
	vpbroadcastd	%xmm4, %ymm4	# tmp7033, tmp7033
	vmovdqa	%ymm4, -24(%rsp)	# tmp7033, %sfp
	.p2align 4
	.p2align 3
.L3:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	1160(%rsp), %ymm7	# %sfp, x12_base
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	8(%rsp), %ymm8	# %sfp, tmp6013
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %rdx	#, i
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %r8	#, out
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	520(%rsp), %ymm5	# %sfp, _220
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	addq	$512, %rax	#, plaintext
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	168(%rsp), %ymm3	# %sfp, _406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	264(%rsp), %ymm9	# %sfp, _175
	vpxor	%ymm5, %ymm7, %ymm0	# _220, x12_base, _482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _482, tmp6016
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	968(%rsp), %ymm0, %ymm4	# %sfp, tmp6016, _487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1000(%rsp), %ymm4, %ymm2	# %sfp, _487, _490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm1	#, _490, tmp6019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _490, tmp6020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm1, %ymm1	# tmp6020, tmp6019, _496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm1, %ymm5	# _220, _496, _499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm0, %ymm5, %ymm0	# tmp6016, _499, _501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _406, _499, _137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	40(%rsp), %ymm5, %ymm2	# %sfp, _137, _139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm0, %ymm0	#, _501, tmp6022
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _139, tmp6028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm4	# tmp6022, _487, _506
	vpaddd	136(%rsp), %ymm2, %ymm14	# %sfp, tmp6028, _144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _506, _496, _508
	vpxor	%ymm9, %ymm0, %ymm0	# _175, tmp6022, _177
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm4, %ymm4	# tmp6013, _506, _266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm14, %ymm3	# _406, _144, _146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _508, tmp6025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _177, tmp6040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	328(%rsp), %ymm0, %ymm10	# %sfp, tmp6040, _228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _508, tmp6026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm15, %ymm15	# tmp6026, tmp6025, _513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm1	#, _146, tmp6031
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _146, tmp6032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp6032, tmp6031, _151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# _151, _137, _155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm5, %ymm2	# tmp6028, _155, _157
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm3	#, _157, tmp6034
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	104(%rsp), %ymm10, %ymm2	# %sfp, _228, _230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm3, 1128(%rsp)	# tmp6034, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _144, _164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm1	# _164, _151, _166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm11	#, _166, tmp6037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _166, tmp6038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm11, %ymm11	# tmp6038, tmp6037, _172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm1	#, _230, tmp6043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _230, tmp6044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm1, %ymm1	# tmp6044, tmp6043, _235
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm1, %ymm9	# _175, _235, _239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm0, %ymm9, %ymm0	# tmp6040, _239, _241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _172, _239, _4629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm0, %ymm0	#, _241, tmp6046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# tmp6046, _228, _248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _248, _235, _250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _250, tmp6049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _250, tmp6050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm13, %ymm13	# tmp6050, tmp6049, _256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	296(%rsp), %ymm4, %ymm1	# %sfp, _266, _268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm2	#, _268, tmp6052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _268, tmp6053
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm2	# tmp6053, tmp6052, _273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	232(%rsp), %ymm2, %ymm6	# %sfp, _273, _277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm6, %ymm3	# tmp6013, _277, _279
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm6, %ymm6	# _256, _277, _4666
	vpaddd	360(%rsp), %ymm15, %ymm8	# %sfp, _513, _297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _279, tmp6055
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6055, _266, _286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _4629, tmp6055, _4632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _4632, tmp6085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm2, %ymm2	# _286, _273, _288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm1	#, _288, tmp6058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _288, tmp6059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm1, %ymm1	# tmp6059, tmp6058, _294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	72(%rsp), %ymm8, %ymm2	# %sfp, _297, _299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _299, tmp6061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	200(%rsp), %ymm2, %ymm7	# %sfp, tmp6061, _304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm15, %ymm15	# _304, _513, _306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm12	#, _306, tmp6064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _306, tmp6065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp6065, tmp6064, _185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm8, %ymm8	# _185, _297, _189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm8, %ymm2	# tmp6061, _189, _191
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _294, _189, _4703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _191, tmp6067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6067, _304, _198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _4666, tmp6067, _4669
	vpxor	%ymm7, %ymm12, %ymm12	# _198, _185, _200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6085, _198, _4637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm15	#, _200, tmp6070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _200, tmp6071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _4637, _172, _4640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm15, %ymm15	# tmp6071, tmp6070, _206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm5, %ymm5	# _206, _155, _4592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _4592, tmp6046, _4595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _4595, tmp6073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm4	# tmp6073, _286, _4600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm15, %ymm15	# _4600, _206, _4603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm12	#, _4603, tmp6076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _4603, tmp6077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm15, %ymm15	# tmp6076, tmp6077, _4609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm5, %ymm5	# _4609, _4592, _4611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm12	# _4611, tmp6073, _4614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _4614, tmp6079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6079, _4600, _4618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm15, %ymm15	# _4618, _4609, _4620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm15, %ymm0	#, _4620, tmp6082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm15, %ymm15	#, _4620, tmp6083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm15, %ymm15	# tmp6082, tmp6083, _4626
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm0	#, _4640, tmp6088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _4626, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _4640, tmp6089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm11, %ymm11	# tmp6088, tmp6089, _4646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _4646, _4629, _4648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _4648, tmp6085, _4651
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _4651, tmp6091
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _4669, tmp6097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6091, _4637, _4655
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6097, _164, _4674
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _4655, _4646, _4657
	vpxor	%ymm14, %ymm13, %ymm13	# _4674, _256, _4677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm0	#, _4657, tmp6094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _4657, tmp6095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm11, %ymm11	# tmp6094, tmp6095, _4663
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm0	#, _4677, tmp6100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _4677, tmp6101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _4663, _4611, _4739
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm13, %ymm13	# tmp6100, tmp6101, _4683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm0	# %sfp, _4703, _4706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm6, %ymm6	# _4683, _4666, _4685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _4706, tmp6109
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _4685, tmp6097, _4688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _4688, tmp6103
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# tmp6109, _248, _4711
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6103, _4674, _4692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _4711, _294, _4714
	vpxor	%ymm14, %ymm13, %ymm13	# _4692, _4683, _4694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _4694, tmp6106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _4694, tmp6107
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6106, tmp6107, _4700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _4714, tmp6112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4714, tmp6113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm9, %ymm9	# _4700, _4648, _4777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6112, tmp6113, _4720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _4777, tmp6079, _4780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _4780, tmp6133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _4720, _4703, _4722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm0, %ymm0	# _4722, tmp6109, _4725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm0, %ymm0	#, _4725, tmp6115
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# tmp6115, _4711, _4729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _4739, tmp6115, _4742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm0, %ymm0	#, _4742, tmp6121
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _4729, _4720, _4731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6133, _4729, _4784
	vpaddd	%ymm0, %ymm14, %ymm14	# tmp6121, _4692, _4746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _4731, tmp6118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm13, %ymm13	# _4784, _4700, _4786
	vpxor	%ymm14, %ymm11, %ymm11	# _4746, _4663, _4748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4731, tmp6119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6118, tmp6119, _4737
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _4748, tmp6124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _4748, tmp6125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _4737, _4685, _4815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6124, tmp6125, _4754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _4786, tmp6136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _4815, tmp6091, _4818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _4754, _4739, _4756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _4786, tmp6137
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _4818, tmp6145
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _4756, tmp6121, _4760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6145, _4618, _4822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm0, %ymm0	#, _4760, tmp6127
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _4822, _4737, _4824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm0, 1128(%rsp)	# tmp6127, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _4746, _4765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _4765, _4754, _4768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm0	#, _4768, tmp6130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _4768, tmp6131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm11, %ymm11	# tmp6130, tmp6131, _4774
	vpor	%ymm15, %ymm13, %ymm0	# tmp6136, tmp6137, _4792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _4626
	vpaddd	%ymm0, %ymm9, %ymm9	# _4792, _4777, _4794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _4794, tmp6133, _4798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _4626, _4722, _4853
	vpaddd	%ymm11, %ymm9, %ymm9	# _4774, _4794, _4947
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _4798, tmp6139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _4853, tmp6103, _4856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _4856, tmp6157
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6139, _4784, _4803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _4803, _4792, _4806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6157, _4655, _4860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _4806, tmp6142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4806, tmp6143
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6142, tmp6143, _4812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _4824, tmp6148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4824, tmp6149
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6148, tmp6149, _4830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _4830, _4815, _4832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _4832, tmp6145, _4836
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _4812, _4832, _4984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _4836, tmp6151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6151, _4822, _4841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _4947, tmp6151, _4950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _4950, tmp6181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _4841, _4830, _4844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _4844, tmp6154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4844, tmp6155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6154, tmp6155, _4850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _4626, _4860, _4862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _4862, tmp6160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _4862, tmp6161
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6160, tmp6161, _4868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _4868, _4853, _4870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _4870, tmp6157, _4874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _4850, _4870, _5021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _4874, tmp6163
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6163, _4860, _4879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _4984, tmp6163, _4987
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _4987, tmp6193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _4879, _4868, _4882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6181, _4879, _4955
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _4882, tmp6166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _4882, tmp6167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _4955, _4774, _4958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6166, tmp6167, _4888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6193, _4765, _4992
	vpaddd	%ymm13, %ymm5, %ymm5	# _4888, _4756, _4910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _4992, _4812, _4995
	vpxor	%ymm5, %ymm12, %ymm12	# _4910, tmp6139, _4913
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _4913, tmp6169
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6169, _4841, _4918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _4918, _4888, _4921
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _4921, tmp6172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _4921, tmp6173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6172, tmp6173, _4927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _4927, _4910, _4929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _4929, tmp6169, _4932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _4932, tmp6175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6175, _4918, _4936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _4936, _4927, _4938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _4938, tmp6178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _4938, tmp6179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6178, tmp6179, _4944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _4958, tmp6184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _4944, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _4958, tmp6185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6184, tmp6185, _4964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _4964, _4947, _4966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _4966, tmp6181, _4969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _4969, tmp6187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6187, _4955, _4973
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _4973, _4964, _4975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _4975, tmp6190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _4975, tmp6191
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6190, tmp6191, _4981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _4995, tmp6196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4995, tmp6197
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _4981, _4929, _5057
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6196, tmp6197, _5001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5001, _4984, _5003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5003, tmp6193, _5006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5006, tmp6199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6199, _4992, _5010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5010, _5001, _5012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5012, tmp6202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5012, tmp6203
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6202, tmp6203, _5018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _5021, _5024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5018, _4966, _5095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5024, tmp6205
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5095, tmp6175, _5098
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5098, tmp6229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6205, _4803, _5029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5029, _4850, _5032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _5032, tmp6208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5032, tmp6209
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6208, tmp6209, _5038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5038, _5021, _5040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _5040, tmp6205, _5043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5043, tmp6211
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6211, _5029, _5047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5057, tmp6211, _5060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5060, tmp6217
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5047, _5038, _5049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6229, _5047, _5102
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6217, _5010, _5064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _5049, tmp6214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5102, _5018, _5104
	vpxor	%ymm14, %ymm11, %ymm11	# _5064, _4981, _5066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5049, tmp6215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6214, tmp6215, _5055
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _5066, tmp6220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5066, tmp6221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5055, _5003, _5133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6220, tmp6221, _5072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5133, tmp6187, _5136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5072, _5057, _5074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5074, tmp6217, _5078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5078, tmp6223
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6223, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _5064, _5083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _5083, _5072, _5086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5086, tmp6226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5086, tmp6227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6226, tmp6227, _5092
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5104, tmp6232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5104, tmp6233
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6232, tmp6233, _5110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5110, _5095, _5112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5112, tmp6229, _5116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5092, _5112, _5265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5116, tmp6235
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5136, tmp6241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _4944
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6235, _5102, _5121
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6241, _4936, _5140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5121, _5110, _5124
	vpxor	%ymm4, %ymm1, %ymm1	# _5140, _5055, _5142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _4944, _5040, _5171
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5124, tmp6238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5124, tmp6239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _5171, tmp6199, _5174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5174, tmp6253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6238, tmp6239, _5130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _5142, tmp6244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5142, tmp6245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6253, _4973, _5178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6244, tmp6245, _5148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5148, _5133, _5150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5150, tmp6241, _5154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5130, _5150, _5302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5154, tmp6247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6247, _5140, _5159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5265, tmp6247, _5268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5268, tmp6277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _5159, _5148, _5162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _5162, tmp6250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5162, tmp6251
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6250, tmp6251, _5168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _4944, _5178, _5180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5180, tmp6256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5180, tmp6257
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6256, tmp6257, _5186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _5186, _5171, _5188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _5188, tmp6253, _5192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5168, _5188, _5339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5192, tmp6259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6259, _5178, _5197
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5302, tmp6259, _5305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5305, tmp6289
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _5197, _5186, _5200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6277, _5197, _5273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5200, tmp6262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5200, tmp6263
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5273, _5092, _5276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6262, tmp6263, _5206
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6289, _5083, _5310
	vpaddd	%ymm13, %ymm5, %ymm5	# _5206, _5074, _5228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5310, _5130, _5313
	vpxor	%ymm5, %ymm12, %ymm12	# _5228, tmp6235, _5231
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5231, tmp6265
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6265, _5159, _5236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5236, _5206, _5239
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5239, tmp6268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5239, tmp6269
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6268, tmp6269, _5245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _5245, _5228, _5247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _5247, tmp6265, _5250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5250, tmp6271
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6271, _5236, _5254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5254, _5245, _5256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5256, tmp6274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5256, tmp6275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6274, tmp6275, _5262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _5276, tmp6280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _5262, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5276, tmp6281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6280, tmp6281, _5282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5282, _5265, _5284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5284, tmp6277, _5287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5287, tmp6283
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6283, _5273, _5291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5291, _5282, _5293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5293, tmp6286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5293, tmp6287
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6286, tmp6287, _5299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5313, tmp6292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5313, tmp6293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5299, _5247, _5375
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6292, tmp6293, _5319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5319, _5302, _5321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5321, tmp6289, _5324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5324, tmp6295
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6295, _5310, _5328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5328, _5319, _5330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5330, tmp6298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5330, tmp6299
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6298, tmp6299, _5336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _5339, _5342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5336, _5284, _5413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5342, tmp6301
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5413, tmp6271, _5416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5416, tmp6325
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6301, _5121, _5347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5347, _5168, _5350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _5350, tmp6304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5350, tmp6305
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6304, tmp6305, _5356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5356, _5339, _5358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _5358, tmp6301, _5361
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5361, tmp6307
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6307, _5347, _5365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5375, tmp6307, _5378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5378, tmp6313
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5365, _5356, _5367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6325, _5365, _5420
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6313, _5328, _5382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _5367, tmp6310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5420, _5336, _5422
	vpxor	%ymm14, %ymm11, %ymm11	# _5382, _5299, _5384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5367, tmp6311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6310, tmp6311, _5373
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _5384, tmp6316
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5384, tmp6317
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5373, _5321, _5451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6316, tmp6317, _5390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5451, tmp6283, _5454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _5262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5454, tmp6337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5390, _5375, _5392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5392, tmp6313, _5396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6337, _5254, _5458
	vpaddd	%ymm15, %ymm8, %ymm8	# _5262, _5358, _5489
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5396, tmp6319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _5458, _5373, _5460
	vpxor	%ymm8, %ymm2, %ymm2	# _5489, tmp6295, _5492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6319, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _5382, _5401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5492, tmp6349
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6349, _5291, _5496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _5401, _5390, _5404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5404, tmp6322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5404, tmp6323
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6322, tmp6323, _5410
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5422, tmp6328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5422, tmp6329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6328, tmp6329, _5428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5428, _5413, _5430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5430, tmp6325, _5434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5410, _5430, _5583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5434, tmp6331
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6331, _5420, _5439
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5439, _5428, _5442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5442, tmp6334
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5442, tmp6335
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6334, tmp6335, _5448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _5460, tmp6340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5460, tmp6341
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6340, tmp6341, _5466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5466, _5451, _5468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5468, tmp6337, _5472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5448, _5468, _5620
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5472, tmp6343
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6343, _5458, _5477
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5583, tmp6343, _5586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5586, tmp6373
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _5477, _5466, _5480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _5480, tmp6346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5480, tmp6347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6346, tmp6347, _5486
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _5262, _5496, _5498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5498, tmp6352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5498, tmp6353
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6352, tmp6353, _5504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _5504, _5489, _5506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _5506, tmp6349, _5510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5486, _5506, _5657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5510, tmp6355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6355, _5496, _5515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5620, tmp6355, _5623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5623, tmp6385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _5515, _5504, _5518
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6373, _5515, _5591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5518, tmp6358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5518, tmp6359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5591, _5410, _5594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6358, tmp6359, _5524
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6385, _5401, _5628
	vpaddd	%ymm13, %ymm5, %ymm5	# _5524, _5392, _5546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5628, _5448, _5631
	vpxor	%ymm5, %ymm12, %ymm12	# _5546, tmp6331, _5549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5549, tmp6361
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6361, _5477, _5554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5554, _5524, _5557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5557, tmp6364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5557, tmp6365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6364, tmp6365, _5563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _5563, _5546, _5565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _5565, tmp6361, _5568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5568, tmp6367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6367, _5554, _5572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5572, _5563, _5574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5574, tmp6370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5574, tmp6371
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6370, tmp6371, _5580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _5594, tmp6376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _5580, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5594, tmp6377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6376, tmp6377, _5600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5600, _5583, _5602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5602, tmp6373, _5605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5605, tmp6379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6379, _5591, _5609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5609, _5600, _5611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5611, tmp6382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5611, tmp6383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6382, tmp6383, _5617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5631, tmp6388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5631, tmp6389
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5617, _5565, _5693
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6388, tmp6389, _5637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5637, _5620, _5639
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5639, tmp6385, _5642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5642, tmp6391
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6391, _5628, _5646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5646, _5637, _5648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5648, tmp6394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5648, tmp6395
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6394, tmp6395, _5654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _5657, _5660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5654, _5602, _5731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5660, tmp6397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5731, tmp6367, _5734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5734, tmp6421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6397, _5439, _5665
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5665, _5486, _5668
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _5668, tmp6400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5668, tmp6401
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6400, tmp6401, _5674
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5674, _5657, _5676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _5676, tmp6397, _5679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5679, tmp6403
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6403, _5665, _5683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5693, tmp6403, _5696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5696, tmp6409
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5683, _5674, _5685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6421, _5683, _5738
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6409, _5646, _5700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _5685, tmp6406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5738, _5654, _5740
	vpxor	%ymm14, %ymm11, %ymm11	# _5700, _5617, _5702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5685, tmp6407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6406, tmp6407, _5691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _5702, tmp6412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5702, tmp6413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5691, _5639, _5769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6412, tmp6413, _5708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5769, tmp6379, _5772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _5580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5772, tmp6433
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5708, _5693, _5710
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _5710, tmp6409, _5714
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6433, _5572, _5776
	vpaddd	%ymm15, %ymm8, %ymm8	# _5580, _5676, _5807
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5714, tmp6415
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _5776, _5691, _5778
	vpxor	%ymm8, %ymm2, %ymm2	# _5807, tmp6391, _5810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6415, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _5700, _5719
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5810, tmp6445
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6445, _5609, _5814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _5719, _5708, _5722
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5722, tmp6418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5722, tmp6419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6418, tmp6419, _5728
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5740, tmp6424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5740, tmp6425
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6424, tmp6425, _5746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5746, _5731, _5748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _5748, tmp6421, _5752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5728, _5748, _5901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5752, tmp6427
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6427, _5738, _5757
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _5757, _5746, _5760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5760, tmp6430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5760, tmp6431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6430, tmp6431, _5766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _5778, tmp6436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5778, tmp6437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6436, tmp6437, _5784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _5784, _5769, _5786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _5786, tmp6433, _5790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5766, _5786, _5938
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5790, tmp6439
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6439, _5776, _5795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5901, tmp6439, _5904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _5904, tmp6469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _5795, _5784, _5798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _5798, tmp6442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _5798, tmp6443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6442, tmp6443, _5804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _5580, _5814, _5816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5816, tmp6448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5816, tmp6449
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6448, tmp6449, _5822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _5822, _5807, _5824
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _5824, tmp6445, _5828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5804, _5824, _5975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5828, tmp6451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6451, _5814, _5833
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5938, tmp6451, _5941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _5941, tmp6481
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _5833, _5822, _5836
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6469, _5833, _5909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5836, tmp6454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5836, tmp6455
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5909, _5728, _5912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6454, tmp6455, _5842
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6481, _5719, _5946
	vpaddd	%ymm13, %ymm5, %ymm5	# _5842, _5710, _5864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5946, _5766, _5949
	vpxor	%ymm5, %ymm12, %ymm12	# _5864, tmp6427, _5867
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _5867, tmp6457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6457, _5795, _5872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5872, _5842, _5875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _5875, tmp6460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _5875, tmp6461
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6460, tmp6461, _5881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _5881, _5864, _5883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _5883, tmp6457, _5886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _5886, tmp6463
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6463, _5872, _5890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _5890, _5881, _5892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _5892, tmp6466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _5892, tmp6467
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6466, tmp6467, _5898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _5912, tmp6472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _5898, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _5912, tmp6473
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6472, tmp6473, _5918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _5918, _5901, _5920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _5920, tmp6469, _5923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _5923, tmp6475
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6475, _5909, _5927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _5927, _5918, _5929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _5929, tmp6478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _5929, tmp6479
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6478, tmp6479, _5935
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _5949, tmp6484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _5949, tmp6485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _5935, _5883, _6011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6484, tmp6485, _5955
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _5955, _5938, _5957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _5957, tmp6481, _5960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _5960, tmp6487
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6487, _5946, _5964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _5964, _5955, _5966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _5966, tmp6490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _5966, tmp6491
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6490, tmp6491, _5972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _5975, _5978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _5972, _5920, _6049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _5978, tmp6493
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6049, tmp6463, _6052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6052, tmp6517
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6493, _5757, _5983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _5983, _5804, _5986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _5986, tmp6496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _5986, tmp6497
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6496, tmp6497, _5992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _5992, _5975, _5994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _5994, tmp6493, _5997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _5997, tmp6499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6499, _5983, _6001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6011, tmp6499, _6014
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6014, tmp6505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6001, _5992, _6003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6517, _6001, _6056
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6505, _5964, _6018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _6003, tmp6502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6056, _5972, _6058
	vpxor	%ymm14, %ymm11, %ymm11	# _6018, _5935, _6020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6003, tmp6503
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6502, tmp6503, _6009
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _6020, tmp6508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6020, tmp6509
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6009, _5957, _6087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6508, tmp6509, _6026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6087, tmp6475, _6090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6090, tmp6529
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6026, _6011, _6028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6028, tmp6505, _6032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6529, _5890, _6094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6032, tmp6511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6094, _6009, _6096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6511, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _6018, _6037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _6037, _6026, _6040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6040, tmp6514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6040, tmp6515
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6514, tmp6515, _6046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6058, tmp6520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6058, tmp6521
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6520, tmp6521, _6064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6064, _6049, _6066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6066, tmp6517, _6070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6046, _6066, _6219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6070, tmp6523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6523, _6056, _6075
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6075, _6064, _6078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6078, tmp6526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6078, tmp6527
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6526, tmp6527, _6084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _6096, tmp6532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6096, tmp6533
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6532, tmp6533, _6102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6102, _6087, _6104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6104, tmp6529, _6108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6084, _6104, _6256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6108, tmp6535
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _5898
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6535, _6094, _6113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6219, tmp6535, _6222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _5898, _5994, _6125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6113, _6102, _6116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6222, tmp6565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _6125, tmp6487, _6128
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _6116, tmp6538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6128, tmp6541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6116, tmp6539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6541, _5927, _6132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6538, tmp6539, _6122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _5898, _6132, _6134
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6134, tmp6544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6134, tmp6545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6544, tmp6545, _6140
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _6140, _6125, _6142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _6142, tmp6541, _6146
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6122, _6142, _6293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6146, tmp6547
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6547, _6132, _6151
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6256, tmp6547, _6259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6259, tmp6577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _6151, _6140, _6154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6565, _6151, _6227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6154, tmp6550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6154, tmp6551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6227, _6046, _6230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6550, tmp6551, _6160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6577, _6037, _6264
	vpaddd	%ymm13, %ymm5, %ymm5	# _6160, _6028, _6182
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6264, _6084, _6267
	vpxor	%ymm5, %ymm12, %ymm12	# _6182, tmp6523, _6185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6185, tmp6553
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6553, _6113, _6190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6190, _6160, _6193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6193, tmp6556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6193, tmp6557
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6556, tmp6557, _6199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _6199, _6182, _6201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _6201, tmp6553, _6204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6204, tmp6559
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6559, _6190, _6208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6208, _6199, _6210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6210, tmp6562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6210, tmp6563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6562, tmp6563, _6216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _6230, tmp6568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _6216, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6230, tmp6569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6568, tmp6569, _6236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6236, _6219, _6238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6238, tmp6565, _6241
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6241, tmp6571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6571, _6227, _6245
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6245, _6236, _6247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6247, tmp6574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6247, tmp6575
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6574, tmp6575, _6253
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6267, tmp6580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6267, tmp6581
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6253, _6201, _6329
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6580, tmp6581, _6273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6273, _6256, _6275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6275, tmp6577, _6278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6278, tmp6583
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6583, _6264, _6282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6282, _6273, _6284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6284, tmp6586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6284, tmp6587
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6586, tmp6587, _6290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _6293, _6296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6290, _6238, _6367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6296, tmp6589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6367, tmp6559, _6370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6370, tmp6613
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6589, _6075, _6301
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6301, _6122, _6304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _6304, tmp6592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6304, tmp6593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6592, tmp6593, _6310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6310, _6293, _6312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _6312, tmp6589, _6315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6315, tmp6595
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6595, _6301, _6319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6329, tmp6595, _6332
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6332, tmp6601
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6319, _6310, _6321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6613, _6319, _6374
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6601, _6282, _6336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _6321, tmp6598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6374, _6290, _6376
	vpxor	%ymm14, %ymm11, %ymm11	# _6336, _6253, _6338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6321, tmp6599
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6598, tmp6599, _6327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _6338, tmp6604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6338, tmp6605
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6327, _6275, _6405
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6604, tmp6605, _6344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6405, tmp6571, _6408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _6216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6408, tmp6625
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6344, _6329, _6346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6346, tmp6601, _6350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6625, _6208, _6412
	vpaddd	%ymm15, %ymm8, %ymm8	# _6216, _6312, _6443
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6350, tmp6607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6412, _6327, _6414
	vpxor	%ymm8, %ymm2, %ymm2	# _6443, tmp6583, _6446
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6607, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _6336, _6355
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6446, tmp6637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6637, _6245, _6450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _6355, _6344, _6358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6358, tmp6610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6358, tmp6611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6610, tmp6611, _6364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6376, tmp6616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6376, tmp6617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6616, tmp6617, _6382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6382, _6367, _6384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6384, tmp6613, _6388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6364, _6384, _6537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6388, tmp6619
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6619, _6374, _6393
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6393, _6382, _6396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6396, tmp6622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6396, tmp6623
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6622, tmp6623, _6402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _6414, tmp6628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6414, tmp6629
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6628, tmp6629, _6420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6420, _6405, _6422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6422, tmp6625, _6426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6402, _6422, _6574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6426, tmp6631
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6631, _6412, _6431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6537, tmp6631, _6540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6540, tmp6661
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6431, _6420, _6434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _6434, tmp6634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6434, tmp6635
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6634, tmp6635, _6440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _6216, _6450, _6452
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6452, tmp6640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6452, tmp6641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6640, tmp6641, _6458
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _6458, _6443, _6460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _6460, tmp6637, _6464
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6440, _6460, _6611
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6464, tmp6643
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6643, _6450, _6469
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6574, tmp6643, _6577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6577, tmp6673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _6469, _6458, _6472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6661, _6469, _6545
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6472, tmp6646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6472, tmp6647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6545, _6364, _6548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6646, tmp6647, _6478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6673, _6355, _6582
	vpaddd	%ymm13, %ymm5, %ymm5	# _6478, _6346, _6500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6582, _6402, _6585
	vpxor	%ymm5, %ymm12, %ymm12	# _6500, tmp6619, _6503
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6503, tmp6649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6649, _6431, _6508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6508, _6478, _6511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6511, tmp6652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6511, tmp6653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6652, tmp6653, _6517
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _6517, _6500, _6519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _6519, tmp6649, _6522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6522, tmp6655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6655, _6508, _6526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6526, _6517, _6528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6528, tmp6658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6528, tmp6659
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6658, tmp6659, _6534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _6548, tmp6664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _6534, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6548, tmp6665
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6664, tmp6665, _6554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6554, _6537, _6556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6556, tmp6661, _6559
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6559, tmp6667
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6667, _6545, _6563
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6563, _6554, _6565
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6565, tmp6670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6565, tmp6671
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6670, tmp6671, _6571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6585, tmp6676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6585, tmp6677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6571, _6519, _6647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6676, tmp6677, _6591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6591, _6574, _6593
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6593, tmp6673, _6596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6596, tmp6679
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6679, _6582, _6600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6600, _6591, _6602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6602, tmp6682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6602, tmp6683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6682, tmp6683, _6608
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _6611, _6614
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6608, _6556, _6685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6614, tmp6685
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6685, tmp6655, _6688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6688, tmp6709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6685, _6393, _6619
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6619, _6440, _6622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _6622, tmp6688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6622, tmp6689
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6688, tmp6689, _6628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6628, _6611, _6630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _6630, tmp6685, _6633
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6633, tmp6691
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6691, _6619, _6637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6647, tmp6691, _6650
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6650, tmp6697
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6637, _6628, _6639
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6709, _6637, _6692
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6697, _6600, _6654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _6639, tmp6694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6692, _6608, _6694
	vpxor	%ymm14, %ymm11, %ymm11	# _6654, _6571, _6656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6639, tmp6695
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6694, tmp6695, _6645
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _6656, tmp6700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6656, tmp6701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6645, _6593, _6723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6700, tmp6701, _6662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6723, tmp6667, _6726
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _6534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6726, tmp6721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6662, _6647, _6664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6664, tmp6697, _6668
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6721, _6526, _6730
	vpaddd	%ymm15, %ymm8, %ymm8	# _6534, _6630, _6761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6668, tmp6703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6730, _6645, _6732
	vpxor	%ymm8, %ymm2, %ymm2	# _6761, tmp6679, _6764
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6703, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _6654, _6673
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6764, tmp6733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6733, _6563, _6768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _6673, _6662, _6676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6676, tmp6706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6676, tmp6707
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6706, tmp6707, _6682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6694, tmp6712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6694, tmp6713
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6712, tmp6713, _6700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6700, _6685, _6702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _6702, tmp6709, _6706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6682, _6702, _6855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6706, tmp6715
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6715, _6692, _6711
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _6711, _6700, _6714
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6714, tmp6718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6714, tmp6719
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6718, tmp6719, _6720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _6732, tmp6724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6732, tmp6725
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6724, tmp6725, _6738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6738, _6723, _6740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _6740, tmp6721, _6744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6720, _6740, _6892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6744, tmp6727
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6727, _6730, _6749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6855, tmp6727, _6858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _6858, tmp6757
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _6749, _6738, _6752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _6752, tmp6730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6752, tmp6731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6730, tmp6731, _6758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _6534, _6768, _6770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6770, tmp6736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6770, tmp6737
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6736, tmp6737, _6776
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _6776, _6761, _6778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _6778, tmp6733, _6782
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6758, _6778, _6929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6782, tmp6739
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6739, _6768, _6787
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6892, tmp6739, _6895
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _6895, tmp6769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _6787, _6776, _6790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6757, _6787, _6863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6790, tmp6742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6790, tmp6743
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6863, _6682, _6866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6742, tmp6743, _6796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6769, _6673, _6900
	vpaddd	%ymm13, %ymm5, %ymm5	# _6796, _6664, _6818
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6900, _6720, _6903
	vpxor	%ymm5, %ymm12, %ymm12	# _6818, tmp6715, _6821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _6821, tmp6745
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6745, _6749, _6826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6826, _6796, _6829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _6829, tmp6748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _6829, tmp6749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6748, tmp6749, _6835
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _6835, _6818, _6837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _6837, tmp6745, _6840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _6840, tmp6751
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6751, _6826, _6844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _6844, _6835, _6846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _6846, tmp6754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _6846, tmp6755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6754, tmp6755, _6852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _6866, tmp6760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _6852, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6866, tmp6761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6760, tmp6761, _6872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _6872, _6855, _6874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _6874, tmp6757, _6877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _6877, tmp6763
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6763, _6863, _6881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _6881, _6872, _6883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6883, tmp6766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6883, tmp6767
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6766, tmp6767, _6889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _6903, tmp6772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _6903, tmp6773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6889, _6837, _6965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6772, tmp6773, _6909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _6909, _6892, _6911
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _6911, tmp6769, _6914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _6914, tmp6775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6775, _6900, _6918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _6918, _6909, _6920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _6920, tmp6778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _6920, tmp6779
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6778, tmp6779, _6926
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm13	# %sfp, _6929, _6932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _6926, _6874, _7003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6932, tmp6781
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _7003, tmp6751, _7006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _7006, tmp6805
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6781, _6711, _6937
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6937, _6758, _6940
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _6940, tmp6784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _6940, tmp6785
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6784, tmp6785, _6946
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _6946, _6929, _6948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm13	# _6948, tmp6781, _6951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6951, tmp6787
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# tmp6787, _6937, _6955
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6965, tmp6787, _6968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm13, %ymm13	#, _6968, tmp6793
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _6955, _6946, _6957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6805, _6955, _7010
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp6793, _6918, _6972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _6957, tmp6790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _7010, _6926, _7012
	vpxor	%ymm14, %ymm11, %ymm11	# _6972, _6889, _6974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _6957, tmp6791
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp6790, tmp6791, _6963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm15	#, _6974, tmp6796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _6974, tmp6797
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _6963, _6911, _7041
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm11, %ymm11	# tmp6796, tmp6797, _6980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _7041, tmp6763, _7044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _7044, tmp6817
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _6980, _6965, _6982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _6982, tmp6793, _6986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6817, _6844, _7048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm13, %ymm13	#, _6986, tmp6799
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _7048, _6963, _7050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 1128(%rsp)	# tmp6799, %sfp
	vpaddd	1128(%rsp), %ymm14, %ymm14	# %sfp, _6972, _6991
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _6991, _6980, _6994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _6994, tmp6802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _6994, tmp6803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6802, tmp6803, _7000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _7012, tmp6808
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _7012, tmp6809
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6808, tmp6809, _7018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _7018, _7003, _7020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _7020, tmp6805, _7024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _7000, _7020, _7173
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _7024, tmp6811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# tmp6811, _7010, _7029
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _7029, _7018, _7032
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _7032, tmp6814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7032, tmp6815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6814, tmp6815, _7038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _7050, tmp6820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7050, tmp6821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6820, tmp6821, _7056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _7056, _7041, _7058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _7058, tmp6817, _7062
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _7038, _7058, _7210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _7062, tmp6823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm15	# %sfp, _6852
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6823, _7048, _7067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _7173, tmp6823, _7176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _6852, _6948, _7079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _7067, _7056, _7070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _7176, tmp6853
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _7079, tmp6775, _7082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm13	#, _7070, tmp6826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _7082, tmp6829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7070, tmp6827
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6829, _6881, _7086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6826, tmp6827, _7076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm13	# _6852, _7086, _7088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _7088, tmp6832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _7088, tmp6833
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6832, tmp6833, _7094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm8, %ymm8	# _7094, _7079, _7096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _7096, tmp6829, _7100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _7076, _7096, _7247
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _7100, tmp6835
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6835, _7086, _7105
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _7210, tmp6835, _7213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _7213, tmp6865
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _7105, _7094, _7108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6853, _7105, _7181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _7108, tmp6838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _7108, tmp6839
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _7181, _7000, _7184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6838, tmp6839, _7114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6865, _6991, _7218
	vpaddd	%ymm13, %ymm5, %ymm5	# _7114, _6982, _7136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _7218, _7038, _7221
	vpxor	%ymm5, %ymm12, %ymm12	# _7136, tmp6811, _7139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _7139, tmp6841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6841, _7067, _7144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _7144, _7114, _7147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm15	#, _7147, tmp6844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _7147, tmp6845
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm13	# tmp6844, tmp6845, _7153
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm5, %ymm5	# _7153, _7136, _7155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _7155, tmp6841, _7158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _7158, tmp6847
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp6847, _7144, _7162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _7162, _7153, _7164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm15	#, _7164, tmp6850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _7164, tmp6851
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm13, %ymm15	# tmp6850, tmp6851, _7170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm13	#, _7184, tmp6856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 936(%rsp)	# _7170, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _7184, tmp6857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1128(%rsp), %ymm8, %ymm15	# %sfp, _7247, _7250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6856, tmp6857, _7190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm15, %ymm15	#, _7250, tmp6877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm9, %ymm9	# _7190, _7173, _7192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm3, %ymm3	# _7192, tmp6853, _7195
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm10, %ymm10	# tmp6877, _7029, _7255
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _7195, tmp6859
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _7255, _7076, _7258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# tmp6859, _7181, _7199
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm11, %ymm11	# _7199, _7190, _7201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm11, %ymm13	#, _7201, tmp6862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm11, %ymm11	#, _7201, tmp6863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm11, %ymm11	# tmp6862, tmp6863, _7207
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _7221, tmp6868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _7221, tmp6869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# _7207, _7155, _7283
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6868, tmp6869, _7227
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _7227, _7210, _7229
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _7229, tmp6865, _7232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _7232, tmp6871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp6871, _7218, _7236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _7236, _7227, _7238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _7238, tmp6874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7238, tmp6875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6874, tmp6875, _7244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm13	#, _7258, tmp6880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7258, tmp6881
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _7244, _7192, _7321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm1, %ymm1	# tmp6880, tmp6881, _7264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _7321, tmp6847, _7324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm12, %ymm12	#, _7324, tmp6901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _7264, _7247, _7266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm15, %ymm15	# _7266, tmp6877, _7269
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm15, %ymm15	#, _7269, tmp6883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm10, %ymm13	# tmp6883, _7255, _7273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm15, %ymm15	# _7283, tmp6883, _7286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm15, %ymm15	#, _7286, tmp6889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm1, %ymm1	# _7273, _7264, _7275
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm14, %ymm14	# tmp6889, _7236, _7290
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm10	#, _7275, tmp6886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm11, %ymm11	# _7290, _7207, _7292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7275, tmp6887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm1	# tmp6886, tmp6887, _7281
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm11, %ymm10	#, _7292, tmp6892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm11, %ymm11	#, _7292, tmp6893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _7281, _7229, _7359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm11, %ymm10	# tmp6892, tmp6893, _7298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _7359, tmp6859, _7362
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm3, %ymm3	#, _7362, tmp6913
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm5, %ymm5	# _7298, _7283, _7300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm15, %ymm15	# _7300, tmp6889, _7304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6913, _7162, _7366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm15, %ymm11	#, _7304, tmp6895
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _7366, _7281, _7368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm11, 1064(%rsp)	# tmp6895, %sfp
	vpaddd	1064(%rsp), %ymm14, %ymm14	# %sfp, _7290, _7309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm14, 1128(%rsp)	# _7309, %sfp
	vpxor	1128(%rsp), %ymm10, %ymm10	# %sfp, _7298, _7312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm10, %ymm14	#, _7312, tmp6898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm10, %ymm11	#, _7312, tmp6899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm13, %ymm10	# tmp6901, _7273, _7328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vmovdqa	%ymm14, 904(%rsp)	# tmp6898, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _7328, _7244, _7330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm13	#, _7330, tmp6904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _7330, tmp6905
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp6904, tmp6905, _7336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm9, %ymm9	# _7336, _7321, _7338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm9, %ymm12, %ymm12	# _7338, tmp6901, _7342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm12, %ymm12	#, _7342, tmp6907
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm12, 1032(%rsp)	# tmp6907, %sfp
	vpaddd	1032(%rsp), %ymm10, %ymm13	# %sfp, _7328, _7347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1096(%rsp)	# _7347, %sfp
	vpxor	1096(%rsp), %ymm0, %ymm0	# %sfp, _7336, _7350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm10	#, _7350, tmp6910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _7350, tmp6911
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vmovdqa	%ymm10, 872(%rsp)	# tmp6910, %sfp
	vpsrld	$20, %ymm1, %ymm10	#, _7368, tmp6916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _7368, tmp6917
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm1	# tmp6916, tmp6917, _7374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	936(%rsp), %ymm10	# %sfp, _7170
	vpaddd	%ymm1, %ymm6, %ymm6	# _7374, _7359, _7376
	vpaddd	%ymm10, %ymm8, %ymm8	# _7170, _7266, _7397
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _7376, tmp6913, _7380
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm3, %ymm3	#, _7380, tmp6919
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _7397, tmp6871, _7400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC6(%rip), %ymm2, %ymm2	#, _7400, tmp6925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp6919, _7366, _7385
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6925, _7199, _7404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _7385, _7374, _7388
	vpxor	%ymm10, %ymm7, %ymm10	# _7170, _7404, _7406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm14	#, _7388, tmp6922
	vpsrld	$20, %ymm10, %ymm12	#, _7406, tmp6928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm10, %ymm10	#, _7406, tmp6929
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm10, %ymm10	# tmp6928, tmp6929, _7412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _7388, tmp6923
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm8, %ymm8	# _7412, _7397, _7414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm1, %ymm1	# tmp6922, tmp6923, _7394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm2	# _7414, tmp6925, _7418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	.LC7(%rip), %ymm2, %ymm2	#, _7418, tmp6931
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	456(%rsp), %ymm9, %ymm9	# %sfp, _7338, _899
	vpaddd	392(%rsp), %ymm8, %ymm8	# %sfp, _7414, _895
	vpaddd	744(%rsp), %ymm1, %ymm1	# %sfp, _7394, _887
	vpaddd	%ymm2, %ymm7, %ymm7	# tmp6931, _7404, _7423
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	904(%rsp), %ymm11, %ymm11	# %sfp, tmp6899, _7318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	488(%rsp), %ymm5, %ymm5	# %sfp, _7300, _901
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm10, %ymm10	# _7423, _7412, _7426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	808(%rsp), %ymm11, %ymm11	# %sfp, _7318, _891
	vpaddd	424(%rsp), %ymm6, %ymm6	# %sfp, _7376, _897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm10, %ymm15	#, _7426, tmp6934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	872(%rsp), %ymm0, %ymm0	# %sfp, tmp6911, _7356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm10, %ymm10	#, _7426, tmp6935
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm9, %ymm5, %ymm13	# _899, _901, tmp6944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	776(%rsp), %ymm0, %ymm0	# %sfp, _7356, _889
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm10, %ymm10	# tmp6934, tmp6935, _7432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm8, %ymm6, %ymm12	# _895, _897, tmp6953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1000(%rsp), %ymm10, %ymm10	# %sfp, _7432, _893
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm1, %ymm0, %ymm14	# _887, _889, tmp6963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm9, %ymm5, %ymm5	# _899, _901, tmp6964
	vpunpckhdq	%ymm8, %ymm6, %ymm6	# _895, _897, tmp6965
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm11, %ymm10, %ymm15	# _891, _893, tmp6958
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm1, %ymm0, %ymm0	# _887, _889, tmp6967
	vpunpckhdq	%ymm11, %ymm10, %ymm10	# _891, _893, tmp6966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm12, %ymm13, %ymm1	# tmp6953, tmp6944, tmp6968
	vpunpcklqdq	%ymm14, %ymm15, %ymm9	# tmp6963, tmp6958, tmp6969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm12, %ymm13, %ymm12	# tmp6953, tmp6944, tmp6970
	vpunpckhqdq	%ymm14, %ymm15, %ymm14	# tmp6963, tmp6958, tmp6971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm6, %ymm5, %ymm11	# tmp6965, tmp6964, tmp6972
	vpunpcklqdq	%ymm0, %ymm10, %ymm13	# tmp6967, tmp6966, tmp6973
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm6, %ymm5, %ymm6	# tmp6965, tmp6964, tmp6974
	vpunpckhqdq	%ymm0, %ymm10, %ymm0	# tmp6967, tmp6966, tmp6975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm9, %ymm1, %ymm5	#, tmp6969, tmp6968, tmp6977
	vperm2i128	$32, %ymm9, %ymm1, %ymm8	#, tmp6969, tmp6968, tmp6976
	vperm2i128	$49, %ymm14, %ymm12, %ymm1	#, tmp6971, tmp6970, tmp6979
	vperm2i128	$49, %ymm13, %ymm11, %ymm15	#, tmp6973, tmp6972, tmp6981
	vmovdqa	%ymm5, 936(%rsp)	# tmp6977, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	712(%rsp), %ymm7, %ymm7	# %sfp, _7423, _883
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm14, %ymm12, %ymm9	#, tmp6971, tmp6970, tmp6978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	616(%rsp), %ymm3, %ymm3	# %sfp, tmp6919, _874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	%ymm1, 904(%rsp)	# tmp6979, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	968(%rsp), %ymm4, %ymm4	# %sfp, _7385, _885
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm13, %ymm11, %ymm10	#, tmp6973, tmp6972, tmp6980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	584(%rsp), %ymm2, %ymm2	# %sfp, tmp6931, _871
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	%ymm15, 872(%rsp)	# tmp6981, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1096(%rsp), %ymm13	# %sfp, _7347
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm0, %ymm6, %ymm11	#, tmp6975, tmp6974, tmp6982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	648(%rsp), %ymm13, %ymm14	# %sfp, _7347, _879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm0, %ymm6, %ymm0	#, tmp6975, tmp6974, tmp6983
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1064(%rsp), %ymm13	# %sfp, tmp8216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm4, %ymm12	# _883, _885, tmp6986
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	552(%rsp), %ymm13, %ymm13	# %sfp, tmp8216, _868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	%ymm0, 840(%rsp)	# tmp6983, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1128(%rsp), %ymm6	# %sfp, _7309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm7, %ymm4, %ymm4	# _883, _885, tmp6996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	680(%rsp), %ymm6, %ymm1	# %sfp, _7309, _881
	vmovdqa	1032(%rsp), %ymm6	# %sfp, tmp8215
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm13, %ymm2, %ymm15	# _868, _871, tmp6995
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm6, %ymm6	# %sfp, tmp8215, _877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm13, %ymm2, %ymm2	# _868, _871, tmp6999
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm14, %ymm1, %ymm5	# _879, _881, tmp6989
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm14, %ymm1, %ymm1	# _879, _881, tmp6997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-512(%rax), %ymm8, %ymm8	# MEM[(const __m256i * {ref-all})curr_txt_171], tmp6976, _783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm3, %ymm6, %ymm0	# _874, _877, tmp6992
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm3, %ymm6, %ymm6	# _874, _877, tmp6998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm5, %ymm12, %ymm3	# tmp6989, tmp6986, tmp7000
	vpunpcklqdq	%ymm15, %ymm0, %ymm7	# tmp6995, tmp6992, tmp7001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm5, %ymm12, %ymm5	# tmp6989, tmp6986, tmp7002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-448(%rax), %ymm9, %ymm9	# MEM[(const __m256i * {ref-all})curr_txt_171 + 64B], tmp6978, _773
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm8, -512(%r8)	# _783, MEM[(__m256i * {ref-all})curr_out_160]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm1, %ymm4, %ymm12	# tmp6997, tmp6996, tmp7004
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm1, %ymm4, %ymm1	# tmp6997, tmp6996, tmp7006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm7, %ymm3, %ymm4	#, tmp7001, tmp7000, tmp7008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-480(%rax), %ymm4, %ymm4	# MEM[(const __m256i * {ref-all})curr_txt_171 + 32B], tmp7008, _778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm15, %ymm0, %ymm0	# tmp6995, tmp6992, tmp7003
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm2, %ymm6, %ymm13	# tmp6999, tmp6998, tmp7005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm9, -448(%r8)	# _773, MEM[(__m256i * {ref-all})curr_out_160 + 64B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm2, %ymm6, %ymm2	# tmp6999, tmp6998, tmp7007
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm0, %ymm5, %ymm6	#, tmp7003, tmp7002, tmp7010
	vperm2i128	$49, %ymm0, %ymm5, %ymm0	#, tmp7003, tmp7002, tmp7011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm4, -480(%r8)	# _778, MEM[(__m256i * {ref-all})curr_out_160 + 32B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-416(%rax), %ymm6, %ymm6	# MEM[(const __m256i * {ref-all})curr_txt_171 + 96B], tmp7010, _768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm13, %ymm12, %ymm5	#, tmp7005, tmp7004, tmp7012
	vperm2i128	$49, %ymm7, %ymm3, %ymm3	#, tmp7001, tmp7000, tmp7009
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-160(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_171 + 352B], tmp7011, _728
	vpxor	-352(%rax), %ymm5, %ymm5	# MEM[(const __m256i * {ref-all})curr_txt_171 + 160B], tmp7012, _758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm2, %ymm1, %ymm7	#, tmp7007, tmp7006, tmp7014
	vperm2i128	$49, %ymm2, %ymm1, %ymm2	#, tmp7007, tmp7006, tmp7015
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-288(%rax), %ymm7, %ymm7	# MEM[(const __m256i * {ref-all})curr_txt_171 + 224B], tmp7014, _748
	vmovdqa	872(%rsp), %ymm15	# %sfp, tmp6981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm13, %ymm12, %ymm12	#, tmp7005, tmp7004, tmp7013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -160(%r8)	# _728, MEM[(__m256i * {ref-all})curr_out_160 + 352B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-128(%rax), %ymm15, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_171 + 384B], tmp6981, _723
	vpxor	-384(%rax), %ymm10, %ymm10	# MEM[(const __m256i * {ref-all})curr_txt_171 + 128B], tmp6980, _763
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm5, -352(%r8)	# _758, MEM[(__m256i * {ref-all})curr_out_160 + 160B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-320(%rax), %ymm11, %ymm11	# MEM[(const __m256i * {ref-all})curr_txt_171 + 192B], tmp6982, _753
	vmovdqa	936(%rsp), %ymm5	# %sfp, tmp6977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -128(%r8)	# _723, MEM[(__m256i * {ref-all})curr_out_160 + 384B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-256(%rax), %ymm5, %ymm1	# MEM[(const __m256i * {ref-all})curr_txt_171 + 256B], tmp6977, _743
	vmovdqa	840(%rsp), %ymm0	# %sfp, tmp6983
	vpxor	-64(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_171 + 448B], tmp6983, _713
	vpxor	-224(%rax), %ymm3, %ymm3	# MEM[(const __m256i * {ref-all})curr_txt_171 + 288B], tmp7009, _738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm7, -288(%r8)	# _748, MEM[(__m256i * {ref-all})curr_out_160 + 224B]
	vmovdqa	%ymm1, -256(%r8)	# _743, MEM[(__m256i * {ref-all})curr_out_160 + 256B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-96(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_171 + 416B], tmp7013, _718
	vpxor	-32(%rax), %ymm2, %ymm2	# MEM[(const __m256i * {ref-all})curr_txt_171 + 480B], tmp7015, _708
	vmovdqa	904(%rsp), %ymm1	# %sfp, tmp6979
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, -64(%r8)	# _713, MEM[(__m256i * {ref-all})curr_out_160 + 448B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	-192(%rax), %ymm1, %ymm1	# MEM[(const __m256i * {ref-all})curr_txt_171 + 320B], tmp6979, _733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1160(%rsp), %ymm7	# %sfp, tmp8223
	vpaddd	-24(%rsp), %ymm7, %ymm0	# %sfp, tmp8223, _704
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm6, -416(%r8)	# _768, MEM[(__m256i * {ref-all})curr_out_160 + 96B]
	vmovdqa	%ymm10, -384(%r8)	# _763, MEM[(__m256i * {ref-all})curr_out_160 + 128B]
	vmovdqa	%ymm11, -320(%r8)	# _753, MEM[(__m256i * {ref-all})curr_out_160 + 192B]
	vmovdqa	%ymm3, -224(%r8)	# _738, MEM[(__m256i * {ref-all})curr_out_160 + 288B]
	vmovdqa	%ymm1, -192(%r8)	# _733, MEM[(__m256i * {ref-all})curr_out_160 + 320B]
	vmovdqa	%ymm12, -96(%r8)	# _718, MEM[(__m256i * {ref-all})curr_out_160 + 416B]
	vmovdqa	%ymm2, -32(%r8)	# _708, MEM[(__m256i * {ref-all})curr_out_160 + 480B]
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm0, 1160(%rsp)	# _704, %sfp
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	cmpq	%rcx, %rdx	# full_size, i
	jb	.L3	#,
	vmovdqa	-56(%rsp), %ymm7	# %sfp, _222
	vmovdqa	-88(%rsp), %ymm8	# %sfp, _224
	vmovdqa	%ymm0, 1128(%rsp)	# _704, %sfp
	vmovdqa	-120(%rsp), %ymm15	# %sfp, _226
.L2:
# src/chacha/Aligned_8.c:368:     if (full_size < padded_size) {
	cmpq	%rdi, %rcx	# padded_size, full_size
	jnb	.L23	#,
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa	.LC6(%rip), %ymm9	#, tmp7037
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	movl	$857760878, %edx	#, tmp7998
# src/chacha/Aligned_8.c:660:         switch ((padded_size - full_size) >> 5) {
	subq	%rcx, %rdi	# full_size, _24
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	1160(%rsp), %ymm4	# %sfp, x12_base
	vmovdqa	520(%rsp), %ymm5	# %sfp, _220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vmovdqa	.LC7(%rip), %ymm11	#, tmp7043
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	552(%rsp), %ymm15, %ymm10	# %sfp, _226, _1087
	vpxor	%ymm5, %ymm4, %ymm0	# _220, x12_base, _1189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _1189, tmp7036
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _1087, tmp7072
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	968(%rsp), %ymm0, %ymm2	# %sfp, tmp7036, _1184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1000(%rsp), %ymm2, %ymm1	# %sfp, _1184, _1181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	648(%rsp), %ymm10, %ymm13	# %sfp, tmp7072, _1082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm3	#, _1181, tmp7039
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1181, tmp7040
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp7039, tmp7040, _1175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm1, %ymm5	# _220, _1175, _1172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _1172, tmp7036, _1170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _1170, tmp7042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm2, %ymm3	# tmp7042, _1184, _1165
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm3, 1032(%rsp)	# _1165, %sfp
	vpxor	1032(%rsp), %ymm1, %ymm1	# %sfp, _1175, _1163
	vpxor	616(%rsp), %ymm7, %ymm3	# %sfp, _222, _1155
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _1163, tmp7045
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1163, tmp7046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _1155, tmp7048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm1, %ymm2	# tmp7045, tmp7046, _1158
	vmovdqa	%ymm2, 904(%rsp)	# _1158, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	712(%rsp), %ymm3, %ymm2	# %sfp, tmp7048, _1150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	808(%rsp), %ymm2, %ymm1	# %sfp, _1150, _1147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm4	#, _1147, tmp7051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1147, tmp7052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm1, %ymm1	# tmp7051, tmp7052, _1141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm12	# _1141, _222, _1138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm3, %ymm3	# _1138, tmp7048, _1136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm4	# tmp7043, _1136, tmp7054
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	584(%rsp), %ymm8, %ymm3	# %sfp, _224, _1121
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm2, %ymm7	# tmp7054, _1150, _1131
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm7, 1064(%rsp)	# _1131, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _1121, tmp7060
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1064(%rsp), %ymm1, %ymm1	# %sfp, _1141, _1129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	680(%rsp), %ymm3, %ymm14	# %sfp, tmp7060, _1116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm2	#, _1129, tmp7057
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1129, tmp7058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm1, %ymm1	# tmp7057, tmp7058, _1124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	776(%rsp), %ymm14, %ymm2	# %sfp, _1116, _1113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# _1124, _1172, _1053
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm6	#, _1113, tmp7063
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1113, tmp7064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm2, %ymm2	# tmp7063, tmp7064, _1107
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm7	# _1107, _224, _1104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm3, %ymm3	# _1104, tmp7060, _1102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm6	# tmp7043, _1102, tmp7066
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7066, _1116, _1097
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _1097, _1107, _1095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm3	#, _1095, tmp7069
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _1095, tmp7070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm2, %ymm2	# tmp7069, tmp7070, _1090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	744(%rsp), %ymm13, %ymm3	# %sfp, _1082, _1079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm12, %ymm12	# _1090, _1138, _1015
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm8	#, _1079, tmp7075
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1079, tmp7076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm0, %ymm0	# _1015, tmp7042, _1013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm3, %ymm3	# tmp7075, tmp7076, _1073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _1013, tmp7096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm8	# _1073, _226, _1070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm10, %ymm10	# _1070, tmp7072, _1068
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm10, %ymm10	# tmp7043, _1068, tmp7078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm13, %ymm13	# tmp7078, _1082, _1063
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm10, %ymm10	# _1053, tmp7078, _1051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _1051, tmp7084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _1063, _1073, _1061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7096, _1063, _1008
	vpaddd	%ymm10, %ymm14, %ymm14	# tmp7084, _1097, _1046
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm15	#, _1061, tmp7081
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm2, %ymm2	# _1008, _1090, _1006
	vpxor	%ymm14, %ymm1, %ymm1	# _1046, _1124, _1044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1061, tmp7082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm3, %ymm3	# tmp7081, tmp7082, _1056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm15	#, _1044, tmp7087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1044, tmp7088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm7	# _1056, _1104, _977
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp7087, tmp7088, _1039
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm4, %ymm4	# _977, tmp7054, _975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm5, %ymm5	# _1039, _1053, _1035
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm4, %ymm4	# tmp7037, _975, tmp7108
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm10, %ymm10	# _1035, tmp7084, _1033
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm10, %ymm10	# tmp7043, _1033, tmp7090
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm10, 936(%rsp)	# tmp7090, %sfp
	vpaddd	936(%rsp), %ymm14, %ymm15	# %sfp, _1046, _1026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm15, 1096(%rsp)	# _1026, %sfp
	vpxor	1096(%rsp), %ymm1, %ymm1	# %sfp, _1039, _1024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm15	# %sfp, _1158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm10	#, _1024, tmp7093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1024, tmp7094
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _1158, _1070, _939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm1	# tmp7093, tmp7094, _1018
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm10	#, _1006, tmp7099
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1006, tmp7100
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm2, %ymm2	# tmp7099, tmp7100, _1001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm12, %ymm12	# _1001, _1015, _997
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm0, %ymm0	# _997, tmp7096, _995
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm12, %ymm12	# _1018, _997, _1767
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _995, tmp7102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7102, _1008, _988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1160(%rsp)	# _988, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm4, %ymm13	# %sfp, tmp7108, _970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1160(%rsp), %ymm2, %ymm2	# %sfp, _1001, _986
	vpxor	%ymm13, %ymm3, %ymm3	# _970, _1056, _968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm10	#, _986, tmp7105
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _986, tmp7106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm2, %ymm2	# tmp7105, tmp7106, _980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm10	#, _968, tmp7111
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _968, tmp7112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm3, %ymm3	# tmp7111, tmp7112, _963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm7, %ymm10	# _963, _977, _959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm4, %ymm4	# _959, tmp7108, _957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm10, %ymm10	# _980, _959, _1804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm4, %ymm7	# tmp7043, _957, tmp7114
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm13, %ymm13	# tmp7114, _970, _950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _950, _963, _948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm14	#, _948, tmp7117
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _948, tmp7118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm3, %ymm4	# tmp7117, tmp7118, _942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm6, %ymm3	# _939, tmp7066, _937
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _937, tmp7120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm3, %ymm14	# %sfp, tmp7120, _932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm14, %ymm6	# _1158, _932, _930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm6, %ymm15	#, _930, tmp7123
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm6, %ymm6	#, _930, tmp7124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm6, %ymm15	# tmp7123, tmp7124, _925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm8, %ymm8	# _925, _939, _921
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm3, %ymm3	# _921, tmp7120, _919
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm6	# tmp7043, _919, tmp7126
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7126, _932, _912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm6	# _1804, tmp7126, _1807
	vpxor	%ymm14, %ymm15, %ymm3	# _912, _925, _910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _1807, tmp7156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm15	#, _910, tmp7129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _910, tmp7130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm3, %ymm3	# tmp7129, tmp7130, _904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _904, _1035, _1730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _1730, tmp7102, _1733
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _1733, tmp7132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7132, _950, _1738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _1738, _904, _1741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm15	#, _1741, tmp7135
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1741, tmp7136
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm3, %ymm3	# tmp7135, tmp7136, _1747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _1747, _1730, _1749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _1749, tmp7132, _1752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _1752, tmp7138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7138, _1738, _1756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1064(%rsp)	# _1756, %sfp
	vpxor	1064(%rsp), %ymm3, %ymm3	# %sfp, _1747, _1758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm13	#, _1758, tmp7141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1758, tmp7142
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm3, %ymm3	# tmp7141, tmp7142, _1764
	vmovdqa	%ymm3, 904(%rsp)	# _1764, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm7, %ymm3	# _1767, tmp7114, _1770
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _1770, tmp7144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# tmp7144, _912, _1775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm1	# _1775, _1018, _1778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _1778, tmp7147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1778, tmp7148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm1, %ymm1	# tmp7147, tmp7148, _1784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm12, %ymm13	# _1784, _1767, _1786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _1786, tmp7144, _1789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm7	# tmp7043, _1789, tmp7150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm14	# tmp7150, _1775, _1793
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm14, 1032(%rsp)	# _1793, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm6, %ymm14	# %sfp, tmp7156, _1812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1032(%rsp), %ymm1, %ymm1	# %sfp, _1784, _1795
	vpxor	%ymm14, %ymm2, %ymm2	# _1812, _980, _1815
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm12	#, _1795, tmp7153
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1795, tmp7154
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm1, %ymm3	# tmp7153, tmp7154, _1801
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm12	#, _1815, tmp7159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1815, tmp7160
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _1801, _1749, _1877
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm2, %ymm1	# tmp7159, tmp7160, _1821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm12	# _1821, _1804, _1823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm6, %ymm6	# _1823, tmp7156, _1826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _1826, tmp7162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7162, _1812, _1830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm1	# _1830, _1821, _1832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm10	#, _1832, tmp7165
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1832, tmp7166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm2	# tmp7165, tmp7166, _1838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm10	# _942, _921, _1841
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm10, %ymm8	# %sfp, _1841, _1844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _1838, _1786, _1915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm8, %ymm8	# tmp7037, _1844, tmp7168
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm0, %ymm0	# _1915, tmp7138, _1918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm8, %ymm15	# %sfp, tmp7168, _1849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _1918, tmp7192
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm4, %ymm4	# _1849, _942, _1852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm1	#, _1852, tmp7171
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _1852, tmp7172
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm4, %ymm1	# tmp7171, tmp7172, _1858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _1858, _1841, _1860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm8, %ymm8	# _1860, tmp7168, _1863
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm8, %ymm8	# tmp7043, _1863, tmp7174
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm15, %ymm4	# tmp7174, _1849, _1867
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm8, %ymm8	# _1877, tmp7174, _1880
	vpxor	%ymm4, %ymm1, %ymm1	# _1867, _1858, _1869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm4	# tmp7192, _1867, _1922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _1869, tmp7177
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _1869, tmp7178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm2, %ymm2	# _1922, _1838, _1924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp7177, tmp7178, _1875
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm8, %ymm15	# tmp7037, _1880, tmp7180
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm14, %ymm14	# tmp7180, _1830, _1884
	vpaddd	%ymm1, %ymm12, %ymm12	# _1875, _1823, _1953
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm3, %ymm3	# _1884, _1801, _1886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm8	#, _1886, tmp7183
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _1886, tmp7184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm3, %ymm3	# tmp7183, tmp7184, _1892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm8	# _1892, _1877, _1894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm15, %ymm15	# _1894, tmp7180, _1898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm15, %ymm15	# tmp7043, _1898, tmp7186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm15, 936(%rsp)	# tmp7186, %sfp
	vpaddd	936(%rsp), %ymm14, %ymm15	# %sfp, _1884, _1903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm15, 1160(%rsp)	# _1903, %sfp
	vpxor	1160(%rsp), %ymm3, %ymm3	# %sfp, _1892, _1906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm14	#, _1906, tmp7189
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1906, tmp7190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm3, %ymm5	# tmp7189, tmp7190, _1912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm14	#, _1924, tmp7195
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _1924, tmp7196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm2, %ymm3	# tmp7195, tmp7196, _1930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm13, %ymm13	# _1930, _1915, _1932
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm0, %ymm0	# _1932, tmp7192, _1936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# _1912, _1932, _2085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm2	# tmp7043, _1936, tmp7198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm4, %ymm0	# tmp7198, _1922, _1941
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm0, 1096(%rsp)	# _1941, %sfp
	vpxor	1096(%rsp), %ymm3, %ymm3	# %sfp, _1930, _1944
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm0	#, _1944, tmp7201
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _1944, tmp7202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm3, %ymm4	# tmp7201, tmp7202, _1950
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm7, %ymm3	# _1953, tmp7150, _1956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _1956, tmp7204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm3, %ymm15	# %sfp, tmp7204, _1960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm1, %ymm1	# _1960, _1875, _1962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _1962, tmp7207
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _1962, tmp7208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm1, %ymm0	# tmp7207, tmp7208, _1968
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm12, %ymm12	# _1968, _1953, _1970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm3, %ymm3	# _1970, tmp7204, _1974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# _1950, _1970, _2122
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm7	# tmp7043, _1974, tmp7210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm15, %ymm15	# tmp7210, _1960, _1979
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _1979, _1968, _1982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _1982, tmp7213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _1982, tmp7214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm3	# tmp7213, tmp7214, _1988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm1	# %sfp, _1764
	vpaddd	%ymm1, %ymm10, %ymm10	# _1764, _1860, _1991
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm0	# _1991, tmp7162, _1994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _1994, tmp7216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm0, %ymm14	# %sfp, tmp7216, _1998
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm14, %ymm1	# _1764, _1998, _2000
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm6	#, _2000, tmp7219
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _2000, tmp7220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm1, %ymm1	# tmp7219, tmp7220, _2006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _2006, _1991, _2008
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _2008, tmp7216, _2012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm6	# tmp7043, _2012, tmp7222
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7222, _1998, _2017
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm0	# _2017, _2006, _2020
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _2020, tmp7225
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2020, tmp7226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm0	# tmp7225, tmp7226, _2026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm8, %ymm8	# _2026, _1894, _2048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm1	# _2048, tmp7198, _2051
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _2051, tmp7228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# tmp7228, _1979, _2056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _2056, _2026, _2059
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm2	#, _2059, tmp7231
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _2059, tmp7232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm0, %ymm2	# tmp7231, tmp7232, _2065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _2065, _2048, _2067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm1, %ymm0	# _2067, tmp7228, _2070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _2070, tmp7234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm15, %ymm1	# tmp7234, _2056, _2074
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm1, 1064(%rsp)	# _2074, %sfp
	vpxor	1064(%rsp), %ymm2, %ymm2	# %sfp, _2065, _2076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm1	#, _2076, tmp7237
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _2076, tmp7238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm2	# tmp7237, tmp7238, _2082
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm7, %ymm1	# _2085, tmp7210, _2088
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm2, 904(%rsp)	# _2082, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _2088, tmp7240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm14	# tmp7240, _2017, _2093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm5, %ymm5	# _2093, _1912, _2096
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm2	#, _2096, tmp7243
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _2096, tmp7244
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm5, %ymm5	# tmp7243, tmp7244, _2102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# _2102, _2085, _2104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm1, %ymm1	# _2104, tmp7240, _2107
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm2	# tmp7043, _2107, tmp7246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp7246, _2093, _2111
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm14, 1032(%rsp)	# _2111, %sfp
	vpxor	1032(%rsp), %ymm5, %ymm5	# %sfp, _2102, _2113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm1	#, _2113, tmp7249
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _2113, tmp7250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm5, %ymm14	# tmp7249, tmp7250, _2119
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm6, %ymm5	# _2122, tmp7222, _2125
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _2125, tmp7252
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm5, %ymm7	# %sfp, tmp7252, _2130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm4, %ymm4	# _2130, _1950, _2133
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm6	#, _2133, tmp7255
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _2133, tmp7256
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm4, %ymm1	# tmp7255, tmp7256, _2139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm12, %ymm6	# _2139, _2122, _2141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm5, %ymm5	# _2141, tmp7252, _2144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm5	# tmp7043, _2144, tmp7258
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm7, %ymm4	# tmp7258, _2130, _2148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _2148, _2139, _2150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm7	#, _2150, tmp7261
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2150, tmp7262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm1, %ymm15	# tmp7261, tmp7262, _2156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm10, %ymm7	# _1988, _2008, _2159
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm7, %ymm10	# %sfp, _2159, _2162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _2162, tmp7264
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm10, %ymm12	# %sfp, tmp7264, _2167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm3, %ymm3	# _2167, _1988, _2170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm1	#, _2170, tmp7267
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2170, tmp7268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm3, %ymm1	# tmp7267, tmp7268, _2176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# _2176, _2159, _2178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm10, %ymm10	# _2178, tmp7264, _2181
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm10, %ymm10	# tmp7043, _2181, tmp7270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm12, %ymm3	# tmp7270, _2167, _2185
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm1, %ymm1	# _2185, _2176, _2187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm12	#, _2187, tmp7273
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2187, tmp7274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm1, %ymm12	# tmp7273, tmp7274, _2193
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm8, %ymm1	# _2119, _2067, _2195
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm10, %ymm10	# _2195, tmp7270, _2198
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm6, %ymm6	# _2193, _2141, _2271
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _2198, tmp7276
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm2, %ymm2	# _2271, tmp7246, _2274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm4, %ymm4	# tmp7276, _2148, _2202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm14, %ymm14	# _2202, _2119, _2204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm8	#, _2204, tmp7279
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _2204, tmp7280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm14, %ymm8	# tmp7279, tmp7280, _2210
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm1, %ymm1	# _2210, _2195, _2212
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm10, %ymm10	# _2212, tmp7276, _2216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm10, %ymm10	# tmp7043, _2216, tmp7282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm10, 936(%rsp)	# tmp7282, %sfp
	vpaddd	936(%rsp), %ymm4, %ymm4	# %sfp, _2202, _2221
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm4, 1160(%rsp)	# _2221, %sfp
	vpxor	1160(%rsp), %ymm8, %ymm8	# %sfp, _2210, _2224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm10	#, _2224, tmp7285
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _2224, tmp7286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm8, %ymm4	# tmp7285, tmp7286, _2230
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm13, %ymm10	# _2156, _2104, _2233
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _2233, tmp7234, _2236
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2236, tmp7288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm3, %ymm3	# tmp7288, _2185, _2240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm15, %ymm15	# _2240, _2156, _2242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm15, %ymm13	#, _2242, tmp7291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm15, %ymm15	#, _2242, tmp7292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm15, %ymm8	# tmp7291, tmp7292, _2248
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm10, %ymm10	# _2248, _2233, _2250
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _2250, tmp7288, _2254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm10, %ymm10	# _2230, _2250, _2403
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _2254, tmp7294
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm3, %ymm3	# tmp7294, _2240, _2259
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm3, 1096(%rsp)	# _2259, %sfp
	vpxor	1096(%rsp), %ymm8, %ymm8	# %sfp, _2248, _2262
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm13	#, _2262, tmp7297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _2262, tmp7298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm8, %ymm3	# tmp7297, tmp7298, _2268
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm2, %ymm13	# tmp7037, _2274, tmp7300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm13, %ymm14	# %sfp, tmp7300, _2278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm12, %ymm12	# _2278, _2193, _2280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm8	#, _2280, tmp7303
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2280, tmp7304
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm12, %ymm2	# tmp7303, tmp7304, _2286
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm6, %ymm8	# _2286, _2271, _2288
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm13, %ymm6	# _2288, tmp7300, _2292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm8, %ymm8	# _2268, _2288, _2440
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _2292, tmp7306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7306, _2278, _2297
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm6	# _2403, tmp7306, _2406
	vpxor	%ymm14, %ymm2, %ymm2	# _2297, _2286, _2300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _2406, tmp7336
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm12	#, _2300, tmp7309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _2300, tmp7310
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm2, %ymm2	# tmp7309, tmp7310, _2306
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm12	# %sfp, _2082
	vpaddd	%ymm12, %ymm7, %ymm7	# _2082, _2178, _2309
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm5, %ymm5	# _2309, tmp7258, _2312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _2312, tmp7312
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm5, %ymm13	# %sfp, tmp7312, _2316
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm13, %ymm12	# _2082, _2316, _2318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _2318, tmp7315
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2318, tmp7316
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7315, tmp7316, _2324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm7, %ymm7	# _2324, _2309, _2326
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm5, %ymm5	# _2326, tmp7312, _2330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm5	# tmp7043, _2330, tmp7318
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7318, _2316, _2335
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm5, %ymm5	# _2440, tmp7318, _2443
	vpxor	%ymm13, %ymm12, %ymm12	# _2335, _2324, _2338
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm13, %ymm13	# tmp7336, _2335, _2411
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm15	#, _2338, tmp7321
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2338, tmp7322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm4, %ymm4	# _2411, _2230, _2414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7321, tmp7322, _2344
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm1, %ymm1	# _2344, _2212, _2366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm0, %ymm0	# _2366, tmp7294, _2369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2369, tmp7324
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# tmp7324, _2297, _2374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm12, %ymm12	# _2374, _2344, _2377
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _2377, tmp7327
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2377, tmp7328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7327, tmp7328, _2383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm1, %ymm1	# _2383, _2366, _2385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm0, %ymm0	# _2385, tmp7324, _2388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _2388, tmp7330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm15	# tmp7330, _2374, _2392
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm15, 1064(%rsp)	# _2392, %sfp
	vpxor	1064(%rsp), %ymm12, %ymm12	# %sfp, _2383, _2394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm14	#, _2394, tmp7333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2394, tmp7334
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm12, %ymm12	# tmp7333, tmp7334, _2400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm14	#, _2414, tmp7339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm12, 904(%rsp)	# _2400, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _2414, tmp7340
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm4, %ymm12	# tmp7339, tmp7340, _2420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# _2420, _2403, _2422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm4	# _2422, tmp7336, _2425
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm4, %ymm4	# tmp7043, _2425, tmp7342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm13, %ymm13	# tmp7342, _2411, _2429
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1032(%rsp)	# _2429, %sfp
	vpxor	1032(%rsp), %ymm12, %ymm12	# %sfp, _2420, _2431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm6	#, _2431, tmp7345
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2431, tmp7346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm12, %ymm13	# tmp7345, tmp7346, _2437
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm6	# tmp7037, _2443, tmp7348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm6, %ymm5	# %sfp, tmp7348, _2448
	vpaddd	%ymm13, %ymm1, %ymm1	# _2437, _2385, _2513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm3, %ymm3	# _2448, _2268, _2451
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm14	#, _2451, tmp7351
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2451, tmp7352
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm3, %ymm12	# tmp7351, tmp7352, _2457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm8, %ymm3	# _2457, _2440, _2459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm6, %ymm6	# _2459, tmp7348, _2462
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _2462, tmp7354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm5, %ymm5	# tmp7354, _2448, _2466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm12, %ymm12	# _2466, _2457, _2468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm8	#, _2468, tmp7357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2468, tmp7358
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm12, %ymm14	# tmp7357, tmp7358, _2474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm8	# _2306, _2326, _2477
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm8, %ymm7	# %sfp, _2477, _2480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm7, %ymm7	# tmp7037, _2480, tmp7360
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm7, %ymm15	# %sfp, tmp7360, _2485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm2, %ymm2	# _2485, _2306, _2488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm12	#, _2488, tmp7363
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _2488, tmp7364
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm2, %ymm12	# tmp7363, tmp7364, _2494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm8, %ymm8	# _2494, _2477, _2496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm7, %ymm2	# _2496, tmp7360, _2499
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm2, %ymm2	# tmp7043, _2499, tmp7366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm15, %ymm15	# tmp7366, _2485, _2503
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm2, %ymm2	# _2513, tmp7366, _2516
	vpxor	%ymm15, %ymm12, %ymm12	# _2503, _2494, _2505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm2, %ymm2	# tmp7037, _2516, tmp7372
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm7	#, _2505, tmp7369
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2505, tmp7370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm12, %ymm12	# tmp7369, tmp7370, _2511
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm7	# tmp7372, _2466, _2520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _2520, _2437, _2522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm3, %ymm3	# _2511, _2459, _2589
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm5	#, _2522, tmp7375
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _2522, tmp7376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm4, %ymm4	# _2589, tmp7342, _2592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm13, %ymm13	# tmp7375, tmp7376, _2528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm1, %ymm5	# _2528, _2513, _2530
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm2, %ymm2	# _2530, tmp7372, _2534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm2, %ymm2	# tmp7043, _2534, tmp7378
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm2, 936(%rsp)	# tmp7378, %sfp
	vpaddd	936(%rsp), %ymm7, %ymm7	# %sfp, _2520, _2539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm7, 1160(%rsp)	# _2539, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm10, %ymm7	# _2474, _2422, _2551
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	1160(%rsp), %ymm13, %ymm13	# %sfp, _2528, _2542
	vpxor	%ymm7, %ymm0, %ymm0	# _2551, tmp7330, _2554
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2554, tmp7384
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm1	#, _2542, tmp7381
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm15, %ymm15	# tmp7384, _2503, _2558
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _2542, tmp7382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm14, %ymm14	# _2558, _2474, _2560
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm13, %ymm2	# tmp7381, tmp7382, _2548
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm10	#, _2560, tmp7387
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _2560, tmp7388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm14, %ymm1	# tmp7387, tmp7388, _2566
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm4, %ymm14	# tmp7037, _2592, tmp7396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm14, %ymm13	# %sfp, tmp7396, _2596
	vpaddd	%ymm1, %ymm7, %ymm7	# _2566, _2551, _2568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm0, %ymm0	# _2568, tmp7384, _2572
	vpxor	%ymm13, %ymm12, %ymm12	# _2596, _2511, _2598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm7	# _2548, _2568, _2721
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _2572, tmp7390
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm15, %ymm10	# tmp7390, _2558, _2577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm10, 1096(%rsp)	# _2577, %sfp
	vpxor	1096(%rsp), %ymm1, %ymm1	# %sfp, _2566, _2580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm10	#, _2580, tmp7393
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2580, tmp7394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm1	# tmp7393, tmp7394, _2586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm10	#, _2598, tmp7399
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2598, tmp7400
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm12, %ymm4	# tmp7399, tmp7400, _2604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm3, %ymm10	# _2604, _2589, _2606
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm14, %ymm3	# _2606, tmp7396, _2610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _2586, _2606, _2758
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _2610, tmp7402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm13, %ymm13	# tmp7402, _2596, _2615
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm3, %ymm3	# _2721, tmp7402, _2724
	vpxor	%ymm13, %ymm4, %ymm4	# _2615, _2604, _2618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _2724, tmp7432
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm4, %ymm12	#, _2618, tmp7405
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm4, %ymm4	#, _2618, tmp7406
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm4, %ymm4	# tmp7405, tmp7406, _2624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm12	# %sfp, _2400
	vpaddd	%ymm12, %ymm8, %ymm8	# _2400, _2496, _2627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm6, %ymm6	# _2627, tmp7354, _2630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _2630, tmp7408
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm6, %ymm14	# %sfp, tmp7408, _2634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm14, %ymm12	# _2400, _2634, _2636
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _2636, tmp7411
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2636, tmp7412
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7411, tmp7412, _2642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm8, %ymm8	# _2642, _2627, _2644
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm6, %ymm6	# _2644, tmp7408, _2648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _2648, tmp7414
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7414, _2634, _2653
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm12, %ymm12	# _2653, _2642, _2656
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# tmp7432, _2653, _2729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm15	#, _2656, tmp7417
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2656, tmp7418
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _2729, _2548, _2732
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7417, tmp7418, _2662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm5, %ymm5	# _2662, _2530, _2684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _2684, tmp7390, _2687
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2687, tmp7420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7420, _2615, _2692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm12, %ymm12	# _2692, _2662, _2695
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _2695, tmp7423
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _2695, tmp7424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7423, tmp7424, _2701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm5, %ymm5	# _2701, _2684, _2703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _2703, tmp7420, _2706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _2706, tmp7426
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm13	# tmp7426, _2692, _2710
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1064(%rsp)	# _2710, %sfp
	vpxor	1064(%rsp), %ymm12, %ymm12	# %sfp, _2701, _2712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm13	#, _2712, tmp7429
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _2712, tmp7430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm12, %ymm12	# tmp7429, tmp7430, _2718
	vmovdqa	%ymm12, 904(%rsp)	# _2718, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm12	#, _2732, tmp7435
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _2732, tmp7436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm2, %ymm2	# tmp7435, tmp7436, _2738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm7, %ymm13	# _2738, _2721, _2740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _2740, tmp7432, _2743
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm7	# tmp7043, _2743, tmp7438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm3	# tmp7438, _2729, _2747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm3, 1032(%rsp)	# _2747, %sfp
	vpxor	1032(%rsp), %ymm2, %ymm2	# %sfp, _2738, _2749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm12	#, _2749, tmp7441
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _2749, tmp7442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm2, %ymm3	# tmp7441, tmp7442, _2755
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm2	# _2758, tmp7414, _2761
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm2, %ymm2	# tmp7037, _2761, tmp7444
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _2755, _2703, _2831
	vpaddd	1160(%rsp), %ymm2, %ymm14	# %sfp, tmp7444, _2766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm1	# _2766, _2586, _2769
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm6	#, _2769, tmp7447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _2769, tmp7448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm1, %ymm1	# tmp7447, tmp7448, _2775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm12	# _2775, _2758, _2777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm2, %ymm2	# _2777, tmp7444, _2780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm2, %ymm6	# tmp7043, _2780, tmp7450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7450, _2766, _2784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm1	# _2784, _2775, _2786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm10	#, _2786, tmp7453
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2786, tmp7454
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm1, %ymm2	# tmp7453, tmp7454, _2792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm8, %ymm10	# _2624, _2644, _2795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm10, %ymm8	# %sfp, _2795, _2798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _2792, _2740, _2869
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm8, %ymm8	# tmp7037, _2798, tmp7456
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm0, %ymm0	# _2869, tmp7426, _2872
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm8, %ymm15	# %sfp, tmp7456, _2803
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2872, tmp7480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm4, %ymm4	# _2803, _2624, _2806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm1	#, _2806, tmp7459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _2806, tmp7460
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm4, %ymm1	# tmp7459, tmp7460, _2812
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _2812, _2795, _2814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm8, %ymm8	# _2814, tmp7456, _2817
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm8, %ymm8	# tmp7043, _2817, tmp7462
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm15, %ymm4	# tmp7462, _2803, _2821
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm8, %ymm8	# _2831, tmp7462, _2834
	vpxor	%ymm4, %ymm1, %ymm1	# _2821, _2812, _2823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm4	# tmp7480, _2821, _2876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm15	#, _2823, tmp7465
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _2823, tmp7466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm2, %ymm2	# _2876, _2792, _2878
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm1, %ymm1	# tmp7465, tmp7466, _2829
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm8, %ymm15	# tmp7037, _2834, tmp7468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm14, %ymm14	# tmp7468, _2784, _2838
	vpaddd	%ymm1, %ymm12, %ymm12	# _2829, _2777, _2907
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm3, %ymm3	# _2838, _2755, _2840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm8	#, _2840, tmp7471
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _2840, tmp7472
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm3, %ymm3	# tmp7471, tmp7472, _2846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm8	# _2846, _2831, _2848
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm15, %ymm15	# _2848, tmp7468, _2852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm15, %ymm15	# tmp7043, _2852, tmp7474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm15, 936(%rsp)	# tmp7474, %sfp
	vpaddd	936(%rsp), %ymm14, %ymm14	# %sfp, _2838, _2857
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm14, 1160(%rsp)	# _2857, %sfp
	vpxor	1160(%rsp), %ymm3, %ymm3	# %sfp, _2846, _2860
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm14	#, _2860, tmp7477
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2860, tmp7478
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm3, %ymm5	# tmp7477, tmp7478, _2866
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm14	#, _2878, tmp7483
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _2878, tmp7484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm2, %ymm3	# tmp7483, tmp7484, _2884
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm13, %ymm13	# _2884, _2869, _2886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm0, %ymm0	# _2886, tmp7480, _2890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm2	# tmp7043, _2890, tmp7486
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm4, %ymm0	# tmp7486, _2876, _2895
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm0, 1096(%rsp)	# _2895, %sfp
	vpxor	1096(%rsp), %ymm3, %ymm3	# %sfp, _2884, _2898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm0	#, _2898, tmp7489
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _2898, tmp7490
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm3, %ymm4	# tmp7489, tmp7490, _2904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm7, %ymm3	# _2907, tmp7438, _2910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _2910, tmp7492
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm3, %ymm15	# %sfp, tmp7492, _2914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm1, %ymm1	# _2914, _2829, _2916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _2916, tmp7495
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _2916, tmp7496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm1, %ymm0	# tmp7495, tmp7496, _2922
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm12, %ymm12	# _2922, _2907, _2924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm3, %ymm3	# _2924, tmp7492, _2928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# _2904, _2924, _3076
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm7	# tmp7043, _2928, tmp7498
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm15, %ymm15	# tmp7498, _2914, _2933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _2933, _2922, _2936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _2936, tmp7501
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2936, tmp7502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm3	# tmp7501, tmp7502, _2942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm1	# %sfp, _2718
	vpaddd	%ymm1, %ymm10, %ymm10	# _2718, _2814, _2945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm0	# _2945, tmp7450, _2948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _2948, tmp7504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm0, %ymm14	# %sfp, tmp7504, _2952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm14, %ymm1	# _2718, _2952, _2954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm6	#, _2954, tmp7507
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _2954, tmp7508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm1, %ymm1	# tmp7507, tmp7508, _2960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _2960, _2945, _2962
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _2962, tmp7504, _2966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm6	# tmp7043, _2966, tmp7510
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7510, _2952, _2971
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm1, %ymm0	# _2971, _2960, _2974
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _2974, tmp7513
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _2974, tmp7514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm0	# tmp7513, tmp7514, _2980
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm8, %ymm8	# _2980, _2848, _3002
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm2, %ymm1	# _3002, tmp7486, _3005
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3005, tmp7516
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# tmp7516, _2933, _3010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _3010, _2980, _3013
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm2	#, _3013, tmp7519
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3013, tmp7520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm0, %ymm2	# tmp7519, tmp7520, _3019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _3019, _3002, _3021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm1, %ymm0	# _3021, tmp7516, _3024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _3024, tmp7522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm15, %ymm1	# tmp7522, _3010, _3028
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm1, 1064(%rsp)	# _3028, %sfp
	vpxor	1064(%rsp), %ymm2, %ymm2	# %sfp, _3019, _3030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm1	#, _3030, tmp7525
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3030, tmp7526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm2, %ymm2	# tmp7525, tmp7526, _3036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm1	# _2866, _2886, _3039
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm2, 904(%rsp)	# _3036, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm7, %ymm2	# _3039, tmp7498, _3042
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm2, %ymm2	# tmp7037, _3042, tmp7528
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm14, %ymm14	# tmp7528, _2971, _3047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm5, %ymm5	# _3047, _2866, _3050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm7	#, _3050, tmp7531
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _3050, tmp7532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm5, %ymm5	# tmp7531, tmp7532, _3056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm1, %ymm1	# _3056, _3039, _3058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm2, %ymm2	# _3058, tmp7528, _3061
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm2, %ymm7	# tmp7043, _3061, tmp7534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm14, %ymm13	# tmp7534, _3047, _3065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1032(%rsp)	# _3065, %sfp
	vpxor	1032(%rsp), %ymm5, %ymm5	# %sfp, _3056, _3067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm13	#, _3067, tmp7537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3067, tmp7538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm5, %ymm2	# tmp7537, tmp7538, _3073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm6, %ymm5	# _3076, tmp7510, _3079
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _3079, tmp7540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _3073, _3021, _3149
	vpaddd	1160(%rsp), %ymm5, %ymm14	# %sfp, tmp7540, _3084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm4, %ymm4	# _3084, _2904, _3087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm6	#, _3087, tmp7543
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _3087, tmp7544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm4, %ymm13	# tmp7543, tmp7544, _3093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm12, %ymm6	# _3093, _3076, _3095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm5, %ymm5	# _3095, tmp7540, _3098
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm5	# tmp7043, _3098, tmp7546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm14, %ymm4	# tmp7546, _3084, _3102
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm13, %ymm13	# _3102, _3093, _3104
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm12	#, _3104, tmp7549
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _3104, tmp7550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm13, %ymm14	# tmp7549, tmp7550, _3110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm10, %ymm12	# _2942, _2962, _3113
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm12, %ymm10	# %sfp, _3113, _3116
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm1, %ymm1	# _3110, _3058, _3187
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _3116, tmp7552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm0, %ymm0	# _3187, tmp7522, _3190
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm10, %ymm15	# %sfp, tmp7552, _3121
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _3190, tmp7576
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm3, %ymm3	# _3121, _2942, _3124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm13	#, _3124, tmp7555
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3124, tmp7556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm3, %ymm13	# tmp7555, tmp7556, _3130
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm12, %ymm12	# _3130, _3113, _3132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm10, %ymm3	# _3132, tmp7552, _3135
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _3135, tmp7558
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# tmp7558, _3121, _3139
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm3, %ymm3	# _3149, tmp7558, _3152
	vpxor	%ymm15, %ymm13, %ymm13	# _3139, _3130, _3141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _3152, tmp7564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm15, %ymm15	# tmp7576, _3139, _3194
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm10	#, _3141, tmp7561
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _3141, tmp7562
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm14, %ymm14	# _3194, _3110, _3196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm13, %ymm13	# tmp7561, tmp7562, _3147
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm10	# tmp7564, _3102, _3156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm2, %ymm2	# _3156, _3073, _3158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm6, %ymm6	# _3147, _3095, _3225
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm4	#, _3158, tmp7567
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3158, tmp7568
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm7, %ymm7	# _3225, tmp7534, _3228
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm2, %ymm2	# tmp7567, tmp7568, _3164
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm7, %ymm7	# tmp7037, _3228, tmp7588
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm4	# _3164, _3149, _3166
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm3, %ymm3	# _3166, tmp7564, _3170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _3170, tmp7570
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm3, 936(%rsp)	# tmp7570, %sfp
	vpaddd	936(%rsp), %ymm10, %ymm8	# %sfp, _3156, _3175
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm8, 1160(%rsp)	# _3175, %sfp
	vpxor	1160(%rsp), %ymm2, %ymm2	# %sfp, _3164, _3178
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm8	#, _3178, tmp7573
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3178, tmp7574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm2, %ymm3	# tmp7573, tmp7574, _3184
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm14, %ymm8	#, _3196, tmp7579
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm14, %ymm14	#, _3196, tmp7580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm14, %ymm2	# tmp7579, tmp7580, _3202
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm7, %ymm14	# %sfp, tmp7588, _3232
	vpaddd	%ymm2, %ymm1, %ymm10	# _3202, _3187, _3204
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm0, %ymm0	# _3204, tmp7576, _3208
	vpxor	%ymm14, %ymm13, %ymm13	# _3232, _3147, _3234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm10, %ymm10	# _3184, _3204, _3357
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm1	# tmp7043, _3208, tmp7582
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm8	#, _3234, tmp7591
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm0	# tmp7582, _3194, _3213
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _3234, tmp7592
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm15	# %sfp, _3036
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm0, 1096(%rsp)	# _3213, %sfp
	vpxor	1096(%rsp), %ymm2, %ymm2	# %sfp, _3202, _3216
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm0	#, _3216, tmp7585
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3216, tmp7586
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm2, %ymm2	# tmp7585, tmp7586, _3222
	vpor	%ymm8, %ymm13, %ymm0	# tmp7591, tmp7592, _3240
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm8	# _3240, _3225, _3242
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm7, %ymm6	# _3242, tmp7588, _3246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _3222, _3242, _3394
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _3246, tmp7594
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7594, _3232, _3251
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm6	# _3357, tmp7594, _3360
	vpxor	%ymm14, %ymm0, %ymm0	# _3251, _3240, _3254
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _3360, tmp7624
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm7	#, _3254, tmp7597
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3254, tmp7598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm0, %ymm0	# tmp7597, tmp7598, _3260
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm12, %ymm7	# _3036, _3132, _3263
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm5, %ymm5	# _3263, tmp7546, _3266
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _3266, tmp7600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm5, %ymm13	# %sfp, tmp7600, _3270
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm13, %ymm12	# _3036, _3270, _3272
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _3272, tmp7603
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _3272, tmp7604
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7603, tmp7604, _3278
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm7, %ymm7	# _3278, _3263, _3280
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm5, %ymm5	# _3280, tmp7600, _3284
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm5	# tmp7043, _3284, tmp7606
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm13, %ymm13	# tmp7606, _3270, _3289
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm5, %ymm5	# _3394, tmp7606, _3397
	vpxor	%ymm13, %ymm12, %ymm12	# _3289, _3278, _3292
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm13, %ymm13	# tmp7624, _3289, _3365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _3397, tmp7636
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm15	#, _3292, tmp7609
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _3292, tmp7610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _3365, _3184, _3368
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7609, tmp7610, _3298
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# _3298, _3166, _3320
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _3320, tmp7582, _3323
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3323, tmp7612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm14	# tmp7612, _3251, _3328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm12, %ymm12	# _3328, _3298, _3331
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm12, %ymm15	#, _3331, tmp7615
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm12, %ymm12	#, _3331, tmp7616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm12, %ymm12	# tmp7615, tmp7616, _3337
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm4, %ymm4	# _3337, _3320, _3339
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _3339, tmp7612, _3342
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm1	# tmp7043, _3342, tmp7618
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm15	# tmp7618, _3328, _3346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm15, 1064(%rsp)	# _3346, %sfp
	vpxor	1064(%rsp), %ymm12, %ymm12	# %sfp, _3337, _3348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm5, %ymm15	# %sfp, tmp7636, _3402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm14	#, _3348, tmp7621
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _3348, tmp7622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm2, %ymm2	# _3402, _3222, _3405
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm12, %ymm12	# tmp7621, tmp7622, _3354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm14	#, _3368, tmp7627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm12, 904(%rsp)	# _3354, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3368, tmp7628
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm14, %ymm3, %ymm12	# tmp7627, tmp7628, _3374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm10, %ymm10	# _3374, _3357, _3376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm3	# _3376, tmp7624, _3379
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _3379, tmp7630
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm13, %ymm13	# tmp7630, _3365, _3383
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1032(%rsp)	# _3383, %sfp
	vpxor	1032(%rsp), %ymm12, %ymm12	# %sfp, _3374, _3385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm6	#, _3385, tmp7633
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _3385, tmp7634
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm12, %ymm13	# tmp7633, tmp7634, _3391
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm6	#, _3405, tmp7639
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3405, tmp7640
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm4, %ymm4	# _3391, _3339, _3467
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm6, %ymm2, %ymm2	# tmp7639, tmp7640, _3411
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm7, %ymm6	# _3260, _3280, _3431
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm6, %ymm7	# %sfp, _3431, _3434
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm12	# _3411, _3394, _3413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm5, %ymm5	# _3413, tmp7636, _3416
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm7, %ymm7	# tmp7037, _3434, tmp7648
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm7, %ymm14	# %sfp, tmp7648, _3439
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm8	# tmp7043, _3416, tmp7642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm15, %ymm15	# tmp7642, _3402, _3420
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _3439, _3260, _3442
	vpxor	%ymm15, %ymm2, %ymm2	# _3420, _3411, _3422
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm5	#, _3422, tmp7645
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3422, tmp7646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm2, %ymm2	# tmp7645, tmp7646, _3428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm5	#, _3442, tmp7651
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3442, tmp7652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm10, %ymm10	# _3428, _3376, _3505
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm0, %ymm5	# tmp7651, tmp7652, _3448
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _3505, tmp7618, _3508
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm6, %ymm6	# _3448, _3431, _3450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3508, tmp7672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm7, %ymm0	# _3450, tmp7648, _3453
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _3453, tmp7654
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm14, %ymm14	# tmp7654, _3439, _3457
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm0, %ymm0	# _3467, tmp7654, _3470
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm0, %ymm0	# tmp7037, _3470, tmp7660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm5, %ymm5	# _3457, _3448, _3459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm14	# tmp7672, _3457, _3512
	vpaddd	%ymm0, %ymm15, %ymm15	# tmp7660, _3420, _3474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm7	#, _3459, tmp7657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _3512, _3428, _3514
	vpxor	%ymm15, %ymm13, %ymm13	# _3474, _3391, _3476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _3459, tmp7658
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm5, %ymm7	# tmp7657, tmp7658, _3465
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm5	#, _3476, tmp7663
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _3476, tmp7664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm12, %ymm12	# _3465, _3413, _3543
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm13, %ymm13	# tmp7663, tmp7664, _3482
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm3, %ymm3	# _3543, tmp7630, _3546
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm4, %ymm5	# _3482, _3467, _3484
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _3546, tmp7684
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm0, %ymm0	# _3484, tmp7660, _3488
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm0, %ymm0	# tmp7043, _3488, tmp7666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm0, 936(%rsp)	# tmp7666, %sfp
	vpaddd	936(%rsp), %ymm15, %ymm4	# %sfp, _3474, _3493
	vpaddd	1064(%rsp), %ymm3, %ymm15	# %sfp, tmp7684, _3550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm4, 1160(%rsp)	# _3493, %sfp
	vpxor	%ymm15, %ymm7, %ymm7	# _3550, _3465, _3552
	vpxor	1160(%rsp), %ymm13, %ymm13	# %sfp, _3482, _3496
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm4	#, _3496, tmp7669
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _3496, tmp7670
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm13, %ymm0	# tmp7669, tmp7670, _3502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm4	#, _3514, tmp7675
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3514, tmp7676
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm13	#, _3552, tmp7687
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm2, %ymm2	# tmp7675, tmp7676, _3520
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3552, tmp7688
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm10, %ymm10	# _3520, _3505, _3522
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _3522, tmp7672, _3526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _3502, _3522, _3675
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm1	# tmp7043, _3526, tmp7678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm14	# tmp7678, _3512, _3531
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm14, 1096(%rsp)	# _3531, %sfp
	vpxor	1096(%rsp), %ymm2, %ymm2	# %sfp, _3520, _3534
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm4	#, _3534, tmp7681
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _3534, tmp7682
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm2, %ymm2	# tmp7681, tmp7682, _3540
	vpor	%ymm13, %ymm7, %ymm4	# tmp7687, tmp7688, _3558
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm13	# _3558, _3543, _3560
	vmovdqa	904(%rsp), %ymm12	# %sfp, _3354
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _3560, tmp7684, _3564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm13	# _3540, _3560, _3712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _3564, tmp7690
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm6, %ymm6	# _3354, _3450, _3581
	vpaddd	%ymm3, %ymm15, %ymm15	# tmp7690, _3550, _3569
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm4, %ymm4	# _3569, _3558, _3572
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm4, %ymm7	#, _3572, tmp7693
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm4, %ymm4	#, _3572, tmp7694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm4, %ymm4	# tmp7693, tmp7694, _3578
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm8, %ymm7	# _3581, tmp7642, _3584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm7, %ymm7	# tmp7037, _3584, tmp7696
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm7, %ymm14	# %sfp, tmp7696, _3588
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm14, %ymm8	# _3354, _3588, _3590
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm8, %ymm12	#, _3590, tmp7699
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm8, %ymm8	#, _3590, tmp7700
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm8, %ymm12	# tmp7699, tmp7700, _3596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm6, %ymm6	# _3596, _3581, _3598
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm7, %ymm7	# _3598, tmp7696, _3602
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm6, %ymm6	# _3578, _3598, _3749
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm7, %ymm8	# tmp7043, _3602, tmp7702
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm14, %ymm14	# tmp7702, _3588, _3607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm12, %ymm7	# _3607, _3596, _3610
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm12	#, _3610, tmp7705
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _3610, tmp7706
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm7, %ymm7	# tmp7705, tmp7706, _3616
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm5, %ymm5	# _3616, _3484, _3638
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm1, %ymm1	# _3638, tmp7678, _3641
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3641, tmp7708
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm15, %ymm15	# tmp7708, _3569, _3646
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm7	# _3646, _3616, _3649
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm12	#, _3649, tmp7711
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _3649, tmp7712
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm7, %ymm12	# tmp7711, tmp7712, _3655
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm5, %ymm5	# _3655, _3638, _3657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm1, %ymm1	# _3657, tmp7708, _3660
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm7	# tmp7043, _3660, tmp7714
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm15, %ymm1	# tmp7714, _3646, _3664
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm1, 1064(%rsp)	# _3664, %sfp
	vpxor	1064(%rsp), %ymm12, %ymm12	# %sfp, _3655, _3666
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm12, %ymm1	#, _3666, tmp7717
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm12, %ymm12	#, _3666, tmp7718
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm12, %ymm15	# tmp7717, tmp7718, _3672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm3, %ymm1	# _3675, tmp7690, _3678
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm15, 904(%rsp)	# _3672, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3678, tmp7720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm14, %ymm14	# tmp7720, _3607, _3683
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _3683, _3502, _3686
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm3	#, _3686, tmp7723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3686, tmp7724
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm0, %ymm0	# tmp7723, tmp7724, _3692
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm10, %ymm10	# _3692, _3675, _3694
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm1, %ymm1	# _3694, tmp7720, _3697
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm12	# tmp7043, _3697, tmp7726
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm14, %ymm14	# tmp7726, _3683, _3701
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm0, %ymm0	# _3701, _3692, _3703
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm1	#, _3703, tmp7729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3703, tmp7730
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm3	# tmp7729, tmp7730, _3709
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm8, %ymm1	# _3712, tmp7702, _3715
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm1, %ymm1	# tmp7037, _3715, tmp7732
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm5, %ymm5	# _3709, _3657, _3785
	vpaddd	1160(%rsp), %ymm1, %ymm15	# %sfp, tmp7732, _3720
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm2, %ymm2	# _3720, _3540, _3723
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm8	#, _3723, tmp7735
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _3723, tmp7736
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm8, %ymm2, %ymm0	# tmp7735, tmp7736, _3729
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm13, %ymm2	# _3729, _3712, _3731
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm2, 1160(%rsp)	# _3731, %sfp
	vpxor	1160(%rsp), %ymm1, %ymm1	# %sfp, tmp7732, _3734
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm8	# tmp7043, _3734, tmp7738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm15, %ymm2	# tmp7738, _3720, _3738
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm0, %ymm0	# _3738, _3729, _3740
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _3740, tmp7741
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3740, tmp7742
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm1	# tmp7741, tmp7742, _3746
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm6, %ymm13	# %sfp, _3749, _3752
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm10, %ymm10	# _3746, _3694, _3823
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm13, %ymm13	# tmp7037, _3752, tmp7744
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm13, %ymm15	# %sfp, tmp7744, _3757
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm4, %ymm4	# _3757, _3578, _3760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm4, %ymm0	#, _3760, tmp7747
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm4, %ymm4	#, _3760, tmp7748
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm0, %ymm4, %ymm0	# tmp7747, tmp7748, _3766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _3766, _3749, _3768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm13, %ymm13	# _3768, tmp7744, _3771
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm13, %ymm13	# tmp7043, _3771, tmp7750
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm15, %ymm4	# tmp7750, _3757, _3775
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _3785, tmp7750, _3788
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm13, %ymm13	# tmp7037, _3788, tmp7756
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm0, %ymm0	# _3775, _3766, _3777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm2, %ymm2	# tmp7756, _3738, _3792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm15	#, _3777, tmp7753
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm3, %ymm3	# _3792, _3709, _3794
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3777, tmp7754
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm0, %ymm0	# tmp7753, tmp7754, _3783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm3, %ymm15	#, _3794, tmp7759
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm3, %ymm3	#, _3794, tmp7760
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm3, %ymm3	# tmp7759, tmp7760, _3800
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm15	# %sfp, _3672
	vpaddd	%ymm3, %ymm5, %ymm5	# _3800, _3785, _3802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm13, %ymm13	# _3802, tmp7756, _3806
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm6, %ymm6	# _3672, _3768, _3899
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm13, %ymm13	# tmp7043, _3806, tmp7762
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm13, 936(%rsp)	# tmp7762, %sfp
	vpaddd	936(%rsp), %ymm2, %ymm2	# %sfp, _3792, _3811
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm2, 1096(%rsp)	# _3811, %sfp
	vpxor	1096(%rsp), %ymm3, %ymm3	# %sfp, _3800, _3814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm13	#, _3814, tmp7765
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _3814, tmp7766
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm3, %ymm2	# tmp7765, tmp7766, _3820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm7, %ymm3	# _3823, tmp7714, _3826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _3826, tmp7768
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm4, %ymm4	# tmp7768, _3775, _3830
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm1, %ymm1	# _3830, _3746, _3832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm7	#, _3832, tmp7771
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _3832, tmp7772
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm1, %ymm1	# tmp7771, tmp7772, _3838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm0, %ymm7	# %sfp, _3783, _3861
	vpaddd	%ymm1, %ymm10, %ymm13	# _3838, _3823, _3840
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm3, %ymm3	# _3840, tmp7768, _3844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm10	# tmp7043, _3844, tmp7774
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm4, %ymm3	# tmp7774, _3830, _3849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm3, 1032(%rsp)	# _3849, %sfp
	vpxor	1032(%rsp), %ymm1, %ymm1	# %sfp, _3838, _3852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm3	#, _3852, tmp7777
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _3852, tmp7778
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp7777, tmp7778, _3858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm12, %ymm3	# _3861, tmp7726, _3864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _3864, tmp7780
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1064(%rsp), %ymm3, %ymm12	# %sfp, tmp7780, _3868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm0, %ymm0	# _3868, _3783, _3870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm4	#, _3870, tmp7783
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _3870, tmp7784
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm0, %ymm0	# tmp7783, tmp7784, _3876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm7, %ymm7	# _3876, _3861, _3878
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm3, %ymm3	# _3878, tmp7780, _3882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# _3858, _3878, _4030
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm4	# tmp7043, _3882, tmp7786
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm12, %ymm12	# tmp7786, _3868, _3887
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm0, %ymm0	# _3887, _3876, _3890
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm3	#, _3890, tmp7789
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _3890, tmp7790
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm0, %ymm0	# tmp7789, tmp7790, _3896
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm8, %ymm3	# _3899, tmp7738, _3902
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _3902, tmp7792
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# tmp7792, _3701, _3906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm14, %ymm8	# _3672, _3906, _3908
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm8, %ymm15	#, _3908, tmp7795
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm8, %ymm8	#, _3908, tmp7796
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm8, %ymm8	# tmp7795, tmp7796, _3914
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm6, %ymm6	# _3914, _3899, _3916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm3, %ymm3	# _3916, tmp7792, _3920
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _3896, _3916, _4067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _3920, tmp7798
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# tmp7798, _3906, _3925
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm3, %ymm3	# _4030, tmp7798, _4033
	vpxor	%ymm14, %ymm8, %ymm8	# _3925, _3914, _3928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _4033, tmp7828
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm15	#, _3928, tmp7801
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _3928, tmp7802
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm15, %ymm8, %ymm8	# tmp7801, tmp7802, _3934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm5, %ymm5	# _3934, _3802, _3956
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm10, %ymm10	# _3956, tmp7774, _3959
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _3959, tmp7804
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm12, %ymm15	# tmp7804, _3887, _3964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm8, %ymm8	# _3964, _3934, _3967
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm8, %ymm12	#, _3967, tmp7807
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm8, %ymm8	#, _3967, tmp7808
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm8, %ymm8	# tmp7807, tmp7808, _3973
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm5, %ymm5	# _3973, _3956, _3975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm10, %ymm10	# _3975, tmp7804, _3978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm10, %ymm12	# tmp7043, _3978, tmp7810
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm15, %ymm10	# tmp7810, _3964, _3982
	vpaddd	1096(%rsp), %ymm3, %ymm15	# %sfp, tmp7828, _4038
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm10, 1160(%rsp)	# _3982, %sfp
	vpxor	1160(%rsp), %ymm8, %ymm8	# %sfp, _3973, _3984
	vpxor	%ymm15, %ymm1, %ymm1	# _4038, _3858, _4041
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm8, %ymm10	#, _3984, tmp7813
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm8, %ymm8	#, _3984, tmp7814
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm8, %ymm8	# tmp7813, tmp7814, _3990
	vmovdqa	%ymm8, 904(%rsp)	# _3990, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm13, %ymm8	# _3820, _3840, _3993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm4, %ymm4	# _3993, tmp7786, _3996
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm4, %ymm4	# tmp7037, _3996, tmp7816
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm14, %ymm14	# tmp7816, _3925, _4001
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _4001, _3820, _4004
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm10	#, _4004, tmp7819
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4004, tmp7820
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm2, %ymm2	# tmp7819, tmp7820, _4010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm6, %ymm10	# %sfp, _4067, _4070
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _4010, _3993, _4012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm4, %ymm4	# _4012, tmp7816, _4015
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm10, %ymm10	# tmp7037, _4070, tmp7840
	vpshufb	%ymm11, %ymm4, %ymm13	# tmp7043, _4015, tmp7822
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm14, %ymm14	# tmp7822, _4001, _4019
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _4019, _4010, _4021
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm4	#, _4021, tmp7825
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4021, tmp7826
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm2, %ymm2	# tmp7825, tmp7826, _4027
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm4	#, _4041, tmp7831
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4041, tmp7832
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm5	# _4027, _3975, _4103
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm1, %ymm1	# tmp7831, tmp7832, _4047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm7, %ymm7	# _4047, _4030, _4049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm7, 1096(%rsp)	# _4049, %sfp
	vpxor	1096(%rsp), %ymm3, %ymm3	# %sfp, tmp7828, _4052
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm4	# tmp7043, _4052, tmp7834
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm15, %ymm15	# tmp7834, _4038, _4056
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm1, %ymm1	# _4056, _4047, _4058
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm3	#, _4058, tmp7837
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4058, tmp7838
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp7837, tmp7838, _4064
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm10, %ymm3	# %sfp, tmp7840, _4075
	vpaddd	%ymm1, %ymm8, %ymm8	# _4064, _4012, _4141
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm0, %ymm0	# _4075, _3896, _4078
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm7	#, _4078, tmp7843
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4078, tmp7844
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm7, %ymm0, %ymm0	# tmp7843, tmp7844, _4084
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm7	# _4084, _4067, _4086
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm10, %ymm6	# _4086, tmp7840, _4089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _4089, tmp7846
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm3, %ymm3	# tmp7846, _4075, _4093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm6, %ymm6	# _4103, tmp7846, _4106
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _4106, tmp7852
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm0, %ymm0	# _4093, _4084, _4095
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm15, %ymm15	# tmp7852, _4056, _4110
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm10	#, _4095, tmp7849
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm2, %ymm2	# _4110, _4027, _4112
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4095, tmp7850
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm0, %ymm0	# tmp7849, tmp7850, _4101
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm10	#, _4112, tmp7855
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4112, tmp7856
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm2, %ymm2	# tmp7855, tmp7856, _4118
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm5, %ymm10	# _4118, _4103, _4120
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm6, %ymm6	# _4120, tmp7852, _4124
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm6	# tmp7043, _4124, tmp7858
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	%ymm6, 936(%rsp)	# tmp7858, %sfp
	vpaddd	936(%rsp), %ymm15, %ymm15	# %sfp, _4110, _4129
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm15, 1064(%rsp)	# _4129, %sfp
	vpxor	1064(%rsp), %ymm2, %ymm2	# %sfp, _4118, _4132
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm2, %ymm5	#, _4132, tmp7861
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm2, %ymm2	#, _4132, tmp7862
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm2, %ymm2	# tmp7861, tmp7862, _4138
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm12, %ymm5	# _4141, tmp7810, _4144
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _4144, tmp7864
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm3, %ymm6	# tmp7864, _4093, _4148
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm1, %ymm1	# _4148, _4064, _4150
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm1, %ymm3	#, _4150, tmp7867
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm1, %ymm1	#, _4150, tmp7868
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm1, %ymm1	# tmp7867, tmp7868, _4156
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# _4156, _4141, _4158
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm5, %ymm3	# _4158, tmp7864, _4162
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm2, %ymm8, %ymm8	# _4138, _4158, _4311
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm3	# tmp7043, _4162, tmp7870
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm6, %ymm12	# tmp7870, _4148, _4167
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm12, 1032(%rsp)	# _4167, %sfp
	vpxor	1032(%rsp), %ymm1, %ymm1	# %sfp, _4156, _4170
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm0, %ymm6	# %sfp, _4101, _4179
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm1, %ymm5	#, _4170, tmp7873
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm1, %ymm1	#, _4170, tmp7874
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm5, %ymm1, %ymm1	# tmp7873, tmp7874, _4176
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm13, %ymm5	# _4179, tmp7822, _4182
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm13	# %sfp, _3990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm5, %ymm5	# tmp7037, _4182, tmp7876
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm5, %ymm15	# %sfp, tmp7876, _4186
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _4186, _4101, _4188
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm12	#, _4188, tmp7879
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4188, tmp7880
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm0, %ymm0	# tmp7879, tmp7880, _4194
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm6, %ymm6	# _4194, _4179, _4196
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm5, %ymm5	# _4196, tmp7876, _4200
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm6, %ymm6	# _4176, _4196, _4348
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm5, %ymm5	# tmp7043, _4200, tmp7882
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm15, %ymm15	# tmp7882, _4186, _4205
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm0, %ymm0	# _4205, _4194, _4208
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm12	#, _4208, tmp7885
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4208, tmp7886
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm0, %ymm0	# tmp7885, tmp7886, _4214
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm7, %ymm12	# _3990, _4086, _4217
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm4, %ymm4	# _4217, tmp7834, _4220
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm4, %ymm4	# tmp7037, _4220, tmp7888
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm14, %ymm14	# tmp7888, _4019, _4224
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm13, %ymm14, %ymm7	# _3990, _4224, _4226
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm13	#, _4226, tmp7891
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4226, tmp7892
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm7, %ymm7	# tmp7891, tmp7892, _4232
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm12, %ymm12	# _4232, _4217, _4234
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm4, %ymm4	# _4234, tmp7888, _4238
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm4, %ymm4	# tmp7043, _4238, tmp7894
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm4, %ymm14, %ymm14	# tmp7894, _4224, _4243
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm6, %ymm4, %ymm4	# _4348, tmp7894, _4351
	vpxor	%ymm14, %ymm7, %ymm7	# _4243, _4232, _4246
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm4, %ymm4	# tmp7037, _4351, tmp7924
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm7, %ymm13	#, _4246, tmp7897
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm7, %ymm7	#, _4246, tmp7898
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm7, %ymm7	# tmp7897, tmp7898, _4252
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm10, %ymm10	# _4252, _4120, _4274
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm3, %ymm3	# _4274, tmp7870, _4277
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _4277, tmp7900
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm15, %ymm15	# tmp7900, _4205, _4282
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm15, %ymm7, %ymm7	# _4282, _4252, _4285
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm7, %ymm13	#, _4285, tmp7903
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm7, %ymm7	#, _4285, tmp7904
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm7, %ymm13	# tmp7903, tmp7904, _4291
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm10, %ymm10	# _4291, _4274, _4293
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm3, %ymm3	# _4293, tmp7900, _4296
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm7	# tmp7043, _4296, tmp7906
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm7, %ymm15, %ymm3	# tmp7906, _4282, _4300
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm3, 1160(%rsp)	# _4300, %sfp
	vpxor	1160(%rsp), %ymm13, %ymm13	# %sfp, _4291, _4302
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm13, %ymm3	#, _4302, tmp7909
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm13, %ymm13	#, _4302, tmp7910
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm13, %ymm13	# tmp7909, tmp7910, _4308
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm5, %ymm3	# _4311, tmp7882, _4314
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	%ymm13, 904(%rsp)	# _4308, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm3, %ymm3	# tmp7037, _4314, tmp7912
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm14, %ymm14	# tmp7912, _4243, _4319
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm2, %ymm2	# _4319, _4138, _4322
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm2, %ymm13	#, _4322, tmp7915
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm2, %ymm2	#, _4322, tmp7916
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm2, %ymm5	# tmp7915, tmp7916, _4328
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm8, %ymm2	# _4328, _4311, _4330
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm3, %ymm3	# _4330, tmp7912, _4333
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm3, %ymm8	# tmp7043, _4333, tmp7918
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm8, %ymm14, %ymm13	# tmp7918, _4319, _4337
	vpaddd	1064(%rsp), %ymm4, %ymm14	# %sfp, tmp7924, _4356
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm13, 1096(%rsp)	# _4337, %sfp
	vpxor	1096(%rsp), %ymm5, %ymm5	# %sfp, _4328, _4339
	vpxor	%ymm14, %ymm1, %ymm1	# _4356, _4176, _4359
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm3	#, _4339, tmp7921
	vpsrld	$20, %ymm1, %ymm13	#, _4359, tmp7927
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4339, tmp7922
	vpslld	$12, %ymm1, %ymm1	#, _4359, tmp7928
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm5, %ymm5	# tmp7921, tmp7922, _4345
	vpor	%ymm13, %ymm1, %ymm3	# tmp7927, tmp7928, _4365
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm3, %ymm6, %ymm1	# _4365, _4348, _4367
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm1, %ymm4, %ymm4	# _4367, tmp7924, _4370
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm4, %ymm6	# tmp7043, _4370, tmp7930
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm6, %ymm14, %ymm14	# tmp7930, _4356, _4374
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm3, %ymm3	# _4374, _4365, _4376
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm3, %ymm4	#, _4376, tmp7933
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm3, %ymm3	#, _4376, tmp7934
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm4, %ymm3, %ymm13	# tmp7933, tmp7934, _4382
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm12, %ymm4	# _4214, _4234, _4385
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	936(%rsp), %ymm4, %ymm15	# %sfp, _4385, _4388
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm15, %ymm15	# tmp7037, _4388, tmp7936
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1032(%rsp), %ymm15, %ymm3	# %sfp, tmp7936, _4393
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm0, %ymm0	# _4393, _4214, _4396
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm12	#, _4396, tmp7939
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4396, tmp7940
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm0, %ymm0	# tmp7939, tmp7940, _4402
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm4, %ymm4	# _4402, _4385, _4404
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm15, %ymm15	# _4404, tmp7936, _4407
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm15, %ymm15	# tmp7043, _4407, tmp7942
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm3, %ymm12	# tmp7942, _4393, _4411
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm12, %ymm0, %ymm0	# _4411, _4402, _4413
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm3	#, _4413, tmp7945
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4413, tmp7946
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm3, %ymm0, %ymm0	# tmp7945, tmp7946, _4419
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm10, %ymm3	# _4345, _4293, _4421
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm15, %ymm15	# _4421, tmp7942, _4424
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm15, %ymm15	# tmp7037, _4424, tmp7948
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm14, %ymm14	# tmp7948, _4374, _4428
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm5, %ymm5	# _4428, _4345, _4430
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm5, %ymm10	#, _4430, tmp7951
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm5, %ymm5	#, _4430, tmp7952
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm10, %ymm5, %ymm5	# tmp7951, tmp7952, _4436
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm5, %ymm3, %ymm3	# _4436, _4421, _4438
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm3, %ymm15, %ymm15	# _4438, tmp7948, _4442
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm15, %ymm15	# tmp7043, _4442, tmp7954
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm15, %ymm14, %ymm10	# tmp7954, _4428, _4447
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vmovdqa	%ymm10, 1064(%rsp)	# _4447, %sfp
	vpxor	1064(%rsp), %ymm5, %ymm5	# %sfp, _4436, _4450
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm5, %ymm10	#, _4450, tmp7957
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm5, %ymm5	#, _4450, tmp7958
	vmovdqa	%ymm5, 872(%rsp)	# tmp7958, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm13, %ymm2, %ymm5	# _4382, _4330, _4459
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vmovdqa	%ymm10, 936(%rsp)	# tmp7957, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm7, %ymm7	# _4459, tmp7906, _4462
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm7, %ymm14	# tmp7037, _4462, tmp7960
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm12, %ymm7	# tmp7960, _4411, _4466
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm13, %ymm13	# _4466, _4382, _4468
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm13, %ymm2	#, _4468, tmp7963
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm13, %ymm13	#, _4468, tmp7964
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm2, %ymm13, %ymm10	# tmp7963, tmp7964, _4474
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm10, %ymm5, %ymm5	# _4474, _4459, _4476
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm5, %ymm14, %ymm14	# _4476, tmp7960, _4480
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm14, %ymm2	# tmp7043, _4480, tmp7966
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	904(%rsp), %ymm14	# %sfp, _4308
	vmovdqa	%ymm2, 1032(%rsp)	# tmp7966, %sfp
	vpaddd	%ymm0, %ymm1, %ymm2	# _4419, _4367, _4497
	vpaddd	1032(%rsp), %ymm7, %ymm7	# %sfp, _4466, _4485
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm8, %ymm8	# _4497, tmp7918, _4500
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm14, %ymm4, %ymm4	# _4308, _4404, _4535
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm7, %ymm10, %ymm10	# _4485, _4474, _4488
	vpxor	%ymm4, %ymm6, %ymm6	# _4535, tmp7930, _4538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm10, %ymm12	#, _4488, tmp7969
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm6, %ymm6	# tmp7037, _4538, tmp7984
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vmovdqa	%ymm12, 840(%rsp)	# tmp7969, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm10, %ymm12	#, _4488, tmp7970
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm9, %ymm8, %ymm10	# tmp7037, _4500, tmp7972
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1160(%rsp), %ymm10, %ymm8	# %sfp, tmp7972, _4504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vmovdqa	%ymm12, 520(%rsp)	# tmp7970, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm0, %ymm0	# _4504, _4419, _4506
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm0, %ymm1	#, _4506, tmp7975
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm0, %ymm0	#, _4506, tmp7976
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm1, %ymm0, %ymm0	# tmp7975, tmp7976, _4512
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm0, %ymm2, %ymm2	# _4512, _4497, _4514
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm2, %ymm10, %ymm1	# _4514, tmp7972, _4518
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1096(%rsp), %ymm6, %ymm10	# %sfp, tmp7984, _4542
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm1, %ymm1	# tmp7043, _4518, tmp7978
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm14, %ymm10, %ymm9	# _4308, _4542, _4544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm1, %ymm8, %ymm8	# tmp7978, _4504, _4523
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$20, %ymm9, %ymm12	#, _4544, tmp7987
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$12, %ymm9, %ymm9	#, _4544, tmp7988
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm8, %ymm0, %ymm0	# _4523, _4512, _4526
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm12, %ymm9, %ymm9	# tmp7987, tmp7988, _4550
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm0, %ymm13	#, _4526, tmp7981
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm9, %ymm4, %ymm4	# _4550, _4535, _4552
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm0, %ymm0	#, _4526, tmp7982
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm4, %ymm6, %ymm6	# _4552, tmp7984, _4556
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm13, %ymm0, %ymm0	# tmp7981, tmp7982, _4532
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	744(%rsp), %ymm0, %ymm0	# %sfp, _4532, _1590
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:590:   return (__m256i) __builtin_ia32_pshufb256 ((__v32qi)__X,
	vpshufb	%ymm11, %ymm6, %ymm14	# tmp7043, _4556, tmp7990
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovd	%edx, %xmm11	# tmp7998, tmp7997
	movl	$1634760805, %edx	#, tmp8002
	vmovdqa	%ymm14, 1160(%rsp)	# tmp7990, %sfp
	vpbroadcastd	%xmm11, %ymm11	# tmp7997, tmp7997
	vpaddd	1160(%rsp), %ymm10, %ymm10	# %sfp, _4542, _4561
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	872(%rsp), %ymm14	# %sfp, tmp8346
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm11, %ymm5, %ymm5	# tmp7997, _4476, _1602
	vmovd	%edx, %xmm11	# tmp8002, tmp8001
	movl	$1797285236, %edx	#, tmp8007
	vmovd	%edx, %xmm12	# tmp8007, tmp8006
	movl	$2036477234, %edx	#, tmp8011
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	%ymm10, %ymm9, %ymm6	# _4561, _4550, _4564
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%xmm12, %ymm12	# tmp8006, tmp8006
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:775:   return (__m256i)__builtin_ia32_psrldi256 ((__v8si)__A, __B);
	vpsrld	$25, %ymm6, %ymm9	#, _4564, tmp7993
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%xmm11, %ymm11	# tmp8001, tmp8001
	vpaddd	%ymm12, %ymm4, %ymm4	# tmp8006, _4552, _1598
	vmovd	%edx, %xmm12	# tmp8011, tmp8010
	vpaddd	%ymm11, %ymm3, %ymm3	# tmp8001, _4438, _1604
# src/chacha/Aligned_8.c:660:         switch ((padded_size - full_size) >> 5) {
	movq	%rdi, %rdx	# _24, _25
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpbroadcastd	%xmm12, %ymm12	# tmp8010, tmp8010
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:684:   return (__m256i)__builtin_ia32_pslldi256 ((__v8si)__A, __B);
	vpslld	$7, %ymm6, %ymm6	#, _4564, tmp7994
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm5, %ymm3, %ymm11	# _1602, _1604, tmp8003
# src/chacha/Aligned_8.c:660:         switch ((padded_size - full_size) >> 5) {
	shrq	$5, %rdx	#, _25
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	%ymm12, %ymm2, %ymm2	# tmp8010, _4514, _1600
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	%ymm9, %ymm6, %ymm6	# tmp7993, tmp7994, _4570
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm5, %ymm3, %ymm3	# _1602, _1604, tmp8023
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vmovdqa	520(%rsp), %ymm9	# %sfp, tmp8350
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1000(%rsp), %ymm6, %ymm6	# %sfp, _4570, _1596
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm4, %ymm2, %ymm12	# _1598, _1600, tmp8012
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	840(%rsp), %ymm9, %ymm9	# %sfp, tmp8350, _4494
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vmovdqa	%ymm12, 1096(%rsp)	# tmp8012, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm4, %ymm2, %ymm2	# _1598, _1600, tmp8024
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:576:   return (__m256i) ((__v4du)__A | (__v4du)__B);
	vpor	936(%rsp), %ymm14, %ymm12	# %sfp, tmp8346, _4456
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	808(%rsp), %ymm12, %ymm12	# %sfp, _4456, _1594
	vpaddd	776(%rsp), %ymm9, %ymm9	# %sfp, _4494, _1592
	vpaddd	712(%rsp), %ymm10, %ymm10	# %sfp, _4561, _1586
	vpaddd	648(%rsp), %ymm7, %ymm7	# %sfp, _4485, _1582
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm12, %ymm6, %ymm14	# _1594, _1596, tmp8017
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm12, %ymm6, %ymm6	# _1594, _1596, tmp8025
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1064(%rsp), %ymm5	# %sfp, _4447
	vpaddd	616(%rsp), %ymm1, %ymm1	# %sfp, tmp7978, _1577
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm0, %ymm9, %ymm13	# _1590, _1592, tmp8022
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm0, %ymm9, %ymm9	# _1590, _1592, tmp8026
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm13, %ymm14, %ymm12	# tmp8022, tmp8017, _1541
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm13, %ymm14, %ymm4	# tmp8022, tmp8017, _1543
	vpunpcklqdq	1096(%rsp), %ymm11, %ymm0	# %sfp, tmp8003, _1544
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	1096(%rsp), %ymm11, %ymm11	# %sfp, tmp8003, _1542
	vmovdqa	%ymm12, 1096(%rsp)	# _1541, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm2, %ymm3, %ymm12	# tmp8024, tmp8023, _1540
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm2, %ymm3, %ymm3	# tmp8024, tmp8023, _1538
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	552(%rsp), %ymm15, %ymm13	# %sfp, tmp7954, _1571
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm4, %ymm0, %ymm2	#, _1543, _1544, _1536
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	968(%rsp), %ymm8, %ymm8	# %sfp, _4523, _1588
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vmovdqa	%ymm12, 936(%rsp)	# _1540, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	680(%rsp), %ymm5, %ymm5	# %sfp, _4447, _1584
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm9, %ymm6, %ymm12	# tmp8026, tmp8025, _1539
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1160(%rsp), %ymm15	# %sfp, tmp8366
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vmovdqa	%ymm3, 872(%rsp)	# _1538, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	584(%rsp), %ymm15, %ymm14	# %sfp, tmp8366, _1574
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm9, %ymm6, %ymm3	# tmp8026, tmp8025, _1537
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vmovdqa	1032(%rsp), %ymm9	# %sfp, tmp8363
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vmovdqa	%ymm12, 1000(%rsp)	# _1539, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:121:   return (__m256i) ((__v8su)__A + (__v8su)__B);
	vpaddd	1128(%rsp), %ymm9, %ymm9	# %sfp, tmp8363, _1580
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm7, %ymm5, %ymm6	# _1582, _1584, tmp8041
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vmovdqa	%ymm3, 904(%rsp)	# _1537, %sfp
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm7, %ymm5, %ymm5	# _1582, _1584, tmp8049
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm10, %ymm8, %ymm3	# _1586, _1588, tmp8038
	vpunpckldq	%ymm13, %ymm14, %ymm15	# _1571, _1574, tmp8047
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm10, %ymm8, %ymm8	# _1586, _1588, tmp8048
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:901:   return (__m256i)__builtin_ia32_punpckldq256 ((__v8si)__A, (__v8si)__B);
	vpunpckldq	%ymm1, %ymm9, %ymm12	# _1577, _1580, tmp8044
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:873:   return (__m256i)__builtin_ia32_punpckhdq256 ((__v8si)__A, (__v8si)__B);
	vpunpckhdq	%ymm13, %ymm14, %ymm14	# _1571, _1574, tmp8051
	vpunpckhdq	%ymm1, %ymm9, %ymm9	# _1577, _1580, tmp8050
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm15, %ymm12, %ymm7	# tmp8047, tmp8044, _1503
	vpunpcklqdq	%ymm6, %ymm3, %ymm1	# tmp8041, tmp8038, _1504
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm15, %ymm12, %ymm15	# tmp8047, tmp8044, _1501
	vpunpckhqdq	%ymm6, %ymm3, %ymm6	# tmp8041, tmp8038, _1502
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:908:   return (__m256i)__builtin_ia32_punpcklqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpcklqdq	%ymm14, %ymm9, %ymm10	# tmp8051, tmp8050, _1499
	vpunpcklqdq	%ymm5, %ymm8, %ymm3	# tmp8049, tmp8048, _1500
# src/chacha/Aligned_8.c:660:         switch ((padded_size - full_size) >> 5) {
	cmpq	$480, %rdi	#, _24
	ja	.L5	#,
	leaq	.L7(%rip), %rcx	#, tmp8060
	movslq	(%rcx,%rdx,4), %rdx	#, tmp8062
	addq	%rcx, %rdx	# tmp8060, tmp8063
	notrack jmp	*%rdx	# tmp8063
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
	vmovdqa	872(%rsp), %ymm12	# %sfp, _1538
	vperm2i128	$49, 904(%rsp), %ymm12, %ymm12	#, %sfp, _1538, tmp8065
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	448(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 448B], tmp8065, _1607
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 448(%r8)	# _1607, MEM[(__m256i * {ref-all})curr_out_163 + 448B]
.L8:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm10, %ymm3, %ymm12	#, _1499, _1500, tmp8067
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	416(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 416B], tmp8067, _1612
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 416(%r8)	# _1612, MEM[(__m256i * {ref-all})curr_out_163 + 416B]
.L9:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	936(%rsp), %ymm12	# %sfp, _1540
	vperm2i128	$49, 1000(%rsp), %ymm12, %ymm12	#, %sfp, _1540, tmp8069
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	384(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 384B], tmp8069, _1617
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 384(%r8)	# _1617, MEM[(__m256i * {ref-all})curr_out_163 + 384B]
.L10:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm15, %ymm6, %ymm12	#, _1501, _1502, tmp8071
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	352(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 352B], tmp8071, _1622
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 352(%r8)	# _1622, MEM[(__m256i * {ref-all})curr_out_163 + 352B]
.L11:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, 1096(%rsp), %ymm11, %ymm12	#, %sfp, _1542, tmp8073
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	320(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 320B], tmp8073, _1627
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 320(%r8)	# _1627, MEM[(__m256i * {ref-all})curr_out_163 + 320B]
.L12:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm7, %ymm1, %ymm12	#, _1503, _1504, tmp8075
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	288(%rax), %ymm12, %ymm12	# MEM[(const __m256i * {ref-all})curr_txt_238 + 288B], tmp8075, _1632
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm12, 288(%r8)	# _1632, MEM[(__m256i * {ref-all})curr_out_163 + 288B]
.L13:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$49, %ymm4, %ymm0, %ymm0	#, _1543, _1544, tmp8077
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	256(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 256B], tmp8077, _1637
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 256(%r8)	# _1637, MEM[(__m256i * {ref-all})curr_out_163 + 256B]
.L14:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:880:   return (__m256i)__builtin_ia32_punpckhqdq256 ((__v4di)__A, (__v4di)__B);
	vpunpckhqdq	%ymm5, %ymm8, %ymm5	# tmp8049, tmp8048, tmp8079
	vpunpckhqdq	%ymm14, %ymm9, %ymm9	# tmp8051, tmp8050, tmp8080
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm9, %ymm5, %ymm5	#, tmp8080, tmp8079, tmp8081
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	224(%rax), %ymm5, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 224B], tmp8081, _1642
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 224(%r8)	# _1642, MEM[(__m256i * {ref-all})curr_out_163 + 224B]
.L15:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	872(%rsp), %ymm4	# %sfp, _1538
	vperm2i128	$32, 904(%rsp), %ymm4, %ymm0	#, %sfp, _1538, tmp8083
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	192(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 192B], tmp8083, _1647
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 192(%r8)	# _1647, MEM[(__m256i * {ref-all})curr_out_163 + 192B]
.L16:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm10, %ymm3, %ymm0	#, _1499, _1500, tmp8085
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	160(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 160B], tmp8085, _1652
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 160(%r8)	# _1652, MEM[(__m256i * {ref-all})curr_out_163 + 160B]
.L17:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vmovdqa	936(%rsp), %ymm4	# %sfp, _1540
	vperm2i128	$32, 1000(%rsp), %ymm4, %ymm0	#, %sfp, _1540, tmp8087
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	128(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 128B], tmp8087, _1657
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 128(%r8)	# _1657, MEM[(__m256i * {ref-all})curr_out_163 + 128B]
.L18:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm15, %ymm6, %ymm6	#, _1501, _1502, tmp8089
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	96(%rax), %ymm6, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 96B], tmp8089, _1662
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 96(%r8)	# _1662, MEM[(__m256i * {ref-all})curr_out_163 + 96B]
.L19:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, 1096(%rsp), %ymm11, %ymm11	#, %sfp, _1542, tmp8091
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	64(%rax), %ymm11, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 64B], tmp8091, _1667
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 64(%r8)	# _1667, MEM[(__m256i * {ref-all})curr_out_163 + 64B]
.L20:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:1086:   return (__m256i) __builtin_ia32_permti256 ((__v4di)__X, (__v4di)__Y, __M);
	vperm2i128	$32, %ymm7, %ymm1, %ymm0	#, _1503, _1504, tmp8093
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	32(%rax), %ymm0, %ymm0	# MEM[(const __m256i * {ref-all})curr_txt_238 + 32B], tmp8093, _1672
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm0, 32(%r8)	# _1672, MEM[(__m256i * {ref-all})curr_out_163 + 32B]
.L5:
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avx2intrin.h:915:   return (__m256i) ((__v4du)__A ^ (__v4du)__B);
	vpxor	(%rax), %ymm2, %ymm2	# *curr_txt_238, _1536, _1677
# /usr/lib/gcc/x86_64-linux-gnu/15/include/avxintrin.h:867:   *__P = __A;
	vmovdqa	%ymm2, (%r8)	# _1677, *curr_out_163
.L23:
	vzeroupper
# src/chacha/Aligned_8.c:679: }
	leave	
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
.L21:
	.cfi_restore_state
# src/chacha/Aligned_8.c:54:     for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {
	vmovdqa	.LC1(%rip), %ymm4	#, _704
	vmovdqa	%ymm4, 1128(%rsp)	# _704, %sfp
# src/chacha/Aligned_8.c:31:     __m256i x12_base = _mm256_setr_epi32(1, 2, 3, 4, 5, 6, 7, 8);
	vmovdqa	.LC0(%rip), %ymm4	#, x12_base
	vmovdqa	%ymm4, 1160(%rsp)	# x12_base, %sfp
	jmp	.L2	#
	.cfi_endproc
.LFE7284:
	.size	chacha20_aligned8, .-chacha20_aligned8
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
