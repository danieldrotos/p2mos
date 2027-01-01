        
        .seg    uc_itab
uc_itab::
; 00-0f
        .dd     inst_INV	; 00
        .dd     inst_ORA	; 01 ORA (ind,x)
        .dd     inst_INV	; 02
        .dd     inst_INV	; 03
        .dd     inst_INV	; 04
        .dd     inst_ORA	; 05 ORA zp
        .dd     inst_INV	; 06
        .dd     inst_INV	; 07
        .dd     inst_PHP	; 08 PHP
        .dd     inst_ORA	; 09 ORA imm
        .dd     inst_INV	; 0a
        .dd     inst_INV	; 0b
        .dd     inst_INV	; 0c
        .dd     inst_ORA	; 0d ORA abs
        .dd     inst_INV	; 0e
        .dd     inst_INV	; 0f
; 01-1f
        .dd     inst_BPL	; 10 BPL rel
        .dd     inst_ORA	; 11 ORA (ind),y
        .dd     inst_INV	; 12
        .dd     inst_INV	; 13
        .dd     inst_INV	; 14
        .dd     inst_ORA	; 15 ORA zp,x
        .dd     inst_INV	; 16
        .dd     inst_INV	; 17
        .dd     inst_CLC	; 18 CLC
        .dd     inst_ORA	; 19 ORA abs,y
        .dd     inst_INV	; 1a
        .dd     inst_INV	; 1b
        .dd     inst_INV	; 1c
        .dd     inst_ORA	; 1d ORA abs,x
        .dd     inst_INV	; 1e
        .dd     inst_INV	; 1f
; 02-2f
        .dd     inst_JSR	; 20 JSR abs
        .dd     inst_AND	; 21 AND (ind,x)
        .dd     inst_INV	; 22
        .dd     inst_INV	; 23
        .dd     inst_INV	; 24
        .dd     inst_AND	; 25 AND zp
        .dd     inst_INV	; 26
        .dd     inst_INV	; 27
        .dd     inst_PLP	; 28 PLP
        .dd     inst_AND	; 29 AND imm
        .dd     inst_INV	; 2a
        .dd     inst_INV	; 2b
        .dd     inst_INV	; 2c
        .dd     inst_AND	; 2d AND abs
        .dd     inst_INV	; 2e
        .dd     inst_INV	; 2f
; 03-3f
        .dd     inst_BMI	; 30 BMI rel
        .dd     inst_AND	; 31 AND (ind),y
        .dd     inst_INV	; 32
        .dd     inst_INV	; 33
        .dd     inst_INV	; 34
        .dd     inst_AND	; 35 AND zp,x
        .dd     inst_INV	; 36
        .dd     inst_INV	; 37
        .dd     inst_SEC	; 38 SEC
        .dd     inst_AND	; 39 AND abs,y
        .dd     inst_INV	; 3a
        .dd     inst_INV	; 3b
        .dd     inst_INV	; 3c
        .dd     inst_INV	; 3d AND abs,x
        .dd     inst_INV	; 3e
        .dd     inst_INV	; 3f
; 04-4f
        .dd     inst_INV	; 40
        .dd     inst_EOR	; 41 EOR (ind,x)
        .dd     inst_INV	; 42
        .dd     inst_INV	; 43
        .dd     inst_INV	; 44
        .dd     inst_EOR	; 45 EOR zp
        .dd     inst_INV	; 46
        .dd     inst_INV	; 47
        .dd     inst_PHA	; 48 PHA
        .dd     inst_EOR	; 49 EOR imm
        .dd     inst_INV	; 4a
        .dd     inst_INV	; 4b
        .dd     inst_JMP	; 4c JMP abs
        .dd     inst_EOR	; 4d EOR abs
        .dd     inst_INV	; 4e
        .dd     inst_INV	; 4f
