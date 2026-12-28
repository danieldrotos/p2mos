	.cpu	p2

	.include defs.inc

	
	.seg	sim_start
sim_start::
	push	lr
	mvzl	r0,1
	st	r0,sim_run
	pop	pc
	.ends


	.seg	sim_stop
sim_stop::
	push	lr
	mvzl	r0,0
	st	r0,sim_run
	pop	pc
	.ends


; simulate one step (one inst)
; requ: state loaded
        .seg    sim_exec_step
sim_exec_step::
        push    lr
        call    uc_do
        pop     pc
        .ends
        

; calls step by R0 times
; requ: state loaded
        .seg    sim_exec_steps
sim_exec_steps::
        push    lr
        st      r0,step_nr
step:
        ld      r0,step_nr
        sz      r0
        z pop   pc
        dec     r0
        st      r0,step_nr
	ld	r0,sim_run	; check if stopped inside an inst
	sz	r0
	Z pop	pc
        call    sim_exec_step
        jmp     step
        pop     pc
step_nr:        
        .ds     1
        .ends
        
        
; if run, then calls step by insts times with state loaded       
        .seg    sim_do_sim
sim_do::
        push    lr
        ld      r0,sim_run
        sz      r0
        z pop   pc
        call    uc_load
        ld      r0,sim_insts
        call    sim_exec_steps
        call    uc_save
        pop     pc
        .ends
        

; if run, then calls step one time with loaded state
        .seg    sim_do_step
sim_do_step::
        push    lr
        ld      r0,sim_run
        sz      r0
        z pop   pc
        call    uc_load
        call    sim_exec_step
        call    uc_save
        pop     pc
        .ends
        
        
	.seg	sim_data
sim_run::	.ds	1
sim_insts::     .dd     2
	.ends
	
