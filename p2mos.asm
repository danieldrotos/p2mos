
	.cpu	p2

	.org	1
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
	

	.ds	512
stack:	.ds	1
	
