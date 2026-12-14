
	.cpu	p2

	.seg	ui_init
ui_init::
	push	lr
	mvzl	r0,ui_cmd_line
	mvzl	r1,100
	call	le_init
	mvzl	r0,1
	st	r0,ui_inited
	call	ui_prompt
	pop	pc
	.ends


	.seg	ui_prompt
ui_prompt::
	push	lr
	ces	eprints
	.dp	"p2mos> "
	pop	pc
	.ends

	
	.seg	ui_do_ui
ui_do::
	push	lr
	ld	r0,ui_inited
	sz	r0
	Z call	ui_init

	call	le_read
	NC pop	pc
	
	call	ui_interpret
	call	ui_prompt
	pop	pc
	.ends


	.seg	ui_interpret
ui_interpret::
	push	lr
	ces	eprints
	.dp	"\n"

	mvzl	r0,ui_cmd_line

	ces	estr_eq		; RUN, START
	.dp	"run"
	NC jmp	no_run
cmd_run:
	ld	r1,reg_pc
	ces	eprintf
	.dp	"Start at 0x%04x\n"
	call	sim_start
	pop	pc

no_run:	
	ces	estr_eq
	.dp	"start"
	NC jmp	no_start
	jmp	cmd_run

no_start:	
	ces	estr_eq		; STOP
	.dp	"stop"
	NC jmp	no_stop
cmd_stop:
	call	sim_stop
	pop	pc

no_stop:	
	ces	estr_eq		; PC
	.dp	"pc"
	NC jmp	no_pc
cmd_pc:
	ld	r1,reg_pc
	ces	eprintf
	.dp	"pc 0x%04x\n"
	pop	pc

no_pc:	
	pop	pc
	.ends


	.seg	ui_data
ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
