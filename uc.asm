	.cpu	p2

        .include defs.asm


	.seg	uc_save
uc_save::
	st	RA,reg_a
	st	RX,reg_x
	st	RY,reg_y
	st	RPC,reg_pc
	st	RSP,reg_sp
	st	RF,reg_psw
	ret
	.ends

	
	.seg	uc_load
uc_load::
	ld	BASE,base_addr
	ld	RA,reg_a
	ld	RX,reg_x
	ld	RY,reg_y
	ld	RPC,reg_pc
	ld	RSP,reg_sp
	ld	RF,reg_psw
	ret
	.ends


; reset CPU
        .seg    uc_reset
uc_reset::
        push    lr
        zeb     RX
        zeb     RY
        zeb     RA
        zeb     RSP
        zew     RPC
        zeb     RF
        mvzl    RPC,0
        call    uc_save
        pop     pc
        .ends
        
        
; fetch one byte to IR, PC++
        .seg    uc_fetch
uc_fetch::
        ld      IR,BASE,RPC
        zeb     IR
        inc     RPC
        zew     RPC
        ret
        .ends
        
        
; execute one instruction
        .seg    uc_exec_inst
uc_exec_inst::
        push    lr
        st      RPC,uc_inst_pc
        call    uc_fetch
        ld      pc,IR,uc_itab
        .ends
        

; do one operation accordint to actual state
        .seg    uc_do
uc_do::
        push    lr
        ld      r0,uc_state
        cmp     r0,UC_RUN
        jnz     no_run
do_run:
        call    uc_exec_inst
        pop     pc
no_run:
        cmp     r0,UC_HALT
        jnz     no_halt
do_halt:
        pop     pc
no_halt:
        cmp     r0,UC_IDLE
        jnz     no_idle
do_idle:
        pop     pc
no_idle:
        pop     pc
        .ends
        
        
        .seg    uc_NOP
inst_NOP::
        pop     pc
        .ends
        
        
        
	.seg	uc_state
	;; Content of simulated CPU
reg_a::		.dd	0	; register A: 8 bit
reg_y::		.dd	0	; register Y: 8 bit
reg_x::		.dd	0	; register X: 8 bit
reg_p::
reg_pc::	.dd	0	; register PC: 16 bit
reg_s::
reg_sp::	.dd	0	; register SP: 8 bit
reg_f::
reg_psw::	.dd	0	; register PSW: 8 bit
	.ends


        .seg    uc_data
uc_inst_pc::    .ds     1
uc_state::      .dd     UC_RUN
        .ends


        .seg    uc_defs
UC_RUN          ==      0
UC_HALT         ==      1
UC_IDLE         ==      2
        .ends
        
