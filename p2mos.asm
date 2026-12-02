
	.cpu	p2

	.include defs.asm
	
	.org	1
	mvzl	RF,0x1234
	jmp	init

	
	.seg	p2mos_init
init::
	mvzl	sp,stack
	jmp	main
	.ends
	
	
	.seg	p2mos_main
main::
main_cycle:
	mvzl	r0,0
	call	monitor_by_button
	jmp	main_cycle
	.ends
	

	.seg	data
base::		.dd	0x00010000
	.ends

	
	.ds	512
stack:	.ds	1
	
