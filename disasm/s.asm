; Module: s (Side 2 flight simulator loader)
; File:   data/extract/s (1124 bytes, PRG header=$8000)
; Base:   $0900-$0D62 (1122 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: s, m, i, n, sb, mr)
; Stats:  213 instructions, 461 B code (41.1%), 661 B data/unreached

LOG2_TABLE:
  $0900: 4C 03 09  JMP L_0903            
L_0903:
  $0903: 78        SEI                   
  $0904: A9 00     LDA #$00              
  $0906: 8D 0E DD  STA CIA2_CRA          
  $0909: 8D 0F DD  STA CIA2_CRB          
  $090C: 8D 0E DC  STA CIA1_CRA          
  $090F: 8D 0F DC  STA CIA1_CRB          
  $0912: A9 7F     LDA #$7F              
  $0914: 8D 0D DC  STA CIA1_ICR          
  $0917: 8D 0D DD  STA CIA2_ICR          
  $091A: AD 0D DC  LDA CIA1_ICR          
  $091D: AD 0D DD  LDA CIA2_ICR          
  $0920: A9 00     LDA #$00              
  $0922: 8D 1A D0  STA VIC_IMR           
  $0925: A9 00     LDA #$00              
  $0927: 8D 19 D0  STA VIC_IRR           
  $092A: AD 19 D0  LDA VIC_IRR           
  $092D: A9 03     LDA #$03              
  $092F: 8D 00 DD  STA CIA2_PRA          
  $0932: A9 17     LDA #$17              
  $0934: 8D 18 D0  STA VIC_MEMPTR        
  $0937: A9 1B     LDA #$1B              
  $0939: 8D 11 D0  STA VIC_CTRL1         
  $093C: A9 00     LDA #$00              
  $093E: 8D 15 D0  STA VIC_SPENA         
  $0941: 8D 20 D0  STA VIC_BORDER        
  $0944: 8D 21 D0  STA VIC_BG0           
  $0947: 8D 0B DC  STA CIA1_TODHR        
  $094A: 8D 0A DC  STA CIA1_TODMIN       
  $094D: 8D 09 DC  STA CIA1_TODSEC       
  $0950: 8D 08 DC  STA CIA1_TOD10        
  $0953: A2 00     LDX #$00              
  $0955: A9 20     LDA #$20               ; ' '
L_0957:
  $0957: 9D 00 04  STA $0400,X           
  $095A: 9D 00 05  STA $0500,X           
  $095D: 9D 00 06  STA $0600,X           
  $0960: 9D 00 07  STA $0700,X           
  $0963: CA        DEX                   
  $0964: D0 F1     BNE L_0957            
  $0966: A0 82     LDY #$82              
  $0968: A9 01     LDA #$01              
L_096A:
  $096A: C0 00     CPY #$00              
  $096C: F0 10     BEQ L_097E            
  $096E: 88        DEY                   
  $096F: 99 00 D8  STA $D800,Y           
  $0972: 99 82 D8  STA $D882,Y           
  $0975: 99 04 D9  STA $D904,Y           
  $0978: 99 86 D9  STA $D986,Y           
  $097B: 4C 6A 09  JMP L_096A            
L_097E:
  $097E: A2 0C     LDX #$0C              
  $0980: BD 5A 0A  LDA D_0A5A,X          
  $0983: 85 B2     STA $B2               
  $0985: BD 73 0A  LDA D_0A73,X          
  $0988: 85 B3     STA $B3               
  $098A: 18        CLC                   
  $098B: A5 B2     LDA $B2               
  $098D: 69 00     ADC #$00              
  $098F: 85 B2     STA $B2               
  $0991: 90 02     BCC L_0995            
  $0993: E6 B3     INC $B3               
L_0995:
  $0995: A9 3B     LDA #$3B               ; ';'
  $0997: 85 AA     STA $AA               
  $0999: A9 0D     LDA #$0D              
  $099B: 85 AB     STA $AB               
  $099D: A9 27     LDA #$27               ; '''
  $099F: A8        TAY                   
  $09A0: 88        DEY                   
L_09A1:
  $09A1: B1 AA     LDA ($AA),Y           
  $09A3: 30 03     BMI L_09A8            
  $09A5: 29 3F     AND #$3F               ; '?'
  $09A7: 2C        .byte $2C              ; BIT-skip next instruction
