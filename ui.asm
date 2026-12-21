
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

	mov	r0,r4
	call	ui_interpret2
	call	ui_prompt
	pop	pc
	.ends


	.seg	ui_interpret
delim:	.dp	" \t\r\n"
cmd_tab_item:	.ds	1
cmd_tab_str:	.ds	1
;cmd_tab_idx:	.ds	1	; use R5
cmd_str:	.ds	1
;cmd_idx:	.ds	1	; use R6
ui_interpret2::
	push	lr
	ces	eprints
	.dp	"\n"
	
	mvzl	r0,ui_cmd_line
	mvzl	r1,delim
	call	str_tok
	NC pop	pc

	mov	r0,r4
	st	r0,cmd_str
	mvzl	r0,cmd_tab	; start with first tab item
	st	r0,cmd_tab_item
	mvzl	r5,0		; tab_idx= 0
cmd_tab_cyc:
	mvzl	r6,0		; cmd_idx= 0
	ld	r0,cmd_tab_item	; start of item string
	inc	r0		; is after item address
	st	r0,cmd_tab_str
cmd_tab_compare:	
	call	cmd_get_chars
	call	cmd_both_eos
	C jmp	cmd_tab_found

	cmp	r3,7
	EQ jmp	cmd_tab_next_item
	cmp	r3,0
	EQ jmp	cmd_tab_next_item
	
	call	cmd_any_eos
	C jmp	cmd_tab_next_substr
	cmp	r2,r3
	NE jmp	cmd_tab_next_substr
	inc	r6
	inc	r5
	jmp	cmd_tab_compare

	;; forward to next substring in actual item
cmd_tab_next_substr:
	mvzl	r6,0		; rewind cmd string
cmd_tab_nss_cyc:
	ld	r0,cmd_tab_str
	mov	r1,r5
	call	str_getchar
	cmp	r4,44
	EQ jmp	cmd_tab_nss_comma
	sz	r4
	Z jmp	cmd_tab_nss_zero
	;; no comma or zero, just go forward
	inc	r5		; tab_idx++
	jmp	cmd_tab_nss_cyc
	;; comma: one more step and jump back
cmd_tab_nss_comma:
	inc	r5		; tab_idx++
	;; zero: just go back and main cycle
	;; will step to next item
cmd_tab_nss_zero:
	jmp	cmd_tab_compare

	;; start scan a new item
cmd_tab_next_item:
	mvzl	r5,0		; tab_idx= 0
	ld	r0,cmd_tab_str	; next item= tab_str+len
	call	str_size
	add	r0,r4
	st	r0,cmd_tab_item
	ld	r0,r0		; check item address
	sz	r0
	NZ jmp	cmd_tab_cyc	; non-zero: go on
cmd_tab_unknown:
	ces	eprints		; if item address is zero
	.dp	"unknown command\n"
	pop	pc

	;; command name found in item string
cmd_tab_found:	
	ld	r0,cmd_tab_item	; jump to command
	ld	pc,r0		; and finish interpreter there

cmd_get_chars:
	push	lr
	ld	r0,cmd_str
	mov	r1,r6		; cmd_idx
	call	str_getchar
	mov	r2,r4
	ld	r0,cmd_tab_str
	mov	r1,r5		; tab_idx
	call	str_getchar
	mov	r3,r4
	pop	pc

cmd_both_eos:
	sz	r2		; check cmd eos?
	NZ jmp	cmd_be_false	; if no, then false
cmd_tab_eos:			; check tab_str eos?
	cmp	r3,44 		; comma
	EQ jmp	cmd_be_true
	cmp	r3,7		; eos in tab_str
	EQ jmp	cmd_be_true
	cmp	r3,0		; or zero
	EQ jmp	cmd_be_true
cmd_be_false:
	clc
	ret
cmd_be_true:
	sec
	ret

cmd_any_eos:
	sz	r2		; check cmd eos?
	Z jmp	cmd_be_true	; yes, true
	jmp	cmd_tab_eos	; otherwise check tab_str
	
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
	mvzl	r5,cmd_tab
	inc	r5
	mvzl	r1,0
cmd_help_cycle:	
	mov	r0,r5
	call	str_getchar
	mov	r0,r4
	sz	r0
	Z jmp	cmd_help_eos
	cmp	r0,7
	NE call	putchar
	inc	r1
	jmp	cmd_help_cycle
cmd_help_eos:
	ces	eprints
	.db	"\n"
	mov	r0,r5
	call	str_size
	add	r5,r4
	inc	r5
	ld	r0,r5
	sz	r0
	Z pop	pc
	mvzl	r1,0
	jmp	cmd_help_cycle
	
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
	.dp	"help,?\a         print this help"
	.dd	cmd_run
	.dp	"run,start,go,g\a start simulation"
	.dd	cmd_stop
	.dp	"stop\a           stop simulation"
	.dd	cmd_step
	.dp	"step,s\a         execute one instruction"
	.dd	cmd_pc
	.dp	"pc\a [value]     get/set PC value"
	.dd	cmd_reg
	.dp	"reg,r\a          print registers"
	.dd	cmd_dis
	.dp	"dis,dc\a         disassemble"
	.dd	cmd_quit
	.dp	"exit,quit,q\a    quit simulator"
	.dd	0

	
ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
