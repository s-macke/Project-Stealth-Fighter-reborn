; Module: d3 (F-19 vector blueprint intro drawer)
; File:   data/extract/d3 (2092 bytes, PRG header=$2000)
; Base:   $8100-$892A (2090 bytes)
; Symbols: disasm/symbols/title.json
; Mode:   flow-based recursive descent (group: d3, ms, tt)
; Stats:  429 instructions, 970 B code (46.4%), 1120 B data/unreached

BLUEPRINT_MAIN:
  $8100: A9 36     LDA #$36               ; '6'
  $8102: 85 01     STA CPU_PORT          
  $8104: 20 E1 81  JSR L_81E1            
  $8107: A9 00     LDA #$00              
  $8109: 85 A5     STA $A5               
  $810B: A9 98     LDA #$98              
  $810D: 85 A6     STA $A6               
  $810F: A9 00     LDA #$00              
  $8111: 85 A7     STA $A7               
  $8113: A9 8C     LDA #$8C              
  $8115: 85 A8     STA $A8               
  $8117: A9 00     LDA #$00              
  $8119: 85 A9     STA $A9               
  $811B: A9 04     LDA #$04              
  $811D: 85 AA     STA $AA               
  $811F: 20 9C 82  JSR L_829C            
  $8122: A9 00     LDA #$00              
  $8124: 8D 97 83  STA D_8397            
  $8127: 8D 47 85  STA D_8547            
  $812A: 8D 46 85  STA D_8546            
  $812D: A9 00     LDA #$00              
  $812F: 8D 11 D0  STA VIC_CTRL1         
  $8132: A9 01     LDA #$01              
  $8134: 8D 00 DD  STA CIA2_PRA          
  $8137: A9 38     LDA #$38               ; '8'
  $8139: 8D 18 D0  STA VIC_MEMPTR        
  $813C: A9 00     LDA #$00              
  $813E: 8D 15 D0  STA VIC_SPENA         
  $8141: A9 C8     LDA #$C8              
  $8143: 8D 16 D0  STA VIC_CTRL2         
  $8146: A9 00     LDA #$00              
  $8148: 8D 21 D0  STA VIC_BG0           
  $814B: A9 00     LDA #$00              
  $814D: 8D 20 D0  STA VIC_BORDER        
  $8150: A0 48     LDY #$48               ; 'H'
  $8152: A9 85     LDA #$85              
  $8154: 20 97 84  JSR L_8497            
  $8157: A0 9D     LDY #$9D              
  $8159: A9 85     LDA #$85              
  $815B: 20 97 84  JSR L_8497            
  $815E: A9 3B     LDA #$3B               ; ';'
  $8160: 8D 11 D0  STA VIC_CTRL1         
  $8163: 20 B7 81  JSR L_81B7            
  $8166: A9 BF     LDA #$BF              
  $8168: 85 A9     STA $A9               
  $816A: A9 81     LDA #$81              
  $816C: 85 AA     STA $AA               
L_816E:
  $816E: A0 00     LDY #$00              
  $8170: 8C 97 83  STY D_8397            
  $8173: B1 A9     LDA ($A9),Y           
  $8175: 8D B5 81  STA D_81B5            
  $8178: C8        INY                   
  $8179: B1 A9     LDA ($A9),Y           
  $817B: F0 27     BEQ L_81A4            
  $817D: 8D B6 81  STA D_81B6            
  $8180: AC B5 81  LDY D_81B5            
  $8183: 20 97 84  JSR L_8497            
  $8186: A9 01     LDA #$01              
  $8188: 8D 97 83  STA D_8397            
  $818B: AC B5 81  LDY D_81B5            
  $818E: AD B6 81  LDA D_81B6            
  $8191: 20 97 84  JSR L_8497            
  $8194: A5 A9     LDA $A9               
  $8196: 18        CLC                   
  $8197: 69 02     ADC #$02              
  $8199: 85 A9     STA $A9               
  $819B: A5 AA     LDA $AA               
  $819D: 69 00     ADC #$00              
  $819F: 85 AA     STA $AA               
  $81A1: 4C 6E 81  JMP L_816E            
L_81A4:
  $81A4: A9 00     LDA #$00              
  $81A6: 8D 97 83  STA D_8397            
  $81A9: A0 6E     LDY #$6E               ; 'n'
  $81AB: A9 87     LDA #$87              
  $81AD: 20 97 84  JSR L_8497            
  $81B0: A9 37     LDA #$37               ; '7'
  $81B2: 85 01     STA CPU_PORT          
  $81B4: 60        RTS                   
D_81B5:
  $81B5:  .byte $00                                    ; |.|
D_81B6:
  $81B6:  .byte $00                                    ; |.|
