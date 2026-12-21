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
	
