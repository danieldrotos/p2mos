	.cpu	p2

	.include defs.inc


	;; ea
	
inst_NOP::
        pop     pc


	;; 18

inst_CLC::
	and	RF,NFC
	pop	pc
	
