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


	;; 61 (ind,x)
	;; 65 zp
	;; 69 imm
	;; 6d abs
	;; 71 (ind),y
	;; 75 zp,x
	;; 79 abs,y
	;; 7d abs,x
	
inst_ADC::
	ld	r0,BASE,ADDR
	test	RF,FD
	jnz	adc_bcd
adc_bin:
	test	RF,FC
	Z clc
	NZ sec
	mov	r1,RA		; op1= R1
	adc	RA,r0		; op2= R0

	and	RF,NFSOZC
	test	RA,0x100
	NZ or	RF,FC

	;; O = ~(op1 ^ op2) & (op1 ^ res)
	xor	R0,R1		; op2= op2^op1 -> R0
	not	R0		; ~R0
	xor	R1,RA		; op1= op1^res -> R1
	and	R0,R1		; R0[7] -> O
	test	R0,0x80
	NZ or	RF,FO

	jmp	adc_ret

adc_bcd:
	mov	r1,RA
	and	r0,0xff0f
	and	r1,0xff0f
	test	RF,FC
	Z clc
	NZ sec
	adc	r0,r1
	mvzl	r3,0
	cmp	r0,9
	UGT plus r0,6
	UGT mvzl r3,0x10
	and	r0,0xf
	mov	r2,r0
	ld	r0,BASE,ADDR
	mov	r1,RA
	and	r0,0xfff0
	and	r1,0xfff0
	add	r0,r1
	add	r0,r3
	and	r0,0xfff0
	cmp	r0,0x90
	UGT plus r0,0x60
	and	r0,r2
	mov	RA,r0

	and	RF,NFSOZC
	test	r0,0x100
	NZ or	RF,FC
	;; TODO: set O flag
adc_ret:
	zeb	RA
	call	uc_A_nz
	pop	pc
	

	;; e1 (ind,x)
	;; e5 zp
	;; e9 imm
	;; ed abs
	;; f1 (ind),y
	;; f5 zp,x
	;; f9 abs,y
	;; fd abs,x
	
inst_SBC:
	ld	r0,BASE,ADDR
	test	RF,FD
	NZ jmp	sbc_bcd
sbc_bin:
	mov	r1,RA		; res (R1)= RA-Op
	sub	r1,r0
	test	RF,FC		; res= RA-Op-1+C
	Z sub	r1,1
	mov	r2,RA		; R2= ~RA
	not	r2
	and	r2,r0		; ~RA & Op
	and	r2,r1		; ~RA & Op & Res --> R2
	mov	r3,r1		; R3= ~res
	not	r3
	mov	r4,r0		; R4= ~Op
	not	r4
	and	r3,r4		; R3= ~res & ~Op
	and	r3,RA		; R3= ~res & ~Op & RA
	or	r2,r3		; R2= (~RA & Op & Res) | (~res & ~Op & RA)
	and	RF,NFSOZC	; Clear all alu flags
	test	r2,0x80		; Set V according to R2
	NZ or	RF,FV
	cmp	r1,0x100	; C= res<0x100
	ULT or	RF,FC
	zeb	r1		; truncate result to 8 bits
	sz	r1		; Z= res==0
	Z or	RF,FZ
	test	r1,0x80		; S= res&0x80
	NZ or	RF,FS
	mov	RA,r1		; store res to ACC
	pop	pc
sbc_bcd:
	pop	pc
	

	;; r0: op1
	;; r0: res
	
inst_cmp:
	ld	r1,BASE,ADDR
	and	RF,NFSZC	; V flag is not changed
	sub	r0,r1
	cmp	r0,0x100
	ULT or	RF,FC
	zeb	r0
	sz	r0
	Z or	RF,FZ
	test	r0,0x80
	NZ or	RF,FS
	pop	pc


	;; c1 (ind,x)
	;; c5 zp
	;; c9 imm
	;; cd abs
	;; d1 (ind),y
	;; d5 zp,x
	;; d9 abs,y
	;; dd abs,x
	
inst_CMP:
	mov	r0,RA
	jmp	inst_cmp

	;; e0 imm
	;; e3 zp
	;; ec abs

inst_CPX:
	mov	r0,RX
	jmp	inst_cmp


	;; c0 imm
	;; c4 zp
	;; cc abs

inst_CPY:
	mov	r0,RY
	jmp	inst_cmp
	
	
