	.cpu	p2

	.include defs.inc


	;; ea
	
inst_NOP::
        pop     pc


	;; 18

inst_CLC::
	and	RF,NFC
	pop	pc
	

	;; d8

inst_CLD::
	and	RF,NFD
	pop	pc
	

	;; 58

inst_CLI::
	and	RF,NFI
	pop	pc
	

	;; b8

inst_CLV::
	and	RF,NFV
	pop	pc
	

	;; 38

inst_SEC::
	or	RF,FC
	pop	pc
	

	;; f8

inst_SED::
	or	RF,FD
	pop	pc
	

	;; 78

inst_SEI::
	or	RF,FI
	pop	pc
	
