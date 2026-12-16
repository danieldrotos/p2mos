
	.cpu	p2

	;.include defs.asm
	
	.org	1
	
	mvzl	sp,stack
	jmp	init

	
	.seg	p2mos_init
init::
	call	ui_init
        call    uc_reset
        call    sim_stop
	jmp	main
	.ends
	
	
	.seg	p2mos_main
main::
main_cycle:
	mvzl	r0,0
	call	monitor_by_button
	ld	r0,sim_run
	sz	r0
	getf	r1
	NZ call	sim_do
	setf	r1
	Z call	ui_do
	jmp	main_cycle
	.ends
	

	.seg	data
base_addr::	.dd	0x00010000
	.ends

	
	.ds	512
stack:	.ds	1

	
