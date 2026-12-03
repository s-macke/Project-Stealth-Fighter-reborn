; Module: br (Mission briefing engine & text database)
; File:   data/extract/br (17109 bytes, PRG header=$2000)
; Base:   $5C00-$9ED3 (17107 bytes)
; Symbols: disasm/symbols/side1.json
; Mode:   flow-based recursive descent (group: br, st, in)
; Stats:  1249 instructions, 2767 B code (16.2%), 14340 B data/unreached

BR_BRIEFING_MAIN:
  $5C00: AD 39 8E  LDA D_8E39            
  $5C03: D0 18     BNE L_5C1D            
  $5C05: AE 3B 8E  LDX D_8E3B            
  $5C08: BC 1A 5C  LDY D_5C1A,X          
  $5C0B: 8C 60 8E  STY D_8E60            
  $5C0E: AE 39 8E  LDX D_8E39            
  $5C11: 20 1E 87  JSR L_871E            
  $5C14: 8E A4 5C  STX D_5CA4            
  $5C17: 4C A5 5C  JMP L_5CA5            
D_5C1A:
  $5C1A:  .byte $0B, $04, $13                          ; |...|
L_5C1D:
  $5C1D: AE 3B 8E  LDX D_8E3B            
  $5C20: F0 12     BEQ L_5C34            
  $5C22: AE 39 8E  LDX D_8E39            
  $5C25: A0 05     LDY #$05              
  $5C27: 20 1E 87  JSR L_871E            
  $5C2A: 8E A2 5C  STX D_5CA2            
  $5C2D: AE 39 8E  LDX D_8E39            
  $5C30: A0 16     LDY #$16              
  $5C32: D0 10     BNE L_5C44            
L_5C34:
  $5C34: AE 39 8E  LDX D_8E39            
  $5C37: A0 00     LDY #$00              
  $5C39: 20 1E 87  JSR L_871E            
  $5C3C: 8E A2 5C  STX D_5CA2            
  $5C3F: AE 39 8E  LDX D_8E39            
  $5C42: A0 04     LDY #$04              
L_5C44:
  $5C44: 20 1E 87  JSR L_871E            
  $5C47: 18        CLC                   
  $5C48: A0 00     LDY #$00              
  $5C4A: 71 F0     ADC ($F0),Y           
  $5C4C: 38        SEC                   
  $5C4D: ED A2 5C  SBC D_5CA2            
  $5C50: 8D A3 5C  STA D_5CA3            
L_5C53:
  $5C53: AD A3 5C  LDA D_5CA3            
  $5C56: 20 1D 5F  JSR L_5F1D            
  $5C59: 18        CLC                   
  $5C5A: 6D A2 5C  ADC D_5CA2            
  $5C5D: CD 6E 8E  CMP D_8E6E            
  $5C60: F0 F1     BEQ L_5C53            
  $5C62: 8D A4 5C  STA D_5CA4            
  $5C65: A0 16     LDY #$16              
  $5C67: 8C 60 8E  STY D_8E60            
L_5C6A:
  $5C6A: AE 39 8E  LDX D_8E39            
  $5C6D: 20 1E 87  JSR L_871E            
  $5C70: AC 60 8E  LDY D_8E60            
  $5C73: EC A4 5C  CPX D_5CA4            
  $5C76: F0 08     BEQ L_5C80            
  $5C78: 90 06     BCC L_5C80            
  $5C7A: 88        DEY                   
  $5C7B: 8C 60 8E  STY D_8E60            
  $5C7E: D0 EA     BNE L_5C6A            
L_5C80:
  $5C80: AE 39 8E  LDX D_8E39            
  $5C83: 20 A9 5F  JSR L_5FA9            
  $5C86: 8A        TXA                   
  $5C87: AE 3A 8E  LDX D_8E3A            
  $5C8A: F0 0F     BEQ L_5C9B            
  $5C8C: CA        DEX                   
  $5C8D: F0 06     BEQ L_5C95            
  $5C8F: 29 04     AND #$04              
  $5C91: F0 0C     BEQ L_5C9F            
  $5C93: D0 10     BNE L_5CA5            
L_5C95:
  $5C95: 29 02     AND #$02              
  $5C97: F0 06     BEQ L_5C9F            
  $5C99: D0 0A     BNE L_5CA5            
L_5C9B:
  $5C9B: 29 01     AND #$01              
  $5C9D: D0 06     BNE L_5CA5            
L_5C9F:
  $5C9F: 4C 53 5C  JMP L_5C53            
D_5CA2:
  $5CA2:  .byte $00                                    ; |.|
D_5CA3:
  $5CA3:  .byte $00                                    ; |.|
D_5CA4:
  $5CA4:  .byte $00                                    ; |.|
L_5CA5:
  $5CA5: AD 60 8E  LDA D_8E60            
  $5CA8: 8D 85 CF  STA $CF85             
  $5CAB: AD A4 5C  LDA D_5CA4            
  $5CAE: 8D 6E 8E  STA D_8E6E            
  $5CB1: A8        TAY                   
  $5CB2: A2 00     LDX #$00              
  $5CB4: 20 2B 87  JSR L_872B            
  $5CB7: 8E 42 8E  STX D_8E42            
  $5CBA: 8D 43 8E  STA D_8E43            
  $5CBD: B1 F0     LDA ($F0),Y           
  $5CBF: 8D 32 CF  STA $CF32             
  $5CC2: C8        INY                   
  $5CC3: B1 F0     LDA ($F0),Y           
  $5CC5: 8D BD CF  STA $CFBD             
  $5CC8: C8        INY                   
  $5CC9: B1 F0     LDA ($F0),Y           
  $5CCB: 8D 30 5F  STA D_5F30            
  $5CCE: C8        INY                   
  $5CCF: B1 F0     LDA ($F0),Y           
  $5CD1: 8D 31 5F  STA D_5F31            
  $5CD4: C8        INY                   
  $5CD5: B1 F0     LDA ($F0),Y           
  $5CD7: A8        TAY                   
  $5CD8: A2 00     LDX #$00              
  $5CDA: 20 45 87  JSR L_8745            
  $5CDD: 8E 46 8E  STX D_8E46            
  $5CE0: 8D 47 8E  STA D_8E47            
  $5CE3: C8        INY                   
  $5CE4: B1 F0     LDA ($F0),Y           
  $5CE6: 8D C6 CF  STA $CFC6             
  $5CE9: C8        INY                   
  $5CEA: C8        INY                   
  $5CEB: B1 F0     LDA ($F0),Y           
  $5CED: 8D C7 CF  STA $CFC7             
  $5CF0: A2 00     LDX #$00              
  $5CF2: AC 31 5F  LDY D_5F31            
  $5CF5: 20 45 87  JSR L_8745            
  $5CF8: 8E 44 8E  STX D_8E44            
  $5CFB: 8D 45 8E  STA D_8E45            
  $5CFE: B1 F0     LDA ($F0),Y           
  $5D00: 8D 7D CF  STA $CF7D             
  $5D03: C8        INY                   
  $5D04: B1 F0     LDA ($F0),Y           
  $5D06: 8D 7E CF  STA $CF7E             
  $5D09: C8        INY                   
  $5D0A: B1 F0     LDA ($F0),Y           
  $5D0C: 8D 7F CF  STA $CF7F             
  $5D0F: C8        INY                   
  $5D10: B1 F0     LDA ($F0),Y           
  $5D12: 8D 80 CF  STA $CF80             
  $5D15: C8        INY                   
  $5D16: B1 F0     LDA ($F0),Y           
  $5D18: 8D 81 CF  STA $CF81             
  $5D1B: C8        INY                   
  $5D1C: B1 F0     LDA ($F0),Y           
  $5D1E: 8D 84 CF  STA $CF84             
  $5D21: AE BD CF  LDX $CFBD             
  $5D24: A9 00     LDA #$00              
  $5D26: A0 03     LDY #$03              
  $5D28: 20 4C 8D  JSR L_8D4C            
  $5D2B: 8E 4A 8E  STX D_8E4A            
  $5D2E: 8D 4B 8E  STA D_8E4B            
  $5D31: A2 00     LDX #$00              
  $5D33: AC 30 5F  LDY D_5F30            
  $5D36: 20 38 87  JSR L_8738            
  $5D39: 8E 86 CF  STX $CF86             
  $5D3C: 8D 87 CF  STA $CF87             
  $5D3F: B1 F0     LDA ($F0),Y           
  $5D41: 8D 88 CF  STA $CF88             
  $5D44: C8        INY                   
  $5D45: B1 F0     LDA ($F0),Y           
  $5D47: 8D 89 CF  STA $CF89             
  $5D4A: A2 00     LDX #$00              
  $5D4C: AC 60 8E  LDY D_8E60            
  $5D4F: 20 B9 9E  JSR L_9EB9            
  $5D52: 8E 3E 8E  STX D_8E3E            
  $5D55: 8D 3F 8E  STA D_8E3F            
  $5D58: A2 00     LDX #$00              
  $5D5A: AC 60 8E  LDY D_8E60            
  $5D5D: 20 C6 9E  JSR L_9EC6            
  $5D60: 8E 40 8E  STX D_8E40            
  $5D63: 8D 41 8E  STA D_8E41            
  $5D66: AE 39 8E  LDX D_8E39            
  $5D69: 18        CLC                   
  $5D6A: AD 3A 8E  LDA D_8E3A            
  $5D6D: 6D 3A 8E  ADC D_8E3A            
  $5D70: 6D 3A 8E  ADC D_8E3A            
  $5D73: 6D 3C 8E  ADC D_8E3C            
  $5D76: 8D 61 8E  STA D_8E61            
  $5D79: A8        TAY                   
  $5D7A: 20 A6 89  JSR L_89A6            
  $5D7D: 8E 4C 8E  STX D_8E4C            
  $5D80: 8D 4D 8E  STA D_8E4D            
  $5D83: B1 F0     LDA ($F0),Y           
  $5D85: 8D 62 8E  STA D_8E62            
  $5D88: C8        INY                   
  $5D89: B1 F0     LDA ($F0),Y           
  $5D8B: 8D 63 8E  STA D_8E63            
  $5D8E: C8        INY                   
  $5D8F: B1 F0     LDA ($F0),Y           
  $5D91: 8D 6C 8E  STA D_8E6C            
  $5D94: C8        INY                   
  $5D95: B1 F0     LDA ($F0),Y           
  $5D97: 8D 64 8E  STA D_8E64            
  $5D9A: C8        INY                   
  $5D9B: B1 F0     LDA ($F0),Y           
  $5D9D: 8D 65 8E  STA D_8E65            
  $5DA0: A2 00     LDX #$00              
  $5DA2: AC 62 8E  LDY D_8E62            
  $5DA5: 20 C5 89  JSR L_89C5            
  $5DA8: 8E 56 8E  STX D_8E56            
  $5DAB: 8D 57 8E  STA D_8E57            
  $5DAE: AC 60 8E  LDY D_8E60            
  $5DB1: C0 04     CPY #$04              
  $5DB3: B0 0A     BCS L_5DBF            
  $5DB5: AE 39 8E  LDX D_8E39            
  $5DB8: 20 99 89  JSR L_8999            
  $5DBB: 8A        TXA                   
  $5DBC: 4C C9 5D  JMP L_5DC9            
L_5DBF:
  $5DBF: AD 6C 8E  LDA D_8E6C            
  $5DC2: C9 03     CMP #$03              
  $5DC4: F0 03     BEQ L_5DC9            
  $5DC6: AD 62 8E  LDA D_8E62            
L_5DC9:
  $5DC9: 8D 6C 8E  STA D_8E6C            
  $5DCC: C9 03     CMP #$03              
  $5DCE: F0 08     BEQ L_5DD8            
  $5DD0: A0 00     LDY #$00              
  $5DD2: A2 09     LDX #$09              
  $5DD4: A9 5F     LDA #$5F               ; '_'
  $5DD6: D0 06     BNE L_5DDE            
L_5DD8:
  $5DD8: A0 01     LDY #$01              
  $5DDA: A2 05     LDX #$05              
  $5DDC: A9 5F     LDA #$5F               ; '_'
L_5DDE:
  $5DDE: 8C D3 CE  STY $CED3             
  $5DE1: 8E 5A 8E  STX D_8E5A            
  $5DE4: 8D 5B 8E  STA D_8E5B            
  $5DE7: AC 62 8E  LDY D_8E62            
  $5DEA: 8C 6A 8E  STY D_8E6A            
  $5DED: 8C 6B 8E  STY D_8E6B            
  $5DF0: A2 0D     LDX #$0D              
  $5DF2: 8E 9C CF  STX $CF9C             
  $5DF5: 8E AA CF  STX $CFAA             
  $5DF8: A9 20     LDA #$20               ; ' '
L_5DFA:
  $5DFA: 9D 9C CF  STA $CF9C,X           
  $5DFD: 9D AA CF  STA $CFAA,X           
  $5E00: CA        DEX                   
  $5E01: D0 F7     BNE L_5DFA            
  $5E03: 20 D2 89  JSR L_89D2            
  $5E06: 86 F0     STX $F0               
  $5E08: 85 F1     STA $F1               
  $5E0A: A0 05     LDY #$05              
L_5E0C:
  $5E0C: B1 F0     LDA ($F0),Y           
  $5E0E: 99 A1 CF  STA $CFA1,Y           
  $5E11: 88        DEY                   
  $5E12: 10 F8     BPL L_5E0C            
  $5E14: A2 00     LDX #$00              
  $5E16: AC 6C 8E  LDY D_8E6C            
  $5E19: 20 D2 89  JSR L_89D2            
  $5E1C: 86 F0     STX $F0               
  $5E1E: 85 F1     STA $F1               
  $5E20: A0 05     LDY #$05              
L_5E22:
  $5E22: B1 F0     LDA ($F0),Y           
  $5E24: 99 AF CF  STA $CFAF,Y           
  $5E27: 88        DEY                   
  $5E28: 10 F8     BPL L_5E22            
  $5E2A: A2 00     LDX #$00              
  $5E2C: AC 3C 8E  LDY D_8E3C            
  $5E2F: 20 65 8B  JSR L_8B65            
  $5E32: 8E 58 8E  STX D_8E58            
  $5E35: 8D 59 8E  STA D_8E59            
  $5E38: AE 39 8E  LDX D_8E39            
  $5E3B: AC 61 8E  LDY D_8E61            
  $5E3E: 20 2B 8B  JSR L_8B2B            
  $5E41: 8E 66 8E  STX D_8E66            
  $5E44: 8D 67 8E  STA D_8E67            
  $5E47: B1 F0     LDA ($F0),Y           
  $5E49: 8D 68 8E  STA D_8E68            
  $5E4C: C8        INY                   
  $5E4D: B1 F0     LDA ($F0),Y           
  $5E4F: 8D 69 8E  STA D_8E69            
  $5E52: A2 00     LDX #$00              
  $5E54: 8E 32 5F  STX D_5F32            
  $5E57: 8E 33 5F  STX D_5F33            
L_5E5A:
  $5E5A: A2 00     LDX #$00              
  $5E5C: AC 32 5F  LDY D_5F32            
  $5E5F: B9 66 8E  LDA D_8E66,Y          
  $5E62: A8        TAY                   
  $5E63: 20 38 8B  JSR L_8B38            
  $5E66: 8E 34 5F  STX D_5F34            
  $5E69: AC 33 5F  LDY D_5F33            
  $5E6C: F0 13     BEQ L_5E81            
L_5E6E:
  $5E6E: 88        DEY                   
  $5E6F: 88        DEY                   
  $5E70: D9 4F 8E  CMP D_8E4F,Y          
  $5E73: D0 08     BNE L_5E7D            
  $5E75: BE 4E 8E  LDX D_8E4E,Y          
  $5E78: EC 34 5F  CPX D_5F34            
  $5E7B: F0 15     BEQ L_5E92            
L_5E7D:
  $5E7D: C0 00     CPY #$00              
  $5E7F: D0 ED     BNE L_5E6E            
L_5E81:
  $5E81: AC 33 5F  LDY D_5F33            
  $5E84: 99 4F 8E  STA D_8E4F,Y          
  $5E87: AD 34 5F  LDA D_5F34            
  $5E8A: 99 4E 8E  STA D_8E4E,Y          
  $5E8D: C8        INY                   
  $5E8E: C8        INY                   
  $5E8F: 8C 33 5F  STY D_5F33            
L_5E92:
  $5E92: EE 32 5F  INC D_5F32            
  $5E95: AC 32 5F  LDY D_5F32            
  $5E98: C0 04     CPY #$04              
  $5E9A: 90 BE     BCC L_5E5A            
  $5E9C: AC 33 5F  LDY D_5F33            
L_5E9F:
  $5E9F: C0 08     CPY #$08              
  $5EA1: F0 0C     BEQ L_5EAF            
  $5EA3: A9 00     LDA #$00              
  $5EA5: 99 4E 8E  STA D_8E4E,Y          
  $5EA8: 99 4F 8E  STA D_8E4F,Y          
  $5EAB: C8        INY                   
  $5EAC: C8        INY                   
  $5EAD: D0 F0     BNE L_5E9F            
L_5EAF:
  $5EAF: AE 39 8E  LDX D_8E39            
  $5EB2: AC 60 8E  LDY D_8E60            
  $5EB5: 20 3F 8D  JSR L_8D3F            
  $5EB8: 8E 5C 8E  STX D_8E5C            
  $5EBB: 8D 5D 8E  STA D_8E5D            
  $5EBE: B1 F0     LDA ($F0),Y           
  $5EC0: 8D 5E 8E  STA D_8E5E            
  $5EC3: C8        INY                   
  $5EC4: B1 F0     LDA ($F0),Y           
  $5EC6: 8D 5F 8E  STA D_8E5F            
  $5EC9: AE 60 8E  LDX D_8E60            
  $5ECC: BD EE 5E  LDA D_5EEE,X          
  $5ECF: F0 05     BEQ L_5ED6            
  $5ED1: A9 02     LDA #$02              
  $5ED3: 20 1D 5F  JSR L_5F1D            
L_5ED6:
  $5ED6: 8D 6D 8E  STA D_8E6D            
  $5ED9: C9 00     CMP #$00              
  $5EDB: F0 06     BEQ L_5EE3            
  $5EDD: A2 16     LDX #$16              
  $5EDF: A9 5F     LDA #$5F               ; '_'
  $5EE1: D0 04     BNE L_5EE7            
L_5EE3:
  $5EE3: A2 11     LDX #$11              
  $5EE5: A9 5F     LDA #$5F               ; '_'
L_5EE7:
  $5EE7: 8E 48 8E  STX D_8E48            
  $5EEA: 8D 49 8E  STA D_8E49            
  $5EED: 60        RTS                   
D_5EEE:
  $5EEE:  .byte $01, $01, $01, $01, $01, $00, $00, $00 ; |........|
  $5EF6:  .byte $00, $00, $01, $01, $01, $01, $01, $00 ; |........|
  $5EFE:  .byte $00, $00, $01, $01, $01, $00, $01, $03 ; |........|
  $5F06:  .byte $69, $73, $00, $03                     ; |is..|
  $5F0A:  .text "is not"
  $5F10:  .byte $00, $03, $64, $61, $79, $00, $03, $6E ; |..day..n|
  $5F18:  .byte $69, $67, $68, $74, $00                ; |ight.|
L_5F1D:
  $5F1D: 8D 2F 5F  STA D_5F2F            
  $5F20: AD 04 DD  LDA CIA2_TALO         
L_5F23:
  $5F23: CD 2F 5F  CMP D_5F2F            
  $5F26: 90 06     BCC L_5F2E            
  $5F28: ED 2F 5F  SBC D_5F2F            
  $5F2B: 4C 23 5F  JMP L_5F23            
L_5F2E:
  $5F2E: 60        RTS                   
D_5F2F:
  $5F2F:  .byte $00                                    ; |.|
D_5F30:
  $5F30:  .byte $00                                    ; |.|
D_5F31:
  $5F31:  .byte $00                                    ; |.|
D_5F32:
  $5F32:  .byte $00                                    ; |.|
D_5F33:
  $5F33:  .byte $00                                    ; |.|
