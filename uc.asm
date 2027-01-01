	.cpu	p2

        .include defs.inc

	;; NV-B.DIZC
	;; 8421 8421
FN	=	0x80
FS	=	0x80
FV	=	0x40
FO	=	0x40
FB	=	0x10
FD	=	0x08
FI	=	0x04
FZ	=	0x02
FC	=	0x01
	
FNZ	=	0x0082
NFNZ	=	0xff7d
FSOZC	=	0x00c3
NFSOZC	=	0xff3c
FSZC	=	0x0083
NFSZC	=	0xff7c
	
NFN	=	0xff7f
NFS	=	0xff7f
NFV	=	0xffbf
NFO	=	0xffbf
NFB	=	0xffef
NFD	=	0xfff7
NFI	=	0xfffb	
NFZ	=	0xfffd
NFC	=	0xfffe
	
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


; do one operation according to actual state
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

	st      RPC,uc_inst_pc		; save PC of inst
        call    uc_fetch		; fetch inst code
	st	IR,uc_inst_code		; save code byte
	
	ld	r0,IR,infotab		; pick info word
	zeb	r0			; use addressing mode byte
	cmp	r0,15
	ule jmp	amod_ok
	call	amod_none
	jmp	jump_exec
amod_ok:	
	ld	r0,r0,uc_amod_tab 	; pick address of amod function 
	call	r0,0			; call addressing mode calculation
jump_exec:	
	ld      pc,IR,uc_itab		; jump to exec part
        .ends


	.seg	uc_decode
uc_amod_tab::
	.dd	amod_inv		; 0 
	.dd	amod_imm		; 1
	.dd	amod_abs		; 2
	.dd	amod_zp			; 3
	.dd	amod_acc		; 4
	.dd	amod_none		; 5
	.dd	amod_xi			; 6
	.dd	amod_yi			; 7
	.dd	amod_ix			; 8
	.dd	amod_iy			; 9
	.dd	amod_zx			; 10
	.dd	amod_zy			; 11
	.dd	amod_absx		; 12
	.dd	amod_absy		; 13
	.dd	amod_rel		; 14
	.dd	amod_ind		; 15

amod_inv:
	push	lr
	mvzl	ADDR,0
	pop	pc

amod_imm:
	push	lr
	mov	ADDR,RPC
	inc	RPC
	zew	RPC
	pop	pc

amod_abs:
	push	lr
	ld	ADDR,BASE,RPC	; low byte of addr
	inc	RPC
	zew	RPC
	ld	r0,BASE,RPC	; high byte of addr
	inc	RPC
	zew	RPC
	putb	ADDR,r0,1
	zew	ADDR
	pop	pc
	
amod_zp:
	push	lr
	ld	ADDR,BASE,RPC	; zp address
	zeb	ADDR		; is always 1 byte
	inc	RPC
	zew	RPC
	pop	pc
	
amod_acc:
	push	lr
	mvzl	ADDR,0
	pop	pc
	
amod_none::
	push	lr
	mvzl	ADDR,0
	pop	pc

	;; (ind,x)
amod_xi:
	push	lr
	ld	r0,BASE,RPC	; read offset
	inc	RPC
	zew	RPC
	add	r0,RX		; add to X
	zeb	r0		; truncate to 8 bit
	ld	ADDR,BASE,r0	; pick low byte
	inc	r0		; inc addess
	ld	r0,BASE,r0	; pick high byte
	putb	ADDR,r0,1	; conbine them
	zew	ADDR
	pop	pc

	;; (ind,y) -not in 6502
amod_yi:
	push	lr
	ld	r0,BASE,RPC	; read offset
	inc	RPC
	zew	RPC
	add	r0,RY		; add to Y
	zeb	r0		; truncate to 8 bit
	ld	ADDR,BASE,r0	; pick low byte
	inc	r0		; inc addess
	ld	r0,BASE,r0	; pick high byte
	putb	ADDR,r0,1	; conbine them
	zew	ADDR
	pop	pc

	;; (ind),x -not in 6502
amod_ix:
	push	lr
	ld	r0,BASE,RPC	; fetch zp address
	zeb	r0
	ld	ADDR,BASE,r0	; pick low byte
	inc	r0
	ld	r0,BASE,r0	; pick high byte
	putb	ADDR,r0,1	; combine them
	add	ADDR,RX		; index by X
	zew	ADDR
	pop	pc

	;; (ind),y
amod_iy:
	push	lr
	ld	r0,BASE,RPC	; fetch zp address
	zeb	r0
	ld	ADDR,BASE,r0	; pick low byte
	inc	r0
	ld	r0,BASE,r0	; pick high byte
	putb	ADDR,r0,1	; combine them
	add	ADDR,RY		; index by Y
	zew	ADDR
	pop	pc

	;; zp,x
amod_zx:
	push	lr
	ld	ADDR,BASE,RPC	; fetch ZP address
	inc	RPC
	zew	RPC
	add	ADDR,RX		; add X
	zeb	ADDR		; truncate to 8 bit
	pop	pc

	;; zp,y
