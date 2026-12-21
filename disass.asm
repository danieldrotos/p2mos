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

	;; dump code according to inst length
	ld	r0,RPC,infotab	; load info word
	getbz	r0,r0,1		; pick length
	mvzl	r2,0
	mov	r3,RPC
dump_cyc:	
	ld	r1,BASE,r3
	cmp	r2,r0
	ULE jmp	dump_code
	ces	eprints
	.db	"   "
	jmp	dump_next
dump_code:
	ces	eprintf
	.dp	"%02x "
dump_next:
	inc	r3
	zew	r3
	inc	r2
	cmp	r2,r0
	ULE jmp	dump_cyc

	;; dump mnemonic
	ld	r3,IR,disasstab ; pick mnemonic
	mvzl	r2,0
mnem_cyc:	
	getbz	r0,r3,r2
	sz	r0
	Z mvzl	r0,0x20
	call	putchar

	inc	r2
	cmp	r2,4
	ULT jmp	mnem_cyc
	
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
	