D_5F34:
  $5F34:  .byte $00, $17, $00, $00, $00, $00, $07, $00 ; |........|
  $5F3C:  .byte $00, $00, $00, $00, $00, $07, $00, $00 ; |........|
  $5F44:  .byte $00, $00, $00, $00, $00, $07, $00, $00 ; |........|
  $5F4C:  .byte $00, $00, $07, $07, $07, $07, $03, $01 ; |........|
  $5F54:  .byte $00, $01, $01, $07, $07, $00, $07, $07 ; |........|
  $5F5C:  .byte $00, $03, $03, $00, $06, $04, $00, $00 ; |........|
  $5F64:  .byte $00, $07, $07, $07, $07, $03, $03, $00 ; |........|
  $5F6C:  .byte $03, $01, $07, $07, $00, $07, $07, $00 ; |........|
  $5F74:  .byte $03, $07, $00, $06, $06, $00, $00, $07 ; |........|
  $5F7C:  .byte $07, $06, $06, $02, $03, $01, $03, $01 ; |........|
  $5F84:  .byte $01, $06, $06, $06, $06, $06, $01, $00 ; |........|
  $5F8C:  .byte $00, $06, $00, $00, $07, $07, $07, $07 ; |........|
  $5F94:  .byte $06, $04, $06, $03, $01, $03, $01, $00 ; |........|
  $5F9C:  .byte $06, $06, $06, $06, $00, $01, $00, $00 ; |........|
  $5FA4:  .byte $06, $00, $00, $00, $00                ; |.....|
