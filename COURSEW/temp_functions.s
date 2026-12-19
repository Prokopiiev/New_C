	.file	"temp_functions.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/logoz/Documents/Strata/Workspace/temp_stat" "temp_functions.c"
	.def	is_exact_digits;	.scl	3;	.type	32;	.endef
	.seh_proc	is_exact_digits
is_exact_digits:
.LFB114:
	.file 1 "temp_functions.c"
	.loc 1 17 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	.loc 1 20 9
	movq	16(%rbp), %rax
	movq	%rax, %rcx
	call	strlen
	.loc 1 20 8 discriminator 1
	cmpq	%rax, 24(%rbp)
	je	.L2
	.loc 1 21 16
	movl	$0, %eax
	jmp	.L3
.L2:
	.loc 1 23 12
	movq	$0, -8(%rbp)
	.loc 1 23 5
	jmp	.L4
.L6:
	.loc 1 24 38
	movq	16(%rbp), %rdx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	.loc 1 24 14
	movzbl	%al, %eax
	.loc 1 24 13
	subl	$48, %eax
	.loc 1 24 12
	cmpl	$9, %eax
	jbe	.L5
	.loc 1 25 20
	movl	$0, %eax
	jmp	.L3
.L5:
	.loc 1 23 25 discriminator 1
	addq	$1, -8(%rbp)
.L4:
	.loc 1 23 19 discriminator 2
	movq	-8(%rbp), %rax
	cmpq	24(%rbp), %rax
	jb	.L6
	.loc 1 28 12
	movl	$1, %eax
.L3:
	.loc 1 29 1
	addq	$48, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE114:
	.seh_endproc
	.def	rtrim;	.scl	3;	.type	32;	.endef
	.seh_proc	rtrim
rtrim:
.LFB115:
	.loc 1 33 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	.loc 1 34 18
	movq	16(%rbp), %rax
	movq	%rax, %rcx
	call	strlen
	movq	%rax, -8(%rbp)
	.loc 1 36 11
	jmp	.L8
.L10:
	.loc 1 38 18
	subq	$1, -8(%rbp)
	.loc 1 38 10
	movq	16(%rbp), %rdx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 38 18
	movb	$0, (%rax)
.L8:
	.loc 1 36 20 discriminator 1
	cmpq	$0, -8(%rbp)
	je	.L11
	.loc 1 37 42
	movq	-8(%rbp), %rax
	leaq	-1(%rax), %rdx
	.loc 1 37 37
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	.loc 1 37 13
	movzbl	%al, %eax
	movl	%eax, %ecx
	movq	__imp_isspace(%rip), %rax
	call	*%rax
.LVL0:
	.loc 1 36 20 discriminator 2
	testl	%eax, %eax
	jne	.L10
	.loc 1 37 57 discriminator 1
	movq	-8(%rbp), %rax
	leaq	-1(%rax), %rdx
	.loc 1 37 52 discriminator 1
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	.loc 1 37 48 discriminator 1
	cmpb	$13, %al
	je	.L10
.L11:
	.loc 1 40 1
	nop
	addq	$48, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE115:
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii ";\0"
	.text
	.def	split_fields;	.scl	3;	.type	32;	.endef
	.seh_proc	split_fields
split_fields:
.LFB116:
	.loc 1 49 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	movq	%r8, 32(%rbp)
	movl	%r9d, 40(%rbp)
	.loc 1 50 11
	movq	$0, -24(%rbp)
	.loc 1 52 9
	movl	$0, -4(%rbp)
	.loc 1 54 9
	movq	16(%rbp), %rax
	movq	%rax, %rcx
	call	strlen
	.loc 1 54 8 discriminator 1
	cmpq	$255, %rax
	jbe	.L13
	.loc 1 55 16
	movl	$-1, %eax
	jmp	.L20
.L13:
	.loc 1 57 5
	movq	16(%rbp), %rdx
	movq	24(%rbp), %rax
	movq	%rax, %rcx
	call	strcpy
	.loc 1 58 5
	movq	24(%rbp), %rax
	movq	%rax, %rcx
	call	rtrim
	.loc 1 60 11
	leaq	-24(%rbp), %rcx
	leaq	.LC0(%rip), %rdx
	movq	24(%rbp), %rax
	movq	%rcx, %r8
	movq	%rax, %rcx
	call	strtok_r
	movq	%rax, -16(%rbp)
	.loc 1 61 8
	cmpq	$0, -16(%rbp)
	jne	.L15
	.loc 1 62 16
	movl	$-1, %eax
	jmp	.L20
.L15:
	.loc 1 64 13
	movl	-4(%rbp), %eax
	leal	1(%rax), %edx
	movl	%edx, -4(%rbp)
	cltq
	.loc 1 64 11
	leaq	0(,%rax,8), %rdx
	movq	32(%rbp), %rax
	addq	%rax, %rdx
	.loc 1 64 17
	movq	-16(%rbp), %rax
	movq	%rax, (%rdx)
	.loc 1 65 11
	jmp	.L16
.L19:
	.loc 1 66 15
	leaq	-24(%rbp), %rdx
	leaq	.LC0(%rip), %rax
	movq	%rdx, %r8
	movq	%rax, %rdx
	movl	$0, %ecx
	call	strtok_r
	movq	%rax, -16(%rbp)
	.loc 1 67 12
	cmpq	$0, -16(%rbp)
	je	.L21
	.loc 1 70 17
	movl	-4(%rbp), %eax
	leal	1(%rax), %edx
	movl	%edx, -4(%rbp)
	cltq
	.loc 1 70 15
	leaq	0(,%rax,8), %rdx
	movq	32(%rbp), %rax
	addq	%rax, %rdx
	.loc 1 70 21
	movq	-16(%rbp), %rax
	movq	%rax, (%rdx)
.L16:
	.loc 1 65 14 discriminator 1
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jl	.L19
	jmp	.L18
.L21:
	.loc 1 68 13
	nop
.L18:
	.loc 1 72 12
	movl	-4(%rbp), %eax
.L20:
	.loc 1 73 1
	addq	$64, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE116:
	.seh_endproc
	.globl	temp_parse_line
	.def	temp_parse_line;	.scl	2;	.type	32;	.endef
	.seh_proc	temp_parse_line
temp_parse_line:
.LFB117:
	.loc 1 76 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	subq	$400, %rsp
	.seh_stackalloc	400
	.cfi_def_cfa_offset 416
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.cfi_def_cfa 6, 288
	.seh_endprologue
	movq	%rcx, 288(%rbp)
	movq	%rdx, 296(%rbp)
	.loc 1 82 15
	movq	$0, -32(%rbp)
	.loc 1 83 15
	leaq	-80(%rbp), %rcx
	leaq	-16(%rbp), %rdx
	movq	288(%rbp), %rax
	movl	$7, %r9d
	movq	%rcx, %r8
	movq	%rax, %rcx
	call	split_fields
	movl	%eax, 268(%rbp)
	.loc 1 84 8
	cmpl	$5, 268(%rbp)
	jg	.L23
	.loc 1 85 16
	movl	$-1, %eax
	jmp	.L42
.L23:
	.loc 1 87 15
	movq	-32(%rbp), %rax
	.loc 1 87 8
	testq	%rax, %rax
	je	.L25
	.loc 1 88 16
	movl	$-1, %eax
	jmp	.L42
.L25:
	.loc 1 92 32
	movq	-80(%rbp), %rax
	.loc 1 92 10
	movl	$4, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 92 8 discriminator 1
	testl	%eax, %eax
	jne	.L26
	.loc 1 93 16
	movl	$-1, %eax
	jmp	.L42
.L26:
	.loc 1 95 23
	movq	-80(%rbp), %rax
	.loc 1 95 12
	movq	%rax, %rcx
	call	atoi
	movl	%eax, 264(%rbp)
	.loc 1 98 32
	movq	-72(%rbp), %rax
	.loc 1 98 10
	movl	$2, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 98 8 discriminator 1
	testl	%eax, %eax
	jne	.L27
	.loc 1 99 16
	movl	$-1, %eax
	jmp	.L42
.L27:
	.loc 1 101 24
	movq	-72(%rbp), %rax
	.loc 1 101 13
	movq	%rax, %rcx
	call	atoi
	movl	%eax, 260(%rbp)
	.loc 1 102 8
	cmpl	$0, 260(%rbp)
	jle	.L28
	.loc 1 102 19 discriminator 1
	cmpl	$12, 260(%rbp)
	jle	.L29
.L28:
	.loc 1 103 16
	movl	$-1, %eax
	jmp	.L42
.L29:
	.loc 1 107 32
	movq	-64(%rbp), %rax
	.loc 1 107 10
	movl	$2, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 107 8 discriminator 1
	testl	%eax, %eax
	jne	.L30
	.loc 1 108 16
	movl	$-1, %eax
	jmp	.L42
.L30:
	.loc 1 110 22
	movq	-64(%rbp), %rax
	.loc 1 110 11
	movq	%rax, %rcx
	call	atoi
	movl	%eax, 256(%rbp)
	.loc 1 111 8
	cmpl	$0, 256(%rbp)
	jle	.L31
	.loc 1 111 17 discriminator 1
	cmpl	$31, 256(%rbp)
	jle	.L32
