	.cpu	p2

.include defs.asm

	.seg	uc_save
uc.save::
	st	RA,reg_a
	st	RX,reg_x
	st	RY,reg_y
	st	RPC,reg_pc
	st	RSP,reg_sp
	st	RF,reg_psw
	ret
	.ends

	
	.seg	uc_load
uc.load::
	ld	BASE,base
	ld	RA,reg_a
	ld	RX,reg_x
	ld	RY,reg_y
	ld	RPC,reg_pc
	ld	RSP,reg_sp
	ld	RF,reg_psw
	ret
	.ends

	
	.seg	uc_state
	;; Content of simulated CPU
reg_a::		.ds	1	; register A: 8 bit
reg_y::		.ds	1	; register Y: 8 bit
reg_x::		.ds	1	; register X: 8 bit
reg_p::
reg_pc::	.ds	1	; register PC: 16 bit
reg_s::
reg_sp::	.ds	1	; register SP: 8 bit
reg_f::
reg_psw::	.ds	1	; register PSW: 8 bit
	.ends