L_5FA9:
  $5FA9: A9 35     LDA #$35               ; '5'
  $5FAB: 85 F0     STA $F0               
  $5FAD: A9 5F     LDA #$5F               ; '_'
  $5FAF: 85 F1     STA $F1               
  $5FB1: A9 01     LDA #$01              
  $5FB3: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $5FB6:  .byte $2E, $01, $00, $01, $00, $01, $00, $01 ; |........|
  $5FBE:  .byte $00, $01, $01, $02, $00, $02, $00, $02 ; |........|
  $5FC6:  .byte $00, $02, $00, $02, $00, $02, $00, $02 ; |........|
  $5FCE:  .byte $01, $03, $00, $03, $00, $03, $00, $03 ; |........|
  $5FD6:  .byte $00, $03, $00, $03, $00, $03, $00, $03 ; |........|
  $5FDE:  .byte $01, $04, $00, $04, $00, $04, $00, $04 ; |........|
  $5FE6:  .byte $00, $04, $01, $05, $01, $06, $01, $07 ; |........|
  $5FEE:  .byte $01, $08, $01, $09, $04, $0D, $00, $0D ; |........|
  $5FF6:  .byte $04, $11, $02, $13, $01, $14, $03, $17 ; |........|
  $5FFE:  .byte $00, $17, $04, $1B, $02, $1D, $00, $1D ; |........|
  $6006:  .byte $03, $20, $04, $24, $00, $24, $04, $28 ; |. .$.$.(|
  $600E:  .byte $04, $2C, $00, $2C, $00, $2C, $00, $2C ; |.,.,.,.,|
  $6016:  .byte $01, $2D, $01, $2E, $01, $2F, $01, $30 ; |.-.../.0|
  $601E:  .byte $02, $32, $03, $35, $00, $35, $03, $38 ; |.2.5.5.8|
  $6026:  .byte $02, $3A, $02, $3C, $05, $41, $00, $41 ; |.:.<.A.A|
  $602E:  .byte $05, $46, $02, $48, $00, $48, $01, $49 ; |.F.H.H.I|
  $6036:  .byte $02, $4B, $00, $4B, $01, $4C, $02, $4E ; |.K.K.L.N|
  $603E:  .byte $00, $4E, $00, $4E, $01, $4F, $01, $50 ; |.N.N.O.P|
  $6046:  .byte $01, $51, $01, $52, $01, $53, $01, $54 ; |.Q.R.S.T|
  $604E:  .byte $03, $57, $02, $59, $04, $5D, $02, $5F ; |.W.Y.]._|
  $6056:  .byte $01, $60, $03, $63, $02, $65, $04, $69 ; |.`.c.e.i|
  $605E:  .byte $02, $6B, $01, $6C, $00, $6C, $00, $6C ; |.k.l.l.l|
  $6066:  .byte $01, $6D, $00, $6D, $00, $6D, $01, $6E ; |.m.m.m.n|
  $606E:  .byte $01, $6F, $01, $70, $01, $71, $01, $72 ; |.o.p.q.r|
  $6076:  .byte $01, $73, $02, $75, $01, $76, $03, $79 ; |.s.u.v.y|
  $607E:  .byte $03, $7C, $03, $7F, $00, $7F, $01, $80 ; |.|......|
  $6086:  .byte $03, $83, $03, $86, $03, $89, $00, $89 ; |........|
  $608E:  .byte $01, $8A, $00, $8A, $00, $8A, $01, $8B ; |........|
  $6096:  .byte $00, $8B, $00, $8B, $00, $8B, $00, $07 ; |........|
  $609E:  .byte $00, $00, $00, $00, $00, $00, $00, $6B ; |.......k|
  $60A6:  .byte $64, $02, $38, $00, $01, $01, $C3, $64 ; |d.8....d|
  $60AE:  .byte $18, $46, $0B, $01, $01, $1B, $65, $0C ; |.F....e.|
  $60B6:  .byte $4B, $01, $02, $01, $9F, $65, $02, $50 ; |K....e.P|
  $60BE:  .byte $00, $02, $01, $1F, $66, $02, $32, $00 ; |....f.2.|
  $60C6:  .byte $01, $02, $A6, $66, $02, $37, $00, $01 ; |...f.7..|
  $60CE:  .byte $01, $FC, $66, $02, $35, $00, $01, $01 ; |..f.5...|
  $60D6:  .byte $59, $67, $0C, $4B, $01, $02, $01, $7F ; |Yg.K....|
  $60DE:  .byte $67, $0D, $4B, $02, $01, $02, $7F, $67 ; |g.K....g|
  $60E6:  .byte $0D, $4B, $02, $01, $02, $A3, $67, $1A ; |.K....g.|
  $60EE:  .byte $47, $03, $01, $01, $CD, $67, $12, $38 ; |G....g.8|
  $60F6:  .byte $04, $01, $01, $F2, $67, $0B, $4C, $05 ; |....g.L.|
  $60FE:  .byte $02, $01, $19, $68, $20, $49, $06, $01 ; |...h I..|
  $6106:  .byte $01, $30, $68, $16, $38, $07, $01, $01 ; |.0h.8...|
  $610E:  .byte $4B, $68, $29, $72, $08, $01, $01, $66 ; |Kh)r...f|
  $6116:  .byte $68, $2A, $37, $09, $01, $01, $9C, $68 ; |h*7....h|
  $611E:  .byte $2B, $34, $0A, $01, $01, $D6, $68, $0C ; |+4....h.|
  $6126:  .byte $49, $01, $02, $02, $FD, $68, $0D, $49 ; |I....h.I|
  $612E:  .byte $02, $02, $02, $7D, $69, $1A, $47, $03 ; |...}i.G.|
  $6136:  .byte $01, $01, $EF, $69, $12, $38, $04, $01 ; |...i.8..|
  $613E:  .byte $01, $78, $6A, $0B, $4C, $05, $01, $02 ; |.xj.L...|
  $6146:  .byte $A1, $6A, $20, $49, $06, $01, $01, $BA ; |.j I....|
  $614E:  .byte $6A, $16, $38, $07, $01, $01, $E5, $6A ; |j.8....j|
  $6156:  .byte $29, $72, $08, $01, $01, $02, $6B, $2A ; |)r....k*|
  $615E:  .byte $37, $09, $01, $01, $38, $6B, $2A, $34 ; |7...8k*4|
  $6166:  .byte $0A, $01, $01, $72, $6B, $18, $46, $0B ; |...rk.F.|
  $616E:  .byte $01, $01, $8A, $6B, $21, $49, $0C, $01 ; |...k!I..|
  $6176:  .byte $01, $A3, $6B, $11, $4B, $0D, $01, $02 ; |..k.K...|
  $617E:  .byte $B9, $6B, $22, $53, $0E, $01, $01, $D9 ; |.k"S....|
  $6186:  .byte $6B, $25, $61, $0F, $01, $01, $F7, $6B ; |k%a....k|
  $618E:  .byte $24, $58, $10, $01, $01, $15, $6C, $23 ; |$X....l#|
  $6196:  .byte $60, $12, $01, $01, $34, $6C, $18, $46 ; |`...4l.F|
  $619E:  .byte $0B, $01, $01, $34, $6C, $18, $46, $0B ; |...4l.F.|
  $61A6:  .byte $01, $01, $9D, $6C, $21, $49, $0C, $01 ; |...l!I..|
  $61AE:  .byte $01, $16, $6D, $11, $4B, $0D, $01, $02 ; |..m.K...|
  $61B6:  .byte $7B, $6D, $22, $53, $0E, $01, $01, $97 ; |{m"S....|
  $61BE:  .byte $6D, $25, $61, $0F, $01, $01, $B1, $6D ; |m%a....m|
  $61C6:  .byte $26, $58, $11, $01, $01, $D1, $6D, $23 ; |&X....m#|
  $61CE:  .byte $60, $12, $01, $01, $EC, $6D, $02, $3C ; |`....m.<|
  $61D6:  .byte $00, $06, $07, $65, $6E, $02, $28, $00 ; |...en.(.|
  $61DE:  .byte $06, $06, $E1, $6E, $02, $37, $00, $07 ; |...n.7..|
  $61E6:  .byte $07, $5D, $6F, $02, $5F, $00, $05, $05 ; |.]o._...|
  $61EE:  .byte $BB, $6F, $15, $58, $19, $08, $06, $E9 ; |.o.X....|
  $61F6:  .byte $6F, $26, $65, $21, $03, $07, $16, $70 ; |o&e!...p|
  $61FE:  .byte $1D, $51, $1E, $07, $0B, $41, $70, $27 ; |.Q...Ap'|
  $6206:  .byte $53, $22, $07, $04, $6D, $70, $0A, $56 ; |S"..mp.V|
  $620E:  .byte $14, $03, $04, $92, $70, $13, $5D, $18 ; |....p.].|
  $6216:  .byte $0B, $07, $B7, $70, $1F, $61, $1F, $06 ; |...p.a..|
  $621E:  .byte $06, $D9, $70, $21, $6A, $20, $07, $07 ; |..p!j ..|
  $6226:  .byte $F5, $70, $2A, $51, $23, $0B, $07, $2E ; |.p*Q#...|
  $622E:  .byte $71, $2B, $47, $24, $07, $0B, $6C, $71 ; |q+G$..lq|
  $6236:  .byte $15, $48, $19, $04, $07, $A4, $71, $26 ; |.H....q&|
  $623E:  .byte $63, $21, $03, $0A, $D1, $71, $19, $48 ; |c!...q.H|
  $6246:  .byte $1D, $0B, $07, $54, $72, $27, $40, $22 ; |...Tr'@"|
  $624E:  .byte $03, $04, $DC, $72, $0D, $3A, $15, $07 ; |...r.:..|
  $6256:  .byte $03, $56, $73, $12, $48, $17, $07, $04 ; |.Vs.H...|
  $625E:  .byte $B8, $73, $0A, $48, $14, $03, $04, $35 ; |.s.H...5|
  $6266:  .byte $74, $13, $48, $18, $04, $07, $5C, $74 ; |t.H...\t|
  $626E:  .byte $1F, $4E, $1F, $07, $0B, $80, $74, $04 ; |.N....t.|
  $6276:  .byte $43, $13, $03, $04, $9E, $74, $0F, $4D ; |C....t.M|
  $627E:  .byte $16, $05, $07, $C6, $74, $21, $53, $20 ; |....t!S |
  $6286:  .byte $0A, $0A, $E4, $74, $2A, $51, $23, $0B ; |...t*Q#.|
  $628E:  .byte $04, $1D, $75, $2B, $47, $24, $07, $0B ; |..u+G$..|
  $6296:  .byte $57, $75, $16, $5A, $1A, $0B, $07, $72 ; |Wu.Z...r|
  $629E:  .byte $75, $17, $5A, $1B, $0B, $07, $A4, $75 ; |u.Z....u|
  $62A6:  .byte $18, $54, $1C, $09, $06, $C6, $75, $16 ; |.T....u.|
  $62AE:  .byte $4B, $1A, $05, $07, $23, $76, $17, $4E ; |K...#v.N|
  $62B6:  .byte $1B, $0A, $06, $51, $76, $18, $4E, $1C ; |...Qv.N.|
  $62BE:  .byte $0A, $07, $6F, $76, $02, $69, $00, $0E ; |..ov.i..|
  $62C6:  .byte $0E, $79, $76, $02, $74, $00, $0C, $0E ; |.yv.t...|
  $62CE:  .byte $08, $77, $02, $55, $00, $0D, $0F, $8A ; |.w.U....|
  $62D6:  .byte $77, $02, $5A, $00, $0D, $0D, $F9, $77 ; |w.Z....w|
  $62DE:  .byte $01, $44, $00, $0F, $0D, $51, $78, $1D ; |.D...Qx.|
  $62E6:  .byte $5B, $25, $0C, $0F, $85, $78, $09, $53 ; |[%...x.S|
  $62EE:  .byte $26, $0D, $0D, $B5, $78, $12, $39, $27 ; |&...x.9'|
  $62F6:  .byte $0F, $0F, $FC, $78, $26, $57, $28, $0D ; |...x&W(.|
  $62FE:  .byte $0D, $31, $79, $1B, $5E, $29, $0E, $0E ; |.1y.^)..|
  $6306:  .byte $54, $79, $0C, $58, $2A, $10, $0D, $7A ; |Ty.X*..z|
  $630E:  .byte $79, $1A, $59, $30, $0E, $0E, $A2, $79 ; |y.Y0...y|
  $6316:  .byte $16, $46, $31, $0F, $0F, $CD, $79, $0E ; |.F1...y.|
  $631E:  .byte $5C, $2F, $0D, $0D, $F8, $79, $08, $6B ; |\/...y.k|
  $6326:  .byte $2E, $10, $0D, $1B, $7A, $23, $58, $2B ; |....z#X+|
  $632E:  .byte $0E, $0E, $4F, $7A, $22, $5D, $32, $0E ; |..Oz"]2.|
  $6336:  .byte $0E, $79, $7A, $1D, $57, $25, $0D, $0D ; |.yz.W%..|
  $633E:  .byte $A9, $7A, $09, $53, $26, $0D, $0D, $35 ; |.z.S&..5|
  $6346:  .byte $7B, $12, $5C, $27, $0C, $0C, $BD, $7B ; |{.\'...{|
  $634E:  .byte $26, $4B, $28, $0F, $0F, $2C, $7C, $1B ; |&K(..,|.|
  $6356:  .byte $5E, $29, $0E, $0E, $4F, $7C, $0C, $51 ; |^)..O|.Q|
  $635E:  .byte $2A, $0F, $0F, $75, $7C, $1A, $64, $30 ; |*..u|.d0|
  $6366:  .byte $0C, $0E, $98, $7C, $16, $5E, $31, $0E ; |...|.^1.|
  $636E:  .byte $0C, $BE, $7C, $0E, $5C, $2F, $0D, $0D ; |..|.\/..|
  $6376:  .byte $E5, $7C, $08, $6B, $2E, $10, $0D, $03 ; |.|.k....|
  $637E:  .byte $7D, $23, $58, $2B, $0E, $0E, $2B, $7D ; |}#X+..+}|
  $6386:  .byte $22, $40, $32, $0F, $0F, $54, $7D, $11 ; |"@2..T}.|
  $638E:  .byte $74, $2C, $0C, $0C, $7A, $7D, $11, $6D ; |t,..z}.m|
  $6396:  .byte $2C, $0E, $0E, $A0, $7D, $1F, $63, $2D ; |,...}.c-|
  $639E:  .byte $0E, $0D, $AD, $7D, $1F, $55, $2D, $0D ; |...}.U-.|
  $63A6:  .byte $0F, $BA, $7D, $02, $6E, $00, $12, $19 ; |..}.n...|
  $63AE:  .byte $C4, $7D, $02, $58, $00, $14, $14, $50 ; |.}.X...P|
  $63B6:  .byte $7E, $02, $5D, $00, $15, $13, $CD, $7E ; |~.]....~|
  $63BE:  .byte $02, $63, $00, $18, $18, $06, $7F, $01 ; |.c......|
  $63C6:  .byte $3C, $00, $13, $12, $5F, $7F, $01, $47 ; |<..._..G|
  $63CE:  .byte $00, $19, $19, $B1, $7F, $1C, $82, $33 ; |.......3|
  $63D6:  .byte $11, $18, $D7, $7F, $16, $5C, $34, $12 ; |.....\4.|
  $63DE:  .byte $14, $F4, $7F, $29, $62, $35, $18, $16 ; |...)b5..|
  $63E6:  .byte $1F, $80, $19, $4E, $36, $17, $17, $3C ; |...N6..<|
  $63EE:  .byte $80, $0B, $5A, $38, $13, $12, $56, $80 ; |..Z8..V.|
  $63F6:  .byte $13, $56, $39, $15, $13, $70, $80, $20 ; |.V9..p. |
  $63FE:  .byte $52, $3A, $19, $19, $8A, $80, $12, $49 ; |R:.....I|
  $6406:  .byte $3B, $15, $15, $B1, $80, $1F, $40, $3D ; |;.....@=|
  $640E:  .byte $19, $14, $DB, $80, $11, $60, $3E, $16 ; |.....`>.|
  $6416:  .byte $16, $08, $81, $1C, $82, $33, $18, $11 ; |.....3..|
  $641E:  .byte $35, $81, $16, $5C, $34, $12, $14, $AE ; |5..\4...|
  $6426:  .byte $81, $29, $62, $35, $18, $14, $22, $82 ; |.)b5..".|
  $642E:  .byte $22, $47, $37, $16, $17, $96, $82, $0B ; |"G7.....|
  $6436:  .byte $5A, $38, $12, $13, $B0, $82, $13, $56 ; |Z8.....V|
  $643E:  .byte $39, $13, $15, $CA, $82, $20, $52, $3A ; |9.... R:|
  $6446:  .byte $19, $19, $E4, $82, $12, $49, $3B, $13 ; |.....I;.|
  $644E:  .byte $12, $0B, $83, $15, $4A, $3C, $15, $15 ; |....J<..|
  $6456:  .byte $32, $83, $28, $56, $41, $19, $19, $5B ; |2.(VA..[|
  $645E:  .byte $83, $06, $7A, $42, $11, $11, $7A, $83 ; |..zB..z.|
  $6466:  .byte $06, $7A, $42, $11, $11, $03           ; |.zB...|
  $646C:  .text "enemy fighters over Benghazi, ONC VC16, "
  $6494:  .text "and Benina, ONC VC15, in this practice m"
  $64BC:  .text "ission"
  $64C2:  .byte $00, $03                               ; |..|
  $64C4:  .text "Libyan oil terminal at Ras Lanuf, ONC UC"
  $64EC:  .text "82, will be destroyed in this practice m"
  $6514:  .text "ission"
  $651A:  .byte $00, $03                               ; |..|
  $651C:  .text "are to destroy the military headquarters"
  $6544:  .text " (HQ) bunker in downtown Tripoli, ONC TC"
  $656C:  .text "87. This is a dress rehearsal of an actu"
  $6594:  .text "al mission"
  $659E:  .byte $00, $03                               ; |..|
  $65A0:  .text "airborne recon must not detect a new nav"
  $65C8:  .text "al concentration. Ambush and destroy the"
  $65F0:  .text " Libyan Tu+95D orbiting NW of Sirt in ON"
  $6618:  .text "C UC44"
  $661E:  .byte $00, $03                               ; |..|
  $6620:  .text "a Libyan commando raid flying at low alt"
  $6648:  .text "itude from Port Brega, VC02, to Khania o"
  $6670:  .text "n Crete, VD52. Ambush and destroy their "
  $6698:  .text "AN+72 Coaler "
  $66A5:  .byte $00, $03, $D4, $F2, $E9, $F0, $EF, $EC ; |........|
  $66AD:  .byte $E9, $A0, $F4, $EF, $A0, $C2, $E5, $EE ; |........|
  $66B5:  .byte $E7, $E8, $E1, $FA, $E9, $A0, $E1, $F4 ; |........|
  $66BD:  .byte $A0, $B1, $B6, $AC, $B0, $B0, $B0, $A7 ; |........|
  $66C5:  .byte $AE, $A0                               ; |..|
  $66C7:  .text "To cripple their armed forces, shoot dow"
  $66EF:  .text "n his AN+72 "
  $66FB:  .byte $00, $03                               ; |..|
  $66FD:  .text "a Libyan MiG interceptor orbiting at UC9"
  $6725:  .byte $35, $2C, $20, $F4, $EF, $A0, $E3, $EF ; |5, .....|
  $672D:  .byte $F6, $E5, $F2, $A0, $E1, $EE, $EF, $F4 ; |........|
  $6735:  .byte $E8, $E5, $F2, $A0, $C6, $AB, $B1, $B9 ; |........|
  $673D:  .byte $A7, $F3, $A0, $E4, $E5, $E5, $F0, $A0 ; |........|
  $6745:  .byte $F0, $E5, $EE, $E5, $F4, $F2, $E1, $F4 ; |........|
  $674D:  .byte $E9, $EF, $EE, $A0, $ED, $E9, $F3, $F3 ; |........|
  $6755:  .byte $E9, $EF, $EE, $00, $03                ; |.....|
  $675A:  .text "the Libyan Army HQ bunker, ONC TC87,"
  $677E:  .byte $00, $03                               ; |..|
  $6780:  .text "the Tripoli SAM battery, ONC TC97,"
  $67A2:  .byte $00, $03                               ; |..|
  $67A4:  .text "the Gulf of Sirte SAM battery, ONC UC92,"
  $67CC:  .byte $00, $03                               ; |..|
  $67CE:  .text "the Benghazi-Benina SAMs, ONC VC15,"
  $67F1:  .byte $00, $03                               ; |..|
  $67F3:  .text "Idris airbase near Tripoli, ONC TC87,"
  $6818:  .byte $00, $03                               ; |..|
  $681A:  .text "Port Brega, ONC VC02,"
  $682F:  .byte $00, $03                               ; |..|
  $6831:  .text "Benina airbase, ONC VC15,"
  $684A:  .byte $00, $03                               ; |..|
  $684C:  .text "Sabha airfield, ONC UB06,"
  $6865:  .byte $00, $03                               ; |..|
  $6867:  .text "a Libyan missile boat at sea North of Si"
  $688F:  .text "rt, ONC UC55"
  $689B:  .byte $00, $03                               ; |..|
  $689D:  .text "a Libyan missile boat at sea Northeast o"
  $68C5:  .text "f Sirt, ONC UC75"
  $68D5:  .byte $00, $03                               ; |..|
  $68D7:  .text "Libyan High Command HQ bunker in TC87"
  $68FC:  .byte $00, $03                               ; |..|
  $68FE:  .text "Tripoli SAM battery, ONC TC97, is once a"
  $6926:  .text "gain operational. You are ordered to dis"
  $694E:  .text "able it by destroying its radar control "
  $6976:  .text "bunker"
  $697C:  .byte $00, $03                               ; |..|
  $697E:  .text "Gulf of Sirte SAM battery, ONC UC92, is "
  $69A6:  .text "once again operational. You are ordered "
  $69CE:  .text "destroy its radar control bunker"
  $69EE:  .byte $00, $03                               ; |..|
  $69F0:  .text "Benghazi-Benina SAM battery at ONC VC15 "
  $6A18:  .text "is once again operational. You are to el"
  $6A40:  .text "iminate its radar control bunker, crippl"
  $6A68:  .text "ing the battery"
  $6A77:  .byte $00, $03                               ; |..|
  $6A79:  .text "at Idris airbase near Tripoli, ONC TC87"
  $6AA0:  .byte $00, $03                               ; |..|
  $6AA2:  .text "at Port Brega, ONC VC02"
  $6AB9:  .byte $00, $03                               ; |..|
  $6ABB:  .text "at Benina airbase near Benghazi, ONC VC1"
  $6AE3:  .byte $35, $00, $03                          ; |5..|
  $6AE6:  .text "at Sabha airfield, ONC UB06"
  $6B01:  .byte $00, $03                               ; |..|
  $6B03:  .text " Libyan missile boat at sea North of Sir"
  $6B2B:  .text "t, ONC UC55,"
  $6B37:  .byte $00, $03                               ; |..|
  $6B39:  .text " Libyan missile boat at sea Northeast of"
  $6B61:  .text " Sirt, ONC UC75,"
  $6B71:  .byte $00, $03                               ; |..|
  $6B73:  .text "at Ras Lanuf, ONC UC82"
  $6B89:  .byte $00, $03                               ; |..|
  $6B8B:  .text "at Port Brega, ONC VC02"
  $6BA2:  .byte $00, $03                               ; |..|
  $6BA4:  .text "at Tripoli, ONC TC97"
  $6BB8:  .byte $00, $03                               ; |..|
  $6BBA:  .text "the Raguba oil wells, ONC UC90"
  $6BD8:  .byte $00, $03                               ; |..|
  $6BDA:  .text "the Waha oil wells, ONC VB18"
  $6BF6:  .byte $00, $03                               ; |..|
  $6BF8:  .text "the Amal oil wells, ONC VC20"
  $6C14:  .byte $00, $03                               ; |..|
  $6C16:  .text "the Gialo oil wells, ONC VB39"
  $6C33:  .byte $00, $03                               ; |..|
  $6C35:  .text "must destroy the central oil terminal "
  $6C5B:  .byte $E1, $F4, $A0, $D2, $E1, $F3, $A0, $CC ; |........|
  $6C63:  .byte $E1, $EE, $F5, $E6, $AC, $A0, $CF, $CE ; |........|
  $6C6B:  .byte $C3, $A0, $D5, $C3, $B8, $B2, $AC, $A0 ; |........|
  $6C73:  .byte $E4, $E5, $F3, $F4, $F2, $EF, $F9, $E9 ; |........|
  $6C7B:  .byte $EE, $E7, $A0, $CC, $E9, $E2, $F9, $E1 ; |........|
  $6C83:  .byte $A7, $F3, $A0                          ; |...|
  $6C86:  .text "main source of revenue"
  $6C9C:  .byte $00, $03                               ; |..|
  $6C9E:  .text "must destroy the oil terminals at Port B"
  $6CC6:  .text "rega, ONC VC02, reducing Libyan economic"
  $6CEE:  .text " and strategic influence in this region"
  $6D15:  .byte $00, $03                               ; |..|
  $6D17:  .text "must destroy the oil terminal at Tripoli"
  $6D3F:  .text ", ONC TC97, damaging Libyan prestige and"
  $6D67:  .text " economic influence"
  $6D7A:  .byte $00, $03                               ; |..|
  $6D7C:  .text "Raguba oil wells, ONC UC90"
  $6D96:  .byte $00, $03                               ; |..|
  $6D98:  .text "Waha oil wells, ONC VB18"
  $6DB0:  .byte $00, $03                               ; |..|
  $6DB2:  .text "Jalo Oasis oil wells, ONC VC30"
  $6DD0:  .byte $00, $03                               ; |..|
  $6DD2:  .text "Gialo oil wells, ONC VB39"
  $6DEB:  .byte $00, $03                               ; |..|
  $6DED:  .text "P+3 recon planes must not detect friendl"
  $6E15:  .text "y shipping. Ambush and destroy this nava"
  $6E3D:  .text "l bomber in ONC KY17, "
  $6E53:  .byte $E6, $EC, $F9, $E9, $EE, $E7, $A0, $E1 ; |........|
  $6E5B:  .byte $F4, $A0, $B1, $B6, $AC, $B0, $B0, $B0 ; |........|
  $6E63:  .byte $A7, $00, $03                          ; |...|
  $6E66:  .text "terrorist paratroops flying at low altit"
  $6E8E:  .text "ude from Shiraz, ONC JZ93, to Doha in Qa"
  $6EB6:  .text "tar, JY73. Ambush and destroy their C+13"
  $6EDE:  .byte $30, $20, $00, $03                     ; |0 ..|
  $6EE2:  .text "Bandar Khomeyni, ONC JZ44, to Bandar "
  $6F07:  .byte $A7, $C1, $E2, $E2, $E1, $F3, $AC, $A0 ; |........|
  $6F0F:  .byte $CB, $D9, $B6, $B8, $A0, $E1, $F4, $A0 ; |........|
  $6F17:  .byte $ED, $E5, $E4, $E9, $F5, $ED, $A0, $E1 ; |........|
  $6F1F:  .byte $EC, $F4, $E9, $F4, $F5, $E4, $E5, $AE ; |........|
  $6F27:  .byte $A0                                    ; |.|
  $6F28:  .text "To cripple their armed forces, shoot dow"
  $6F50:  .text "n his C+130 "
  $6F5C:  .byte $00, $03, $C9, $F2, $E1, $EE, $E9, $E1 ; |........|
  $6F64:  .byte $EE, $A0, $E6, $E9, $E7, $E8, $F4, $E5 ; |........|
  $6F6C:  .byte $F2, $F3, $A0, $E1, $F4, $A0, $B2, $B4 ; |........|
  $6F74:  .byte $AC, $B0, $B0, $B0, $A7, $A0, $E9, $EE ; |........|
  $6F7C:  .byte $A0, $F4, $E8, $E5, $A0                ; |.....|
  $6F81:  .text "vicinity of ONC JY99 to open a route for"
  $6FA9:  .text " a major air raid"
  $6FBA:  .byte $00, $03                               ; |..|
  $6FBC:  .text "the Iranian military HQ in Shiraz, ONC J"
  $6FE4:  .byte $5A, $39, $33, $2C, $00, $03, $F4, $E8 ; |Z93,....|
  $6FEC:  .byte $E5, $A0, $D3, $E8, $E9, $A7, $E9, $F4 ; |........|
  $6FF4:  .byte $E5, $A0, $F4, $E5, $F2, $F2, $EF, $F2 ; |........|
  $6FFC:  .byte $E9, $F3, $F4, $A0, $C8, $D1, $A0, $E9 ; |........|
  $7004:  .byte $EE, $A0                               ; |..|
  $7006:  .text "Yazd, ONC KZ37,"
  $7015:  .byte $00, $03, $F4, $E8, $E5, $A0, $C2, $E1 ; |........|
  $701D:  .byte $EE, $E4, $E1, $F2, $A0, $A7, $C1, $E2 ; |........|
  $7025:  .byte $E2, $E1, $F3, $A0, $D3, $C1, $CD, $A0 ; |........|
  $702D:  .byte $E4, $E5, $E6, $E5, $EE, $F3, $E5, $F3 ; |........|
  $7035:  .byte $AC, $A0                               ; |..|
  $7037:  .text "ONC KY68,"
  $7040:  .byte $00, $03                               ; |..|
  $7042:  .text "the Karun Highlands SAM battery, ONC JZ3"
  $706A:  .byte $37, $2C, $00, $03                     ; |7,..|
  $706E:  .text "the Esfahan SAM defenses, ONC JZ89,"
  $7091:  .byte $00, $03                               ; |..|
  $7093:  .text "Shiraz military airfield, ONC JZ93,"
  $70B6:  .byte $00, $03, $C2, $E1, $EE, $E4, $E1, $F2 ; |........|
  $70BE:  .byte $A0, $A7, $C1, $E2, $E2, $E1, $F3, $A0 ; |........|
  $70C6:  .byte $E1, $E9, $F2, $E2, $E1, $F3, $E5, $AC ; |........|
  $70CE:  .byte $A0, $CF, $CE, $C3, $A0, $CB, $D9, $B6 ; |........|
  $70D6:  .byte $B8, $AC, $00, $03                     ; |....|
  $70DA:  .text "Kerman airstrip, ONC KZ74,"
  $70F4:  .byte $00, $03                               ; |..|
  $70F6:  .text "an Iranian missile boat south of Kharg i"
  $711E:  .text "sland, ONC JY69"
  $712D:  .byte $00, $03                               ; |..|
  $712F:  .text "an Iranian missile boat near the Straits"
  $7157:  .text " of Hormuz, ONC KZ56"
  $716B:  .byte $00, $03                               ; |..|
  $716D:  .text "Iranian southern front HQ building in Sh"
  $7195:  .text "iraz, ONC JZ93"
  $71A3:  .byte $00, $03, $D3, $E8, $E9, $A7, $E9, $F4 ; |........|
  $71AB:  .byte $E5, $A0, $F4, $E5, $F2, $F2, $EF, $F2 ; |........|
  $71B3:  .byte $E9, $F3, $F4, $A0, $E3, $E1, $ED, $F0 ; |........|
  $71BB:  .byte $A0, $C8, $D1, $A0, $E9, $EE, $A0, $D9 ; |........|
  $71C3:  .byte $E1, $FA, $E4, $AC, $A0                ; |.....|
  $71C8:  .text "ONC KZ37"
  $71D0:  .byte $00, $03                               ; |..|
  $71D2:  .text "Bandar-e Lengeh SAM battery, ONC KY47, i"
  $71FA:  .text "s still operational. You are ordered to "
  $7222:  .text "disable it by destroying its radar contr"
  $724A:  .text "ol bunker"
  $7253:  .byte $00, $03                               ; |..|
  $7255:  .text "Karun Highlands SAM battery, ONC JZ37, i"
  $727D:  .text "s once again operational. You are ordere"
  $72A5:  .text "d to disable it by destroying its radar "
  $72CD:  .text "control bunker"
  $72DB:  .byte $00, $03                               ; |..|
  $72DD:  .text "Bushehr SAM system, ONC JZ71, is still o"
  $7305:  .text "perational. You are ordered to disable i"
  $732D:  .text "t by destroying its radar control bunker"
  $7355:  .byte $00, $03                               ; |..|
  $7357:  .text "Shiraz SAM emplacement, ONC JZ93, is onc"
  $737F:  .text "e again operational. You are ordered to "
  $73A7:  .text "destroy the site"
  $73B7:  .byte $00, $03                               ; |..|
  $73B9:  .text "Esfahan SAM battery, ONC JZ89, is causin"
  $73E1:  .text "g us problems. You are ordered to disabl"
  $7409:  .text "e it by destroying its radar control bun"
  $7431:  .byte $6B, $65, $72, $00, $03                ; |ker..|
  $7436:  .text "at Shiraz military airfield, ONC JZ93"
  $745B:  .byte $00, $03, $E1, $F4, $A0, $C2, $E1, $EE ; |........|
  $7463:  .byte $E4, $E1, $F2, $A0, $A7, $C1, $E2, $E2 ; |........|
  $746B:  .byte $E1, $F3, $A0, $E1, $E9, $F2, $E2, $E1 ; |........|
  $7473:  .byte $F3, $E5, $AC, $A0, $CF, $CE, $C3, $A0 ; |........|
  $747B:  .byte $CB, $D9, $B6, $B8, $00, $03           ; |......|
  $7481:  .text "at Masjed Soleyman, ONC JZ47"
  $749D:  .byte $00, $03                               ; |..|
  $749F:  .text "at Bushehr naval air station, ONC JZ71"
  $74C5:  .byte $00, $03                               ; |..|
  $74C7:  .text "at Kerman airstrip, ONC KZ74"
  $74E3:  .byte $00, $03                               ; |..|
  $74E5:  .text "n Iranian missile boat south of Kharg Is"
  $750D:  .text "land, ONC JY69,"
  $751C:  .byte $00, $03                               ; |..|
  $751E:  .text "n Iranian missile boat near the Tumbs is"
  $7546:  .text "lands, ONC KY56,"
  $7556:  .byte $00, $03                               ; |..|
  $7558:  .text "on Kharg Island, ONC JZ61"
  $7571:  .byte $00, $03                               ; |..|
  $7573:  .text "the oil platform south of Kharg Island, "
  $759B:  .text "ONC JZ61"
  $75A3:  .byte $00, $03                               ; |..|
  $75A5:  .text "the Gulkhari oil wells, ONC JZ72"
  $75C5:  .byte $00, $03                               ; |..|
  $75C7:  .text "must destroy the oil terminal on Kharg I"
  $75EF:  .text "sland, ONC JZ61, injuring Iranian econom"
  $7617:  .text "ic strength"
  $7622:  .byte $00, $03                               ; |..|
  $7624:  .text "oil platform south of Kharg Island, ONC "
  $764C:  .byte $4A, $5A, $36, $31, $00, $03           ; |JZ61..|
  $7652:  .text "Gulkhari oil wells, ONC JZ72"
  $766E:  .byte $00, $03                               ; |..|
  $7670:  .text "ONC XX82"
  $7678:  .byte $00, $03                               ; |..|
  $767A:  .text "airborne recon must not bring in photos "
  $76A2:  .text "it took of a sensitive operation. Ambush"
  $76CA:  .text " and destroy the TU+95D flying east from"
  $76F2:  .text " ONC WX07 toward XX96"
  $7707:  .byte $00, $03                               ; |..|
  $7709:  .text "SPETSNAZ commandos flying northwest on t"
  $7731:  .text "he deck from Monchegorsk, ONC XW67, to N"
  $7759:  .text "arvik, ONC WX10. Ambush and destroy thei"
  $7781:  .text "r AN+72 "
  $7789:  .byte $00, $03                               ; |..|
  $778B:  .text "the southeast through ONC XW90 to Kilden"
  $77B3:  .text "stroy, ONC XX60. To cripple their armed "
  $77DB:  .text "forces, shoot down his AN+72 "
  $77F8:  .byte $00, $03                               ; |..|
  $77FA:  .text "an interceptor patrolling at ONC XX46 "
  $7820:  .byte $F4, $EF, $A0, $E3, $EF, $F6, $E5, $F2 ; |........|
  $7828:  .byte $A0, $E1, $EE, $EF, $F4, $E8, $E5, $F2 ; |........|
  $7830:  .byte $A0, $C6, $AB, $B1, $B9, $A7, $F3, $A0 ; |........|
  $7838:  .byte $E4, $E5, $E5, $F0, $A0, $F0, $E5, $EE ; |........|
  $7840:  .byte $E5, $F4, $F2, $E1, $F4, $E9, $EF, $EE ; |........|
  $7848:  .byte $A0, $ED, $E9, $F3, $F3, $E9, $EF, $EE ; |........|
  $7850:  .byte $00, $03                               ; |..|
  $7852:  .text "the Northern Fleet Headquarters bunker a"
  $787A:  .text "t ONC XX71"
  $7884:  .byte $00, $03                               ; |..|
  $7886:  .text "the SAM battery covering Kandalaksha, ON"
  $78AE:  .text "C XW56"
  $78B4:  .byte $00, $03                               ; |..|
  $78B6:  .text "the SAM battery covering the western app"
  $78DE:  .text "roaches to Murmansk, ONC XX41"
  $78FB:  .byte $00, $03                               ; |..|
  $78FD:  .text "the SAM battery covering Eastern Murmans"
  $7925:  .text "k, ONC XX70"
  $7930:  .byte $00, $03                               ; |..|
  $7932:  .text "at Murmansk, coordinates ONC XX61"
  $7953:  .byte $00, $03                               ; |..|
  $7955:  .text "at Kandalaksha, coordinates ONC XW56"
  $7979:  .byte $00, $03                               ; |..|
  $797B:  .text "Kilpyaur airbase, coordinates ONC XX51"
  $79A1:  .byte $00, $03                               ; |..|
  $79A3:  .text "Kildenstroy airbase, coordinates ONC XX6"
  $79CB:  .byte $30, $00, $03                          ; |0..|
  $79CE:  .text "Monchegorsk airbase, coordinates ONC XW6"
  $79F6:  .byte $37, $00, $03                          ; |7..|
  $79F9:  .text "Kem airbase, coordinates ONC XW71"
  $7A1A:  .byte $00, $03                               ; |..|
  $7A1C:  .text "the Soviet Carrier Kiev steaming north a"
  $7A44:  .text "t ONC XX56"
  $7A4E:  .byte $00, $03                               ; |..|
  $7A50:  .text "a Soviet Destroyer on patrol at ONC XX63"
  $7A78:  .byte $00, $03                               ; |..|
  $7A7A:  .text "Northern Fleet Headquarters bunker at ON"
  $7AA2:  .text "C XX71"
  $7AA8:  .byte $00, $03                               ; |..|
  $7AAA:  .text "SAM battery covering Kandalaksha at ONC "
  $7AD2:  .text "XW56 must be destroyed. You are to rende"
  $7AFA:  .text "r it non-functional by destroying the ra"
  $7B22:  .text "dar control bunker"
  $7B34:  .byte $00, $03                               ; |..|
  $7B36:  .text "SAM battery covering western approaches "
  $7B5E:  .text "to Murmansk at ONC XX41 must be taken ou"
  $7B86:  .text "t. You are ordered to destroy its radar "
  $7BAE:  .text "control bunker"
  $7BBC:  .byte $00, $03                               ; |..|
  $7BBE:  .text "SAM battery covering Eastern Murmansk at"
  $7BE6:  .text " ONC XX70 must be disabled. You will des"
  $7C0E:  .text "troy its radar control bunker"
  $7C2B:  .byte $00, $03                               ; |..|
  $7C2D:  .text "at Murmansk, coordinates ONC XX61"
  $7C4E:  .byte $00, $03                               ; |..|
  $7C50:  .text "at Kandalaksha, coordinates ONC XW56"
  $7C74:  .byte $00, $03                               ; |..|
  $7C76:  .text "at Kilpyaur, coordinates ONC XX51"
  $7C97:  .byte $00, $03                               ; |..|
  $7C99:  .text "at Kildenstroy, coordinates ONC XX60"
  $7CBD:  .byte $00, $03                               ; |..|
  $7CBF:  .text "at Monchengorsk, coordinates ONC XW67"
  $7CE4:  .byte $00, $03                               ; |..|
  $7CE6:  .text "at Kem, coordinates ONC XW71"
  $7D02:  .byte $00, $03                               ; |..|
  $7D04:  .text " Soviet Kiev class Carrier at ONC XX56"
  $7D2A:  .byte $00, $03                               ; |..|
  $7D2C:  .text " Soviet Destroyer on patrol at ONC XX63"
  $7D53:  .byte $00, $03                               ; |..|
  $7D55:  .text "LPAR station at coordinates ONC XW89"
  $7D79:  .byte $00, $03                               ; |..|
  $7D7B:  .text "LPAR station at coordinates ONC XW89"
  $7D9F:  .byte $00, $03                               ; |..|
  $7DA1:  .text "at ONC XX81"
  $7DAC:  .byte $00, $03                               ; |..|
  $7DAE:  .text "at ONC XX81"
  $7DB9:  .byte $00, $03                               ; |..|
  $7DBB:  .text "ONC DA24"
  $7DC3:  .byte $00, $03                               ; |..|
  $7DC5:  .text "Tu+95H cruise missile carrier, headed fr"
  $7DED:  .text "om ONC DA93 toward DA13, is a serious th"
  $7E15:  .text "reat to NATO rear areas. You must interc"
  $7E3D:  .text "ept and destroy it"
  $7E4F:  .byte $00, $03                               ; |..|
  $7E51:  .text "Soviet airborne pathfinders heading for "
  $7E79:  .text "Copenhagen, ONC CB81, from the airbase a"
  $7EA1:  .text "t ONC DB92. Locate and destroy their An+"
  $7EC9:  .byte $37, $32, $20, $00, $03                ; |72 ..|
  $7ECE:  .text "Gdansk, ONC DA59, to Budapest, ONC DV86."
  $7EF6:  .text " Intercept his "
  $7F05:  .byte $00, $03                               ; |..|
  $7F07:  .text "Soviet fighters patrolling at ONC DA19 "
  $7F2E:  .byte $F4, $EF, $A0, $E3, $EF, $F6, $E5, $F2 ; |........|
  $7F36:  .byte $A0, $E1, $EE, $EF, $F4, $E8, $E5, $F2 ; |........|
  $7F3E:  .byte $A0, $C6, $AB, $B1, $B9, $A7, $F3, $A0 ; |........|
  $7F46:  .byte $E4, $E5, $E5, $F0, $A0, $F0, $E5, $EE ; |........|
  $7F4E:  .byte $E5, $F4, $F2, $E1, $F4, $E9, $EF, $EE ; |........|
  $7F56:  .byte $A0, $ED, $E9, $F3, $F3, $E9, $EF, $EE ; |........|
  $7F5E:  .byte $00, $03                               ; |..|
  $7F60:  .text "Soviet fighters patrolling at ONC DV67 t"
  $7F88:  .text "o protect a separate deep strike mission"
  $7FB0:  .byte $00, $03                               ; |..|
  $7FB2:  .text "Western TVD headquarters at ONC EA13"
  $7FD6:  .byte $00, $03                               ; |..|
  $7FD8:  .text "the SAM battery at ONC DA65"
  $7FF3:  .byte $00, $03                               ; |..|
  $7FF5:  .text "the SAM battery outside Ostrava, ONC DA7"
  $801D:  .byte $31, $00, $03                          ; |1..|
  $8020:  .text "the SAM battery at ONC CA93"
  $803B:  .byte $00, $03                               ; |..|
  $803D:  .text "near Gdansk, at ONC DA68"
  $8055:  .byte $00, $03                               ; |..|
  $8057:  .text "near Poznan, at ONC DA45"
  $806F:  .byte $00, $03                               ; |..|
  $8071:  .text "near Krakow, at ONC DA90"
  $8089:  .byte $00, $03                               ; |..|
  $808B:  .text "the airbase north of Berlin, ONC DA06"
  $80B0:  .byte $00, $03                               ; |..|
  $80B2:  .text "the airbase south of Berlin, at ONC DA04"
  $80DA:  .byte $00, $03                               ; |..|
  $80DC:  .text "the airbase northeast of Szczecin, ONC D"
  $8104:  .byte $41, $33, $37, $00, $03                ; |A37..|
  $8109:  .text "Western TVD headquarters bunker at ONC E"
  $8131:  .byte $41, $31, $33, $00, $03                ; |A13..|
  $8136:  .byte $53                                    ; |S|
  $8137:  .byte $41                                    ; |A|
  $8138:  .byte $4D                                    ; |M|
  $8139:  .byte $20                                    ; | |
D_813A:
  $813A:  .byte $62                                    ; |b|
  $813B:  .byte $61                                    ; |a|
  $813C:  .byte $74                                    ; |t|
  $813D:  .byte $74                                    ; |t|
D_813E:
  $813E:  .text "ery at ONC DA65 is o"
D_8152:
  $8152:  .byte $6E                                    ; |n|
  $8153:  .byte $63                                    ; |c|
  $8154:  .byte $65                                    ; |e|
  $8155:  .byte $20                                    ; | |
D_8156:
  $8156:  .text "again operational. You are ordered to di"
  $817E:  .byte $73                                    ; |s|
  $817F:  .byte $61                                    ; |a|
  $8180:  .byte $62                                    ; |b|
  $8181:  .byte $6C                                    ; |l|
D_8182:
  $8182:  .text "e it by destroying its radar control bun"
  $81AA:  .byte $6B, $65, $72, $00                     ; |ker.|
D_81AE:
  $81AE:  .byte $03                                    ; |.|
  $81AF:  .text "SAM battery at ONC DA71 is fully operati"
  $81D7:  .byte $6F                                    ; |o|
  $81D8:  .byte $6E                                    ; |n|
  $81D9:  .byte $61                                    ; |a|
D_81DA:
  $81DA:  .text "l. You are ordered to disable it by dest"
  $8202:  .text "roying its radar control bunker"
  $8221:  .byte $00, $03                               ; |..|
  $8223:  .text "SAM battery at ONC DV19 is fully operati"
  $824B:  .text "onal. You are ordered to disable it"
D_826E:
  $826E:  .text " by destroying its radar control bunker"
  $8295:  .byte $00, $03                               ; |..|
  $8297:  .byte $6E                                    ; |n|
  $8298:  .byte $65                                    ; |e|
  $8299:  .byte $61                                    ; |a|
D_829A:
  $829A:  .byte $72                                    ; |r|
  $829B:  .byte $20                                    ; | |
  $829C:  .byte $47                                    ; |G|
  $829D:  .byte $64                                    ; |d|
D_829E:
  $829E:  .byte $61                                    ; |a|
  $829F:  .byte $6E                                    ; |n|
  $82A0:  .byte $73                                    ; |s|
D_82A1:
  $82A1:  .byte $6B                                    ; |k|
  $82A2:  .byte $2C                                    ; |,|
  $82A3:  .byte $20                                    ; | |
D_82A4:
  $82A4:  .byte $61                                    ; |a|
  $82A5:  .byte $74                                    ; |t|
  $82A6:  .byte $20                                    ; | |
D_82A7:
  $82A7:  .byte $4F                                    ; |O|
  $82A8:  .byte $4E                                    ; |N|
  $82A9:  .byte $43                                    ; |C|
D_82AA:
  $82AA:  .byte $20, $44, $41                          ; | DA|
D_82AD:
  $82AD:  .byte $36, $38, $00, $03                     ; |68..|
  $82B1:  .text "near Poznan, at ONC DA45"
  $82C9:  .byte $00, $03                               ; |..|
  $82CB:  .text "near Krakow, at ONC DA90"
  $82E3:  .byte $00, $03                               ; |..|
  $82E5:  .byte $6E                                    ; |n|
  $82E6:  .byte $6F                                    ; |o|
  $82E7:  .byte $72                                    ; |r|
D_82E8:
  $82E8:  .text "th of Berlin, coordinates ONC DA06"
  $830A:  .byte $00, $03                               ; |..|
  $830C:  .text "south of Berlin, coordinates ONC DA04"
  $8331:  .byte $00, $03                               ; |..|
  $8333:  .text "north of Budapest, coordinates ONC DV86"
  $835A:  .byte $00, $03                               ; |..|
  $835C:  .text "OTH Radar station at ONC EB10"
  $8379:  .byte $00, $03                               ; |..|
  $837B:  .text "OTH Radar station at ONC EB10"
  $8398:  .byte $00, $08, $00, $00, $00, $00, $00, $00 ; |........|
  $83A0:  .byte $00, $00, $6A, $84, $10, $88, $46, $A0 ; |..j...F.|
  $83A8:  .byte $00, $00, $7C, $84, $F0, $57, $C0, $C7 ; |..|..W..|
  $83B0:  .byte $80, $01, $91, $84, $F0, $39, $C0, $90 ; |.....9..|
  $83B8:  .byte $80, $01, $A6, $84, $F0, $41, $C0, $78 ; |.....A.x|
  $83C0:  .byte $80, $01, $B9, $84, $F0, $2F, $40, $38 ; |...../@8|
  $83C8:  .byte $00, $01, $CD, $84, $10, $50, $C0, $4E ; |.....P.N|
  $83D0:  .byte $00, $01, $DD, $84, $F0, $60, $C0, $5A ; |.....`.Z|
  $83D8:  .byte $80, $01, $F1, $84, $70, $78, $C0, $36 ; |....px.6|
  $83E0:  .byte $00, $01, $06, $85, $F0, $87, $40, $38 ; |......@8|
  $83E8:  .byte $00, $01, $1B, $85, $70, $A8, $C0, $4E ; |....p..N|
  $83F0:  .byte $00, $01, $2B, $85, $F0, $C7, $40, $30 ; |..+...@0|
  $83F8:  .byte $00, $01, $3F, $85, $F0, $3F, $40, $86 ; |..?..?@.|
  $8400:  .byte $00, $01, $4C, $85, $F0, $5F, $C0, $87 ; |..L.._..|
  $8408:  .byte $80, $01, $5E, $85, $F0, $4F, $E0, $A0 ; |..^..O..|
  $8410:  .byte $80, $01, $6B, $85, $F0, $77, $40, $9E ; |..k..w@.|
  $8418:  .byte $00, $01, $7A, $85, $F0, $47, $C0, $47 ; |..z..G.G|
  $8420:  .byte $80, $01, $87, $85, $F0, $41, $40, $BA ; |.....A@.|
  $8428:  .byte $00, $01, $95, $85, $F0, $41, $C0, $A3 ; |.....A..|
  $8430:  .byte $80, $01, $A1, $85, $F0, $37, $40, $87 ; |.....7@.|
  $8438:  .byte $00, $01, $B2, $85, $F0, $37, $C0, $6F ; |.....7.o|
  $8440:  .byte $80, $01, $C3, $85, $F0, $2F, $40, $56 ; |...../@V|
  $8448:  .byte $00, $01, $D5, $85, $F0, $2F, $C0, $4F ; |...../.O|
  $8450:  .byte $80, $01, $E5, $85, $F0, $2F, $40, $36 ; |...../@6|
  $8458:  .byte $00, $01, $F1, $85, $F0, $47, $40, $2E ; |.....G@.|
  $8460:  .byte $00, $01, $02, $86, $F0, $4F, $40, $3E ; |.....O@>|
  $8468:  .byte $00, $01, $03                          ; |...|
  $846B:  .text "CV America, UD70"
  $847B:  .byte $00, $03                               ; |..|
  $847D:  .text "Ragusa Airbase UD15"
  $8490:  .byte $00, $03                               ; |..|
  $8492:  .text "Kuwait Airbase JZ12"
  $84A5:  .byte $00, $03                               ; |..|
  $84A7:  .text "Ras as Saffaniyah"
  $84B8:  .byte $00, $03                               ; |..|
  $84BA:  .text "As Salamiyah, JY01"
  $84CC:  .byte $00, $03                               ; |..|
  $84CE:  .text "Al Hufuf, JY44"
  $84DC:  .byte $00, $03                               ; |..|
  $84DE:  .text "Bahrain base, JY65"
  $84F0:  .byte $00, $03                               ; |..|
  $84F2:  .text "Ruweiss field, JY91"
  $8505:  .byte $00, $03                               ; |..|
  $8507:  .text "Tarif airbase, KY11"
  $851A:  .byte $00, $03                               ; |..|
  $851C:  .text "Al Khafi, KY54"
  $852A:  .byte $00, $03                               ; |..|
  $852C:  .text "Muscat field, KY90"
  $853E:  .byte $00, $03                               ; |..|
  $8540:  .text "Bardu, WX21"
  $854B:  .byte $00, $03                               ; |..|
  $854D:  .text "Kautokeino, WX61"
  $855D:  .byte $00, $03                               ; |..|
  $855F:  .text "Banak, WX44"
  $856A:  .byte $00, $03                               ; |..|
  $856C:  .text "Lakselv, WX94"
  $8579:  .byte $00, $03                               ; |..|
  $857B:  .text "Lulea, WW33"
  $8586:  .byte $00, $03                               ; |..|
  $8588:  .text "Vandel, CB52"
  $8594:  .byte $00, $03                               ; |..|
  $8596:  .text "Leck, CA59"
  $85A0:  .byte $00, $03                               ; |..|
  $85A2:  .text "Oldenburg, CA46"
  $85B1:  .byte $00, $03                               ; |..|
  $85B3:  .text "Gutersloh, CA43"
  $85C2:  .byte $00, $03                               ; |..|
  $85C4:  .text "Rhein-Main, CA30"
  $85D4:  .byte $00, $03                               ; |..|
  $85D6:  .text "Ramstein, CV39"
  $85E4:  .byte $00, $03                               ; |..|
  $85E6:  .text "Lahr, CV36"
  $85F0:  .byte $00, $03                               ; |..|
  $85F2:  .text "Memmingen, CV65"
  $8601:  .byte $00, $03                               ; |..|
  $8603:  .text "Neuberg, CV77"
  $8610:  .byte $00, $04, $00, $00, $00, $00, $3D, $43 ; |......=C|
  $8618:  .byte $87, $8D, $42, $48, $84, $8A, $92, $98 ; |..BH....|
  $8620:  .byte $5C, $62, $A5, $AB, $79, $7F, $3D, $43 ; |\b..y.=C|
  $8628:  .byte $84, $8A, $9D, $A3, $5D, $63, $A7, $AD ; |....]c..|
  $8630:  .text "x~MS,2u{u{"
  $863A:  .byte $85, $8B, $75, $7B, $8B, $91, $60, $66 ; |..u{..`f|
  $8642:  .byte $9D, $AB, $60, $66, $42, $48, $88, $8E ; |..`fBH..|
  $864A:  .byte $95, $9B, $4D, $53, $A5, $AB, $3D, $43 ; |..MS..=C|
  $8652:  .byte $AD, $B3, $4D, $93, $B5, $BB, $4D, $53 ; |..M...MS|
  $865A:  .byte $B5, $BB, $45, $4B, $4D, $53, $B6, $BC ; |..EKMS..|
  $8662:  .byte $6D, $73, $C5, $CB, $65, $6B, $85, $8B ; |ms..ek..|
  $866A:  .byte $65, $6B, $85, $8B, $75, $7B, $95, $9B ; |ek..u{..|
  $8672:  .byte $75, $7B, $95, $9B, $75, $7B, $96, $9C ; |u{..u{..|
  $867A:  .byte $5B, $61, $87, $8D, $5B, $61, $83, $89 ; |[a..[a..|
  $8682:  .byte $65, $6B, $8D, $93, $9D, $A3, $65, $6B ; |ek....ek|
  $868A:  .byte $AD, $B3, $6D, $73, $AD, $B3, $6D, $73 ; |..ms..ms|
  $8692:  .byte $B5, $BB, $9D, $A3, $95, $9B, $B5, $BB ; |........|
  $869A:  .byte $45, $4B, $B5, $BB, $5D, $63, $75, $7B ; |EK..]cu{|
  $86A2:  .byte $A5, $AB, $5D, $63, $B3, $B9, $88, $8E ; |..]c....|
  $86AA:  .byte $A5, $AB, $5D, $63, $9D, $A3, $85, $8B ; |..]c....|
  $86B2:  .byte $B5, $BB, $7D, $83, $AB, $B3, $83, $89 ; |..}.....|
  $86BA:  .byte $A5, $AB, $5D, $63, $A5, $AB, $AD, $B3 ; |..]c....|
  $86C2:  .byte $BD, $C3, $75, $7B, $BD, $C3, $85, $8B ; |..u{....|
  $86CA:  .byte $B7, $BD, $38, $3B, $AD, $B3, $64, $6A ; |..8;..dj|
  $86D2:  .byte $AD, $B3, $7C, $82, $A5, $AB, $84, $8A ; |..|.....|
  $86DA:  .byte $AD, $B3, $95, $9B, $BD, $C3, $6D, $73 ; |......ms|
  $86E2:  .byte $95, $9B, $7D, $83, $9D, $A3           ; |..}...|
  $86E8:  .text "]c]cmsmsMS"
  $86F2:  .byte $97, $9D, $95, $9B, $87, $8D, $7D, $83 ; |......}.|
  $86FA:  .byte $AF, $B5, $55, $5B, $65, $6B, $85, $8B ; |..U[ek..|
  $8702:  .text "eku{ekek}"
  $870B:  .byte $83, $8D, $93, $AD, $B3, $6D, $73, $AF ; |.....ms.|
  $8713:  .byte $B5, $B7, $BD, $A5, $AB, $35, $3B, $BD ; |.....5;.|
  $871B:  .byte $C3, $A5, $AB                          ; |...|
L_871E:
  $871E: A9 B6     LDA #$B6              
  $8720: 85 F0     STA $F0               
  $8722: A9 5F     LDA #$5F               ; '_'
  $8724: 85 F1     STA $F1               
  $8726: A9 02     LDA #$02              
  $8728: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_872B:
  $872B: A9 9D     LDA #$9D              
  $872D: 85 F0     STA $F0               
  $872F: A9 60     LDA #$60               ; '`'
  $8731: 85 F1     STA $F1               
  $8733: A9 07     LDA #$07              
  $8735: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_8738:
  $8738: A9 11     LDA #$11              
  $873A: 85 F0     STA $F0               
  $873C: A9 86     LDA #$86              
  $873E: 85 F1     STA $F1               
  $8740: A9 04     LDA #$04              
  $8742: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_8745:
  $8745: A9 99     LDA #$99              
  $8747: 85 F0     STA $F0               
  $8749: A9 83     LDA #$83              
  $874B: 85 F1     STA $F1               
  $874D: A9 08     LDA #$08              
  $874F: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $8752:  .byte $04, $03, $01, $04, $04, $03, $01, $04 ; |........|
  $875A:  .byte $04, $03, $05, $06, $06, $03, $01, $04 ; |........|
  $8762:  .byte $04, $03, $02, $04, $04, $36, $01, $07 ; |.....6..|
  $876A:  .byte $01, $00, $01, $05, $01, $07, $01, $00 ; |........|
  $8772:  .byte $01, $05, $00, $08, $01, $00, $01, $05 ; |........|
  $877A:  .byte $01, $07, $01, $00, $01, $05, $01, $07 ; |........|
  $8782:  .byte $01, $00, $02, $05, $00, $08, $01, $00 ; |........|
  $878A:  .byte $02, $05, $01, $07, $01, $00, $01, $05 ; |........|
  $8792:  .byte $01, $08, $01, $00, $02, $05, $00, $09 ; |........|
  $879A:  .byte $01, $00, $02, $07, $01, $07, $01, $00 ; |........|
  $87A2:  .byte $01, $05, $01, $07, $01, $00, $01, $05 ; |........|
  $87AA:  .byte $00, $08, $01, $00, $01, $05, $01, $07 ; |........|
  $87B2:  .byte $01, $00, $01, $05, $01, $07, $01, $00 ; |........|
  $87BA:  .byte $02, $05, $00, $08, $01, $00, $02, $05 ; |........|
  $87C2:  .byte $01, $07, $01, $00, $01, $05, $01, $08 ; |........|
  $87CA:  .byte $01, $00, $02, $05, $00, $09, $01, $00 ; |........|
  $87D2:  .byte $02, $07, $01, $0E, $01, $00, $03, $00 ; |........|
  $87DA:  .byte $01, $0E, $01, $00, $03, $00, $01, $0D ; |........|
  $87E2:  .byte $01, $00, $03, $08, $01, $0E, $01, $00 ; |........|
  $87EA:  .byte $03, $00, $01, $0D, $01, $00, $03, $00 ; |........|
  $87F2:  .byte $01, $0D, $01, $00, $03, $08, $01, $0E ; |........|
  $87FA:  .byte $01, $00, $03, $00, $00, $0D, $01, $00 ; |........|
  $8802:  .byte $03, $08, $00, $0D, $01, $00, $03, $08 ; |........|
  $880A:  .byte $00, $0C, $01, $03, $02, $00, $00, $08 ; |........|
  $8812:  .byte $01, $03, $02, $04, $00, $0B, $01, $03 ; |........|
  $881A:  .byte $02, $07, $00, $0C, $01, $03, $02, $00 ; |........|
  $8822:  .byte $00, $09, $01, $03, $02, $07, $00, $0B ; |........|
  $882A:  .byte $01, $03, $02, $07, $00, $0C, $01, $03 ; |........|
  $8832:  .byte $02, $00, $00, $0B, $01, $03, $02, $07 ; |........|
  $883A:  .byte $00, $0A, $01, $03, $02, $06, $01, $07 ; |........|
  $8842:  .byte $01, $03, $02, $05, $00, $08, $01, $03 ; |........|
  $884A:  .byte $02, $04, $00, $0A, $01, $03, $02, $06 ; |........|
  $8852:  .byte $00, $07, $01, $03, $02, $05, $00, $09 ; |........|
  $885A:  .byte $01, $03, $02, $07, $00, $0A, $01, $03 ; |........|
  $8862:  .byte $02, $06, $00, $07, $01, $03, $02, $05 ; |........|
  $886A:  .byte $00, $09, $01, $03, $02, $07, $00, $0B ; |........|
  $8872:  .byte $01, $03, $02, $07, $00, $00, $00, $00 ; |........|
  $887A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $8882:  .byte $00, $00, $00, $95, $88, $A5, $88, $B4 ; |........|
  $888A:  .byte $88, $C4, $88, $D5, $88, $E4, $88, $F3 ; |........|
  $8892:  .byte $88, $01, $89, $03                     ; |....|
  $8896:  .text "MiG+23 Flogger"
  $88A4:  .byte $00, $03                               ; |..|
  $88A6:  .text "MiG+25 Foxbat"
  $88B3:  .byte $00, $03                               ; |..|
  $88B5:  .text "MiG+29 Fulcrum"
  $88C3:  .byte $00, $03                               ; |..|
  $88C5:  .text "MiG+31 Foxhound"
  $88D4:  .byte $00, $03                               ; |..|
  $88D6:  .text "Su+27 Flanker"
  $88E3:  .byte $00, $03                               ; |..|
  $88E5:  .text "Yak+38 Forger"
  $88F2:  .byte $00, $03                               ; |..|
  $88F4:  .text "F+4E Phantom"
  $8900:  .byte $00, $03                               ; |..|
  $8902:  .text "F+5E Tiger II"
  $890F:  .byte $00, $00, $2F, $89, $35, $89, $3B, $89 ; |../.5.;.|
  $8917:  .byte $41, $89, $47, $89, $4D, $89, $53, $89 ; |A.G.M.S.|
  $891F:  .byte $59, $89, $5F, $89, $65, $89, $6B, $89 ; |Y._.e.k.|
  $8927:  .byte $71, $89, $77, $89, $7D, $89, $83, $89 ; |q.w.}...|
  $892F:  .text "DCC-1 "
BR_AIRCRAFT_NAME_TABLE:
  $8935:  .text "TU-95DTU-95HIL-76 AN-72  P-3  C-130 MIG-"
  $895D:  .text "23MIG-25MIG-29MIG-31SU-27 YAK-38 F-4E  F"
  $8985:  .byte $2D, $35, $45, $20, $03                ; |-5E .|
  $898A:  .text "doppler"
  $8991:  .byte $00, $03, $70, $75, $6C, $73, $65, $00 ; |..pulse.|
L_8999:
  $8999: A9 52     LDA #$52               ; 'R'
  $899B: 85 F0     STA $F0               
  $899D: A9 87     LDA #$87              
  $899F: 85 F1     STA $F1               
  $89A1: A9 01     LDA #$01              
  $89A3: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_89A6:
  $89A6: A9 67     LDA #$67               ; 'g'
  $89A8: 85 F0     STA $F0               
  $89AA: A9 87     LDA #$87              
  $89AC: 85 F1     STA $F1               
  $89AE: A9 06     LDA #$06              
  $89B0: 20 F2 95  JSR BR_DRAW_WEAPON_ICON
  $89B3: E0 00     CPX #$00              
  $89B5: F0 07     BEQ L_89BE            
  $89B7: A2 92     LDX #$92              
  $89B9: A9 89     LDA #$89              
  $89BB: A0 01     LDY #$01              
  $89BD: 60        RTS                   
L_89BE:
  $89BE: A2 89     LDX #$89              
  $89C0: A9 89     LDA #$89              
  $89C2: A0 01     LDY #$01              
  $89C4: 60        RTS                   
L_89C5:
  $89C5: A9 76     LDA #$76               ; 'v'
  $89C7: 85 F0     STA $F0               
  $89C9: A9 88     LDA #$88              
  $89CB: 85 F1     STA $F1               
  $89CD: A9 02     LDA #$02              
  $89CF: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_89D2:
  $89D2: A9 10     LDA #$10              
  $89D4: 85 F0     STA $F0               
  $89D6: A9 89     LDA #$89              
  $89D8: 85 F1     STA $F1               
  $89DA: A9 02     LDA #$02              
  $89DC: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $89DF:  .byte $24, $02, $01, $01, $10, $02, $01, $01 ; |$.......|
  $89E7:  .byte $0F, $02, $02, $01, $0F, $02, $01, $01 ; |........|
  $89EF:  .byte $10, $02, $01, $01, $0F, $04, $03, $01 ; |........|
  $89F7:  .byte $0F, $02, $01, $01, $10, $02, $03, $01 ; |........|
  $89FF:  .byte $0F, $04, $03, $01, $0F, $02, $01, $01 ; |........|
  $8A07:  .byte $10, $02, $01, $01, $0F, $02, $02, $01 ; |........|
  $8A0F:  .byte $0F, $02, $01, $01, $10, $02, $01, $01 ; |........|
  $8A17:  .byte $0F, $04, $03, $01, $0F, $02, $01, $01 ; |........|
  $8A1F:  .byte $10, $02, $03, $01, $0F, $04, $03, $01 ; |........|
  $8A27:  .byte $0F, $0B, $0B, $09, $0C, $0B, $0A, $09 ; |........|
  $8A2F:  .byte $0C, $0B, $0A, $09, $0C, $0B, $0A, $09 ; |........|
  $8A37:  .byte $0C, $0B, $0A, $09, $0C, $0A, $0A, $09 ; |........|
  $8A3F:  .byte $0C, $0B, $0A, $09, $0C, $0B, $0A, $09 ; |........|
  $8A47:  .byte $0C, $0A, $09, $09, $0C, $02, $07, $0D ; |........|
  $8A4F:  .byte $0E, $03, $07, $0D, $0E, $04, $08, $0D ; |........|
  $8A57:  .byte $0E, $02, $07, $0D, $0E, $03, $07, $0D ; |........|
  $8A5F:  .byte $0E, $04, $05, $0D, $0E, $02, $07, $0D ; |........|
  $8A67:  .byte $0E, $03, $08, $0D, $0E, $04, $08, $0D ; |........|
  $8A6F:  .byte $0E, $02, $02, $05, $07, $02, $03, $05 ; |........|
  $8A77:  .byte $07, $04, $03, $05, $08, $02, $03, $05 ; |........|
  $8A7F:  .byte $07, $04, $03, $05, $07, $04, $03, $06 ; |........|
  $8A87:  .byte $07, $02, $03, $05, $08, $04, $03, $05 ; |........|
  $8A8F:  .byte $08, $04, $03, $06, $08, $00, $00, $00 ; |........|
  $8A97:  .byte $B7, $8A, $BD, $8A, $C3, $8A, $CA, $8A ; |........|
  $8A9F:  .byte $D1, $8A, $D7, $8A, $DE, $8A, $E4, $8A ; |........|
  $8AA7:  .byte $EB, $8A, $F1, $8A, $F9, $8A, $03, $8B ; |........|
  $8AAF:  .byte $0B, $8B, $13, $8B, $1B, $8B, $23, $8B ; |......#.|
  $8AB7:  .byte $03, $53, $41, $2B, $32, $00, $03, $53 ; |.SA+2..S|
  $8ABF:  .byte $41, $2B, $35, $00, $03, $53, $41, $2B ; |A+5..SA+|
  $8AC7:  .byte $31, $30, $00, $03, $53, $41, $2B, $31 ; |10..SA+1|
  $8ACF:  .byte $32, $00, $03, $53, $41, $2B, $38, $00 ; |2..SA+8.|
  $8AD7:  .byte $03, $53, $41, $2B, $31, $31, $00, $03 ; |.SA+11..|
  $8ADF:  .byte $53, $41, $2B, $39, $00, $03, $53, $41 ; |SA+9..SA|
  $8AE7:  .byte $2B, $31, $33, $00, $03, $48, $61, $77 ; |+13..Haw|
  $8AEF:  .byte $6B, $00, $03                          ; |k..|
  $8AF2:  .text "Rapier"
  $8AF8:  .byte $00, $03                               ; |..|
  $8AFA:  .text "Tigercat"
  $8B02:  .byte $00, $03                               ; |..|
  $8B04:  .text "Seacat"
  $8B0A:  .byte $00, $03                               ; |..|
  $8B0C:  .text "SA+N+6"
  $8B12:  .byte $00, $03                               ; |..|
  $8B14:  .text "SA+N+7"
  $8B1A:  .byte $00, $03                               ; |..|
  $8B1C:  .text "SA+N+4"
  $8B22:  .byte $00, $03                               ; |..|
  $8B24:  .text "SA+N+5"
  $8B2A:  .byte $00                                    ; |.|
L_8B2B:
  $8B2B: A9 DF     LDA #$DF              
  $8B2D: 85 F0     STA $F0               
  $8B2F: A9 89     LDA #$89              
  $8B31: 85 F1     STA $F1               
  $8B33: A9 04     LDA #$04              
  $8B35: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_8B38:
  $8B38: A9 94     LDA #$94              
  $8B3A: 85 F0     STA $F0               
  $8B3C: A9 8A     LDA #$8A              
  $8B3E: 85 F1     STA $F1               
  $8B40: A9 02     LDA #$02              
  $8B42: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $8B45:  .byte $00, $4C, $8B, $53, $8B, $5C, $8B, $03 ; |.L.S.\..|
  $8B4D:  .byte $67, $72, $65, $65, $6E, $00, $03      ; |green..|
  $8B54:  .text "regular"
  $8B5B:  .byte $00, $03                               ; |..|
  $8B5D:  .text "veteran"
  $8B64:  .byte $00                                    ; |.|
L_8B65:
  $8B65: A9 45     LDA #$45               ; 'E'
  $8B67: 85 F0     STA $F0               
  $8B69: A9 8B     LDA #$8B              
  $8B6B: 85 F1     STA $F1               
  $8B6D: A9 02     LDA #$02              
  $8B6F: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $8B72:  .byte $5C, $00, $00, $01, $01, $00, $01, $01 ; |\.......|
  $8B7A:  .byte $02, $00, $01, $01, $02, $00, $01, $01 ; |........|
  $8B82:  .byte $02, $00, $00, $01, $01, $00, $01, $02 ; |........|
  $8B8A:  .byte $10, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8B92:  .byte $10, $00, $01, $11, $10, $00, $01, $02 ; |........|
  $8B9A:  .byte $10, $00, $01, $05, $06, $00, $05, $0A ; |........|
  $8BA2:  .byte $09, $00, $01, $06, $07, $00, $01, $05 ; |........|
  $8BAA:  .byte $08, $00, $01, $03, $04, $00, $01, $02 ; |........|
  $8BB2:  .byte $10, $00, $01, $02, $10, $00, $02, $11 ; |........|
  $8BBA:  .byte $10, $00, $01, $02, $06, $00, $01, $05 ; |........|
  $8BC2:  .byte $06, $00, $0C, $0E, $11, $00, $01, $0D ; |........|
  $8BCA:  .byte $0D, $00, $01, $0D, $0D, $00, $00, $01 ; |........|
  $8BD2:  .byte $01, $00, $01, $01, $02, $00, $01, $01 ; |........|
  $8BDA:  .byte $02, $00, $01, $01, $02, $00, $00, $01 ; |........|
  $8BE2:  .byte $01, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8BEA:  .byte $10, $00, $01, $02, $10, $00, $01, $11 ; |........|
  $8BF2:  .byte $10, $00, $01, $02, $10, $00, $01, $05 ; |........|
  $8BFA:  .byte $06, $00, $01, $02, $05, $00, $01, $06 ; |........|
  $8C02:  .byte $07, $00, $01, $05, $08, $00, $01, $03 ; |........|
  $8C0A:  .byte $04, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8C12:  .byte $10, $00, $02, $11, $10, $00, $01, $02 ; |........|
  $8C1A:  .byte $06, $00, $01, $06, $0E, $00, $0C, $0E ; |........|
  $8C22:  .byte $11, $00, $01, $0D, $0D, $00, $01, $0D ; |........|
  $8C2A:  .byte $0D, $00, $00, $01, $01, $00, $01, $01 ; |........|
  $8C32:  .byte $02, $00, $01, $01, $02, $00, $01, $01 ; |........|
  $8C3A:  .byte $02, $00, $00, $01, $01, $00, $02, $11 ; |........|
  $8C42:  .byte $10, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8C4A:  .byte $10, $00, $01, $11, $10, $00, $01, $02 ; |........|
  $8C52:  .byte $10, $00, $01, $06, $09, $00, $01, $0B ; |........|
  $8C5A:  .byte $0E, $00, $01, $06, $07, $00, $01, $02 ; |........|
  $8C62:  .byte $08, $00, $01, $03, $04, $00, $01, $02 ; |........|
  $8C6A:  .byte $10, $00, $01, $02, $10, $00, $02, $11 ; |........|
  $8C72:  .byte $10, $00, $01, $02, $06, $00, $01, $06 ; |........|
  $8C7A:  .byte $0C, $00, $01, $06, $0C, $00, $01, $0D ; |........|
  $8C82:  .byte $0D, $00, $01, $0D, $0D, $00, $01, $11 ; |........|
  $8C8A:  .byte $11, $00, $01, $11, $11, $00, $00, $01 ; |........|
  $8C92:  .byte $02, $00, $01, $11, $11, $00, $00, $01 ; |........|
  $8C9A:  .byte $01, $00, $01, $10, $11, $00, $01, $02 ; |........|
  $8CA2:  .byte $10, $00, $01, $10, $11, $00, $01, $10 ; |........|
  $8CAA:  .byte $11, $00, $01, $02, $10, $00, $01, $05 ; |........|
  $8CB2:  .byte $06, $00, $01, $02, $05, $00, $01, $06 ; |........|
  $8CBA:  .byte $07, $00, $01, $08, $11, $00, $01, $03 ; |........|
  $8CC2:  .byte $04, $00, $10, $11, $11, $00, $00, $01 ; |........|
  $8CCA:  .byte $01, $00, $00, $01, $01, $00, $01, $05 ; |........|
  $8CD2:  .byte $11, $00, $00, $01, $01, $00, $00, $01 ; |........|
  $8CDA:  .byte $01, $00, $01, $10, $11, $00, $01, $0D ; |........|
  $8CE2:  .byte $0D, $00, $00, $01, $11, $00, $01, $01 ; |........|
  $8CEA:  .byte $02, $00, $01, $01, $02, $00, $01, $02 ; |........|
  $8CF2:  .byte $11, $00, $00, $01, $01, $00, $10, $11 ; |........|
  $8CFA:  .byte $11, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8D02:  .byte $10, $00, $01, $02, $10, $00, $01, $02 ; |........|
  $8D0A:  .byte $10, $00, $05, $11, $11, $00, $01, $02 ; |........|
  $8D12:  .byte $05, $00, $01, $06, $07, $00, $01, $08 ; |........|
  $8D1A:  .byte $05, $00, $01, $03, $04, $00, $10, $11 ; |........|
  $8D22:  .byte $11, $00, $01, $02, $10, $00, $02, $11 ; |........|
  $8D2A:  .byte $10, $00, $02, $11, $11, $00, $01, $06 ; |........|
  $8D32:  .byte $0E, $00, $0C, $0E, $11, $00, $01, $0D ; |........|
  $8D3A:  .byte $0D, $00, $01, $0D, $0D                ; |.....|
L_8D3F:
  $8D3F: A9 72     LDA #$72               ; 'r'
  $8D41: 85 F0     STA $F0               
  $8D43: A9 8B     LDA #$8B              
  $8D45: 85 F1     STA $F1               
  $8D47: A9 04     LDA #$04              
  $8D49: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_8D4C:
  $8D4C: 20 E8 8D  JSR L_8DE8            
  $8D4F: A9 30     LDA #$30               ; '0'
  $8D51: 8D FC 8D  STA D_8DFC            
  $8D54: 8D FB 8D  STA D_8DFB            
  $8D57: 4C 78 8D  JMP L_8D78            
L_8D5A:
  $8D5A: 20 E8 8D  JSR L_8DE8            
  $8D5D: A9 30     LDA #$30               ; '0'
  $8D5F: 8D FC 8D  STA D_8DFC            
  $8D62: 4C 70 8D  JMP L_8D70            
L_8D65:
  $8D65: 20 E8 8D  JSR L_8DE8            
  $8D68: 20 FE 8D  JSR L_8DFE            
  $8D6B: 09 30     ORA #$30               ; '0'
  $8D6D: 8D FC 8D  STA D_8DFC            
L_8D70:
  $8D70: 20 FE 8D  JSR L_8DFE            
  $8D73: 09 30     ORA #$30               ; '0'
  $8D75: 8D FB 8D  STA D_8DFB            
L_8D78:
  $8D78: 20 FE 8D  JSR L_8DFE            
  $8D7B: 09 30     ORA #$30               ; '0'
  $8D7D: 8D FA 8D  STA D_8DFA            
  $8D80: 20 FE 8D  JSR L_8DFE            
  $8D83: 09 30     ORA #$30               ; '0'
  $8D85: 8D F8 8D  STA D_8DF8            
  $8D88: 20 FE 8D  JSR L_8DFE            
  $8D8B: 09 30     ORA #$30               ; '0'
  $8D8D: 8D F7 8D  STA D_8DF7            
  $8D90: 20 FE 8D  JSR L_8DFE            
  $8D93: 09 30     ORA #$30               ; '0'
  $8D95: 8D F6 8D  STA D_8DF6            
  $8D98: AC F5 8D  LDY D_8DF5            
  $8D9B: C9 30     CMP #$30               ; '0'
  $8D9D: F0 05     BEQ L_8DA4            
  $8D9F: A2 F5     LDX #$F5              
  $8DA1: A9 8D     LDA #$8D              
  $8DA3: 60        RTS                   
L_8DA4:
  $8DA4: AD F7 8D  LDA D_8DF7            
  $8DA7: C9 30     CMP #$30               ; '0'
  $8DA9: F0 08     BEQ L_8DB3            
  $8DAB: 8C F6 8D  STY D_8DF6            
  $8DAE: A2 F6     LDX #$F6              
  $8DB0: A9 8D     LDA #$8D              
  $8DB2: 60        RTS                   
L_8DB3:
  $8DB3: AD F8 8D  LDA D_8DF8            
  $8DB6: C9 30     CMP #$30               ; '0'
  $8DB8: F0 08     BEQ L_8DC2            
  $8DBA: 8C F7 8D  STY D_8DF7            
  $8DBD: A2 F7     LDX #$F7              
  $8DBF: A9 8D     LDA #$8D              
  $8DC1: 60        RTS                   
L_8DC2:
  $8DC2: AD FA 8D  LDA D_8DFA            
  $8DC5: C9 30     CMP #$30               ; '0'
  $8DC7: F0 08     BEQ L_8DD1            
  $8DC9: 8C F9 8D  STY D_8DF9            
  $8DCC: A2 F9     LDX #$F9              
  $8DCE: A9 8D     LDA #$8D              
  $8DD0: 60        RTS                   
L_8DD1:
  $8DD1: AD FB 8D  LDA D_8DFB            
  $8DD4: C9 30     CMP #$30               ; '0'
  $8DD6: F0 08     BEQ L_8DE0            
  $8DD8: 8C FA 8D  STY D_8DFA            
  $8DDB: A2 FA     LDX #$FA              
  $8DDD: A9 8D     LDA #$8D              
  $8DDF: 60        RTS                   
L_8DE0:
  $8DE0: 8C FB 8D  STY D_8DFB            
  $8DE3: A2 FB     LDX #$FB              
  $8DE5: A9 8D     LDA #$8D              
  $8DE7: 60        RTS                   
L_8DE8:
  $8DE8: 86 F8     STX $F8               
  $8DEA: 85 F9     STA $F9               
  $8DEC: 8C F5 8D  STY D_8DF5            
  $8DEF: A9 2C     LDA #$2C               ; ','
  $8DF1: 8D F9 8D  STA D_8DF9            
  $8DF4: 60        RTS                   
D_8DF5:
  $8DF5:  .byte $00                                    ; |.|
D_8DF6:
  $8DF6:  .byte $30                                    ; |0|
D_8DF7:
  $8DF7:  .byte $30                                    ; |0|
D_8DF8:
  $8DF8:  .byte $30                                    ; |0|
D_8DF9:
  $8DF9:  .byte $2C                                    ; |,|
D_8DFA:
  $8DFA:  .byte $30                                    ; |0|
D_8DFB:
  $8DFB:  .byte $30                                    ; |0|
D_8DFC:
  $8DFC:  .byte $30, $00                               ; |0.|
L_8DFE:
  $8DFE: A9 00     LDA #$00              
  $8E00: 85 FA     STA $FA               
  $8E02: 85 FE     STA $FE               
  $8E04: 85 FF     STA $FF               
  $8E06: A9 A0     LDA #$A0              
  $8E08: 85 FB     STA $FB               
  $8E0A: A0 0D     LDY #$0D              
L_8E0C:
  $8E0C: 38        SEC                   
  $8E0D: A5 F8     LDA $F8               
  $8E0F: E5 FA     SBC $FA               
  $8E11: 85 FC     STA $FC               
  $8E13: A5 F9     LDA $F9               
  $8E15: E5 FB     SBC $FB               
  $8E17: 85 FD     STA $FD               
  $8E19: 90 08     BCC L_8E23            
  $8E1B: A5 FC     LDA $FC               
  $8E1D: 85 F8     STA $F8               
  $8E1F: A5 FD     LDA $FD               
  $8E21: 85 F9     STA $F9               
L_8E23:
  $8E23: 26 FE     ROL $FE               
  $8E25: 26 FF     ROL $FF               
  $8E27: 46 FB     LSR $FB               
  $8E29: 66 FA     ROR $FA               
  $8E2B: 88        DEY                   
  $8E2C: D0 DE     BNE L_8E0C            
  $8E2E: A5 F8     LDA $F8               
  $8E30: A4 FE     LDY $FE               
  $8E32: 84 F8     STY $F8               
  $8E34: A4 FF     LDY $FF               
  $8E36: 84 F9     STY $F9               
  $8E38: 60        RTS                   
D_8E39:
  $8E39:  .byte $00                                    ; |.|
D_8E3A:
  $8E3A:  .byte $00                                    ; |.|
D_8E3B:
  $8E3B:  .byte $00                                    ; |.|
D_8E3C:
  $8E3C:  .byte $00                                    ; |.|
D_8E3D:
  $8E3D:  .byte $00                                    ; |.|
D_8E3E:
  $8E3E:  .byte $00                                    ; |.|
D_8E3F:
  $8E3F:  .byte $00                                    ; |.|
D_8E40:
  $8E40:  .byte $00                                    ; |.|
D_8E41:
  $8E41:  .byte $00                                    ; |.|
D_8E42:
  $8E42:  .byte $00                                    ; |.|
D_8E43:
  $8E43:  .byte $00                                    ; |.|
D_8E44:
  $8E44:  .byte $00                                    ; |.|
D_8E45:
  $8E45:  .byte $00                                    ; |.|
D_8E46:
  $8E46:  .byte $00                                    ; |.|
D_8E47:
  $8E47:  .byte $00                                    ; |.|
D_8E48:
  $8E48:  .byte $00                                    ; |.|
D_8E49:
  $8E49:  .byte $00                                    ; |.|
D_8E4A:
  $8E4A:  .byte $00                                    ; |.|
D_8E4B:
  $8E4B:  .byte $00                                    ; |.|
D_8E4C:
  $8E4C:  .byte $00                                    ; |.|
D_8E4D:
  $8E4D:  .byte $00                                    ; |.|
D_8E4E:
  $8E4E:  .byte $00                                    ; |.|
D_8E4F:
  $8E4F:  .byte $00, $00, $00, $00, $00, $00, $00      ; |.......|
D_8E56:
  $8E56:  .byte $00                                    ; |.|
D_8E57:
  $8E57:  .byte $00                                    ; |.|
D_8E58:
  $8E58:  .byte $00                                    ; |.|
D_8E59:
  $8E59:  .byte $00                                    ; |.|
D_8E5A:
  $8E5A:  .byte $00                                    ; |.|
D_8E5B:
  $8E5B:  .byte $00                                    ; |.|
D_8E5C:
  $8E5C:  .byte $00                                    ; |.|
D_8E5D:
  $8E5D:  .byte $00                                    ; |.|
D_8E5E:
  $8E5E:  .byte $00                                    ; |.|
D_8E5F:
  $8E5F:  .byte $00                                    ; |.|
D_8E60:
  $8E60:  .byte $00                                    ; |.|
D_8E61:
  $8E61:  .byte $00                                    ; |.|
D_8E62:
  $8E62:  .byte $00                                    ; |.|
D_8E63:
  $8E63:  .byte $00                                    ; |.|
D_8E64:
  $8E64:  .byte $00                                    ; |.|
D_8E65:
  $8E65:  .byte $00                                    ; |.|
D_8E66:
  $8E66:  .byte $00                                    ; |.|
D_8E67:
  $8E67:  .byte $00                                    ; |.|
D_8E68:
  $8E68:  .byte $00                                    ; |.|
D_8E69:
  $8E69:  .byte $00                                    ; |.|
D_8E6A:
  $8E6A:  .byte $00                                    ; |.|
D_8E6B:
  $8E6B:  .byte $00                                    ; |.|
D_8E6C:
  $8E6C:  .byte $00                                    ; |.|
D_8E6D:
  $8E6D:  .byte $00                                    ; |.|
D_8E6E:
  $8E6E:  .byte $00                                    ; |.|
L_8E6F:
  $8E6F: C9 9D     CMP #$9D              
  $8E71: D0 09     BNE L_8E7C            
  $8E73: A5 0A     LDA $0A               
  $8E75: D0 02     BNE L_8E79            
  $8E77: C6 0B     DEC $0B               
L_8E79:
  $8E79: C6 0A     DEC $0A               
  $8E7B: 60        RTS                   
L_8E7C:
  $8E7C: 29 7F     AND #$7F              
  $8E7E: AA        TAX                   
  $8E7F: BD A3 8E  LDA $8EA3,X           
  $8E82: A0 00     LDY #$00              
  $8E84: 91 0A     STA ($0A),Y           
  $8E86: E6 0A     INC $0A               
  $8E88: D0 02     BNE L_8E8C            
  $8E8A: E6 0B     INC $0B               
L_8E8C:
  $8E8C: 60        RTS                   
L_8E8D:
  $8E8D: A5 34     LDA $34               
  $8E8F: 85 0A     STA $0A               
  $8E91: A9 00     LDA #$00              
  $8E93: 85 0B     STA $0B               
  $8E95: 06 0A     ASL $0A               
  $8E97: 06 0A     ASL $0A               
  $8E99: A5 34     LDA $34               
  $8E9B: 65 0A     ADC $0A               
  $8E9D: 85 0A     STA $0A               
  $8E9F: 06 0A     ASL $0A               
  $8EA1: 06 0A     ASL $0A               
  $8EA3: 26 0B     ROL $0B               
  $8EA5: 06 0A     ASL $0A               
  $8EA7: 26 0B     ROL $0B               
  $8EA9: A5 0A     LDA $0A               
  $8EAB: 65 33     ADC $33               
  $8EAD: 85 0A     STA $0A               
  $8EAF: A5 0B     LDA $0B               
  $8EB1: 79 D5 8F  ADC D_8FD5,Y          
  $8EB4: 85 0B     STA $0B               
  $8EB6: A5 0A     LDA $0A               
  $8EB8: 85 0E     STA $0E               
  $8EBA: A5 0B     LDA $0B               
  $8EBC: 29 03     AND #$03              
  $8EBE: 09 D8     ORA #$D8              
  $8EC0: 85 0F     STA $0F               
  $8EC2: 60        RTS                   
  $8EC3:  .byte $00, $48, $29, $00, $00                ; |.H)..|
  $8EC8:  .text "IK+LMP'&'%N"
  $8ED3:  .byte $1B, $1C, $1D, $1E, $1F, $20, $21, $22 ; |..... !"|
  $8EDB:  .byte $23, $24, $2A, $46, $00, $4A, $00, $28 ; |#$*F.J.(|
  $8EE3:  .byte $47, $01, $02, $03, $04, $05, $06, $07 ; |G.......|
  $8EEB:  .byte $08, $09, $0A, $0B, $0C, $0D, $0E, $0F ; |........|
  $8EF3:  .byte $10, $11, $12, $13, $14, $15, $16, $17 ; |........|
  $8EFB:  .byte $18, $19, $1A                          ; |...|
  $8EFE:  .text "RSTUQO,-./0123456789:;<=>?@ABCDE"