L_81B7:
  $81B7: AD 12 D0  LDA VIC_RASTER        
  $81BA: C9 14     CMP #$14              
  $81BC: B0 F9     BCS L_81B7            
  $81BE: 60        RTS                   
  $81BF:  .byte $B0, $85, $E9, $85, $14, $86, $2B, $86 ; |......+.|
  $81C7:  .byte $60, $86, $95, $86, $CC, $86, $F1, $86 ; |`.......|
  $81CF:  .byte $2A, $87, $49, $87, $88, $88, $B1, $88 ; |*.I.....|
  $81D7:  .byte $CF, $88, $EF, $88, $08, $89, $17, $89 ; |........|
  $81DF:  .byte $00, $00                               ; |..|
L_81E1:
  $81E1: AD FE 97  LDA $97FE             
  $81E4: 85 A5     STA $A5               
  $81E6: AD FF 97  LDA $97FF             
  $81E9: 85 A6     STA $A6               
  $81EB: A9 FF     LDA #$FF              
  $81ED: 85 A7     STA $A7               
  $81EF: A9 BF     LDA #$BF              
  $81F1: 85 A8     STA $A8               
  $81F3: A0 00     LDY #$00              
L_81F5:
  $81F5: B1 A5     LDA ($A5),Y           
  $81F7: 91 A7     STA ($A7),Y           
  $81F9: A5 A6     LDA $A6               
  $81FB: CD FD 97  CMP $97FD             
  $81FE: D0 07     BNE L_8207            
  $8200: A5 A5     LDA $A5               
  $8202: CD FC 97  CMP $97FC             
  $8205: F0 1D     BEQ L_8224            
L_8207:
  $8207: A5 A5     LDA $A5               
  $8209: 38        SEC                   
  $820A: E9 01     SBC #$01              
  $820C: 85 A5     STA $A5               
  $820E: A5 A6     LDA $A6               
  $8210: E9 00     SBC #$00              
  $8212: 85 A6     STA $A6               
  $8214: A5 A7     LDA $A7               
  $8216: 38        SEC                   
  $8217: E9 01     SBC #$01              
  $8219: 85 A7     STA $A7               
  $821B: A5 A8     LDA $A8               
  $821D: E9 00     SBC #$00              
  $821F: 85 A8     STA $A8               
  $8221: 4C F5 81  JMP L_81F5            
L_8224:
  $8224: A5 A7     LDA $A7               
  $8226: 85 A5     STA $A5               
  $8228: A5 A8     LDA $A8               
  $822A: 85 A6     STA $A6               
  $822C: AD FC 97  LDA $97FC             
  $822F: 85 A7     STA $A7               
  $8231: AD FD 97  LDA $97FD             
  $8234: 85 A8     STA $A8               
L_8236:
  $8236: 20 75 82  JSR L_8275            
  $8239: CD FB 97  CMP $97FB             
  $823C: D0 31     BNE L_826F            
  $823E: 20 75 82  JSR L_8275            
  $8241: 8D 9A 82  STA D_829A            
  $8244: 20 80 82  JSR L_8280            
  $8247: 20 80 82  JSR L_8280            
  $824A: 20 80 82  JSR L_8280            
  $824D: 20 80 82  JSR L_8280            
L_8250:
  $8250: 20 75 82  JSR L_8275            
  $8253: 8D 9B 82  STA D_829B            
  $8256: AA        TAX                   
L_8257:
  $8257: E0 00     CPX #$00              
  $8259: F0 0A     BEQ L_8265            
  $825B: AD 9A 82  LDA D_829A            
  $825E: 20 80 82  JSR L_8280            
  $8261: CA        DEX                   
  $8262: 4C 57 82  JMP L_8257            
L_8265:
  $8265: AD 9B 82  LDA D_829B            
  $8268: C9 FF     CMP #$FF              
  $826A: F0 E4     BEQ L_8250            
  $826C: 4C 36 82  JMP L_8236            
L_826F:
  $826F: 20 80 82  JSR L_8280            
  $8272: 4C 36 82  JMP L_8236            
L_8275:
  $8275: A0 00     LDY #$00              
  $8277: B1 A5     LDA ($A5),Y           
  $8279: E6 A5     INC $A5               
  $827B: D0 02     BNE L_827F            
  $827D: E6 A6     INC $A6               
L_827F:
  $827F: 60        RTS                   
L_8280:
  $8280: A0 00     LDY #$00              
  $8282: 91 A7     STA ($A7),Y           
  $8284: A4 A8     LDY $A8               
  $8286: C0 BF     CPY #$BF              
  $8288: F0 07     BEQ L_8291            
L_828A:
  $828A: E6 A7     INC $A7               
  $828C: D0 02     BNE L_8290            
  $828E: E6 A8     INC $A8               
L_8290:
  $8290: 60        RTS                   
L_8291:
  $8291: A4 A7     LDY $A7               
  $8293: C0 FF     CPY #$FF              
  $8295: D0 F3     BNE L_828A            
  $8297: 68        PLA                   
  $8298: 68        PLA                   
  $8299: 60        RTS                   
D_829A:
  $829A:  .byte $00                                    ; |.|
D_829B:
  $829B:  .byte $00                                    ; |.|
L_829C:
  $829C: 78        SEI                   
  $829D: A0 00     LDY #$00              
L_829F:
  $829F: B1 A5     LDA ($A5),Y           
  $82A1: 91 A7     STA ($A7),Y           
  $82A3: 38        SEC                   
  $82A4: A5 A9     LDA $A9               
  $82A6: E9 01     SBC #$01              
  $82A8: 85 A9     STA $A9               
  $82AA: B0 02     BCS L_82AE            
  $82AC: C6 AA     DEC $AA               
L_82AE:
  $82AE: A5 A9     LDA $A9               
  $82B0: 05 AA     ORA $AA               
  $82B2: F0 0F     BEQ L_82C3            
  $82B4: E6 A5     INC $A5               
  $82B6: D0 02     BNE L_82BA            
  $82B8: E6 A6     INC $A6               
L_82BA:
  $82BA: E6 A7     INC $A7               
  $82BC: D0 E1     BNE L_829F            
  $82BE: E6 A8     INC $A8               
  $82C0: 4C 9F 82  JMP L_829F            
L_82C3:
  $82C3: 58        CLI                   
  $82C4: 60        RTS                   
L_82C5:
  $82C5: 8E 14 83  STX D_8314            
  $82C8: 8C 15 83  STY D_8315            
  $82CB: 98        TYA                   
  $82CC: 4A        LSR A                 
  $82CD: 4A        LSR A                 
  $82CE: 4A        LSR A                 
  $82CF: A8        TAY                   
  $82D0: B9 1E 83  LDA D_831E,Y          
  $82D3: 18        CLC                   
  $82D4: 69 00     ADC #$00              
  $82D6: 85 A5     STA $A5               
  $82D8: B9 37 83  LDA D_8337,Y          
  $82DB: 69 A0     ADC #$A0              
  $82DD: 85 A6     STA $A6               
  $82DF: AD 15 83  LDA D_8315            
  $82E2: 29 07     AND #$07              
  $82E4: 18        CLC                   
  $82E5: 65 A5     ADC $A5               
  $82E7: 85 A5     STA $A5               
  $82E9: 90 02     BCC L_82ED            
  $82EB: E6 A6     INC $A6               
L_82ED:
  $82ED: AD 14 83  LDA D_8314            
  $82F0: 29 F8     AND #$F8              
  $82F2: 18        CLC                   
  $82F3: 65 A5     ADC $A5               
  $82F5: 85 A5     STA $A5               
  $82F7: 90 02     BCC L_82FB            
  $82F9: E6 A6     INC $A6               
L_82FB:
  $82FB: AD 47 85  LDA D_8547            
  $82FE: 18        CLC                   
  $82FF: 65 A5     ADC $A5               
  $8301: 85 A5     STA $A5               
  $8303: 90 02     BCC L_8307            
  $8305: E6 A6     INC $A6               
L_8307:
  $8307: AD 14 83  LDA D_8314            
  $830A: 29 07     AND #$07              
  $830C: AA        TAX                   
  $830D: BD 16 83  LDA D_8316,X          
  $8310: 8D 9E 83  STA D_839E            
  $8313: 60        RTS                   
D_8314:
  $8314:  .byte $00                                    ; |.|
D_8315:
  $8315:  .byte $00                                    ; |.|
D_8316:
  $8316:  .byte $80, $40, $20, $10, $08, $04, $02, $01 ; |.@ .....|
D_831E:
  $831E:  .byte $00, $40, $80, $C0, $00, $40, $80, $C0 ; |.@...@..|
  $8326:  .byte $00, $40, $80, $C0, $00, $40, $80, $C0 ; |.@...@..|
  $832E:  .byte $00, $40, $80, $C0, $00, $40, $80, $C0 ; |.@...@..|
  $8336:  .byte $00                                    ; |.|
D_8337:
  $8337:  .byte $00, $01, $02, $03, $05, $06, $07, $08 ; |........|
  $833F:  .byte $0A, $0B, $0C, $0D, $0F, $10, $11, $12 ; |........|
  $8347:  .byte $14, $15, $16, $17, $19, $1A, $1B, $1C ; |........|
  $834F:  .byte $1E                                    ; |.|
L_8350:
  $8350: 8E A1 83  STX D_83A1            
  $8353: 8C A2 83  STY D_83A2            
  $8356: 8E 9A 83  STX D_839A            
  $8359: 8C 9B 83  STY D_839B            
  $835C: AD 97 83  LDA D_8397            
  $835F: F0 16     BEQ L_8377            
  $8361: AD 98 83  LDA D_8398            
  $8364: 38        SEC                   
  $8365: ED 9A 83  SBC D_839A            
  $8368: 18        CLC                   
  $8369: 6D 98 83  ADC D_8398            
  $836C: AE 99 83  LDX D_8399            
  $836F: F0 03     BEQ L_8374            
  $8371: 18        CLC                   
  $8372: 69 01     ADC #$01              
L_8374:
  $8374: 8D 9A 83  STA D_839A            
L_8377:
  $8377: AE 9C 83  LDX D_839C            
  $837A: BD 95 83  LDA D_8395,X          
  $837D: 8D 9D 83  STA D_839D            
  $8380: AE 9A 83  LDX D_839A            
  $8383: 20 C5 82  JSR L_82C5            
  $8386: AD 9D 83  LDA D_839D            
  $8389: A0 00     LDY #$00              
  $838B: 51 A5     EOR ($A5),Y           
  $838D: 2D 9E 83  AND D_839E            
  $8390: 51 A5     EOR ($A5),Y           
  $8392: 91 A5     STA ($A5),Y           
  $8394: 60        RTS                   
D_8395:
  $8395:  .byte $00, $FF                               ; |..|
D_8397:
  $8397:  .byte $00                                    ; |.|
D_8398:
  $8398:  .byte $00                                    ; |.|
D_8399:
  $8399:  .byte $00                                    ; |.|
D_839A:
  $839A:  .byte $00                                    ; |.|
D_839B:
  $839B:  .byte $00                                    ; |.|
D_839C:
  $839C:  .byte $00                                    ; |.|
D_839D:
  $839D:  .byte $00                                    ; |.|
D_839E:
  $839E:  .byte $00                                    ; |.|
D_839F:
  $839F:  .byte $00                                    ; |.|
D_83A0:
  $83A0:  .byte $00                                    ; |.|
D_83A1:
  $83A1:  .byte $00                                    ; |.|
D_83A2:
  $83A2:  .byte $00                                    ; |.|
D_83A3:
  $83A3:  .byte $00                                    ; |.|
D_83A4:
  $83A4:  .byte $00                                    ; |.|
D_83A5:
  $83A5:  .byte $00                                    ; |.|
D_83A6:
  $83A6:  .byte $00                                    ; |.|
D_83A7:
  $83A7:  .byte $00                                    ; |.|
D_83A8:
  $83A8:  .byte $00                                    ; |.|
D_83A9:
  $83A9:  .byte $00                                    ; |.|
D_83AA:
  $83AA:  .byte $00                                    ; |.|
D_83AB:
  $83AB:  .byte $00                                    ; |.|
D_83AC:
  $83AC:  .byte $00                                    ; |.|
L_83AD:
  $83AD: 8C A4 83  STY D_83A4            
  $83B0: 8E A3 83  STX D_83A3            
  $83B3: A9 00     LDA #$00              
  $83B5: 8D A6 83  STA D_83A6            
  $83B8: 8D A8 83  STA D_83A8            
  $83BB: 8D AA 83  STA D_83AA            
  $83BE: 8D A5 83  STA D_83A5            
  $83C1: 8D A7 83  STA D_83A7            
  $83C4: 8D A9 83  STA D_83A9            
  $83C7: AD A4 83  LDA D_83A4            
  $83CA: CD A2 83  CMP D_83A2            
  $83CD: F0 1A     BEQ L_83E9            
  $83CF: 90 09     BCC L_83DA            
  $83D1: 38        SEC                   
  $83D2: ED A2 83  SBC D_83A2            
  $83D5: A2 01     LDX #$01              
  $83D7: 4C E3 83  JMP L_83E3            
L_83DA:
  $83DA: AD A2 83  LDA D_83A2            
  $83DD: 38        SEC                   
  $83DE: ED A4 83  SBC D_83A4            
  $83E1: A2 FF     LDX #$FF              
L_83E3:
  $83E3: 8D A6 83  STA D_83A6            
  $83E6: 8E A8 83  STX D_83A8            
L_83E9:
  $83E9: AD A3 83  LDA D_83A3            
  $83EC: CD A1 83  CMP D_83A1            
  $83EF: F0 1A     BEQ L_840B            
  $83F1: 90 09     BCC L_83FC            
  $83F3: 38        SEC                   
  $83F4: ED A1 83  SBC D_83A1            
  $83F7: A2 01     LDX #$01              
  $83F9: 4C 05 84  JMP L_8405            
L_83FC:
  $83FC: AD A1 83  LDA D_83A1            
  $83FF: 38        SEC                   
  $8400: ED A3 83  SBC D_83A3            
  $8403: A2 FF     LDX #$FF              
L_8405:
  $8405: 8D A5 83  STA D_83A5            
  $8408: 8E A7 83  STX D_83A7            
L_840B:
  $840B: AD A2 83  LDA D_83A2            
  $840E: 8D A0 83  STA D_83A0            
  $8411: AD A1 83  LDA D_83A1            
  $8414: 8D 9F 83  STA D_839F            
  $8417: AD A5 83  LDA D_83A5            
  $841A: CD A6 83  CMP D_83A6            
  $841D: B0 03     BCS L_8422            
  $841F: AD A6 83  LDA D_83A6            
L_8422:
  $8422: 8D AB 83  STA D_83AB            
  $8425: 8D AC 83  STA D_83AC            
  $8428: CD A5 83  CMP D_83A5            
  $842B: D0 07     BNE L_8434            
  $842D: 4A        LSR A                 
  $842E: 8D AA 83  STA D_83AA            
  $8431: 4C 38 84  JMP L_8438            
L_8434:
  $8434: 4A        LSR A                 
  $8435: 8D A9 83  STA D_83A9            
L_8438:
  $8438: AD AB 83  LDA D_83AB            
  $843B: D0 01     BNE L_843E            
  $843D: 60        RTS                   
L_843E:
  $843E: AD AA 83  LDA D_83AA            
  $8441: 18        CLC                   
  $8442: 6D A6 83  ADC D_83A6            
  $8445: 8D AA 83  STA D_83AA            
  $8448: B0 05     BCS L_844F            
  $844A: CD AC 83  CMP D_83AC            
  $844D: 90 14     BCC L_8463            
L_844F:
  $844F: AD AA 83  LDA D_83AA            
  $8452: 38        SEC                   
  $8453: ED AC 83  SBC D_83AC            
  $8456: 8D AA 83  STA D_83AA            
  $8459: AD A0 83  LDA D_83A0            
  $845C: 18        CLC                   
  $845D: 6D A8 83  ADC D_83A8            
  $8460: 8D A0 83  STA D_83A0            
L_8463:
  $8463: AD A9 83  LDA D_83A9            
  $8466: 18        CLC                   
  $8467: 6D A5 83  ADC D_83A5            
  $846A: 8D A9 83  STA D_83A9            
  $846D: B0 05     BCS L_8474            
  $846F: CD AC 83  CMP D_83AC            
  $8472: 90 14     BCC L_8488            
L_8474:
  $8474: AD A9 83  LDA D_83A9            
  $8477: 38        SEC                   
  $8478: ED AC 83  SBC D_83AC            
  $847B: 8D A9 83  STA D_83A9            
  $847E: AD 9F 83  LDA D_839F            
  $8481: 18        CLC                   
  $8482: 6D A7 83  ADC D_83A7            
  $8485: 8D 9F 83  STA D_839F            
L_8488:
  $8488: AE 9F 83  LDX D_839F            
  $848B: AC A0 83  LDY D_83A0            
  $848E: 20 50 83  JSR L_8350            
  $8491: CE AB 83  DEC D_83AB            
  $8494: 4C 38 84  JMP L_8438            
L_8497:
  $8497: 84 FB     STY $FB               
  $8499: 85 FC     STA $FC               
  $849B: 20 04 85  JSR L_8504            
L_849E:
  $849E: C9 FF     CMP #$FF              
  $84A0: F0 15     BEQ L_84B7            
  $84A2: C9 FE     CMP #$FE              
  $84A4: F0 1A     BEQ L_84C0            
  $84A6: C9 FD     CMP #$FD              
  $84A8: F0 57     BEQ L_8501            
  $84AA: C9 FC     CMP #$FC              
  $84AC: F0 1B     BEQ L_84C9            
  $84AE: C9 FB     CMP #$FB              
  $84B0: F0 20     BEQ L_84D2            
  $84B2: C9 FA     CMP #$FA              
  $84B4: F0 3C     BEQ L_84F2            
  $84B6: 60        RTS                   
L_84B7:
  $84B7: 20 1A 85  JSR L_851A            
  $84BA: 20 50 83  JSR L_8350            
  $84BD: 4C B7 84  JMP L_84B7            
L_84C0:
  $84C0: 20 1A 85  JSR L_851A            
  $84C3: 20 AD 83  JSR L_83AD            
  $84C6: 4C C0 84  JMP L_84C0            
L_84C9:
  $84C9: 20 04 85  JSR L_8504            
  $84CC: 8D 9C 83  STA D_839C            
  $84CF: 4C C9 84  JMP L_84C9            
L_84D2:
  $84D2: A9 00     LDA #$00              
  $84D4: 8D 44 85  STA D_8544            
  $84D7: 8D 45 85  STA D_8545            
  $84DA: 20 04 85  JSR L_8504            
  $84DD: 48        PHA                   
  $84DE: 29 F8     AND #$F8              
  $84E0: 8D 47 85  STA D_8547            
  $84E3: 68        PLA                   
  $84E4: 29 07     AND #$07              
  $84E6: 8D 46 85  STA D_8546            
  $84E9: 20 04 85  JSR L_8504            
  $84EC: 8D 45 85  STA D_8545            
  $84EF: 4C C9 84  JMP L_84C9            
L_84F2:
  $84F2: 20 04 85  JSR L_8504            
  $84F5: 8D 98 83  STA D_8398            
  $84F8: 20 04 85  JSR L_8504            
  $84FB: 8D 99 83  STA D_8399            
  $84FE: 4C C9 84  JMP L_84C9            
L_8501:
  $8501: 4C C9 84  JMP L_84C9            
L_8504:
  $8504: A0 00     LDY #$00              
  $8506: B1 FB     LDA ($FB),Y           
  $8508: E6 FB     INC $FB               
  $850A: D0 02     BNE L_850E            
  $850C: E6 FC     INC $FC               
L_850E:
  $850E: C9 C8     CMP #$C8              
  $8510: 90 07     BCC L_8519            
  $8512: A8        TAY                   
  $8513: 68        PLA                   
  $8514: 68        PLA                   
  $8515: 98        TYA                   
  $8516: 4C 9E 84  JMP L_849E            
L_8519:
  $8519: 60        RTS                   
L_851A:
  $851A: 20 B7 81  JSR L_81B7            
  $851D: A0 00     LDY #$00              
  $851F: B1 FB     LDA ($FB),Y           
  $8521: E6 FB     INC $FB               
  $8523: D0 02     BNE L_8527            
  $8525: E6 FC     INC $FC               
L_8527:
  $8527: C9 C8     CMP #$C8              
  $8529: 90 07     BCC L_8532            
  $852B: AA        TAX                   
  $852C: 68        PLA                   
  $852D: 68        PLA                   
  $852E: 8A        TXA                   
  $852F: 4C 9E 84  JMP L_849E            
L_8532:
  $8532: 6D 46 85  ADC D_8546            
  $8535: AA        TAX                   
  $8536: B1 FB     LDA ($FB),Y           
  $8538: E6 FB     INC $FB               
  $853A: D0 02     BNE L_853E            
  $853C: E6 FC     INC $FC               
L_853E:
  $853E: 18        CLC                   
  $853F: 6D 45 85  ADC D_8545            
  $8542: A8        TAY                   
  $8543: 60        RTS                   
D_8544:
  $8544:  .byte $00                                    ; |.|
D_8545:
  $8545:  .byte $00                                    ; |.|
D_8546:
  $8546:  .byte $00                                    ; |.|
D_8547:
  $8547:  .byte $00, $FC, $01, $FB, $00, $00, $FA, $00 ; |........|
  $854F:  .byte $00, $FF, $00, $00, $FE, $9F, $00, $FF ; |........|
  $8557:  .byte $9F, $03, $FE, $03, $03, $03, $C4, $9F ; |........|
  $855F:  .byte $C4, $FF, $9F, $C7, $FE, $00, $C7, $00 ; |........|
  $8567:  .byte $00, $FB, $A0, $0E, $FF, $60, $00, $FE ; |.....`..|
  $856F:  .byte $62, $00, $61, $01, $61, $02, $FF, $64 ; |b.a.a..d|
  $8577:  .byte $02, $FE, $64, $00, $65, $00, $66, $01 ; |..d.e.f.|
  $857F:  .byte $67, $00, $68, $00, $68, $02, $FB, $A0 ; |g.h.h...|
  $8587:  .byte $00, $FF, $00, $00, $FE, $9F, $00, $9F ; |........|
  $858F:  .byte $C7, $00, $C7, $FF, $00, $C4, $FE, $9C ; |........|
  $8597:  .byte $C4, $9C, $03, $00, $03, $F9, $FB, $14 ; |........|
  $859F:  .byte $00, $FF, $00, $17, $FE, $78, $17, $FB ; |.....x..|
  $85A7:  .byte $8C, $00, $FF, $00, $17, $FE, $78, $17 ; |......x.|
  $85AF:  .byte $F9, $FB, $00, $00, $FA, $54, $00, $FC ; |.....T..|
  $85B7:  .byte $01, $FF, $54, $32, $FE                ; |..T2.|
  $85BC:  .text "N8N9L;GFEKDQ"
  $85C8:  .byte $FF, $43, $57, $FE                     ; |.CW.|
  $85CC:  .text "Aa?g=m:r4{."
  $85D7:  .byte $85, $27, $93, $25, $98, $25, $A3, $27 ; |.'.%.%.'|
  $85DF:  .byte $A6, $2B, $AA, $31, $AB, $36, $AB, $3D ; |.+.1.6.=|
  $85E7:  .byte $A9, $F9, $FF, $39, $75, $FE, $38, $76 ; |...9u.8v|
  $85EF:  .byte $37, $7B, $35, $7D, $33, $83, $30, $89 ; |7{5}3.0.|
  $85F7:  .byte $2E, $8F, $2D, $95, $2D, $A0, $2E, $A2 ; |..-.-...|
  $85FF:  .byte $32, $A7, $38, $A8, $40, $A8, $41, $A9 ; |2.8.@.A.|
  $8607:  .byte $FF, $28, $92, $FE, $2C, $92, $FF, $2E ; |.(..,...|
  $860F:  .byte $A3, $FE, $29, $A8, $F9, $FF, $4A, $4F ; |..)...JO|
  $8617:  .byte $FE                                    ; |.|
  $8618:  .text "CRBSBUCUCVFWJXKXKO"
  $862A:  .byte $F9, $FF, $54, $89, $FE, $54, $A8, $FF ; |..T..T..|
  $8632:  .byte $4D, $AA, $FE, $51, $AA, $54, $A9, $FF ; |M..Q.T..|
  $863A:  .byte $4D, $A7, $FE, $53, $A7, $53, $A6, $4D ; |M..S.S.M|
  $8642:  .byte $A6, $FF, $4D, $A4, $FE, $53, $A4, $53 ; |..M..S.S|
  $864A:  .byte $A3, $4D, $A3, $FF, $4F, $A2, $FE, $4F ; |.M..O..O|
  $8652:  .byte $A1, $FF, $51, $A2, $FE, $51, $A1, $FF ; |..Q..Q..|
  $865A:  .byte $4D, $A0, $FE, $53, $A0, $F9, $FF, $43 ; |M..S...C|
  $8662:  .byte $8E, $FE, $42, $91, $40, $99, $40, $9D ; |..B.@.@.|
  $866A:  .byte $42, $A6, $43, $A8, $43, $A9, $46, $AC ; |B.C.C.F.|
  $8672:  .byte $47, $AC, $4B, $B0, $FF, $4C, $B3, $FE ; |G.K..L..|
  $867A:  .byte $4C, $9B, $FF, $42, $A2, $FE, $4B, $A9 ; |L..B..K.|
  $8682:  .byte $FF, $42, $93, $FE, $4B, $A0, $FF, $4B ; |.B..K..K|
  $868A:  .byte $9F, $FE, $46, $95, $FF, $44, $90, $FE ; |..F..D..|
  $8692:  .byte $45, $94, $F9, $FF, $54, $32, $FE, $54 ; |E...T2.T|
  $869A:  .byte $64, $FF, $53, $3C, $FE                ; |d.S<.|
  $869F:  .text "R?PAOFNGNQPZQ\\Sb"
  $86AF:  .byte $FF, $53, $5B, $FE, $51, $59, $50, $56 ; |.S[.QYPV|
  $86B7:  .byte $FF, $4F, $4B, $FE, $53, $42, $FF, $4F ; |.OK.SB.O|
  $86BF:  .byte $4E, $FE, $53, $51, $FF, $53, $50, $51 ; |N.SQ.SPQ|
  $86C7:  .byte $4F, $FE, $50, $4E, $F9, $FF, $3F, $6A ; |O.PN..?j|
  $86CF:  .byte $FE, $3F, $A7, $FF, $30, $A2, $FE, $3E ; |.?..0..>|
  $86D7:  .byte $A2, $FF, $2E, $9D, $FE, $3E, $9D, $FF ; |.....>..|
  $86DF:  .byte $2F, $8E, $FE, $3E, $8E, $FF, $36, $7D ; |/..>..6}|
  $86E7:  .byte $FE, $3E, $7D, $FF, $3A, $74, $FE, $3E ; |.>}.:t.>|
  $86EF:  .byte $74, $F9, $FF, $40, $6B, $FE           ; |t..@k.|
  $86F5:  .text "GhMfSeTe"
  $86FD:  .byte $FF, $40, $73, $FE                     ; |.@s.|
  $8701:  .text "GpKoQnTn"
  $8709:  .byte $FF, $40, $7C, $FE                     ; |.@|.|
  $870D:  .text "CzHyIxTw"
  $8715:  .byte $FF, $40, $8D, $FE, $4B, $89, $52, $88 ; |.@..K.R.|
  $871D:  .byte $54, $88, $FF, $47, $93, $FE, $4A, $93 ; |T..G..J.|
  $8725:  .byte $4B, $92, $53, $91, $F9, $FF, $48, $7A ; |K.S...Hz|
  $872D:  .byte $FE, $48, $89, $FF, $4C, $79, $FE, $4C ; |.H..Ly.L|
  $8735:  .byte $88, $FF, $4D, $79, $FE, $4D, $88, $FF ; |..My.M..|
  $873D:  .byte $4E, $79, $FE, $4E, $88, $FF, $51, $78 ; |Ny.N..Qx|
  $8745:  .byte $FE, $51, $87, $F9, $FF, $4B, $5A, $FE ; |.Q...KZ.|
  $874D:  .byte $46, $66, $FF, $4A, $5E, $49, $60, $FE ; |Ff.J^I`.|
  $8755:  .byte $49, $62, $47, $66, $FF, $46, $67, $FE ; |IbGf.Fg.|
  $875D:  .byte $47, $67, $FF, $4C, $5B, $FE, $51, $63 ; |Gg.L[.Qc|
  $8765:  .byte $FF, $4D, $5E, $FE, $50, $64, $51, $64 ; |.M^.PdQd|
  $876D:  .byte $F9, $FB, $70, $00, $FF, $00, $44, $FE ; |..p...D.|
  $8775:  .byte $17, $3F, $18, $3E, $1E, $3D, $1E, $3C ; |.?.>.=.<|
  $877D:  .byte $30, $39, $3F, $3A, $49, $3B, $91, $3B ; |09?:I;.;|
  $8785:  .byte $FF, $02, $45, $FE, $0A, $47, $14, $48 ; |..E..G.H|
  $878D:  .byte $15, $47, $17, $4A, $86, $4A, $FF, $A5 ; |.G.J.J..|
  $8795:  .byte $31, $FE, $94, $3A, $85, $42, $83, $43 ; |1..:.B.C|
  $879D:  .byte $FF, $9D, $2F, $FE, $BD, $2F, $BB, $30 ; |../../.0|
  $87A5:  .byte $9E, $30, $FF, $A8, $31, $FE, $91, $3E ; |.0..1..>|
  $87AD:  .byte $89, $42, $FF, $B8, $32, $FE, $B8, $33 ; |.B..2..3|
  $87B5:  .byte $B0, $3C, $B0, $3D, $AB, $42, $A4, $42 ; |.<.=.B.B|
  $87BD:  .byte $B1, $31, $B9, $31, $FF, $AB, $43, $FE ; |.1.1..C.|
  $87C5:  .byte $AC, $49, $A9, $4C, $A3, $4D, $91, $4C ; |.I.L.M.L|
  $87CD:  .byte $90, $4B, $87, $4B, $FF, $7B, $49, $FE ; |.K.K.{I.|
  $87D5:  .text "gHfGSFREME"
  $87DF:  .byte $FF, $7B, $49, $FE                     ; |.{I.|
  $87E3:  .text "gHfGSFREME"
  $87ED:  .byte $FF, $02, $44, $FE, $AA, $44, $FF, $15 ; |..D..D..|
  $87F5:  .byte $41, $FE, $1C, $48, $16, $48, $18, $49 ; |A..H.H.I|
  $87FD:  .byte $FF, $40, $49, $FE                     ; |.@I.|
  $8801:  .text "@HcHcI"
  $8807:  .byte $FF, $5B, $3C, $FE, $5B, $43, $FF, $68 ; |.[<.[C.h|
  $880F:  .byte $43, $FE                               ; |C.|
  $8811:  .text "h<i=|=}<}C"
  $881B:  .byte $FF, $69, $3E, $FE, $7C, $3E, $FF, $7C ; |.i>.|>.||
  $8823:  .byte $40, $FE, $69, $40, $FF, $89, $3C, $FE ; |@.i@..<.|
  $882B:  .byte $89, $3F, $FF, $3D, $40, $FE           ; |.?.=@.|
  $8831:  .text ">?I>J=N=NCDBCA>A"
  $8841:  .byte $FF, $2A, $41, $FE, $37, $3B, $3A, $3B ; |.*A.7;:;|
  $8849:  .text ";<;=:@9A+B"
  $8853:  .byte $FF, $1B, $3E, $FE, $18, $3F, $18, $40 ; |..>..?.@|
  $885B:  .byte $29, $40, $2B, $3F, $2E, $3C, $2E, $3A ; |)@+?.<.:|
  $8863:  .byte $2D, $3A, $2D, $3C, $2C, $3C, $2C, $3D ; |-:-<,<,=|
  $886B:  .byte $FF, $2B, $3E, $29, $3F, $27, $41, $FE ; |.+>)?'A.|
  $8873:  .byte $1D, $41, $FF, $2C, $3B, $FE, $1E, $3C ; |.A.,;..<|
  $887B:  .byte $FF, $1F, $3D, $FE, $21, $3F, $22, $3F ; |..=.!?"?|
  $8883:  .byte $20, $3D, $21, $3D, $F9, $FA, $3C, $01 ; | =!=..<.|
  $888B:  .byte $FB, $A0, $00, $FF, $00, $91, $FE, $2F ; |......./|
  $8893:  .byte $88, $FF, $2C, $88, $FE, $32, $88, $FF ; |..,..2..|
  $889B:  .byte $00, $91, $FE, $26, $8E, $FF, $12, $8F ; |...&....|
  $88A3:  .byte $3C, $90, $FE, $2B, $8E, $27, $8E, $2F ; |<..+.'./|
  $88AB:  .byte $91, $39, $93, $3C, $93, $F9, $FF, $32 ; |.9.<...2|
  $88B3:  .byte $78, $FE, $26, $84, $FF, $22, $88, $FE ; |x.&.."..|
  $88BB:  .byte $20, $8A, $FF, $33, $78, $FE, $2C, $80 ; | ..3x.,.|
  $88C3:  .byte $2C, $81, $2A, $83, $2A, $84, $29, $85 ; |,.*.*.).|
  $88CB:  .byte $FF, $26, $89, $F9, $FF, $3C, $7F, $FE ; |.&...<..|
  $88D3:  .byte $33, $88, $35, $8A, $39, $8A, $3C, $89 ; |3.5.9.<.|
  $88DB:  .byte $FF, $3C, $81, $FE, $36, $87, $36, $88 ; |.<..6.6.|
  $88E3:  .byte $3D, $87, $FF, $3B, $83, $FE, $3B, $86 ; |=..;..;.|
  $88EB:  .byte $FF, $33, $87, $F9, $FF, $2B, $83, $FE ; |.3...+..|
  $88F3:  .byte $34, $82, $38, $81, $FF, $15, $8E, $FE ; |4.8.....|
  $88FB:  .byte $20, $8D, $FF, $21, $8C, $FE, $3C, $8C ; | ..!..<.|
  $8903:  .byte $3C, $8D, $3A, $8D, $F9, $FF, $33, $75 ; |<.:...3u|
  $890B:  .byte $FE                                    ; |.|
  $890C:  .text "3w5w5u4u4v"
  $8916:  .byte $F9, $FF, $2D, $87, $FE, $24, $85, $22 ; |..-..$."|
  $891E:  .byte $84, $21, $84, $20, $85, $22, $86, $23 ; |.!. .".#|
  $8926:  .byte $87, $28, $88, $F9                     ; |.(..|
