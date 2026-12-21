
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
delim:	.dp	" \t\r\n"
ui_interpret::
	push	lr
	ces	eprints
	.dp	"\n"

	mvzl	r0,ui_cmd_line
	mvzl	r1,delim
	call	str_tok
	NC pop	pc

	mov	r0,r4
	
	ces	estr_eq		; HELP
	.dp	"help"
	C jmp	cmd_help
	ces	estr_eq
	.dp	"?"
	NC jmp	no_help
cmd_help:
	ces	eprints
	.dp	"help,?\n"
	ces	eprints
	.dp	"run,start,go,r,g [addr]\n"
	ces	eprints
	.dp	"stop\n"
	ces	eprints
	.dp	"pc [value]\n"
	ces	eprints
	.dp	"quit,exit\n"
	pop	pc
	
no_help:			
	ces	estr_eq		; RUN, START, GO, R, G
	.db	"r"
	C jmp	cmd_run
	ces	estr_eq
	.db	"g"
	C jmp	cmd_run
	ces	estr_eq
	.dp	"run"
	C jmp	cmd_run
	ces	estr_eq
	.dp	"start"
	C jmp	cmd_run
	ces	estr_eq
	.dp	"go"
	NC jmp	no_run
cmd_run:
	mvzl	r0,0
	mvzl	r1,delim
	call	str_tok
	NC jmp	run_noparam
	mov	r0,r4
	call	htoi
	st	r4,reg_pc
run_noparam:	
	ld	r1,reg_pc
	ces	eprintf
	.dp	"Start at 0x%04x\n"
	call	sim_start
	pop	pc

no_run:				
	ces	estr_eq		; STEP, S
	.dp	"s"
	C jmp	cmd_step
	ces	estr_eq
	.dp	"step"
	N jmp	no_step
cmd_step:
	ld	r1,reg_pc
	ces	eprintf
	.dp	"Step at 0x%04x\n"
	call	uc_load
	call	sim_exec_step
	call	uc_save
	call	uc_print_regs
	pop	pc
	
no_step:			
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
	mvzl	r0,0
	mvzl	r1,delim
	call	str_tok
	NC jmp	pc_noparam
	mov	r0,r4
	call	htoi
	st	r4,reg_pc
pc_noparam:	
	ld	r1,reg_pc
	ces	eprintf
	.dp	"pc 0x%04x\n"
	pop	pc

no_pc:
	ces	estr_eq		; REG
	.dp	"reg"
	NC jmp	no_reg
cmd_reg:
	call	uc_print_regs
	pop	pc
	
no_reg:
	ces	estr_eq
	.dp	"dis"
	C jmp	cmd_dis
	ces	estr_eq
	.dp	"dc"
	C jmp	cmd_dis
	ces	estr_eq
	.dp	"d"
	NC jmp	no_dis
cmd_dis:
	ld	r0,reg_pc
	call	disass
	pop	pc
	
no_dis:	
	ces	estr_eq		; Q, QUIT, EXIT
	.dp	"quit"
	C jmp	cmd_quit
	ces	estr_eq
	.db	"q"
	C jmp	cmd_quit
	ces	estr_eq
	.dp	"exit"
	NC jmp	no_quit
cmd_quit:
	call	exit
	pop	pc
	
no_quit:
	pop	pc
	.ends


	.seg	ui_data
ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