BR_MEMCPY_PAGES:
  $8F1E: 85 03     STA $03               
  $8F20: 86 05     STX $05               
  $8F22: 84 07     STY $07               
  $8F24: A9 00     LDA #$00              
  $8F26: 85 02     STA $02               
  $8F28: 85 04     STA $04               
  $8F2A: 85 06     STA $06               
L_8F2C:
  $8F2C: 78        SEI                   
  $8F2D: 20 D7 8F  JSR L_8FD7            
  $8F30: 20 37 8F  JSR L_8F37            
  $8F33: 20 E1 8F  JSR L_8FE1            
  $8F36: 60        RTS                   
L_8F37:
  $8F37: A0 00     LDY #$00              
  $8F39: A6 07     LDX $07               
  $8F3B: F0 0E     BEQ L_8F4B            
L_8F3D:
  $8F3D: B1 02     LDA ($02),Y           
  $8F3F: 91 04     STA ($04),Y           
  $8F41: C8        INY                   
  $8F42: D0 F9     BNE L_8F3D            
  $8F44: E6 03     INC $03               
  $8F46: E6 05     INC $05               
  $8F48: CA        DEX                   
  $8F49: D0 F2     BNE L_8F3D            
L_8F4B:
  $8F4B: A6 06     LDX $06               
  $8F4D: F0 08     BEQ L_8F57            
