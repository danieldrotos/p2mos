        
        .seg    uc_itab
uc_itab::
; 00-0f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 01-1f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 02-2f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 03-3f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 04-4f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 50-5f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 60-6f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 70-7f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 80-8f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; 90-9f
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; a0-af
        .dd     inst_LDY	; a0 LDY imm
        .dd     inst_LDA	; a1 LDA (ind,x)
        .dd     inst_LDX	; a2 LDX imm
        .dd     inst_INV	; a3
        .dd     inst_LDY	; a4 LDY zp
        .dd     inst_LDA	; a5 LDA zp
        .dd     inst_LDX	; a6 LDX zp
        .dd     inst_INV	; a7
        .dd     inst_INV	; a8
        .dd     inst_LDA	; a9 LDA imm
        .dd     inst_INV	; aa
        .dd     inst_INV	; ab
        .dd     inst_LDY	; ac LDY abs
        .dd     inst_LDA	; ad LDA abs
        .dd     inst_LDX	; ae LDX abs
        .dd     inst_INV 	; af
; b0-bf
        .dd     inst_LDA	; b0
        .dd     inst_LDA	; b1 LDA (ind),y
        .dd     inst_INV	; b2
        .dd     inst_INV	; b3
        .dd     inst_LDY	; b4 LDY zp,x
        .dd     inst_LDA	; b5 LDA zp,x
        .dd     inst_LDX	; b6 LDX zp,y
        .dd     inst_INV	; b7
        .dd     inst_INV	; b8
        .dd     inst_LDA	; b9 LDA abs,y
        .dd     inst_INV	; ba
        .dd     inst_INV	; bb
        .dd     inst_LDY	; bc LDY abs,x
        .dd     inst_LDA	; bd LDA abs,x
        .dd     inst_LDX	; be LDX abs,y
        .dd     inst_INV	; bf
; c0-cf
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; d0-df
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
; e0-ef
        .dd     inst_INV	; e0
        .dd     inst_INV	; e1
        .dd     inst_INV	; e2
        .dd     inst_INV	; e3
        .dd     inst_INV	; e4
        .dd     inst_INV	; e5
        .dd     inst_INV	; e6
        .dd     inst_INV	; e7
        .dd     inst_INV	; e8
        .dd     inst_INV	; e9
        .dd     inst_NOP	; ea
        .dd     inst_INV	; eb
        .dd     inst_INV	; ec
        .dd     inst_INV	; ed
        .dd     inst_INV	; ee
        .dd     inst_INV	; ef
; f0-ff
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .dd     inst_INV
        .ends

