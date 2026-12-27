	.cpu	p2

	.include defs.inc
	
	.seg	disass_seg
	;; In : R0 address
	;; Out: R0 address of next instruction
disass::
	push	lr
	;push	r0
	push	r1
	push	r2
	push	r3
	push	BASE
	push	RPC
	push	IR
	ld	BASE,base_addr
	
	mov	RPC,r0		; save address in PC
	ld	IR,BASE,RPC	; pick first byte
	mov	r1,RPC		; save it in IR

	;; dump address of instruction
	ces	eprintf
	.db	"%04x "
dis_code:	
	;; dump code according to inst length
	ld	r0,IR,infotab	; load info word
	getbz	r0,r0,1		; pick length
	mvzl	r2,0		; byte count
	mov	r3,RPC		; start at PC (input address)
dump_cyc:	
	ld	r1,BASE,r3	; load code byte
	cmp	r2,r0		; check if length passed
	ULT jmp	dump_code	; if not, print byte
	ces	eprints		; otherwise print space
	.db	"   "
	jmp	dump_next
dump_code:
	ces	eprintf		; dump code byte in hex
	.dp	"%02x "
dump_next:
	inc	r3		; advance address
	zew	r3
	inc	r2		; advance byte counter
	cmp	r2,3		; longest inst is 3 bytes
	ULE jmp	dump_cyc

	;; dump mnemonic
	ld	r3,IR,disasstab ; pick mnemonic
	mvzl	r2,0		; char index
mnem_cyc:	
	getbz	r0,r3,r2	; get char
	sz	r0		; replace 0 with space
	Z mvzl	r0,0x20
	call	putchar		; print

	inc	r2		; advance index
	cmp	r2,4		; check if 4 chars was proced
	ULT jmp	mnem_cyc	; if not, continue

dump_amode:
	ld	r0,IR,infotab	; pick info word
	zeb	r0		; addressing mode byte
	cmp	r0,15
	ule jmp	dam_ok
	jmp	dam_done
dam_ok:	
	ld	r0,r0,dump_amod_tab
	call	r0,0
dam_done:	
	ces	eprints
	.db	"\n"

	;; calculate output value
	ld	r0,RPC,infotab
	getbz	r0,r0,1
	add	r0,RPC
	
	pop	IR
	pop	RPC
	pop	BASE
	pop	r3
	pop	r2
	pop	r1
	;pop	r0
	pop	pc
	.ends

	.seg	dump_amod
dump_amod_tab::
	.dd	dump_amod_inv
	.dd	dump_amod_imm
	.dd	dump_amod_abs
	.dd	dump_amod_zp
	.dd	dump_amod_acc
	.dd	dump_amod_none
	.dd	dump_amod_xi
	.dd	dump_amod_yi
	.dd	dump_amod_ix
	.dd	dump_amod_iy
	.dd	dump_amod_zx
	.dd	dump_amod_zy
	.dd	dump_amod_absx
	.dd	dump_amod_absy
	.dd	dump_amod_rel
	.dd	dump_amod_ind

dump_amod_get1:
	mov	r1,RPC
	inc	r1
	zew	r1
	ld	r1,BASE,r1
	ret

dump_amod_get2:
	push	r0
	mvzl	r1,0
	mov	r0,RPC
	inc	r0,
	zew	r0
	ld	r1,BASE,r0	; low
	inc	r0
	zew	r0
	ld	r0,BASE,r0	; high
	putb	r1,r0,1
	pop	r0
	ret
	
dump_amod_inv:
	push	lr
	ces	eprints
	.dp	"?"
	pop	pc
	
dump_amod_imm:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"#$%02x"
	pop	pc
	
dump_amod_abs:
	push	lr
	call	dump_amod_get2
	ces	eprintf
	.dp	"$%04x"
	pop	pc
	
dump_amod_zp:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"$%02x"
	pop	pc
	
dump_amod_acc:
	push	lr
	ces	eprints
	.dp	"ACC"
	pop	pc
	
dump_amod_none:
	push	lr
	pop	pc
	
dump_amod_xi:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"($%02x,x)"
	pop	pc
	
dump_amod_yi:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"($%02x,y)"
	pop	pc
	
dump_amod_ix:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"($%02x),x"
	pop	pc
	
dump_amod_iy:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"($%02x),y"
	pop	pc
	
dump_amod_zx:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"$%02x,x"
	pop	pc
	
dump_amod_zy:
	push	lr
	call	dump_amod_get1
	ces	eprintf
	.dp	"$%02x,y"
	pop	pc
	
dump_amod_absx:
	push	lr
	call	dump_amod_get2
	ces	eprintf
	.dp	"$%04x,x"
	pop	pc
	
dump_amod_absy:
	push	lr
	call	dump_amod_get2
	ces	eprintf
	.dp	"$%04x,y"
	pop	pc

dump_amod_rel:
	push	lr
	call	dump_amod_get1
	mov	r0,RPC
	add	r0,2
	zew	r0
	seb	r1
	add	r1,r0
	zew	r1
	ces	eprintf
	.dp	"$%04x"
	pop	pc
	
dump_amod_ind:
	push	lr
	call	dump_amod_get2
	ces	eprintf
	.dp	"($%04x)"
	pop	pc
	
	.ends
	