L_8F4F:
  $8F4F: B1 02     LDA ($02),Y           
  $8F51: 91 04     STA ($04),Y           
  $8F53: C8        INY                   
  $8F54: CA        DEX                   
  $8F55: D0 F8     BNE L_8F4F            
L_8F57:
  $8F57: 60        RTS                   
L_8F58:
  $8F58: A4 30     LDY $30               
  $8F5A: A5 3D     LDA $3D               
  $8F5C: A2 F8     LDX #$F8              
  $8F5E: A0 08     LDY #$08              
  $8F60: 20 1E 8F  JSR BR_MEMCPY_PAGES   
  $8F63: A4 30     LDY $30               
  $8F65: A9 00     LDA #$00              
  $8F67: 85 02     STA $02               
  $8F69: 85 04     STA $04               
  $8F6B: A9 F8     LDA #$F8              
  $8F6D: 85 06     STA $06               
  $8F6F: 18        CLC                   
  $8F70: A5 3D     LDA $3D               
  $8F72: 69 08     ADC #$08              
  $8F74: 85 03     STA $03               
  $8F76: B9 D5 8F  LDA D_8FD5,Y          
  $8F79: 85 05     STA $05               
  $8F7B: A9 03     LDA #$03              
  $8F7D: 85 07     STA $07               
  $8F7F: 20 2C 8F  JSR L_8F2C            
  $8F82: 20 D7 8F  JSR L_8FD7            
  $8F85: A9 E8     LDA #$E8              
  $8F87: 85 02     STA $02               
  $8F89: 18        CLC                   
  $8F8A: A5 3D     LDA $3D               
  $8F8C: 69 0B     ADC #$0B              
  $8F8E: 85 03     STA $03               
  $8F90: A0 00     LDY #$00              
