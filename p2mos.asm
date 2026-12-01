
	.cpu	p2

	.req	RA  , r7
	.req	RY  , r8
	.req	RX  , r9
	.req	RP  , r10
	.req	RPC , r10
	.req	RS  , r11
	.req	RSP , r11
	.req	RF  , r12
	.req	RPSW, r12
	
	.org	1
	mvzl	RF,0x1234
	jmp	init

	
	.seg	p2mos_init
init::
	mvzl	sp,stack
	jmp	main
	.ends
	
	
	.seg	p2mos_main
main::
main_cycle:
	mvzl	r0,0
	call	monitor_by_button
	jmp	main_cycle
	.ends
	

	.seg	p2mos_save
save::
	st	RA,reg_a
	st	RX,reg_x
	st	RY,reg_y
	st	RPC,reg_pc
	st	RSP,reg_sp
	st	RF,reg_psw
	ret
	.ends

	.seg	p2mos_load
load::
	ld	RA,reg_a
	ld	RX,reg_x
	ld	RY,reg_y
	ld	RPC,reg_pc
	ld	RSP,reg_sp
	ld	RF,reg_psw
	ret
	.ends
	
	.seg	p2mos_state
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

	
	.ds	512
stack:	.ds	1
	
