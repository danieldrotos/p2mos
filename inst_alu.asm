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
	

	;; e8

inst_INX::
	inc	RX
	zeb	RX
	call	uc_X_nz
	pop	pc

	
	;; c8

inst_INY::
	inc	RY
	zeb	RY
	call	uc_Y_nz
	pop	pc

	

	;; c6 zp
	;; ce abs
	;; d6 zp,x
	;; de abs,x
	
inst_DEC::
	ld	r0,BASE,ADDR
	dec	r0
	zeb	r0
	st	r0,BASE,ADDR
	call	uc_R0_nz
	pop	pc
	

	;; ca

inst_DEX::
	dec	RX
	zeb	RX
	call	uc_X_nz
	pop	pc

	
	;; 88

inst_DEY::
	dec	RY
	zeb	RY
	call	uc_Y_nz
	pop	pc


	;; 21 (ind,x)
	;; 25 zp
	;; 29 imm
	;; 2d abs
	;; 31 (ind),y
	;; 35 zp,x
	;; 39 abs,y
	;; 3d abs,x

inst_AND::
	ld	r0,BASE,ADDR
	and	RA,r0
	zeb	RA
	call	uc_A_nz
	pop	pc


	;; 41 (ind,x)
	;; 45 zp
	;; 49 imm
	;; 4d abs
	;; 51 (ind),y
	;; 55 zp,x
	;; 59 abs,y
	;; 5d abs,x

inst_EOR::
	ld	r0,BASE,ADDR
	xor	RA,r0
	zeb	RA
	call	uc_A_nz
	pop	pc


	;; 01 (ind,x)
	;; 05 zp
	;; 09 imm
	;; 0d abs
	;; 11 (ind),y
	;; 15 zp,x
	;; 19 abs,y
	;; 1d abs,x
	
inst_ORA::
	ld	r0,BASE,ADDR
	or	RA,r0
	zeb	RA
	call	uc_A_nz
	pop	pc