L_8F92:
  $8F92: A2 34     LDX #$34               ; '4'
  $8F94: 86 01     STX CPU_PORT          
  $8F96: B1 02     LDA ($02),Y           
  $8F98: A2 36     LDX #$36               ; '6'
  $8F9A: 86 01     STX CPU_PORT          
  $8F9C: 99 20 D0  STA VIC_BORDER,Y      
  $8F9F: C8        INY                   
  $8FA0: C0 04     CPY #$04              
  $8FA2: 90 EE     BCC L_8F92            
  $8FA4: A9 00     LDA #$00              
  $8FA6: 85 02     STA $02               
  $8FA8: 18        CLC                   
  $8FA9: A5 3D     LDA $3D               
  $8FAB: 69 0C     ADC #$0C              
  $8FAD: 85 03     STA $03               
  $8FAF: A9 D8     LDA #$D8              
  $8FB1: 8D C2 8F  STA D_8FC2            
  $8FB4: A0 00     LDY #$00              
L_8FB6:
  $8FB6: A2 34     LDX #$34               ; '4'
  $8FB8: 86 01     STX CPU_PORT          
  $8FBA: B1 02     LDA ($02),Y           
  $8FBC: A2 36     LDX #$36               ; '6'
  $8FBE: 86 01     STX CPU_PORT          
  $8FC0: 99 00 D8  STA $D800,Y           
  $8FC3: C8        INY                   
  $8FC4: D0 F0     BNE L_8FB6            
  $8FC6: E6 03     INC $03               
  $8FC8: EE C2 8F  INC D_8FC2            
  $8FCB: AD C2 8F  LDA D_8FC2            
  $8FCE: C9 DC     CMP #$DC              
  $8FD0: D0 E4     BNE L_8FB6            
  $8FD2: 4C E1 8F  JMP L_8FE1            
D_8FD5:
  $8FD5:  .byte $F0, $F4                               ; |..|
L_8FD7:
  $8FD7: A5 01     LDA CPU_PORT          
  $8FD9: 8D E2 8F  STA D_8FE2            
  $8FDC: A9 34     LDA #$34               ; '4'
  $8FDE: 85 01     STA CPU_PORT          
  $8FE0: 60        RTS                   
L_8FE1:
  $8FE1: A9 00     LDA #$00              
  $8FE3: 85 01     STA CPU_PORT          
  $8FE5: 60        RTS                   
D_8FE6:
  $8FE6:  .byte $00                                    ; |.|
D_8FE7:
  $8FE7:  .byte $00, $00                               ; |..|
D_8FE9:
  $8FE9:  .byte $00                                    ; |.|
D_8FEA:
  $8FEA:  .byte $00                                    ; |.|
D_8FEB:
  $8FEB:  .byte $00                                    ; |.|
D_8FEC:
  $8FEC:  .byte $00                                    ; |.|
D_8FED:
  $8FED:  .byte $00                                    ; |.|
D_8FEE:
  $8FEE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $8FF6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $8FFE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9006:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $900E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
L_9016:
  $9016: 58        CLI                   
  $9017: A9 00     LDA #$00              
  $9019: 85 C6     STA $C6               
  $901B: A9 3C     LDA #$3C               ; '<'
  $901D: 8D E6 8F  STA D_8FE6            
  $9020: A9 CF     LDA #$CF              
  $9022: 8D E7 8F  STA D_8FE7            
  $9025: A2 0E     LDX #$0E              
  $9027: A0 03     LDY #$03              
  $9029: A9 0F     LDA #$0F              
  $902B: 8E EA 8F  STX D_8FEA            
  $902E: 8C EB 8F  STY D_8FEB            
  $9031: 8D EC 8F  STA D_8FEC            
  $9034: A5 FE     LDA $FE               
  $9036: 48        PHA                   
  $9037: A5 FF     LDA $FF               
  $9039: 48        PHA                   
L_903A:
  $903A: A9 00     LDA #$00              
  $903C: 8D ED 8F  STA D_8FED            
  $903F: AE EA 8F  LDX D_8FEA            
  $9042: AC EB 8F  LDY D_8FEB            
  $9045: 20 50 91  JSR L_9150            
  $9048: A9 2A     LDA #$2A               ; '*'
  $904A: 20 5C 91  JSR L_915C            
  $904D: AE EC 8F  LDX D_8FEC            
  $9050: CA        DEX                   
  $9051: F0 08     BEQ L_905B            
  $9053: A9 5F     LDA #$5F               ; '_'
L_9055:
  $9055: 20 5C 91  JSR L_915C            
  $9058: CA        DEX                   
  $9059: D0 FA     BNE L_9055            
L_905B:
  $905B: A9 20     LDA #$20               ; ' '
  $905D: 20 5C 91  JSR L_915C            
  $9060: AE EA 8F  LDX D_8FEA            
  $9063: AC EB 8F  LDY D_8FEB            
  $9066: 20 50 91  JSR L_9150            
  $9069: A9 2A     LDA #$2A               ; '*'
  $906B: 20 5C 91  JSR L_915C            
  $906E: A9 9D     LDA #$9D              
  $9070: 20 5C 91  JSR L_915C            
L_9073:
  $9073: 20 79 91  JSR L_9179            
  $9076: 8D E9 8F  STA D_8FE9            
  $9079: A2 5F     LDX #$5F               ; '_'
  $907B: AD ED 8F  LDA D_8FED            
  $907E: CD EC 8F  CMP D_8FEC            
  $9081: D0 02     BNE L_9085            
  $9083: A2 20     LDX #$20               ; ' '
L_9085:
  $9085: AD E9 8F  LDA D_8FE9            
  $9088: C9 0D     CMP #$0D              
  $908A: F0 0C     BEQ L_9098            
  $908C: C9 5F     CMP #$5F               ; '_'
  $908E: D0 3D     BNE L_90CD            
  $9090: A9 80     LDA #$80              
  $9092: 8D ED 8F  STA D_8FED            
  $9095: 4C BF 90  JMP L_90BF            
L_9098:
  $9098: 8A        TXA                   
  $9099: 48        PHA                   
  $909A: AD E6 8F  LDA D_8FE6            
  $909D: 85 FE     STA $FE               
  $909F: AD E7 8F  LDA D_8FE7            
  $90A2: 85 FF     STA $FF               
  $90A4: AC EC 8F  LDY D_8FEC            
  $90A7: 88        DEY                   
  $90A8: A9 20     LDA #$20               ; ' '
L_90AA:
  $90AA: 91 FE     STA ($FE),Y           
  $90AC: 88        DEY                   
  $90AD: 10 FB     BPL L_90AA            
  $90AF: AC ED 8F  LDY D_8FED            
  $90B2: 88        DEY                   
  $90B3: 30 08     BMI L_90BD            
L_90B5:
  $90B5: B9 EE 8F  LDA D_8FEE,Y          
  $90B8: 91 FE     STA ($FE),Y           
  $90BA: 88        DEY                   
  $90BB: 10 F8     BPL L_90B5            
L_90BD:
  $90BD: 68        PLA                   
  $90BE: AA        TAX                   
L_90BF:
  $90BF: 8A        TXA                   
  $90C0: 20 5C 91  JSR L_915C            
  $90C3: 68        PLA                   
  $90C4: 85 FF     STA $FF               
  $90C6: 68        PLA                   
  $90C7: 85 FE     STA $FE               
  $90C9: AD ED 8F  LDA D_8FED            
  $90CC: 60        RTS                   
L_90CD:
  $90CD: C9 14     CMP #$14              
  $90CF: D0 21     BNE L_90F2            
  $90D1: AC ED 8F  LDY D_8FED            
  $90D4: F0 1C     BEQ L_90F2            
  $90D6: CE ED 8F  DEC D_8FED            
  $90D9: A9 9D     LDA #$9D              
  $90DB: 20 5C 91  JSR L_915C            
  $90DE: A9 2A     LDA #$2A               ; '*'
  $90E0: 20 5C 91  JSR L_915C            
  $90E3: 8A        TXA                   
  $90E4: 20 5C 91  JSR L_915C            
  $90E7: A9 9D     LDA #$9D              
  $90E9: 20 5C 91  JSR L_915C            
  $90EC: 20 5C 91  JSR L_915C            
  $90EF: 4C 73 90  JMP L_9073            