; 50-5f
        .dd     inst_BVC	; 50 BVC rel
        .dd     inst_EOR	; 51 EOR (ind),y
        .dd     inst_INV	; 52
        .dd     inst_INV	; 53
        .dd     inst_INV	; 54
        .dd     inst_EOR	; 55 EOR zp,x
        .dd     inst_INV	; 56
        .dd     inst_INV	; 57
        .dd     inst_CLI	; 58 CLI
        .dd     inst_EOR	; 59 EOR abs,y
        .dd     inst_INV	; 5a
        .dd     inst_INV	; 5b
        .dd     inst_INV	; 5c
        .dd     inst_EOR	; 5d EOR abs,x
        .dd     inst_INV	; 5e
        .dd     inst_INV	; 5f
; 60-6f
        .dd     inst_RTS	; 60 RTS
        .dd     inst_ADC	; 61 ADC (ind,x)
        .dd     inst_INV	; 62
        .dd     inst_INV	; 63
        .dd     inst_INV	; 64
        .dd     inst_ADC	; 65 ADC zp
        .dd     inst_INV	; 66
        .dd     inst_INV	; 67
        .dd     inst_PLA	; 68 PLA
        .dd     inst_ADC	; 69 ADC imm
        .dd     inst_INV	; 6a
        .dd     inst_INV	; 6b
        .dd     inst_JMP	; 6c JMP (ind)
        .dd     inst_ADC	; 6d ADC abs
        .dd     inst_INV	; 6e
        .dd     inst_INV	; 6f
; 70-7f
        .dd     inst_BVS	; 70 BVS rel
        .dd     inst_ADC	; 71 ADC (ind),y
        .dd     inst_INV	; 72
        .dd     inst_INV	; 73
        .dd     inst_INV	; 74
        .dd     inst_ADC	; 75 ADC zp,x
        .dd     inst_INV	; 76
        .dd     inst_INV	; 77
        .dd     inst_SEI	; 78 SEI
        .dd     inst_ADC	; 79 ADC abs,y
        .dd     inst_INV	; 7a
        .dd     inst_INV	; 7b
        .dd     inst_INV	; 7c
        .dd     inst_ADC	; 7d ADC abs,x
        .dd     inst_INV	; 7e
        .dd     inst_INV	; 7f
; 80-8f
        .dd     inst_INV	; 80
        .dd     inst_STA	; 81 STA (ind,x)
        .dd     inst_INV	; 82
        .dd     inst_INV	; 83
        .dd     inst_STY	; 84 STY zp
        .dd     inst_INV	; 85
        .dd     inst_STX	; 86 STX zp
        .dd     inst_INV	; 87
        .dd     inst_DEY	; 88 DEY
        .dd     inst_INV	; 89
        .dd     inst_TXA	; 8a TXA
        .dd     inst_INV	; 8b
        .dd     inst_STY	; 8c STY abs
        .dd     inst_STA	; 8d STA abs
        .dd     inst_STX	; 8e STX abs
        .dd     inst_INV	; 8f
; 90-9f
        .dd     inst_BCC	; 90 BCC rel
        .dd     inst_STA	; 91 STA (ind),y
        .dd     inst_INV	; 92
        .dd     inst_INV	; 93
        .dd     inst_STY	; 94 STY zp,x
        .dd     inst_STA	; 95 STA zp,x
        .dd     inst_STX	; 96 STX zp,y
        .dd     inst_INV	; 97
        .dd     inst_TYA	; 98 TYA
        .dd     inst_STA	; 99 STA abs,y
        .dd     inst_TXS	; 9a TXS
        .dd     inst_INV	; 9b
        .dd     inst_INV	; 9c
        .dd     inst_STA	; 9d STA abs,x
        .dd     inst_INV	; 9e
        .dd     inst_INV	; 9f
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
        .dd     inst_TAX	; aa TAX
        .dd     inst_INV	; ab
        .dd     inst_LDY	; ac LDY abs
        .dd     inst_LDA	; ad LDA abs
        .dd     inst_LDX	; ae LDX abs
        .dd     inst_INV 	; af
