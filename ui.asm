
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
cmd_tab_item:	.ds	1
cmd_tab_str:	.ds	1
cmd_tab_idx:	.ds	1
cmd_str:	.ds	1
cmd_idx:	.ds	1
ui_interpret2:
	push	lr
	st	r0,cmd_str
	mvzl	r0,0
	st	r0,cmd_idx
	mvzl	r0,cmd_tab
	st	r0,cmd_tab_item
cmd_tab_cyc:
	ld	r0,cmd_tab_item
	inc	r0
	st	r0,cmd_tab_str
	mvzl	r0,0
	st	r0,cmd_tab_idx
cmd_tab_compare:	
	call	cmd_get_chars
	call	cmd_both_eos
	C jmp	cmd_tab_found
	call	cmd_any_eos
	C jmp	cmd_tab_next_item
	cmp	r2,r3
	NEQ jmp	cmd_tab_next_item
	jmp	cmd_tab_compare
	
cmd_tab_next_item:	
cmd_tab_found:	
cmd_tab_end:	
	pop	pc

cmd_get_chars:
	push	lr
	ld	r0,cmd_str
	ld	r1,cmd_idx
	call	str_getchar
	mov	r2,r4
	ld	r0,cmd_tab_str
	ld	r1,cmd_tab_idx
	call	str_getchar
	mov	r3,r4
	pop	pc

cmd_both_eos:
	push	lr
	push	r0
	sz	r2
	NZ jmp	cmd_be_false
	cmp	r3,44 		; comma
	EQ jmp	cmd_be_true
	sz	r3
	NZ jmp	cmd_be_false
cmd_be_true:
	sec
	jmp	cmd_be_ret
cmd_be_false:
	clc
cmd_be_ret:	
	pop	r0
	pop	pc

cmd_any_eos:
	push	lr
	sz	r2
	Z jmp	cmd_ae_true
	cmp	r3,44
	EQ jmp	cmd_ae_true
	sz	r3
	Z jmp	cmd_ae_true
cmd_ae_false:
	clc
	jmp	cmd_ae_ret
cmd_ae_true:
	sec
cmd_ae_ret:	
	pop	pc
	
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
cmd_help::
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
cmd_run::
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
cmd_step::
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
cmd_stop::
	call	sim_stop
	pop	pc

no_stop:		
	ces	estr_eq		; PC
	.dp	"pc"
	NC jmp	no_pc
cmd_pc::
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
cmd_reg::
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
cmd_dis::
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
cmd_quit::
	call	exit
	pop	pc
	
no_quit:
	pop	pc
	.ends


	.seg	ui_data
cmd_tab::
	.dd	cmd_help
	.dp	"help,?"
	.dd	cmd_run
	.dp	"run,go,g"
	.dd	cmd_stop
	.dp	"stop"
	.dd	cmd_step
	.dp	"step,s"
	.dd	cmd_pc
	.dp	"pc"
	.dd	cmd_pc
	.dp	"pc"
	.dd	cmd_reg
	.dp	"reg,r"
	.dd	cmd_dis
	.dp	"dis,dc"
	.dd	cmd_quit
	.dp	"exit,quit,q"
	.dd	0
	
ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