.L31:
	.loc 1 112 16
	movl	$-1, %eax
	jmp	.L42
.L32:
	.loc 1 116 32
	movq	-56(%rbp), %rax
	.loc 1 116 10
	movl	$2, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 116 8 discriminator 1
	testl	%eax, %eax
	jne	.L33
	.loc 1 117 16
	movl	$-1, %eax
	jmp	.L42
.L33:
	.loc 1 119 23
	movq	-56(%rbp), %rax
	.loc 1 119 12
	movq	%rax, %rcx
	call	atoi
	movl	%eax, 252(%rbp)
	.loc 1 120 8
	cmpl	$23, 252(%rbp)
	jle	.L34
	.loc 1 121 16
	movl	$-1, %eax
	jmp	.L42
.L34:
	.loc 1 125 32
	movq	-48(%rbp), %rax
	.loc 1 125 10
	movl	$2, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 125 8 discriminator 1
	testl	%eax, %eax
	jne	.L35
	.loc 1 126 16
	movl	$-1, %eax
	jmp	.L42
.L35:
	.loc 1 128 25
	movq	-48(%rbp), %rax
	.loc 1 128 14
	movq	%rax, %rcx
	call	atoi
	movl	%eax, 248(%rbp)
	.loc 1 129 8
	cmpl	$59, 248(%rbp)
	jle	.L36
	.loc 1 130 16
	movl	$-1, %eax
	jmp	.L42
.L36:
.LBB2:
	.loc 1 135 15
	movq	$0, -88(%rbp)
	.loc 1 138 30
	movq	-40(%rbp), %rax
	.loc 1 138 17
	leaq	-88(%rbp), %rdx
	movl	$10, %r8d
	movq	%rax, %rcx
	call	strtol
	movl	%eax, 244(%rbp)
	.loc 1 139 26
	movq	-40(%rbp), %rdx
	.loc 1 139 17
	movq	-88(%rbp), %rax
	.loc 1 139 12
	cmpq	%rax, %rdx
	je	.L37
	.loc 1 139 33 discriminator 1
	movq	-88(%rbp), %rax
	movzbl	(%rax), %eax
	.loc 1 139 30 discriminator 1
	testb	%al, %al
	je	.L38
.L37:
	.loc 1 140 20
	movl	$-1, %eax
	jmp	.L42
.L38:
	.loc 1 142 12
	cmpl	$-99, 244(%rbp)
	jl	.L40
	.loc 1 142 25 discriminator 1
	cmpl	$99, 244(%rbp)
	jle	.L41
.L40:
	.loc 1 143 20
	movl	$-1, %eax
	jmp	.L42
.L41:
	.loc 1 145 21
	movl	244(%rbp), %eax
	movl	%eax, 240(%rbp)
.LBE2:
	.loc 1 148 15
	movq	296(%rbp), %rax
	movl	264(%rbp), %edx
	movl	%edx, (%rax)
	.loc 1 149 16
	movq	296(%rbp), %rax
	movl	260(%rbp), %edx
	movl	%edx, 4(%rax)
	.loc 1 150 14
	movq	296(%rbp), %rax
	movl	256(%rbp), %edx
	movl	%edx, 8(%rax)
	.loc 1 151 15
	movq	296(%rbp), %rax
	movl	252(%rbp), %edx
	movl	%edx, 12(%rax)
	.loc 1 152 17
	movq	296(%rbp), %rax
	movl	248(%rbp), %edx
	movl	%edx, 16(%rax)
	.loc 1 153 22
	movq	296(%rbp), %rax
	movl	240(%rbp), %edx
	movl	%edx, 20(%rax)
	.loc 1 154 12
	movl	$0, %eax
.L42:
	.loc 1 155 1
	addq	$400, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, -392
	ret
	.cfi_endproc
.LFE117:
	.seh_endproc
	.globl	temp_extract_ym
	.def	temp_extract_ym;	.scl	2;	.type	32;	.endef
	.seh_proc	temp_extract_ym
temp_extract_ym:
.LFB118:
	.loc 1 158 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	subq	$352, %rsp
	.seh_stackalloc	352
	.cfi_def_cfa_offset 368
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.cfi_def_cfa 6, 240
	.seh_endprologue
	movq	%rcx, 240(%rbp)
	movq	%rdx, 248(%rbp)
	movq	%r8, 256(%rbp)
	.loc 1 163 15
	leaq	-96(%rbp), %rcx
	leaq	-48(%rbp), %rdx
	movq	240(%rbp), %rax
	movl	$2, %r9d
	movq	%rcx, %r8
	movq	%rax, %rcx
	call	split_fields
	movl	%eax, 220(%rbp)
	.loc 1 164 8
	cmpl	$1, 220(%rbp)
	jg	.L44
	.loc 1 165 16
	movl	$-1, %eax
	jmp	.L50
.L44:
	.loc 1 167 32
	movq	-96(%rbp), %rax
	.loc 1 167 10
	movl	$4, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 167 8 discriminator 1
	testl	%eax, %eax
	jne	.L46
	.loc 1 168 16
	movl	$-1, %eax
	jmp	.L50
.L46:
	.loc 1 170 32
	movq	-88(%rbp), %rax
	.loc 1 170 10
	movl	$2, %edx
	movq	%rax, %rcx
	call	is_exact_digits
	.loc 1 170 8 discriminator 1
	testl	%eax, %eax
	jne	.L47
	.loc 1 171 16
	movl	$-1, %eax
	jmp	.L50