L_09A8:
  $09A8: 29 7F     AND #$7F              
  $09AA: 91 B2     STA ($B2),Y           
  $09AC: 88        DEY                   
  $09AD: 10 F2     BPL L_09A1            
  $09AF: 4D 03 68  EOR $6803             
  $09B2: 4D 30 03  EOR LOAD_VEC_LO       
  $09B5: 4D 31 03  EOR LOAD_VEC_HI       
  $09B8: 20 03 68  JSR $6803             
  $09BB: A2 00     LDX #$00              
  $09BD: 20 D3 0B  JSR S_LOAD_ENTRY      
  $09C0: A9 40     LDA #$40               ; '@'
  $09C2: 85 A5     STA $A5               
  $09C4: 85 A7     STA $A7               
  $09C6: A9 50     LDA #$50               ; 'P'
  $09C8: 85 A6     STA $A6               
  $09CA: A9 D0     LDA #$D0              
  $09CC: 85 A8     STA $A8               
  $09CE: A9 00     LDA #$00              
  $09D0: 85 A9     STA $A9               
  $09D2: A9 0F     LDA #$0F              
  $09D4: 85 AA     STA $AA               
  $09D6: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $09D9: A9 08     LDA #$08              
  $09DB: 85 A5     STA $A5               
  $09DD: 85 A7     STA $A7               
  $09DF: A9 62     LDA #$62               ; 'b'
  $09E1: 85 A6     STA $A6               
  $09E3: A9 EE     LDA #$EE              
  $09E5: 85 A8     STA $A8               
  $09E7: A9 E0     LDA #$E0              
  $09E9: 85 A9     STA $A9               
  $09EB: A9 01     LDA #$01              
  $09ED: 85 AA     STA $AA               
  $09EF: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $09F2: A9 00     LDA #$00              
  $09F4: 85 A5     STA $A5               
  $09F6: 85 A7     STA $A7               
  $09F8: A9 64     LDA #$64               ; 'd'
  $09FA: 85 A6     STA $A6               
  $09FC: A9 D8     LDA #$D8              
  $09FE: 85 A8     STA $A8               
EXP2_TABLE_LO:
  $0A00: A9 E8     LDA #$E8              
  $0A02: 85 A9     STA $A9               
  $0A04: A9 03     LDA #$03              
  $0A06: 85 AA     STA $AA               
  $0A08: 20 0B 0D  JSR S_MEMCPY          
  $0A0B: A9 00     LDA #$00              
  $0A0D: 85 A5     STA $A5               
  $0A0F: 85 A7     STA $A7               
  $0A11: A9 C0     LDA #$C0              
  $0A13: 85 A6     STA $A6               
  $0A15: A9 58     LDA #$58               ; 'X'
  $0A17: 85 A8     STA $A8               
  $0A19: A9 00     LDA #$00              
  $0A1B: 85 A9     STA $A9               
  $0A1D: A9 08     LDA #$08              
  $0A1F: 85 AA     STA $AA               
  $0A21: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $0A24: A2 02     LDX #$02              
L_0A26:
  $0A26: 20 D3 0B  JSR S_LOAD_ENTRY      
  $0A29: E8        INX                   
  $0A2A: E0 0F     CPX #$0F              
  $0A2C: D0 F8     BNE L_0A26            
  $0A2E: A2 0F     LDX #$0F              
  $0A30: 20 D3 0B  JSR S_LOAD_ENTRY      
  $0A33: A9 30     LDA #$30               ; '0'
  $0A35: 85 01     STA CPU_PORT          
  $0A37: 20 00 48  JSR SIM_INIT          
  $0A3A: A9 35     LDA #$35               ; '5'
  $0A3C: 85 01     STA CPU_PORT          
  $0A3E: AD 11 D0  LDA VIC_CTRL1         
  $0A41: 29 EF     AND #$EF              
  $0A43: 8D 11 D0  STA VIC_CTRL1         
  $0A46: A9 FF     LDA #$FF              
  $0A48: A2 00     LDX #$00              