amod_zy:
	push	lr
	ld	ADDR,BASE,RPC	; fetch ZP address
	inc	RPC
	zew	RPC
	add	ADDR,RY		; add Y
	zeb	ADDR		; truncate to 8 bit
	pop	pc

	;; abs,x
amod_absx:
	push	lr
	ld	ADDR,BASE,RPC	; fetch low byte
	inc	RPC
	zew	RPC
	ld	r0,BASE,RPC	; fetch high byte
	inc	RPC
	zew	RPC
	putb	ADDR,r0,1	; combine them
	add	ADDR,RX		; index by X
	zew	ADDR		; result trunced to 16 bits
	pop	pc

	;; abs,y
amod_absy:
	push	lr
	ld	ADDR,BASE,RPC	; fetch low byte
	inc	RPC
	zew	RPC
	ld	r0,BASE,RPC	; fetch high byte
	inc	RPC
	zew	RPC
	putb	ADDR,r0,1	; combine them
	add	ADDR,RY		; index by Y
	zew	ADDR		; result trunced to 16 bits
	pop	pc
	
amod_rel:
	push	lr
	ld	ADDR,BASE,RPC	; fetch offset
	inc	RPC
	zew	RPC
	seb	ADDR		; offset is int_8
	add	ADDR,RPC	; added to address of next inst
	zew	ADDR
	pop	pc
	
amod_ind:
	push	lr
	ld	r0,BASE,RPC	; fetch low of ind.addr
	inc	RPC
	zew	RPC
	ld	r1,BASE,RPC	; fetch high of ind.addr
	inc	RPC
	zew	RPC
	putb	r0,r1,1		; combine in r0
	zew	r0
	ld	ADDR,BASE,r0	; low byte of addr
	inc	r0
	zew	r0
	ld	r0,BASE,r0	; high byte of addr
	putb	ADDR,r0,1	; combine
	zew	ADDR
	pop	pc
	
	.ends
	

	.seg	uc_helpers
	;; Set N.Z flags accouring to A register
uc_A_nz::
	and	RF,NFNZ
	sz	RA
	Z or	RF,FZ
	test	RA,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to X register
uc_X_nz::
	and	RF,NFNZ
	sz	RX
	Z or	RF,FZ
	test	RX,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to X register
uc_Y_nz::
	and	RF,NFNZ
	sz	RY
	Z or	RF,FZ
	test	RY,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to R0 register
uc_R0_nz::
	and	RF,NFNZ
	sz	r0
	Z or	RF,FZ
	test	r0,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to R1 register
uc_R1_nz::
	and	RF,NFNZ
	sz	r1
	Z or	RF,FZ
	test	r1,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to R2 register
uc_R2_nz::
	and	RF,NFNZ
	sz	r2
	Z or	RF,FZ
	test	r2,0x80
	NZ or	RF,FS
	ret

	;; Set N.Z flags accouring to R3 register
uc_R3_nz::
	and	RF,NFNZ
	sz	r3
	Z or	RF,FZ
	test	r3,0x80
	NZ or	RF,FS
	ret
	.ends
	
	
	.seg	uc_INV
inst_INV::
	call	sim_stop
	pop	pc
	.ends
	

        .seg	uc_print_regs
uc_print_regs::
	push	lr
	ld	r1,reg_a
	mov	r2,r1
	mov	r3,r1
	mov	r4,r1
	mov	r0,r1
	call	isprint
	NC mvzl	r4,'.'
	ces	eprintf
	.dp	"A= $%02x %3d %+4d %c  "
	ld	r1,reg_x
	mov	r2,r1
	mov	r3,r1
	mov	r4,r1
	mov	r0,r1
	call	isprint
	NC mvzl	r4,'.'
	ces	eprintf
	.dp	"X= $%02x %3d %+4d %c  "
	ld	r1,reg_y
	mov	r2,r1
	mov	r3,r1
	mov	r4,r1
	mov	r0,r1
	call	isprint
	NC mvzl	r4,'.'
	ces	eprintf
	.dp	"Y= $%02x %3d %+4d %c  "
	ces	eprints
	.dp	"\n"
	ld	r1,reg_f
	ces	eprintf
	.dp	"P= %8b\n"
	ces	eprints
	.dp	"   NV BDIZC\n"
	ld	r1,reg_s
	ces	eprintf
	.dp	"S= $%02x\n"
	;ld	r1,reg_pc
	;ces	eprintf
	;.dp	"PC=$%04x    "
	;ld	BASE,base_addr
	;ld	r1,BASE,r1
	;zeb	r1
	;ces	eprintf
	;.dp	"$%02x\n"
	ld	r0,reg_pc
	call	disass
	pop	pc

	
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
uc_state::      .dd     UC_RUN	; state of CPU
uc_inst_pc::    .ds     1	; PC of inst (address of 1st byte)
uc_inst_code::	.ds	1	; code of inst (value of 1st byte)
        .ends


        .seg    uc_defs
UC_RUN          ==      0
UC_HALT         ==      1
UC_IDLE         ==      2
        .ends
        
