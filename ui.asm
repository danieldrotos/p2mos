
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

	ces	estr_eq
	.dp	"run"
	C jmp	cmd_run

	ces	estr_eq
	.dp	"start"
	C jmp	cmd_run

	ces	estr_eq
	.dp	"stop"
	C jmp	cmd_stop
	
	ces	estr_eq
	.dp	"pc"
	C jmp	cmd_pc
	
	pop	pc
	.ends


	.seg	ui_commands
cmd_run::
	ld	r1,reg_pc
	ces	eprintf
	.dp	"Start at 0x%04x\n"
	call	sim_start
	pop	pc

cmd_stop::
	call	sim_stop
	pop	pc

cmd_pc::
	ld	r1,reg_pc
	ces	eprintf
	.dp	"pc 0x%04x\n"
	pop	pc
	
	.ends

	
	.seg	ui_data
ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
