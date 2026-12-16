	.cpu	p2

	.include defs.inc
	
	;; a9 i8
inst_LDA_imm::
	ld	RA,BASE,ADDR
	call	uc_A_nz
	pop	pc
	
