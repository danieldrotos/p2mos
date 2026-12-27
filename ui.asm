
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
	call	ui_interpret
	call	ui_prompt
	pop	pc
	.ends


	.seg	ui_interpret
;tab_item:	.ds	1	; use R7
;tab_str:	.ds	1	; use R8
;tab_idx:	.ds	1	; use R5
;cmd_str:	.ds	1	; use R9
;cmd_idx:	.ds	1	; use R6
ui_interpret::
	push	lr
	ces	eprints
	.dp	"\n"
	
	mvzl	r0,ui_cmd_line
	mvzl	r1,delim
	call	str_tok
	NC pop	pc

	mov	r0,r4
	mov	r9,r0
	mvzl	r0,cmd_tab	; start with first tab item
	mov	r7,r0
	mvzl	r5,0		; tab_idx= 0
tab_cyc:
	mvzl	r6,0		; cmd_idx= 0
	mov	r0,r7		; start of item string
	inc	r0		; is after item address
	mov	r8,r0
tab_compare:	
	call	get_chars
	call	both_eos
	C jmp	tab_found

	cmp	r3,7
	EQ jmp	next_item
	cmp	r3,0
	EQ jmp	next_item
	
	call	any_eos
	C jmp	next_substr
	cmp	r2,r3
	NE jmp	next_substr
	inc	r6
	inc	r5
	jmp	tab_compare

	;; forward to next substring in actual item
next_substr:
	mvzl	r6,0		; rewind cmd string
nss_cyc:
	mov	r0,r8
	mov	r1,r5
	call	str_getchar
	cmp	r4,44
	EQ jmp	nss_comma
	sz	r4
	Z jmp	nss_zero
	;; no comma or zero, just go forward
	inc	r5		; tab_idx++
	jmp	nss_cyc
	;; comma: one more step and jump back
nss_comma:
	inc	r5		; tab_idx++
	;; zero: just go back and main cycle
	;; will step to next item
nss_zero:
	jmp	tab_compare

	;; start scan a new item
next_item:
	mvzl	r5,0		; tab_idx= 0
	mov	r0,r8		; next item= tab_str+len
	call	str_size
	add	r0,r4
	mov	r7,r0
	ld	r0,r0		; check item address
	sz	r0
	NZ jmp	tab_cyc		; non-zero: go on
unknown_command:
	ces	eprints		; if item address is zero
	.dp	"unknown command\n"
	pop	pc

	;; command name found in item string
tab_found:	
				; jump to command
	ld	pc,r7		; and finish interpreter there

get_chars:
	push	lr
	mov	r0,r9		; cmd_str
	mov	r1,r6		; cmd_idx
	call	str_getchar
	mov	r2,r4
	mov	r0,r8		; tab_str
	mov	r1,r5		; tab_idx
	call	str_getchar
	mov	r3,r4
	pop	pc

both_eos:
	sz	r2		; check cmd eos?
	NZ jmp	be_false	; if no, then false
tab_eos:			; check tab_str eos?
	cmp	r3,44 		; comma
	EQ jmp	be_true
	cmp	r3,7		; eos in tab_str
	EQ jmp	be_true
	cmp	r3,0		; or zero
	EQ jmp	be_true
be_false:
	clc
	ret
be_true:
	sec
	ret

any_eos:
	sz	r2		; check cmd eos?
	Z jmp	be_true		; yes, true
	jmp	tab_eos		; otherwise check tab_str
	.ends


	.seg	cmd_help
;;;
;;; HELP
;;; 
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
	.ends

	
	.seg	cmd_run
;;;
;;; RUN
;;; 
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
	.ends


	.seg	cmd_step
;;;
;;; STEP
;;; 
cmd_step::
	ld	r1,reg_pc
	ces	eprintf
	.dp	"Step at 0x%04x\n"
	call	uc_load
	call	sim_exec_step
	call	uc_save
	call	uc_print_regs
	pop	pc
	.ends
	

	.seg	cmd_stop
cmd_stop::
	call	sim_stop
	pop	pc
	.ends
	

	.seg	cmd_pc
;;;
;;; PC
;;; 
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
	.ends

	
	.seg	cmd_reg
;;;
;;; REG
;;; 
cmd_reg::
	call	uc_print_regs
	pop	pc
	.ends

	
	.seg	cmd_dis
;;;
;;; DIS
;;; 
dis_lines:	.ds	1	; nuof lines to print (or 0)
dis_start:	.ds	1	; start address
dis_end:	.ds	1	; end address (if lines==0)
dis_printed:	.ds	1	; nuof lines printed so far
dis_last:	.dd	0	; address to continue on
cmd_dis::
	mvzl	r1,20		; 20 lines by default
	st	r1,dis_lines
	mvzl	r1,0		; end address is unused by default
	st	r1,dis_end
	st	r1,dis_printed	; nothing printed yet
	;; check parameters
	mvzl	r0,0
	mvzl	r1,delim
	call	str_tok
	NC jmp	dis_noparam
	;; we have some parameters
dis_param:
	mov	r0,r4
	ces	estr_eq
	.dp	"pc"
	NC jmp	dis_got_number
dis_got_pc:
	ld	r0,reg_pc
	st	r0,dis_start
	jmp	dis_check_second
dis_got_number:	
	mov	r0,r4
	call	htoi
	st	r4,dis_start
	;; check for second parameter
dis_check_second:	
	mvzl	r0,0
	mvzl	r1,delim
	call	str_tok
	NC jmp	dis_do
dis_got_second:
	mov	r0,r4		; convert to number
	call	htoi
	st	r4,dis_end	; and use as end address
	mvzl	r0,0		; lines will skipped this case
	st	r0,dis_lines
	jmp	dis_do
dis_noparam:
	ld	r0,dis_last
	sz	r0
	Z ld	r0,reg_pc
	st	r0,dis_start
	;jmp	dis_do
dis_do:
	ld	r0,dis_start
dis_cycle:
	call	disass
	ld	r2,dis_printed
	inc	r2
	st	r2,dis_printed
	ld	r1,dis_lines
	sz	r1
	Z jmp	dis_chk_end
	cmp	r2,r1
	ULT jmp	dis_cycle
dis_chk_end:
	ld	r2,dis_end
	sz	r2
	Z jmp	dis_done
	cmp	r0,r2
	ULE jmp	dis_cycle
dis_done:
	st	r0,dis_last
	pop	pc
	.ends
	

	.seg	cmd_quit
;;;
;;; QUIT
;;; 
cmd_quit::
	call	monitor
	pop	pc
	.ends
	

	.seg	ui_data
delim::
	.dp	" \t\r\n"
	
cmd_tab::
	.dd	cmd_help
	.dp	"help,?\a         print this help"
	.dd	cmd_run
	.dp	"run,start,go,g\a [addr]\n               start simulation"
	.dd	cmd_stop
	.dp	"stop\a           stop simulation"
	.dd	cmd_step
	.dp	"step,s\a         execute one instruction"
	.dd	cmd_pc
	.dp	"pc\a [value]     get/set PC value"
	.dd	cmd_reg
	.dp	"reg,r\a          print registers"
	.dd	cmd_dis
	.dp	"dis,dc\a [start|pc [end]]\n               disassemble"
	.dd	cmd_quit
	.dp	"exit,quit,q\a    quit simulator"
	.dd	0

ui_inited::
	.dd	0
ui_cmd_line::
	.ds	100
	.ends
