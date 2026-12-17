	.cpu	p2

	.include defs.inc


	;; e6 zp
	;; ee abs
	;; f6 zp,x
	;; fe abs,x
	
inst_INC::
	ld	r0,BASE,ADDR
	inc	r0
	zeb	r0
	st	r0,BASE,ADDR
	call	uc_R0_nz
	pop	pc
	