L_0A4A:
  $0A4A: 9D 00 01  STA $0100,X           
  $0A4D: CA        DEX                   
  $0A4E: D0 FA     BNE L_0A4A            
  $0A50: A2 FF     LDX #$FF              
  $0A52: 9A        TXS                   
  $0A53: 20 00 68  JSR $6800             
  $0A56: 78        SEI                   
  $0A57: 4C B7 26  JMP SIM_ENTRY         
D_0A5A:
  $0A5A:  .byte $00, $28, $50, $78, $A0, $C8, $F0, $18 ; |.(Px....|
  $0A62:  .byte $40, $68, $90, $B8, $E0, $08, $30, $58 ; |@h....0X|
  $0A6A:  .byte $80, $A8, $D0, $F8, $20, $48, $70, $98 ; |.... Hp.|
  $0A72:  .byte $C0                                    ; |.|
D_0A73:
  $0A73:  .byte $04, $04, $04, $04, $04, $04, $04, $05 ; |........|
  $0A7B:  .byte $05, $05, $05, $05, $05, $06, $06, $06 ; |........|
  $0A83:  .byte $06, $06, $06, $06, $07, $07, $07, $07 ; |........|
  $0A8B:  .byte $07                                    ; |.|
L_0A8C:
  $0A8C: 60        RTS                   
  $0A8D:  .byte $AD, $72, $0A, $85, $B2, $AD, $8B, $0A ; |.r......|
  $0A95:  .byte $85, $B3, $A9, $AF, $85, $AA, $A9, $0A ; |........|
  $0A9D:  .byte $85, $AB, $A9, $10, $A8, $88, $B1, $AA ; |........|
  $0AA5:  .byte $29, $3F, $91, $B2, $88, $10, $F7, $4C ; |)?.....L|
  $0AAD:  .byte $AC, $0A                               ; |..|
  $0AAF:  .text "TRANSFER FAILED!"
  $0ABF:  .byte $00, $00, $00, $00, $20, $8C, $0A, $A0 ; |.... ...|
  $0AC7:  .byte $00, $A2, $00, $84, $A9, $84, $FB, $84 ; |........|
  $0ACF:  .byte $FC, $84, $FD, $84, $B4, $8C, $0E, $DD ; |........|
  $0AD7:  .byte $8C, $03, $DD, $84, $B3, $AD, $0D, $DD ; |........|
  $0ADF:  .byte $A9, $3F, $8D, $02, $DD, $A9, $C8, $8D ; |.?......|
  $0AE7:  .byte $05, $DD, $A9, $05, $85, $B2, $85, $01 ; |........|
  $0AEF:  .byte $A9, $97, $8D, $00, $DD, $A9, $7F, $8D ; |........|
  $0AF7:  .byte $0D, $DD, $A9, $91, $8D, $0D, $DD, $AD ; |........|
  $0AFF:  .byte $0D                                    ; |.|
EXP2_TABLE_HI:
  $0B00:  .byte $DD, $A9, $FF, $8D, $04, $DD, $A9, $BF ; |........|
  $0B08:  .byte $85, $AA, $A9, $0A, $85, $AB, $A9, $27 ; |.......'|
  $0B10:  .byte $8D, $FA, $FF, $A9, $0B, $8D, $FB, $FF ; |........|
  $0B18:  .byte $A9, $93, $8D, $00, $DD, $4C, $18, $0B ; |.....L..|
  $0B20:  .byte $A9, $01, $85, $FB, $4C, $B3, $0B, $A9 ; |....L...|
  $0B28:  .byte $7F, $8D, $0D, $DD, $AD, $0D, $DD, $4A ; |.......J|
  $0B30:  .byte $29, $08, $D0, $05, $B0, $EA, $4C, $96 ; |).....L.|
  $0B38:  .byte $0B, $A9, $97, $8D, $00, $DD, $AD, $01 ; |........|
  $0B40:  .byte $DD, $85, $B5, $E0, $00, $F0, $55, $18 ; |......U.|
  $0B48:  .byte $65, $B4, $85, $B4, $A9, $19, $8D, $0E ; |e.......|
  $0B50:  .byte $DD, $A5, $B2, $D0, $02, $C6, $B3, $C6 ; |........|
  $0B58:  .byte $B2, $A5, $B2, $05, $B3, $F0, $15, $A9 ; |........|
  $0B60:  .byte $30, $85, $01, $A5, $B5, $91, $AA, $A9 ; |0.......|
  $0B68:  .byte $35, $85, $01, $E6, $AA, $D0, $27, $E6 ; |5.....'.|
  $0B70:  .byte $AB, $4C, $96, $0B, $A5, $A9, $D0, $33 ; |.L.....3|
  $0B78:  .byte $A5, $B4, $D0, $3E, $AD, $C1, $0A, $85 ; |...>....|
  $0B80:  .byte $B2, $AD, $C2, $0A, $85, $B3, $AD, $BF ; |........|
  $0B88:  .byte $0A, $85, $AA, $AD, $C0, $0A, $85, $AB ; |........|
  $0B90:  .byte $A9, $01, $85, $A9, $84, $B4, $A9, $91 ; |........|
  $0B98:  .byte $8D, $0D, $DD, $40, $C9, $5A, $F0, $02 ; |...@.Z..|
  $0BA0:  .byte $D0, $F4, $A2, $01, $A9, $19, $8D, $0E ; |........|
  $0BA8:  .byte $DD                                    ; |.|
