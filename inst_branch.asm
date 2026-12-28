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
	
