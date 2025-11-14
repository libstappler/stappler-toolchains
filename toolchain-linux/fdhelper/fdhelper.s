	.file	"fdhelper.c"
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rax
	.cfi_def_cfa_offset 16
	cmpl	$2, %edi
	jne	.LBB0_4
# %bb.1:
	movq	8(%rsi), %rcx
	movzbl	(%rcx), %edx
	incq	%rcx
	xorl	%eax, %eax
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	leal	-48(%rdx), %esi
	andb	$-33, %dl
	addb	$-55, %dl
	cmpb	$10, %sil
	movzbl	%sil, %esi
	movzbl	%dl, %edx
	cmovbl	%esi, %edx
	movq	%rax, %rsi
	shlq	$4, %rsi
	movsbq	%dl, %rax
	orq	%rsi, %rax
	movzbl	(%rcx), %edx
	incq	%rcx
	testb	%dl, %dl
	jne	.LBB0_2
# %bb.3:
	movq	dlopen@GOTPCREL(%rip), %rcx
	movq	%rcx, funcs(%rip)
	leaq	funcs(%rip), %rdi
	movq	dlsym@GOTPCREL(%rip), %rcx
	movq	%rcx, funcs+8(%rip)
	movq	dlclose@GOTPCREL(%rip), %rcx
	movq	%rcx, funcs+16(%rip)
	movq	dlerror@GOTPCREL(%rip), %rcx
	movq	%rcx, funcs+24(%rip)
	callq	*%rax
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_4:
	.cfi_def_cfa_offset 16
	leaq	.L.str(%rip), %rsi
	movl	$8, %edx
	movl	$1, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	funcs,@object                   # @funcs
	.bss
	.globl	funcs
	.p2align	4, 0x0
funcs:
	.zero	32
	.size	funcs, 32

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Success\n"
	.size	.L.str, 9

	.ident	"clang version 21.1.4 (git@github.com:libstappler/stappler-toolchains.git 17c75e811093704120ba28f549a60d59811b43fa)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym dlopen
	.addrsig_sym dlsym
	.addrsig_sym dlclose
	.addrsig_sym dlerror
	.addrsig_sym funcs