D_0BA9:
  $0BA9:  .byte $D0, $EB, $A5, $B4, $F0, $04, $A9, $01 ; |........|
  $0BB1:  .byte $85, $FC, $68, $68, $68, $20, $C0, $0B ; |..hhh ..|
  $0BB9:  .byte $60, $A9, $01, $85, $FD, $D0, $F3, $A9 ; |`.......|
  $0BC1:  .byte $36, $85, $01, $A9, $00, $8D, $0E, $DD ; |6.......|
  $0BC9:  .byte $A9, $7F, $8D, $0D, $DD, $AD, $0D, $DD ; |........|
  $0BD1:  .byte $60                                    ; |`|
D_0BD2:
  $0BD2:  .byte $00                                    ; |.|
S_LOAD_ENTRY:
  $0BD3: 20 8C 0A  JSR L_0A8C            
  $0BD6: 8A        TXA                   
  $0BD7: 48        PHA                   
  $0BD8: 8E D2 0B  STX D_0BD2            
  $0BDB: A9 00     LDA #$00              
  $0BDD: A2 08     LDX #$08              
  $0BDF: A8        TAY                   
  $0BE0: 20 BA FF  JSR KERNAL_SETLFS     
  $0BE3: AE D2 0B  LDX D_0BD2            
  $0BE6: BD 48 0C  LDA D_0C48,X          
  $0BE9: 48        PHA                   
  $0BEA: BC 38 0C  LDY D_0C38,X          
  $0BED: BD 28 0C  LDA D_0C28,X          
  $0BF0: AA        TAX                   
  $0BF1: 68        PLA                   
  $0BF2: 20 BD FF  JSR KERNAL_SETNAM     
  $0BF5: AE D2 0B  LDX D_0BD2            
  $0BF8: BC 68 0C  LDY D_0C68,X          
  $0BFB: BD 58 0C  LDA D_0C58,X          
  $0BFE: AA        TAX                   
  $0BFF: A9 00     LDA #$00              
  $0C01: 20 D5 FF  JSR KERNAL_LOAD       
  $0C04: 78        SEI                   
  $0C05: 68        PLA                   
  $0C06: AA        TAX                   
  $0C07: 60        RTS                   
S_LOAD_TABLE:
  $0C08:  .byte $43                                    ; |C|
D_0C09:
  $0C09:  .byte $50                                    ; |P|
  $0C0A:  .byte $46                                    ; |F|
  $0C0B:  .byte $4F                                    ; |O|
  $0C0C:  .byte $4E                                    ; |N|
D_0C0D:
  $0C0D:  .byte $54                                    ; |T|
  $0C0E:  .byte $30                                    ; |0|
  $0C0F:  .byte $53                                    ; |S|
D_0C10:
  $0C10:  .byte $42                                    ; |B|
D_0C11:
  $0C11:  .text "HDMTH2H3MNCDMRLHISLT"
D_0C25:
  $0C25:  .byte $4C, $44, $49                          ; |LDI|
D_0C28:
  $0C28:  .byte $08, $0A, $0F, $11, $13, $15, $17, $19 ; |........|
  $0C30:  .byte $1A, $1B                               ; |..|
D_0C32:
  $0C32:  .byte $1D                                    ; |.|
