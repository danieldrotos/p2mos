	.cpu	p2

	.include defs.inc

	;; a1 (ind,x)
	;; a5 zp
	;; a9 i8
	;; ad abs
	
inst_LDA::
	ld	RA,BASE,ADDR	; read from memory, according to amode
	call	uc_A_nz
	pop	pc
	