L_90F2:
  $90F2: C9 93     CMP #$93              
  $90F4: F0 04     BEQ L_90FA            
  $90F6: C9 13     CMP #$13              
  $90F8: D0 03     BNE L_90FD            
L_90FA:
  $90FA: 4C 3A 90  JMP L_903A            
L_90FD:
  $90FD: C9 20     CMP #$20               ; ' '
  $90FF: D0 1A     BNE L_911B            
  $9101: AD ED 8F  LDA D_8FED            
  $9104: CD EC 8F  CMP D_8FEC            
  $9107: B0 12     BCS L_911B            
  $9109: A9 20     LDA #$20               ; ' '
  $910B: 20 5C 91  JSR L_915C            
  $910E: A9 2A     LDA #$2A               ; '*'
  $9110: 20 5C 91  JSR L_915C            
  $9113: A9 9D     LDA #$9D              
  $9115: 20 5C 91  JSR L_915C            
  $9118: 4C 41 91  JMP L_9141            
L_911B:
  $911B: AD E9 8F  LDA D_8FE9            
  $911E: C9 21     CMP #$21               ; '!'
  $9120: 90 0C     BCC L_912E            
  $9122: C9 7B     CMP #$7B               ; '{'
  $9124: B0 08     BCS L_912E            
  $9126: AD ED 8F  LDA D_8FED            
  $9129: CD EC 8F  CMP D_8FEC            
  $912C: 90 03     BCC L_9131            
L_912E:
  $912E: 4C 73 90  JMP L_9073            
L_9131:
  $9131: AD E9 8F  LDA D_8FE9            
  $9134: 20 5C 91  JSR L_915C            
  $9137: A9 2A     LDA #$2A               ; '*'
  $9139: 20 5C 91  JSR L_915C            
  $913C: A9 9D     LDA #$9D              
  $913E: 20 5C 91  JSR L_915C            
L_9141:
  $9141: EE ED 8F  INC D_8FED            
  $9144: AE ED 8F  LDX D_8FED            
  $9147: AD E9 8F  LDA D_8FE9            
  $914A: 9D ED 8F  STA D_8FED,X          
  $914D: 4C 73 90  JMP L_9073            
L_9150:
  $9150: 48        PHA                   
  $9151: 86 33     STX $33               
  $9153: 84 34     STY $34               
  $9155: A0 01     LDY #$01              
  $9157: 20 8D 8E  JSR L_8E8D            
  $915A: 68        PLA                   
  $915B: 60        RTS                   
L_915C:
  $915C: 20 68 91  JSR L_9168            
  $915F: AD 73 91  LDA D_9173            
  $9162: 20 6F 8E  JSR L_8E6F            
  $9165: 4C 72 91  JMP L_9172            
L_9168:
  $9168: 8E 77 91  STX D_9177            
  $916B: 8C 75 91  STY D_9175            
  $916E: 8D 73 91  STA D_9173            
  $9171: 60        RTS                   
L_9172:
  $9172: A9 00     LDA #$00              
  $9174: A0 00     LDY #$00              
  $9176: A2 00     LDX #$00              
  $9178: 60        RTS                   
L_9179:
  $9179: 20 68 91  JSR L_9168            
  $917C: A2 00     LDX #$00              
  $917E: 20 C6 FF  JSR KERNAL_CHKIN      
L_9181:
  $9181: 20 E4 FF  JSR KERNAL_GETIN      
  $9184: C9 00     CMP #$00              
  $9186: F0 F9     BEQ L_9181            
  $9188: C9 41     CMP #$41               ; 'A'
  $918A: 90 12     BCC L_919E            
  $918C: C9 5B     CMP #$5B               ; '['
  $918E: B0 04     BCS L_9194            
  $9190: 69 20     ADC #$20               ; ' '
  $9192: D0 0A     BNE L_919E            
L_9194:
  $9194: C9 DB     CMP #$DB              
  $9196: B0 06     BCS L_919E            
  $9198: C9 C1     CMP #$C1              
  $919A: 90 02     BCC L_919E            
  $919C: 29 7F     AND #$7F              
L_919E:
  $919E: 48        PHA                   
  $919F: 20 72 91  JSR L_9172            
  $91A2: 68        PLA                   
  $91A3: 60        RTS                   
L_91A4:
  $91A4: 86 40     STX $40               
  $91A6: 85 41     STA $41               
  $91A8: A9 00     LDA #$00              
  $91AA: 8D 7B 93  STA D_937B            
  $91AD: A0 12     LDY #$12              
  $91AF: B1 40     LDA ($40),Y           
  $91B1: C8        INY                   
  $91B2: 11 40     ORA ($40),Y           
  $91B4: C8        INY                   
  $91B5: 11 40     ORA ($40),Y           
  $91B7: D0 03     BNE L_91BC            
  $91B9: 4C 68 92  JMP L_9268            
L_91BC:
  $91BC: A2 E4     LDX #$E4              
  $91BE: A9 92     LDA #$92              
  $91C0: 20 C0 93  JSR L_93C0            
  $91C3: A0 12     LDY #$12              
  $91C5: B1 40     LDA ($40),Y           
  $91C7: F0 11     BEQ L_91DA            
  $91C9: 09 30     ORA #$30               ; '0'
  $91CB: 8D F2 92  STA D_92F2            
  $91CE: A2 EF     LDX #$EF              
  $91D0: A9 92     LDA #$92              
  $91D2: 20 C0 93  JSR L_93C0            
  $91D5: A9 01     LDA #$01              
  $91D7: 8D 7B 93  STA D_937B            
L_91DA:
  $91DA: A0 13     LDY #$13              
  $91DC: B1 40     LDA ($40),Y           
  $91DE: 29 0F     AND #$0F              
  $91E0: F0 1D     BEQ L_91FF            
  $91E2: 09 30     ORA #$30               ; '0'
  $91E4: 8D F7 92  STA D_92F7            
  $91E7: AD 7B 93  LDA D_937B            
  $91EA: F0 07     BEQ L_91F3            
  $91EC: A2 0A     LDX #$0A              
  $91EE: A9 93     LDA #$93              
  $91F0: 20 C0 93  JSR L_93C0            
L_91F3:
  $91F3: A2 F4     LDX #$F4              
  $91F5: A9 92     LDA #$92              
  $91F7: 20 C0 93  JSR L_93C0            
  $91FA: A9 01     LDA #$01              
  $91FC: 8D 7B 93  STA D_937B            
L_91FF:
  $91FF: A0 13     LDY #$13              
  $9201: B1 40     LDA ($40),Y           
  $9203: 4A        LSR A                 
  $9204: 4A        LSR A                 
  $9205: 4A        LSR A                 
  $9206: 4A        LSR A                 
  $9207: F0 1D     BEQ L_9226            
  $9209: 09 30     ORA #$30               ; '0'
  $920B: 8D FC 92  STA D_92FC            
  $920E: AD 7B 93  LDA D_937B            
  $9211: F0 07     BEQ L_921A            
  $9213: A2 0A     LDX #$0A              
  $9215: A9 93     LDA #$93              
  $9217: 20 C0 93  JSR L_93C0            
L_921A:
  $921A: A2 F9     LDX #$F9              
  $921C: A9 92     LDA #$92              
  $921E: 20 C0 93  JSR L_93C0            
  $9221: A9 01     LDA #$01              
  $9223: 8D 7B 93  STA D_937B            
L_9226:
  $9226: A0 14     LDY #$14              
  $9228: B1 40     LDA ($40),Y           
  $922A: 29 0F     AND #$0F              
  $922C: F0 1D     BEQ L_924B            
  $922E: 09 30     ORA #$30               ; '0'
  $9230: 8D 02 93  STA D_9302            
  $9233: AD 7B 93  LDA D_937B            
  $9236: F0 07     BEQ L_923F            
  $9238: A2 0A     LDX #$0A              
  $923A: A9 93     LDA #$93              
  $923C: 20 C0 93  JSR L_93C0            
L_923F:
  $923F: A2 FE     LDX #$FE              
  $9241: A9 92     LDA #$92              
  $9243: 20 C0 93  JSR L_93C0            
  $9246: A9 01     LDA #$01              
  $9248: 8D 7B 93  STA D_937B            
L_924B:
  $924B: A0 14     LDY #$14              
  $924D: B1 40     LDA ($40),Y           
  $924F: 4A        LSR A                 
  $9250: 4A        LSR A                 
  $9251: 4A        LSR A                 
  $9252: 4A        LSR A                 
  $9253: F0 13     BEQ L_9268            
  $9255: AD 7B 93  LDA D_937B            
  $9258: F0 07     BEQ L_9261            
  $925A: A2 0A     LDX #$0A              
  $925C: A9 93     LDA #$93              
  $925E: 20 C0 93  JSR L_93C0            
L_9261:
  $9261: A2 04     LDX #$04              
  $9263: A9 93     LDA #$93              
  $9265: 20 C0 93  JSR L_93C0            
L_9268:
  $9268: A2 10     LDX #$10              
  $926A: A9 93     LDA #$93              
  $926C: 20 C0 93  JSR L_93C0            
  $926F: A0 1B     LDY #$1B              
  $9271: B1 40     LDA ($40),Y           
  $9273: AA        TAX                   
  $9274: A9 00     LDA #$00              
  $9276: A0 00     LDY #$00              
  $9278: 20 65 8D  JSR L_8D65            
  $927B: 20 9A 93  JSR L_939A            
  $927E: A2 23     LDX #$23               ; '#'
  $9280: A9 93     LDA #$93              
  $9282: 20 C0 93  JSR L_93C0            
  $9285: A0 19     LDY #$19              
  $9287: B1 40     LDA ($40),Y           
  $9289: AA        TAX                   
  $928A: C8        INY                   
  $928B: B1 40     LDA ($40),Y           
  $928D: A0 00     LDY #$00              
  $928F: 20 5A 8D  JSR L_8D5A            
  $9292: 20 9A 93  JSR L_939A            
  $9295: A2 38     LDX #$38               ; '8'
  $9297: A9 93     LDA #$93              
  $9299: 20 C0 93  JSR L_93C0            
  $929C: A0 15     LDY #$15              
  $929E: B1 40     LDA ($40),Y           
  $92A0: AA        TAX                   
  $92A1: C8        INY                   
  $92A2: B1 40     LDA ($40),Y           
  $92A4: A0 00     LDY #$00              
  $92A6: 20 5A 8D  JSR L_8D5A            
  $92A9: 20 9A 93  JSR L_939A            
  $92AC: A2 4D     LDX #$4D               ; 'M'
  $92AE: A9 93     LDA #$93              
  $92B0: 20 C0 93  JSR L_93C0            
  $92B3: A0 17     LDY #$17              
  $92B5: B1 40     LDA ($40),Y           
  $92B7: AA        TAX                   
  $92B8: C8        INY                   
  $92B9: B1 40     LDA ($40),Y           
  $92BB: A0 00     LDY #$00              
  $92BD: 20 5A 8D  JSR L_8D5A            
  $92C0: 20 9A 93  JSR L_939A            
  $92C3: A0 00     LDY #$00              
  $92C5: B1 40     LDA ($40),Y           
  $92C7: F0 18     BEQ L_92E1            
  $92C9: C9 01     CMP #$01              
  $92CB: F0 0A     BEQ L_92D7            
  $92CD: A2 71     LDX #$71               ; 'q'
  $92CF: A9 93     LDA #$93              
  $92D1: 20 C0 93  JSR L_93C0            
  $92D4: 4C D0 93  JMP L_93D0            
L_92D7:
  $92D7: A2 5E     LDX #$5E               ; '^'
  $92D9: A9 93     LDA #$93              
  $92DB: 20 C0 93  JSR L_93C0            
  $92DE: 4C D0 93  JMP L_93D0            
L_92E1:
  $92E1: 4C D0 93  JMP L_93D0            
  $92E4:  .byte $00, $0D                               ; |..|
  $92E6:  .text "Medals: "
  $92EE:  .byte $00, $00, $41, $4D                     ; |..AM|
D_92F2:
  $92F2:  .byte $30, $00, $00, $42, $53                ; |0..BS|
D_92F7:
  $92F7:  .byte $30, $00, $00, $53, $53                ; |0..SS|
D_92FC:
  $92FC:  .byte $30, $00, $00, $44, $46, $43           ; |0..DFC|
D_9302:
  $9302:  .byte $30, $00, $00, $43, $4D, $4F, $48, $00 ; |0..CMOH.|
  $930A:  .byte $00, $2C, $00, $00, $0D, $00, $00, $0D ; |.,......|
  $9312:  .text "Missions Flown: "
  $9322:  .byte $00, $00, $0D                          ; |...|
  $9325:  .text "Last Mission Pts: "
  $9337:  .byte $00, $00, $0D                          ; |...|
  $933A:  .text "Best Mission Pts: "
  $934C:  .byte $00, $00, $0D                          ; |...|
  $934F:  .text "Total Points: "
  $935D:  .byte $00, $02, $0D                          ; |...|
  $9360:  .text "Killed in Action"
  $9370:  .byte $00, $05, $0D                          ; |...|
  $9373:  .text "Retired"
  $937A:  .byte $00                                    ; |.|
