	.cpu	p2

	.include defs.inc

	;; a1 (ind,x)
	;; a5 zp
	;; a9 imm
	;; ad abs
	;; b1 (ind),y
	;; b5 zp,x
	;; b9 abs,y
	;; bd abs,x
	
inst_LDA::
	ld	RA,BASE,ADDR	; read from memory, according to amode
	call	uc_A_nz
	pop	pc
	

	;; 81 (ind,x)
	;; 8d abs
	;; 95 zp,x
	;; 99 abs,y
	;; 9d abs,x
	
inst_STA::
	st	RA,BASE,ADDR	; write to memory at amode address
	pop	pc

	
	;; a2 imm
	;; a6 zp
	;; ae abs
	;; b6 zp,y
	;; be abs,y
	
inst_LDX::
	ld	RX,BASE,ADDR	; read from memory, with amode
	call	uc_X_nz
	pop	pc
	

	;; 86 zp
	;; 8e abs
	;; 96 zp,y
	
inst_STX::
	st	RX,BASE,ADDR	; write to memory at amode address
	pop	pc


	;; a0 imm
	;; a4 zp
	;; ac abs
	;; b4 zp,x
	;; bc abs,x
	
inst_LDY::
	ld	RY,BASE,ADDR	; read from memory, with amode
	call	uc_Y_nz
	pop	pc


	;; 84 zp
	;; 86 abs
	;; 94 zp,x
	
inst_STY::
	st	RY,BASE,ADDR	; write to memory at amode address
	pop	pc


	;; 98

inst_TYA::
	mov	RA,RY
	call	uc_A_nz
	pop	pc


	;; aa

inst_TAX::
	mov	RX,RA
	call	uc_X_nz
	pop	pc


	;; ba

inst_TSX::
	mov	RX,RS
	call	uc_X_nz
	pop	pc


	;; 8a

inst_TXA::
	mov	RA,RX
	call	uc_A_nz
	pop	pc


	;; 9a

inst_TXS::
	mov	RS,RX
	pop	pc


	;; 48
	
inst_PHA:
	mov	r2,BASE
	or	r2,0x0100
	st	RA,r2,RSP
	dec	RSP
	zeb	RSP
	pop	pc


	;; 08
	
inst_PHP:
	mov	r2,BASE
	or	r2,0x0100
	st	RF,r2,RSP
	dec	RSP
	zeb	RSP
	pop	pc
	

	;; 68

inst_PLA:
	mov	r2,BASE
	or	r2,0x0100
	inc	RSP
	zeb	RSP
	ld	RA,r2,RSP
	zeb	RA
	call	uc_A_nz
	pop	pc


	;; 28

inst_PLP:
	mov	r2,BASE
	or	r2,0x0100
	inc	RSP
	zeb	RSP
	ld	RF,r2,RSP
	zeb	RF
	and	RF,0xffdf
	pop	pc
	
