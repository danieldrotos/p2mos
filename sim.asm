	.cpu	p2

	.include defs.asm
	
	.seg	sim_start
sim.start::
	push	lr
	mvzl	r0,1
	st	r0,sim.run
	pop	pc
	.ends

	.seg	sim_stop
sim.stop::
	push	lr
	mvzl	r0,0
	st	r0,sim.run
	pop	pc
	.ends


	.seg	sim_data
sim.run::	.ds	1
	.ends
	
