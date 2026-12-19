	.file	"main.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/logoz/Documents/Strata/Workspace/temp_stat" "main.c"
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "\320\232\320\276\320\275\321\201\320\276\320\273\321\214\320\275\320\276\320\265 \320\277\321\200\320\270\320\273\320\276\320\266\320\265\320\275\320\270\320\265 \"\320\241\321\202\320\260\321\202\320\270\321\201\321\202\320\270\320\272\320\260 \321\202\320\265\320\274\320\277\320\265\321\200\320\260\321\202\321\203\321\200\321\213\":\0"
	.align 8
.LC1:
	.ascii "\320\276\320\261\321\200\320\260\320\261\320\276\321\202\320\272\320\260 csv-\321\204\320\260\320\271\320\273\320\260 \320\277\320\276\320\272\320\260\320\267\320\260\320\275\320\270\320\271 \320\264\320\260\321\202\321\207\320\270\320\272\320\260 \321\202\320\265\320\274\320\277\320\265\321\200\320\260\321\202\321\203\321\200\321\213.\0"
	.align 8
.LC2:
	.ascii "\320\222\320\262\320\265\320\264\320\270\321\202\320\265 \320\272\320\273\321\216\321\207 \"-h\" \320\264\320\273\321\217 \320\277\320\276\320\273\321\203\321\207\320\265\320\275\320\270\321\217 \321\201\320\277\320\270\321\201\320\272\320\260 \320\264\320\276\321\201\321\202\321\203\320\277\320\275\321\213\321\205 \320\272\320\273\321\216\321\207\320\265\320\271\0"
	.align 8
.LC3:
	.ascii "\320\270 \320\270\320\275\321\201\321\202\321\200\321\203\320\272\321\206\320\270\320\271 \320\277\320\276 \320\267\320\260\320\277\321\203\321\201\320\272\321\203.\0"
.LC4:
	.ascii "-h\0"
.LC5:
	.ascii "-f\0"
	.align 8
.LC6:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\277\320\276\321\201\320\273\320\265 \320\272\320\273\321\216\321\207\320\260 -f \320\275\320\265 \321\203\320\272\320\260\320\267\320\260\320\275\320\276 \320\270\320\274\321\217 \321\204\320\260\320\271\320\273\320\260\12\0"
.LC7:
	.ascii "-m\0"
	.align 8
.LC8:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\277\320\276\321\201\320\273\320\265 \320\272\320\273\321\216\321\207\320\260 -m \320\275\320\265 \321\203\320\272\320\260\320\267\320\260\320\275 \320\275\320\276\320\274\320\265\321\200 \320\274\320\265\321\201\321\217\321\206\320\260\12\0"
	.align 8
.LC9:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\275\320\276\320\274\320\265\321\200 \320\274\320\265\321\201\321\217\321\206\320\260 \"%s\" \320\264\320\276\320\273\320\266\320\265\320\275 \320\261\321\213\321\202\321\214 \321\206\320\265\320\273\321\213\320\274 \321\207\320\270\321\201\320\273\320\276\320\274 \320\276\321\202 1 \320\264\320\276 12\12\0"
	.align 8
.LC10:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\275\320\265\320\270\320\267\320\262\320\265\321\201\321\202\320\275\321\213\320\271 \320\272\320\273\321\216\321\207 \"%s\"\12\0"
	.align 8
.LC11:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\275\320\265 \320\267\320\260\320\264\320\260\320\275 \320\262\321\205\320\276\320\264\320\275\320\276\320\271 \321\204\320\260\320\271\320\273 (\320\272\320\273\321\216\321\207 -f)\12\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB6002:
	.file 1 "main.c"
	.loc 1 12 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$120, %rsp
	.seh_stackalloc	120
	.cfi_def_cfa_offset 144
	leaq	112(%rsp), %rbp
	.seh_setframe	%rbp, 112
	.cfi_def_cfa 6, 32
	.seh_endprologue
	movl	%ecx, 32(%rbp)
	movq	%rdx, 40(%rbp)
	.loc 1 12 1
	call	__main
	.loc 1 13 17
	movq	$0, -8(%rbp)
	.loc 1 14 9
	movl	$0, -12(%rbp)
	.loc 1 16 18
	movq	$0, -32(%rbp)
	.loc 1 17 12
	movq	$0, -40(%rbp)
	.loc 1 18 16
	movq	$0, -48(%rbp)
	.loc 1 19 12
	movq	$0, -56(%rbp)
	.loc 1 24 5
	movl	$65001, %ecx
	movq	__imp_SetConsoleOutputCP(%rip), %rax
	call	*%rax