D_937B:
  $937B:  .byte $00, $86, $1A, $85, $1B, $8C, $E6, $94 ; |........|
  $9383:  .byte $60                                    ; |`|
BR_CLEAR_DISPLAY:
  $9384: A9 00     LDA #$00              
  $9386: 8D E6 94  STA D_94E6            
  $9389: A9 E8     LDA #$E8              
  $938B: 85 1A     STA $1A               
  $938D: A9 94     LDA #$94              
  $938F: 85 1B     STA $1B               
  $9391: A9 B2     LDA #$B2              
  $9393: 85 1C     STA $1C               
  $9395: A9 95     LDA #$95              
  $9397: 85 1D     STA $1D               
  $9399: 60        RTS                   
L_939A:
  $939A: 86 08     STX $08               
  $939C: 85 09     STA $09               
  $939E: A6 1C     LDX $1C               
  $93A0: A5 1D     LDA $1D               
  $93A2: 20 C0 93  JSR L_93C0            
  $93A5: A0 00     LDY #$00              
  $93A7: B1 08     LDA ($08),Y           
  $93A9: 91 1C     STA ($1C),Y           
L_93AB:
  $93AB: C8        INY                   
  $93AC: B1 08     LDA ($08),Y           
  $93AE: 91 1C     STA ($1C),Y           
  $93B0: D0 F9     BNE L_93AB            
  $93B2: C8        INY                   
  $93B3: 98        TYA                   
  $93B4: 18        CLC                   
  $93B5: 65 1C     ADC $1C               
  $93B7: 85 1C     STA $1C               
  $93B9: A9 00     LDA #$00              
  $93BB: 65 1D     ADC $1D               
  $93BD: 85 1D     STA $1D               
  $93BF: 60        RTS                   
L_93C0:
  $93C0: AC E6 94  LDY D_94E6            
  $93C3: C8        INY                   
  $93C4: 91 1A     STA ($1A),Y           
  $93C6: 88        DEY                   
  $93C7: 8A        TXA                   
  $93C8: 91 1A     STA ($1A),Y           
  $93CA: C8        INY                   
  $93CB: C8        INY                   
  $93CC: 8C E6 94  STY D_94E6            
  $93CF: 60        RTS                   
L_93D0:
  $93D0: 38        SEC                   
  $93D1: A5 35     LDA $35               
  $93D3: E5 33     SBC $33               
  $93D5: 8D 64 94  STA D_9464            
  $93D8: EE 64 94  INC D_9464            
  $93DB: A5 34     LDA $34               
  $93DD: 85 37     STA $37               
  $93DF: 20 28 95  JSR L_9528            
L_93E2:
  $93E2: A9 00     LDA #$00              
  $93E4: 8D 62 94  STA D_9462            
  $93E7: 8D 63 94  STA D_9463            
  $93EA: 20 35 95  JSR L_9535            
L_93ED:
  $93ED: AC 62 94  LDY D_9462            
  $93F0: 48        PHA                   
  $93F1: 8A        TXA                   
  $93F2: 99 8D 94  STA D_948D,Y          
  $93F5: 68        PLA                   
  $93F6: 99 65 94  STA D_9465,Y          
  $93F9: C9 0D     CMP #$0D              
  $93FB: D0 09     BNE L_9406            
  $93FD: 8C 63 94  STY D_9463            
  $9400: 20 66 95  JSR L_9566            
  $9403: 4C 4D 94  JMP L_944D            
L_9406:
  $9406: C9 20     CMP #$20               ; ' '
  $9408: D0 06     BNE L_9410            
  $940A: 8C 63 94  STY D_9463            
  $940D: 20 66 95  JSR L_9566            
L_9410:
  $9410: C9 2D     CMP #$2D               ; '-'
  $9412: D0 07     BNE L_941B            
  $9414: C8        INY                   
  $9415: 8C 63 94  STY D_9463            
  $9418: 20 66 95  JSR L_9566            
L_941B:
  $941B: 20 35 95  JSR L_9535            
  $941E: EE 62 94  INC D_9462            
  $9421: AC 62 94  LDY D_9462            
  $9424: CC 64 94  CPY D_9464            
  $9427: 90 C4     BCC L_93ED            
  $9429: C9 0D     CMP #$0D              
  $942B: D0 0C     BNE L_9439            
  $942D: AD 64 94  LDA D_9464            
  $9430: 8D 63 94  STA D_9463            
  $9433: 20 66 95  JSR L_9566            
  $9436: 4C 4D 94  JMP L_944D            
L_9439:
  $9439: C9 20     CMP #$20               ; ' '
  $943B: D0 10     BNE L_944D            
  $943D: AD 64 94  LDA D_9464            
  $9440: 8D 63 94  STA D_9463            
L_9443:
  $9443: 20 66 95  JSR L_9566            
  $9446: 20 35 95  JSR L_9535            
  $9449: C9 20     CMP #$20               ; ' '
  $944B: F0 F6     BEQ L_9443            
L_944D:
  $944D: 20 B5 94  JSR L_94B5            
  $9450: 20 7D 95  JSR L_957D            
  $9453: A5 34     LDA $34               
  $9455: C5 36     CMP $36               
  $9457: F0 04     BEQ L_945D            
  $9459: E6 34     INC $34               
  $945B: D0 85     BNE L_93E2            
L_945D:
  $945D: A5 37     LDA $37               
  $945F: 85 34     STA $34               
  $9461: 60        RTS                   
D_9462:
  $9462:  .byte $00                                    ; |.|
D_9463:
  $9463:  .byte $00                                    ; |.|
D_9464:
  $9464:  .byte $00                                    ; |.|
D_9465:
  $9465:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $946D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9475:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $947D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9485:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
D_948D:
  $948D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9495:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $949D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $94A5:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $94AD:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
L_94B5:
  $94B5: A4 30     LDY $30               
  $94B7: 20 8D 8E  JSR L_8E8D            
  $94BA: A0 00     LDY #$00              
L_94BC:
  $94BC: CC 63 94  CPY D_9463            
  $94BF: F0 18     BEQ L_94D9            
  $94C1: B9 65 94  LDA D_9465,Y          
  $94C4: F0 13     BEQ L_94D9            
  $94C6: AA        TAX                   
  $94C7: BD A3 8E  LDA $8EA3,X           
  $94CA: 91 0A     STA ($0A),Y           
  $94CC: B9 8D 94  LDA D_948D,Y          
  $94CF: 91 0E     STA ($0E),Y           
  $94D1: C8        INY                   
  $94D2: CC 64 94  CPY D_9464            
  $94D5: F0 0E     BEQ L_94E5            
  $94D7: D0 E3     BNE L_94BC            
L_94D9:
  $94D9: A9 00     LDA #$00              
  $94DB: 91 0A     STA ($0A),Y           
  $94DD: 91 0E     STA ($0E),Y           
  $94DF: C8        INY                   
  $94E0: CC 64 94  CPY D_9464            
  $94E3: D0 F4     BNE L_94D9            
L_94E5:
  $94E5: 60        RTS                   
D_94E6:
  $94E6:  .byte $00                                    ; |.|
D_94E7:
  $94E7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $94EF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $94F7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $94FF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9507:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $950F:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9517:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $951F:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9527:  .byte $00                                    ; |.|
L_9528:
  $9528: A9 FF     LDA #$FF              
  $952A: 8D 64 95  STA D_9564            
  $952D: A0 00     LDY #$00              
  $952F: 8C E7 94  STY D_94E7            
  $9532: 4C 94 95  JMP L_9594            
L_9535:
  $9535: AD 64 95  LDA D_9564            
  $9538: F0 23     BEQ L_955D            
L_953A:
  $953A: AE 65 95  LDX D_9565            
  $953D: A0 00     LDY #$00              
  $953F: B1 08     LDA ($08),Y           
  $9541: 29 7F     AND #$7F              
  $9543: D0 18     BNE L_955D            
  $9545: EE E7 94  INC D_94E7            
  $9548: EE E7 94  INC D_94E7            
  $954B: 20 94 95  JSR L_9594            
  $954E: AD E7 94  LDA D_94E7            
  $9551: CD E6 94  CMP D_94E6            
  $9554: D0 E4     BNE L_953A            
  $9556: A9 00     LDA #$00              
  $9558: 8D 64 95  STA D_9564            
  $955B: A9 20     LDA #$20               ; ' '
L_955D:
  $955D: E6 08     INC $08               
  $955F: D0 02     BNE L_9563            
  $9561: E6 09     INC $09               
L_9563:
  $9563: 60        RTS                   
D_9564:
  $9564:  .byte $00                                    ; |.|
D_9565:
  $9565:  .byte $00                                    ; |.|
L_9566:
  $9566: A5 08     LDA $08               
  $9568: 8D AE 95  STA D_95AE            
  $956B: A5 09     LDA $09               
  $956D: 8D AF 95  STA D_95AF            
  $9570: AD E7 94  LDA D_94E7            
  $9573: 8D B0 95  STA D_95B0            
  $9576: AD 65 95  LDA D_9565            
  $9579: 8D B1 95  STA D_95B1            
  $957C: 60        RTS                   
L_957D:
  $957D: AD AE 95  LDA D_95AE            
  $9580: 85 08     STA $08               
  $9582: AD AF 95  LDA D_95AF            
  $9585: 85 09     STA $09               
  $9587: AC B0 95  LDY D_95B0            
  $958A: 8C E7 94  STY D_94E7            
  $958D: AD B1 95  LDA D_95B1            
  $9590: 8D 65 95  STA D_9565            
  $9593: 60        RTS                   
L_9594:
  $9594: AC E7 94  LDY D_94E7            
  $9597: B1 1A     LDA ($1A),Y           
  $9599: 85 08     STA $08               
  $959B: C8        INY                   
  $959C: B1 1A     LDA ($1A),Y           
  $959E: 85 09     STA $09               
  $95A0: A0 00     LDY #$00              
  $95A2: B1 08     LDA ($08),Y           
  $95A4: 8D 65 95  STA D_9565            
  $95A7: E6 08     INC $08               
  $95A9: D0 02     BNE L_95AD            
  $95AB: E6 09     INC $09               
L_95AD:
  $95AD: 60        RTS                   
D_95AE:
  $95AE:  .byte $00                                    ; |.|
D_95AF:
  $95AF:  .byte $00                                    ; |.|
D_95B0:
  $95B0:  .byte $00                                    ; |.|
D_95B1:
  $95B1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95B9:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95C1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95C9:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95D1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95D9:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95E1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95E9:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $95F1:  .byte $00                                    ; |.|
BR_DRAW_WEAPON_ICON:
  $95F2: 8E 3A 96  STX D_963A            
  $95F5: 85 F4     STA $F4               
  $95F7: 84 F5     STY $F5               
  $95F9: 20 3C 96  JSR L_963C            
  $95FC: A0 00     LDY #$00              
  $95FE: B1 F0     LDA ($F0),Y           
  $9600: 85 F4     STA $F4               
  $9602: AD 3A 96  LDA D_963A            
  $9605: 85 F5     STA $F5               
  $9607: A5 F2     LDA $F2               
  $9609: 8D 3A 96  STA D_963A            
  $960C: A5 F3     LDA $F3               
  $960E: 8D 3B 96  STA D_963B            
  $9611: 20 3C 96  JSR L_963C            
  $9614: 18        CLC                   
  $9615: AD 3A 96  LDA D_963A            
  $9618: 65 F2     ADC $F2               
  $961A: 85 F2     STA $F2               
  $961C: AD 3B 96  LDA D_963B            
  $961F: 65 F3     ADC $F3               
  $9621: 85 F3     STA $F3               
  $9623: 38        SEC                   
  $9624: A5 F0     LDA $F0               
  $9626: 65 F2     ADC $F2               
  $9628: 85 F0     STA $F0               
  $962A: A5 F1     LDA $F1               
  $962C: 65 F3     ADC $F3               
  $962E: 85 F1     STA $F1               
  $9630: A0 00     LDY #$00              
  $9632: B1 F0     LDA ($F0),Y           
  $9634: AA        TAX                   
  $9635: C8        INY                   
  $9636: B1 F0     LDA ($F0),Y           
  $9638: C8        INY                   
  $9639: 60        RTS                   
D_963A:
  $963A:  .byte $00                                    ; |.|
D_963B:
  $963B:  .byte $00                                    ; |.|
L_963C:
  $963C: A9 00     LDA #$00              
  $963E: 85 F2     STA $F2               
  $9640: 85 F3     STA $F3               
  $9642: A4 F4     LDY $F4               
  $9644: F0 14     BEQ L_965A            
  $9646: A4 F5     LDY $F5               
  $9648: F0 10     BEQ L_965A            
  $964A: C6 F5     DEC $F5               
  $964C: A0 08     LDY #$08              
L_964E:
  $964E: 46 F4     LSR $F4               
  $9650: 90 02     BCC L_9654            
  $9652: 65 F5     ADC $F5               
L_9654:
  $9654: 6A        ROR A                 
  $9655: 66 F2     ROR $F2               
  $9657: 88        DEY                   
  $9658: D0 F4     BNE L_964E            
L_965A:
  $965A: 85 F3     STA $F3               
  $965C: 60        RTS                   
L_965D:
  $965D: 86 40     STX $40               
  $965F: 85 41     STA $41               
  $9661: A0 11     LDY #$11              
  $9663: B1 40     LDA ($40),Y           
  $9665: 0A        ASL A                 
  $9666: A8        TAY                   
  $9667: BE 95 96  LDX D_9695,Y          
  $966A: B9 96 96  LDA D_9696,Y          
  $966D: 20 C0 93  JSR L_93C0            
  $9670: A0 10     LDY #$10              
L_9672:
  $9672: B1 40     LDA ($40),Y           
  $9674: C9 20     CMP #$20               ; ' '
  $9676: D0 0C     BNE L_9684            
  $9678: A9 00     LDA #$00              
  $967A: 99 E0 96  STA D_96E0,Y          
  $967D: 88        DEY                   
  $967E: C0 01     CPY #$01              
  $9680: D0 F0     BNE L_9672            
  $9682: F0 0A     BEQ L_968E            
L_9684:
  $9684: B1 40     LDA ($40),Y           
  $9686: 99 E0 96  STA D_96E0,Y          
  $9689: 88        DEY                   
  $968A: C0 01     CPY #$01              
  $968C: D0 F6     BNE L_9684            
L_968E:
  $968E: A2 E1     LDX #$E1              
  $9690: A9 96     LDA #$96              
  $9692: 4C C0 93  JMP L_93C0            
D_9695:
  $9695:  .byte $A3                                    ; |.|
D_9696:
  $9696:  .byte $96, $AD, $96, $B7, $96, $BF, $96, $C6 ; |........|
  $969E:  .byte $96, $D0, $96, $D7, $96, $00           ; |......|
  $96A4:  .text "2nd Lt. "
  $96AC:  .byte $00, $00                               ; |..|
  $96AE:  .text "1st Lt. "
  $96B6:  .byte $00, $00                               ; |..|
  $96B8:  .text "Capt. "
  $96BE:  .byte $00, $00, $4D, $61, $6A, $2E, $20, $00 ; |..Maj. .|
  $96C6:  .byte $00                                    ; |.|
  $96C7:  .text "Lt.Col. "
  $96CF:  .byte $00, $00, $43, $6F, $6C, $2E, $20, $00 ; |..Col. .|
  $96D7:  .byte $00                                    ; |.|
  $96D8:  .text "Brig.G. "
D_96E0:
  $96E0:  .byte $00, $00, $20, $20, $20, $20, $20, $20 ; |..      |
  $96E8:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $96F0:  .byte $20, $00, $00, $50, $97, $A2, $97, $AA ; | ..P....|
  $96F8:  .byte $97, $B8, $97, $EA, $97, $02, $98, $45 ; |.......E|
  $9700:  .byte $98, $82, $98, $A2, $98, $BD, $98, $D1 ; |........|
  $9708:  .byte $98, $3F, $99, $45, $99, $AC, $99, $14 ; |.?.E....|
  $9710:  .byte $9A, $17, $9A, $39, $9A, $AC, $9A, $D7 ; |...9....|
  $9718:  .byte $9A, $DF, $9A, $E5, $9A, $41, $9B, $7E ; |.....A.~|
  $9720:  .byte $9B, $00, $AB, $9B, $D7, $9B, $DA, $9B ; |........|
  $9728:  .byte $E6, $9B, $F4, $9B, $F7, $9B, $1A, $9C ; |........|
  $9730:  .byte $3D, $9C, $9C, $9C, $F6, $9C, $27, $9D ; |=.....'.|
  $9738:  .byte $2A, $9D, $2D, $9D, $30, $9D, $33, $9D ; |*.-.0.3.|
  $9740:  .byte $9F, $9D, $EC, $9D, $EF, $9D, $2D, $9E ; |......-.|
  $9748:  .byte $65, $9E, $68, $9E, $6B, $9E, $9D, $9E ; |e.h.k...|
  $9750:  .byte $03, $D5, $D3, $C1, $C6, $A0, $C3, $EF ; |........|
  $9758:  .byte $ED, $ED, $E1, $EE, $E4, $A0, $F2, $E5 ; |........|
  $9760:  .byte $F1, $F5, $E9, $F2, $E5, $F3, $A0, $E5 ; |........|
  $9768:  .byte $EC, $E9, $ED, $E9, $EE, $E1, $F4, $E9 ; |........|
  $9770:  .byte $EF, $EE, $A0, $EF, $E6, $A0, $F4, $E8 ; |........|
  $9778:  .byte $E5, $A0, $E5, $EE, $E5, $ED, $F9, $A7 ; |........|
  $9780:  .byte $F3, $A0, $C9, $EC, $AB, $B7, $B6, $A0 ; |........|
  $9788:  .text "Mainstay AEW&C, orbiting "
  $97A1:  .byte $00, $03                               ; |..|
  $97A3:  .text "Enemy "
  $97A9:  .byte $00, $03                               ; |..|
  $97AB:  .text "DIA reports "
  $97B7:  .byte $00, $03, $D4, $E8, $E5, $A0, $E5, $EE ; |........|
  $97BF:  .byte $E5, $ED, $F9, $A7, $F3, $A0, $E2, $E5 ; |........|
  $97C7:  .byte $F3, $F4, $A0, $ED, $E9, $EC, $E9, $F4 ; |........|
  $97CF:  .byte $E1, $F2, $F9, $A0, $EC, $E5, $E1, $E4 ; |........|
  $97D7:  .byte $E5, $F2, $A0, $E9, $F3, $A0, $E6, $EC ; |........|
  $97DF:  .byte $F9, $E9, $EE, $E7, $A0, $E6, $F2, $EF ; |........|
  $97E7:  .byte $ED, $A0, $00, $03                     ; |....|
  $97EB:  .text "Intercept and destroy "
  $9801:  .byte $00, $03                               ; |..|
  $9803:  .text "Due to new enemy activity, a photo overf"
  $982B:  .text "light at "
  $9834:  .byte $B2, $B0, $AB, $B2, $B4, $AC, $B0, $B0 ; |........|
  $983C:  .byte $B0, $A7, $A0, $EF, $F6, $E5, $F2, $A0 ; |........|
  $9844:  .byte $00, $03, $C4, $F5, $E5, $A0, $F4, $EF ; |........|
  $984C:  .byte $A0, $EE, $E5, $F7, $A0, $E1, $E3, $F4 ; |........|
  $9854:  .byte $E9, $F6, $E9, $F4, $F9, $AC, $A0, $E1 ; |........|
  $985C:  .byte $A0, $F0, $E8, $EF, $F4, $EF, $A0, $EF ; |........|
  $9864:  .byte $F6, $E5, $F2, $E6, $EC, $E9, $E7, $E8 ; |........|
  $986C:  .byte $F4, $A0, $E1, $F4, $A0, $B2, $B0, $AB ; |........|
  $9874:  .byte $B2, $B4, $AC, $B0, $B0, $B0, $A7, $A0 ; |........|
  $987C:  .byte $6F, $76, $65, $72, $20, $00, $03      ; |over ..|
  $9883:  .text "A new enemy depot is reported "
  $98A1:  .byte $00, $03                               ; |..|
  $98A3:  .text "New aircraft arrivals at "
  $98BC:  .byte $00, $03                               ; |..|
  $98BE:  .text "Satellites report "
  $98D0:  .byte $00, $03                               ; |..|
  $98D2:  .text "To cripple enemy command and control, Th"
  $98FA:  .text "eater Command requests a clandestine sur"
  $9922:  .text "gical strike to destroy the "
  $993E:  .byte $00, $03, $54, $68, $65, $20, $00, $03 ; |..The ..|
  $9946:  .text "To prevent new, hostile military activit"
  $996E:  .text "ies, you are instructed to demolish the "
  $9996:  .text "enemy military depot "
  $99AB:  .byte $00, $03                               ; |..|
  $99AD:  .text "To prevent enemy aircraft from intercept"
  $99D5:  .text "ing a critical mission, you are ordered "
  $99FD:  .text "to destroy the runway "
  $9A13:  .byte $00, $03, $41, $00, $03                ; |..A..|
  $9A18:  .text "Washington has reports that the "
  $9A38:  .byte $00, $03                               ; |..|
  $9A3A:  .text "To gauge its current strategic importanc"
  $9A62:  .text "e, Washington "
  $9A70:  .byte $F2, $E5, $F1, $F5, $E5, $F3, $F4, $F3 ; |........|
  $9A78:  .byte $A0, $E1, $A0, $B2, $B0, $AB, $B2, $B4 ; |........|
  $9A80:  .byte $AC, $B0, $B0, $B0, $A7, $A0, $F0, $E8 ; |........|
  $9A88:  .byte $EF, $F4, $EF, $A0, $EF, $F6, $E5, $F2 ; |........|
  $9A90:  .byte $E6, $EC, $E9, $E7, $E8, $F4, $A0      ; |.......|
  $9A97:  .text "of the oil terminal "
  $9AAB:  .byte $00, $03                               ; |..|
  $9AAD:  .text "JCS Planning requires detailed photos of"
  $9AD5:  .byte $20, $00, $03                          ; | ..|
  $9AD8:  .text "A new "
  $9ADE:  .byte $00, $03, $59, $6F, $75, $20, $00, $03 ; |..You ..|
  $9AE6:  .text "Washington has decided on a strategy of "
  $9B0E:  .text "economic warfare. You are required to de"
  $9B36:  .text "stroy the "
  $9B40:  .byte $00, $03                               ; |..|
  $9B42:  .text "Washington requires up-to-date photos of"
  $9B6A:  .text " the SSBN sub pens "
  $9B7D:  .byte $00, $03                               ; |..|
  $9B7F:  .text "Washington requires that the SSBN sub pe"
  $9BA7:  .byte $6E, $73, $20, $00, $03                ; |ns ..|
  $9BAC:  .text ". This target probably has fighter escor"
  $9BD4:  .byte $74, $2E, $00, $03, $2E, $00, $03      ; |t......|
  $9BDB:  .text "transport."
  $9BE5:  .byte $00, $03                               ; |..|
  $9BE7:  .text "staff plane."
  $9BF3:  .byte $00, $03, $2E, $00, $03                ; |.....|
  $9BF8:  .text " is required as soon as possible."
  $9C19:  .byte $00, $03                               ; |..|
  $9C1B:  .text " is required as soon as possible."
  $9C3C:  .byte $00, $03                               ; |..|
  $9C3E:  .text ". Theater intelligence requests a photo "
  $9C66:  .text "overflight at "
  $9C74:  .byte $B2, $B0, $AB, $B2, $B4, $AC, $B0, $B0 ; |........|
  $9C7C:  .byte $B0, $A7, $A0, $F4, $EF, $A0, $E3, $EF ; |........|
  $9C84:  .byte $EE, $E6, $E9, $F2, $ED, $A0, $E5, $EE ; |........|
  $9C8C:  .byte $E5, $ED, $F9, $A0, $E9, $EE, $F4, $E5 ; |........|
  $9C94:  .byte $EE, $F4, $E9, $EF, $EE, $F3, $AE, $00 ; |........|
  $9C9C:  .byte $03                                    ; |.|
  $9C9D:  .text " bother people in Washington. They requi"
  $9CC5:  .text "re a photo "
  $9CD0:  .byte $EF, $F6, $E5, $F2, $E6, $EC, $E9, $E7 ; |........|
  $9CD8:  .byte $E8, $F4, $A0, $E1, $F4, $A0, $B2, $B0 ; |........|
  $9CE0:  .byte $AB, $B2, $B4, $AC, $B0, $B0, $B0, $A7 ; |........|
  $9CE8:  .byte $A0, $E9, $ED, $ED, $E5, $E4, $E9, $E1 ; |........|
  $9CF0:  .byte $F4, $E5, $EC, $F9, $AE, $00, $03, $AE ; |........|
  $9CF8:  .byte $A0, $CE, $E1, $F6, $F9, $A0, $C3, $EF ; |........|
  $9D00:  .byte $ED, $ED, $E1, $EE, $E4, $A0, $F2, $E5 ; |........|
  $9D08:  .byte $F1, $F5, $E5, $F3, $F4, $F3, $A0, $F0 ; |........|
  $9D10:  .byte $E8, $EF, $F4, $EF, $F3, $A0, $E6, $F2 ; |........|
  $9D18:  .byte $EF, $ED, $A0, $B2, $B0, $AB, $B2, $B4 ; |........|
  $9D20:  .byte $AC, $B0, $B0, $B0, $A7, $AE, $00, $03 ; |........|
  $9D28:  .byte $2E, $00, $03, $2E, $00, $03, $2E, $00 ; |........|
  $9D30:  .byte $03, $2E, $00, $03                     ; |....|
  $9D34:  .text " must be sunk immediately, before it thr"
  $9D5C:  .text "eatens important ongoing operations. Thi"
  $9D84:  .text "s ship may have air cover."
  $9D9E:  .byte $00, $03                               ; |..|
  $9DA0:  .text " is now functional. They request a photo"
  $9DC8:  .text " overflight at "
  $9DD7:  .byte $B2, $B0, $AB, $B2, $B4, $AC, $B0, $B0 ; |........|
  $9DDF:  .byte $B0, $A7, $A0, $E1, $EC, $F4, $E9, $F4 ; |........|
  $9DE7:  .byte $F5, $E4, $E5, $AE, $00, $03, $2E, $00 ; |........|
  $9DEF:  .byte $03                                    ; |.|
  $9DF0:  .text ", to assess their economic and strategic"
  $9E18:  .text " value to the enemy."
  $9E2C:  .byte $00, $03                               ; |..|
  $9E2E:  .text " is now operational. It must be destroye"
  $9E56:  .text "d immediately."
  $9E64:  .byte $00, $03, $2E, $00, $03, $2E, $00, $03 ; |........|
  $9E6C:  .byte $AE, $A0, $D9, $EF, $F5, $A0, $F7, $E9 ; |........|
  $9E74:  .byte $EC, $EC, $A0, $F0, $E5, $F2, $E6, $EF ; |........|
  $9E7C:  .byte $F2, $ED, $A0, $F4, $E8, $E5, $A0, $EF ; |........|
  $9E84:  .byte $F6, $E5, $F2, $E6, $EC, $E9, $E7, $E8 ; |........|
  $9E8C:  .byte $F4, $A0, $E1, $F4, $A0, $B2, $B0, $AB ; |........|
  $9E94:  .byte $B2, $B4, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $9E9C:  .byte $00, $03                               ; |..|
  $9E9E:  .text " be destroyed immediately."
  $9EB8:  .byte $00                                    ; |.|
L_9EB9:
  $9EB9: A9 F2     LDA #$F2              
  $9EBB: 85 F0     STA $F0               
  $9EBD: A9 96     LDA #$96              
  $9EBF: 85 F1     STA $F1               
  $9EC1: A9 02     LDA #$02              
  $9EC3: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_9EC6:
  $9EC6: A9 21     LDA #$21               ; '!'
  $9EC8: 85 F0     STA $F0               
  $9ECA: A9 97     LDA #$97              
  $9ECC: 85 F1     STA $F1               
  $9ECE: A9 02     LDA #$02              
  $9ED0: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
