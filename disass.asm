	.cpu	p2

	.include defs.inc
	
	.seg	disass_seg
	;; In: R0 address
disass::
	push	lr
	call	uc_load
	mov	RPC,r0		; save address in PC
	ld	IR,BASE,RPC	; pick first byte
	mov	r1,RPC
	ces	eprintf
	.db	"%04x "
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
	pop	pc
	.ends
	