.LVL0:
	.loc 1 27 8
	cmpl	$1, 32(%rbp)
	jg	.L2
	.loc 1 28 9
	leaq	.LC0(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 29 9
	leaq	.LC1(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 30 9
	leaq	.LC2(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 31 9
	leaq	.LC3(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 32 16
	movl	$0, %eax
	jmp	.L15
.L2:
	.loc 1 35 12
	movl	$1, -16(%rbp)
	.loc 1 35 5
	jmp	.L4
.L12:
	.loc 1 36 24
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 36 13
	movq	(%rax), %rax
	leaq	.LC4(%rip), %rdx
	movq	%rax, %rcx
	call	strcmp
	.loc 1 36 12 discriminator 1
	testl	%eax, %eax
	jne	.L5
	.loc 1 37 13
	movq	40(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	temp_print_help
	.loc 1 38 20
	movl	$0, %eax
	jmp	.L15
.L5:
	.loc 1 39 31
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 39 20
	movq	(%rax), %rax
	leaq	.LC5(%rip), %rdx
	movq	%rax, %rcx
	call	strcmp
	.loc 1 39 19 discriminator 1
	testl	%eax, %eax
	jne	.L6
	.loc 1 40 19
	movl	-16(%rbp), %eax
	addl	$1, %eax
	.loc 1 40 16
	cmpl	%eax, 32(%rbp)
	jg	.L7
	.loc 1 41 25
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL1:
	movq	%rax, %rdx
	.loc 1 41 17 discriminator 1
	leaq	.LC6(%rip), %rax
	movq	%rdx, %r9
	movl	$77, %r8d
	movl	$1, %edx
	movq	%rax, %rcx
	call	fwrite
	.loc 1 42 24
	movl	$1, %eax
	jmp	.L15
.L7:
	.loc 1 44 22
	addl	$1, -16(%rbp)
	.loc 1 44 29
	movl	-16(%rbp), %eax
	cltq
	.loc 1 44 28
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 44 22
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	jmp	.L8
.L6:
	.loc 1 45 31
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 45 20
	movq	(%rax), %rax
	leaq	.LC7(%rip), %rdx
	movq	%rax, %rcx
	call	strcmp
	.loc 1 45 19 discriminator 1
	testl	%eax, %eax
	jne	.L9
	.loc 1 46 19
	movl	-16(%rbp), %eax
	addl	$1, %eax
	.loc 1 46 16
	cmpl	%eax, 32(%rbp)
	jg	.L10
	.loc 1 47 25
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL2:
	movq	%rax, %rdx
	.loc 1 47 17 discriminator 1
	leaq	.LC8(%rip), %rax
	movq	%rdx, %r9
	movl	$81, %r8d
	movl	$1, %edx
	movq	%rax, %rcx
	call	fwrite
	.loc 1 48 24
	movl	$1, %eax
	jmp	.L15
.L10:
	.loc 1 50 14
	addl	$1, -16(%rbp)
	.loc 1 51 30
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 51 21
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	atoi
	movl	%eax, -12(%rbp)
	.loc 1 52 16
	cmpl	$0, -12(%rbp)
	jle	.L11
	.loc 1 52 27 discriminator 1
	cmpl	$12, -12(%rbp)
	jg	.L11
	.loc 1 52 48 discriminator 2
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	.loc 1 52 51 discriminator 2
	movzbl	(%rax), %eax
	.loc 1 52 41 discriminator 2
	testb	%al, %al
	jne	.L8
.L11:
	.loc 1 55 29
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 53 17
	movq	(%rax), %rbx
	.loc 1 53 25
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL3:
	movq	%rax, %rcx
	.loc 1 53 17 discriminator 1
	leaq	.LC9(%rip), %rax
	movq	%rbx, %r8
	movq	%rax, %rdx
	call	fprintf
	.loc 1 56 24
	movl	$1, %eax
	jmp	.L15
.L9:
	.loc 1 60 83
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	40(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 59 13
	movq	(%rax), %rbx
	.loc 1 59 21
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL4:
	movq	%rax, %rcx
	.loc 1 59 13 discriminator 1
	leaq	.LC10(%rip), %rax
	movq	%rbx, %r8
	movq	%rax, %rdx
	call	fprintf
	.loc 1 61 13
	movq	40(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	temp_print_help
	.loc 1 62 20
	movl	$1, %eax
	jmp	.L15
.L8:
	.loc 1 35 28 discriminator 1
	addl	$1, -16(%rbp)
.L4:
	.loc 1 35 19 discriminator 2
	movl	-16(%rbp), %eax
	cmpl	32(%rbp), %eax
	jl	.L12
	.loc 1 66 8
	cmpq	$0, -8(%rbp)
	jne	.L13
	.loc 1 67 17
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL5:
	movq	%rax, %rdx
	.loc 1 67 9 discriminator 1
	leaq	.LC11(%rip), %rax
	movq	%rdx, %r9
	movl	$68, %r8d
	movl	$1, %edx
	movq	%rax, %rcx
	call	fwrite
	.loc 1 68 9
	movq	40(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	temp_print_help
	.loc 1 69 16
	movl	$1, %eax
	jmp	.L15
.L13:
	.loc 1 72 14
	leaq	-48(%rbp), %r9
	leaq	-40(%rbp), %r8
	leaq	-32(%rbp), %rdx
	movq	-8(%rbp), %rax
	leaq	-56(%rbp), %rcx
	movq	%rcx, 32(%rsp)
	movq	%rax, %rcx
	call	temp_load_file
	movl	%eax, -20(%rbp)
	.loc 1 73 8
	cmpl	$0, -20(%rbp)
	jns	.L14
	.loc 1 74 16
	movl	$1, %eax
	jmp	.L15
.L14:
	.loc 1 77 5
	movq	-56(%rbp), %rdx
	movq	-48(%rbp), %rax
	movl	-12(%rbp), %ecx
	movl	%ecx, %r8d
	movq	%rax, %rcx
	call	temp_print_stats
	.loc 1 79 5
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	call	free
	.loc 1 80 5
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	call	free
	.loc 1 81 12
	movl	$0, %eax
.L15:
	.loc 1 82 1
	addq	$120, %rsp
	popq	%rbx
	.cfi_restore 3
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, -104
	ret
	.cfi_endproc
.LFE6002:
	.seh_endproc
.Letext0:
	.file 2 "C:/msys64/ucrt64/include/corecrt.h"
	.file 3 "C:/msys64/ucrt64/include/stdio.h"
	.file 4 "C:/msys64/ucrt64/include/minwindef.h"
	.file 5 "temp_functions.h"
	.file 6 "C:/msys64/ucrt64/include/stdlib.h"
	.file 7 "C:/msys64/ucrt64/include/string.h"
	.file 8 "C:/msys64/ucrt64/include/consoleapi2.h"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0x52e
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0xe
	.ascii "GNU C99 16.1.0 -mtune=generic -march=nocona -g -std=c99\0"
	.byte	0xc
	.secrel32	.LASF0
	.secrel32	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.secrel32	.Ldebug_line0
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.ascii "char\0"
	.uleb128 0x9
	.long	0x62
	.uleb128 0x6
	.ascii "size_t\0"
	.byte	0x2
	.byte	0x23
	.byte	0x2a
	.long	0x7e
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.ascii "long long unsigned int\0"
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.ascii "long long int\0"
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.ascii "short unsigned int\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.ascii "int\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.ascii "long int\0"
	.uleb128 0xf
	.ascii "_iobuf\0"
	.byte	0x8
	.byte	0x3
	.byte	0x21
	.byte	0xa
	.long	0xf9
	.uleb128 0x3
	.ascii "_Placeholder\0"
	.byte	0x3
	.byte	0x23
	.byte	0xb
	.long	0xf9
	.byte	0
	.byte	0
	.uleb128 0x10
	.byte	0x8
	.uleb128 0x6
	.ascii "FILE\0"
	.byte	0x3
	.byte	0x2f
	.byte	0x19
	.long	0xd2
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.ascii "unsigned char\0"
	.uleb128 0x1
	.byte	0x8
	.byte	0x4
	.ascii "double\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x4
	.ascii "float\0"
	.uleb128 0x1
	.byte	0x10
	.byte	0x4
	.ascii "long double\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.ascii "unsigned int\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.ascii "long unsigned int\0"
	.uleb128 0x4
	.long	0x62
	.uleb128 0x6
	.ascii "WINBOOL\0"
	.byte	0x4
	.byte	0x7f
	.byte	0xd
	.long	0xbf
	.uleb128 0x6
	.ascii "UINT\0"
	.byte	0x4
	.byte	0x9f
	.byte	0x18
	.long	0x13b
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.ascii "signed char\0"
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.ascii "short int\0"
	.uleb128 0x1
	.byte	0x4
	.byte	0x4
	.ascii "float\0"
	.uleb128 0x1
	.byte	0x8
	.byte	0x4
	.ascii "double\0"
	.uleb128 0x1
	.byte	0x2
	.byte	0x4
	.ascii "_Float16\0"
	.uleb128 0x1
	.byte	0x2
	.byte	0x4
	.ascii "__bf16\0"
	.uleb128 0x4
	.long	0x160
	.uleb128 0xa
	.byte	0x18
	.byte	0x7
	.long	0x231
	.uleb128 0x3
	.ascii "year\0"
	.byte	0x5
	.byte	0x8
	.byte	0x9
	.long	0xbf
	.byte	0
	.uleb128 0x3
	.ascii "month\0"
	.byte	0x5
	.byte	0x9
	.byte	0x9
	.long	0xbf
	.byte	0x4
	.uleb128 0x3
	.ascii "day\0"
	.byte	0x5
	.byte	0xa
	.byte	0x9
	.long	0xbf
	.byte	0x8
	.uleb128 0x3
	.ascii "hour\0"
	.byte	0x5
	.byte	0xb
	.byte	0x9
	.long	0xbf
	.byte	0xc
	.uleb128 0x3
	.ascii "minute\0"
	.byte	0x5
	.byte	0xc
	.byte	0x9
	.long	0xbf
	.byte	0x10
	.uleb128 0x3
	.ascii "temperature\0"
	.byte	0x5
	.byte	0xd
	.byte	0x9
	.long	0xbf
	.byte	0x14
	.byte	0
	.uleb128 0x6
	.ascii "TempReading\0"
	.byte	0x5
	.byte	0xe
	.byte	0x3
	.long	0x1cc
	.uleb128 0xa
	.byte	0x1c
	.byte	0x11
	.long	0x2b4
	.uleb128 0x3
	.ascii "year\0"
	.byte	0x5
	.byte	0x12
	.byte	0x9
	.long	0xbf
	.byte	0
	.uleb128 0x3
	.ascii "month\0"
	.byte	0x5
	.byte	0x13
	.byte	0x9
	.long	0xbf
	.byte	0x4
	.uleb128 0x3
	.ascii "sum\0"
	.byte	0x5
	.byte	0x14
	.byte	0xa
	.long	0xc6
	.byte	0x8
	.uleb128 0x3
	.ascii "count\0"
	.byte	0x5
	.byte	0x15
	.byte	0x9
	.long	0xbf
	.byte	0xc
	.uleb128 0x3
	.ascii "errors\0"
	.byte	0x5
	.byte	0x16
	.byte	0x9
	.long	0xbf
	.byte	0x10
	.uleb128 0x3
	.ascii "min_t\0"
	.byte	0x5
	.byte	0x17
	.byte	0x9
	.long	0xbf
	.byte	0x14
	.uleb128 0x3
	.ascii "max_t\0"
	.byte	0x5
	.byte	0x18
	.byte	0x9
	.long	0xbf
	.byte	0x18
	.byte	0
	.uleb128 0x6
	.ascii "MonthStat\0"
	.byte	0x5
	.byte	0x19
	.byte	0x3
	.long	0x245
	.uleb128 0x9
	.long	0x2b4
	.uleb128 0x11
	.ascii "free\0"
	.byte	0x6
	.word	0x1c8
	.byte	0x23
	.long	0x2df
	.uleb128 0x2
	.long	0xf9
	.byte	0
	.uleb128 0xb
	.ascii "temp_print_stats\0"
	.byte	0x3e
	.long	0x306
	.uleb128 0x2
	.long	0x306
	.uleb128 0x2
	.long	0x6f
	.uleb128 0x2
	.long	0xbf
	.byte	0
	.uleb128 0x4
	.long	0x2c6
	.uleb128 0x8
	.ascii "temp_load_file\0"
	.byte	0x5
	.byte	0x33
	.byte	0x5
	.long	0xbf
	.long	0x340
	.uleb128 0x2
	.long	0x340
	.uleb128 0x2
	.long	0x345
	.uleb128 0x2
	.long	0x34f
	.uleb128 0x2
	.long	0x354
	.uleb128 0x2
	.long	0x34f
	.byte	0
	.uleb128 0x4
	.long	0x6a
	.uleb128 0x4
	.long	0x34a
	.uleb128 0x4
	.long	0x231
	.uleb128 0x4
	.long	0x6f
	.uleb128 0x4
	.long	0x359
	.uleb128 0x4
	.long	0x2b4
	.uleb128 0xc
	.ascii "fprintf\0"
	.byte	0x3
	.word	0x1c0
	.long	0xbf
	.long	0x37e
	.uleb128 0x2
	.long	0x37e
	.uleb128 0x2
	.long	0x340
	.uleb128 0x12
	.byte	0
	.uleb128 0x4
	.long	0xfb
	.uleb128 0xc
	.ascii "atoi\0"
	.byte	0x6
	.word	0x140
	.long	0xbf
	.long	0x39a
	.uleb128 0x2
	.long	0x340
	.byte	0
	.uleb128 0x8
	.ascii "__acrt_iob_func\0"
	.byte	0x3
	.byte	0x65
	.byte	0x42
	.long	0x37e
	.long	0x3bc
	.uleb128 0x2
	.long	0x13b
	.byte	0
	.uleb128 0xb
	.ascii "temp_print_help\0"
	.byte	0x41
	.long	0x3d8
	.uleb128 0x2
	.long	0x340
	.byte	0
	.uleb128 0x8
	.ascii "strcmp\0"
	.byte	0x7
	.byte	0x25
	.byte	0x22
	.long	0xbf
	.long	0x3f6
	.uleb128 0x2
	.long	0x340
	.uleb128 0x2
	.long	0x340
	.byte	0
	.uleb128 0x8
	.ascii "SetConsoleOutputCP\0"
	.byte	0x8
	.byte	0x36
	.byte	0x41
	.long	0x165
	.long	0x41b
	.uleb128 0x2
	.long	0x175
	.byte	0
	.uleb128 0x13
	.ascii "main\0"
	.byte	0x1
	.byte	0xb
	.byte	0x5
	.long	0xbf
	.quad	.LFB6002
	.quad	.LFE6002-.LFB6002
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xd
	.ascii "argc\0"
	.byte	0xe
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0xd
	.ascii "argv\0"
	.byte	0x1a
	.long	0x1c7
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x5
	.ascii "filename\0"
	.byte	0xd
	.byte	0x11
	.long	0x340
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x5
	.ascii "month\0"
	.byte	0xe
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.uleb128 0x5
	.ascii "i\0"
	.byte	0xf
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x5
	.ascii "readings\0"
	.byte	0x10
	.byte	0x12
	.long	0x34a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x5
	.ascii "count\0"
	.byte	0x11
	.byte	0xc
	.long	0x6f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x5
	.ascii "stats\0"
	.byte	0x12
	.byte	0x10
	.long	0x359
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x5
	.ascii "stats_count\0"
	.byte	0x13
	.byte	0xc
	.long	0x6f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x5
	.ascii "loaded\0"
	.byte	0x14
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0x7
	.quad	.LVL0
	.long	0x3f6
	.uleb128 0x7
	.quad	.LVL1
	.long	0x39a
	.uleb128 0x7
	.quad	.LVL2
	.long	0x39a
	.uleb128 0x7
	.quad	.LVL3
	.long	0x39a
	.uleb128 0x7
	.quad	.LVL4
	.long	0x39a
	.uleb128 0x7
	.quad	.LVL5
	.long	0x39a
	.byte	0
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 34
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 11
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0x8
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"dr"
	.long	0x2c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
	.section	.debug_line_str,"dr"
.LASF1:
	.ascii "C:\\Users\\logoz\\Documents\\Strata\\Workspace\\temp_stat\0"
.LASF0:
	.ascii "main.c\0"
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev5, Built by MSYS2 project) 16.1.0"
	.def	puts;	.scl	2;	.type	32;	.endef
	.def	strcmp;	.scl	2;	.type	32;	.endef
	.def	temp_print_help;	.scl	2;	.type	32;	.endef
	.def	fwrite;	.scl	2;	.type	32;	.endef
	.def	atoi;	.scl	2;	.type	32;	.endef
	.def	fprintf;	.scl	2;	.type	32;	.endef
	.def	temp_load_file;	.scl	2;	.type	32;	.endef
	.def	temp_print_stats;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