; b0-bf
        .dd     inst_BCS	; b0 BCS rel
        .dd     inst_LDA	; b1 LDA (ind),y
        .dd     inst_INV	; b2
        .dd     inst_INV	; b3
        .dd     inst_LDY	; b4 LDY zp,x
        .dd     inst_LDA	; b5 LDA zp,x
        .dd     inst_LDX	; b6 LDX zp,y
        .dd     inst_INV	; b7
        .dd     inst_CLV	; b8 CLV
        .dd     inst_LDA	; b9 LDA abs,y
        .dd     inst_TSX	; ba TSX
        .dd     inst_INV	; bb
        .dd     inst_LDY	; bc LDY abs,x
        .dd     inst_LDA	; bd LDA abs,x
        .dd     inst_LDX	; be LDX abs,y
        .dd     inst_INV	; bf
; c0-cf
        .dd     inst_CPY	; c0 CPY imm
        .dd     inst_CMP	; c1 CMP (ind,x)
        .dd     inst_INV	; c2
        .dd     inst_INV	; c3
        .dd     inst_CMP	; c4 CMP zp
        .dd     inst_CMP	; c5 CMP zp
        .dd     inst_DEC	; c6 DEC zp
        .dd     inst_INV	; c7
        .dd     inst_INY	; c8 INY
        .dd     inst_CMP	; c9 CMP imm
        .dd     inst_DEX	; ca DEX
        .dd     inst_INV	; cb
        .dd     inst_CPY	; cc CPY abs
        .dd     inst_CMP	; cd CMP abs
        .dd     inst_DEC	; ce DEC abs
        .dd     inst_INV	; cf
; d0-df
        .dd     inst_BNE	; d0 BNE rel
        .dd     inst_CMP	; d1 CMP (ind),y
        .dd     inst_INV	; d2
        .dd     inst_INV	; d3
        .dd     inst_INV	; d4
        .dd     inst_CMP	; d5 CMP zp,x
        .dd     inst_DEC	; d6 DEC zp
        .dd     inst_INV	; d7
        .dd     inst_CLD	; d8 CLD
        .dd     inst_CMP	; d9 CMP abs,y
        .dd     inst_INV	; da
        .dd     inst_INV	; db
        .dd     inst_INV	; dc
        .dd     inst_CMP	; dd CMP abs,x
        .dd     inst_DEC	; de DEC abs,x
        .dd     inst_INV	; df
; e0-ef
        .dd     inst_CPX	; e0 CPX imm
        .dd     inst_SBC	; e1 SBC (ind,x)
        .dd     inst_INV	; e2
        .dd     inst_CPX	; e3 CPX zp
        .dd     inst_INV	; e4
        .dd     inst_SBC	; e5 SBC zp
        .dd     inst_INC	; e6 INC zp
        .dd     inst_INV	; e7
        .dd     inst_INX	; e8 INX
        .dd     inst_SBC	; e9 SBC imm
        .dd     inst_NOP	; ea
        .dd     inst_INV	; eb
        .dd     inst_CPX	; ec CPX abs
        .dd     inst_SBC	; ed SBC abs
        .dd     inst_INC	; ee INC abs
        .dd     inst_INV	; ef
; f0-ff
        .dd     inst_BEQ	; f0 BEQ rel
        .dd     inst_SBC	; f1 SBC (ind),y
        .dd     inst_INV	; f2
        .dd     inst_INV	; f3
        .dd     inst_INV	; f4
        .dd     inst_SBC	; f5 SBC zp,x
        .dd     inst_INC	; f6 INC zp,x
        .dd     inst_INV	; f7
        .dd     inst_SED	; f8 SED
        .dd     inst_SBC	; f9 SBC abs,y
        .dd     inst_INV	; fa
        .dd     inst_INV	; fb
        .dd     inst_INV	; fc
        .dd     inst_SBC	; fd SBC abs,x
        .dd     inst_INC	; fe INC abs,x
        .dd     inst_INV	; ff
        .ends

