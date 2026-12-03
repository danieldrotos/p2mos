
	.cpu	p2

	;.include defs.asm
	
	.org	1
	
	mvzl	sp,stack
	jmp	init

	
	.seg	p2mos_init
init::
        call    uc_reset
        call    sim_start
	jmp	main
	.ends
	
	
	.seg	p2mos_main
main::
main_cycle:
	mvzl	r0,0
	call	monitor_by_button
        call    sim_do
	jmp	main_cycle
	.ends
	

	.seg	data
base_addr::	.dd	0x00010000
	.ends

	
	.ds	512
stack:	.ds	1
	