.L47:
	.loc 1 173 24
	movq	-96(%rbp), %rax
	.loc 1 173 13
	movq	%rax, %rcx
	call	atoi
	.loc 1 173 11 discriminator 1
	movq	248(%rbp), %rdx
	movl	%eax, (%rdx)
	.loc 1 174 25
	movq	-88(%rbp), %rax
	.loc 1 174 14
	movq	%rax, %rcx
	call	atoi
	.loc 1 174 12 discriminator 1
	movq	256(%rbp), %rdx
	movl	%eax, (%rdx)
	.loc 1 175 9
	movq	256(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 175 8
	testl	%eax, %eax
	jle	.L48
	.loc 1 175 23 discriminator 1
	movq	256(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 175 20 discriminator 1
	cmpl	$12, %eax
	jle	.L49
.L48:
	.loc 1 176 16
	movl	$-1, %eax
	jmp	.L50
.L49:
	.loc 1 178 12
	movl	$0, %eax
.L50:
	.loc 1 179 1
	addq	$352, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, -344
	ret
	.cfi_endproc
.LFE118:
	.seh_endproc
	.def	find_or_add_stat;	.scl	3;	.type	32;	.endef
	.seh_proc	find_or_add_stat
find_or_add_stat:
.LFB119:
	.loc 1 184 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	movl	%r8d, 32(%rbp)
	movl	%r9d, 40(%rbp)
	.loc 1 187 12
	movq	$0, -8(%rbp)
	.loc 1 187 5
	jmp	.L52
.L55:
	.loc 1 188 14
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 188 21
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 188 24
	movl	(%rax), %eax
	.loc 1 188 12
	cmpl	%eax, 32(%rbp)
	jne	.L53
	.loc 1 188 42 discriminator 1
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 188 49 discriminator 1
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 188 52 discriminator 1
	movl	4(%rax), %eax
	.loc 1 188 38 discriminator 1
	cmpl	%eax, 40(%rbp)
	jne	.L53
	.loc 1 189 22
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 189 29
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rax
	.loc 1 189 20
	addq	%rdx, %rax
	jmp	.L54
.L53:
	.loc 1 187 30 discriminator 1
	addq	$1, -8(%rbp)
.L52:
	.loc 1 187 21 discriminator 2
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 187 19 discriminator 2
	cmpq	%rax, -8(%rbp)
	jb	.L55
.LBB3:
	.loc 1 193 46
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 193 29
	addq	$1, %rax
	imulq	$28, %rax, %rdx
	movq	16(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	realloc
	movq	%rax, -16(%rbp)
	.loc 1 195 12
	cmpq	$0, -16(%rbp)
	jne	.L56
	.loc 1 196 19
	movl	$0, %eax
	jmp	.L54
.L56:
	.loc 1 198 16
	movq	16(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, (%rax)
	.loc 1 199 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 199 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 199 17
	imulq	$28, %rax, %rax
	addq	%rax, %rdx
	.loc 1 199 31
	movl	32(%rbp), %eax
	movl	%eax, (%rdx)
	.loc 1 200 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 200 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 200 17
	imulq	$28, %rax, %rax
	addq	%rax, %rdx
	.loc 1 200 32
	movl	40(%rbp), %eax
	movl	%eax, 4(%rdx)
	.loc 1 201 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 201 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 201 17
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 201 30
	movl	$0, 8(%rax)
	.loc 1 202 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 202 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 202 17
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 202 32
	movl	$0, 12(%rax)
	.loc 1 203 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 203 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 203 17
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 203 33
	movl	$0, 16(%rax)
	.loc 1 204 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 204 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 204 17
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 204 32
	movl	$0, 20(%rax)
	.loc 1 205 10
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 205 18
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 205 17
	imulq	$28, %rax, %rax
	addq	%rdx, %rax
	.loc 1 205 32
	movl	$0, 24(%rax)
	.loc 1 206 9
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 206 16
	leaq	1(%rax), %rdx
	movq	24(%rbp), %rax
	movq	%rdx, (%rax)
	.loc 1 207 18
	movq	16(%rbp), %rax
	movq	(%rax), %rdx
	.loc 1 207 26
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	.loc 1 207 25
	imulq	$28, %rax, %rax
	.loc 1 207 33
	subq	$28, %rax
	.loc 1 207 16
	addq	%rdx, %rax
.L54:
.LBE3:
	.loc 1 209 1
	addq	$48, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE119:
	.seh_endproc
	.def	sort_stats;	.scl	3;	.type	32;	.endef
	.seh_proc	sort_stats
sort_stats:
.LFB120:
	.loc 1 213 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	.loc 1 216 12
	movq	$1, -8(%rbp)
	.loc 1 216 5
	jmp	.L58
.L62:
.LBB4:
	.loc 1 217 30
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	16(%rbp), %rax
	leaq	(%rdx,%rax), %rcx
	.loc 1 217 19
	movq	(%rcx), %rax
	movq	8(%rcx), %rdx
	movq	%rax, -48(%rbp)
	movq	%rdx, -40(%rbp)
	movq	12(%rcx), %rax
	movq	20(%rcx), %rdx
	movq	%rax, -36(%rbp)
	movq	%rdx, -28(%rbp)
	.loc 1 218 11
	movq	-8(%rbp), %rax
	movq	%rax, -16(%rbp)
	.loc 1 219 15
	jmp	.L59
.L61:
	.loc 1 223 29
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rax
	.loc 1 223 32
	leaq	-28(%rax), %rdx
	.loc 1 223 29
	movq	16(%rbp), %rax
	leaq	(%rdx,%rax), %r8
	.loc 1 223 18
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	16(%rbp), %rax
	leaq	(%rdx,%rax), %rcx
	.loc 1 223 22
	movq	(%r8), %rax
	movq	8(%r8), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	12(%r8), %rax
	movq	20(%r8), %rdx
	movq	%rax, 12(%rcx)
	movq	%rdx, 20(%rcx)
	.loc 1 224 14
	subq	$1, -16(%rbp)
.L59:
	.loc 1 219 22 discriminator 1
	cmpq	$0, -16(%rbp)
	je	.L60
	.loc 1 220 22
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rax
	.loc 1 220 25
	leaq	-28(%rax), %rdx
	.loc 1 220 22
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 220 29
	movl	(%rax), %edx
	.loc 1 220 40
	movl	-48(%rbp), %eax
	.loc 1 219 22 discriminator 2
	cmpl	%eax, %edx
	jg	.L61
	.loc 1 221 23
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rax
	.loc 1 221 26
	leaq	-28(%rax), %rdx
	.loc 1 221 23
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 221 30
	movl	(%rax), %edx
	.loc 1 221 42
	movl	-48(%rbp), %eax
	.loc 1 220 46 discriminator 1
	cmpl	%eax, %edx
	jne	.L60
	.loc 1 222 23
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rax
	.loc 1 222 26
	leaq	-28(%rax), %rdx
	.loc 1 222 23
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 222 30
	movl	4(%rax), %edx
	.loc 1 222 42
	movl	-44(%rbp), %eax
	.loc 1 221 48 discriminator 1
	cmpl	%eax, %edx
	jg	.L61
.L60:
	.loc 1 226 14
	movq	-16(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	16(%rbp), %rax
	leaq	(%rdx,%rax), %rcx
	.loc 1 226 18
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-36(%rbp), %rax
	movq	-28(%rbp), %rdx
	movq	%rax, 12(%rcx)
	movq	%rdx, 20(%rcx)
.LBE4:
	.loc 1 216 29 discriminator 1
	addq	$1, -8(%rbp)
.L58:
	.loc 1 216 19 discriminator 2
	movq	-8(%rbp), %rax
	cmpq	24(%rbp), %rax
	jb	.L62
	.loc 1 228 1
	nop
	nop
	addq	$48, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE120:
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii "r\0"
	.align 8
.LC2:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\275\320\265 \321\203\320\264\320\260\320\273\320\276\321\201\321\214 \320\276\321\202\320\272\321\200\321\213\321\202\321\214 \321\204\320\260\320\271\320\273 \"%s\"\12\0"
	.align 8
.LC3:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \321\201\321\202\321\200\320\276\320\272\320\260 %zu \321\204\320\260\320\271\320\273\320\260 \"%s\" \320\270\320\274\320\265\320\265\321\202 \320\275\320\265\320\262\320\265\321\200\320\275\321\213\320\271 \321\204\320\276\321\200\320\274\320\260\321\202, \321\201\321\202\321\200\320\276\320\272\320\260 \320\277\321\200\320\276\320\277\321\203\321\211\320\265\320\275\320\260\12\0"
	.align 8
.LC4:
	.ascii "\320\236\321\210\320\270\320\261\320\272\320\260: \320\275\320\265 \321\205\320\262\320\260\321\202\320\260\320\265\321\202 \320\277\320\260\320\274\321\217\321\202\320\270\12\0"
	.text
	.globl	temp_load_file
	.def	temp_load_file;	.scl	2;	.type	32;	.endef
	.seh_proc	temp_load_file
temp_load_file:
.LFB121:
	.loc 1 233 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	subq	$432, %rsp
	.seh_stackalloc	432
	.cfi_def_cfa_offset 448
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.cfi_def_cfa 6, 320
	.seh_endprologue
	movq	%rcx, 320(%rbp)
	movq	%rdx, 328(%rbp)
	movq	%r8, 336(%rbp)
	movq	%r9, 344(%rbp)
	.loc 1 236 18
	movq	$0, 296(%rbp)
	.loc 1 237 12
	movq	$0, 288(%rbp)
	.loc 1 238 12
	movq	$0, 280(%rbp)
	.loc 1 239 12
	movq	$0, 272(%rbp)
	.loc 1 241 16
	movq	$0, -72(%rbp)
	.loc 1 242 12
	movq	$0, -80(%rbp)
	.loc 1 245 15
	movq	328(%rbp), %rax
	movq	$0, (%rax)
	.loc 1 246 12
	movq	336(%rbp), %rax
	movq	$0, (%rax)
	.loc 1 247 12
	movq	344(%rbp), %rax
	movq	$0, (%rax)
	.loc 1 248 18
	movq	352(%rbp), %rax
	movq	$0, (%rax)
	.loc 1 250 12
	leaq	.LC1(%rip), %rdx
	movq	320(%rbp), %rax
	movq	%rax, %rcx
	call	fopen
	movq	%rax, 248(%rbp)
	.loc 1 251 8
	cmpq	$0, 248(%rbp)
	jne	.L66
	.loc 1 252 9
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL1:
	movq	%rax, %rcx
	.loc 1 252 9 is_stmt 0 discriminator 1
	movq	320(%rbp), %rdx
	leaq	.LC2(%rip), %rax
	movq	%rdx, %r8
	movq	%rax, %rdx
	call	__mingw_fprintf
	.loc 1 253 16 is_stmt 1
	movl	$-1, %eax
	jmp	.L82
.L74:
	.loc 1 257 16
	addq	$1, 272(%rbp)
	.loc 1 259 13
	leaq	-64(%rbp), %rdx
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	call	temp_parse_line
	.loc 1 259 12 discriminator 1
	testl	%eax, %eax
	je	.L67
	.loc 1 260 13
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL2:
	movq	%rax, %rcx
	.loc 1 260 13 is_stmt 0 discriminator 1
	movq	320(%rbp), %r8
	movq	272(%rbp), %rdx
	leaq	.LC3(%rip), %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	%rax, %rdx
	call	__mingw_fprintf
	.loc 1 264 17 is_stmt 1
	leaq	-88(%rbp), %rcx
	leaq	-84(%rbp), %rdx
	leaq	-32(%rbp), %rax
	movq	%rcx, %r8
	movq	%rax, %rcx
	call	temp_extract_ym
	.loc 1 264 16 discriminator 1
	testl	%eax, %eax
	jne	.L83
.LBB5:
	.loc 1 265 33
	movl	-88(%rbp), %r8d
	movl	-84(%rbp), %ecx
	leaq	-80(%rbp), %rdx
	leaq	-72(%rbp), %rax
	movl	%r8d, %r9d
	movl	%ecx, %r8d
	movq	%rax, %rcx
	call	find_or_add_stat
	movq	%rax, 224(%rbp)
	.loc 1 267 20
	cmpq	$0, 224(%rbp)
	je	.L83
	.loc 1 268 23
	movq	224(%rbp), %rax
	movl	16(%rax), %eax
	.loc 1 268 31
	leal	1(%rax), %edx
	movq	224(%rbp), %rax
	movl	%edx, 16(%rax)
.LBE5:
	.loc 1 271 13
	jmp	.L83
.L67:
	.loc 1 274 12
	movq	280(%rbp), %rax
	cmpq	288(%rbp), %rax
	jne	.L70
.LBB6:
	.loc 1 276 56
	cmpq	$0, 288(%rbp)
	je	.L71
	.loc 1 276 20 discriminator 1
	movq	288(%rbp), %rax
	addq	%rax, %rax
	movq	%rax, 264(%rbp)
	jmp	.L72
.L71:
	.loc 1 276 20 is_stmt 0 discriminator 2
	movq	$64, 264(%rbp)
.L72:
	.loc 1 278 50 is_stmt 1
	movq	264(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	.loc 1 278 22
	movq	296(%rbp), %rax
	movq	%rax, %rcx
	call	realloc
	movq	%rax, 232(%rbp)
	.loc 1 279 16
	cmpq	$0, 232(%rbp)
	jne	.L73
	.loc 1 280 17
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL3:
	movq	%rax, %rdx
	.loc 1 280 17 is_stmt 0 discriminator 1
	leaq	.LC4(%rip), %rax
	movq	%rdx, %r9
	movl	$47, %r8d
	movl	$1, %edx
	movq	%rax, %rcx
	call	fwrite
	.loc 1 281 17 is_stmt 1
	movq	296(%rbp), %rax
	movq	%rax, %rcx
	call	free
	.loc 1 282 17
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	call	free
	.loc 1 283 17
	movq	248(%rbp), %rax
	movq	%rax, %rcx
	call	fclose
	.loc 1 284 24
	movl	$-1, %eax
	jmp	.L82
.L73:
	.loc 1 286 19
	movq	232(%rbp), %rax
	movq	%rax, 296(%rbp)
	.loc 1 287 22
	movq	264(%rbp), %rax
	movq	%rax, 288(%rbp)
.L70:
.LBE6:
	.loc 1 289 14
	movq	280(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	leaq	(%rdx,%rax), %rcx
	.loc 1 289 18
	movq	-64(%rbp), %rax
	movq	-56(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-48(%rbp), %rax
	movq	%rax, 16(%rcx)
	.loc 1 290 10
	addq	$1, 280(%rbp)
	jmp	.L66
.L83:
	.loc 1 271 13
	nop
.L66:
	.loc 1 256 12 discriminator 1
	movq	248(%rbp), %rdx
	leaq	-32(%rbp), %rax
	movq	%rdx, %r8
	movl	$256, %edx
	movq	%rax, %rcx
	call	fgets
	.loc 1 256 49 discriminator 2
	testq	%rax, %rax
	jne	.L74
	.loc 1 293 5
	movq	248(%rbp), %rax
	movq	%rax, %rcx
	call	fclose
.LBB7:
	.loc 1 296 17
	movq	$0, 256(%rbp)
	.loc 1 296 5
	jmp	.L75
.L81:
.LBB8:
	.loc 1 298 62
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 297 25
	movl	4(%rax), %r8d
	.loc 1 298 47
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 297 25
	movl	(%rax), %ecx
	leaq	-80(%rbp), %rdx
	leaq	-72(%rbp), %rax
	movl	%r8d, %r9d
	movl	%ecx, %r8d
	movq	%rax, %rcx
	call	find_or_add_stat
	movq	%rax, 240(%rbp)
	.loc 1 299 12
	cmpq	$0, 240(%rbp)
	jne	.L76
	.loc 1 300 13
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL4:
	movq	%rax, %rdx
	.loc 1 300 13 is_stmt 0 discriminator 1
	leaq	.LC4(%rip), %rax
	movq	%rdx, %r9
	movl	$47, %r8d
	movl	$1, %edx
	movq	%rax, %rcx
	call	fwrite
	.loc 1 301 13 is_stmt 1
	movq	296(%rbp), %rax
	movq	%rax, %rcx
	call	free
	.loc 1 302 20
	movl	$-1, %eax
	jmp	.L82
.L76:
	.loc 1 304 11
	movq	240(%rbp), %rax
	movl	8(%rax), %ecx
	.loc 1 304 25
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 304 28
	movl	20(%rax), %eax
	.loc 1 304 17
	leal	(%rcx,%rax), %edx
	movq	240(%rbp), %rax
	movl	%edx, 8(%rax)
	.loc 1 305 11
	movq	240(%rbp), %rax
	movl	12(%rax), %eax
	.loc 1 305 18
	leal	1(%rax), %edx
	movq	240(%rbp), %rax
	movl	%edx, 12(%rax)
	.loc 1 306 15
	movq	240(%rbp), %rax
	movl	12(%rax), %eax
	.loc 1 306 12
	cmpl	$1, %eax
	je	.L77
	.loc 1 306 36 discriminator 1
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 306 39 discriminator 1
	movl	20(%rax), %edx
	.loc 1 306 56 discriminator 1
	movq	240(%rbp), %rax
	movl	20(%rax), %eax
	.loc 1 306 28 discriminator 1
	cmpl	%eax, %edx
	jge	.L78
.L77:
	.loc 1 307 30
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 307 33
	movl	20(%rax), %edx
	.loc 1 307 23
	movq	240(%rbp), %rax
	movl	%edx, 20(%rax)
.L78:
	.loc 1 309 15
	movq	240(%rbp), %rax
	movl	12(%rax), %eax
	.loc 1 309 12
	cmpl	$1, %eax
	je	.L79
	.loc 1 309 36 discriminator 1
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 309 39 discriminator 1
	movl	20(%rax), %edx
	.loc 1 309 56 discriminator 1
	movq	240(%rbp), %rax
	movl	24(%rax), %eax
	.loc 1 309 28 discriminator 1
	cmpl	%eax, %edx
	jle	.L80
.L79:
	.loc 1 310 30
	movq	256(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	296(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 310 33
	movl	20(%rax), %edx
	.loc 1 310 23
	movq	240(%rbp), %rax
	movl	%edx, 24(%rax)
.L80:
.LBE8:
	.loc 1 296 32 discriminator 1
	addq	$1, 256(%rbp)
.L75:
	.loc 1 296 26 discriminator 2
	movq	256(%rbp), %rax
	cmpq	280(%rbp), %rax
	jb	.L81
.LBE7:
	.loc 1 314 5
	movq	-80(%rbp), %rdx
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	call	sort_stats
	.loc 1 316 15
	movq	328(%rbp), %rax
	movq	296(%rbp), %rdx
	movq	%rdx, (%rax)
	.loc 1 317 12
	movq	336(%rbp), %rax
	movq	280(%rbp), %rdx
	movq	%rdx, (%rax)
	.loc 1 318 12
	movq	-72(%rbp), %rdx
	movq	344(%rbp), %rax
	movq	%rdx, (%rax)
	.loc 1 319 18
	movq	-80(%rbp), %rdx
	movq	352(%rbp), %rax
	movq	%rdx, (%rax)
	.loc 1 320 12
	movq	280(%rbp), %rax
.L82:
	.loc 1 321 1
	addq	$432, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, -424
	ret
	.cfi_endproc
.LFE121:
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC6:
	.ascii "\320\235\320\265\321\202 \320\264\320\260\320\275\320\275\321\213\321\205 \320\264\320\273\321\217 \320\262\321\213\320\262\320\276\320\264\320\260 \321\201\321\202\320\260\321\202\320\270\321\201\321\202\320\270\320\272\320\270\0"
	.align 8
.LC7:
	.ascii "  # Year Month NuValue ErValue MonthAvg MonthMax MonthMin\0"
	.align 8
.LC8:
	.ascii " %2zu %4d %5d %7d %7d %8ld %8d %8d\12\0"
	.align 8
.LC9:
	.ascii "\320\235\320\265\321\202 \320\264\320\260\320\275\320\275\321\213\321\205 \320\267\320\260 %d \320\274\320\265\321\201\321\217\321\206\12\0"
	.align 8
.LC10:
	.ascii "Year statistic: average is %.2f, max is %d, min is %d\12\0"
	.text
	.globl	temp_print_stats
	.def	temp_print_stats;	.scl	2;	.type	32;	.endef
	.seh_proc	temp_print_stats
temp_print_stats:
.LFB122:
	.loc 1 324 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 24
	.cfi_offset 4, -24
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$112, %rsp
	.seh_stackalloc	112
	.cfi_def_cfa_offset 144
	leaq	112(%rsp), %rbp
	.seh_setframe	%rbp, 112
	.cfi_def_cfa 6, 32
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movq	%rdx, 40(%rbp)
	movl	%r8d, 48(%rbp)
	.loc 1 326 12
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -16(%rbp)
	.loc 1 329 8
	cmpq	$0, 40(%rbp)
	jne	.L85
	.loc 1 330 9
	leaq	.LC6(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 331 9
	jmp	.L84
.L85:
	.loc 1 334 5
	leaq	.LC7(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 336 8
	cmpl	$0, 48(%rbp)
	jle	.L87
.LBB9:
	.loc 1 338 13
	movl	$0, -28(%rbp)
	.loc 1 340 16
	movq	$0, -8(%rbp)
	.loc 1 340 9
	jmp	.L88
.L90:
	.loc 1 341 22
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 341 25
	movl	4(%rax), %eax
	.loc 1 341 16
	cmpl	%eax, 48(%rbp)
	jne	.L89
	.loc 1 346 45
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 346 48
	movl	20(%rax), %r10d
	.loc 1 346 29
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 346 32
	movl	24(%rax), %r9d
	.loc 1 345 29
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 345 32
	movl	8(%rax), %eax
	.loc 1 345 44
	movq	-8(%rbp), %rdx
	imulq	$28, %rdx, %rcx
	movq	32(%rbp), %rdx
	addq	%rcx, %rdx
	.loc 1 345 47
	movl	12(%rdx), %ebx
	.loc 1 342 17
	cltd
	idivl	%ebx
	movl	%eax, %esi
	.loc 1 344 45
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 344 48
	movl	16(%rax), %r8d
	.loc 1 344 29
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 344 32
	movl	12(%rax), %edx
	.loc 1 343 47
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rcx
	movq	32(%rbp), %rax
	addq	%rcx, %rax
	.loc 1 343 50
	movl	4(%rax), %ebx
	.loc 1 343 32
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rcx
	movq	32(%rbp), %rax
	addq	%rcx, %rax
	.loc 1 343 35
	movl	(%rax), %r11d
	.loc 1 342 17
	movq	-8(%rbp), %rax
	leaq	.LC8(%rip), %rcx
	movl	%r10d, 64(%rsp)
	movl	%r9d, 56(%rsp)
	movl	%esi, 48(%rsp)
	movl	%r8d, 40(%rsp)
	movl	%edx, 32(%rsp)
	movl	%ebx, %r9d
	movl	%r11d, %r8d
	movq	%rax, %rdx
	call	__mingw_printf
	.loc 1 347 23
	movl	$1, -28(%rbp)
.L89:
	.loc 1 340 39 discriminator 1
	addq	$1, -8(%rbp)
.L88:
	.loc 1 340 23 discriminator 2
	movq	-8(%rbp), %rax
	cmpq	40(%rbp), %rax
	jb	.L90
	.loc 1 350 12
	cmpl	$0, -28(%rbp)
	jne	.L100
	.loc 1 351 13
	movl	$2, %ecx
	movq	__imp___acrt_iob_func(%rip), %rax
	call	*%rax
.LVL5:
	movq	%rax, %rcx
	.loc 1 351 13 is_stmt 0 discriminator 1
	movl	48(%rbp), %edx
	leaq	.LC9(%rip), %rax
	movl	%edx, %r8d
	movq	%rax, %rdx
	call	__mingw_fprintf
	.loc 1 353 9 is_stmt 1
	jmp	.L100
.L87:
.LBE9:
	.loc 1 357 12
	movq	$0, -8(%rbp)
	.loc 1 357 5
	jmp	.L92
.L93:
	.loc 1 362 37
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 362 40
	movl	20(%rax), %r10d
	.loc 1 362 21
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 362 24
	movl	24(%rax), %r9d
	.loc 1 361 21
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 361 24
	movl	8(%rax), %eax
	.loc 1 361 36
	movq	-8(%rbp), %rdx
	imulq	$28, %rdx, %rcx
	movq	32(%rbp), %rdx
	addq	%rcx, %rdx
	.loc 1 361 39
	movl	12(%rdx), %esi
	.loc 1 358 9
	cltd
	idivl	%esi
	movl	%eax, %esi
	.loc 1 360 37
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 360 40
	movl	16(%rax), %r8d
	.loc 1 360 21
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 360 24
	movl	12(%rax), %edx
	.loc 1 359 39
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rcx
	movq	32(%rbp), %rax
	addq	%rcx, %rax
	.loc 1 359 42
	movl	4(%rax), %ebx
	.loc 1 359 24
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rcx
	movq	32(%rbp), %rax
	addq	%rcx, %rax
	.loc 1 359 27
	movl	(%rax), %r11d
	.loc 1 358 9
	movq	-8(%rbp), %rax
	leaq	.LC8(%rip), %rcx
	movl	%r10d, 64(%rsp)
	movl	%r9d, 56(%rsp)
	movl	%esi, 48(%rsp)
	movl	%r8d, 40(%rsp)
	movl	%edx, 32(%rsp)
	movl	%ebx, %r9d
	movl	%r11d, %r8d
	movq	%rax, %rdx
	call	__mingw_printf
	.loc 1 363 34
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 363 37
	movl	8(%rax), %eax
	.loc 1 363 49
	movq	-8(%rbp), %rdx
	imulq	$28, %rdx, %rcx
	movq	32(%rbp), %rdx
	addq	%rcx, %rdx
	.loc 1 363 52
	movl	12(%rdx), %ebx
	.loc 1 363 42
	cltd
	idivl	%ebx
	.loc 1 363 20
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	.loc 1 363 17
	movsd	-16(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -16(%rbp)
	.loc 1 357 35 discriminator 1
	addq	$1, -8(%rbp)
.L92:
	.loc 1 357 19 discriminator 2
	movq	-8(%rbp), %rax
	cmpq	40(%rbp), %rax
	jb	.L93
	.loc 1 367 11
	movq	32(%rbp), %rax
	movl	24(%rax), %eax
	movl	%eax, -20(%rbp)
	.loc 1 368 11
	movq	32(%rbp), %rax
	movl	20(%rax), %eax
	movl	%eax, -24(%rbp)
	.loc 1 369 12
	movq	$1, -8(%rbp)
	.loc 1 369 5
	jmp	.L94
.L97:
	.loc 1 370 18
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 370 21
	movl	24(%rax), %eax
	.loc 1 370 12
	cmpl	%eax, -20(%rbp)
	jge	.L95
	.loc 1 371 26
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 371 19
	movl	24(%rax), %eax
	movl	%eax, -20(%rbp)
.L95:
	.loc 1 373 18
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 373 21
	movl	20(%rax), %eax
	.loc 1 373 12
	cmpl	%eax, -24(%rbp)
	jle	.L96
	.loc 1 374 26
	movq	-8(%rbp), %rax
	imulq	$28, %rax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 374 19
	movl	20(%rax), %eax
	movl	%eax, -24(%rbp)
.L96:
	.loc 1 369 35 discriminator 1
	addq	$1, -8(%rbp)
.L94:
	.loc 1 369 19 discriminator 2
	movq	-8(%rbp), %rax
	cmpq	40(%rbp), %rax
	jb	.L97
	.loc 1 378 22
	movq	40(%rbp), %rax
	testq	%rax, %rax
	js	.L98
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	jmp	.L99
.L98:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
.L99:
	.loc 1 377 5
	movsd	-16(%rbp), %xmm1
	divsd	%xmm0, %xmm1
	movl	-24(%rbp), %ecx
	movl	-20(%rbp), %edx
	movapd	%xmm1, %xmm0
	movq	%xmm1, %r10
	leaq	.LC10(%rip), %rax
	movl	%ecx, %r9d
	movl	%edx, %r8d
	movapd	%xmm0, %xmm1
	movq	%r10, %rdx
	movq	%rax, %rcx
	call	__mingw_printf
	jmp	.L84
.L100:
.LBB10:
	.loc 1 353 9
	nop
.L84:
.LBE10:
	.loc 1 379 1
	addq	$112, %rsp
	popq	%rbx
	.cfi_restore 3
	popq	%rsi
	.cfi_restore 4
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, -88
	ret
	.cfi_endproc
.LFE122:
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC11:
	.ascii "\320\230\321\201\320\277\320\276\320\273\321\214\320\267\320\276\320\262\320\260\320\275\320\270\320\265: %s -f <filename.csv> [-m <\320\275\320\276\320\274\320\265\321\200 \320\274\320\265\321\201\321\217\321\206\320\260>]\12\12\0"
	.align 8
.LC12:
	.ascii "\320\232\320\276\320\275\321\201\320\276\320\273\321\214\320\275\320\276\320\265 \320\277\321\200\320\270\320\273\320\276\320\266\320\265\320\275\320\270\320\265 \"\320\241\321\202\320\260\321\202\320\270\321\201\321\202\320\270\320\272\320\260 \321\202\320\265\320\274\320\277\320\265\321\200\320\260\321\202\321\203\321\200\321\213\".\0"
	.align 8
.LC13:
	.ascii "\320\247\320\270\321\202\320\260\320\265\321\202 csv-\321\204\320\260\320\271\320\273 \320\277\320\276\320\272\320\260\320\267\320\260\320\275\320\270\320\271 \320\264\320\260\321\202\321\207\320\270\320\272\320\260 \321\202\320\265\320\274\320\277\320\265\321\200\320\260\321\202\321\203\321\200\321\213 \321\204\320\276\321\200\320\274\320\260\321\202\320\260:\0"
	.align 8
.LC14:
	.ascii "  YEAR;MONTH;DAY;HOUR;MINUTE;TEMPERATURE\0"
	.align 8
.LC15:
	.ascii "  dddd;mm;dd;hh;mm;temperature\0"
	.align 8
.LC16:
	.ascii "\320\270 \320\262\321\213\320\262\320\276\320\264\320\270\321\202 \321\202\320\260\320\261\320\273\320\270\321\206\321\203 \321\201\321\202\320\260\321\202\320\270\321\201\321\202\320\270\320\272\320\270 \320\277\320\276 \320\274\320\265\321\201\321\217\321\206\320\260\320\274\0"
	.align 8
.LC17:
	.ascii "(NuValue, ErValue, MonthAvg, MonthMax, MonthMin)\0"
	.align 8
.LC18:
	.ascii "\320\270 \320\270\321\202\320\276\320\263\320\276\320\262\321\203\321\216 \321\201\321\202\321\200\320\276\320\272\321\203 \320\267\320\260 \320\263\320\276\320\264.\12\0"
	.align 8
.LC19:
	.ascii "\320\237\320\276\320\264\320\264\320\265\321\200\320\266\320\270\320\262\320\260\320\265\320\274\321\213\320\265 \320\272\320\273\321\216\321\207\320\270:\0"
	.align 8
.LC20:
	.ascii "  -h                  \320\262\321\213\320\262\320\276\320\264 \321\215\321\202\320\276\320\263\320\276 \321\201\320\277\321\200\320\260\320\262\320\276\321\207\320\275\320\276\320\263\320\276 \321\201\320\276\320\276\320\261\321\211\320\265\320\275\320\270\321\217;\0"
	.align 8
.LC21:
	.ascii "  -f <filename.csv>   \320\262\321\205\320\276\320\264\320\275\320\276\320\271 csv-\321\204\320\260\320\271\320\273 \320\264\320\273\321\217 \320\276\320\261\321\200\320\260\320\261\320\276\321\202\320\272\320\270;\0"
	.align 8
.LC22:
	.ascii "  -m <\320\275\320\276\320\274\320\265\321\200 \320\274\320\265\321\201\321\217\321\206\320\260>   \320\262\321\213\320\262\320\265\321\201\321\202\320\270 \321\201\321\202\320\260\321\202\320\270\321\201\321\202\320\270\320\272\321\203 \321\202\320\276\320\273\321\214\320\272\320\276 \320\267\320\260 \321\203\320\272\320\260\320\267\320\260\320\275\320\275\321\213\320\271\0"
	.align 8
.LC23:
	.ascii "                      \320\274\320\265\321\201\321\217\321\206 (1..12).\12\0"
	.align 8
.LC24:
	.ascii "\320\241\321\202\321\200\320\276\320\272\320\270 \321\204\320\260\320\271\320\273\320\260, \320\275\320\265 \321\201\320\276\320\276\321\202\320\262\320\265\321\202\321\201\321\202\320\262\321\203\321\216\321\211\320\270\320\265 \321\204\320\276\321\200\320\274\320\260\321\202\321\203, \320\277\321\200\320\276\320\277\321\203\321\201\320\272\320\260\321\216\321\202\321\201\321\217;\0"
	.align 8
.LC25:
	.ascii "\320\264\320\273\321\217 \320\272\320\260\320\266\320\264\320\276\320\271 \320\262\321\213\320\262\320\276\320\264\320\270\321\202\321\201\321\217 \320\275\320\276\320\274\320\265\321\200 \321\201\321\202\321\200\320\276\320\272\320\270 \321\201 \320\276\321\210\320\270\320\261\320\272\320\276\320\271.\0"
	.text
	.globl	temp_print_help
	.def	temp_print_help;	.scl	2;	.type	32;	.endef
	.seh_proc	temp_print_help
temp_print_help:
.LFB123:
	.loc 1 382 1
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	.loc 1 383 5
	movq	16(%rbp), %rax
	leaq	.LC11(%rip), %rcx
	movq	%rax, %rdx
	call	__mingw_printf
	.loc 1 385 5
	leaq	.LC12(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 386 5
	leaq	.LC13(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 387 5
	leaq	.LC14(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 388 5
	leaq	.LC15(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 389 5
	leaq	.LC16(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 390 5
	leaq	.LC17(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 391 5
	leaq	.LC18(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 392 5
	leaq	.LC19(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 393 5
	leaq	.LC20(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 394 5
	leaq	.LC21(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 395 5
	leaq	.LC22(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 396 5
	leaq	.LC23(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 397 5
	leaq	.LC24(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 398 5
	leaq	.LC25(%rip), %rax
	movq	%rax, %rcx
	call	puts
	.loc 1 399 1
	nop
	addq	$32, %rsp
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE123:
	.seh_endproc
.Letext0:
	.file 2 "temp_functions.h"
	.file 3 "C:/msys64/ucrt64/include/corecrt.h"
	.file 4 "C:/msys64/ucrt64/include/stdio.h"
	.file 5 "C:/msys64/ucrt64/include/stdlib.h"
	.file 6 "C:/msys64/ucrt64/include/string.h"
	.file 7 "C:/msys64/ucrt64/include/ctype.h"
	.file 8 "<built-in>"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0xb6f
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x1c
	.ascii "GNU C99 16.1.0 -mtune=generic -march=nocona -g -std=c99\0"
	.byte	0xc
	.secrel32	.LASF0
	.secrel32	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.secrel32	.Ldebug_line0
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.ascii "char\0"
	.uleb128 0x17
	.long	0x62
	.uleb128 0xc
	.ascii "size_t\0"
	.byte	0x3
	.byte	0x23
	.byte	0x2a
	.long	0x7e
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.ascii "long long unsigned int\0"
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.ascii "long long int\0"
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.ascii "short unsigned int\0"
	.uleb128 0x4
	.byte	0x4
	.byte	0x5
	.ascii "int\0"
	.uleb128 0x4
	.byte	0x4
	.byte	0x5
	.ascii "long int\0"
	.uleb128 0x18
	.byte	0x18
	.byte	0x7
	.long	0x129
	.uleb128 0x6
	.ascii "year\0"
	.byte	0x2
	.byte	0x8
	.byte	0x9
	.long	0xbf
	.byte	0
	.uleb128 0xd
	.secrel32	.LASF2
	.byte	0x9
	.long	0xbf
	.byte	0x4
	.uleb128 0x6
	.ascii "day\0"
	.byte	0x2
	.byte	0xa
	.byte	0x9
	.long	0xbf
	.byte	0x8
	.uleb128 0x6
	.ascii "hour\0"
	.byte	0x2
	.byte	0xb
	.byte	0x9
	.long	0xbf
	.byte	0xc
	.uleb128 0x6
	.ascii "minute\0"
	.byte	0x2
	.byte	0xc
	.byte	0x9
	.long	0xbf
	.byte	0x10
	.uleb128 0xd
	.secrel32	.LASF3
	.byte	0xd
	.long	0xbf
	.byte	0x14
	.byte	0
	.uleb128 0xc
	.ascii "TempReading\0"
	.byte	0x2
	.byte	0xe
	.byte	0x3
	.long	0xd2
	.uleb128 0x18
	.byte	0x1c
	.byte	0x11
	.long	0x1a4
	.uleb128 0x6
	.ascii "year\0"
	.byte	0x2
	.byte	0x12
	.byte	0x9
	.long	0xbf
	.byte	0
	.uleb128 0xd
	.secrel32	.LASF2
	.byte	0x13
	.long	0xbf
	.byte	0x4
	.uleb128 0x6
	.ascii "sum\0"
	.byte	0x2
	.byte	0x14
	.byte	0xa
	.long	0xc6
	.byte	0x8
	.uleb128 0xd
	.secrel32	.LASF4
	.byte	0x15
	.long	0xbf
	.byte	0xc
	.uleb128 0x6
	.ascii "errors\0"
	.byte	0x2
	.byte	0x16
	.byte	0x9
	.long	0xbf
	.byte	0x10
	.uleb128 0x6
	.ascii "min_t\0"
	.byte	0x2
	.byte	0x17
	.byte	0x9
	.long	0xbf
	.byte	0x14
	.uleb128 0x6
	.ascii "max_t\0"
	.byte	0x2
	.byte	0x18
	.byte	0x9
	.long	0xbf
	.byte	0x18
	.byte	0
	.uleb128 0xc
	.ascii "MonthStat\0"
	.byte	0x2
	.byte	0x19
	.byte	0x3
	.long	0x13d
	.uleb128 0x17
	.long	0x1a4
	.uleb128 0x1d
	.ascii "_iobuf\0"
	.byte	0x8
	.byte	0x4
	.byte	0x21
	.byte	0xa
	.long	0x1e2
	.uleb128 0x6
	.ascii "_Placeholder\0"
	.byte	0x4
	.byte	0x23
	.byte	0xb
	.long	0x1e2
	.byte	0
	.byte	0
	.uleb128 0x1e
	.byte	0x8
	.uleb128 0xc
	.ascii "FILE\0"
	.byte	0x4
	.byte	0x2f
	.byte	0x19
	.long	0x1bb
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.ascii "unsigned char\0"
	.uleb128 0x4
	.byte	0x8
	.byte	0x4
	.ascii "double\0"
	.uleb128 0x4
	.byte	0x4
	.byte	0x4
	.ascii "float\0"
	.uleb128 0x4
	.byte	0x10
	.byte	0x4
	.ascii "long double\0"
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.ascii "unsigned int\0"
	.uleb128 0x5
	.long	0xbf
	.uleb128 0x19
	.ascii "printf\0"
	.word	0x15e
	.ascii "__mingw_printf\0"
	.long	0xbf
	.long	0x261
	.uleb128 0x2
	.long	0x261
	.uleb128 0x1a
	.byte	0
	.uleb128 0x5
	.long	0x6a
	.uleb128 0xe
	.long	0x261
	.uleb128 0x9
	.ascii "fgets\0"
	.byte	0x4
	.word	0x22d
	.byte	0x24
	.long	0x28e
	.long	0x28e
	.uleb128 0x2
	.long	0x293
	.uleb128 0x2
	.long	0xbf
	.uleb128 0x2
	.long	0x29d
	.byte	0
	.uleb128 0x5
	.long	0x62
	.uleb128 0xe
	.long	0x28e
	.uleb128 0x5
	.long	0x1e4
	.uleb128 0xe
	.long	0x298
	.uleb128 0x9
	.ascii "fclose\0"
	.byte	0x4
	.word	0x21f
	.byte	0x22
	.long	0xbf
	.long	0x2bc
	.uleb128 0x2
	.long	0x298
	.byte	0
	.uleb128 0x1f
	.ascii "free\0"
	.byte	0x5
	.word	0x1c8
	.byte	0x23
	.long	0x2d0
	.uleb128 0x2
	.long	0x1e2
	.byte	0
	.uleb128 0x19
	.ascii "fprintf\0"
	.word	0x15a
	.ascii "__mingw_fprintf\0"
	.long	0xbf
	.long	0x2ff
	.uleb128 0x2
	.long	0x298
	.uleb128 0x2
	.long	0x261
	.uleb128 0x1a
	.byte	0
	.uleb128 0xb
	.ascii "__acrt_iob_func\0"
	.byte	0x4
	.byte	0x65
	.byte	0x42
	.long	0x298
	.long	0x321
	.uleb128 0x2
	.long	0x224
	.byte	0
	.uleb128 0x9
	.ascii "fopen\0"
	.byte	0x4
	.word	0x23b
	.byte	0x24
	.long	0x298
	.long	0x33f
	.uleb128 0x2
	.long	0x266
	.uleb128 0x2
	.long	0x266
	.byte	0
	.uleb128 0x9
	.ascii "realloc\0"
	.byte	0x5
	.word	0x1ca
	.byte	0x24
	.long	0x1e2
	.long	0x35f
	.uleb128 0x2
	.long	0x1e2
	.uleb128 0x2
	.long	0x7e
	.byte	0
	.uleb128 0x9
	.ascii "strtol\0"
	.byte	0x5
	.word	0x199
	.byte	0x23
	.long	0xc6
	.long	0x383
	.uleb128 0x2
	.long	0x266
	.uleb128 0x2
	.long	0x388
	.uleb128 0x2
	.long	0xbf
	.byte	0
	.uleb128 0x5
	.long	0x28e
	.uleb128 0xe
	.long	0x383
	.uleb128 0x9
	.ascii "atoi\0"
	.byte	0x5
	.word	0x140
	.byte	0x22
	.long	0xbf
	.long	0x3a5
	.uleb128 0x2
	.long	0x261
	.byte	0
	.uleb128 0xb
	.ascii "strtok_r\0"
	.byte	0x6
	.byte	0x5e
	.byte	0x9
	.long	0x28e
	.long	0x3ca
	.uleb128 0x2
	.long	0x293
	.uleb128 0x2
	.long	0x266
	.uleb128 0x2
	.long	0x388
	.byte	0
	.uleb128 0xb
	.ascii "strcpy\0"
	.byte	0x6
	.byte	0x23
	.byte	0x25
	.long	0x28e
	.long	0x3e8
	.uleb128 0x2
	.long	0x28e
	.uleb128 0x2
	.long	0x261
	.byte	0
	.uleb128 0xb
	.ascii "isspace\0"
	.byte	0x7
	.byte	0x1c
	.byte	0x40
	.long	0xbf
	.long	0x402
	.uleb128 0x2
	.long	0xbf
	.byte	0
	.uleb128 0xb
	.ascii "strlen\0"
	.byte	0x6
	.byte	0x26
	.byte	0x25
	.long	0x6f
	.long	0x41b
	.uleb128 0x2
	.long	0x261
	.byte	0
	.uleb128 0x1b
	.ascii "temp_print_help\0"
	.word	0x17d
	.quad	.LFB123
	.quad	.LFE123-.LFB123
	.uleb128 0x1
	.byte	0x9c
	.long	0x45a
	.uleb128 0x20
	.ascii "progname\0"
	.byte	0x1
	.word	0x17d
	.byte	0x22
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
	.uleb128 0x1b
	.ascii "temp_print_stats\0"
	.word	0x143
	.quad	.LFB122
	.quad	.LFE122-.LFB122
	.uleb128 0x1
	.byte	0x9c
	.long	0x512
	.uleb128 0x11
	.secrel32	.LASF5
	.byte	0x28
	.long	0x512
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x11
	.secrel32	.LASF6
	.byte	0x36
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x11
	.secrel32	.LASF2
	.byte	0x47
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.uleb128 0x7
	.ascii "i\0"
	.word	0x145
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x7
	.ascii "avg_sum\0"
	.word	0x146
	.byte	0xc
	.long	0x202
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x7
	.ascii "max_t\0"
	.word	0x147
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0x7
	.ascii "min_t\0"
	.word	0x147
	.byte	0x10
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x21
	.secrel32	.LLRL0
	.uleb128 0x7
	.ascii "found\0"
	.word	0x152
	.byte	0xd
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -60
	.uleb128 0xa
	.quad	.LVL5
	.long	0x2ff
	.byte	0
	.byte	0
	.uleb128 0x5
	.long	0x1b6
	.uleb128 0x12
	.ascii "temp_load_file\0"
	.byte	0xe6
	.long	0xbf
	.quad	.LFB121
	.quad	.LFE121-.LFB121
	.uleb128 0x1
	.byte	0x9c
	.long	0x73a
	.uleb128 0x3
	.ascii "filename\0"
	.byte	0xe6
	.byte	0x20
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.ascii "readings\0"
	.byte	0xe7
	.byte	0x22
	.long	0x73a
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x8
	.secrel32	.LASF4
	.byte	0xe7
	.byte	0x34
	.long	0x744
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.uleb128 0x8
	.secrel32	.LASF5
	.byte	0xe8
	.byte	0x20
	.long	0x749
	.uleb128 0x2
	.byte	0x91
	.sleb128 24
	.uleb128 0x8
	.secrel32	.LASF6
	.byte	0xe8
	.byte	0x2f
	.long	0x744
	.uleb128 0x2
	.byte	0x91
	.sleb128 32
	.uleb128 0x1
	.ascii "file\0"
	.byte	0xea
	.byte	0xb
	.long	0x298
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x1
	.ascii "line\0"
	.byte	0xeb
	.byte	0xa
	.long	0x753
	.uleb128 0x3
	.byte	0x91
	.sleb128 -352
	.uleb128 0x1
	.ascii "array\0"
	.byte	0xec
	.byte	0x12
	.long	0x73f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.ascii "capacity\0"
	.byte	0xed
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.ascii "n\0"
	.byte	0xee
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x1
	.ascii "line_no\0"
	.byte	0xef
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x1
	.ascii "current\0"
	.byte	0xf0
	.byte	0x11
	.long	0x129
	.uleb128 0x3
	.byte	0x91
	.sleb128 -384
	.uleb128 0x1
	.ascii "stat_array\0"
	.byte	0xf1
	.byte	0x10
	.long	0x74e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -392
	.uleb128 0x1
	.ascii "stat_count\0"
	.byte	0xf2
	.byte	0xc
	.long	0x6f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -400
	.uleb128 0x1
	.ascii "err_year\0"
	.byte	0xf3
	.byte	0x9
	.long	0xbf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -404
	.uleb128 0x1
	.ascii "err_month\0"
	.byte	0xf3
	.byte	0x13
	.long	0xbf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -408
	.uleb128 0x13
	.quad	.LBB5
	.quad	.LBE5-.LBB5
	.long	0x680
	.uleb128 0x7
	.ascii "st\0"
	.word	0x109
	.byte	0x1c
	.long	0x74e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.byte	0
	.uleb128 0x13
	.quad	.LBB6
	.quad	.LBE6-.LBB6
	.long	0x6ce
	.uleb128 0x7
	.ascii "bigger\0"
	.word	0x113
	.byte	0x1a
	.long	0x73f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x7
	.ascii "new_capacity\0"
	.word	0x114
	.byte	0x14
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0xa
	.quad	.LVL3
	.long	0x2ff
	.byte	0
	.uleb128 0x13
	.quad	.LBB7
	.quad	.LBE7-.LBB7
	.long	0x71f
	.uleb128 0x7
	.ascii "i\0"
	.word	0x128
	.byte	0x11
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0xf
	.quad	.LBB8
	.quad	.LBE8-.LBB8
	.uleb128 0x7
	.ascii "st\0"
	.word	0x129
	.byte	0x14
	.long	0x74e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0xa
	.quad	.LVL4
	.long	0x2ff
	.byte	0
	.byte	0
	.uleb128 0xa
	.quad	.LVL1
	.long	0x2ff
	.uleb128 0xa
	.quad	.LVL2
	.long	0x2ff
	.byte	0
	.uleb128 0x5
	.long	0x73f
	.uleb128 0x5
	.long	0x129
	.uleb128 0x5
	.long	0x6f
	.uleb128 0x5
	.long	0x74e
	.uleb128 0x5
	.long	0x1a4
	.uleb128 0x14
	.long	0x62
	.long	0x763
	.uleb128 0x15
	.long	0x7e
	.byte	0xff
	.byte	0
	.uleb128 0x22
	.ascii "sort_stats\0"
	.byte	0x1
	.byte	0xd4
	.byte	0xd
	.quad	.LFB120
	.quad	.LFE120-.LFB120
	.uleb128 0x1
	.byte	0x9c
	.long	0x7dd
	.uleb128 0x8
	.secrel32	.LASF5
	.byte	0xd4
	.byte	0x23
	.long	0x74e
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x8
	.secrel32	.LASF4
	.byte	0xd4
	.byte	0x31
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x1
	.ascii "i\0"
	.byte	0xd6
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.ascii "j\0"
	.byte	0xd6
	.byte	0xf
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0xf
	.quad	.LBB4
	.quad	.LBE4-.LBB4
	.uleb128 0x1
	.ascii "key\0"
	.byte	0xd9
	.byte	0x13
	.long	0x1a4
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.byte	0
	.byte	0
	.uleb128 0x16
	.ascii "find_or_add_stat\0"
	.byte	0xb6
	.byte	0x13
	.long	0x74e
	.quad	.LFB119
	.quad	.LFE119-.LFB119
	.uleb128 0x1
	.byte	0x9c
	.long	0x874
	.uleb128 0x8
	.secrel32	.LASF5
	.byte	0xb6
	.byte	0x30
	.long	0x749
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x8
	.secrel32	.LASF4
	.byte	0xb6
	.byte	0x3f
	.long	0x744
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x3
	.ascii "year\0"
	.byte	0xb7
	.byte	0x28
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.uleb128 0x8
	.secrel32	.LASF2
	.byte	0xb7
	.byte	0x32
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 24
	.uleb128 0x1
	.ascii "i\0"
	.byte	0xb9
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0xf
	.quad	.LBB3
	.quad	.LBE3-.LBB3
	.uleb128 0x1
	.ascii "bigger\0"
	.byte	0xc1
	.byte	0x14
	.long	0x74e
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.byte	0
	.uleb128 0x12
	.ascii "temp_extract_ym\0"
	.byte	0x9d
	.long	0xbf
	.quad	.LFB118
	.quad	.LFE118-.LFB118
	.uleb128 0x1
	.byte	0x9c
	.long	0x8fe
	.uleb128 0x3
	.ascii "line\0"
	.byte	0x9d
	.byte	0x21
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.ascii "year\0"
	.byte	0x9d
	.byte	0x2c
	.long	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x8
	.secrel32	.LASF2
	.byte	0x9d
	.byte	0x37
	.long	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.uleb128 0x1
	.ascii "work\0"
	.byte	0x9f
	.byte	0xa
	.long	0x753
	.uleb128 0x3
	.byte	0x91
	.sleb128 -288
	.uleb128 0x10
	.secrel32	.LASF7
	.byte	0xa0
	.byte	0xb
	.long	0x8fe
	.uleb128 0x3
	.byte	0x91
	.sleb128 -336
	.uleb128 0x1
	.ascii "nfields\0"
	.byte	0xa1
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.uleb128 0x14
	.long	0x28e
	.long	0x90e
	.uleb128 0x15
	.long	0x7e
	.byte	0x5
	.byte	0
	.uleb128 0x12
	.ascii "temp_parse_line\0"
	.byte	0x4b
	.long	0xbf
	.quad	.LFB117
	.quad	.LFE117-.LFB117
	.uleb128 0x1
	.byte	0x9c
	.long	0xa13
	.uleb128 0x3
	.ascii "line\0"
	.byte	0x4b
	.byte	0x21
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.ascii "out\0"
	.byte	0x4b
	.byte	0x34
	.long	0x73f
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x1
	.ascii "work\0"
	.byte	0x4d
	.byte	0xa
	.long	0x753
	.uleb128 0x3
	.byte	0x91
	.sleb128 -304
	.uleb128 0x10
	.secrel32	.LASF7
	.byte	0x4e
	.byte	0xb
	.long	0xa13
	.uleb128 0x3
	.byte	0x91
	.sleb128 -368
	.uleb128 0x1
	.ascii "nfields\0"
	.byte	0x4f
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.ascii "year\0"
	.byte	0x50
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x10
	.secrel32	.LASF2
	.byte	0x50
	.byte	0xf
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x1
	.ascii "day\0"
	.byte	0x50
	.byte	0x16
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.ascii "hour\0"
	.byte	0x50
	.byte	0x1b
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x1
	.ascii "minute\0"
	.byte	0x50
	.byte	0x21
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x10
	.secrel32	.LASF3
	.byte	0x50
	.byte	0x29
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0xf
	.quad	.LBB2
	.quad	.LBE2-.LBB2
	.uleb128 0x1
	.ascii "end\0"
	.byte	0x87
	.byte	0xf
	.long	0x28e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -376
	.uleb128 0x1
	.ascii "value\0"
	.byte	0x88
	.byte	0xe
	.long	0xc6
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.byte	0
	.byte	0
	.uleb128 0x14
	.long	0x28e
	.long	0xa23
	.uleb128 0x15
	.long	0x7e
	.byte	0x6
	.byte	0
	.uleb128 0x16
	.ascii "split_fields\0"
	.byte	0x2f
	.byte	0xc
	.long	0xbf
	.quad	.LFB116
	.quad	.LFE116-.LFB116
	.uleb128 0x1
	.byte	0x9c
	.long	0xabb
	.uleb128 0x3
	.ascii "line\0"
	.byte	0x2f
	.byte	0x25
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.ascii "work\0"
	.byte	0x2f
	.byte	0x31
	.long	0x28e
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x8
	.secrel32	.LASF7
	.byte	0x2f
	.byte	0x3d
	.long	0x383
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.uleb128 0x3
	.ascii "max_fields\0"
	.byte	0x30
	.byte	0x1d
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 24
	.uleb128 0x1
	.ascii "saveptr\0"
	.byte	0x32
	.byte	0xb
	.long	0x28e
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x1
	.ascii "ptr\0"
	.byte	0x33
	.byte	0xb
	.long	0x28e
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.ascii "n\0"
	.byte	0x34
	.byte	0x9
	.long	0xbf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.uleb128 0x23
	.ascii "rtrim\0"
	.byte	0x1
	.byte	0x20
	.byte	0xd
	.quad	.LFB115
	.quad	.LFE115-.LFB115
	.uleb128 0x1
	.byte	0x9c
	.long	0xb03
	.uleb128 0x3
	.ascii "s\0"
	.byte	0x20
	.byte	0x19
	.long	0x28e
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x1
	.ascii "len\0"
	.byte	0x22
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0xa
	.quad	.LVL0
	.long	0xb55
	.byte	0
	.uleb128 0x16
	.ascii "is_exact_digits\0"
	.byte	0x10
	.byte	0xc
	.long	0xbf
	.quad	.LFB114
	.quad	.LFE114-.LFB114
	.uleb128 0x1
	.byte	0x9c
	.long	0xb55
	.uleb128 0x3
	.ascii "s\0"
	.byte	0x10
	.byte	0x28
	.long	0x261
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.ascii "n\0"
	.byte	0x10
	.byte	0x32
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x1
	.ascii "i\0"
	.byte	0x12
	.byte	0xc
	.long	0x6f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0x24
	.ascii "isspace\0"
	.ascii "__builtin_isspace\0"
	.byte	0x8
	.byte	0
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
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
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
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
	.uleb128 0x4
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
	.uleb128 0x5
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x9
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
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
	.uleb128 0xc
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
	.uleb128 0xd
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x11
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 323
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 5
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x6e
	.uleb128 0x8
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
	.uleb128 0x1a
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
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
	.uleb128 0x1d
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
	.uleb128 0x1e
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1f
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
	.uleb128 0x20
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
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
	.section	.debug_rnglists,"dr"
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL0:
	.byte	0x4
	.uleb128 .LBB9-.Ltext0
	.uleb128 .LBE9-.Ltext0
	.byte	0x4
	.uleb128 .LBB10-.Ltext0
	.uleb128 .LBE10-.Ltext0
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF5:
	.ascii "stats\0"
.LASF7:
	.ascii "fields\0"
.LASF3:
	.ascii "temperature\0"
.LASF4:
	.ascii "count\0"
.LASF2:
	.ascii "month\0"
.LASF6:
	.ascii "stats_count\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "temp_functions.c\0"
.LASF1:
	.ascii "C:\\Users\\logoz\\Documents\\Strata\\Workspace\\temp_stat\0"
	.ident	"GCC: (Rev5, Built by MSYS2 project) 16.1.0"
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	strcpy;	.scl	2;	.type	32;	.endef
	.def	strtok_r;	.scl	2;	.type	32;	.endef
	.def	atoi;	.scl	2;	.type	32;	.endef
	.def	strtol;	.scl	2;	.type	32;	.endef
	.def	realloc;	.scl	2;	.type	32;	.endef
	.def	fopen;	.scl	2;	.type	32;	.endef
	.def	fwrite;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
	.def	fclose;	.scl	2;	.type	32;	.endef
	.def	fgets;	.scl	2;	.type	32;	.endef
	.def	puts;	.scl	2;	.type	32;	.endef