D_0C33:
  $0C33:  .byte $1F, $21, $23, $25, $27                ; |.!#%'|
D_0C38:
  $0C38:  .byte $0C                                    ; |.|
D_0C39:
  $0C39:  .byte $0C                                    ; |.|
D_0C3A:
  $0C3A:  .byte $0C                                    ; |.|
D_0C3B:
  $0C3B:  .byte $0C, $0C, $0C, $0C, $0C, $0C           ; |......|
D_0C41:
  $0C41:  .byte $0C                                    ; |.|
D_0C42:
  $0C42:  .byte $0C                                    ; |.|
D_0C43:
  $0C43:  .byte $0C, $0C, $0C, $0C, $0C                ; |.....|
D_0C48:
  $0C48:  .byte $02                                    ; |.|
D_0C49:
  $0C49:  .byte $05                                    ; |.|
D_0C4A:
  $0C4A:  .byte $02                                    ; |.|
D_0C4B:
  $0C4B:  .byte $02, $02, $02, $02, $01, $01           ; |......|
D_0C51:
  $0C51:  .byte $02, $02, $02, $02, $02, $02, $01      ; |.......|
D_0C58:
  $0C58:  .byte $00                                    ; |.|
D_0C59:
  $0C59:  .byte $00, $03, $60, $08, $08, $40, $83, $30 ; |..`..@.0|
  $0C61:  .byte $CC, $C8, $00, $00, $00, $00, $00      ; |.......|
D_0C68:
  $0C68:  .byte $40, $58, $85                          ; |@X.|
  $0C6B:  .text "YvVR%z"
  $0C71:  .byte $E8, $F1, $E0, $EC, $40, $60, $48, $00 ; |....@`H.|
  $0C79:  .byte $00, $00, $00, $00, $00                ; |.....|
D_0C7E:
  $0C7E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0C86:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0C8E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0C96:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0C9E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CA6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CAE:  .byte $00, $00, $00, $00                     ; |....|
D_0CB2:
  $0CB2:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CBA:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CC2:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CCA:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CD2:  .byte $00, $00, $00, $00, $00                ; |.....|
D_0CD7:
  $0CD7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CDF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CE7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CEF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CF7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0CFF:  .byte $00                                    ; |.|
S_MEMCPY_UNDER_IO:
  $0D00: 20 2C 0D  JSR L_0D2C            
  $0D03: 78        SEI                   
  $0D04: 20 0B 0D  JSR S_MEMCPY          
  $0D07: 20 36 0D  JSR L_0D36            
  $0D0A: 60        RTS                   
S_MEMCPY:
  $0D0B: A0 00     LDY #$00              
  $0D0D: A6 AA     LDX $AA               
  $0D0F: F0 0E     BEQ L_0D1F            
L_0D11:
  $0D11: B1 A5     LDA ($A5),Y           
  $0D13: 91 A7     STA ($A7),Y           
  $0D15: C8        INY                   
  $0D16: D0 F9     BNE L_0D11            
  $0D18: E6 A6     INC $A6               
  $0D1A: E6 A8     INC $A8               
  $0D1C: CA        DEX                   
  $0D1D: D0 F2     BNE L_0D11            
L_0D1F:
  $0D1F: A6 A9     LDX $A9               
  $0D21: F0 08     BEQ L_0D2B            
L_0D23:
  $0D23: B1 A5     LDA ($A5),Y           
  $0D25: 91 A7     STA ($A7),Y           
  $0D27: C8        INY                   
  $0D28: CA        DEX                   
  $0D29: D0 F8     BNE L_0D23            
L_0D2B:
  $0D2B: 60        RTS                   
L_0D2C:
  $0D2C: A5 01     LDA CPU_PORT          
  $0D2E: 8D 37 0D  STA D_0D37            
  $0D31: A9 30     LDA #$30               ; '0'
  $0D33: 85 01     STA CPU_PORT          
  $0D35: 60        RTS                   
L_0D36:
  $0D36: A9 00     LDA #$00              
  $0D38: 85 01     STA CPU_PORT          
  $0D3A: 60        RTS                   
  $0D3B:  .byte $D9                                    ; |.|
  $0D3C:  .text "OUR AIRCRAFT IS BEING FUELED AND ARMED"
