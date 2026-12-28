	.cpu	p2

	.include defs.inc


self_jump_check:
	push	lr
	ld	r0,uc_inst_pc	; check self jump
	cmp	r0,ADDR
	EQ call	sim_stop
	pop	pc

	
	;; 4c abs
	;; 6c (ind)
inst_JMP:
	call	self_jump_check
	mov	RPC,ADDR
	pop	pc
	

	;; 90 rel
inst_BCC:
	clc
	test	RF,FC
	Z sec
	jmp	inst_branch


	;; b0 rel
inst_BCS:
	clc
	test	RF,FC
	NZ sec
	jmp	inst_branch


	;; f0 rel
inst_BEQ:
	clc
	test	RF,FZ
	NZ sec
	jmp	inst_branch


	;; d0 rel
inst_BNE:
	clc
	test	RF,FZ
	Z sec
	jmp	inst_branch


	;; 30 rel
inst_BMI:
	clc
	test	RF,FN
	NZ sec
	jmp	inst_branch


	;; 10 rel
inst_BPL:
	clc
	test	RF,FN
	Z sec
	jmp	inst_branch


	;; 50 rel
inst_BVC:
	clc
	test	RF,FV
	Z sec
	jmp	inst_branch


	;; 70 rel
inst_BVS:
	clc
	test	RF,FV
	NZ sec
	jmp	inst_branch


inst_branch:
	NC pop	pc
	call	self_jump_check
	mov	RPC,ADDR
	pop	pc
